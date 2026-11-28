/* Execute original Sample rows using prepared solver stores and VB/OLE formatters. */
#include "format_support.inc"

static unsigned char frame[4096] __attribute__((used));
static u32 methods[192], enabled[6];
static u32 *sample_view __attribute__((used))=methods;
static unsigned calls, operation;
static double *const out=(double *)0x30010080;
static Variant *const temperature=(Variant *)0x1187a34;

static void solver_probe(void) {
    Request *r=(Request *)0x30010000;
    if(calls>=2) finish(97);
    out[2+calls]=number(temperature);
    put((Variant *)0x11879a8,r->input[calls++]);
}

static void capture(void) {
    if(operation==1) {
        out[0]=calls==2?full_number((Variant *)(frame+3500-0x58)):0;
        out[1]=number(temperature);
        out[4]=calls;
    }
    finish(0);
}

static void *STD getter(void *self) {return &sample_view;}
static int STD color(void *self,u32 value) {
    if(value==0xff) out[2]=1;
    return 0;
}

static int STD compare_display_text(u32 locale,u32 flags,const u16 *a,int na,const u16 *b,int nb) {
    if(locale!=0x409 || flags!=3 || na<0 || nb<0 || na>64 || nb>64) finish(97);
    for(int i=0;i<na && i<nb;++i) {
        u16 x=a[i],y=b[i];
        if((x>127 && x!=177) || (y>127 && y!=177)) finish(97);
        if(x>='A' && x<='Z') x+='a'-'A';
        if(y>='A' && y<='Z') y+='a'-'A';
        if(x!=y) return x<y?1:3;
    }
    return na==nb?2:na<nb?1:3;
}

static Variant *STD concatenate(Variant *result,Variant *right,Variant *left) {
    if(right->type!=8 || left->type!=8) finish(97);
    if(left->value.p==(void *)0x488fcc && out[3]==0) {
        const u16 *text=right->value.p;
        struct {u32 length; u16 value[48];} numeric={0};
        if(*text++!=177) finish(97);
        while(*text) {
            unsigned i=numeric.length/2;
            if(i>=47) finish(97);
            numeric.value[i]=*text++;
            numeric.length+=2;
        }
        Variant magnitude={.type=8,.value.p=numeric.value};
        out[0]=full_number(&magnitude);
        out[3]=1;
    }
    result->type=8;
    result->value.p=left->value.p;
    return result;
}

static void print(void *descriptor,void *object,void *value) {
    static const u32 labels[]={0x489038,0x489080,0x4890cc,0x48913c,0x48917c};
    for(unsigned i=0;i<5;++i) {
        if(value!=(void *)labels[i]) continue;
        out[1]=i+1;
        const u16 *text=value;
        for(unsigned j=0;text[j];++j) out[4]+=text[j]*(j+1);
    }
}

static __attribute__((naked,noreturn)) void thermal(void) {
    __asm__ volatile("lea frame+3500,%ebp; mov $0xcc3a2d,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void maximum(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea sample_view,%esi; mov 0x4010e4,%edi;"
                     "mov 0x4011f0,%ebx; mov $0xccaec8,%eax; jmp *%eax");
}

void run(void) {
    Request *r=(Request *)0x30010000;
    operation=r->operation&255;
    const unsigned flags=r->operation>>8;
    locale_id=0x409;
    u16 fpu=0x27f;
    __asm__ volatile("fninit; fldcw %0"::"m"(fpu));
#include "oleaut_setup.inc"
    for(unsigned i=0;i<sizeof(imports)/sizeof(imports[0]);++i)
        if(same(imports[i].name,"CompareStringW"))
            *(void **)imports[i].address=compare_display_text;
    setup();
    serial_numeric_mode=1;
    install(0x401018,full_copy); install(0x40128c,full_copy);
    install(0x4011c8,(void *)0x73502ffd); *(u32 *)0x7352fe5c=0x77a312f7;
    install(0x401278,conversion_duplicate); install(0x401090,(void *)0x7351753b);
    install(0x401004,full_subtract); install(0x4010e4,full_object_set);
    install(0x4012e8,release); install(0x401060,release_list);
    install(0x4012f4,solver_probe); install(0x4012f8,capture);
    if(operation==1) {
        *(short *)0x1187a6c=(flags&1)?-1:0;
        put(temperature,r->input[2]);
        thermal();
    }
    if(operation==2) {
        *(unsigned *)0x118844c=flags&7;
        *(void **)0x11884a8=enabled;
        enabled[5]=(flags>>3)&1;
        methods[764/4]=(u32)getter;
        methods[108/4]=(u32)color;
        install(0x4011f0,concatenate); install(0x401164,print);
        put((Variant *)0x11884d4,r->input[0]);
        put((Variant *)0x1187be0,r->input[1]);
        maximum();
    }
    finish(97);
}
__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16,%esp\n call run\n ud2\n.popsection\n");
