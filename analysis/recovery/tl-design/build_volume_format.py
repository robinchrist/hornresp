"""Qualify TL's literal0.000 volume display using supplied VB/OLE bytes."""
from pathlib import Path

ROOT=Path(__file__).resolve().parents[3]
BASE=ROOT/'analysis/recovery/runtime-formatting'
HERE=Path(__file__).resolve().parent/'formatting'
HERE.mkdir(exist_ok=True)
source=(BASE/'native_oracle.c').read_text()
old="static const u16 integer_pattern[]={'0',0};"
new="static const u16 integer_pattern[]={'0','.','0','0','0',0};"
assert old in source
(HERE/'native_oracle.c').write_text(source.replace(old,new))
builder=(BASE/'build.py').read_text()
builder=builder.replace('ROOT = Path(__file__).resolve().parents[3]',f'ROOT = Path({str(ROOT)!r})')
builder=builder.replace('HERE = Path(__file__).resolve().parent',f'HERE = Path({str(HERE)!r})')
builder=builder.replace("str(HERE / 'native_host.c')",f"str(Path({str(BASE/'native_host.c')!r}))")
exec(compile(builder,str(HERE/'build.py'),'exec'),{'__file__':str(HERE/'build.py')})
