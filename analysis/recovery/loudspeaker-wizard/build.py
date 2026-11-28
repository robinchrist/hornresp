"""Build bounded original Loudspeaker Wizard methods and capture points."""
import hashlib
import json
from pathlib import Path
import struct
import subprocess

HERE = Path(__file__).resolve().parent
OUT = HERE / 'native'
BASE = HERE.parent / 'hypex-design/native'
OUT.mkdir(exist_ok=True)
original = (BASE / 'image.bin').read_bytes()
image = bytearray(original)
patches = {}


def patch(address, before, after):
    offset = address - 0x400000
    assert image[offset:offset + len(before)] == before, hex(address)
    image[offset:offset + len(after)] = after
    patches[hex(address)] = [before.hex(), after.hex()]


for start, end in ((0xE4DC90, 0xE4E320), (0xE7BF90, 0xE7F280),
                   (0xE4C2B0, 0xE4C800), (0xE4D490, 0xE4DC90), (0xE4E320, 0xE4EA70),
                   (0xE7F280, 0xE802F0), (0xE98100, 0xE98A00),
                   (0x10EE450, 0x10EE710), (0x10D78C0, 0x10D7FC0),
                   (0x10B25E0, 0x10B2760), (0x10FCA10, 0x10FCCE0),
                   (0x10C9C40, 0x10CAFE0),
                   (0x10F67F0, 0x10F913D), (0x10B0FA0, 0x10B18CA),
                   (0xDF99B0, 0xDFA7F0), (0x11644C0, 0x1166650),
                   (0x10BFCD0, 0x10BFFB3), (0x10C0550, 0x10C0833),
                   (0x10F55E0, 0x10F58C3), (0x1114A80, 0x11169B0),
                   (0x110F950, 0x1114A80), (0x11169B0, 0x111B4A0), (0x1134280, 0x1134A00),
                   (0xDBF490, 0xDBF790), (0xDBFBB0, 0xDC05F0), (0xDC58E0, 0xDC5BA0),
                   (0xDC8560, 0xDC8980), (0xDC8980, 0xDC8B50), (0xDC8F30, 0xDC93C0),
                   (0xDCBCC0, 0xDCBD80), (0xDD0830, 0xDD0E40)):
    for before, after in (('64a100000000', '31c090909090'),
                          ('64892500000000', '90909090909090'),
                          ('64890d00000000', '90909090909090')):
        old = bytes.fromhex(before)
        offset = start - 0x400000
        while (offset := image.find(old, offset, end - 0x400000)) != -1:
            patch(offset + 0x400000, old, bytes.fromhex(after))
            offset += len(old)
for address, before in ((0xCF2CA8, '66833d1084'), (0xDA8D81, '66391dd87c'),
                        (0xD813DD, '8b0656ff90'), (0xD59349, 'dd86200600'),
                        (0xD598FB, 'dd86280600'), (0xCF3BF1, '8d4de0ff15'),
                        (0xE898B2, '8b83bc0300'), (0xCF0500, 'c745fc4800'), (0xE8154C, '8d9574f7ff'),
                        (0x634851, '8b86340500')):
    patch(address, bytes.fromhex(before), bytes.fromhex('ff25f8124000'))
for address, before in ((0xE4E448, '8b0656ff90'), (0xE4EA22, '6850eae400')):
    patch(address, bytes.fromhex(before), bytes.fromhex('ff25f8124000'))
for address, before in ((0xE10A06, 'c745fc120000'), (0xE11141, 'c745fc2f0000')):
    patch(address, bytes.fromhex(before), bytes.fromhex('ff25f8124000'))
for address, before, target in ((0xDB758C, '8b0656ff9050', 0xDB7693),
                                (0xDB88EC, '66833de47318', 0xDB8A01),
                                (0xE01C2A, '8b4dd88b516c', 0xE01D49),
                                (0xE01EBD, 'a14c7218018b', 0xE0265B),
                                (0xDC4CC9, '8b0e56ff91ec', 0xDC4DC5)):
    patch(address, bytes.fromhex(before), b'\xe9' + struct.pack('<i', target-address-5) + b'\x90')
for address, before in ((0xDB7A89, '6683be200300'), (0xDB8DE2, '6683be200300'),
                        (0xDB8507, '8d8d80fdffff'), (0xDB9855, '8d8d80fdffff'),
                        (0xE02864, '66c786780100'), (0xDBFF1B, '8d4584535066'),
                        (0xDC592F, 'ff9238030000'), (0xDC85C3, 'ff9234030000')):
    patch(address, bytes.fromhex(before), bytes.fromhex('ff25f8124000'))
for address, before in ((0xDC41A8, '8b0e56ff91ec'), (0xDC4913, 'ff90f4040000'),
                        (0xDC497E, '8b0656ff90ec'), (0xDC4A35, '8b0e56ff91ec'),
                        (0xDC4AEC, '8b1656ff92ec'), (0xDC4DCE, '56ff90f40400'),
                        (0xDB147A, '66833d1e8418'), (0xDC9D76, '0f8418040000'),
                        (0xDF51DF, '8b0db0881801')):
    patch(address, bytes.fromhex(before), bytes.fromhex('ff25f8124000'))

(OUT / 'image.bin').write_bytes(image)
subprocess.run([
    'gcc', '-m32', '-O1', '-fno-pie', '-no-pie', '-fno-stack-protector', '-fno-builtin', '-fcx-limited-range',
    '-nostdlib', '-static', '-Wl,--build-id=none', '-Wl,-T,' + str(BASE / 'layout.ld'),
    '-I', str(BASE), str(HERE / 'native_oracle.c'), '-o', 'helpers.elf',
], cwd=OUT, check=True)
subprocess.run(['objcopy', '-O', 'binary', 'helpers.elf', 'helpers.bin'], cwd=OUT, check=True)
(OUT / 'manifest.json').write_text(json.dumps({
    'base_image_sha256': hashlib.sha256(original).hexdigest(),
    'entries': {'save_geometry': '0xcf1cfa', 'scale_width': '0xd810fc',
                'dual_l23': '0xd59074', 'dual_auto_path': '0xda8c89',
                'interpolated_area': '0xe4dc90', 'save_volume': '0xcf3af3',
                'dual_acoustic': '0xe7bf90', 'dual_voltage': '0xe8377f',
                'filter_enable': '0xdbbf16', 'filter_import': '0x634121',
                'cycle_flare': '0xe4e200', 'automatic_areas': '0xe4c2b0',
                'export_spl_row': '0xe10c2c', 'export_ze_row': '0xe12086',
                'export_displacement_txt_row': '0xe134f7', 'export_displacement_csv_row': '0xe13f8b',
                'u_frame_cardioid': '0xdb74df', 'boxplan_writeback': '0xe01b08',
                'coils_label': '0xdbf490', 'drive_label': '0xdbfbb0', 'isobaric_label': '0xdc8f30',
                'driver_display_label': '0xdc8980', 'passive_count_label': '0xdd0830',
                'ql_label': '0xdcbcc0', 'passive_mass_labels': ['0xdc58e0', '0xdc8560'],
                'lp_profile': '0xdc414d', 'lpt_profile': '0xdc489a',
                'path_mode': '0xdc9d66', 'offset_auto_path': '0xdb13ab',
                'ordinary_voltage_source': '0xdf4d97'},
    'patches': patches,
}, indent=2) + '\n')
