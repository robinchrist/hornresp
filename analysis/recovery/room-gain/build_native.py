"""Build a private x86 image for the room-gain importer's numeric continuation."""

from pathlib import Path
from shutil import copy2
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
BASE = HERE.parent/'topologies'
OUT = HERE/'native'


def replace_once(source, before, after):
    assert source.count(before) == 1, before
    return source.replace(before, after)


with TemporaryDirectory(prefix='hornresp-room-gain-native-') as directory:
    work = Path(directory)
    source = (BASE/'native_oracle.c').read_text()
    source = replace_once(source, 'void run(void) {', 'void unused_base_run(void) {')
    (work/'helpers.c').write_text(source+'\n'+(HERE/'native_oracle.c').read_text())

    host = (BASE/'native_oracle_host.c').read_text()
    host = '#define _GNU_SOURCE\n#include <signal.h>\n#include <ucontext.h>\n'+host
    host = replace_once(host, 'int main(int argc, char **argv) {', '''static void room_fault(int signal, siginfo_t *info, void *context) {
    ucontext_t *cpu=context;
    unsigned *stack=(unsigned *)cpu->uc_mcontext.gregs[REG_RSP];
    fprintf(stderr,"room gain fault at %#llx accessing %p (frame %#llx, stack %p: %#x %#x %#x)\\n",
            (unsigned long long)cpu->uc_mcontext.gregs[REG_RIP], info->si_addr,
            (unsigned long long)cpu->uc_mcontext.gregs[REG_RBP], stack,
            stack[0], stack[1], stack[2]);
    _Exit(105);
}

int main(int argc, char **argv) {
    struct sigaction diagnostic={.sa_sigaction=room_fault, .sa_flags=SA_SIGINFO};
    sigaction(SIGSEGV, &diagnostic, NULL);''')
    host = replace_once(host, 'if (fread((void *)0x30010000, 1, 100, stdin) != 100)',
                        'if (fread((void *)0x30010200, 8, 130, stdin) != 130)')
    host = replace_once(host, 'if (fwrite((void *)0x30010080, 1, 80, stdout) != 80)',
                        'if (fwrite((void *)0x30012000, 8, 1601, stdout) != 1601)')
    (work/'host.c').write_text(host)

    build = work/'native'
    builder = (BASE/'build_native.py').read_text()
    builder = replace_once(builder, "out = root / 'analysis/recovery/topologies/native'", f'out = Path({str(build)!r})')
    builder = replace_once(builder, "str(root / 'analysis/recovery/topologies/native_oracle.c')", repr(str(work/'helpers.c')))
    builder = replace_once(builder, "str(root / 'analysis/recovery/topologies/native_oracle_host.c')", repr(str(work/'host.c')))
    builder = replace_once(builder, "print(out / 'oracle')", "")
    exec(compile(builder, str(BASE/'build_native.py'), 'exec'), {'__file__': str(BASE/'build_native.py')})
    OUT.mkdir(exist_ok=True)
    for name in ('oracle','image.bin','helpers.bin'):
        copy2(build/name, OUT/name)
print(OUT/'oracle')
