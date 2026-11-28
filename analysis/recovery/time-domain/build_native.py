"""Build private native x86 probes for the time-domain calculation and export."""

from pathlib import Path
from shutil import copy2
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
BASE = ROOT / 'analysis/recovery/topologies'
OUT = HERE / 'native'


def replace_once(source, before, after):
    assert source.count(before) == 1, before
    return source.replace(before, after, 1)


with TemporaryDirectory(prefix='hornresp-time-domain-') as directory:
    work = Path(directory)
    build = work / 'native'
    source = (BASE / 'native_oracle.c').read_text()
    source = replace_once(source, 'case 5: return v->value.d;',
                          'case 4: return *(float *)&v->value; case 5: return v->value.d;')
    source = replace_once(source, 'default: fail(90);', '''default:
        *(double *)0x30010100=v->type;
        *(double *)0x30010108=(u32)v;
        *(u32 *)0x30010110=(u32)__builtin_return_address(1);
        fail(90);''')
    source = replace_once(source, 'void run(void) {', 'void unused_base_run(void) {')
    source = replace_once(source, 'static void missing(void) { fail(91); }', '''static void missing(void) {
        *(u32 *)0x30010110=(u32)__builtin_return_address(0);
        fail(91);
    }''')
    source += '\n' + (HERE / 'native_oracle.c').read_text()
    (work / 'helpers.c').write_text(source)

    host = (BASE / 'native_oracle_host.c').read_text()
    host = replace_once(host, '    enter_compat();', '''    if (mmap((void *)0x31000000, 0x1000000, PROT_READ | PROT_WRITE,
             MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED_NOREPLACE, -1, 0) == MAP_FAILED) return 104;
    size_t input_size = fread((void *)0x31000000, 1, 0x200000, stdin);
    *(size_t *)0x300100e8 = input_size;
    enter_compat();''')
    host = replace_once(host, '    if (fwrite((void *)0x30010080, 1, 80, stdout) != 80) return 98;',
                        '''    unsigned size = *(unsigned *)0x30010080;
    if (size > 0x200000 || fwrite((void *)0x31200000, 1, size, stdout) != size) return 98;''')
    host = host.replace('diagnostic %g %g at','diagnostic %.16g %.16g at')
    (work / 'host.c').write_text(host)

    builder = (BASE / 'build_native.py').read_text()
    builder = replace_once(builder, "out = root / 'analysis/recovery/topologies/native'", f'out = Path({str(build)!r})')
    builder = replace_once(builder, 'for start, end in [',
                           'for start, end in [(0xca5c70, 0xcaa024), (0x6c02f0, 0x6c2ba0), '
                           '(0x83a3b0, 0x83ab00), (0x6d8cb0, 0x6d9020), (0x60cbc0, 0x60cf30), '
                           '(0xfbd8c0, 0xfbe188), (0xfd1090, 0xfd1b03), ')
    builder = replace_once(builder, "str(root / 'analysis/recovery/topologies/native_oracle.c')", repr(str(work / 'helpers.c')))
    builder = replace_once(builder, "str(root / 'analysis/recovery/topologies/native_oracle_host.c')", repr(str(work / 'host.c')))
    builder = replace_once(builder, "print(out / 'oracle')", "")
    builder = replace_once(builder, "'-fno-builtin', '-nostdlib'", "'-fno-builtin', '-fno-omit-frame-pointer', '-nostdlib'")
    exec(compile(builder, str(BASE / 'build_native.py'), 'exec'), {'__file__': str(BASE / 'build_native.py')})
    OUT.mkdir(exist_ok=True)
    for artifact in ('oracle', 'image.bin', 'helpers.bin'):
        copy2(build / artifact, OUT / artifact)
print(OUT / 'oracle')
