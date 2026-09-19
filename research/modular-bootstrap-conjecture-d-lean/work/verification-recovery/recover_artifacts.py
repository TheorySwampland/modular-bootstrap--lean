"""Recover saved artifacts once; never reconstruct missing original command statuses."""
from pathlib import Path
import gzip
import hashlib
import importlib.util
import json
import os
import re
import sys
from datetime import datetime, timezone

unit = Path.cwd().resolve()
packet = unit / '.lake/poincare-continuation-promotion/audit-crash'
output = unit / 'work/verification'
receipt = packet / 'artifact-recovery.json'
if receipt.exists():
    raise SystemExit('Recovery receipt exists; inspect it instead of repeating the archive readback.')
candidate = unit / '.lake/verification-crash-next/artifact/verification_artifact.py'
assert hashlib.sha256(candidate.read_bytes()).hexdigest() == 'ce98cdbfffef2856217ab111928d20be5542c9b5c1f38ee0e935b1db65c9b0d9'
spec = importlib.util.spec_from_file_location('artifact_recovery_candidate', candidate)
artifact = importlib.util.module_from_spec(spec)
sys.modules[spec.name] = artifact
spec.loader.exec_module(artifact)
index_bytes = (output / 'declaration.json').read_bytes()
assert hashlib.sha256(index_bytes).hexdigest() == '097318ca2c1710f4ffe89c6fb9c8ef32bf69b543dd17e88e0805710cca63c584'
print('Validating the retained declaration shards and original reconstructed hash.', flush=True)
declarations, digest = artifact._load_declarations(output, index_bytes)
assert len(declarations) == 13903
assert digest == '0941355caba2527cd52c783648e834feab4bf85b39b36f86f7144e98d8234476'
allowed = {'propext', 'Classical.choice', 'Quot.sound'}
axioms = json.loads((output / 'axiom.json').read_text())
forbidden = sorted({a for d in declarations for a in d['axioms']} - allowed)
unsafe = [d['name'] for d in declarations if d['unsafe'] or d['partial']]
omissions = []
for d in declarations + axioms:
    for key in ('complete_type', 'review_type', 'definition', 'review_definition'):
        value = d.get(key)
        if isinstance(value, str) and re.search(r'⋯|…|\.{3}', value):
            omissions.append({'name': d['name'], 'field': key})
assert not forbidden and not unsafe and not omissions
imports = json.loads((output / 'imported-module.json').read_text())
sources = json.loads((output / 'imported-source.json').read_text())
assert len(sources) == len(imports)
assert {r['module'] for r in sources} == set(imports)
assert all(r.get('status') == 'passed' for r in sources)
local = [r for r in sources if r['module'].split('.', 1)[0] in {'ConjectureD', 'FixedPointTheorems', 'Homogenization'}]
identity = json.loads((packet / 'source-identity.json').read_text())
expected = {p for p in identity['source_content_sha256'] if p.endswith('.lean') and not p.startswith('script/')}
actual = {str(Path(r['source']).resolve().relative_to(unit)) for r in local}
assert actual == expected
print('Declaration content and retained import coverage validated; checking saved log streams.', flush=True)
logs = []
separator = artifact.STDERR_SEPARATOR
for p in sorted((output / 'log').iterdir()):
    stored_hash = hashlib.sha256()
    with p.open('rb') as f:
        for block in iter(lambda: f.read(1 << 20), b''):
            stored_hash.update(block)
    decoded_hash = hashlib.sha256()
    stdout_hash = hashlib.sha256()
    stderr_hash = hashlib.sha256()
    decoded_bytes = stdout_bytes = stderr_bytes = 0
    separators = 0
    scan_carry = b''
    split_carry = b''
    in_stderr = False
    opener = gzip.open if p.suffix == '.gz' else open
    with opener(p, 'rb') as f:
        for block in iter(lambda: f.read(1 << 20), b''):
            decoded_hash.update(block)
            decoded_bytes += len(block)
            scan = scan_carry + block
            separators += scan.count(separator)
            scan_carry = scan[-(len(separator)-1):]
            if in_stderr:
                stderr_hash.update(block)
                stderr_bytes += len(block)
            else:
                data = split_carry + block
                boundary = data.find(separator)
                if boundary >= 0:
                    stdout_hash.update(data[:boundary])
                    stdout_bytes += boundary
                    remainder = data[boundary + len(separator):]
                    stderr_hash.update(remainder)
                    stderr_bytes += len(remainder)
                    split_carry = b''
                    in_stderr = True
                else:
                    cut = max(0, len(data) - len(separator) + 1)
                    stdout_hash.update(data[:cut])
                    stdout_bytes += cut
                    split_carry = data[cut:]
    assert in_stderr and separators == 1, (str(p), separators)
    assert decoded_bytes == stdout_bytes + len(separator) + stderr_bytes
    logs.append({'log': str(p.relative_to(output)), 'stored_bytes': p.stat().st_size,
                 'stored_sha256': stored_hash.hexdigest(), 'decoded_bytes': decoded_bytes,
                 'decoded_sha256': decoded_hash.hexdigest(), 'stdout_bytes': stdout_bytes,
                 'stdout_sha256': stdout_hash.hexdigest(), 'stderr_bytes': stderr_bytes,
                 'stderr_sha256': stderr_hash.hexdigest(), 'separator_count': separators,
                 'original_exit_status': None, 'original_duration_seconds': None,
                 'metadata_origin': 'recovered from retained bytes; original in-memory command record was lost'})
assert len(logs) == 371
result = {
    'schema': 'verification-artifact-recovery-v1',
    'status': 'artifact_recovery_passed_original_run_incomplete',
    'checked_at_utc': datetime.now(timezone.utc).isoformat(),
    'python': sys.version,
    'candidate_path': str(candidate.relative_to(unit)),
    'candidate_sha256': hashlib.sha256(candidate.read_bytes()).hexdigest(),
    'recovery_script_sha256': hashlib.sha256(Path(__file__).read_bytes()).hexdigest(),
    'source_identity_receipt_sha256': hashlib.sha256((packet / 'source-identity.json').read_bytes()).hexdigest(),
    'declaration_index_sha256': hashlib.sha256(index_bytes).hexdigest(),
    'declaration_count': len(declarations), 'shard_count': len(json.loads(index_bytes)['shards']),
    'reconstructed_json_sha256': digest,
    'forbidden_axioms': forbidden, 'unsafe_or_partial': unsafe, 'omissions': omissions,
    'local_import_count': len(local), 'retained_import_source_records_all_passed': True,
    'exact_local_coverage_matches_current_promotion_identity': True,
    'checked_log_count': len(logs), 'logs': logs,
    'validation_scope': 'One complete readback of the retained current declaration shards against their producer-written index hashes and reconstructed hash, content/axiom/safety inspection, saved import coverage, and full decoded log-byte/CRC checks. No prior completed archive was rescanned.',
    'limitations': ['Original command exit statuses and durations are unavailable.',
                   'Recovered log hashes are not an original pre-crash command metadata snapshot.',
                   'The initial verifier source/dependency snapshot and original final gate statuses are unavailable.',
                   'No Lean command or clean build was rerun.',
                   'This is not a completed verification report, full-audit pass, or final acceptance.'],
}
with receipt.open('x') as f:
    json.dump(result, f, indent=2)
    f.write('\n')
    f.flush()
    os.fsync(f.fileno())
print(json.dumps({k: result[k] for k in ['status', 'declaration_count', 'shard_count', 'local_import_count', 'checked_log_count', 'reconstructed_json_sha256']}, indent=2), flush=True)
print('receipt_sha256 ' + hashlib.sha256(receipt.read_bytes()).hexdigest(), flush=True)
