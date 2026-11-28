#define _GNU_SOURCE
#include <signal.h>
#include <ucontext.h>
/* Native 64-bit I/O; compatibility mode is used only for numerical execution. */
#include <sys/mman.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <string.h>

static void load(const char *path, void *address, size_t capacity) {
    void *memory = mmap(address, capacity, PROT_READ | PROT_WRITE | PROT_EXEC,
                        MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED_NOREPLACE, -1, 0);
    if (memory == MAP_FAILED) { perror("mmap"); exit(100); }
    FILE *file = fopen(path, "rb");
    if (!file) { perror(path); exit(101); }
    size_t size = fread(memory, 1, capacity, file);
    if (ferror(file) || size == capacity) exit(102);
    fclose(file);
}

extern void enter_compat(void);
__asm__(
    ".text\n.global enter_compat\nenter_compat:\n"
    "push %rbp\n push %rbx\n push %r12\n push %r13\n push %r14\n push %r15\n"
    "mov %rsp, 0x300100e0\n"
    "lea return64(%rip), %rax\n mov %eax, 0x300100d8\n"
    "movw $0x33, 0x300100dc\n"
    "mov $0x2b, %ax\n mov %ax, %ds\n mov %ax, %es\n"
    "mov $0x3000fff0, %esp\n pushq $0x23\n pushq $0x20000000\n lretq\n"
    "return64:\n mov 0x300100e0, %rsp\n xor %eax, %eax\n mov %ax, %ds\n mov %ax, %es\n"
    "pop %r15\n pop %r14\n pop %r13\n pop %r12\n pop %rbx\n pop %rbp\n ret\n"
);

static void crash(int sig, siginfo_t *info, void *context) {
    ucontext_t *c=context;
    fprintf(stderr, "fault %d address %p pc %#llx frame %#llx\n", sig, info->si_addr,
            (unsigned long long)c->uc_mcontext.gregs[REG_RIP],
            (unsigned long long)c->uc_mcontext.gregs[REG_RBP]);
    _Exit(110);
}
int main(int argc, char **argv) {
    struct sigaction action={.sa_sigaction=crash,.sa_flags=SA_SIGINFO};
    sigaction(SIGSEGV,&action,0);

    if (argc != 3) return 103;
    load(argv[1], (void *)0x400000, 0xdb0000);
    load(argv[2], (void *)0x20000000, 0x100000);
    if (mmap((void *)0x30000000, 0x20000, PROT_READ | PROT_WRITE,
             MAP_PRIVATE | MAP_ANONYMOUS | MAP_FIXED_NOREPLACE, -1, 0) == MAP_FAILED) return 104;
    if (fread((void *)0x30011000, 1, 260, stdin) != 260) return 96;
    if ((*(uint32_t *)0x30011000 & 0x1000) &&
        fread((void *)0x30011104, 1, 160, stdin) != 160) return 96;
    enter_compat();
    int status = *(volatile int *)0x300100d0;
    if (status) { fprintf(stderr, "numeric fixture status %d at helper caller %#x\n", status, *(unsigned *)0x300100d4); fprintf(stderr, "diagnostic %g %g at %#x\n", *(double *)0x30010100,*(double *)0x30010108,*(unsigned *)0x30010110); return status; }
    if (fwrite((void *)0x30010080, 1, 80, stdout) != 80) return 98;
    return 0;
}
