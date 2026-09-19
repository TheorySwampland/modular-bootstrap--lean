"""Narrow failure inspection; reuse the prior completed storage/hash validation."""
from pathlib import Path
import gzip,hashlib,json,re,sys
from datetime import datetime,timezone
unit=Path.cwd();packet=unit/'.lake/poincare-continuation-promotion/audit-crash';out=unit/'work/verification'
receipt=packet/'content-findings.json';assert not receipt.exists()
idx=json.loads((out/'declaration.json').read_text());bad=[];unsafe=[];omissions=[];count=0
allow={'propext','Classical.choice','Quot.sound'}
for shard in idx['shards']:
 p=out/shard['path'];raw=gzip.decompress(p.read_bytes()) if shard['encoding']=='gzip' else p.read_bytes()
 rows=json.loads(raw)
 for d in rows:
  count+=1
  if set(d['axioms'])-allow:bad.append({'name':d['name'],'module':d['module'],'axioms':d['axioms']})
  if d['unsafe'] or d['partial']:unsafe.append({'name':d['name'],'module':d['module'],'unsafe':d['unsafe'],'partial':d['partial']})
  for field in ('complete_type','review_type','definition','review_definition'):
   value=d.get(field)
   if isinstance(value,str):
    match=re.search(r'⋯|…|\.{3}',value)
    if match:
     omissions.append({'name':d['name'],'module':d['module'],'kind':d['kind'],'source_line':d['source_line'],'field':field,'characters':len(value),'first_offset':match.start(),'first_context':value[max(0,match.start()-120):match.end()+120],'shard':shard['path']})
result={'status':'content_findings_recorded','checked_at_utc':datetime.now(timezone.utc).isoformat(),'declaration_count':count,'forbidden_axioms':bad,'unsafe_or_partial':unsafe,'omissions':omissions,'scope':'Focused content-failure inspection only; previous recovery run completed original index/shard/reconstructed-hash checks before its content assertion. No artifact hash or canonical-array reconstruction was repeated.','previous_attempt_script_sha256':hashlib.sha256((packet/'recover_artifacts.py').read_bytes()).hexdigest(),'previous_console_sha256':hashlib.sha256((packet/'recovery-console.log').read_bytes()).hexdigest()}
receipt.write_text(json.dumps(result,indent=2)+'\n');print(json.dumps(result,indent=2));print('receipt_sha256',hashlib.sha256(receipt.read_bytes()).hexdigest())
