/* Original Hypex numeric slice. Actual supplied formatter; prepared numeric inputs. */
#include "native/format_support.inc"
static unsigned char hypex_frame[2048] __attribute__((used));
static u32 hypex_base __attribute__((used));
static double hypex_throat;
static void *STD hypex_collection(void *self) { return &full_collection; }
static int STD hypex_item(void *self,u32 index,void **out) {
    if(index!=4) finish(97); *out=&full_text; return 0;
}
static int STD hypex_get(void *self,void **out) { *out=&hypex_throat; return 0; }
static double STD hypex_parse(void *text) { if(text!=&hypex_throat) finish(97); return hypex_throat; }
static Variant *FAST hypex_copy(Variant *out,Variant *value) {
    if(value->type==9 && value->value.p==&full_text) return put(out,hypex_throat);
    return full_copy(out,value);
}
static double STD hypex_double(Variant *value) { return full_number(value); }
static short STD hypex_less(Variant *right,Variant *left) { return full_number(left)<full_number(right)?-1:0; }
static short STD hypex_greater(Variant *right,Variant *left) { return full_number(left)>full_number(right)?-1:0; }
static void STD hypex_message(void) { finish(98); }
static __attribute__((used)) void STD hypex_capture_frame(u32 frame) {
    int offsets[]={0x60,0x204,0xe4,0x2e4,0x274,0x294,0x134};
    if(((Request *)0x30010000)->operation==2) {
        int intermediates[]={0xc0,0x264,0x1c4,0x214,0x284,0xf4,0x164};
        for(int i=0;i<7;++i) offsets[i]=intermediates[i];
    }
    for(int i=0;i<7;++i) ((double *)0x30010080)[i]=full_number((Variant *)(frame-offsets[i]));
    ((double *)0x30010080)[7]=full_number((Variant *)0x11874f0);
    ((double *)0x30010080)[8]=full_number((Variant *)0x1187554);
    ((double *)0x30010080)[9]=full_number((Variant *)0x1187118);
    finish(0);
}
static __attribute__((naked,noreturn)) void hypex_capture(void) {
    __asm__ volatile("pushl %ebp; call hypex_capture_frame; ud2");
}
static __attribute__((naked,noreturn)) void hypex_entry(void) {
    __asm__ volatile("movl hypex_base,%ebp; movl 0x401018,%esi; movl 0x4011a0,%edi; movl 0x401278,%ebx; movl $0x8216d8,%eax; jmp *%eax");
}
void run(void) {
    Request *r=(Request *)0x30010000;
    locale_id=0x409;
    u16 control=0x27f;
    __asm__ volatile("fninit; fldcw %0" :: "m"(control));
#include "native/oleaut_setup.inc"
    setup();
    install(0x401018,hypex_copy); install(0x401120,hypex_copy);
    install(0x4010a8,hypex_copy); install(0x40128c,hypex_copy);
    install(0x4011a0,full_multiply); install(0x401270,full_add);
    install(0x401004,full_subtract); install(0x4011c0,full_divide);
    install(0x40123c,full_less); install(0x40111c,full_greater);
    install(0x40110c,hypex_less); install(0x401000,hypex_greater);
    install(0x40124c,hypex_double); install(0x4011c4,hypex_double);
    install(0x401278,conversion_duplicate); install(0x401248,full_power);
    install(0x401090,(void *)0x7351753b); install(0x4011c8,(void *)0x73502ffd);
    install(0x4010dc,hypex_message);
    install(0x4010e4,full_object_set); install(0x401214,hypex_parse);
    install(0x4012ec,release); install(0x401060,release_list); install(0x4012e8,release);
    *(void **)full_object=full_methods; full_methods[820/4]=(u32)hypex_collection;
    full_collection_methods[64/4]=(u32)hypex_item;
    full_text_methods[160/4]=(u32)hypex_get;
    *(u32 *)0x7352fe5c=0x77a312f7;
    hypex_base=(u32)hypex_frame+1536;
    hypex_throat=r->input[2];
    *(void **)(hypex_base+8)=full_object;
    int offsets[]={0x2d4,0x1b4,0x104,0x114,0x90,0xa0,0x234};
    double inputs[]={r->input[0],r->input[1],r->input[2]*1e-4,r->input[3]*1e-4,
                     r->input[4],r->input[5]*1e-3,r->input[6]==0?4:r->input[6]};
    for(int i=0;i<7;++i) put((Variant *)(hypex_base-offsets[i]),inputs[i]);
    put((Variant *)0x1187024,34400); put((Variant *)0x1187034,344);
    put((Variant *)0x1187044,.001205); put((Variant *)0x1187054,1.205);
    put((Variant *)0x1187960,1); put((Variant *)0x1187704,1);
    if(r->operation>2) finish(94);
    u32 capture=r->operation!=1?0x82230b:0x823fcf;
    unsigned char *code=(unsigned char *)capture;
    code[0]=0xff; code[1]=0x25; *(u32 *)(code+2)=0x4012f8;
    install(0x4012f8,hypex_capture);
    hypex_entry();
}
__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16,%esp\n call run\n ud2\n.popsection\n");
