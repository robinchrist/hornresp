/* Execute original Sample rows using prepared solver stores and VB/OLE formatters. */
#include "format_support.inc"

static unsigned char frame[4096] __attribute__((used));
static u32 methods[455], enabled[6], main_methods[206], collection_methods[17];
static u32 *sample_view __attribute__((used))=methods;
static u32 *main_view=main_methods, *collection=collection_methods;
static Variant volumes[6];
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
    } else if(operation==3) {
        out[0]=number((Variant *)(frame+3500-0x80));
        out[4]=number(volumes+5);
    } else if(operation==4) {
        out[0]=*(short *)(frame+3500-0x31c)!=0;
    }
    finish(0);
}
static void capture_rear_enabled(void) {
    out[0]=1;
    finish(0);
}

static void *STD getter(void *self) {return &sample_view;}
static void *STD main_collection(void *self) {return &collection;}
static int STD main_item(void *self, unsigned i, void **result) {
    if(i!=0) finish(97);
    *result=&collection;
    return 0;
}
static Variant *STD main_left(Variant *result, Variant *field, int n) {
    Request *r=(Request *)0x30010000;
    if(n!=3 || field->type!=9) finish(97);
    return put(result, r->operation&0x1000?0:1);
}

static short STD caption_equal(Variant *right, Variant *left) {
    if((left->type&0xfff)==8 && (right->type&0xfff)==8)
        return profile_string_compare(left->value.p,right->value.p)==0?-1:0;
    return equal(right,left);
}
static Variant *STD compare_caption(Variant *out, Variant *right, Variant *left) {
    return put(out,caption_equal(right,left));
}
static double STD sample_power(double base,double exponent) {
    return base==10 && exponent==5?1e5:full_power(base,exponent);
}
static int STD volume_probe(Variant *s1,Variant *s2,Variant *length,Variant *fc,
                            Variant *profile,Variant *parameter,Variant *other,Variant *result) {
    Request *r=(Request *)0x30010000;
    if(profile->type!=8 || calls>=2) finish(97);
    const u16 *caption=profile->value.p;
    if(*caption=='H' && number(parameter)!=10) finish(97);
    ++calls;
    out[3]=calls;
    put(result,*caption=='E'?r->input[8]:r->input[9]);
    return 0;
}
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
    } else if(operation==3 && left->value.p==(void *)0x488758 && out[5]==0) {
        out[1]=full_number(right);
        out[5]=1;
    }
    result->type=8;
    result->value.p=left->value.p;
    return result;
}

static void print(void *descriptor,void *object,void *value) {
    if(operation==3 && value==(void *)0x488700) out[2]=1;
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
static __attribute__((naked,noreturn)) void harmonic_front(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea sample_view,%esi; mov 0x4010e4,%edi;"
                     "mov 0x4011f0,%ebx; mov $0xcc621a,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void harmonic_rear(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea sample_view,%esi; mov 0x4010e4,%edi;"
                     "mov 0x4011f0,%ebx; mov $0xcc8327,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void harmonic_front_gate(void) {
    __asm__ volatile("lea frame+3500,%ebp; mov $0xcc5d37,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void harmonic_rear_gate(void) {
    __asm__ volatile("lea frame+3500,%ebp; mov 0x1187cf4,%eax; mov $0xcc7f9d,%edx; jmp *%edx");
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
    if(operation==3) {
        static const u32 profiles[]={0x4522a0,0x4586ec,0x4586f8,0x458588,0x458704,0x4586e0,
                                     0x45857c,0x458394,0x4583a0,0x4583ac};
        const unsigned kind=flags&15;
        if(kind>=sizeof(profiles)/sizeof(profiles[0])) finish(97);
        *(void **)0x1187a8c=volumes;
        put(volumes+5,r->input[7]);
        put(volumes+1,r->input[7]);
        put((Variant *)(frame+3500-0x18c),r->input[0]);
        put((Variant *)(frame+3500-0x1bc),r->input[1]);
        put((Variant *)(frame+3500-0x14c),r->input[2]);
        put((Variant *)(frame+3500-0x15c),r->input[10]);
        put((Variant *)(frame+3500-0xb4),10);
        *(Variant *)(frame+3500-0x44)=(Variant){.type=8,.value.p=(void *)profiles[kind]};
        put((Variant *)0x1187320,r->input[3]);
        put((Variant *)0x11877a4,r->input[4]);
        put((Variant *)0x11877b4,r->input[4]);
        put((Variant *)0x1187024,r->input[5]);
        put((Variant *)0x1187044,r->input[6]);
        put((Variant *)0x1187514,r->input[11]);
        *(void **)0x11890b4=&main_view;
        main_methods[820/4]=(u32)main_collection;
        collection_methods[64/4]=(u32)main_item;
        methods[764/4]=(u32)getter;
        methods[1816/4]=0xcce9a0;
        install(0x4011f0,concatenate); install(0x401164,print);
        install(0x401264,compare_caption); install(0x401150,caption_equal);
        install(0x40129c,main_left); install(0x401248,sample_power);
        install(0x4012f0,volume_probe);
        if(flags&32) harmonic_rear();
        harmonic_front();
    }
    if(operation==4) {
        *(unsigned *)0x1187cf4=(unsigned)r->input[0];
        *(short *)0x1188410=(flags&2)?-1:0;
        *(short *)0x1188412=(flags&4)?-1:0;
        install(0x4012ec,capture_rear_enabled);
        if(flags&8) harmonic_rear_gate();
        install(0x4012ec,release);
        install(0x401144,profile_string_compare);
        *(u32 *)(frame+3500-0x1f4)=flags&1?0x45d0c0:0x4522a0;
        harmonic_front_gate();
    }
    finish(97);
}
__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16,%esp\n call run\n ud2\n.popsection\n");
