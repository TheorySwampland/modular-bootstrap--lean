from pathlib import Path
import json,gzip,hashlib,shutil,datetime
u=Path.cwd().resolve();p=u/'.lake/poincare-continuation-promotion/type-supplement';vp=p/'validation.json';v=json.loads(vp.read_text());original=vp.read_bytes();(p/'validation-raw.json').write_bytes(original)
def digest(q):
 with q.open('rb') as f:return hashlib.file_digest(f,'sha256').hexdigest()
paths=[(p/'type-export.stdout',v['stdout_sha256'])]+[(p/r['path'],r['storage_sha256']) for r in v['records']]
records=[]
for raw,expected in paths:
 assert digest(raw)==expected
 gz=raw.with_name(raw.name+'.gz');assert not gz.exists()
 with raw.open('rb') as src,gz.open('xb') as dst:
  with gzip.GzipFile(filename='',mode='wb',fileobj=dst,compresslevel=1,mtime=0) as enc:
   shutil.copyfileobj(src,enc,length=1<<20)
 h=hashlib.sha256();n=0
 with gzip.open(gz,'rb') as dec:
  for block in iter(lambda:dec.read(1<<20),b''):h.update(block);n+=len(block)
 assert h.hexdigest()==expected and n==raw.stat().st_size
 rec={'raw_path':str(raw.relative_to(p)),'path':str(gz.relative_to(p)),'encoding':'gzip','compression_level':1,'decoded_sha256':expected,'decoded_bytes':n,'stored_sha256':digest(gz),'stored_bytes':gz.stat().st_size,'decoded_hash_and_crc_verified':True}
 records.append(rec)
 print(rec['path'],rec['stored_bytes'],'decoded',n,flush=True)
 # Only newly generated uncompressed supplement output is removed after exact lossless validation.
 # Original audit shards and preserved original copies are never modified.
 raw.unlink()
for r in v['records']:
 storage=next(x for x in records if x['raw_path']==r['path']);r['raw_path']=r['path'];r['path']=storage['path'];r['encoding']='gzip';r['decoded_storage_sha256']=r.pop('storage_sha256');r['storage_sha256']=storage['stored_sha256'];r['stored_bytes']=storage['stored_bytes'];r['decoded_storage_bytes']=storage['decoded_bytes']
v['stdout_storage']=records[0];v['raw_validation_sha256']=hashlib.sha256(original).hexdigest();v['storage_note']='Original byte streams are preserved losslessly in gzip. Only freshly generated uncompressed supplement stdout/type files were removed after decoded byte/hash and gzip CRC validation. Original audit shards remain untouched.'
vp.write_text(json.dumps(v,indent=2)+'\n')
(p/'compressed-storage.json').write_text(json.dumps({'status':'lossless_storage_verified','created_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'files':records},indent=2)+'\n')
