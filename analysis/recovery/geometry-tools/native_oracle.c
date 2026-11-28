/* Included after the shared numeric Variant support. */

static unsigned char geometry_frame[0x900] __attribute__((used));
static u32 geometry_stack __attribute__((used));
static Variant diameters[3], angles[2], tube[8];
static u32 geometry_form[256];

static __attribute__((naked,noinline)) void enter_geometry(u32 target, u32 form, u32 move, u32 bx) {
    __asm__("push %ebp; push %ebx; push %esi; push %edi;"
            "mov %esp,geometry_stack; mov 20(%esp),%eax; mov 24(%esp),%esi;"
            "mov 28(%esp),%edi; mov 32(%esp),%ebx; mov $geometry_frame+0x800,%ebp; jmp *%eax");
}

static __attribute__((naked)) void resume_adaptor_radius(void) {
    __asm__("mov $2,%ebx; jmp 0x4c0a6a");
}

static __attribute__((naked,noreturn)) void leave_geometry(void) {
    __asm__("mov geometry_stack,%esp; pop %edi; pop %esi; pop %ebx; pop %ebp; ret");
}

static void fixture_jump(u32 address) {
    *(u16 *)address = 0x25ff;
    *(u32 *)(address+2) = 0x4012f8;
}

static Variant *geometry_local(unsigned offset) {
    return (Variant *)(geometry_frame+0x800-offset);
}

static Variant *FAST adaptor_move(Variant *out, Variant *value) {
    copy(out, value);
    if (out == (Variant *)0x1187074) leave_geometry();
    return out;
}

static Variant *FAST tube_move(Variant *out, Variant *value) {
    copy(out, value);
    if (out == tube+7) leave_geometry();
    return out;
}

void run(void) {
    setup();
    u16 control;
    __asm__ volatile("fnstcw %0" : "=m"(control));
    control = (control & ~0x300) | 0x200;
    __asm__ volatile("fldcw %0" : : "m"(control));
    Request request = *(Request *)0x30010000;
    double *out = (double *)0x30010080;
    if (request.operation == 1) {
        put(diameters, request.input[0]);
        put(diameters+1, request.input[1]);
        put(angles, request.input[2]);
        put(angles+1, request.input[3]);
        *(Variant **)0x118722c = diameters;
        *(Variant **)0x11879fc = angles;
        /* Skip the textbox length display between the two numeric blocks. */
        install(0x4012f8, resume_adaptor_radius);
        fixture_jump(0x4c0963);
        enter_geometry(0x4c0711, 0, (u32)adaptor_move, 0);
        out[0] = number(diameters+2);
        out[1] = number((Variant *)0x1187074);
        fail(0);
    }
    if (request.operation >= 2 && request.operation <= 4) {
        geometry_form[25]=(u32)tube;
        put(geometry_local(0x9c), request.input[0]);
        put(geometry_local(0x4c), request.input[1]);
        put(geometry_local(0x110), request.input[2]);
        put(geometry_local(0x164), request.input[request.operation == 4 ? 0 : 1]);
        put(geometry_local(0x7c), request.input[2]);
        put(geometry_local(0xc0), 3);
        install(0x4011c4, to_double);
        u32 entry = request.operation == 2 ? 0x10ade43 :
                    request.operation == 3 ? 0x10aec30 : 0x10ae54e;
        enter_geometry(entry,
                       (u32)geometry_form, (u32)tube_move, (u32)equal);
        for (int i=0; i<8; ++i) out[i] = number(tube+i);
        fail(0);
    }
    fail(86);
}
