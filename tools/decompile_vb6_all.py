"""Check every known procedure afresh in three isolated IDA batch copies."""
import datetime,hashlib,json,shutil,subprocess,sys,time
from pathlib import Path
root=Path(__file__).resolve().parents[1]
database=Path(sys.argv[1]).resolve();ida=Path(sys.argv[2]).resolve();out=database.parent
assert database.is_file() and ida.is_file() and not (out/'full-results.json').exists()
hashfile=lambda p:hashlib.sha256(p.read_bytes()).hexdigest()
digest=hashfile(database)
rows=json.loads((root/'analysis/initial/evidence/vb6-function-boundaries.json').read_text())['functions']
rows+=json.loads((root/'analysis/initial/evidence/vb6-extra-procedures.json').read_text())
assert len(rows)==3006 and len({r['function'] for r in rows})==len(rows)
# Start the largest procedures first; squared sizes distribute expensive routines.
shards=[[] for _ in range(3)];weights=[0]*3
for row in sorted(rows,key=lambda r:int(r['end'],16)-int(r['function'],16),reverse=True):
 slot=min(range(3),key=lambda n:weights[n]);shards[slot].append(row['function'])
 weights[slot]+=(int(row['end'],16)-int(row['function'],16))**2
assert {a for shard in shards for a in shard}=={r['function'] for r in rows}
run=out/('fresh-check-'+datetime.datetime.now(datetime.timezone.utc).strftime('%Y%m%dT%H%M%SZ'))
run.mkdir();workers=[]
for number,targets in enumerate(shards):
 folder=run/f'worker-{number+1}';folder.mkdir();copy=folder/database.name
 shutil.copy2(database,copy);assert hashfile(copy)==digest
 (folder/'targets.json').write_text(json.dumps(dict(database_sha256=digest,functions=targets),indent=2)+'\n')
 command=[str(ida),'-a','-A','-L'+str(folder/'ida.log'),'-S'+str(root/'tools/decompile_vb6_shard.py'),str(copy)]
 workers.append(dict(folder=folder,command=command))
assert hashfile(database)==digest
print(json.dumps(dict(run=str(run),database_sha256=digest,targets=list(map(len,shards)))),flush=True)
processes=[]
try:
 for worker in workers:
  processes.append(subprocess.Popen(worker['command'],cwd=root,stdout=subprocess.DEVNULL,stderr=subprocess.STDOUT))
 previous=None
 while True:
  codes=[p.poll() for p in processes]
  if codes!=previous:
   (run/'workers.json').write_text(json.dumps(dict(exit_codes=codes),indent=2)+'\n');previous=codes
  if all(c is not None for c in codes):break
  time.sleep(1)
finally:
 for process in processes:
  if process.poll() is None:process.terminate()
 for process in processes:
  if process.poll() is None:process.wait()
assert all(code in (0,2) for code in codes),codes
results=[]
for worker,targets in zip(workers,shards):
 found=json.loads((worker['folder']/'results.json').read_text())
 assert len(found)==len(targets) and {r['function'] for r in found}==set(targets)
 results.extend(found)
 for row in found:
  if not row.get('decompiled'):continue
  filename=f"{int(row['function'],16):08x}.c";destination=out/filename
  assert not destination.exists()
  shutil.copy2(worker['folder']/filename,destination)
assert len(results)==3006 and len({r['function'] for r in results})==3006
assert hashfile(database)==digest
with (out/'full-results.json').open('x') as handle:json.dump(results,handle,indent=2);handle.write('\n')
bad=[r['function'] for r in results if not r.get('decompiled') or any(w['id'] in (12,38) for w in r.get('warnings',[]))]
receipt=dict(database_sha256=digest,run=str(run.relative_to(root)),functions=len(results),worker_exit_codes=codes,failed_functions=bad,passed=not bad)
(out/'fresh-decompilation.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(json.dumps(receipt),flush=True)
sys.exit(2 if bad else 0)
