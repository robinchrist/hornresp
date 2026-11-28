/* Exercise the three formatting passes of the Multiple Entry text exporters. */
#include "format_support.inc"
static unsigned char editor[1600];
static void *vtable[755],*profiles[5];
static void STD end_edit(void *form) {
    double *result=(double *)0x30010080;
    for (unsigned i=0;i<5;++i) result[i]=*(double *)(editor+1444+8*i);
    finish(0);
}
static double STD as_double(Variant *v) {return full_number(v);}
static void edit_junctions(Request *r) {
    static const u16 names[3][4]={{'C','o','n',0},{'E','x','p',0},{'P','a','r',0}};
    setup();
    install(0x401278,conversion_duplicate); install(0x401090,(void *)0x7351753b);
    install(0x401144,profile_string_compare); install(0x40124c,as_double);
    install(0x401018,full_copy);
    *(void ***)editor=vtable; vtable[3016/4]=end_edit;
    *(void ***)(editor+504)=profiles;
    unsigned mask=(unsigned)r->input[9], kinds=(unsigned)r->input[10];
    for (unsigned i=0;i<5;++i) *(double *)(editor+1444+8*i)=r->input[i];
    for (unsigned i=0;i<4;++i) {
        profiles[i+1]=(void *)names[kinds%3]; kinds/=3;
        *(double *)(editor+1524+8*i)=r->input[5+i];
    }
    for (unsigned i=0;i<3;++i) *(short *)(editor+148+4*i)=mask&(1<<i)?-1:0;
    ((void (STD *)(void *))0xb0e620)(editor);
    finish(99);
}
typedef Variant *(STD *Format)(Variant *,Variant *,Variant *,int,int);
static void format(Variant *out,Variant *value,u16 *text) {
    Variant pattern={.type=8,.value.p=text};
    ((Format)0x7351753b)(out,value,&pattern,1,1);
}
void run(void) {
    Request *r=(Request *)0x30010000;
    locale_id=0x409;
    u16 fpu=0x27f;
    __asm__ volatile("fninit; fldcw %0"::"m"(fpu));
#include "oleaut_setup.inc"
    if(r->operation==376) edit_junctions(r);
    Variant v={0},six={0},fixed={0},padded={0};
    static struct {u32 bytes; u16 s[6];} millimetres={10,{'0','.','0','0','0',0}};
    static struct {u32 bytes; u16 s[5];} cents={8,{'0','.','0','0',0}};
    put(&v,r->input[0]);
    format(&six,&v,(u16 *)0x4564b8);
    format(&fixed,&six,r->input[1]==3?millimetres.s:cents.s);
    format(&padded,&fixed,(u16 *)0x4564d0);
    if (padded.type!=8) finish(97);
    u16 *s=padded.value.p;
    unsigned n=((u32 *)s)[-1]/2;
    if (n>9) finish(98);
    double *out=(double *)0x30010080;
    out[0]=n;
    for(unsigned i=0;i<n;++i) out[i+1]=s[i];
    finish(0);
}
__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16,%esp\n call run\n ud2\n.popsection\n");
