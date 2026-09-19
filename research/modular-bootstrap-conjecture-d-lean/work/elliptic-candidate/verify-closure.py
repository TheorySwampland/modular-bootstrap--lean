import json, os, subprocess, time
from pathlib import Path
root=Path(__file__).resolve().parent
unit=root.parent.parent
manifest=json.loads((root/'source-manifest.json').read_text())
base_path=subprocess.check_output(['/Users/Reiko/.elan/bin/lake','env','printenv','LEAN_PATH'],cwd=unit,text=True).strip()
out=root/'.lake/build/lib/lean'
out.mkdir(parents=True,exist_ok=True)
logs=root/'log'
logs.mkdir(exist_ok=True)
env=dict(os.environ,LEAN_PATH=str(out)+':'+base_path)
report=[]
for index,module in enumerate(manifest['topological_order']):
 source=root/(module.replace('.','/')+'.lean')
 output=out/(module.replace('.','/')+'.olean')
 output.parent.mkdir(parents=True,exist_ok=True)
 command=['/Users/Reiko/.elan/bin/lean','-DautoImplicit=false','-DrelaxedAutoImplicit=false','-o',str(output),str(source)]
 start=time.monotonic()
 result=subprocess.run(command,cwd=root,env=env,text=True,stdout=subprocess.PIPE,stderr=subprocess.STDOUT)
 elapsed=time.monotonic()-start
 (logs/(module+'.log')).write_text(result.stdout)
 report.append({'module':module,'command':command,'exit':result.returncode,'seconds':elapsed,'log':'log/'+module+'.log'})
 (root/'compatibility-report.json').write_text(json.dumps({'toolchain':'leanprover/lean4:v4.34.0','mathlib':'5ed2965256430c3649e86755f9576b54eca72435','entries':report},indent=2)+'\n')
 print(f'{index+1}/{len(manifest["topological_order"])} exit={result.returncode} {elapsed:.2f}s {module}',flush=True)
 if result.returncode:
  print(result.stdout,flush=True)
  raise SystemExit(result.returncode)
print('COMPATIBILITY_BUILD_COMPLETE',flush=True)
