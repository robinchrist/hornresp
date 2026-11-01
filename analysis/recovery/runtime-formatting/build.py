"""Isolated positive-R8 scientific formatting; originals remain read only."""
import ast
import hashlib
import json
from pathlib import Path
import struct
import subprocess

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
OUT = HERE / 'native'
OUT.mkdir(exist_ok=True)
# Reuse only the pure PE mapping function, never execute the rounding builder.
source = ROOT / 'analysis/recovery/runtime-rounding/build.py'
function = next(node for node in ast.parse(source.read_text()).body
                if isinstance(node, ast.FunctionDef) and node.name == 'mapped')
namespace = {'struct': struct}
exec(compile(ast.Module(body=[function], type_ignores=[]), str(source), 'exec'), namespace)
mapped = namespace['mapped']

vb_path = ROOT / 'analysis/initial/extracted/Msvbvm60.dll'
vb, vb_base, vb_exports = mapped(vb_path)
(OUT / 'vb-image.bin').write_bytes(vb)
path = ROOT / 'analysis/runtime/kb924053/members/oa2k.dll'
image, base, exports = mapped(path)
(OUT / 'oa2k.image.bin').write_bytes(image)
profile = ROOT / 'analysis/recovery/profiles'
support = (profile / 'native_oracle.c').read_text().split('__asm__(".pushsection .text.start',1)[0]
(OUT / 'profile_support.inc').write_text(support)
(OUT / 'fixture.inc').write_bytes((profile / 'fixture.inc').read_bytes())
(OUT / 'horn-image.bin').write_bytes((profile / 'native/image.bin').read_bytes())
pe = struct.unpack_from('<I', image, 60)[0]
descriptor = struct.unpack_from('<I', image, pe + 24 + 104)[0]
imports = []


def string_at(offset):
    return image[offset:image.index(0, offset)].decode('ascii')


while True:
    original, _, _, dll, thunk = struct.unpack_from('<5I', image, descriptor)
    if not dll:
        break
    index = 0
    while (value := struct.unpack_from('<I', image, (original or thunk) + 4 * index)[0]):
        name = str(value & 0xffff) if value & 0x80000000 else string_at(value + 2)
        imports.append((base + thunk + 4 * index, string_at(dll), name))
        index += 1
    descriptor += 20
(OUT / 'imports.inc').write_text('static struct {u32 address; const char *dll,*name;} imports[] = {\n'
    + ''.join(f'{{0x{address:x},"{dll}","{name}"}},\n' for address, dll, name in imports) + '};\n')
(OUT / 'manifest.json').write_text(json.dumps({'base': hex(base),
    'VarFormat': hex(exports['VarFormat']), 'rtcVarFromFormatVar': hex(vb_exports['rtcVarFromFormatVar']),
    'sha256': {str(p.relative_to(ROOT)): hashlib.sha256(p.read_bytes()).hexdigest()
               for p in (path, vb_path, source)}, 'imports': imports}, indent=2) + '\n')
(OUT / 'layout.ld').write_text('''ENTRY(_start)
PHDRS { code PT_LOAD FLAGS(5); data PT_LOAD FLAGS(6); }
SECTIONS {
 . = 0x20000000; .text : { *(.text.start) *(.text*) } :code
 .rodata : { *(.rodata*) } :code
 . = ALIGN(4096); .data : { *(.data*) } :data
 .bss : { *(.bss*) *(COMMON) } :data
 /DISCARD/ : { *(.eh_frame*) *(.comment) *(.note*) }
}
''')
subprocess.run(['gcc', '-m32', '-O1', '-fno-pie', '-no-pie', '-fno-stack-protector',
    '-fno-builtin', '-nostdlib', '-static', '-Wl,--build-id=none', '-Wl,-T,layout.ld',
    str(HERE / 'native_oracle.c'), '-o', 'helpers.elf'], cwd=OUT, check=True)
subprocess.run(['objcopy', '-O', 'binary', 'helpers.elf', 'helpers.bin'], cwd=OUT, check=True)
subprocess.run(['gcc', '-O1', '-no-pie', '-Wl,-Ttext-segment=0x7b000000',
    str(HERE / 'native_host.c'), '-o', 'oracle'], cwd=OUT, check=True)
