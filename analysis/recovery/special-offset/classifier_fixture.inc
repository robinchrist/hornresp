/* Isolate the actual 0x909df0 prepared-control classifier. */
static unsigned char setup_frame[0x1100] __attribute__((used));
static unsigned control_parameter_caption, control_area_caption, control_l34_caption;

static int STD special_offset_caption(NumericControl *self, void **out) {
    switch (self->index) {
        case 14: *out=(void *)(control_l34_caption ? 0x45d230 : 0x455794); break;
        case 29: *out=(void *)(control_area_caption ? 0x455794 : 0x4522a0); break;
        case 32: *out=(void *)control_parameter_caption; break;
        default: fail(95);
    }
    return 0;
}

static void finish_offset_controls(void) {
    double *out=(double *)0x30010080;
    out[0]=*(int *)0x11876b8;
    out[1]=*(int *)0x11871b4;
    out[2]=*(short *)0x11876a6;
    fail(0);
}

static __attribute__((naked,noreturn)) void enter_offset_classifier(void) {
    __asm__("mov $setup_frame+0x1000,%ebp;"
            "mov $dispatch_object,%esi; mov 0x4010e4,%ebx; mov $missing,%edi;"
            "jmp 0x920112");
}

static void run_offset_classifier(Request *request) {
    const u32 captions[]={0x45cfd8,0x4561d0,0x4557b8,0x4522a0};
    int topology=request->input[0], caption=request->input[8];
    if (topology<0 || topology>3 || caption<0 || caption>3) fail(95);
    capture_compound_prefix=1;
    Request prepared={150,{0,100,200,300,400,500,10,20,30,40,100,2}};
    dispatch_setup(&prepared);
    dispatch_label_vtable[20]=special_offset_caption;
    control_parameter_caption=captions[caption];
    control_area_caption=request->input[9]!=0;
    control_l34_caption=request->input[10]!=0;
    *(short *)0x1187662=request->input[1] ? -1 : 0;
    *(short *)0x1188418=topology==1 ? -1 : 0;
    *(short *)0x118841a=topology==2 ? -1 : 0;
    *(short *)0x1188412=topology==3 ? -1 : 0;
    dispatch_values[14]=request->input[2];
    dispatch_values[18]=request->input[3];
    dispatch_values[28]=request->input[4];
    dispatch_values[29]=request->input[5];
    dispatch_values[30]=request->input[6];
    dispatch_values[31]=request->input[7];
    dispatch_values[32]=request->input[11];
    /* Keep a separate Boolean bit for the numeric slot 33 in the mode packet. */
    dispatch_values[33]=((int)request->input[10] & 2) ? 12 : 0;
    control_l34_caption=((int)request->input[10] & 1)!=0;
    install(0x4012f8,finish_offset_controls);
    *(u16 *)0x922170=0x25ff;
    *(u32 *)0x922172=0x4012f8;
    enter_offset_classifier();
}
