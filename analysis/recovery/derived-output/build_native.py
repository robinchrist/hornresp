"""Build isolated numeric calls against the supplied Hornresp 60.60 image."""
from pathlib import Path
from shutil import copy2
from tempfile import TemporaryDirectory

here = Path(__file__).resolve().parent
base = here.parent/'topologies'
with TemporaryDirectory(prefix='hornresp-derived-') as temp:
    native = Path(temp)/'native'
    builder = (base/'build_native.py').read_text()
    builder = builder.replace("out = root / 'analysis/recovery/topologies/native'", f'out = Path({str(native)!r})')
    builder = builder.replace("str(root / 'analysis/recovery/topologies/native_oracle.c')", repr(str(here/'native_oracle.c')))
    builder = builder.replace('for start, end in [', 'for start, end in [(0xa0ac00,0xa0c910),', 1)
    builder = builder.replace("print(out / 'oracle')", "")
    exec(compile(builder,str(base/'build_native.py'),'exec'),{'__file__':str(base/'build_native.py')})
    (here/'native').mkdir(exist_ok=True)
    for name in ('oracle','image.bin','helpers.bin'):
        copy2(native/name,here/'native'/name)
