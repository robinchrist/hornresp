"""Build the original fixed-decimal formatter and Print File buffer adapter."""

from pathlib import Path
from shutil import copy2
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
BASE = HERE.parents[1] / 'runtime-formatting'
base_builder = BASE / 'build.py'
base_source = BASE / 'native_oracle.c'
base_host = BASE / 'native_host.c'

with TemporaryDirectory(prefix='hornresp-geometry-format-') as tmp:
    work = Path(tmp)
    source = base_source.read_text()
    source = source.replace('void run(void) {', (HERE / 'print_fixture.inc').read_text()+'\nvoid run(void) {')
    source = source.replace('request->input[0] <= 0', 'request->input[0] <= 0 && request->operation < 3')
    source = source.replace('request->operation!=10 &&', 'request->operation!=3 && request->operation!=4 && request->operation!=10 &&')
    source = source.replace('    if(request->operation>=10)', '''    if (request->operation==3 || request->operation==4) construction_print(request);
    if(request->operation>=10)''')
    (work / base_source.name).write_text(source)
    host = base_host.read_text().replace('if(fwrite((void *)0x30010080,1,80,stdout)!=80) return 98;',
                                         'size_t size=*(unsigned *)0x30010200;\n'
                                         '    if (size>1024 || fwrite((void *)0x30010204,1,size,stdout)!=size) return 98;')
    (work / base_host.name).write_text(host)
    script = base_builder.read_text().replace('HERE = Path(__file__).resolve().parent', f'HERE = Path({str(work)!r})')
    image = HERE.parent / 'native/image.bin'
    script = script.replace("profile / 'native/image.bin'", f'Path({str(image)!r})')
    exec(compile(script, str(base_builder), 'exec'), {'__file__': str(base_builder)})
    native = HERE / 'native'
    native.mkdir(exist_ok=True)
    for name in ('oracle', 'helpers.bin', 'horn-image.bin', 'vb-image.bin', 'oa2k.image.bin'):
        copy2(work / 'native' / name, native / name)
print(native / 'oracle')
