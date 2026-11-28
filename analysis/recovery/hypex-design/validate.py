"""Receipt for original Hypex designs and normal setup comparisons."""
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
paths=[ROOT/name for name in ('hornresp_hypex_design.py','tests/test_hypex_design.py',
    'hornresp_design.py','hornresp_drivers.py',
    'hornresp_resize.py','hornresp_driver_conversion.py','hornresp_radiation.py','hornresp_topologies.py',
    'hornresp_math.py','hornresp_special.py','hornresp_rounding.py',
    'analysis/initial/extracted/Hornresp.exe','analysis/initial/extracted/Msvbvm60.dll',
    'analysis/runtime/kb924053/members/oa2k.dll','analysis/vb6-current/pass-6/0081f650.c',
    'analysis/vb6-current/pass-6/00817ef0.c',
    'analysis/vb6-current/pass-6/0079a390.c','analysis/vb6-current/pass-6/0087af00.c',
    'analysis/vb6-current/pass-6/008ab6e0.c','analysis/vb6-current/pass-6/00929b60.c',
    'analysis/recovery/runtime-formatting/native_oracle.c',
    'analysis/recovery/runtime-formatting/native_host.c')]
paths += [HERE/name for name in ('build.py','native_oracle.c','validate.py','README.md','HANDOFF.md',
    'from-specifications.asm','native/manifest.json','native/oracle','native/helpers.bin',
    'native/image.bin','native/vb-image.bin','native/oa2k.image.bin','native/format_support.inc',
    'native/profile_support.inc','native/fixture.inc','native/imports.inc','native/oleaut_setup.inc')]
hashes={str(p.relative_to(ROOT)):hashlib.sha256(p.read_bytes()).hexdigest() for p in paths}
original=subprocess.run
calls=[]

def recorded(command,*args,**kwargs):
    result=original(command,*args,**kwargs)
    if Path(command[0])==HERE/'native/oracle':
        packet=kwargs['input']
        calls.append({'operation':struct.unpack_from('<I',packet)[0],
            'inputs':list(struct.unpack_from('<12d',packet,4)),
            'input_hex':packet.hex(),'output_hex':result.stdout.hex(),
            'returncode':result.returncode,'stderr':result.stderr.decode(errors='replace'),
            'outputs':list(struct.unpack('<10d',result.stdout)) if len(result.stdout)==80 else None})
    return result

started=time.monotonic()
subprocess.run=recorded
try:
    result=unittest.TextTestRunner(verbosity=2).run(unittest.defaultTestLoader.loadTestsFromName('test_hypex_design'))
finally:
    subprocess.run=original
unchanged=all(hashlib.sha256((ROOT/name).read_bytes()).hexdigest()==value for name,value in hashes.items())
success=result.wasSuccessful() and not result.skipped and unchanged and len(calls)==53
receipt={'scope':'Original Hypex From Specifications algebra and accepted field writes through actual '
    'VB/OLEAUT formatting, Atc rejection, inherited chamber-model selector, and normal Hyp cutoff '
    'and wavefront selection. With Driver input controls, count scaling, Fs/Qes/Qms/Vas preparation, '
    'both corner branches and rear units, guards, and accepted field/menu writes. Original From '
    'Specifications entered count preparation and inverse output scaling. Bounded original slices '
    'with prepared numeric dialog values and fixture controls.',
    'success':success,'tests':result.testsRun,'native_calls':len(calls),'skipped':len(result.skipped),
    'failures':[(str(t),s) for t,s in result.failures+result.errors],
    'elapsed_seconds':time.monotonic()-started,'raw_tolerance':{'relative':2e-12,'absolute':2e-14},
    'formatted_comparisons':'exact numeric equality',
    'source_and_binary_hashes_match_after_test':unchanged,'sha256':hashes,'calls':calls}
(HERE/'validation.json').write_text(json.dumps(receipt,indent=2)+'\n')
raise SystemExit(0 if success else 1)
