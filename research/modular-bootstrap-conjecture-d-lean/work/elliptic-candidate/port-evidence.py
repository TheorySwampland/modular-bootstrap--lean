import hashlib, json, re
from pathlib import Path
root = Path(__file__).resolve().parent
sha = lambda b: hashlib.sha256(b).hexdigest()
manifest = json.loads((root / 'source-manifest.json').read_text())
report = json.loads((root / 'port-report.json').read_text())
assert report['status'] == 'complete'
initial = json.loads((root / 'compatibility-report.json').read_text())['entries']
history = [json.loads(s) for s in (root / 'port-history.jsonl').read_text().splitlines()]
stamps = json.loads((root / 'port-stamps.json').read_text())

def code_only(text):
    out = []; i = 0; depth = 0; quoted = False
    while i < len(text):
        if depth:
            if text.startswith('/-', i): depth += 1; i += 2
            elif text.startswith('-/', i): depth -= 1; i += 2
            else:
                if text[i] == '\n': out.append('\n')
                i += 1
        elif quoted:
            if text[i] == '\\': i += 2
            elif text[i] == '"': quoted = False; out.append(' '); i += 1
            else:
                if text[i] == '\n': out.append('\n')
                i += 1
        elif text.startswith('/-', i): depth = 1; out.append(' '); i += 2
        elif text.startswith('--', i):
            j = text.find('\n', i)
            i = len(text) if j < 0 else j
        elif text[i] == '"': quoted = True; out.append(' '); i += 1
        else: out.append(text[i]); i += 1
    assert depth == 0 and not quoted
    return ''.join(out)

fingerprints = {}; entries = []; patched_hashes = {}; trust = []; build_log = []
for index, module in enumerate(manifest['topological_order'], 1):
    relative = module.replace('.', '/') + '.lean'
    original = (root / 'original' / relative).read_bytes()
    source = (root / relative).read_bytes()
    original_hash = sha(original); source_hash = sha(source)
    assert original_hash == manifest['sha256'][relative]
    patched_hashes[relative] = source_hash
    fingerprint = sha(json.dumps([source_hash,
        [fingerprints[x] for x in manifest['imports'][module]],
        'lean4.34', 'mathlib5ed2965']).encode())
    fingerprints[module] = fingerprint
    assert stamps[module] == fingerprint
    successful = [e for e in history if e['module'] == module and e['exit'] == 0
        and e['source_sha256'] == source_hash and e['fingerprint'] == fingerprint]
    if successful:
        last = successful[-1]
        source_record = 'port-history.jsonl'
    else:
        assert index <= 8 and source_hash == original_hash
        last = next(e for e in initial if e['module'] == module and e['exit'] == 0)
        source_record = 'compatibility-report.json; original source hash and recursive fingerprint verified'
    log = (root / last['log']).read_bytes()
    olean = (root / '.lake/build/lib/lean' / (module.replace('.', '/') + '.olean')).read_bytes()
    cleaned = code_only(source.decode())
    hits = [{'token': m.group(), 'line': cleaned.count('\n', 0, m.start()) + 1}
        for m in re.finditer(r'\b(?:axiom|sorry|admit|sorryAx|native_decide|implemented_by|unsafe|partial)\b', cleaned)]
    if hits: trust.append({'source': relative, 'hits': hits})
    entries.append({'index': index, 'module': module, 'source': relative,
        'original_sha256': original_hash, 'patched_sha256': source_hash,
        'source_changed': source_hash != original_hash, 'compile_exit': 0,
        'recursive_source_fingerprint': fingerprint, 'olean_sha256': sha(olean),
        'successful_record': source_record, 'successful_log': last['log'],
        'successful_log_sha256': sha(log), 'compile_command': last['command'],
        'compile_seconds': last['seconds']})
    build_log.append(f'===== {index}/139 {module} =====\nsource_sha256: {source_hash}\n'
        f'log_sha256: {sha(log)}\nexit: 0\n' + log.decode() + '\n')
assert not trust, trust
(root / 'patched-source-sha256.json').write_text(json.dumps(patched_hashes, indent=2) + '\n')
(root / 'successful-build.log').write_text(''.join(build_log))
audit = json.loads((root / 'audit-command.json').read_text())
assert audit['exit'] == 0
assert 'sorryAx' not in (root / 'Audit.log').read_text()
result = {'status': 'compiled_and_audited', 'module_count': len(entries),
    'original_source_lines': manifest['source_lines'],
    'patched_source_lines': sum(len((root / p).read_text().splitlines()) for p in patched_hashes),
    'changed_file_count': sum(e['source_changed'] for e in entries),
    'upstream_repository': manifest['repository'], 'upstream_commit': manifest['commit'],
    'upstream_archive_sha256': manifest['archive_sha256'], 'license': 'Apache-2.0',
    'upstream_toolchain': 'leanprover/lean4:v4.33.0',
    'upstream_mathlib': 'db584cd6d46c92f209a44c0f1c829460d327499d',
    'target_toolchain': report['toolchain'], 'target_mathlib': report['mathlib'],
    'patch_sha256': sha((root / 'lean434.patch').read_bytes()),
    'audit_source_sha256': sha((root / 'Audit.lean').read_bytes()),
    'audit_output_sha256': sha((root / 'Audit.log').read_bytes()),
    'successful_build_log_sha256': sha((root / 'successful-build.log').read_bytes()),
    'target': 'Homogenization.WeakPoissonEquationOn.exists_hasWeakHessianOn_restrict_hessianCoordL2NormSum_le_of_strict_inner_margin',
    'target_statement_changed': False, 'target_axioms': ['propext', 'Classical.choice', 'Quot.sound'],
    'trust_scan': {'scope': '139 patched sources, comments and strings excluded',
        'tokens': ['axiom','sorry','admit','sorryAx','native_decide','implemented_by','unsafe','partial'],
        'hits': trust},
    'auxiliary_signature_changes': [{'module': 'Homogenization.Sobolev.Foundations.CubeNeumannW22CZ.WeakInteriorDQ.SmoothLimit',
        'declaration': 'Homogenization.tendsto_eLpNorm_zero_of_ae_norm_le_mul_norm',
        'change': 'Added hF : forall n, AEStronglyMeasurable (F n) (volumeMeasureOn U)',
        'reason': 'New eLpNorm is infinity on non-AEStronglyMeasurable functions; a shrinking norm bound alone no longer implies eLpNorm convergence.',
        'discharge': 'The sole call proves measurability by subtracting the existing MemScalarL2 backward quotient and derivative witnesses.',
        'target_impact': 'None; all downstream statements and actual general-forcing weak-Hessian target unchanged.'}],
    'new_helper': {'module': 'EnergyIntegrand',
        'description': 'Restricted AEStronglyMeasurable plus genuine support containment yields global AEStronglyMeasurable by a measurable null hull and zero extension. This preserves both original arbitrary-support eLpNorm equalities.'},
    'scope': 'Interior weak H2 and actual L2 Hessian estimate; no smooth representative, no modular transport, no tracked dependency adoption.',
    'entries': entries}
(root / 'final-port-report.json').write_text(json.dumps(result, indent=2) + '\n')
print(json.dumps({k: result[k] for k in ['status','module_count','changed_file_count','patch_sha256','target_axioms']}, indent=2))
