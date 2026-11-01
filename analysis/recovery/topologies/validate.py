"""Run topology native comparisons and preserve source-bound receipts."""

import hashlib
import importlib.util
import json
from pathlib import Path
import sys
import unittest

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT))
spec = importlib.util.spec_from_file_location("topology_tests", ROOT / "tests/test_topologies.py")
module = importlib.util.module_from_spec(spec)
spec.loader.exec_module(module)
if not (module.ORACLE / "oracle").exists():
    raise SystemExit("Build private native oracle first: python3 analysis/recovery/topologies/build_native.py")
suite = (unittest.defaultTestLoader.loadTestsFromNames(sys.argv[1:], module) if sys.argv[1:]
         else unittest.defaultTestLoader.loadTestsFromModule(module))
result = unittest.TextTestRunner(verbosity=2).run(suite)
paths = [ROOT / "hornresp_topologies.py", ROOT / "tests/test_topologies.py",
         ROOT / "analysis/initial/extracted/Hornresp.exe",
         Path(__file__).with_name("native_oracle.c"), Path(__file__).with_name("native_oracle_host.c"),
         Path(__file__).with_name("build_native.py"), Path(__file__)]
paths += [ROOT / name for name in (
    "hornresp_drivers.py", "hornresp_chambers.py", "hornresp_segments.py", "hornresp_radiation.py",
    "hornresp_math.py", "hornresp_profile_losses.py")]
paths += [ROOT / "analysis/vb6-current/pass-6" / (name+".c") for name in (
    "0079a390", "007ce7a0", "009b74b0", "010c0d20", "010d8070", "010e4180", "0112e990", "01134990", "01166650",
    "01140b20", "01149590", "01151c20", "0115ac70", "01167630")]
paths += [Path(__file__).with_name(name) for name in (
    "README.md", "HANDOFF.md", "equations.md", "coverage.csv", "options-source-boundary.md",
    "specialized-source-options.md", "th-front-expansion.md")]
paths += list(module.ORACLE.glob("*.bin")) + list(module.ORACLE.glob("*.json"))
paths += [module.ORACLE / "oracle", module.ORACLE / "helpers.elf"]
receipt = {
    "tests_run": result.testsRun, "failures": len(result.failures), "errors": len(result.errors),
    "skipped": len(result.skipped), "native_calls": len(module.NATIVE_CALLS),
    "successful": result.wasSuccessful() and not result.skipped,
    "validation_boundary": "Original x86 arithmetic with numeric Variant and narrow fixture getters; no Windows UI/export validation. rtcRound is a round-to-even numeric stub; VB decimal ties are not qualified.",
    "sha256": {str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest() for p in paths},
    "calls": module.NATIVE_CALLS,
}
receipt["selected_tests"] = sys.argv[1:]
Path(__file__).with_name("validation-focused.json" if sys.argv[1:] else "validation.json").write_text(json.dumps(receipt, indent=2)+"\n")
raise SystemExit(0 if receipt["successful"] else 1)
