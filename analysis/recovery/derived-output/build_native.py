"""Build isolated numeric calls against the supplied Hornresp 60.60 image."""
from pathlib import Path
from shutil import copy2
from tempfile import TemporaryDirectory

here = Path(__file__).resolve().parent
base = here.parent/'topologies'
with TemporaryDirectory(prefix='hornresp-derived-') as temp:
    native = Path(temp)/'native'
    shared = (base/'native_oracle.c').read_text()
    hook = 'put(out, number(v));'
    assert shared.count(hook) == 1
    shared = shared.replace(hook,hook + """
    if (derived_throat && out==(Variant *)0x1187bd0) {
        ((double *)0x30010080)[0]=number((Variant *)0x118787c);
        ((double *)0x30010080)[1]=number(out);
        fail(0);
    }""")
    combined = Path(temp)/'derived.c'
    combined.write_text((here/'native_oracle.c').read_text().replace(
        '#include "../topologies/native_oracle.c"', 'static int derived_throat;\n'+shared))
    builder = (base/'build_native.py').read_text()
    builder = builder.replace("out = root / 'analysis/recovery/topologies/native'", f'out = Path({str(native)!r})')
    builder = builder.replace("str(root / 'analysis/recovery/topologies/native_oracle.c')", repr(str(combined)))
    builder = builder.replace('for start, end in [', 'for start, end in [(0xa0ac00,0xa0c910),', 1)
    builder = builder.replace("print(out / 'oracle')", "")
    exec(compile(builder,str(base/'build_native.py'),'exec'),{'__file__':str(base/'build_native.py')})
    (here/'native').mkdir(exist_ok=True)
    for name in ('oracle','image.bin','helpers.bin'):
        copy2(native/name,here/'native'/name)
