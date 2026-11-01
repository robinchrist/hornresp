"""Bounded original full-chart-phase gate with actual supplied rounding."""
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
paths=[ROOT/p for p in ('hornresp_phase_processing.py','hornresp_phase.py','hornresp_rounding.py',
        'hornresp_math.py','tools/native_oracle.c','tests/test_runtime_phase.py',
        'analysis/initial/extracted/Hornresp.exe','analysis/initial/extracted/Msvbvm60.dll',
        'analysis/vb6-current/pass-6/010fa3b0.c','analysis/runtime/kb924053/manifest.json',
        'analysis/recovery/runtime-rounding/native_host.c',
        'analysis/recovery/runtime-rounding/fp-control-startup.asm',
        'analysis/recovery/runtime-rounding/fp-control-startup.json')]
paths += [OUT/p for p in ('build.py','native_oracle.c','native_host.c','validate.py','HANDOFF.md')]
paths += [p for p in (OUT/'native').iterdir() if p.is_file()]
paths += [ROOT/'analysis/recovery/runtime-rounding/native/vb-image.bin',ROOT/'analysis/recovery/runtime-rounding/native/runtimes.json']
paths += list((ROOT/'analysis/recovery/runtime-rounding/native').glob('*.dll.image.bin'))
hashes={str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in paths}
run=subprocess.run;calls=[]
def record(*args,**kwargs):
    result=run(*args,**kwargs)
    if args and str(args[0][0]).endswith('/runtime-phase/native/oracle'):
        packet=kwargs['input'];op,*inputs=struct.unpack('<I12d',packet)
        calls.append(dict(runtime=Path(args[0][2]).name,operation=op,input=inputs,
            input_hex=packet.hex(),returncode=result.returncode,
            output=list(struct.unpack('<10d',result.stdout)),output_hex=result.stdout.hex()))
    return result
stream=io.StringIO()
with patch('subprocess.run',record):
    result=unittest.TextTestRunner(stream=stream,verbosity=2).run(unittest.defaultTestLoader.loadTestsFromName('test_runtime_phase'))
(OUT/'test-report.txt').write_text(stream.getvalue())
assert all(hashlib.sha256((ROOT/p).read_bytes()).hexdigest()==h for p,h in hashes.items())
receipt=dict(time_utc=datetime.now(timezone.utc).isoformat(),command='python analysis/recovery/runtime-phase/validate.py',
    complete=result.wasSuccessful() and not result.skipped,tests=result.testsRun,native_calls=len(calls),
    failures=[(str(t),detail) for t,detail in result.failures+result.errors],skipped=result.skipped,
    scope='Original10fa3b0 extrapolation/fixed unwrap/full excess-phase processing with actual supplied rounding',
    limitations=['Bounded six-row prepared charts and numeric Variant/Redim stubs; no Windows UI/startup.',
                 'All six supplied OLEAUT32 builds; actual installed OS version not established.',
                 'Explicit nearest53 environment; public missing/degenerate SPL-window rejection is a restriction.'],
    rel_tol=2e-12,abs_tol=2e-12,hashes=hashes,calls=calls)
(OUT/'validation.json').write_text(json.dumps(receipt,indent=2,allow_nan=False)+'\n')
print(stream.getvalue());print(f'{len(calls)} original phase calls; complete={receipt["complete"]}')
sys.exit(not receipt['complete'])
