import json, os, subprocess, time,hashlib,difflib,sys
from pathlib import Path
root=Path(__file__).resolve().parent
unit=root.parent.parent
manifest=json.loads((root/'source-manifest.json').read_text())
base_path=subprocess.check_output(['/Users/Reiko/.elan/bin/lake','env','printenv','LEAN_PATH'],cwd=unit,text=True).strip()
out=root/'.lake/build/lib/lean'
logs=root/'port-log';logs.mkdir(exist_ok=True)
env=dict(os.environ,LEAN_PATH=str(out)+':'+base_path)
stamp_path=root/'port-stamps.json'
fresh='--fresh' in sys.argv
stamps=json.loads(stamp_path.read_text()) if stamp_path.exists() and not fresh else {}
fingerprints={};report=[];patch=[]
run_id=str(time.time_ns())
for path in manifest['sha256']:
 old=(root/'original'/path).read_text();new=(root/path).read_text()
 if old!=new:patch.extend(difflib.unified_diff(old.splitlines(True),new.splitlines(True),fromfile='a/'+path,tofile='b/'+path))
(root/'lean434.patch').write_text(''.join(patch))
for index,module in enumerate(manifest['topological_order']):
 source=root/(module.replace('.','/')+'.lean');output=out/(module.replace('.','/')+'.olean')
 source_hash=hashlib.sha256(source.read_bytes()).hexdigest()
 fingerprint=hashlib.sha256(json.dumps([source_hash,[fingerprints[x] for x in manifest['imports'][module]],'lean4.34','mathlib5ed2965']).encode()).hexdigest()
 fingerprints[module]=fingerprint
 if not fresh and not stamp_path.exists() and index<8 and output.exists() and source_hash==manifest['sha256'][str(source.relative_to(root))]:stamps[module]=fingerprint
 if stamps.get(module)==fingerprint and output.exists():
  report.append({'module':module,'exit':0,'cached':True,'fingerprint':fingerprint});continue
 output.parent.mkdir(parents=True,exist_ok=True)
 command=['/Users/Reiko/.elan/bin/lean','-DautoImplicit=false','-DrelaxedAutoImplicit=false','-o',str(output),str(source)]
 start=time.monotonic();result=subprocess.run(command,cwd=root,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT);elapsed=time.monotonic()-start
 log=logs/(run_id+'-'+module+'.log');log.write_text(result.stdout)
 entry={'module':module,'command':command,'exit':result.returncode,'seconds':elapsed,'log':str(log.relative_to(root)),'source_sha256':source_hash,'fingerprint':fingerprint}
 report.append(entry)
 with (root/'port-history.jsonl').open('a') as f:f.write(json.dumps(entry)+'\n')
 if result.returncode==0:stamps[module]=fingerprint
 stamp_path.write_text(json.dumps(stamps,indent=2)+'\n')
 (root/'port-report.json').write_text(json.dumps({'toolchain':'leanprover/lean4:v4.34.0','mathlib':'5ed2965256430c3649e86755f9576b54eca72435','entries':report,'status':'failed' if result.returncode else 'running'},indent=2)+'\n')
 print(f'{index+1}/{len(manifest["topological_order"])} exit={result.returncode} {elapsed:.2f}s {module}',flush=True)
 if result.returncode:
  print(result.stdout,flush=True);raise SystemExit(result.returncode)
(root/'port-report.json').write_text(json.dumps({'toolchain':'leanprover/lean4:v4.34.0','mathlib':'5ed2965256430c3649e86755f9576b54eca72435','entries':report,'status':'complete'},indent=2)+'\n')
print('COMPATIBILITY_BUILD_COMPLETE',flush=True)
