"""Build the isolated two/three-entry pressure and flow fixture."""
from pathlib import Path
from tempfile import TemporaryDirectory

here = Path(__file__).resolve().parent
base = here.parent / 'topologies'
builder = (base/'build_native.py').read_text()
with TemporaryDirectory() as temp:
    host = Path(temp)/'host.c'
    host.write_text((base/'native_oracle_host.c').read_text().replace(
        '0x30010000, 1, 100, stdin) != 100', '0x30011000, 1, 260, stdin) != 260'))
    builder = builder.replace("out = root / 'analysis/recovery/topologies/native'",
                              f"out = Path({str(here/'native')!r})")
    builder = builder.replace("str(root / 'analysis/recovery/topologies/native_oracle.c')", repr(str(here/'native_oracle.c')))
    builder = builder.replace("str(root / 'analysis/recovery/topologies/native_oracle_host.c')", repr(str(host)))
    builder = builder.replace("for start, end in [", "for start, end in [(0x1134280, 0x1134990),", 1)
    exec(compile(builder, str(base/'build_native.py'), 'exec'), {'__file__': str(base/'build_native.py')})
