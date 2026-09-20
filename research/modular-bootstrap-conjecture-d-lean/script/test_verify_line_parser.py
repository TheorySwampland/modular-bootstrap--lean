"""Small differential and failure tests for bounded audit-output parsing."""

from contextlib import ExitStack
import io
import itertools
import json
from pathlib import Path
import random
import subprocess
import tempfile
import unittest
from unittest.mock import patch

import verify


class ParseCaptured(Exception):
    pass


class AuditLineParserTest(unittest.TestCase):
    def test_all_valid_line_separators_match_previous_splitlines(self):
        separators = ["\n", "\r", "\r\n", "\v", "\f", "\x1c", "\x1d", "\x1e",
                      "\x85", "\u2028", "\u2029"]
        values = ["", "plain", "αℂ😀"]
        for first, second in itertools.product(separators, repeat=2):
            values.extend([first + second, "α" + first + second + "β",
                           "α" + first + "β" + second])
        for text in values:
            with self.subTest(text=repr(text)):
                self.assertEqual(list(verify.iter_audit_lines(text.encode())), text.splitlines())

    def test_generated_valid_text_matches_previous_splitlines(self):
        randomizer = random.Random(28371)
        alphabet = ["x", "α", "😀", "\x00", "\t", "\n", "\r", "\r\n", "\x85",
                    "\u2028", "\u2029", "\v", "\f", "\x1c", "\x1d", "\x1e"]
        for _ in range(100):
            text = "".join(randomizer.choices(alphabet, k=80))
            self.assertEqual(list(verify.iter_audit_lines(text.encode())), text.splitlines())

    def test_first_line_is_available_without_decoding_later_invalid_utf8(self):
        lines = verify.iter_audit_lines(b"valid first line\ninvalid later \xff\n")
        self.assertEqual(next(lines), "valid first line")
        with self.assertRaises(UnicodeDecodeError):
            next(lines)

    def test_iteration_does_not_decode_or_read_the_whole_payload(self):
        class WholeDecodeForbidden(bytes):
            def decode(self, *args, **kwargs):
                raise AssertionError("whole payload decode")

        class WholeReadForbidden(io.BytesIO):
            def read(self, *args, **kwargs):
                raise AssertionError("whole stream read")

            def getvalue(self):
                raise AssertionError("whole stream value")

        data = WholeDecodeForbidden(b"line\n" * 100)
        with patch.object(verify.io, "BytesIO", WholeReadForbidden):
            self.assertEqual(list(verify.iter_audit_lines(data)), ["line"] * 100)

    def test_utf8_errors_keep_whole_stream_payload_offsets_and_reason(self):
        malformed = [b"\x80", b"\xff", b"\xc0\xaf", b"\xc2", b"\xe2\x82",
                     b"\xe2x", b"\xed\xa0\x80", b"\xf4\x90\x80\x80"]
        for prefix in (b"", "α\r\nβ\n".encode(), b"diagnostic\n\n"):
            for suffix in malformed:
                payload = prefix + b"diagnostic " + suffix
                with self.subTest(payload=payload):
                    with self.assertRaises(UnicodeDecodeError) as previous:
                        payload.decode()
                    with self.assertRaises(UnicodeDecodeError) as current:
                        list(verify.iter_audit_lines(payload))
                    old, new = previous.exception, current.exception
                    self.assertEqual((new.encoding, new.start, new.end, new.reason),
                                     (old.encoding, old.start, old.end, old.reason))
                    self.assertIs(new.object, payload)

    def capture_parse(self, payload, *, expect_release=True):
        """Exercise the real parser block, stopping before downstream proof gates."""
        captured = {}
        audit = subprocess.CompletedProcess(["fixture-audit"], 9, payload, b"fixture stderr")
        with ExitStack() as stack:
            root = Path(stack.enter_context(tempfile.TemporaryDirectory()))
            (root / "script").mkdir()
            (root / "script/audit.lean").write_text("-- synthetic fixture only\n")
            output = root / "output"
            output.mkdir()
            stack.enter_context(patch.object(verify, "ROOT", root))
            verification = object.__new__(verify.Verification)
            verification.before_sources = {}
            verification.output = output
            verification.report = {}
            verification.checks = {}
            verification.check = lambda *args, **kwargs: None
            verification._checkpoint = lambda *args, **kwargs: None
            verification.run = lambda label, *args, **kwargs: (
                subprocess.CompletedProcess([], 0, b"", b"")
                if label == "clean-project-build" else audit)

            def declarations(directory, values):
                captured["declarations"] = values
                if expect_release:
                    self.assertEqual(audit.stdout, b"")
                self.assertEqual(audit.returncode, 9)
                self.assertEqual(audit.stderr, b"fixture stderr")
                (directory / "declaration.json").write_text("[]\n")
                return {"format": "fixture", "shards": [], "reconstructed_json_sha256": "fixture"}

            def save(path, value):
                captured[path.name] = value
                if path.name == "imported-source.json":
                    raise ParseCaptured()

            stack.enter_context(patch.object(verify, "write_declarations", side_effect=declarations))
            stack.enter_context(patch.object(verify, "write_json", side_effect=save))
            try:
                verification.build_and_audit([], ["Fixture"])
            except ParseCaptured:
                return captured, audit
            except Exception:
                # A rejected parse never publishes declaration output or drops raw bytes.
                self.assertNotIn("declarations", captured)
                self.assertIs(audit.stdout, payload)
                raise
        self.fail("fixture did not reach the parser boundary")

    def test_all_four_records_keep_order_last_modules_and_release_stdout(self):
        records = [
            "ignored diagnostic { malformed",
            'DECLARATION\t{"name":"dα","value":"escaped\\nnewline"}',
            'MODULES\t["Superseded"]',
            'AXIOM\t{"name":"a1"}',
            'MODULE_SOURCE\t{"module":"Mα","path":"one"}',
            'DECLARATION\t{"name":"dβ"}',
            'AXIOM\t{"name":"a2"}',
            'MODULE_SOURCE\t{"module":"Mβ","path":"two"}',
            'MODULES\t["Mα","Mβ"]',
            "warning: DECLARATION\tinvalid ignored suffix",
        ]
        payload = ("\r\n".join(records) + "\r\n\n").encode()
        captured, audit = self.capture_parse(payload)
        self.assertEqual([x["name"] for x in captured["declarations"]], ["dα", "dβ"])
        self.assertEqual(captured["declarations"][0]["value"], "escaped\nnewline")
        self.assertEqual([x["name"] for x in captured["axiom.json"]], ["a1", "a2"])
        self.assertEqual(captured["imported-module.json"], ["Mα", "Mβ"])
        self.assertEqual([x["module"] for x in captured["imported-source.json"]], ["Mα", "Mβ"])
        self.assertEqual(audit.stdout, b"")

    def test_cr_and_unicode_record_boundaries_remain_recognized(self):
        for separator in ("\r", "\v", "\f", "\x1c", "\x1d", "\x1e", "\x85", "\u2028", "\u2029"):
            with self.subTest(separator=repr(separator)):
                captured, _ = self.capture_parse((
                    'DECLARATION\t{"name":"a"}' + separator +
                    'AXIOM\t{"name":"b"}' + separator +
                    'MODULES\t["M"]' + separator +
                    'MODULE_SOURCE\t{"module":"M"}' + separator).encode())
                self.assertEqual(captured["declarations"], [{"name": "a"}])
                self.assertEqual(captured["axiom.json"], [{"name": "b"}])
                self.assertEqual(captured["imported-module.json"], ["M"])
                self.assertEqual(captured["imported-source.json"], [{"module": "M"}])

    def test_blank_and_untagged_output_preserves_empty_collections(self):
        for payload in (b"", b"\r\n\n\r", b"warning {not JSON}\n"):
            captured, _ = self.capture_parse(payload)
            self.assertEqual(captured, {"declarations": [], "axiom.json": [],
                                        "imported-module.json": [], "imported-source.json": []})

    def test_invalid_tagged_json_is_rejected(self):
        for tag in (b"DECLARATION", b"AXIOM", b"MODULES", b"MODULE_SOURCE"):
            with self.subTest(tag=tag):
                with self.assertRaises(json.JSONDecodeError):
                    self.capture_parse(tag + b"\t{malformed}\n")

    def test_invalid_utf8_in_ignored_diagnostic_is_rejected(self):
        with self.assertRaises(UnicodeDecodeError):
            self.capture_parse(b'DECLARATION\t{"name":"valid"}\nignored \xff\n')

    def test_cross_physical_line_malformed_error_precedence_is_explicit(self):
        payload = b"DECLARATION\t{bad JSON}\nlater diagnostic \xff\n"
        with self.assertRaises(UnicodeDecodeError):
            payload.decode().splitlines()
        with self.assertRaises(json.JSONDecodeError):
            self.capture_parse(payload)

    def test_same_physical_line_utf8_error_still_precedes_json_error(self):
        payload = b"DECLARATION\t{bad JSON}\rignored \xff\n"
        with self.assertRaises(UnicodeDecodeError):
            self.capture_parse(payload)


if __name__ == "__main__":
    unittest.main(verbosity=2)
