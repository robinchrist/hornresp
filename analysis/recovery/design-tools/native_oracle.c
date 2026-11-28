/* Original design routines, with bounded numeric Variant and fixed array services. */
#include "native/support.inc"
static double serial_string_number(u16 *text) { fail(95); }
static void finish_filled_path(void) { fail(95); }
static Variant tables[3][64];
static int table_count;
static void STD design_array(void *descriptor, void *template_data, u32 type) {
    if(type != 12 || table_count >= 3 ||
       (template_data != (void *)0x497e4c && template_data != (void *)0x49a8f0 &&
        template_data != (void *)0x49803c && template_data != (void *)0x49a90c)) fail(95);
    *(Variant **)((char *)descriptor+12) = tables[table_count++];
}
static void STD design_erase(u32 flags, void **descriptor) {
    if(flags || !*descriptor) fail(95);
}
static void STD design_destruct(u32 flags, void **descriptor) {
    if(flags || !*descriptor || table_count <= 0) fail(95);
    --table_count;
}
static int STD design_int(Variant *v) {
    double x=number(v);
    if(x < 0 || x >= 64 || x != (int)x) fail(92);
    return (int)x;
}
static Variant *STD design_round(Variant *out, Variant *value, int digits) {
    double x=number(value),scale,result;
    if(digits < 0 || digits > 3 || x < -1e18 || x > 1e18) fail(92);
    scale=digits==0?1:digits==1?10:digits==2?100:1000;
    x=x*scale;
    __asm__ volatile("fldl %1; frndint; fstpl %0" : "=m"(result) : "m"(x) : "st");
    return put(out,result/scale);
}

static u32 form_vtable[211],collection_vtable[17],control_vtable[41];
static u32 form[1],collection[1],control[1];
static double controls[32];
static int selected, captions;
static void *STD get_collection(void *self) { captions=0; return collection; }
static void *STD get_captions(void *self) { captions=1; return collection; }
static int STD item(void *self,int index,void **out) {
    if(index < 0 || index >= 32) fail(95);
    selected=index; *out=control; return 0;
}
static int STD get_number(void *self,void **out) { *out=controls+selected; return 0; }
static int STD get_caption(void *self,void **out) { *out=(void *)0x455794; return 0; }
static double STD parse_number(void *source) {
    if(source < (void *)controls || source >= (void *)(controls+32)) fail(95);
    return *(double *)source;
}
static void *STD object_set(void **out,void *source) { *out=source; return source; }
static void *FAST string_copy(void **out,void *source) { *out=source; return source; }
static int STD string_compare(u16 *a,u16 *b) {
    for(int i=0;i<64;++i) { if(a[i]!=b[i]) return a[i]-b[i]; if(!a[i]) return 0; }
    fail(95);
}
static void STD on_error(int mode) { if(mode != 1) fail(95); }
static void STD exit_proc(void) {}
static void STD design_error(int code) { fail(97); }
static double STD design_power(double base,double exponent) {
    if(base!=10) fail(95);
    if(exponent==-36) return 1e-36;
    if(exponent==5) return 1e5;
    if(exponent==7) return 1e7;
    return power(base,exponent);
}
static void design_form(void) {
    form[0]=(u32)form_vtable; collection[0]=(u32)collection_vtable;
    control[0]=(u32)control_vtable;
    form_vtable[820/4]=(u32)get_collection; form_vtable[840/4]=(u32)get_captions;
    collection_vtable[64/4]=(u32)item; control_vtable[160/4]=(u32)get_number; control_vtable[80/4]=(u32)get_caption;
    *(u32 *)0x11890b4=(u32)form;
    install(0x4010e4,object_set); install(0x401214,parse_number);
    install(0x401144,string_compare); install(0x40122c,string_copy);
    install(0x4012ec,release); install(0x401060,release_list);
    install(0x4012e8,release); install(0x401238,release_list);
    install(0x4011c4,to_double); install(0x401248,design_power);
    install(0x4010e0,on_error); install(0x4010d4,exit_proc);
}

static Variant side[2];
static void prepare_driver(Request *r) {
    put((Variant *)0x118903c,r->input[0]*1e-4);
    put((Variant *)0x1188fcc,r->input[1]*1e-3);
    put((Variant *)0x1188f7c,r->input[2]);
    put((Variant *)0x1188f60,r->input[3]);
    put((Variant *)0x118900c,r->input[4]);
    put((Variant *)0x118902c,r->input[5]);
    put((Variant *)0x1188f9c,r->input[6]*1e-3);
    put((Variant *)0x118901c,0);
    put((Variant *)0x118905c,r->input[7]);
    put((Variant *)0x1188f40,r->input[8]);
    put((Variant *)0x1188fac,r->input[9]);
    put((Variant *)0x1188f30,r->input[10]);
    put((Variant *)0x1187024,34400);
    put((Variant *)0x1187034,344);
    put((Variant *)0x1187044,.001205);
    put((Variant *)0x1187054,1.205);
    put((Variant *)0x118717c,(1000*r->input[7])/(34400*34400*.001205));
    *(Variant **)0x1187990=side;
    put(side+1,(r->operation==11 || r->operation==12)?2:0);
    put((Variant *)0x1188f50,(1000*r->input[7])/r->input[11]);
    put((Variant *)0x1188fbc,r->input[11]);
    install(0x4010e0,on_error); install(0x4010d4,exit_proc);
    install(0x401088,design_error); install(0x401248,design_power);
    install(0x4011c4,to_double);
}
static void capture_driver(void) {
    Request *r=(Request *)0x30010000;
    if(r->operation==14) {
        design_form();
        static u16 labels[5][4]={{'D',0},{'B','4',0},{'B','B','4',0},{'Q','B','3',0},{'C','4',0}};
        int mode=(int)r->input[7]; if(mode<0 || mode>4 || mode!=r->input[7]) fail(95);
        *(u32 *)0x1188f70=(u32)labels[mode];
        controls[29]=r->input[8];
        typedef void (STD *Fn)(void); ((Fn)0x1180d30)();
        u32 outputs[]={0x118905c,0x1188fbc,0x1188fac,0x1188f40,0x118781c};
        for(int i=0;i<5;++i) ((double *)0x30010080)[i]=number((Variant *)outputs[i]);
        ((double *)0x30010080)[5]=*(int *)0x1188f74;
    } else {
        u32 outputs[]={0x1188f8c,0x118904c,0x1188fdc,0x1188fec,0x1188ffc};
        for(int i=0;i<5;++i) ((double *)0x30010080)[i]=number((Variant *)outputs[i]);
    }
    fail(0);
}
static __attribute__((naked,noreturn)) void original_driver_prefix(void) {
    __asm__ volatile("subl $1024,%esp; movl %esp,%edi; xorl %eax,%eax; movl $256,%ecx; rep stosl; "
        "leal 1024(%esp),%ebp; movl 0x4011a0,%esi; movl 0x4011c0,%ebx; movl $0xa015e1,%eax; jmp *%eax");
}
static unsigned char leakage_frame[1024] __attribute__((used));
static Variant leakage_mode;
static __attribute__((used)) void STD capture_leakage_frame(u32 frame) {
    ((double *)0x30010080)[0]=number((Variant *)0x118785c);
    ((double *)0x30010080)[1]=number((Variant *)(frame-0x3c));
    ((double *)0x30010080)[2]=number((Variant *)0x11872dc);
    ((double *)0x30010080)[3]=number((Variant *)(frame-0x90));
    fail(0);
}
static __attribute__((naked,noreturn)) void capture_leakage(void) {
    __asm__ volatile("pushl %ebp; call capture_leakage_frame; ud2");
}
static __attribute__((naked,noreturn)) void original_leakage_prefix(void) {
    __asm__ volatile("movl $leakage_frame+768,%ebp; movl 0x401018,%esi; movl 0x4011a0,%edi; movl 0x4011c0,%ebx; movl $0xa1efb0,%eax; jmp *%eax");
}
void run(void) {
    __asm__ volatile("fldcw %0" :: "m"(*(u16[]){0x27f}));
    setup();
    install(0x40114c,design_array); install(0x4010bc,design_destruct);
    install(0x401118,design_erase); install(0x401260,design_int);
    install(0x4011c8,design_round);
    Request *r=(Request *)0x30010000;
    if(r->operation>=100) { r->operation-=100; *(u16 *)0x1187532=0xffff; }
    Variant in[12]={{0}},out[4]={{0}};
    for(int i=0;i<12;++i) put(in+i,r->input[i]);
    if(r->operation < 6) {
        u32 entries[]={0x117adc0,0x117ca80,0x117e720,0x1175850,0x1177510,0x11791b0};
        typedef void (STD *Fn)(Variant *,Variant *,Variant *);
        ((Fn)entries[r->operation])(in,out,out+1);
    } else if(r->operation == 6) {
        typedef void (STD *Fn)(Variant *,Variant *,Variant *,Variant *);
        ((Fn)0x11844e0)(in,out,out+1,out+2);
    } else if(r->operation == 7) {
        static unsigned char object[320];
        *(double *)(object+296)=r->input[1];
        *(double *)(object+312)=r->input[2];
        typedef void (STD *Fn)(void *,Variant *,Variant *,Variant *,Variant *);
        ((Fn)0x729fe0)(object,in,out,in+3,in+4);
    } else if(r->operation == 8) {
        design_form();
        static u16 labels[2][2]={{'D',0},{'L',0}};
        if(r->input[4]!=0 && r->input[4]!=1) fail(95);
        *(u32 *)0x1188f70=(u32)labels[(int)r->input[4]];
        *(u32 *)0x1188f78=1;
        put((Variant *)0x1188ffc,r->input[0]);
        put((Variant *)0x1188fdc,r->input[1]);
        put((Variant *)0x118904c,r->input[2]);
        put((Variant *)0x118903c,r->input[3]*1e-4);
        typedef void (STD *Fn)(void);
        ((Fn)0x1180d30)();
        copy(out,(Variant *)0x118905c); copy(out+1,(Variant *)0x1188fbc);
        put(out+2,*(int *)0x1188f74);
    } else if(r->operation == 9 || r->operation == 11) {
        prepare_driver(r);
        put((Variant *)0x1188f30,2);
        put((Variant *)0x1187adc,(3.141592653589793*2)*r->input[10]);
        put((Variant *)0x11874a8,((3.141592653589793*2)*r->input[10])/34400);
        typedef void (STD *Fn)(Variant *,Variant *);
        put(in,1);
        ((Fn)0x11836f0)(in,out);
    } else if(r->operation == 10 || r->operation == 12) {
        prepare_driver(r);
        typedef void (STD *Fn)(Variant *);
        ((Fn)0x1182760)(out);
        copy(out+1,(Variant *)0x11872dc);
        put(out+2,*(int *)0x1188f74);
    } else if(r->operation==13 || r->operation==14) {
        prepare_driver(r);
        put((Variant *)0x1188f30,r->input[9]);
        put((Variant *)0x118901c,r->input[11]);
        *(u32 *)0x1188f78=2;
        put(side+1,r->input[10]?2:0);
        install(0x4012f8,capture_driver);
        original_driver_prefix();
    } else if(r->operation==15) {
        double radius;
        double area=r->input[1];
        __asm__ volatile("fldl %1; fdivl %2; fsqrt; fstpl %0" : "=m"(radius) : "m"(area),"m"(*(double *)0x1187760) : "st");
        put((Variant *)(leakage_frame+768-0x104),radius);
        put((Variant *)0x1187ab8,r->input[0]*1000);
        put((Variant *)0x11870c0,area);
        put((Variant *)0x1187534,r->input[2]);
        put((Variant *)0x118781c,r->input[3]);
        put((Variant *)0x1187554,r->input[4]>0?r->input[4]:1);
        put((Variant *)0x1187094,r->input[5]);
        *(u16 *)0x11872ac=r->input[6]?-1:0;
        *(u16 *)0x118728a=-1;
        put((Variant *)0x1187024,34400); put((Variant *)0x1187044,.001205);
        *(Variant **)0x1187990=side; put(side+1,r->input[4]>0?2:0);
        put(&leakage_mode,1); *(Variant **)(leakage_frame+768+12)=&leakage_mode;
        install(0x4011c4,to_double); install(0x401248,design_power);
        install(0x4012f8,capture_leakage);
        original_leakage_prefix();
    } else fail(92);
    for(int i=0;i<4;++i) ((double *)0x30010080)[i]=number(out+i);
    fail(0);
}
__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16, %esp\n call run\n ud2\n.popsection\n");
