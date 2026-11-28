"""Build the bounded Approximator oracle against the preserved VB/OLE runtime."""
import hashlib
import json
from pathlib import Path
import subprocess

HERE = Path(__file__).resolve().parent
OUT = HERE / "native"
OUT.mkdir(exist_ok=True)
BASE = HERE.parent / "hypex-design/native"
IMAGE = bytearray((BASE / "image.bin").read_bytes())
RANGES = (
    (0x7101B0, 0x712A10), (0x712AE0, 0x713E10), (0x721250, 0x724130),
    (0x724130, 0x726490), (0x718DA0, 0x719570), (0x71A580, 0x71AD50),
    (0x71F3C0, 0x71FB90), (0x728690, 0x729AC0), (0x729FE0, 0x72A6E0),
    (0x839AD0, 0x83A3B0),
    (0x716C20, 0x717220), (0x7172A0, 0x7178A0), (0x717920, 0x717F20),
    (0x717FA0, 0x7185A0), (0x71B560, 0x71C5F0), (0x71CA10, 0x71D980),
    (0x71DDA0, 0x71E7A0), (0x7203A0, 0x720E30), (0x721090, 0x721250),
    (0x71C850, 0x71CA10), (0x71DBE0, 0x71DDA0), (0x71EA00, 0x71EBC0),
    (0x7185A0, 0x718C60), (0x719710, 0x71A440), (0x71AEF0, 0x71B560),
    (0x71EBC0, 0x71F280), (0x71FD30, 0x7203A0), (0x7264A0, 0x727120),
    (0x727320, 0x727810), (0x7278D0, 0x727DD0), (0x727E90, 0x728390),
    (0x729AC0, 0x729FE0),
)
patches = []
for start, end in RANGES:
    for old, new in ((bytes.fromhex("64a100000000"), bytes.fromhex("31c090909090")),
                     (bytes.fromhex("64892500000000"), b"\x90" * 7),
                     (bytes.fromhex("64890d00000000"), b"\x90" * 7)):
        cursor = start - 0x400000
        while (cursor := IMAGE.find(old, cursor, end - 0x400000)) != -1:
            patches.append({"address": hex(cursor + 0x400000), "before": old.hex(), "after": new.hex()})
            IMAGE[cursor:cursor + len(old)] = new
            cursor += len(old)
(OUT / "image.bin").write_bytes(IMAGE)
subprocess.run([
    "gcc", "-m32", "-O1", "-fno-pie", "-no-pie", "-fno-stack-protector", "-fno-builtin",
    "-nostdlib", "-static", "-Wl,--build-id=none", "-Wl,-T," + str(BASE / "layout.ld"),
    "-I", str(BASE), str(HERE / "native_oracle.c"), "-o", "helpers.elf",
], cwd=OUT, check=True)
subprocess.run(["objcopy", "-O", "binary", "helpers.elf", "helpers.bin"], cwd=OUT, check=True)
(OUT / "manifest.json").write_text(json.dumps({
    "base_image_sha256": hashlib.sha256((BASE / "image.bin").read_bytes()).hexdigest(),
    "entries": {"menu_length_guard": "0x839ad0", "default_split": "0x7101b0",
                "manual_area_entry": ["0x718da0", "0x71a580", "0x71f3c0"],
                "length_entry": ["0x716c20", "0x7172a0", "0x717920", "0x717fa0"],
                "length_change": ["0x7203a0", "0x71b560", "0x71ca10", "0x71dda0"],
                "length_scroll": ["0x721090", "0x71c850", "0x71dbe0", "0x71ea00"],
                "area_change": ["0x7185a0", "0x719d80", "0x71ebc0"],
                "area_scroll": ["0x719710", "0x71aef0", "0x71fd30"],
                "area_toggle": ["0x727320", "0x7278d0", "0x727e90"],
                "flare_cycle": ["0x7264a0", "0x7267f0", "0x726b40", "0x726e90"],
                "area_bounds": "0x729ac0",
                "area_update": "0x728690", "area_core": "0x729fe0",
                "schematic_volumes": "0x724130", "segment_volume": "0x721250",
                "record_save": "0x712ae0"},
    "additional_seh_patches": patches,
}, indent=2) + "\n")
