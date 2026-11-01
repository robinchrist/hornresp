#define _GNU_SOURCE
#include <sys/mman.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
#include <signal.h>
#include <ucontext.h>
static void load(const char *path,uintptr_t address,size_t capacity) {
    if(mmap((void *)address,capacity,PROT_READ|PROT_WRITE|PROT_EXEC,
        MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED_NOREPLACE,-1,0)==MAP_FAILED) exit(100);
    FILE *file=fopen(path,"rb"); if(!file) exit(101);
    size_t count=fread((void *)address,1,capacity,file);
    if(ferror(file) || count==capacity) exit(102);
    fclose(file);
}
extern void enter_compat(void);
__asm__(".text\n.global enter_compat\nenter_compat:\n"
    "push %rbp\n push %rbx\n push %r12\n push %r13\n push %r14\n push %r15\n"
    "mov %rsp,0x300100e0\n lea return64(%rip),%rax\n mov %eax,0x300100d8\n"
    "movw $0x33,0x300100dc\n mov $0x2b,%ax\n mov %ax,%ds\n mov %ax,%es\n"
    "mov $0x3000fff0,%esp\n pushq $0x23\n pushq $0x20000000\n lretq\n"
    "return64:\n mov 0x300100e0,%rsp\n xor %eax,%eax\n mov %ax,%ds\n mov %ax,%es\n"
    "pop %r15\n pop %r14\n pop %r13\n pop %r12\n pop %rbx\n pop %rbp\n ret\n");
static void fault(int sig,siginfo_t *info,void *context) {
    ucontext_t *state=context;
    fprintf(stderr,"signal%d pc=%llx address=%p sp=%llx\n",sig,
        (unsigned long long)state->uc_mcontext.gregs[REG_RIP],info->si_addr,
        (unsigned long long)state->uc_mcontext.gregs[REG_RSP]);
    uintptr_t stack=state->uc_mcontext.gregs[REG_RSP];
    if(stack>=0x30000000 && stack<0x3001ff00) {
        unsigned int *p=(unsigned int *)stack;
        fprintf(stderr,"stack %x %x %x %x %x %x\n",p[0],p[1],p[2],p[3],p[4],p[5]);
    }
    _exit(128+sig);
}
int main(int argc,char **argv) {
    if(argc!=5) return 103;
    struct sigaction action={.sa_sigaction=fault,.sa_flags=SA_SIGINFO};
    sigaction(SIGSEGV,&action,0); sigaction(SIGILL,&action,0);
    load(argv[1],0x73420000,0x200000);
    load(argv[2],0x779b0000,0x200000);
    load(argv[3],0x20000000,0x100000);
    load(argv[4],0x400000,0xdb0000);
    if(mmap((void *)0x30000000,0x20000,PROT_READ|PROT_WRITE,
        MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED_NOREPLACE,-1,0)==MAP_FAILED) return 104;
    if(fread((void *)0x30010000,1,100,stdin)!=100) return 96;
    enter_compat();
    int status=*(volatile int *)0x300100d0;
    if(status) fprintf(stderr,"status%d caller=%x locale=%g type=%g\n",status,
        *(unsigned int *)0x300100d4,((double *)0x30010080)[8],((double *)0x30010080)[9]);
    if(fwrite((void *)0x30010080,1,80,stdout)!=80) return 98;
    return status;
}
