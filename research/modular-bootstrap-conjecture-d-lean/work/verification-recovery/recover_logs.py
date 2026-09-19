"""Complete only the previously unperformed saved-log readback."""
from pathlib import Path
import gzip,hashlib,importlib.util,json,os,sys
from datetime import datetime,timezone
unit=Path.cwd().resolve();packet=unit/'.lake/poincare-continuation-promotion/audit-crash';output=unit/'work/verification'
receipt=packet/'log-recovery.json';assert not receipt.exists()
candidate=unit/'.lake/verification-crash-next/artifact/verification_artifact.py'
assert hashlib.sha256(candidate.read_bytes()).hexdigest()=='ce98cdbfffef2856217ab111928d20be5542c9b5c1f38ee0e935b1db65c9b0d9'
spec=importlib.util.spec_from_file_location('artifact_log_candidate',candidate);artifact=importlib.util.module_from_spec(spec);sys.modules[spec.name]=artifact;spec.loader.exec_module(artifact)
error=None
logs=[]
try:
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
except BaseException as failure:
    error=type(failure).__name__+': '+str(failure)
result={'status':'saved_log_recovery_passed' if error is None else 'saved_log_recovery_failed','checked_at_utc':datetime.now(timezone.utc).isoformat(),'python':sys.version,'checked_log_count':len(logs),'logs':logs,'error':error,'current_path':str(p) if 'p' in globals() else None,'current_separator_count':separators if 'separators' in globals() else None,'scope':'One full byte/CRC/unique-separator read of the371 saved command logs. Recovered metadata is derived from retained bytes; original exit statuses and durations remain unavailable. No declaration payload or reconstructed-array hash was reread. No full verifier or Lean command was run.','script_sha256':hashlib.sha256(Path(__file__).read_bytes()).hexdigest()}
with receipt.open('x') as f:
    json.dump(result,f,indent=2);f.write('\n');f.flush();os.fsync(f.fileno())
print(json.dumps({'status':result['status'],'checked_log_count':len(logs),'decoded_bytes':sum(r['decoded_bytes'] for r in logs),'error':error,'receipt_sha256':hashlib.sha256(receipt.read_bytes()).hexdigest()},indent=2),flush=True)
raise SystemExit(0 if error is None else 1)
