"""Preserve the focused original-form comparison receipt."""
import hashlib
import json
from pathlib import Path
import struct
import subprocess
import sys
import unittest

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
RUNTIME = HERE.parent / "hypex-design/native"
sys.path[:0] = [str(ROOT / "tests"), str(ROOT)]

paths = [
    ROOT / name for name in (
        "hornresp.py", "hornresp_design.py", "hornresp_hypex_design.py",
        "hornresp_hypex_approximator.py", "hornresp_profiles.py", "hornresp_resize.py",
        "hornresp_rounding.py", "hornresp_driver_conversion.py", "hornresp_topologies.py",
        "tests/test_hypex_approximator.py",
        "analysis/initial/extracted/Hornresp.exe", "analysis/initial/extracted/Hornresp.hlp",
        "analysis/initial/extracted/Msvbvm60.dll", "analysis/runtime/kb924053/members/oa2k.dll",
    )
]
paths += [ROOT / f"analysis/vb6-current/pass-6/{entry:08x}.c" for entry in (
    0x839AD0, 0x713FE0, 0x7101B0, 0x718DA0, 0x71A580, 0x71F3C0,
    0x728690, 0x729FE0, 0x724130, 0x721250, 0x712AE0, 0xEA5A20,
    0x716C20, 0x7172A0, 0x717920, 0x717FA0, 0x7203A0, 0x71B560, 0x71CA10, 0x71DDA0,
    0x721090, 0x71C850, 0x71DBE0, 0x71EA00,
    0x7185A0, 0x719D80, 0x71EBC0, 0x719710, 0x71AEF0, 0x71FD30,
    0x727320, 0x7278D0, 0x727E90, 0x729AC0, 0x7264A0, 0x7267F0, 0x726B40, 0x726E90,
)]
paths += [HERE / name for name in ("README.md", "build.py", "native_oracle.c", "validate.py",
                                  "native/manifest.json", "native/image.bin", "native/helpers.bin")]
paths += [RUNTIME / name for name in ("oracle", "image.bin", "vb-image.bin", "oa2k.image.bin",
                                     "format_support.inc", "oleaut_setup.inc", "imports.inc",
                                     "fixture.inc", "profile_support.inc", "layout.ld")]
hashes = {str(path.relative_to(ROOT)): hashlib.sha256(path.read_bytes()).hexdigest() for path in paths}
calls = []
run = subprocess.run


def record(command, *args, **kwargs):
    response = run(command, *args, **kwargs)
    if Path(command[0]) == RUNTIME / "oracle":
        packet = kwargs["input"]
        calls.append({
            "operation": struct.unpack_from("<I", packet)[0],
            "input_hex": packet.hex(),
            "output_hex": response.stdout.hex(),
            "returncode": response.returncode,
            "stderr": response.stderr.decode(errors="replace"),
        })
    return response


subprocess.run = record
try:
    suite = unittest.defaultTestLoader.loadTestsFromName("test_hypex_approximator")
    result = unittest.TextTestRunner(verbosity=2).run(suite)
finally:
    subprocess.run = run
unchanged = all(hashlib.sha256((ROOT / name).read_bytes()).hexdigest() == digest
                for name, digest in hashes.items())
success = result.wasSuccessful() and not result.skipped and unchanged and len(calls) == 176
receipt = {
    "scope": "Original Hypex Approximator length guard, count selector, Manual and Auto "
             "geometry, successive length and area Enter/Change/Scroll, area toggles, flare cycling "
             "and count changes, labels, schematic volumes and caption, and active Save writes.",
    "success": success,
    "tests": result.testsRun,
    "native_calls": len(calls),
    "skipped": len(result.skipped),
    "source_and_binary_hashes_match_after_test": unchanged,
    "sha256": hashes,
    "calls": calls,
}
(HERE / "validation.json").write_text(json.dumps(receipt, indent=2) + "\n")
raise SystemExit(0 if success else 1)
