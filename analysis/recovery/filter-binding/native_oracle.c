/* Numeric frmMain +2740 (0xa0a140). The original routine takes no form inputs. */
#define run unused_topology_entry
#include "../topologies/native_oracle.c"
#undef run

static double STD q_power(double base, double exponent) {
    if (base == 10 && exponent == -4) return .0001;
    if (exponent == 2) return base*base;
    fail(94);
}

static void filter_capture(void) {
    double *out = (double *)0x30010080;
    out[0] = number((Variant *)0x11889a8);
    out[1] = number((Variant *)0x11889e0);
    fail(0);
}

static void STD prefix_array(void *descriptor, void *layout, u32 type) {
    if (layout == (void *)0x49a200 && type == 12) return;
    array_construct(descriptor, layout, type);
}

static int STD form_reference(void *self) { (void)self; return 1; }

static void filter_dispatch(const double *v) {
    static Variant modes[4], parameters[5], polynomials[9][18];
    static void *vtable[447], **form = vtable;
    vtable[1] = vtable[2] = form_reference;
    vtable[446] = (void *)0x9b5ea0;
    for (int i=0; i<9; ++i) *(Variant **)(0x1188c38+36*i) = polynomials[i];
    static const u32 addresses[] = {0x1188dd0,0x1188dec,0x1188e08,0x1188d7c,0x1188d98,0x1188db4};
    coefficient_fixture = equalizer_fixture = 1;
    *(u32 *)0x11889a4 = 0xffff0000;
    *(u32 *)0x11889f0 = 2;
    *(Variant **)0x1188b34 = coefficient_selection;
    *(Variant **)0x1188a24 = equalizer_settings;
    *(Variant **)0x1188a40 = coefficient_mode;
    *(Variant **)0x1188974 = modes;
    put(&modes[3], 4);
    put(&coefficient_selection[2], 3);
    put(&coefficient_mode[3], v[1]); put(&coefficient_mode[4], v[2]);
    for (u32 address=0x1188a80; address<=0x1188af0; address+=28)
        *(Variant **)address = parameters;
    put(&parameters[3], .7); put(&parameters[4], 1.2);
    for (int i=0; i<6; ++i) *(Variant **)addresses[i] = biquad_coefficients[i];
    for (int i=1; i<=6; ++i) {
        put(&equalizer_settings[4*i], i<=2 ? -10-i : -1);
        put(&equalizer_settings[4*i-3], i<=2 ? v[2+i] : 0);
        put(&equalizer_settings[4*i-2], .7);
        put(&equalizer_settings[4*i-1], i==1 ? 6 : -3);
    }
    ((void (STD *)(void *))0x9bd180)(&form);
    coefficient_fixture = 0;
    /* Original writer has now set the two section enables from their settings. */
    *(u32 *)0x11872a8 = (int)v[5];
    *(short *)0x1187a6c = v[6] ? -1 : 0;
    put((Variant *)0x1187320, v[0]);
    install(0x40114c, prefix_array);
    install(0x4012fc, filter_capture);
    ((void (*)(void))0x10d8070)();
    fail(98);
}

void run(void) {
    setup();
    install(0x401248, q_power);
    Request request = *(Request *)0x30010000;
    const double *v = request.input;
    if (request.operation == 361) filter_dispatch(v);
    if (request.operation != 360) fail(97);
    put((Variant *)0x1187950, v[0]);       /* Sd, cm2 */
    put((Variant *)0x1187650, v[1]/1000);  /* Mmd, kg */
    put((Variant *)0x11871d0, v[2]);
    put((Variant *)0x1187158, v[3]);
    put((Variant *)0x11878cc, v[4]);
    put((Variant *)0x11878fc, v[5]);
    put((Variant *)0x1187504, v[6]/1000);
    put((Variant *)0x1187ab8, v[7]*1000);
    put((Variant *)0x1187554, v[8]);
    put((Variant *)0x1187034, v[9]/100);
    put((Variant *)0x1187054, v[10]*1000);
    *(short *)0x1187ac8 = ((int)v[11] & 1) ? 0 : -1;
    *(short *)0x1187532 = ((int)v[11] & 2) ? -1 : 0;
    Variant q = {0};
    typedef void (STD *ClosedBoxQ)(void *, Variant *);
    ((ClosedBoxQ)0xa0a140)(0, &q);
    *(double *)0x30010080 = number(&q);
    fail(0);
}
