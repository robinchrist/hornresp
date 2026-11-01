#include <sys/mman.h>
#include <stdio.h>
#include <stdlib.h>
#include <stdint.h>
static void load(const char *path,uintptr_t address,size_t capacity) {
    if(mmap((void *)address,capacity,PROT_READ|PROT_WRITE|PROT_EXEC,
            MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED_NOREPLACE,-1,0)==MAP_FAILED) exit(100);
    FILE *f=fopen(path,"rb"); if(!f) exit(101);
    size_t n=fread((void *)address,1,capacity,f);
    if(ferror(f) || n==capacity) exit(102);
    fclose(f);
}
extern void enter_compat(void);
__asm__(".text\n.global enter_compat\nenter_compat:\n"
        "push %rbp\n push %rbx\n push %r12\n push %r13\n push %r14\n push %r15\n"
        "mov %rsp,0x300100e0\n lea return64(%rip),%rax\n mov %eax,0x300100d8\n"
        "movw $0x33,0x300100dc\n mov $0x2b,%ax\n mov %ax,%ds\n mov %ax,%es\n"
        "mov $0x3000fff0,%esp\n pushq $0x23\n pushq $0x20000000\n lretq\n"
        "return64:\n mov 0x300100e0,%rsp\n xor %eax,%eax\n mov %ax,%ds\n mov %ax,%es\n"
        "pop %r15\n pop %r14\n pop %r13\n pop %r12\n pop %rbx\n pop %rbp\n ret\n");
int main(int argc,char **argv) {
    if(argc!=8) return 103;
    load(argv[1],0x73420000,0x200000);
    load(argv[2],strtoul(argv[3],0,0),0x200000);
    load(argv[4],0x20000000,0x100000);
    if(mmap((void *)0x30000000,0x20000,PROT_READ|PROT_WRITE,
            MAP_PRIVATE|MAP_ANONYMOUS|MAP_FIXED_NOREPLACE,-1,0)==MAP_FAILED) return 104;
    uint32_t *entries=(uint32_t *)0x30010100;
    for(int i=0;i<3;i++) entries[i]=strtoul(argv[5+i],0,0);
    if(fread((void *)0x30010000,1,100,stdin)!=100) return 96;
    enter_compat();
    int status=*(volatile int *)0x300100d0;
    if(status) return status;
    if(fwrite((void *)0x30010080,1,80,stdout)!=80) return 98;
    return 0;
}
