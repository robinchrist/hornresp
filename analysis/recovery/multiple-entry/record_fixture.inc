/* Read only the status, Nd caption and four length fields inspected by the
   original form-to-record guard. */
static void *record_main_vtable[267], *record_control_vtable[43];
static void **record_control=record_control_vtable;
static int record_enabled, record_valid;
static u16 record_caption[24];

static int STD ignore_ref(void *self) { (void)self; return 0; }
static void *STD get_record_control(void *self) { (void)self; return &record_control; }
static int STD get_record_visible(void *self,u16 *out) {
    (void)self;
    *out=record_valid ? 0xffff : 0;
    return 0;
}
static int STD write_record_menu(void *self,int flag) {
    (void)self;
    record_enabled=flag!=0;
    return 0;
}
static int STD read_record_caption(void *self,void **out) {
    (void)self;
    *out=record_caption;
    return 0;
}
static void record_guard_result(void) {
    ((double *)0x30010080)[0]=record_enabled ? (*(u16 *)0x1188e32 ? 3 : 2) : 0;
    fail(0);
}
static void STD record_placement_result(void *self) {
    (void)self;
    ((double *)0x30010080)[0]=number((Variant *)0x11871f0);
    fail(0);
}
static void bind_ascii_caption(const char *caption) {
    for (unsigned i=0;caption[i] && i<23;++i) record_caption[i]=(u16)caption[i];
}
static int STD compare_record_caption(const u16 *a,const u16 *b) {
    for (unsigned i=0;i<24;++i) {
        if (a[i]!=b[i]) return a[i]<b[i] ? -1 : 1;
        if (!a[i]) return 0;
    }
    fail(95);
}
static __attribute__((naked)) int record_integer(void) {
    __asm__ volatile("sub $4,%esp; fistpl (%esp); pop %eax; ret");
}
static int STD read_delay_label(void *self,u16 **out) {
    (void)self;
    *out=(u16 *)0x457d00;
    return 0;
}
static int STD get_delay_label_item(void *self,int index,void **out) {
    (void)self;
    if (index!=29) fail(96);
    *out=&record_control;
    return 0;
}
static Variant *FAST copy_delay_format(Variant *out,Variant *source) {
    *out=*source;
    return out;
}
static void STD finish_delay(Variant *out,Variant *value,Variant *format,int first,int week) {
    (void)out; (void)format; (void)first; (void)week;
    ((double *)0x30010080)[0]=number(value);
    fail(0);
}
static void delay_fixture(double *input) {
    static void *delay_vtable[320];
    static u16 delay_units[3]={0xffff,0xffff,0xffff};
    static Variant geometry[7][4];
    const unsigned fields[]={360,2992,3020,2880,2964,2908,2936};
    for(unsigned j=0;j<7;++j) {
        *(Variant **)(form+fields[j])=geometry[j];
        for(unsigned i=0;i<4;++i) put(&geometry[j][i],0);
    }
    for(unsigned i=0;i<4;++i) *(double *)(form+1524+8*i)=input[2+i];
    /* Prepared cylindrical air lengths represent each entered duct. */
    for(unsigned i=0;i<3;++i) {
        double duct=input[6+i];
        put(&geometry[1][i],input[9+i]);
        put(&geometry[2][i],input[9+i]>0 ? 1 : 0);
        put(&geometry[3][i],1);
        put(&geometry[4][i],duct);
        put(&geometry[5][i],1);
        put(&geometry[6][i],duct);
    }
    put(&geometry[5][3],1);
    *(u16 **)(form+388)=delay_units;
    *(void **)form=delay_vtable;
    delay_vtable[1]=ignore_ref;
    delay_vtable[310]=get_record_control;
    record_control_vtable[16]=get_delay_label_item;
    record_control_vtable[20]=read_delay_label;
    record_control_vtable[34]=get_record_visible;
    record_valid=1;
    dispatch_object=record_main_vtable;
    record_main_vtable[210]=get_record_control;
    *(void **)0x11890b4=&dispatch_object;
    install(0x4010e4,horn_obj_set);
    install(0x401060,release_list);
    install(0x401144,compare_record_caption);
    install(0x4012e8,release);
    install(0x4012ec,release);
    install(0x401278,copy_delay_format);
    install(0x401090,finish_delay);
    put((Variant *)0x11871f0,input[0]);
    u16 index=(int)input[1];
    ((void (STD *)(void *,u16 *))0xac9dd0)(form,&index);
    fail(99);
}
static void record_fixture(int operation,double *input) {
    install(0x4010e4,horn_obj_set);
    install(0x401060,release_list);
    install(0x401144,compare_record_caption);
    install(0x4012a8,dispatch_string_move);
    install(0x4012e8,release);
    install(0x4012ec,release);
    record_control_vtable[34]=get_record_visible;
    record_control_vtable[35]=write_record_menu;
    record_control_vtable[42]=read_record_caption;
    if (operation==381) {
        dispatch_object=record_main_vtable;
        record_main_vtable[204]=record_main_vtable[266]=get_record_control;
        record_main_vtable[205]=dispatch_get_controls;
        record_main_vtable[210]=dispatch_get_labels;
        record_control_vtable[23]=record_control_vtable[29]=write_record_menu;
        horn_array_vtable[16]=dispatch_get_control;
        horn_control_vtable[40]=dispatch_get_text;
        dispatch_label_vtable[20]=read_record_caption;
        for (int i=0;i<4;++i) {
            int slot=6+4*i;
            dispatch_controls[slot]=(NumericControl){horn_control_vtable,slot};
            dispatch_values[slot]=input[i];
        }
        dispatch_captions[27]=(NumericControl){dispatch_label_vtable,27};
        bind_ascii_caption(input[6] ? "Nd" : "CH");
        *(int *)0x1188e38=(int)input[4];
        *(int *)0x1188e5c=(int)input[5];
        *(int *)0x1187d28=input[8] ? 1 : 0;
        *(u16 *)0x1187204=input[7] ? 0xffff : 0;
        record_valid=input[9]!=0;
        install(0x401214,dispatch_text_number);
        install(0x401288,record_integer);
        install(0x4012f8,record_guard_result);
        __asm__ volatile("mov %0,%%ebp\n mov $dispatch_object,%%esi\n mov 0x4010e4,%%ebx\n mov $0x9228bb,%%eax\n jmp *%%eax"
                         :: "r"(locals) : "memory");
        __builtin_unreachable();
    }
    int menu=input[1];
    const char *labels[]={"Entry S2","Entry S3","Entry S4","Entries S2 & S3","Entries S2 & S4","Entries S3 & S4",""};
    if (menu<0 || menu>6) fail(96);
    bind_ascii_caption(labels[menu]);
    record_valid=1;
    static void *wizard_vtable[752];
    *(void **)form=wizard_vtable;
    wizard_vtable[1]=ignore_ref;
    wizard_vtable[191]=wizard_vtable[310]=get_record_control;
    wizard_vtable[751]=record_placement_result;
    *(int *)(form+1208)=(int)input[0];
    put((Variant *)0x11871f0,input[2]);
    ((int (STD *)(void *))0xa317c0)(form);
    fail(99);
}
