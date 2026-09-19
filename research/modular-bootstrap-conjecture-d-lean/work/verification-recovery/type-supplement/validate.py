from pathlib import Path
import json,hashlib,re,datetime
u=Path.cwd().resolve();p=u/'.lake/poincare-continuation-promotion/type-supplement'
sha=lambda q:hashlib.file_digest(q.open('rb'),'sha256').hexdigest()
before=json.loads((p/'before.json').read_text());commands=json.loads((p/'command-record.json').read_text())
assert len(commands['commands'])==3 and all(r['exit_code']==0 for r in commands['commands'])
assert (p/'type-export.stderr').stat().st_size==0
for rel,r in before['identity'].items():assert sha(u/rel)==r['sha256'] and (u/rel).stat().st_size==r['bytes']
assert sha(p/'Export.lean')==before['driver_sha256']
records=[];module_records=[];count=None
with (p/'type-export.stdout').open() as f:
 for line in f:
  if line.startswith('TYPE_SUPPLEMENT\t'):records.append(json.loads(line.split('\t',1)[1]))
  elif line.startswith('TYPE_SUPPLEMENT_MODULE\t'):module_records.append(json.loads(line.split('\t',1)[1]))
  elif line.startswith('TYPE_SUPPLEMENT_COUNT\t'):count=int(line.split('\t',1)[1])
  else:raise AssertionError(('unexpected output',line[:300]))
assert count==4 and [r['name'] for r in records]==before['declarations']
metadata=[]
(p/'type').mkdir()
for i,r in enumerate(records,1):
 assert r['module']=='ConjectureD.Analytic.LocalPoissonProjection'
 t=r['complete_type'];assert not re.search(r'⋯|…|\.{3}|<proof>|sorryAx',t)
 assert t.strip() and 'ConjectureD.Analytic.LocalPoisson.jetOperator' in t
 typ=p/'type'/f'{i:02d}.txt';typ.write_text(t+'\n')
 metadata.append({k:v for k,v in r.items() if k!='complete_type'}|{'path':str(typ.relative_to(p)),'complete_type_sha256':hashlib.sha256(t.encode()).hexdigest(),'complete_type_bytes':len(t.encode()),'complete_type_characters':len(t),'storage_sha256':sha(typ),'omission_matches':[]})
assert {r['module'] for r in module_records}=={'ConjectureD','ConjectureD.Analytic.LocalPoissonProjection'}
for r in module_records:
 expected=u/Path(*r['module'].split('.')).with_suffix('.lean');assert Path(r['source']).resolve()==expected
 expected_obj=u/'.lake/build/lib/lean'/Path(*r['module'].split('.')).with_suffix('.olean');assert Path(r['olean']).resolve()==expected_obj
 r['source_sha256']=sha(expected);r['olean_sha256']=sha(expected_obj)
identity_path=u/'.lake/poincare-continuation-promotion/audit-crash/source-identity.json';identity=json.loads(identity_path.read_text())
source_refs=['ConjectureD.lean','ConjectureD/Analytic/LocalPoissonProjection.lean','ConjectureD/Analytic/LocalPoissonJet.lean']
for rel in source_refs:assert sha(u/rel)==identity['source_content_sha256'][rel]
original=json.loads((p/'original/index-selection.json').read_text())
for r in original['selected']:
 assert sha(Path(r['original_path']))==sha(p/r['preserved_path'])==r['index_record']['sha256']
result={'status':'four_type_supplement_checked_full_audit_still_incomplete','checked_at_utc':datetime.datetime.now(datetime.timezone.utc).isoformat(),'declaration_count':4,'records':metadata,'module_bindings':module_records,'current_identity_before_after_unchanged':True,'source_identity_receipt':str(identity_path),'source_identity_receipt_sha256':sha(identity_path),'three_selected_sources_match_recovered_promotion_identity':True,'flags':before['flags'],'pretty_width':before['pretty_width'],'stdout_sha256':sha(p/'type-export.stdout'),'stdout_bytes':(p/'type-export.stdout').stat().st_size,'stderr_bytes':0,'diagnostics':0,'omissions':0,'axiom_exports_performed':0,'definition_exports_performed':0,'builds_performed':0,'scope':'Only the four missing complete_type fields. Original compressed shards preserved untouched. Current canonical ConjectureD source/object environment, not backup81 or scratch. No full109 audit pass inferred.'}
(p/'validation.json').write_text(json.dumps(result,indent=2)+'\n')
print(json.dumps({'status':result['status'],'types':4,'stdout_bytes':result['stdout_bytes'],'records':[{k:r[k] for k in ['name','complete_type_bytes','complete_type_sha256']} for r in metadata]},indent=2))
