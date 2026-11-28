/* Original Hypex numeric and commit paths with bounded form controls. */
#include "native/format_support.inc"
static unsigned char hypex_frame[4096] __attribute__((used));
static u32 hypex_base __attribute__((used));
static u32 form[621], collection_methods[17], control_methods[42];
static u32 *collection=collection_methods;
static struct {u32 *methods; int index;} control;
static Variant throat_text, mouth_text, displayed_cutoff;
static Variant driver_text[34];
static const int specifications_fields[]={5,11,24,21,25,22,30,6,31,33};
static const int driver_fields[]={4,5,6,11,28,30,31,33};
static const int *output_fields=specifications_fields;
static unsigned output_count=10;
static double field_values[10];
static unsigned long long field_writes;
static u32 menu_writes;
static int hyp_caption, reset_called, chamber_parent_visible;

static void *STD get_collection(void *self) { return &collection; }
static void *STD get_menu(void *self, int index) {
    control.index=34+index;
    return &control;
}
static int STD get_item(void *self,int index,void **out) {
    if(index<0 || index>33) finish(97);
    control.index=index;
    *out=&control;
    return 0;
}
static int STD get_text(void *self,void **out) {
    if(control.index==4) *out=throat_text.value.p;
    else if(control.index==5 && ((Request *)0x30010000)->operation==4) *out=mouth_text.value.p;
    else if(control.index<34 && driver_text[control.index].type==8) *out=driver_text[control.index].value.p;
    else finish(97);
    return 0;
}
static int STD get_caption(void *self,void **out) {
    if(control.index!=6) finish(97);
    *out=(void *)0x4586f8;
    return 0;
}
static double STD parse_text(void *text) {
    Variant value={.type=8,.value.p=text};
    return full_number(&value);
}
static int STD set_text(void *self,void *text) {
    int index=control.index;
    if(index==29 || index==32) {
        if(parse_text(text)!=0) finish(97);
    } else {
        unsigned slot=0;
        while(slot<output_count && output_fields[slot]!=index) ++slot;
        if(slot==output_count) finish(97);
        field_values[slot]=parse_text(text);
    }
    if(field_writes & (1ull<<index)) finish(97);
    field_writes|=1ull<<index;
    return 0;
}
static int STD set_caption(void *self,const u16 *text) {
    if(control.index==6) hyp_caption=text[0]=='H' && text[1]=='y' && text[2]=='p' && !text[3];
    return 0;
}
static int STD set_property(void *self,int value) {
    if(control.index>=34) {
        int index=control.index-34;
        if(value!=(index==0?-1:0)) finish(97);
        menu_writes|=1u<<index;
    }
    return 0;
}
static void *STD menu_1(void *self) { return get_menu(self,0); }
static void *STD menu_2(void *self) { return get_menu(self,1); }
static void *STD menu_3(void *self) { return get_menu(self,2); }
static void *STD menu_4(void *self) { return get_menu(self,3); }
static void *STD menu_5(void *self) { return get_menu(self,4); }
static void *STD menu_parent(void *self) { return get_menu(self,5); }
static int STD set_visible(void *self,int value) {
    if(control.index!=39 || value!=-1) finish(97);
    chamber_parent_visible=1;
    return 0;
}
static void reset_sections(void *self,int *start) {
    if(*start!=8 || *(u32 *)0x1188410 || *(u32 *)0x1188414 || *(u32 *)0x1188424) finish(97);
    reset_called=1;
}

typedef Variant *(STD *Formatter)(Variant *,Variant *,Variant *,int,int);
static Formatter const native_format=(Formatter)0x7351753b;
static Variant *STD hypex_format(Variant *out,Variant *value,Variant *format,int first,int week) {
    // Model field 4's default Text value at the fixture's COM boundary.
    if(value->type==9 && value->value.p==&control) value=&throat_text;
    return native_format(out,value,format,first,week);
}
static void fixture_edit_text(Variant *out,double number) {
    static struct {u32 bytes; u16 text[10];} pattern={18,{'0','.','#','#','#','#','#','#','#'}};
    Variant value,format={.type=8,.value.p=pattern.text};
    native_format(out,put(&value,number),&format,1,1);
}
static void fixture_em_text(unsigned index,double number) {
    static struct {u32 bytes; u16 text[21];} pattern={40,
        {'0','.','0','0','0','0','0','0','0','0','0','0','0','0','0','0','E','+','0','0'}};
    Variant value,format={.type=8,.value.p=pattern.text};
    native_format(&driver_text[index],put(&value,number),&format,1,1);
}
static double hypex_number(Variant *value) {
    if(value->type==9 && value->value.p==&control) value=&throat_text;
    return full_number(value);
}
static double STD hypex_double(Variant *value) { return full_number(value); }
static short STD hypex_less(Variant *right,Variant *left) { return full_number(left)<full_number(right)?-1:0; }
static short STD hypex_greater(Variant *right,Variant *left) { return hypex_number(left)>hypex_number(right)?-1:0; }
static void STD hypex_message(void) { finish(98); }
static double STD hypex_power(double base,double exponent) {
    if(base==10 && exponent==7) return 1e7;
    return full_power(base,exponent);
}
static void reject_with_driver(void) {
    if(field_writes || menu_writes) finish(97);
    double *result=(double *)0x30010080;
    for(int i=0;i<10;++i) result[i]=0;
    result[0]=-1;
    finish(0);
}
static short STD driver_is_numeric(Variant *value) { return value->type==5?-1:0; }
static Variant *STD read_driver_angle(Variant *out,Variant *value,int length) {
    if(value->type!=9 || value->value.p!=&control || control.index!=0 || length!=3) finish(97);
    return put(out,((Request *)0x30010000)->input[8]);
}
static __attribute__((used)) void STD hypex_capture_frame(u32 frame) {
    unsigned operation=((Request *)0x30010000)->operation;
    if(operation==1 || operation==5 || operation==6) {
        unsigned long long required=(1ull<<29)|(1ull<<32);
        for(unsigned i=0;i<output_count;++i) required|=1ull<<output_fields[i];
        if(field_writes!=required || menu_writes!=31 || !hyp_caption || !reset_called) finish(97);
        if(operation==5 && !chamber_parent_visible) finish(97);
        for(unsigned i=0;i<10;++i) ((double *)0x30010080)[i]=field_values[i];
        finish(0);
    }
    int offsets[]={0x60,0x204,0xe4,0x2e4,0x274,0x294,0x134};
    if(((Request *)0x30010000)->operation==2) {
        int intermediates[]={0xc0,0x264,0x1c4,0x214,0x284,0xf4,0x164};
        for(int i=0;i<7;++i) offsets[i]=intermediates[i];
    }
    for(int i=0;i<7;++i) ((double *)0x30010080)[i]=full_number((Variant *)(frame-offsets[i]));
    ((double *)0x30010080)[7]=full_number((Variant *)0x11874f0);
    ((double *)0x30010080)[8]=full_number((Variant *)0x1187554);
    finish(0);
}
static __attribute__((naked,noreturn)) void hypex_capture(void) {
    __asm__ volatile("pushl %ebp; call hypex_capture_frame; ud2");
}
static __attribute__((naked,noreturn)) void hypex_entry(void) {
    __asm__ volatile("movl hypex_base,%ebp; movl 0x401018,%esi; movl 0x4011a0,%edi; movl 0x401278,%ebx; movl $0x8216d8,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void specifications_prepare_entry(void) {
    __asm__ volatile("movl hypex_base,%ebp; movl 0x401018,%esi; movl 8(%ebp),%edi; movl $0x8204a7,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void with_driver_prepare_entry(void) {
    __asm__ volatile("movl hypex_base,%ebp; movl 0x401018,%esi; movl 8(%ebp),%edi; movl $0x818fc1,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void with_driver_geometry_entry(void) {
    __asm__ volatile("movl hypex_base,%ebp; movl 0x401018,%esi; movl 0x4011a0,%edi; movl 0x401278,%ebx; movl $0x81a4fa,%eax; jmp *%eax");
}
static __attribute__((used)) void after_driver_prepare(u32 frame) {
    Request *r=(Request *)0x30010000;
    if(r->operation==8) {
        const int offsets[]={0x130,0x2b0,0x2f0,0x100,0x9c,0x290,0x260,0x1c0,0x2c,0x200};
        for(unsigned i=0;i<10;++i) ((double *)0x30010080)[i]=full_number((Variant *)(frame-offsets[i]));
        finish(0);
    }
    put((Variant *)(frame-0x2e0),r->input[0]);
    put((Variant *)(frame-0x1f0),r->input[1]);
    with_driver_geometry_entry();
}
static __attribute__((naked,noreturn)) void driver_prepare_capture(void) {
    __asm__ volatile("pushl %ebp; call after_driver_prepare; ud2");
}
static __attribute__((used)) void capture_driver_geometry(u32 frame) {
    const int offsets[]={0x260,0x1c0,0x2c,0x200,0x1f0,0x120,0x5c,0x220,0x150,0xac};
    for(unsigned i=0;i<10;++i) ((double *)0x30010080)[i]=full_number((Variant *)(frame-offsets[i]));
    finish(0);
}
static __attribute__((naked,noreturn)) void driver_geometry_capture(void) {
    __asm__ volatile("pushl %ebp; call capture_driver_geometry; ud2");
}
static void reject_atc(void) {
    if(field_writes || menu_writes) finish(97);
    double area=hypex_number((Variant *)0x1187118);
    double *result=(double *)0x30010080;
    for(int i=0;i<10;++i) result[i]=0;
    result[0]=-1;
    result[9]=area;
    finish(0);
}
static void capture_chamber(void) {
    double *result=(double *)0x30010080;
    result[0]=*(short *)0x1187576;
    result[1]=*(short *)0x1187490;
    finish(0);
}
static __attribute__((naked,noreturn)) void chamber_entry(void) {
    __asm__ volatile("movl hypex_base,%ebp; movl $0x7abd88,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void wavefront_entry(void) {
    __asm__ volatile("movl hypex_base,%ebp; movl $0x7aa093,%eax; jmp *%eax");
}
static __attribute__((used)) void cutoff_to_wavefront(u32 frame) {
    displayed_cutoff=*(Variant *)(frame-0x14c);
    *(Variant *)(frame-0x140)=displayed_cutoff;
    wavefront_entry();
}
static __attribute__((naked,noreturn)) void cutoff_capture(void) {
    __asm__ volatile("pushl %ebp; call cutoff_to_wavefront; ud2");
}
static __attribute__((used)) void capture_wavefront_frame(u32 frame) {
    double raw=full_number((Variant *)0x1187350);
    double cutoff=full_number(&displayed_cutoff);
    double ratio=full_number((Variant *)(frame-0xa0));
    double *result=(double *)0x30010080;
    result[0]=raw; result[1]=cutoff; result[2]=ratio;
    result[3]=*(short *)0x11874a0;
    finish(0);
}
static __attribute__((naked,noreturn)) void wavefront_capture(void) {
    __asm__ volatile("pushl %ebp; call capture_wavefront_frame; ud2");
}
static __attribute__((naked,noreturn)) void cutoff_entry(void) {
    __asm__ volatile("movl hypex_base,%ebp; movl $2,%ebx; movl 0x401004,%edi; movl $0x92c2c0,%eax; jmp *%eax");
}
static __attribute__((naked)) void x87_sqrt(void) { __asm__ volatile("fsqrt; ret"); }
static void capture_at(u32 address,u32 import,void *function) {
    unsigned char *code=(unsigned char *)address;
    code[0]=0xff; code[1]=0x25; *(u32 *)(code+2)=import;
    install(import,function);
}
static void init_air(double speed,double density) {
    put((Variant *)0x1187024,speed); put((Variant *)0x1187034,speed/100);
    put((Variant *)0x1187044,density); put((Variant *)0x1187054,density*1000);
}
static void init_driver_counts(u32 flags) {
    for(unsigned i=0;i<4;++i) if(!((flags>>(i*6))&63)) finish(94);
    *(u32 *)0x11874a4=flags&63;
    *(u32 *)0x118749c=(flags>>6)&63;
    put((Variant *)0x1187960,(flags>>12)&63);
    put((Variant *)0x1187704,(flags>>18)&63);
}
void run(void) {
    Request *r=(Request *)0x30010000;
    locale_id=0x409;
    u16 fpu_control=0x27f;
    __asm__ volatile("fninit; fldcw %0" :: "m"(fpu_control));
#include "native/oleaut_setup.inc"
    setup();
    install(0x401018,full_copy); install(0x401120,full_copy);
    install(0x4010a8,full_copy); install(0x40128c,full_copy);
    install(0x4011a0,full_multiply); install(0x401270,full_add);
    install(0x401004,full_subtract); install(0x4011c0,full_divide);
    install(0x40123c,full_less); install(0x40111c,full_greater);
    install(0x40110c,hypex_less); install(0x401000,hypex_greater);
    install(0x40124c,hypex_double); install(0x4011c4,hypex_double);
    install(0x401278,conversion_duplicate); install(0x401248,hypex_power);
    install(0x401090,hypex_format); install(0x4011c8,(void *)0x73502ffd);
    install(0x4010dc,hypex_message);
    *(u32 *)0x7352fe5c=0x77a312f7;
    hypex_base=(u32)hypex_frame+3072;
    if(r->operation==3) {
        static Variant record[2];
        static u16 model[]={'0',0};
        if(r->input[0]!=1 && r->input[0]!=2) finish(94);
        model[0]+=(int)r->input[0];
        record[1].type=8; record[1].value.p=model;
        *(Variant **)0x1187990=record;
        *(short *)0x1187576=99;
        *(short *)0x1187490=99;
        install(0x401150,profile_equal);
        capture_at(0x7ac8b5,0x4012f8,capture_chamber);
        chamber_entry();
    }
    if(r->operation==1 || (r->operation>=4 && r->operation<=8)) {
        static void *form_object=form;
        *(void **)(hypex_base+8)=&form_object;
        form[820/4]=(u32)get_collection; form[840/4]=(u32)get_collection;
        form[2408/4]=(u32)reset_sections;
        form[1000/4]=(u32)menu_1; form[1004/4]=(u32)menu_2;
        form[1008/4]=(u32)menu_3; form[1012/4]=(u32)menu_4; form[1016/4]=(u32)menu_5;
        form[996/4]=(u32)menu_parent;
        collection_methods[64/4]=(u32)get_item;
        control.methods=control_methods;
        control_methods[84/4]=(u32)set_caption; control_methods[108/4]=(u32)set_property;
        control_methods[116/4]=(u32)set_visible;
        control_methods[160/4]=(u32)get_text; control_methods[164/4]=(u32)set_text;
        install(0x4010e4,full_object_set); install(0x401214,parse_text);
        install(0x4012ec,release); install(0x401060,release_list); install(0x4012e8,release);
        install(0x4011e8,full_string_value);
    }
    if(r->operation==4) {
        fixture_edit_text(&mouth_text,r->input[1]);
        control_methods[80/4]=(u32)get_caption;
        install(0x401144,profile_string_compare); install(0x401238,release_list);
        install(0x4010d0,variant_power); install(0x4012c0,negate); install(0x401024,release);
        install(0x401190,x87_sqrt);
        put((Variant *)0x11879bc,r->input[0]); put((Variant *)0x11879cc,r->input[1]);
        put((Variant *)0x11874f0,r->input[2]); put((Variant *)(hypex_base-0xc8),r->input[3]);
        put((Variant *)0x1187094,r->input[4]?r->input[4]:4);
        put((Variant *)0x1187024,r->input[5]);
        *(short *)0x11874a0=99;
        capture_at(0x92c554,0x4012f8,cutoff_capture);
        capture_at(0x7aa7d9,0x4012fc,wavefront_capture);
        cutoff_entry();
    }
    if(r->operation==5 || r->operation==7 || r->operation==8) {
        u32 flags=(u32)r->input[11];
        init_driver_counts(flags);
        *(short *)0x1187a44=(flags>>24)&1;
        *(short *)0x1187ac8=(flags&(1u<<25))?0:-1;
        init_air(r->input[9],r->input[10]);
        const unsigned fields[]={20,22,21,24,23,25};
        for(unsigned i=0;i<6;++i) fixture_em_text(fields[i],r->input[2+i]);
        install(0x4010d0,variant_power); install(0x4012c0,negate); install(0x401024,release);
        install(0x40113c,absolute); install(0x401220,integer_floor); install(0x401088,reject_with_driver);
        install(0x401150,equal); install(0x401160,driver_is_numeric); install(0x40129c,read_driver_angle);
        install(0x4011f0,reject_with_driver);
        capture_at(0x819d62,0x4012f8,driver_prepare_capture);
        if(r->operation==7) capture_at(0x81c12f,0x4012fc,driver_geometry_capture);
        if(r->operation==5) {
            output_fields=driver_fields; output_count=8;
            *(u32 *)0x1188410=1; *(u32 *)0x1188414=1; *(u32 *)0x1188424=1;
            capture_at(0x81f0c2,0x4012fc,hypex_capture);
        }
        with_driver_prepare_entry();
    }
    if(r->operation==1 || r->operation==6) {
        fixture_edit_text(&throat_text,r->input[2]);
        *(u32 *)0x1188410=1; *(u32 *)0x1188414=1; *(u32 *)0x1188424=1;
        capture_at(0x8238ea,0x4012fc,reject_atc);
    }
    int offsets[]={0x2d4,0x1b4,0x104,0x114,0x90,0xa0,0x234};
    double inputs[]={r->input[0],r->input[1],r->input[2]*1e-4,r->input[3]*1e-4,
                     r->input[4],r->input[5]*1e-3,r->input[6]==0?4:r->input[6]};
    for(int i=0;i<7;++i) put((Variant *)(hypex_base-offsets[i]),inputs[i]);
    double speed=r->input[8]?r->input[8]:34400;
    double density=r->input[9]?r->input[9]:.001205;
    init_air(speed,density);
    put((Variant *)0x1187960,1); put((Variant *)0x1187704,1);
    if(r->operation==6) {
        u32 flags=(u32)r->input[11];
        init_driver_counts(flags);
        *(short *)0x1187ac8=(flags&(1u<<25))?0:-1;
        fixture_em_text(20,r->input[3]); fixture_em_text(23,r->input[4]);
        fixture_em_text(28,r->input[5]*((flags&(1u<<25))?1000:1));
        capture_at(0x8209a5,0x4012f8,hypex_entry);
        capture_at(0x8254a3,0x4012f4,hypex_capture);
        specifications_prepare_entry();
    }
    if(r->operation>2) finish(94);
    u32 capture=r->operation!=1?0x82230b:0x8254a3;
    capture_at(capture,0x4012f8,hypex_capture);
    hypex_entry();
}
__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16,%esp\n call run\n ud2\n.popsection\n");
