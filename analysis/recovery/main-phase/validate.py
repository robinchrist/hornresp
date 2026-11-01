"""Record bounded original-main phase/reference checks with exact source packets."""
from datetime import datetime,timezone
import hashlib
import io
import json
from pathlib import Path
import struct
import subprocess
import sys
import unittest
from unittest.mock import patch
ROOT=Path(__file__).resolve().parents[3]
OUT=Path(__file__).resolve().parent
sys.path[:0]=[str(ROOT),str(ROOT/'tests')]
paths=[ROOT/p for p in ('hornresp_drivers.py','hornresp_phase.py','hornresp_filters.py',
    'hornresp_math.py','tests/test_main_phase_reference.py','tools/native_oracle_host.c',
    'analysis/recovery/drivers_chambers/native_oracle.c',
    'analysis/recovery/drivers_chambers/native/image.bin',
    'analysis/vb6-current/pass-6/010d8070.c',
    'analysis/recovery/drivers_chambers/10d8070.asm',
    'analysis/initial/extracted/Hornresp.exe')]
paths += [OUT/p for p in ('build.py','native_oracle.c','validate.py','HANDOFF.md')]
paths += [p for p in (OUT/'native').iterdir() if p.is_file()]
hashes={str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in paths}
run=subprocess.run;calls=[]
def record(*args,**kwargs):
    result=run(*args,**kwargs)
    if args and str(args[0][0]).endswith('/main-phase/native/oracle'):
        packet=kwargs['input'];operation,*inputs=struct.unpack('<I12d',packet)
        calls.append(dict(operation=operation,input=inputs,input_hex=packet.hex(),returncode=result.returncode,
                          output=list(struct.unpack('<10d',result.stdout)),output_hex=result.stdout.hex()))
    return result
stream=io.StringIO()
with patch('subprocess.run',record):
    result=unittest.TextTestRunner(stream=stream,verbosity=2).run(unittest.defaultTestLoader.loadTestsFromName('test_main_phase_reference'))
(OUT/'test-report.txt').write_text(stream.getvalue())
assert all(hashlib.sha256((ROOT/p).read_bytes()).hexdigest()==h for p,h in hashes.items())
receipt=dict(time_utc=datetime.now(timezone.utc).isoformat(),command='python analysis/recovery/main-phase/validate.py',
    complete=result.wasSuccessful() and not result.skipped,tests=result.testsRun,native_calls=len(calls),
    failures=[(str(t),detail) for t,detail in result.failures+result.errors],skipped=result.skipped,
    scope='Original general-main source reference, current counts, loaded filter metadata and front/combined final phase',
    limitations=['Prepared acoustic load and filter boundaries with numeric VB stubs, no Windows/UI startup.',
                 'Native driver Q enters an identity acoustic continuation before original phase blocks; topology propagation is a separate composition.',
                 'Prepared nominal resistance and fixed.5mH coil/.1ohm source resistance; no new rounding claims.'],
    rel_tol=2e-12,abs_tol=2e-14,hashes=hashes,calls=calls)
(OUT/'validation.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(stream.getvalue());print(f'{len(calls)} original main-phase calls; complete={receipt["complete"]}')
sys.exit(not receipt['complete'])
