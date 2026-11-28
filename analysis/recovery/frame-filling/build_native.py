"""Extend the private Wizard image with frame load, flow and power captures."""

from pathlib import Path
from shutil import copy2
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
WIZARD = HERE.parent/'loudspeaker-wizard'
base_builder = WIZARD/'build.py'
base_source = WIZARD/'native_oracle.c'

with TemporaryDirectory(prefix='hornresp-frame-') as tmp:
    work = Path(tmp)
    source = base_source.read_text()
    anchor = 'void run(void) {'
    assert source.count(anchor) == 1
    source = source.replace(anchor, (HERE/'frame_fixture.inc').read_text()+'\n'+anchor)
    anchor = '    if(operation==1) {\n        *(short *)0x1187ac8='
    assert source.count(anchor) == 1
    source = source.replace(anchor, '    if(operation==24) measure_frame(r,flags);\n    if(operation==25) measure_angular_pressure(r);\n'+anchor)
    # The original reverse dispatcher receives the space factor as Ang.
    source = source.replace('put(&ang,2); put(&count,4);',
                            'put(&ang,v[10] ? v[10] : 2); put(&count,4);')
    fixture = work/base_source.name
    fixture.write_text(source)
    script = base_builder.read_text().replace(
        'OUT = HERE / \'native\'', f'OUT = Path({str(work/"native")!r})')
    script = script.replace("str(HERE / 'native_oracle.c')", repr(str(fixture)))
    script = script.replace(
        'for start, end in ((', 'for start, end in ((0x10c01f0,0x10c0550),'
        ' (0x10d70c0,0x10d78c0), (0x11667f0,0x1167630), (')
    anchor = "(OUT / 'image.bin').write_bytes(image)"
    assert script.count(anchor) == 1
    script = script.replace(anchor, '''
patch(0xdf753f, bytes.fromhex('8d8d40fbffff'), bytes.fromhex('ff25f8124000'))
patch(0xdf5a3c, bytes.fromhex('8b4d08668379'), bytes.fromhex('ff25f8124000'))
'''+anchor)
    script = script.replace("'u_frame_cardioid': '0xdb74df'},",
                            "'u_frame_cardioid': '0xdb74df', 'frame_watts': '0xdf587e'},")
    exec(compile(script,str(base_builder),'exec'), {'__file__':str(base_builder)})
    native = HERE/'native'
    native.mkdir(exist_ok=True)
    for artifact in ('image.bin','helpers.bin','manifest.json'):
        copy2(work/'native'/artifact,native/artifact)
