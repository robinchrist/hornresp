"""Build bounded original Acoustical Power Sample handlers."""
import hashlib
import json
from pathlib import Path
import subprocess

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / 'hypex-design/native'
OUT = HERE / 'native'
OUT.mkdir(exist_ok=True)
original = (BASE / 'image.bin').read_bytes()
image = bytearray(original)
patches = {}
for address, before, after in (
    (0x116E580, '66833d1e8418', 'ff25f4124000'),
    (0x10EECE0, '558bec83ec08', 'ff25f0124000'),
    (0xCC3B6E, '66833df07c18', 'ff25f8124000'),
    (0xCCB370, 'ba01000000b9', 'ff25f8124000'),
    (0xCC72D4, '8b0656c745b8', 'ff25f8124000'),
    (0xCC8BEE, '8b1656c745b8', 'ff25f8124000'),
    (0xCC5D8E, '6683bde4fcff', 'ff25f8124000'),
    (0xCC7FBE, 'a1b490180185', 'ff25ec124000'),
    (0xCC8F5A, '83f8020f8541', 'ff25f8124000'),
    (0xCC92A4, 'a1dc78180150', 'ff25f8124000'),
):
    offset = address - 0x400000
    old, new = bytes.fromhex(before), bytes.fromhex(after)
    assert image[offset:offset + len(old)] == old, hex(address)
    image[offset:offset + len(new)] = new
    patches[hex(address)] = [before, after]
for old, replacement in (('64a100000000', '31c090909090'),
                         ('64892500000000', '90909090909090'),
                         ('64890d00000000', '90909090909090')):
    encoded = bytes.fromhex(old)
    offset = 0xCCE9A0 - 0x400000
    while (offset := image.find(encoded, offset, 0xCCEF40 - 0x400000)) != -1:
        image[offset:offset + len(encoded)] = bytes.fromhex(replacement)
        patches[hex(offset + 0x400000)] = [old, replacement]
        offset += len(encoded)
(OUT / 'image.bin').write_bytes(image)
subprocess.run([
    'gcc', '-m32', '-O1', '-fno-pie', '-no-pie', '-fno-stack-protector', '-fno-builtin',
    '-nostdlib', '-static', '-Wl,--build-id=none', '-Wl,-T,' + str(BASE / 'layout.ld'),
    '-I', str(BASE), str(HERE / 'native_oracle.c'), '-o', 'helpers.elf',
], cwd=OUT, check=True)
subprocess.run(['objcopy', '-O', 'binary', 'helpers.elf', 'helpers.bin'], cwd=OUT, check=True)
(OUT / 'manifest.json').write_text(json.dumps({
    'base_image_sha256': hashlib.sha256(original).hexdigest(),
    'entries': {'thermal': '0xcc3a2d', 'maximum_displacement_and_label': '0xccaec8',
                'harmonic_front': '0xcc621a', 'harmonic_rear': '0xcc8327',
                'harmonic_front_gate': '0xcc5d37', 'harmonic_rear_gate': '0xcc7f9d'},
    'patches': patches,
}, indent=2) + '\n')
