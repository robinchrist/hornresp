"""Compile the existing numeric VB host with the closed-box Q fixture."""
from pathlib import Path

here = Path(__file__).resolve().parent
base = here.parent / 'topologies/build_native.py'
builder = base.read_text().replace("out = root / 'analysis/recovery/topologies/native'",
                                   f"out = Path({str(here/'native')!r})")
builder = builder.replace('for start, end in [', 'for start, end in [(0xa0a140, 0xa0ac00), (0x9b5ea0, 0x9b6750), (0x111c790, 0x1121850),', 1)
builder = builder.replace("str(root / 'analysis/recovery/topologies/native_oracle.c')",
                          repr(str(here / 'native_oracle.c')))
exec(compile(builder, str(base), 'exec'), {'__file__': str(base)})

# The private stop captures the two filter globals before acoustic dispatch.
import json
image = here / 'native/image.bin'
contents = bytearray(image.read_bytes())
address = 0x10d8496
offset = address - 0x400000
before = bytes.fromhex('668b0d32751801')
after = bytes.fromhex('ff25fc12400090')
assert contents[offset:offset+7] == before
contents[offset:offset+7] = after
image.write_bytes(contents)
(here/'native/filter-stop.json').write_text(json.dumps(dict(address=hex(address),
    before=before.hex(), after=after.hex()), indent=2)+'\n')
