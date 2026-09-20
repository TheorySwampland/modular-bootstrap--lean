#!/usr/bin/env python3
"""Guarded application of the exact sealed96 plan; default is source-read-only dry run.

From the research-unit directory:
  uv run --no-project python .lake/post85-followup-promotion/application/apply_plan.py

A dry run permits absent sealed85 provider targets and reports NOT ready to apply.
Only Root, after109 push and85 application/build, may invoke --apply. This script
never builds Lean, edits root imports or existing proof files, or certifies that
external workflow. All proof targets use exclusive creation; partial failures
retain files and durable progress receipts for explicit recovery.
"""
from __future__ import annotations
import argparse
from datetime import datetime, timezone
import hashlib
import json
import os
from pathlib import Path
import re
import sys
import uuid

PLAN_SHA256 = 'f3e3b538c6ef19a55b82321dc1f6c4752bf4df02ab83cc797440584541acb95b'
SEAL_SHA256 = 'bcce1dda2220875eb5d9c73ec6ab45c1b31784b73bcbc8a9d79eefbda3cf60f9'
OPERATIONAL_SHA256 = '6a2cdb929d98bf65c7c11ba7601c1b15cbb176a3e0d8684a9055765535e471ee'
PACKET = Path('.lake/post85-followup-promotion')
APPLICATION = PACKET / 'application'


def require(condition, message):
    if not condition:
        raise ValueError(message)


def sha(payload):
    return hashlib.sha256(payload).hexdigest()


def encode_json(value):
    return (json.dumps(value, indent=2, ensure_ascii=False) + '\n').encode('utf-8')

def replay(item, raw):
    text = raw.decode("utf-8", errors="strict")
    encoded = text.encode("utf-16-le", errors="strict")
    edits = []
    for change in item["token_rewrite_map"]:
        old = change["from"].encode("utf-16-le")
        new = change["to"].encode("utf-16-le")
        require(bool(old), "empty token rewrite")
        for offset in change["utf16_offsets"]:
            require(type(offset) is int and offset >= 0, "invalid UTF-16 offset")
            edits.append((offset * 2, old, new))
    right = len(encoded)
    for offset, old, new in sorted(edits, reverse=True):
        require(offset + len(old) <= right, "overlapping or out-of-range token edits")
        require(encoded[offset:offset + len(old)] == old, "original token mismatch")
        encoded = encoded[:offset] + new + encoded[offset + len(old):]
        right = offset
    rewritten = encoded.decode("utf-16-le", errors="strict")
    # The sealed plan has no diagnostic or whitespace changes. Check this fact
    # from the data and payload instead of silently performing unrecorded cleanup.
    require(item["removed_diagnostic_lines"] == [], "unexpected diagnostic edit")
    require(item["trailing_whitespace_changes"] == [], "unexpected whitespace edit")
    require(item["crlf_source_lines"] == [], "unexpected newline edit")
    require(item["terminal_newline_added"] is False, "unexpected terminal newline edit")
    require("\r" not in text and "\r" not in rewritten, "non-LF source")
    require(text.endswith("\n") and rewritten.endswith("\n"), "missing final LF")
    require(not re.search(r"[ \t]+$", rewritten, flags=re.MULTILINE), "trailing whitespace")
    require(not re.search(r"^\s*#(?:check\s+|print\s+axioms\s+)", rewritten,
                          flags=re.MULTILINE), "unexpected standalone diagnostic")
    payload = rewritten.encode("utf-8")
    require(sha(payload) == item["normalized_sha256"], "predicted normalized hash mismatch")
    imports = [name for row in re.findall(r"^import\s+([^\n]+)$", rewritten,
                                         flags=re.MULTILINE) for name in row.split()]
    require(imports == item["normalized_imports"], "normalized import list mismatch")
    return payload, len(edits)


def sync_directory(directory):
    """Persist directory-entry changes as well as file contents."""
    fd = os.open(directory, os.O_RDONLY)
    try:
        os.fsync(fd)
    finally:
        os.close(fd)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument('--apply', action='store_true', help='Root-only explicit exclusive creation of96 targets')
    parser.add_argument('--receipt', help='New .json filename in this application directory; never overwritten')
    args = parser.parse_args()
    unit = Path.cwd().resolve()
    verified = {}
    cached = {}

    def path_for(relative, within=None):
        rel = Path(relative)
        require(not rel.is_absolute() and '..' not in rel.parts, 'unsafe relative path')
        candidate = unit / rel
        require(candidate.resolve().is_relative_to(unit), 'path escapes research unit')
        if within is not None:
            require(candidate.resolve().is_relative_to((unit / within).resolve()), 'path escapes allowed subtree')
        return candidate

    def checked(relative, expected, within=None):
        require(isinstance(expected, str) and re.fullmatch('[0-9a-f]{64}', expected), 'invalid SHA256')
        key = str(Path(relative))
        location = path_for(key, within)
        if key not in cached:
            cached[key] = location.read_bytes()
        require(sha(cached[key]) == expected, 'hash mismatch: ' + key)
        require(key not in verified or verified[key] == expected, 'conflicting anchor: ' + key)
        verified[key] = expected
        return cached[key]

    packet = path_for(str(PACKET), Path('.lake'))
    application = path_for(str(APPLICATION), PACKET)
    require(packet.is_dir() and application.is_dir(), 'run from research-unit directory; packet must exist')
    plan = json.loads(checked(str(PACKET / 'plan.json'), PLAN_SHA256, PACKET))
    seal = json.loads(checked(str(PACKET / 'seal.json'), SEAL_SHA256, PACKET))
    require(plan['unit_root'] == str(unit), 'unit root mismatch')
    require(seal['plan_sha256'] == PLAN_SHA256 and seal['operational_fields_sha256'] == OPERATIONAL_SHA256,
            'seal/plan binding mismatch')
    for name, record in seal['files'].items():
        require(Path(name).name == name, 'unsafe seal filename')
        checked(str(PACKET / name), record['sha256'], PACKET)
    require(plan['module_count'] == 96 and plan['package_count'] == 27, 'fixed96 scope mismatch')
    require(plan['base_cosmetic_edit'] is None, 'existing-source edits forbidden')
    operational = {key: plan[key] for key in plan['operational_field_keys']}
    digest = sha(json.dumps(operational, ensure_ascii=False, separators=(',', ':')).encode('utf-8'))
    require(digest == plan['operational_fields_sha256'] == OPERATIONAL_SHA256, 'operational digest mismatch')
    review = plan['independent_review']
    require(review['status'] == 'passed_plan_review_with_explicit_future_compilation_qualification'
            and review['open_findings'] == [], 'plan review not passed')
    require(review['operational_fields_sha256'] == digest, 'review operational binding mismatch')
    candidate = json.loads(checked(review['reviewed_plan'], review['reviewed_plan_sha256'], PACKET))
    require({key: candidate[key] for key in plan['operational_field_keys']} == operational,
            'reviewed operational fields differ')
    reports = {}
    for name in ['token_and_dag', 'namespace_and_declaration', 'generated_ownership']:
        record = review[name]
        reports[name] = json.loads(checked(record['path'], record['sha256'], PACKET))
    require(reports['token_and_dag']['reviewed_plan_sha256'] == review['reviewed_plan_sha256'],
            'token review candidate mismatch')
    require(reports['token_and_dag']['operational_fields_sha256'] == digest
            and reports['token_and_dag']['open_findings'] == [], 'token review findings/digest mismatch')
    require(not reports['namespace_and_declaration']['finding']['requires_source_or_naming_exception'],
            'naming exception unresolved')
    for anchor in plan['input_anchors']:
        checked(anchor['path'], anchor['sha256'], Path('.lake'))

    ownership = {}
    packages = {}
    for anchor in plan['frozen_scope']:
        snapshot = json.loads(checked(anchor['path'], anchor['sha256'], Path('.lake')))
        require(len(snapshot['package']) == anchor['packages'], 'snapshot package count mismatch')
        count = 0
        for package in snapshot['package']:
            require(package['id'] not in packages, 'duplicate package ownership')
            packages[package['id']] = package
            checked(package['manifest'], package['manifest_sha256'], Path('.lake'))
            require(len(package['sources']) == package['owned_module_count'], 'source count mismatch')
            for source in package['sources']:
                require(source['module'] not in ownership, 'duplicate source ownership')
                ownership[source['module']] = (package['id'], source)
                count += 1
        require(count == anchor['modules'], 'snapshot module count mismatch')
    require(len(packages) == 27 and len(ownership) == 96, 'combined fixed ownership mismatch')

    old_modules = {}
    for anchor in plan['existing_provider_plans']:
        old = json.loads(checked(anchor['path'], anchor['sha256'], Path('.lake')))
        require(len(old['module']) == old['module_count'] == anchor['module_count'], 'prior scope mismatch')
        for item in old['module']:
            require(item['source_module'] not in old_modules, 'prior source collision')
            old_modules[item['source_module']] = (anchor, item)
    pending85 = []
    provider_targets = {}
    for item in plan['referenced_prior_mapping']:
        anchor, old = old_modules[item['source_module']]
        for key in ['source', 'source_sha256', 'target_module', 'target', 'normalized_sha256']:
            require(item[key] == old[key], 'prior mapping mismatch: ' + key)
        require(item['plan'] == anchor['path'] and item['plan_sha256'] == anchor['sha256'], 'prior plan mismatch')
        checked(item['source'], item['source_sha256'], Path('.lake'))
        target = path_for(item['target'], Path('ConjectureD/Analytic'))
        if not os.path.lexists(target):
            require(anchor['module_count'] == 85, 'required109 provider target missing: ' + item['target'])
            pending85.append(item['target'])
            provider_targets[item['target']] = {'status': 'pending85_application', 'expected_sha256': item['normalized_sha256']}
        else:
            checked(item['target'], item['normalized_sha256'], Path('ConjectureD/Analytic'))
            provider_targets[item['target']] = {'status': 'present_hash_verified', 'sha256': item['normalized_sha256']}
    require(len(plan['referenced_prior_mapping']) == 15, 'prior provider count mismatch')

    # External pinned source identity checks never read binaries or run Git/Lean.
    external_checks = {}
    for name, dependency in plan['dag']['external_resolution'].items():
        if dependency['kind'] == 'sealed_prior_normalized_provider':
            target = path_for(dependency['target'], Path('ConjectureD/Analytic'))
            if not os.path.lexists(target):
                require(dependency['target'] in pending85, 'unaccounted pending prior target')
                external_checks[name] = {'status': 'pending85_application', 'expected_sha256': dependency['normalized_sha256']}
            else:
                checked(dependency['target'], dependency['normalized_sha256'], Path('ConjectureD/Analytic'))
                external_checks[name] = {'status': 'present_hash_verified', 'sha256': dependency['normalized_sha256']}
            continue
        location = Path(dependency['source'])
        if not location.is_absolute():
            location = path_for(str(location))
        require(location.is_file(), 'external source missing: ' + str(location))
        payload = location.read_bytes()
        expected = dependency.get('sha256')
        blob = dependency.get('git_blob_sha1')
        require(expected or blob, 'external provider lacks exact source identity: ' + name)
        if expected:
            require(sha(payload) == expected, 'external SHA256 mismatch: ' + name)
        if blob:
            actual = hashlib.sha1(b'blob ' + str(len(payload)).encode() + b'\0' + payload).hexdigest()
            require(actual == blob, 'external pinned Git blob mismatch: ' + name)
        external_checks[name] = {'status': 'source_hash_verified', 'sha256': sha(payload), 'git_blob_sha1': blob}

    prepared = []
    source_names = set()
    targets = set()
    total_edits = 0
    for item in plan['module']:
        name = item['source_module']
        require(name not in source_names, 'duplicate module in plan')
        source_names.add(name)
        package, source = ownership[name]
        require((item['source_package'], item['source'], item['source_sha256']) ==
                (package, source['path'], source['sha256']), 'source ownership mismatch')
        require(item['target_module'] == 'ConjectureD.Analytic.' + name.replace('Scratch', ''), 'target name mismatch')
        require(item['target'] == item['target_module'].replace('.', '/') + '.lean', 'target path mismatch')
        target = path_for(item['target'], Path('ConjectureD/Analytic'))
        require(target not in targets, 'duplicate target')
        targets.add(target)
        require(not os.path.lexists(target), 'target exists: ' + item['target'])
        require(target.parent.is_dir(), 'target parent must already exist')
        payload, count = replay(item, checked(item['source'], item['source_sha256'], Path('.lake')))
        total_edits += count
        prepared.append((target, payload))
    require(source_names == set(ownership), 'not exact96 ownership')
    require(total_edits == plan['normalization_counts']['token_occurrences'] == 459, 'token count mismatch')

    receipt_name = args.receipt or ('apply-' if args.apply else 'dry-run-') + datetime.now(timezone.utc).strftime('%Y%m%dT%H%M%SZ') + '-' + uuid.uuid4().hex[:12] + '.json'
    require(Path(receipt_name).name == receipt_name and receipt_name.endswith('.json'), 'invalid receipt name')
    receipt_path = application / receipt_name
    require(not os.path.lexists(receipt_path), 'receipt exists; choose a new name')
    result = {'schema_version': 1,
              'status': 'apply_blocked_pending85' if args.apply and pending85 else
                        'apply_started' if args.apply else
                        'dry_run_plan_valid_pending85_not_ready_to_apply' if pending85 else 'dry_run_ready_not_applied',
              'created_utc': datetime.now(timezone.utc).isoformat(), 'unit_root': str(unit),
              'plan_sha256': PLAN_SHA256, 'seal_sha256': SEAL_SHA256, 'script_sha256': sha(Path(__file__).read_bytes()),
              'operational_fields_sha256': digest, 'verified_input_sha256': verified,
              'new_modules': len(prepared), 'package_count': len(packages), 'token_occurrences': total_edits,
              'all_normalized_hashes_match': True, 'all_targets_absent_at_validation': True,
              'pending85_provider_targets': sorted(set(pending85)), 'provider_targets': provider_targets,
              'external_provider_source_checks': external_checks, 'ready_to_apply_provider_files': not pending85,
              'applied': False, 'apply_explicitly_requested': args.apply,
              'external_workflow': 'Root must first push109 and apply/build85. This script does not certify pushes/builds.',
              'validation_scope': 'Exact source/plan/review identities and UTF16 replay; no Lean build/export, binary read, root or existing-source edit.',
              'predicted_target_sha256': {str(t.relative_to(unit)): sha(b) for t, b in prepared},
              'written_source_sha256': {}}
    with receipt_path.open('xb') as stream:
        stream.write(encode_json(result)); stream.flush(); os.fsync(stream.fileno())
    sync_directory(application)

    def update_receipt():
        temporary = receipt_path.with_name(receipt_path.name + '.' + uuid.uuid4().hex + '.tmp')
        with temporary.open('xb') as stream:
            stream.write(encode_json(result)); stream.flush(); os.fsync(stream.fileno())
        os.replace(temporary, receipt_path)
        sync_directory(application)

    if args.apply:
        require(not pending85, 'application blocked until all85 provider targets exist with exact hashes; receipt retained')
        current_target = None
        try:
            for target, payload in prepared:
                current_target = str(target.relative_to(unit))
                with target.open('xb') as stream:
                    stream.write(payload); stream.flush(); os.fsync(stream.fileno())
                sync_directory(target.parent)
                actual = sha(target.read_bytes())
                require(actual == sha(payload), 'post-write target hash mismatch')
                result['written_source_sha256'][current_target] = actual
                update_receipt()
            result['applied'] = True
            result['status'] = 'applied_and_hash_verified'
            update_receipt()
        except BaseException as error:
            result['status'] = 'apply_failed_possible_partial_targets_retained'
            result['error'] = type(error).__name__ + ': ' + str(error)
            result['current_target'] = current_target
            fallback = {'status': result['status'], 'original_error': result['error'],
                        'receipt': str(receipt_path.relative_to(unit)), 'current_target': current_target,
                        'known_written_source_sha256': dict(result['written_source_sha256']),
                        'all_targets_hash_verified': len(result['written_source_sha256']) == len(prepared), 'files_retained': True}
            try:
                update_receipt()
            except BaseException as receipt_error:
                fallback['receipt_update_error'] = type(receipt_error).__name__ + ': ' + str(receipt_error)
            try:
                print(json.dumps(fallback, ensure_ascii=False), file=sys.stderr, flush=True)
            except BaseException:
                pass  # Preserve the original apply error even if stderr also fails.
            raise
    print(json.dumps({'status': result['status'], 'applied': result['applied'], 'new_modules': len(prepared),
                      'pending85': len(set(pending85)), 'ready_to_apply_provider_files': not pending85,
                      'receipt': str(receipt_path.relative_to(unit)), 'receipt_sha256': sha(receipt_path.read_bytes()),
                      'script_sha256': result['script_sha256']}, indent=2))


if __name__ == '__main__':
    try:
        main()
    except Exception as error:
        try:
            print(type(error).__name__ + ': ' + str(error), file=sys.stderr)
        except BaseException:
            pass
        raise SystemExit(1)
