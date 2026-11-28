/* Reuse established numeric Variant stubs; no UI parsing or formatting. */
#define run unused_base_run
#include "../../../tools/native_oracle.c"
#undef run

static unsigned char frame[4096], form[4096], record[1024];
static u32 frame_pointer __attribute__((used)), form_pointer __attribute__((used));
static u32 form_table[256], collection_table[32], label_table[32];
static u32 collection[1], labels[34][2];
static u16 captions[34][12];
static Variant prompts[2];
static int output_group;
static int display_mode;
static double displayed[34], patterns[34];
static Variant formatted[128];
static int formatted_count;
static int field_indices[]={1,2,4,5,8,9,12,13,16,17,6,10,14,18,7,11,15,20,21,22,23,24,25,26,28,31,29,32,30,33};
static int record_offsets[]={208,416,20,36,52,68,84,100,116,132,320,336,352,368,240,256,272,448,192,384,400,176,432,288,480,304,224,464,496,4};
static int output_offsets[]={0x1fc,0x260,0x13c,0x1dc,0x48,0x11c,0x1bc,0x290,0xfc,0x19c,0x18c,0x22c,0xb8,0x16c,0xc8,0x17c,0x20c,0x70,0x270,0x38,0x15c,0x280,0x1cc,0x1ac,0x12c,0x23c,0x21c,0xa4,0x60,0x10c};
static const char *default_captions[]={"Ang","Eg","Rg","Nd","S1","S2","Con","L12","S3","S4","Con","L23","S5","S6","Con","L34","S7","S8","Con","L45","Sd","Cms","Mmd","Re","Bl","Rms","Le","","Vrc","Vtc","Ap","Lrc","Atc","Lpt"};
static const char *alternates[]={"Vc1","Lc1","Hyp","Lec","Vc2","Lc2","Vc3","Lc3","Lo1","Lo2","Ap1","Ap2","Ap3","Sph","Tra","Lp1","Rad","Lp2","Lp3","Vrc","Fr","Cmp","S9","Atc","Rmp","BP6","BP8","DBR","ABC"};
static void set_caption(int index,const char *s) {
    if(index<0 || index>=34) fail(92);
    for(int i=0;i<12;i++) { captions[index][i]=(u16)*s; if(*s)s++; }
}
static u32 STD get_collection(void *self) { (void)self; return (u32)collection; }
static int STD get_label(void *self,int index,void **out) {
    (void)self; if(index<0||index>=34)fail(92); *out=labels[index]; return 0;
}
static int STD get_caption(u32 *self,u16 **out) { *out=captions[self[1]]; return 0; }
static void *STD object_set(void **out,void *v) { *out=v; return v; }
static int STD string_compare(u16 *a,u16 *b) {
    while(*a && *a==*b){a++;b++;} return *a<*b?-1:*a>*b;
}
static Variant *FAST raw_copy(Variant *out,Variant *in) { *out=*in; return out; }
static Variant *STD format_capture(Variant *out,Variant *in,Variant *pattern,int day,int week) {
    u16 *p=pattern->value.p;
    if(p[0]=='@') { *out=*in; return out; }
    if(p[0]!='0' || p[1]!='.' || p[2]!='0' || (p[3] && p[3]!='0')) fail(96);
    put(out,number(in)); out->reserved[0]=p[3]?(p[4]=='E'?3:2):1;
    return out;
}
static void *STD formatted_string(void **out,Variant *in) {
    if(formatted_count>=128)fail(96);
    formatted[formatted_count]=*in;*out=&formatted[formatted_count++];return *out;
}
static int STD set_text(u32 *self,Variant *value) {
    displayed[self[1]]=number(value);patterns[self[1]]=value->reserved[0];return 0;
}
static Variant *STD resize_round(Variant *out,Variant *value,int digits) {
    if(digits!=2)fail(96);
    double scaled=number(value)*100,rounded;
    __asm__ volatile("fldl %1; frndint; fstpl %0":"=m"(rounded):"m"(scaled):"st");
    return put(out,rounded/100);
}
static void capture_display(void) __attribute__((used,noreturn));
static void capture_display(void) {
    double *out=(double *)0x30010080;
    for(int i=0;i<8;i++) {
        int index=output_group*8+i;
        out[i]=index<30?(display_mode==2?patterns[field_indices[index]]:displayed[field_indices[index]]):0;
    }
    out[8]=0;out[9]=number((Variant *)(frame_pointer-0x28));fail(0);
}
static __attribute__((naked,noreturn)) void display_entry(void) {
    __asm__ volatile("mov frame_pointer,%ebp; lea -0x500(%ebp),%esp; mov form_pointer,%esi; mov 0x401018,%ebx; jmp 0x84c4a3");
}
static void capture(void) __attribute__((used,noreturn));
static void capture(void) {
    if(display_mode) display_entry();
    double *out=(double *)0x30010080;
    for(int i=0;i<8;i++) {
        int index=output_group*8+i;
        out[i]=index<30?number((Variant *)(frame_pointer-output_offsets[index])):0;
    }
    int flags[]={0x240,0x18,0x4c,0x74,0xa8,0xcc};
    out[8]=0;for(int i=0;i<6;i++)if(*(short *)(frame_pointer-flags[i]))out[8]+=(1<<i);
    out[9]=number((Variant *)(frame_pointer-0x28));
    fail(0);
}
static __attribute__((naked,noreturn)) void resize_entry(void) {
    __asm__ volatile("mov frame_pointer,%ebp; lea -0x500(%ebp),%esp; mov form_pointer,%esi; mov 0x401018,%ebx; jmp 0x843f16");
}
void run(void) {
    setup();
    install(0x4010e4,object_set);install(0x401060,release_list);
    install(0x4012ec,release);install(0x401238,release_list);install(0x401144,string_compare);
    install(0x4012fc,capture);
    install(0x401278,raw_copy);install(0x401090,format_capture);
    install(0x4011e8,formatted_string);install(0x4011c8,resize_round);
    install(0x4012f8,capture_display);
    frame_pointer=(u32)frame+0x900;form_pointer=(u32)form;
    form_table[0x348/4]=(u32)get_collection;*(u32 **)form=form_table;
    form_table[0x334/4]=(u32)get_collection;
    *(void **)(form+0xc04)=record;
    collection[0]=(u32)collection_table;collection_table[0x40/4]=(u32)get_label;
    label_table[0x50/4]=(u32)get_caption;
    label_table[0xa4/4]=(u32)set_text;
    for(int i=0;i<34;i++){labels[i][0]=(u32)label_table;labels[i][1]=i;set_caption(i,default_captions[i]);}
    const double defaults[]={2.83,.1,100,200,300,400,500,600,700,800,30,40,50,60,20,30,40,500,.0003,80,6,15,2,.5,30,50,500,100,75,10};
    for(int i=0;i<30;i++)put((Variant *)(record+record_offsets[i]),defaults[i]);
    Request *request=(Request *)0x30010000;double *in=request->input;
    put(&prompts[0],in[0]);put(&prompts[1],in[1]);
    *(Variant **)0x11870b4=prompts;*(short *)0x1187a44=in[2]?-1:0;
    if(in[3]>=0){int i=(int)in[3];if(i>=29)fail(92);set_caption((int)in[4],alternates[i]);}
    if(in[5]>=0){int i=(int)in[5];if(i>=30)fail(92);put((Variant *)(record+record_offsets[i]),in[6]);}
    display_mode=request->operation/4;output_group=request->operation%4;
    if(display_mode>2)fail(92);
    if(output_group<0||output_group>3)fail(92);
    resize_entry();
}
