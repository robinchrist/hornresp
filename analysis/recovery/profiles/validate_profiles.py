"""Run private profile qualification and retain each original-code invocation."""
import hashlib
import importlib.util
import json
from pathlib import Path
import struct
import subprocess
import sys
import unittest

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(ROOT))
if not (HERE / "native/oracle").exists():
    raise SystemExit("Build the private profile oracle first")
suite = unittest.TestSuite()
for test_file in ("test_profiles.py", "test_profiles_acoustic.py"):
    spec = importlib.util.spec_from_file_location(test_file[:-3], ROOT / "tests" / test_file)
    module = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(module)
    suite.addTests(unittest.defaultTestLoader.loadTestsFromModule(module))
original_run = subprocess.run
calls = []


def recorded_run(command, *args, **kwargs):
    result = original_run(command, *args, **kwargs)
    if Path(command[0]) == HERE / "native/oracle":
        operation, *inputs = struct.unpack("<I12d", kwargs["input"])
        calls.append({"operation": operation, "inputs": inputs, "returncode": result.returncode,
                      "outputs": list(struct.unpack("<10d", result.stdout)) if result.returncode == 0 else None,
                      "stderr": result.stderr.decode(errors="replace")})
    return result


subprocess.run = recorded_run
result = unittest.TextTestRunner(verbosity=2).run(suite)
subprocess.run = original_run
paths = [ROOT / "hornresp_profiles.py", ROOT / "tests/test_profiles.py",
         ROOT / "hornresp_profile_losses.py", ROOT / "tests/test_profiles_acoustic.py", HERE / "fixture.inc",
         HERE / "native_oracle.c", HERE / "native_oracle_host.c", HERE / "build_native_oracle.py",
         HERE / "validate_profiles.py", HERE / "native/image.bin", HERE / "native/helpers.bin",
         HERE / "native/oracle", ROOT / "analysis/initial/extracted/Hornresp.exe"]
receipt = {"scope": "isolated original x86 arithmetic; numeric/control fixtures; not full application",
           "success": result.wasSuccessful() and not result.skipped, "tests": result.testsRun,
           "skipped": len(result.skipped), "failures": [(str(t), detail) for t, detail in result.failures + result.errors],
           "native_calls": len(calls),
           "sha256": {str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths},
           "calls": calls}
(HERE / "validation.json").write_text(json.dumps(receipt, indent=2) + "\n")
raise SystemExit(0 if receipt["success"] else 1)
