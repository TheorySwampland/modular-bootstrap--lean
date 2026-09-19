from pathlib import Path
import subprocess,os,json,datetime,time,hashlib
u=Path.cwd().resolve();p=u/'.lake/poincare-continuation-promotion/type-supplement'
assert not os.environ.get('LEAN_PATH') and not os.environ.get('LEAN_SRC_PATH')
lake=['lake','--packages',str(u/'.lake/package-overrides.json'),'env']
records=[]
for label,args in [('lean-path',['printenv','LEAN_PATH']),('lean-version',['lean','--version']),('type-export',['lean',str(p/'Export.lean')])]:
 cmd=lake+args;start=time.monotonic();t=datetime.datetime.now(datetime.timezone.utc).isoformat()
 with (p/(label+'.stdout')).open('xb') as out,(p/(label+'.stderr')).open('xb') as err:
  proc=subprocess.run(cmd,cwd=u,stdout=out,stderr=err,check=False)
 rec={'label':label,'argv':cmd,'cwd':str(u),'started_utc':t,'duration_seconds':time.monotonic()-start,'exit_code':proc.returncode}
 records.append(rec)
 (p/'command-record.json').write_text(json.dumps({'commands':records,'ambient_lean_path':None,'ambient_lean_src_path':None,'outputs_requested':'stdout/stderr only; no -o, build, rehash, cache or axiom export'},indent=2)+'\n')
 print(label,proc.returncode,flush=True)
 if proc.returncode:raise SystemExit(proc.returncode)
