/* Original design routines, with bounded numeric Variant and fixed array services. */
#include "native/support.inc"
static double serial_string_number(u16 *text) { fail(95); }
static void finish_filled_path(void) { fail(95); }
static Variant tables[3][128];
static int table_count;
static void STD design_array(void *descriptor, void *template_data, u32 type) {
    if(type != 12 || table_count >= 3 ||
       (template_data != (void *)0x497e4c && template_data != (void *)0x49a8f0 &&
        template_data != (void *)0x49803c && template_data != (void *)0x49a90c &&
        template_data != (void *)0x49a200 && template_data != (void *)0x4990a0 &&
        template_data != (void *)0x498b3c && template_data != (void *)0x457450)) fail(95);
    for(int i=0;i<128;i++) put(&tables[table_count][i],0);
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
    if(x < 0 || x >= 128 || x != (int)x) fail(92);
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
static int selected;
static void *STD get_collection(void *self) { return collection; }
static int STD item(void *self,int index,void **out) {
    if(index < 0 || index >= 32) fail(95);
    selected=index; *out=control; return 0;
}
static int STD get_number(void *self,void **out) { *out=controls+selected; return 0; }
static double STD parse_number(void *source) {
    if(source < (void *)controls || source >= (void *)(controls+32)) fail(95);
    return *(double *)source;
}
static void *STD object_set(void **out,void *source) { *out=source; return source; }
static double stats[4];
static void *FAST string_copy(void **out,void *source) {
    u32 pc=(u32)__builtin_return_address(0);
    if(pc>=0x116e610 && pc<0x1170b70) {
        char *frame=__builtin_frame_address(1);
        int offsets[]={0x1b0,0x140,0x1f0,0x190};
        for(int i=0;i<4;i++) stats[i]=number((Variant*)(frame-offsets[i]));
    }
    *out=source; return source;
}
static int STD string_compare(u16 *a,u16 *b) {
    for(int i=0;i<64;++i) { if(a[i]!=b[i]) return a[i]-b[i]; if(!a[i]) return 0; }
    fail(95);
}
static void STD on_error(int mode) { if(mode != 1) fail(95); }
static void STD exit_proc(void) {}
static void STD design_error(int code) { fail(97); }
static double STD design_power(double base,double exponent) {
    
    if(base!=10) fail(95);
    if(exponent==-4) return 1e-4; if(exponent==-3) return 1e-3; if(exponent==7) return 1e7;
    if(exponent==-36) return 1e-36;
    if(exponent==5) return 1e5;
    return power(base,exponent);
}
static void design_form(void) {
    form[0]=(u32)form_vtable; collection[0]=(u32)collection_vtable;
    control[0]=(u32)control_vtable;
    form_vtable[820/4]=(u32)get_collection;
    collection_vtable[64/4]=(u32)item; control_vtable[160/4]=(u32)get_number;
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
static Variant *STD tl_left(Variant *out,Variant *value,int length) {
    if(length!=15 || value->type!=0x4008) fail(95);
    static u16 text[16]; u16 *source=*(u16**)value->value.p;
    for(int i=0;i<15;i++) text[i]=source[i]; text[15]=0;
    out->type=8; out->value.p=text; return out;
}
static Variant *STD tl_compare(Variant *out,Variant *right,Variant *left) {
    if((right->type&0xfff)==8 && (left->type&0xfff)==8)
        return put(out,string_compare(right->value.p,left->value.p)==0?-1:0);
    return compare_equal(out,right,left);
}
static void STD tl_ui_stop(void *self) {
    int offsets[]={1424,1432,1448,1568,1576};
    for(int i=0;i<5;i++) ((double*)0x30010080)[i]=*(double*)((char*)self+offsets[i]);
    for(int i=0;i<3;i++) ((double*)0x30010080)[5+i]=stats[i];
    ((double*)0x30010080)[8]=*(int*)0x1187cd0;
    fail(0);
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
    design_form();
    install(0x40129c,tl_left); install(0x401264,tl_compare);
    put((Variant*)0x1187024,34400);put((Variant*)0x1187044,.001205);
    put((Variant*)0x1187034,344);put((Variant*)0x1187054,1.205);
    int method=(int)r->input[6];
    u32 labels[]={0x4640e4,0x4829c8,0x482604,0x482ba4,0x482418};
    if(method<0 || method>4) fail(95);
    *(u32*)0x1187cd4=labels[method];
    *(u32*)0x1187c6c=r->input[8]?(method==3?0xffff:0xffff0000):0;
    put((Variant*)0x1187cc0,r->input[7]);put((Variant*)0x1187c58,r->input[9]+5);
    if(r->operation==0 || r->operation==6) {
        controls[20]=r->input[0]; controls[21]=r->input[1]; controls[22]=r->input[2];
        controls[23]=r->input[3]; controls[24]=r->input[4]; controls[25]=r->input[5];
        u32 counts=(u32)r->input[10];
        *(int*)0x11874a4=counts&255?counts&255:1;
        *(int*)0x118749c=(counts>>8)&255?(counts>>8)&255:1;
        put((Variant*)0x1187960,(counts>>16)&255?(counts>>16)&255:1);
        put((Variant*)0x1187704,(counts>>24)&255?(counts>>24)&255:1);
        if(r->input[11]>0) {put((Variant*)0x1187024,r->input[11]);put((Variant*)0x1187034,r->input[11]/100);}
        struve_fixture=1;
        if(r->operation==6) {
            static u32 ui_vtable[872]; static unsigned char ui[2000];
            *(u32*)ui=(u32)ui_vtable;ui_vtable[3484/4]=(u32)tl_ui_stop;
            typedef void(STD *UI)(void*);((UI)0xe5afe0)(ui);fail(99);
        }
        typedef void(STD *Fn)(void);((Fn)0x116e610)();
        u32 outputs[]={0x1187c90,0x1187ca0,0x1187cb0,0x1187c70,0x1187c80};
        for(int i=0;i<5;i++) ((double*)0x30010080)[i]=number((Variant*)outputs[i]);
        for(int i=0;i<3;i++) ((double*)0x30010080)[5+i]=stats[i];
        ((double*)0x30010080)[8]=*(int*)0x1187cd0;
        ((double*)0x30010080)[9]=number((Variant*)0x1187c70)+number((Variant*)0x1187c80);
        fail(0);
    } else if(r->operation==1 || r->operation==2) {
        typedef void(STD *Fn)(Variant*,Variant*,Variant*);
        ((Fn)(r->operation==1?0x1171240:0x1172df0))(in,in+1,out);
    } else if(r->operation>=3 && r->operation<=5) {
        typedef void(STD *Fn)(Variant*,Variant*);
        u32 entries[]={0x1170b70,0x1174a60,0x1174f40};
        ((Fn)entries[r->operation-3])(in,out);
    } else fail(92);
    for(int i=0;i<4;++i) ((double *)0x30010080)[i]=number(out+i);
    fail(0);
}
__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16, %esp\n call run\n ud2\n.popsection\n");
