"""Build the isolated two/three-entry pressure and flow fixture."""
from pathlib import Path
import subprocess
from tempfile import TemporaryDirectory

here = Path(__file__).resolve().parent
base = here.parent / 'topologies'
builder = (base/'build_native.py').read_text()
with TemporaryDirectory() as temp:
    host = Path(temp)/'host.c'
    host.write_text((base/'native_oracle_host.c').read_text().replace(
        '0x30010000, 1, 100, stdin) != 100', '0x30011000, 1, 260, stdin) != 260').replace(
        '    enter_compat();', '''    const unsigned op = *(uint32_t *)0x30011000;
    if ((op == 377 || op == 380) &&
        fread((void *)0x30011104, 1, 64, stdin) != 64) return 96;
    enter_compat();''').replace('    if (fwrite', '''    if (*(uint32_t *)0x30011000 == 377)
        return fwrite((void *)0x30012000, 1, 96, stdout) == 96 ? 0 : 98;
    if (fwrite''',1))
    builder = builder.replace("out = root / 'analysis/recovery/topologies/native'",
                              f"out = Path({str(here/'native')!r})")
    builder = builder.replace("str(root / 'analysis/recovery/topologies/native_oracle.c')", repr(str(here/'native_oracle.c')))
    builder = builder.replace("str(root / 'analysis/recovery/topologies/native_oracle_host.c')", repr(str(host)))
    builder = builder.replace('for start, end in [',
                              'for start, end in [(0xb0e620, 0xb10e70), (0xafd9f0, 0xafee04),'
                              ' (0xa317c0, 0xa31ab0), (0xac9dd0, 0xacacee), (0xafabc0, 0xafd470),', 1)
    builder = builder.replace("(out / 'image.bin').write_bytes(image)", '''
duct_stop = 0xafedfe - 0x400000
before, after = bytes.fromhex('8b4508508b10'), bytes.fromhex('ff25f8124000')
assert image[duct_stop:duct_stop+6] == before
image[duct_stop:duct_stop+6] = after
(out/'multiple-entry-medium-stop.json').write_text(json.dumps({
    'address':'0xafedfe', 'before':before.hex(), 'after':after.hex(),
    'scope':'capture both offset propagation media before form UI calls'},indent=2)+'\\n')
record_stop = 0x922df6 - 0x400000
before, after = bytes.fromhex('a1b876180183'), bytes.fromhex('ff25f8124000')
assert image[record_stop:record_stop+6] == before
image[record_stop:record_stop+6] = after
(out/'multiple-entry-record-stop.json').write_text(json.dumps({
    'address':'0x922df6', 'before':before.hex(), 'after':after.hex(),
    'scope':'capture original Nd and ME1/ME2 record eligibility'},indent=2)+'\\n')
(out / 'image.bin').write_bytes(image)
''')
    exec(compile(builder, str(base/'build_native.py'), 'exec'), {'__file__': str(base/'build_native.py')})

# The wizard exports use VB's actual VarFormat on a numeric value and two BSTRs.
runtime = here.parent/'hypex-design/native'
out = here/'native'
with TemporaryDirectory() as temp:
    elf = Path(temp)/'export.elf'
    subprocess.run(['gcc','-m32','-O1','-fno-pie','-no-pie','-fno-stack-protector','-fno-builtin',
                    '-nostdlib','-static','-Wl,--build-id=none','-Wl,-T,'+str(runtime/'layout.ld'),
                    '-I',str(runtime),str(here/'export_field.c'),'-o',str(elf)],check=True)
    subprocess.run(['objcopy','-O','binary',str(elf),str(out/'export-fields.bin')],check=True)
