"""Private original TL sizing fixture; reuse the bounded design numeric support."""
from pathlib import Path

ROOT=Path(__file__).resolve().parents[3]
HERE=Path(__file__).resolve().parent
builder=(ROOT/'analysis/recovery/design-tools/build.py').read_text()
builder=builder.replace('HERE = Path(__file__).resolve().parent',f'HERE = Path({str(HERE)!r})')
builder=builder.replace('(0x1175850,0x11846f0)','(0xe5afe0,0xe5cb50),(0x116e610,0x11846f0)')

exec(compile(builder,str(HERE/'build_native.py'),'exec'),{'__file__':str(HERE/'build_native.py')})

import json
manifest=json.loads((HERE/'native/manifest.json').read_text())
manifest['entries']={'sizing_core':'0x116e610','ui_success_stores':'0xe5afe0',
    'length_factor':'0x1170b70','mjk2006_length':'0x1171240',
    'mjk2006_area':'0x1172df0','mjk2006_qts':'0x1174a60','driver_position':'0x1174f40',
    'TL_BB4':'0x1175850','TL_QB3':'0x1177510','TL_C4':'0x11791b0'}
manifest['boundary']='numeric controls and Variant services; UI success exits at first refresh method3484 after five original geometry stores'
(HERE/'native/manifest.json').write_text(json.dumps(manifest,indent=2)+'\n')
