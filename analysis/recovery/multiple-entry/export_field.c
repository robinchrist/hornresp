/* Exercise the three formatting passes of the Multiple Entry text exporters. */
#include "format_support.inc"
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
