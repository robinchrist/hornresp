"""Run private driver/component native tests and preserve every numeric invocation."""
from datetime import datetime, timezone
import hashlib
import json
from pathlib import Path
import sys
import unittest

ROOT=Path(__file__).resolve().parents[3]
OUT=Path(__file__).resolve().parent
sys.path[:0]=[str(ROOT),str(ROOT/'tests')]
import test_drivers_native
import test_chambers

calls=[]
original=test_drivers_native.native_driver

def recorded(operation,values):
    entry={'operation':operation,'input':values}
    calls.append(entry)
    try:
        result=original(operation,values)
        entry['output']=result
        return result
    except Exception as error:
        entry['error']=repr(error)
        raise

test_drivers_native.native_driver=recorded
suite=unittest.TestSuite([unittest.defaultTestLoader.loadTestsFromModule(module)
                         for module in (test_drivers_native,test_chambers)])
result=unittest.TextTestRunner(verbosity=2).run(suite)
paths=[ROOT/'analysis/initial/extracted/Hornresp.exe',ROOT/'hornresp_drivers.py',ROOT/'hornresp_chambers.py',ROOT/'hornresp_filters.py',
       ROOT/'tests/test_drivers_native.py',ROOT/'tests/test_chambers.py',OUT/'prepare_oracle.py',
       OUT/'build_native_oracle.py',OUT/'native_oracle.c',OUT/'native/image.bin',
       OUT/'native/helpers.bin',OUT/'native/oracle']
receipt={'time_utc':datetime.now(timezone.utc).isoformat(),'complete':result.wasSuccessful() and not result.skipped,
         'tests':result.testsRun,'skipped':result.skipped,'failures':[(str(t),s) for t,s in result.failures+result.errors],
         'native_calls':len(calls),'rel_tol':2e-12,'abs_tol':2e-14,
         'hashes':{str(path.relative_to(ROOT)):hashlib.sha256(path.read_bytes()).hexdigest() for path in paths},
         'calls':calls}
(OUT/'validation.json').write_text(json.dumps(receipt,indent=2)+'\n')
print(f"{len(calls)} original-x86 calls; complete={receipt['complete']}")
sys.exit(not receipt['complete'])
