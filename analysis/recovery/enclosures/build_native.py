"""Isolate original frmBandPass arithmetic without changing the supplied image."""
import hashlib
import json
import re
from pathlib import Path
import struct
import subprocess

ROOT = Path(__file__).resolve().parents[3]
HERE = Path(__file__).resolve().parent
OUT = HERE / 'native'
OUT.mkdir(exist_ok=True)
original = (ROOT / 'analysis/initial/extracted/Hornresp.exe').read_bytes()
assert hashlib.sha256(original).hexdigest() == '7d0c1433bd672229b9f0c46ec110d9175afc62f2068a163a4c15ebd6ca1faee5'
image = bytearray((ROOT / 'analysis/recovery/topologies/native/image.bin').read_bytes())
boundaries = json.loads((ROOT / 'analysis/initial/evidence/vb6-function-boundaries.json').read_text())['functions']
selected = [row for row in boundaries if 0x584440 <= int(row['function'], 16) < 0x5c96f0]
patches = []
for row in selected:
    start, end = int(row['function'], 16)-0x400000, int(row['end'], 16)-0x400000
    image[start:end] = original[start:end]
    for old, new in [(bytes.fromhex('64a100000000'), bytes.fromhex('31c090909090')),
                     (bytes.fromhex('64892500000000'), b'\x90'*7),
                     (bytes.fromhex('64890d00000000'), b'\x90'*7)]:
        cursor = start
        while (cursor := image.find(old, cursor, end)) != -1:
            patches.append(dict(address=hex(cursor+0x400000), before=old.hex(), after=new.hex()))
            image[cursor:cursor+len(old)] = new
            cursor += len(old)
(OUT / 'image.bin').write_bytes(image)
(OUT / 'patches.json').write_text(json.dumps(patches, indent=2)+'\n')
flow_names = [(40,'00585ec0',('v284','v327')), (61,'00588ae0',('v309','v354')),
    (62,'0058bc80',('v412','v465','v469','v436')),
    (91,'0058fe70',('v488','v551','v523','v489')),
    (81,'00594ab0',('v340','v318')), (82,'00597ea0',('v357','v328')),
    (92,'005b6530',('v300','v333')), (93,'005b9380',('v410','v453','v460','v429')),
    (100,'005bd590',('v391','v430')),
    (110,'0059c1c0',('v571','v534','v578','v541')),
    (120,'005a1730',('v384','v427'))]
layouts = []
for mode, stem, names in flow_names:
    code = (ROOT/f'analysis/vb6-current/pass-6/{stem}.c').read_text()
    offsets = [int(re.search(r'^.*\b'+name+r'\[[^\n]+ebp-([0-9A-Fa-f]+)h',code,re.M).group(1),16)
               for name in names]
    layouts.append('{'+','.join(map(str,[mode,*offsets,*([0]*(6-len(offsets)))]))+'}')
(OUT/'flow-layouts.h').write_text('static const int flow_layouts[][7]={'+','.join(layouts)+'};\n')
(OUT / 'layout.ld').write_text((ROOT / 'analysis/recovery/topologies/native/layout.ld').read_text())
host = (ROOT / 'analysis/recovery/topologies/native_oracle_host.c').read_text()
assert '1, 100, stdin) != 100' in host
host = '#define _GNU_SOURCE\n#include <signal.h>\n#include <ucontext.h>\n' + host
host = host.replace('int main(int argc, char **argv) {', '''static void crash(int sig, siginfo_t *info, void *context) {
    ucontext_t *c=context;
    fprintf(stderr, "fault %d address %p pc %#llx frame %#llx\\n", sig, info->si_addr,
            (unsigned long long)c->uc_mcontext.gregs[REG_RIP],
            (unsigned long long)c->uc_mcontext.gregs[REG_RBP]);
    _Exit(110);
}
int main(int argc, char **argv) {
    struct sigaction action={.sa_sigaction=crash,.sa_flags=SA_SIGINFO};
    sigaction(SIGSEGV,&action,0);
''')
host = host.replace('fread((void *)0x30010000, 1, 100, stdin) != 100',
                    'fread((void *)0x30011000, 1, 260, stdin) != 260')
host = host.replace('    enter_compat();', '''    if ((*(uint32_t *)0x30011000 & 0x1000) &&
        fread((void *)0x30011104, 1, 160, stdin) != 160) return 96;
    enter_compat();''')
(OUT / 'host.c').write_text(host)
subprocess.run(['gcc', '-m32', '-O1', '-fno-pie', '-no-pie', '-fno-stack-protector',
                '-fno-builtin', '-nostdlib', '-static', '-Wl,--build-id=none',
                '-Wl,-T,layout.ld', str(HERE/'native_oracle.c'), '-o', 'helpers.elf'], cwd=OUT, check=True)
subprocess.run(['objcopy', '-O', 'binary', 'helpers.elf', 'helpers.bin'], cwd=OUT, check=True)
subprocess.run(['gcc', '-O1', '-no-pie', '-Wl,-Ttext-segment=0x50000000', 'host.c', '-o', 'oracle'], cwd=OUT, check=True)
subprocess.run(['gcc', '-m32', '-O1', '-fno-pie', '-no-pie', '-fno-stack-protector',
                '-fno-builtin', '-nostdlib', '-static', '-Wl,--build-id=none',
                '-Wl,-T,layout.ld', str(HERE/'native_radiation.c'), '-o', 'radiation.elf'], cwd=OUT, check=True)
subprocess.run(['objcopy', '-O', 'binary', 'radiation.elf', 'radiation.bin'], cwd=OUT, check=True)
print(OUT/'oracle')
