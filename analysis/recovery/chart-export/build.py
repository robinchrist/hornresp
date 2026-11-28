"""Map the original main chart file writers with prepared chart arrays."""

from pathlib import Path
from shutil import copy2
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / 'runtime-formatting'
base_builder = BASE / 'build.py'
base_source = BASE / 'native_oracle.c'
base_host = BASE / 'native_host.c'
shared_print = (HERE.parent / 'geometry-tools/formatting/print_fixture.inc').read_text()
print_adapter = shared_print.split('static const u16 fixed_pattern[]', 1)[0]

with TemporaryDirectory(prefix='hornresp-chart-export-') as temp:
    work = Path(temp)
    source = base_source.read_text().replace(
        'void run(void) {', print_adapter+(HERE / 'fixture.inc').read_text()+'\nvoid run(void) {')
    start = source.index('    if ((request->operation!=2')
    end = source.index('    u16 control', start)
    source = source[:start] + '''    if (request->operation < 3 || request->operation > 9 ||
        (locale_id!=0x409 && locale_id!=0x407)) finish(94);
''' + source[end:]
    source = source.replace('    if(request->operation>=10) full_conversion(request);',
                            '    chart_export(request);')
    (work / base_source.name).write_text(source)
    host = base_host.read_text()
    host = host.replace('    enter_compat();',
                        '    if(fread((void *)0x30010400,1,256,stdin)!=256) return 96;\n'
                        '    enter_compat();').replace(
        'if(fwrite((void *)0x30010080,1,80,stdout)!=80) return 98;',
        'size_t size=*(unsigned *)0x30010200;\n'
        '    if (size>1024 || fwrite((void *)0x30010204,1,size,stdout)!=size) return 98;')
    (work / base_host.name).write_text(host)
    script = base_builder.read_text().replace('HERE = Path(__file__).resolve().parent', f'HERE = Path({str(work)!r})')
    exec(compile(script, str(base_builder), 'exec'), {'__file__': str(base_builder)})
    native = HERE / 'native'
    native.mkdir(exist_ok=True)
    for name in ('oracle', 'helpers.bin', 'horn-image.bin', 'vb-image.bin', 'oa2k.image.bin'):
        copy2(work / 'native' / name, native / name)
print(native / 'oracle')
