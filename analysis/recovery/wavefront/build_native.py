"""Execute the original frmWavefront iteration with prepared numeric arrays."""
from pathlib import Path
from tempfile import TemporaryDirectory

HERE = Path(__file__).resolve().parent
BASE = HERE.parent/'topologies'
source = BASE/'native_oracle.c'
fixtures = '\n'.join((HERE/name).read_text() for name in ('fixture.c','presets_fixture.c','record_fixture.c'))
code = source.read_text().replace('void run(void) {', fixtures+'\nvoid run(void) {', 1)
code = code.replace('    if (v->type == 0x4003)', '    if (v->type == 0x4005) return *(double *)v->value.p;\n    if (v->type == 0x4003)',1)
code = code.replace('        default: fail(90);', '''        default:
            *(double *)0x30010100 = v->type;
            *(u32 *)0x30010110 = (u32)__builtin_return_address(1);
            fail(90);''',1)
code = code.replace('static void missing(void) { fail(91); }', '''static void missing(void) {
    *(u32 *)0x30010110 = (u32)__builtin_return_address(0);
    fail(91);
}''',1)
code = code.replace('    Variant inputs[12]', '''    if (request.operation == 360) wave_fixture(&request);
    if (request.operation == 361) preset_fixture(&request);
    if (request.operation == 362) record_fixture(&request);
    Variant inputs[12]''', 1)
builder = BASE/'build_native.py'
program = builder.read_text().replace('for start, end in [', '''for start, end in [
    (0x1010eb0, 0x1011a67), (0x1012740, 0x1019f20), (0x101b1b0, 0x1028ef0),
    (0x10c7fa0, 0x10c9c40),''', 1)
program = program.replace("out = root / 'analysis/recovery/topologies/native'", f'out = Path({str(HERE/"native")!r})')
program = program.replace("'-fno-builtin',", "'-fno-builtin', '-fno-omit-frame-pointer',",1)
with TemporaryDirectory(prefix='hornresp-wavefront-') as directory:
    generated = Path(directory)/'native_oracle.c'
    generated.write_text(code)
    host = Path(directory)/'native_oracle_host.c'
    host_source = (BASE/host.name).read_text().replace('    enter_compat();', '''    if (*(uint32_t *)0x30010000 == 362 &&
        fread((void *)0x30010120, 1, 100, stdin) != 100) return 96;
    enter_compat();''', 1).replace('    if (fwrite', '''    if (*(uint32_t *)0x30010000 == 361 || *(uint32_t *)0x30010000 == 362) {
        size_t side = *(double *)0x30010080;
        if (side < 27 || side > 135) return 98;
        if (fwrite((void *)0x30010088, 1, 8, stdout) != 8 ||
            fwrite((void *)0x30011000, 1, side*side, stdout) != side*side) return 98;
        return 0;
    }
    if (fwrite''',1)
    host.write_text(('''#define _GNU_SOURCE
#include <signal.h>
#include <ucontext.h>
''' + host_source).replace('int main(int argc, char **argv) {', '''static void fault(int signal, siginfo_t *info, void *context) {
    ucontext_t *cpu = context;
    fprintf(stderr, "Fault %d at %#llx, address %p\\n", signal,
            (unsigned long long)cpu->uc_mcontext.gregs[REG_RIP], info->si_addr);
    const uint32_t *stack = (const uint32_t *)cpu->uc_mcontext.gregs[REG_RSP];
    if ((uintptr_t)stack >= 0x30000000 && (uintptr_t)stack <= 0x3001ff80) {
        for (int i = 0; i < 20; ++i) fprintf(stderr, "%08x ", stack[i]);
        fputc('\\n', stderr);
    }
    _Exit(97);
}
int main(int argc, char **argv) {
    struct sigaction faults = {.sa_sigaction=fault, .sa_flags=SA_SIGINFO};
    sigaction(SIGSEGV, &faults, NULL);''',1))
    program = program.replace("str(root / 'analysis/recovery/topologies/native_oracle.c')", repr(str(generated)))
    program = program.replace("str(root / 'analysis/recovery/topologies/native_oracle_host.c')", repr(str(host)))
    exec(compile(program, str(builder), 'exec'), {'__file__': str(builder)})
