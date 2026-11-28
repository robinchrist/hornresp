/* All chart writers enter at their original print-header statement and stop
 * at FileClose on a private PE image. File paths and COM control getters are
 * prepared here. Original array lookup, formatting and Print File run in place. */
static unsigned char form[1248];
static u32 frame[256];
static Variant frequencies[2], columns[2][14], corrected[2], derived[2][16];
static short mask[3];

typedef struct {
    u32 reserved[3];
    Variant *data;
    int outer_count, outer_base, stride, inner_base;
} ChartArray;

static ChartArray frequency_array={.data=frequencies,.outer_count=2,.outer_base=1};
static ChartArray column_array={.data=columns[0],.outer_count=2,.outer_base=1,.stride=14};
static ChartArray corrected_array={.data=corrected,.outer_count=2,.outer_base=1};
static ChartArray derived_array={.data=derived[0],.outer_count=2,.outer_base=1,.stride=16};
static Variant displacement[2];
static ChartArray displacement_array={.data=displacement,.outer_count=2,.outer_base=1};

static Variant *FAST copy_chart(Variant *out, Variant *value) { *out=*value; return out; }
static void STD lock_chart(ChartArray **out, ChartArray *array) { *out=array; }
static void STD unlock_chart(ChartArray **out) { *out=0; }
static short STD file_number(Variant *number) { (void)number; return 1; }
static double STD chart_power(double base, double exponent) {
    Variant value, left, right;
    return number(variant_power(&value,put(&right,exponent),put(&left,base)));
}

static int chart_print(const void *descriptor, int file, ...) {
    typedef int (STD *Print)(void *,int,const void *,void **);
    if (((Print)0x73445db0)(print_file,file,descriptor,(void **)(&file+1))) finish(95);
    return 0;
}

static __attribute__((noreturn)) void STD chart_close(int file) {
    if ((short)file!=1) finish(95);
    unsigned length=*(unsigned *)(print_file+0x24);
    if (length>1024) finish(95);
    *(unsigned *)0x30010200=length;
    for (unsigned i=0;i<length;++i) ((char *)0x30010204)[i]=print_file[0x38+i];
    finish(0);
}

static Variant *STD spaces(Variant *out, int count) {
    static struct { unsigned bytes; u16 text[9]; } padding={16,{32,32,32,32,32,32,32,32,0}};
    if (count!=8) finish(95);
    out->type=8;
    out->value.p=padding.text;
    return out;
}

static void *STD get_control(void *object) { return object; }
static int STD get_enabled(void *object, short *show) { *show=-1; return 0; }
static void STD prepared_displacement(void *object) { (void)object; }
static void *STD object_set(void **out, void *object) { *out=object; return object; }
static void FAST object_free(void **out) { *out=0; }
static void *control_vtable[538];
static void **control=control_vtable;

static Variant *STD find_decimal(Variant *out, int flags, Variant *what, Variant *text, int start) {
    if (flags || start!=1 || what->type!=8 || text->type!=8) finish(95);
    const u16 *value=text->value.p, *search=what->value.p;
    int index=0;
    while (value[index] && value[index]!=search[0]) ++index;
    return put(out,value[index] ? index+1 : 0);
}

static void STD replace_decimal(Variant *from, int count, int start, Variant *to) {
    if (count!=0x3fffffff || start<1 || from->type!=8 || to->type!=8) finish(95);
    ((u16 *)to->value.p)[start-1]=((const u16 *)from->value.p)[0];
}

static __attribute__((noreturn,naked)) void enter_chart(u32 address, u32 *base) {
    __asm__ volatile("mov 4(%esp),%eax; mov 8(%esp),%ebp; jmp *%eax");
}

static __attribute__((noreturn)) void chart_export(Request *request) {
    setup();
    *(unsigned *)0x7351e04f=0x04c2c031;
    *(unsigned char *)0x7351e053=0;
    *(unsigned *)0x7351e9ff=0x000004c2;
    *(void **)0x73421214=print_ascii;
    *(void **)0x734219ec=print_alloc_bytes;
    *(void **)0x734219e0=print_free_bytes;
    *(unsigned *)(print_file+0x20)=1500;
    *(int *)(print_file+4)=-1;
    *(u16 *)0x4171fe=0xfad9; ((unsigned char *)0x4171fe)[2]=0xc3; /* fsqrt; ret */
    install(0x401090,(void *)0x7351753b);
    install(0x401018,copy_chart); install(0x401278,copy_chart); install(0x40128c,copy_chart);
    install(0x40126c,lock_chart); install(0x4012d0,unlock_chart);
    install(0x4011f8,file_number); install(0x4011ac,chart_print); install(0x40112c,chart_close);
    install(0x401130,spaces);
    install(0x4010e4,object_set); install(0x4012e8,object_free);
    install(0x4011e0,find_decimal); install(0x4012b8,replace_decimal);
    control_vtable[0x474/4]=get_control;
    control_vtable[0x70/4]=get_enabled;
    *(void **)0x11890b4=&control;

    static struct { unsigned bytes; u16 text[2]; } separator={2,{0}}, decimal={2,{0}};
    decimal.text[0]=locale_id==0x407 ? ',' : '.';
    separator.text[0]=request->input[3] ? (locale_id==0x407 ? ';' : ',') : '\t';
    Variant *sep=(Variant *)(form+120);
    sep->type=8;
    sep->value.p=separator.text;
    *(void **)0x1187284=decimal.text;
    *(int *)0x1187238=1; /* two rows, including native right+1 */
    *(ChartArray **)0x11882fc=&frequency_array;
    *(ChartArray **)0x1188300=&column_array;
    *(ChartArray **)0x118883c=&corrected_array;
    *(ChartArray **)0x118874c=&derived_array;
    *(int *)0x1188754=15; /* Directivity Index selection */
    *(short **)0x1188348=mask;
    unsigned flags=request->input[4];
    *(short *)0x118870a=flags&1 ? 0 : -1;
    *(short *)0x118870c=flags&1 ? -1 : 0;
    mask[1]=flags&2 ? 0 : -1;
    mask[2]=flags&4 ? 0 : -1;
    const double *data=(const double *)0x30010400;
    for (unsigned i=0;i<2;++i) {
        put(frequencies+i,*data++);
        for (unsigned j=0;j<14;++j) put(columns[i]+j,*data++);
        put(corrected+i,*data++);
        derived[i][15]=corrected[i];
        displacement[i]=columns[i][4];
    }
    u32 *ebp=frame+240;
    ebp[2]=(unsigned)form;
    if (request->operation==9) {
        install(0x401248,chart_power);
        *(void ***)form=control_vtable;
        control_vtable[2148/4]=prepared_displacement;
        *(int *)(form+204)=1;
        put((Variant *)(form+268),request->input[6]);
        put((Variant *)0x118760c,request->input[5]);
        *(ChartArray **)(form+1216)=&displacement_array;
        *(Variant *)((char *)ebp-0x48)=*sep;
        enter_chart(request->input[3] ? 0x6e5920 : 0x6e5357,ebp);
    }
    const u32 starts[]={0xfc7771,0xfc90f8,0xfc99d8,0xfcb9f8,0xfcc3bd,0xfc8afa};
    enter_chart(starts[request->operation-3],ebp);
}
