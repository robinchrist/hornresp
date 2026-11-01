"""Isolate main phase binding without changing any frozen driver/root fixture."""
import hashlib
import json
from pathlib import Path
import subprocess

ROOT=Path(__file__).resolve().parents[3]
OUT=Path(__file__).resolve().parent
NATIVE=OUT/'native'
NATIVE.mkdir(exist_ok=True)
base=ROOT/'analysis/recovery/drivers_chambers/native_oracle.c'
text=base.read_text()
old='void run(void) {\n    setup();'
new='void base_run(void) {\n    setup();\n    main_phase_setup();'
assert text.count(old)==1
text=text.replace(old,new)
old_entry='        main_driver_entry();\n'
new_entry='        main_phase_prepare_entry();\n        main_driver_entry();\n'
assert text.count(old_entry)==1
text=text.replace(old_entry,new_entry)
(NATIVE/'driver-base.c').write_text('static void main_phase_setup(void);\nstatic void main_phase_prepare_entry(void);\n'+text)
(NATIVE/'layout.ld').write_bytes((ROOT/'analysis/recovery/drivers_chambers/native/layout.ld').read_bytes())
(NATIVE/'image.bin').write_bytes((ROOT/'analysis/recovery/drivers_chambers/native/image.bin').read_bytes())
subprocess.run(['gcc','-m32','-O1','-fno-pie','-no-pie','-fno-stack-protector','-fno-builtin',
               '-nostdlib','-static','-Wl,--build-id=none','-Wl,-T,layout.ld',str(OUT/'native_oracle.c'),
               '-o','helpers.elf'],cwd=NATIVE,check=True)
subprocess.run(['objcopy','-O','binary','helpers.elf','helpers.bin'],cwd=NATIVE,check=True)
subprocess.run(['gcc','-O1','-no-pie','-Wl,-Ttext-segment=0x7b000000',
               str(ROOT/'tools/native_oracle_host.c'),'-o','oracle'],cwd=NATIVE,check=True)
(NATIVE/'source-binding.json').write_text(json.dumps(dict(
    source=str(base.relative_to(ROOT)),sha256=hashlib.sha256(base.read_bytes()).hexdigest(),
    changes=['Rename run to base_run and call setup hook after original setup.',
             'Call prepared source-level/filter setup immediately before original main_driver_entry.',
             'IAT numeric copy hook captures original source, Zi, current and filter metadata at original driver end, then enters original final phase arithmetic with identity acoustic continuation.'],
    image_sha256=hashlib.sha256((NATIVE/'image.bin').read_bytes()).hexdigest()),indent=2)+'\n')
print(NATIVE/'oracle')
