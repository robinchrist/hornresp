/* Bounded Wizard arithmetic with original methods and VB/OLE formatting. */
#include "format_support.inc"

static unsigned char editor[6200] __attribute__((used));
static unsigned char frame[4096] __attribute__((used));
static u32 editor_methods[912], main_methods[207], collection_methods[17], control_methods[64];
static u32 *main_object=main_methods, *collection=collection_methods, *control=control_methods;
static const struct {u32 bytes; u16 text[5];} decimal_pattern={8,{'0','.','0','0',0}};
static double saved[29];
static unsigned selection;
static unsigned operation, count, last_save;
static u32 writes;
static double *const out=(double *)0x30010080;
static const u16 profiles[3][4]={{'C','o','n',0},{'E','x','p',0},{'P','a','r',0}};
typedef Variant *(STD *Format)(Variant *,Variant *,Variant *,int,int);

static double *area(unsigned i) {return (double *)(editor+1424+8*i);}
static double *length(unsigned i) {return (double *)(editor+1568+8*i);}
static Variant *field(unsigned offset) {return (Variant *)(editor+offset);}

static void *STD get_collection(void *self) {return &collection;}
static void *STD get_control(void *self) {return &control;}
static u32 STD get_item(void *self,u32 index,void **item) {
    if(index>=29) finish(97);
    selection=index; *item=&control; return 0;
}
static u32 STD write_text(void *self,u16 *text) {
    if(writes&(1u<<selection)) finish(97);
    Variant str={.type=8,.value.p=text};
    saved[selection]=full_number(&str);
    writes|=1u<<selection;
    return 0;
}
static short STD is_equal(Variant *right,Variant *left) {
    if((left->type&0xfff)==8 && (right->type&0xfff)==8)
        return profile_string_compare(right->value.p,left->value.p)==0?-1:0;
    return full_number(left)==full_number(right)?-1:0;
}
static double STD numeric(Variant *value) {return full_number(value);}
static Variant *STD absolute_numeric(Variant *out,Variant *value) {
    double n=full_number(value); return put(out,n<0?-n:n);
}
static void capture(void) {
    if(operation==1) {
        for(unsigned i=0;i<8;++i) out[i]=*area(i);
        out[8]=number(field(2896));
    } else if(operation==2) {
        unsigned base=last_save?9:0;
        for(unsigned i=base;i<count*3 && i<base+9;++i) {
            unsigned index=4+4*(i/3)+i%3;
            if(!(writes&(1u<<index))) finish(97);
            out[i-base]=saved[index];
        }
        out[9]=writes;
    } else if(operation==3) out[0]=number(field(2520));
    else if(operation==4) {
        for(unsigned i=0;i<4;++i) out[i]=*length(i);
        out[4]=number(field(116));
    }
    else if(operation==6) {
        if(writes!=(1u<<28)) finish(97);
        out[0]=saved[28];
    }
    finish(0);
}
static __attribute__((naked,noreturn)) void width(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%esi; mov $0xd810fc,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void path(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%esi; xor %ebx,%ebx; mov $0xda8c89,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void redistribute(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%esi; mov 0x401004,%ebx;"
                     "mov $0xd59074,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void save_volume(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%ebx; mov %ebx,8(%ebp);"
                     "mov 0x401278,%esi; mov 0x401090,%edi; mov $0xcf3af3,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void save(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%ebx; mov %ebx,8(%ebp);"
                     "mov 0x401278,%esi; mov 0x401090,%edi; mov $0xcf1cfa,%eax; jmp *%eax");
}
static void setup_runtime(void) {
    setup();
    serial_numeric_mode=1;
    install(0x401018,full_copy); install(0x401120,full_copy);
    install(0x4010a8,full_copy); install(0x40128c,full_copy);
    install(0x401278,conversion_duplicate); install(0x401090,(void *)0x7351753b);
    install(0x4011c8,(void *)0x73502ffd); *(u32 *)0x7352fe5c=0x77a312f7;
    install(0x4010e4,full_object_set); install(0x4010ec,full_object_set);
    install(0x4011e8,full_string_value);
    install(0x4012ec,release); install(0x401060,release_list); install(0x4012e8,release);
    install(0x401150,is_equal); install(0x40124c,numeric);
    install(0x4011c4,numeric); install(0x401004,full_subtract);
    install(0x401270,full_add); install(0x4011a0,full_multiply);
    install(0x4011c0,full_divide); install(0x40113c,absolute_numeric);
    install(0x40111c,full_greater); install(0x40123c,full_less);
    install(0x4012f8,capture);
    *(u32 *)editor=(u32)editor_methods;

}
void run(void) {
    Request *r=(Request *)0x30010000;
    const unsigned flags=r->operation>>8;
    operation=r->operation&255;
    locale_id=0x409;
    u16 fpu=0x27f;
    __asm__ volatile("fninit; fldcw %0"::"m"(fpu));
#include "oleaut_setup.inc"
    setup_runtime();
    if(operation==1) {
        *(short *)0x1187ac8=(flags&1)?-1:0;
        for(unsigned i=0;i<8;++i) {
            *area(i)=r->input[i];
            put(field(1992+16*i),r->input[i]/r->input[8]);
        }
        put(field(2120),r->input[10]*((flags&1)?1000:1)/r->input[8]);
        put(field(2896),r->input[10]);
        put(field(2976),r->input[9]);
        editor_methods[3484/4]=(u32)capture;
        width();
    } else if(operation==2 || operation==6) {
        count=flags&7; last_save=flags&8;
        *(u32 *)0x11890b4=(u32)&main_object;
        main_methods[820/4]=(u32)get_collection;
        collection_methods[64/4]=(u32)get_item;
        control_methods[164/4]=(u32)write_text;
        if(operation==6) {
            put(field(2896),r->input[0]);
            save_volume();
        }
        *(int *)(editor+956)=count;
        for(unsigned i=0;i<8;++i) *area(i)=r->input[i];
        for(unsigned i=0;i<4;++i) *length(i)=r->input[8+i];
        save();
    } else if(operation==3) {
        *(short *)0x1188890=(flags&1)?-1:0;
        *(int *)(editor+5996)=(flags&2)?3:0;
        for(unsigned i=0;i<4;++i) *length(i)=r->input[i];
        put(field(2520),r->input[4]);
        path();
    } else if(operation==4) {
        *(u32 *)0x1188894=0xffff0000|((flags&1)?0xffff:0);
        for(unsigned i=0;i<4;++i) *length(i)=r->input[i];
        put(field(1188),r->input[4]);
        put(field(116),r->input[5]);
        redistribute();
    } else if(operation==5) {
        typedef void (STD *Area)(void *,Variant *,Variant *,Variant *,Variant *,Variant *,Variant *);
        if(flags>=3) finish(97);
        Variant p={.type=8,.value.p=(void *)profiles[flags]}, values[4], result={0}, formatted={0};
        Variant pattern={.type=8,.value.p=(void *)decimal_pattern.text};
        for(unsigned i=0;i<4;++i) put(values+i,r->input[i]);
        ((Area)0xe4dc90)(editor,values,values+1,values+2,values+3,&p,&result);
        out[0]=number(&result);
        ((Format)0x7351753b)(&formatted,&result,&pattern,1,1);
        if(formatted.type!=8) finish(97);
        out[1]=full_number(&formatted);
        finish(0);
    }
    finish(97);
}
__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16,%esp\n call run\n ud2\n.popsection\n");
