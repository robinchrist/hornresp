/* Included after the shared numeric Variant support. */
static unsigned char front_frame[0x900] __attribute__((used));
static unsigned char front_form[256];

static Variant *STD front_power(Variant *out, Variant *exponent, Variant *value) {
    if (number(exponent) == 3) {
        double x=number(value);
        return put(out, x*x*x);
    }
    return variant_power(out,exponent,value);
}

static __attribute__((noinline)) Variant *FAST front_move(Variant *out, Variant *value) {
    copy(out,value);
    void *caller=__builtin_return_address(0);
    if (caller==(void *)0x1000ddc || caller==(void *)0x100143c) {
        double scale=caller==(void *)0x1000ddc ? 1000 : 100;
        ((double *)0x30010080)[0]=number(out)/scale;
        fail(0);
    }
    return out;
}

static __attribute__((naked,noreturn)) void enter_front(u32 form, u32 subtract) {
    __asm__("mov 4(%esp),%esi; mov 8(%esp),%edi; mov $2,%ebx;"
            "mov $front_frame+0x800,%ebp; jmp 0x1000aba");
}

void run(void) {
    setup();
    u16 control;
    __asm__ volatile("fnstcw %0" : "=m"(control));
    control = (control & ~0x300) | 0x200;
    __asm__ volatile("fldcw %0" : : "m"(control));
    Request request=*(Request *)0x30010000;
    if (request.operation != 1 && request.operation != 2) fail(86);
    *(u16 *)(front_form+200)=request.operation==1;
    unsigned offsets[]={0x44, 0x84, 0xc0, 0x208, 0x248, 0x54};
    for (int i=0;i<6;++i)
        put((Variant *)(front_frame+0x800-offsets[i]), request.input[i]/(i<3 ? 2 : 1));
    install(0x4010d0,front_power);
    install(0x401018,front_move);
    enter_front((u32)front_form,(u32)subtract);
}
