"""Run original-runtime rounding checks and bind exact source/input/output bytes."""
from datetime import datetime,timezone
import hashlib
import io
import json
import math
from pathlib import Path
import struct
import subprocess
import sys
import unittest
from unittest.mock import patch

ROOT=Path(__file__).resolve().parents[3]
OUT=Path(__file__).resolve().parent
sys.path[:0]=[str(ROOT),str(ROOT/'tests')]
paths=[ROOT/'hornresp_rounding.py',ROOT/'tests/test_runtime_rounding.py',
       ROOT/'analysis/initial/extracted/Msvbvm60.dll',
       ROOT/'analysis/runtime/kb924053/manifest.json']
paths += [OUT/name for name in ('native_oracle.c','native_host.c','build.py','validate.py','HANDOFF.md')]
paths += [p for p in (OUT/'native').iterdir() if p.is_file()]
paths += list((ROOT/'analysis/runtime/kb924053/members').glob('*.dll'))
hashes={str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in paths}
run=subprocess.run
calls=[]
def safe(value):
    return repr(value) if not math.isfinite(value) else value

def record(*args,**kwargs):
    result=run(*args,**kwargs)
    if args and str(args[0][0]).endswith('/runtime-rounding/native/oracle'):
        packet=kwargs['input']; operation,*inputs=struct.unpack('<I12d',packet)
        calls.append(dict(runtime=Path(args[0][2]).name,operation=operation,
            input=[safe(v) for v in inputs],input_hex=packet.hex(),returncode=result.returncode,
            output=[safe(v) for v in struct.unpack('<10d',result.stdout)],output_hex=result.stdout.hex()))
    return result
stream=io.StringIO()
with patch('subprocess.run',record):
    result=unittest.TextTestRunner(stream=stream,verbosity=2).run(unittest.defaultTestLoader.loadTestsFromName('test_runtime_rounding'))
(OUT/'test-report.txt').write_text(stream.getvalue())
assert all(hashlib.sha256((ROOT/p).read_bytes()).hexdigest()==h for p,h in hashes.items())
receipt=dict(time_utc=datetime.now(timezone.utc).isoformat(),command='python analysis/recovery/runtime-rounding/validate.py',
    complete=result.wasSuccessful() and not result.skipped,tests=result.testsRun,native_calls=len(calls),
    failures=[(str(t),detail) for t,detail in result.failures+result.errors],skipped=result.skipped,
    scope='Six supplied OLEAUT32 VarR8Round/VarRound and supplied VB rtcRound, exact native rounding under explicit x87 environments',
    limitations=['Original arithmetic and supplied VB wrapper, no Windows startup or DLL initialization.',
                 'Contained VB PC53 initializer executed; global application startup control word is not established.',
                 'Public API is nearest53; inherited24/64 precision and directed modes are separately observed.',
                 'Supplied OS-specific versions only; actual installed OLEAUT32 version remains unknown.',
                 'HRESULT errors tested directly; VB error-raising exception path not executed.'],
    hashes=hashes,calls=calls)
(OUT/'validation.json').write_text(json.dumps(receipt,indent=2,allow_nan=False)+'\n')
print(stream.getvalue());print(f'{len(calls)} original runtime calls; complete={receipt["complete"]}')
sys.exit(not receipt['complete'])
