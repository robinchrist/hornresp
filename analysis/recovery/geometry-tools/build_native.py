"""Build a private mapped PE fixture for the geometry numerical paths."""

from pathlib import Path
from runpy import run_path
from shutil import copy2
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / 'topologies'

with TemporaryDirectory(prefix='hornresp-geometry-') as directory:
    work = Path(directory)
    native = work / 'native'
    support = (BASE / 'native_oracle.c').read_text().replace('void run(void) {', 'void unused_base_run(void) {')
    support = support.replace('default: fail(90);', '''default:
        *(double *)0x30010100=v->type;
        *(double *)0x30010108=(u32)v;
        *(u32 *)0x30010110=(u32)__builtin_return_address(1);
        fail(90);''')
    copy2(HERE / 'construction_fixture.inc', work / 'construction_fixture.inc')
    source = work / 'helpers.c'
    source.write_text(support + '\n' + (HERE / 'native_oracle.c').read_text())
    builder = (BASE / 'build_native.py').read_text()
    builder = builder.replace("out = root / 'analysis/recovery/topologies/native'", f'out = Path({str(native)!r})')
    builder = builder.replace('for start, end in [',
                              'for start, end in [(0x1180330,0x1180d26), (0xfca120,0xfcac60), '
                              '(0xfbb420,0xfbba50), (0xff0f80,0xff1530), (0xfccc90,0xfce789), '
                              '(0xfaea90,0xfb9650), (0xff4820,0xff51b0), ')
    builder = builder.replace("str(root / 'analysis/recovery/topologies/native_oracle.c')", repr(str(source)))
    builder = builder.replace("print(out / 'oracle')", "")
    builder = builder.replace("'-fno-builtin', '-nostdlib'", "'-fno-builtin', '-fno-omit-frame-pointer', '-nostdlib'")
    exec(compile(builder, str(BASE / 'build_native.py'), 'exec'), {'__file__': str(BASE / 'build_native.py')})
    output = HERE / 'native'
    output.mkdir(exist_ok=True)
    for artifact in ('oracle', 'image.bin', 'helpers.bin'):
        copy2(native / artifact, output / artifact)
print(output / 'oracle')
run_path(str(HERE / 'formatting/build.py'))
