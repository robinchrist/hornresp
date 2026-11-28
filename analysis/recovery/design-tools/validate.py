"""Record the isolated original-x86 design helper comparisons and source hashes."""
import hashlib
import json
from pathlib import Path
import struct
import subprocess
import sys
import time
import unittest

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
sys.path[:0]=[str(ROOT/'tests'),str(ROOT)]
paths=[ROOT/'hornresp_design.py',ROOT/'tests/test_design.py',
       ROOT/'hornresp_rounding.py',ROOT/'analysis/initial/extracted/Hornresp.exe',
       ROOT/'analysis/recovery/profiles/native_oracle.c',
       ROOT/'analysis/recovery/profiles/native_oracle_host.c']
paths += [ROOT/name for name in ('hornresp_radiation.py','hornresp_chambers.py','hornresp_drivers.py',
    'hornresp_segments.py','hornresp_math.py','hornresp_special.py')]
paths += [HERE/name for name in ('build.py','extract_tables.py','native_oracle.c','validate.py',
    'README.md','alignment-tables.json','alignment-dispatch.asm','leakage-preparation.asm','native/manifest.json',
    'native/support.inc','native/image.bin','native/helpers.bin','native/oracle')]
paths += [ROOT/f'analysis/vb6-current/pass-6/{address:08x}.c' for address in
          (0x117adc0,0x117ca80,0x117e720,0x1175850,0x1177510,0x11791b0,0x11844e0,0x729fe0,0x1180d30,0xda86d0,
           0xa1dac0,0x9ffa60,0x1182760,0x11836f0,0x10d78c0,0x10c01f0,0x10ca1e0)]
hashes={str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in paths}
calls=[]
original=subprocess.run

def recorded(command,*args,**kwargs):
    result=original(command,*args,**kwargs)
    if Path(command[0])==HERE/'native/oracle':
        packet=kwargs['input']
        calls.append({'operation':struct.unpack_from('<I',packet)[0],
            'inputs':list(struct.unpack_from('<12d',packet,4)),
            'input_hex':packet.hex(),'output_hex':result.stdout.hex(),
            'outputs':list(struct.unpack('<10d',result.stdout)) if len(result.stdout)==80 else None,
            'returncode':result.returncode,'stderr':result.stderr.decode(errors='replace')})
    return result

started=time.monotonic()
subprocess.run=recorded
try:
    result=unittest.TextTestRunner(verbosity=2).run(unittest.defaultTestLoader.loadTestsFromName('test_design'))
finally:
    subprocess.run=original
unchanged=all(hashlib.sha256((ROOT/name).read_bytes()).hexdigest()==value for name,value in hashes.items())
success=result.wasSuccessful() and not result.skipped and unchanged and len(calls)==689
receipt={'scope':'BB4/QB3/C4 original reflex and distinct transmission-line table interpolation; '
    'B4 original arithmetic with qualified numeric scaled-even rounding service; original frmHypex '
    'area core including conical sentinel; original closed sizing dispatcher, original driver T/S preparation and reflex dispatcher composition including native fixed-point and 0.1-Hz power-dip minimisation. Prepared effective driver and bounded numeric controls; no complete GUI or records qualification.',
    'success':success,'tests':result.testsRun,'native_calls':len(calls),
    'skipped':len(result.skipped),'failures':[(str(t),s) for t,s in result.failures+result.errors],
    'elapsed_seconds':time.monotonic()-started,'tolerance':{'relative':2e-12,'absolute':2e-14},
    'source_and_binary_hashes_match_after_test':unchanged,'sha256':hashes,'calls':calls}
(HERE/'validation.json').write_text(json.dumps(receipt,indent=2)+'\n')
raise SystemExit(0 if success else 1)
