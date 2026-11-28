"""Record every bounded special-offset original x86 packet and file hashes."""
import hashlib
import io
import json
from pathlib import Path
import sys
import unittest
root=Path(__file__).resolve().parents[3]
sys.path[:0]=[str(root/'tests'),str(root)]
import test_special_offset
report=io.StringIO()
result=unittest.TextTestRunner(stream=report,verbosity=2).run(unittest.defaultTestLoader.loadTestsFromModule(test_special_offset))
folder=Path(__file__).resolve().parent
paths=[root/'hornresp_special_offset.py',root/'tests/test_special_offset.py',root/'analysis/initial/extracted/Hornresp.exe']
paths += [root/f'hornresp_{name}.py' for name in ('enclosures','drivers','filters','math','phase','radiation','rounding','segments','special','topologies')]
paths += [folder/p for p in ('HANDOFF.md','source-evidence.json','native_oracle.c',
                            'classifier_fixture.inc','build_native.py','validate.py')]
paths += list((folder/'native').glob('*'))
paths += [root/'analysis/recovery/topologies'/p for p in ('build_native.py','native_oracle.c','native_oracle_host.c')]
receipt=dict(tests=result.testsRun,failures=len(result.failures),errors=len(result.errors),skipped=len(result.skipped),native_calls=len(test_special_offset.CALLS),cases=test_special_offset.CALLS,
             sha256={str(p.relative_to(root)):hashlib.sha256(p.read_bytes()).hexdigest() for p in sorted(set(paths)) if p.is_file()})
(folder/'validation.json').write_text(json.dumps(receipt,indent=2,allow_nan=False)+'\n')
(folder/'test-report.txt').write_text(report.getvalue())
print(report.getvalue(),end='');print(f'{len(test_special_offset.CALLS)} original-x86 calls recorded')
sys.exit(0 if result.wasSuccessful() and not result.skipped else 1)
