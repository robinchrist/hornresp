/* Original preset methods run until their final aliasing/paint handoff. */
enum { PRESET_MAX = 175, PRESET_STORAGE = PRESET_MAX*PRESET_MAX };
static u32 preset_form[240], preset_arrays[3][8];
static void *preset_form_vtable[509], *preset_control_vtable[162];
static void **preset_control = preset_control_vtable;
static u16 preset_walls[PRESET_STORAGE], preset_wall_copy[PRESET_STORAGE];
static u16 preset_markers[PRESET_STORAGE];
static signed char preset_drives[PRESET_STORAGE];
static int preset_size, preset_stride, preset_kind;
static Variant preset_curves[3][8192], preset_samples[2][256];
static u32 preset_curve_descriptors[5][6];

static void *STD preset_get(void *self) {
    if (self != preset_form) fail(95);
    return &preset_control;
}

static int STD preset_ignore(void *self) { (void)self; return 0; }
static int STD preset_write(void *self, u32 value) { (void)self; (void)value; return 0; }
static void STD preset_paint(void *self, Variant *x, Variant *y) { (void)self; (void)x; (void)y; }
static int STD preset_menu(void *self, u32 a, u32 b, u32 c, u32 d) {
    (void)self; (void)a; (void)b; (void)c; (void)d;
    return 0;
}
static int STD preset_get_resolution(void *self, u16 *out) {
    if (self != &preset_control) fail(95);
    *out = preset_size == 27 ? 0 : preset_size == 45 ? 10 : preset_size == 81 ? 20 : 30;
    return 0;
}

static int preset_index(int x, int y) {
    if (x < 0 || x >= preset_stride || y < 0 || y >= preset_stride) fail(95);
    return y*preset_stride+x;
}

static int STD preset_place_source(void *self, int *x1, int *y1, int *x2, int *y2, Variant *mode) {
    /* 0x10295b0 one-sided branches take an already prepared drive sign.
       Its Point Source and Piston in Baffle branches use the marker grid. */
    if (self != preset_form || *x1 != *x2 || *y1 > *y2) fail(95);
    int drive = number(mode);
    for (int y = *y1; y <= *y2; ++y) {
        if (preset_kind == 0) {
            int i = preset_index(*x1, y);
            preset_markers[i] = 1;
            preset_drives[i] = drive;
        } else if (drive != 0) {
            preset_drives[preset_index(*x1+1, y)] = drive;
        } else {
            preset_markers[preset_index(*x1, y)] = 1;
            preset_drives[preset_index(*x1-1, y)] = -1;
            preset_drives[preset_index(*x1+1, y)] = 1;
        }
    }
    return 0;
}

static int STD preset_to_int(Variant *value) {
    int result;
    double input = number(value);
    __asm__ volatile("fldl %1; fistpl %0" : "=m"(result) : "m"(input) : "st");
    return result;
}

static __attribute__((naked)) int preset_fp_i4(void) {
    __asm__ volatile("sub $4,%esp; fistpl (%esp); pop %eax; ret");
}

static double STD preset_power(double base, double exponent) {
    if (exponent == 2) return base*base;
    if (base == 0 && exponent > 0) return 0;
    if (base <= 0) fail(94);
    double binary, result;
    __asm__ volatile("fldl %1; fldl %2; fyl2x; fstpl %0"
                     : "=m"(binary) : "m"(exponent), "m"(base) : "st");
    __asm__ volatile("fldl %1; fld %%st; frndint; fxch; fsub %%st(1),%%st;"
                     "f2xm1; fld1; faddp; fscale; fstpl %0; fstp %%st"
                     : "=m"(result) : "m"(binary) : "st");
    return result;
}

static Variant *STD preset_variant_power(Variant *out, Variant *right, Variant *left) {
    return put(out, preset_power(number(left), number(right)));
}

static Variant *FAST preset_copy(Variant *out, Variant *value) {
    if ((value->type & 0xfff) != 8) return copy(out, value);
    *out = *value;
    return out;
}

static int STD preset_equal(Variant *right, Variant *left) {
    if ((right->type & 0xfff) != 8 && (left->type & 0xfff) != 8) return equal(right,left);
    if ((right->type & 0xfff) != 8 || (left->type & 0xfff) != 8) return 0;
    const u16 *a = right->value.p, *b = left->value.p;
    if (!a || !b) return a == b ? -1 : 0;
    while (*a && *a == *b) { ++a; ++b; }
    return *a == *b ? -1 : 0;
}

static Variant *STD preset_compare_equal(Variant *out, Variant *right, Variant *left) {
    return put(out,preset_equal(right,left));
}

static void preset_redim(u32 flags, u32 element, u32 **out, u32 type, u32 dimensions,
                             int upper, int lower) {
    if (flags != 2176 || element != 16 || type != 12 || dimensions != 1 || lower != 0 || upper < 0) fail(95);
    int index = -1;
    void *array = 0;
    if ((u32)out >= 0x1188640 && (u32)out <= 0x1188648 && upper < 8192) {
        index = ((u32)out-0x1188640)/4;
        array = preset_curves[index];
    } else if ((out == (u32 **)((char *)preset_form+564) ||
                out == (u32 **)((char *)preset_form+568)) && upper < 256) {
        index = (out == (u32 **)((char *)preset_form+564)) ? 3 : 4;
        array = preset_samples[index-3];
    }
    if (index < 0) fail(95);
    u32 *descriptor = preset_curve_descriptors[index];
    descriptor[0] = 1;
    descriptor[1] = element;
    descriptor[3] = (u32)array;
    descriptor[4] = upper+1;
    *out = descriptor;
}

static void STD preset_finish(void *self) {
    if (self != preset_form) fail(95);
    double *meta = (double *)0x30010080;
    meta[0] = preset_size;
    meta[1] = number((Variant *)((char *)preset_form+104));
    unsigned char *out = (unsigned char *)0x30011000;
    for (int y = 0; y < preset_size; ++y) {
        for (int x = 0; x < preset_size; ++x) {
            int i = preset_index(x+20, y+20);
            out[y*preset_size+x] = (preset_walls[i] != 0) | ((preset_markers[i] != 0)<<1) |
                                  ((preset_drives[i]+1)<<2);
        }
    }
    fail(0);
}

static void raster_setup(int size) {
    const u16 control_word = 0x027f;
    __asm__ volatile("fldcw %0" : : "m"(control_word));
    preset_size = size;
    if (size != 27 && size != 45 && size != 81 && size != 135) fail(95);
    preset_stride = preset_size+40;
    int count = preset_stride*preset_stride;
    u16 *arrays[] = {preset_walls,preset_wall_copy,preset_markers};
    for (int i = 0; i < 3; ++i) {
        u32 *descriptor = preset_arrays[i];
        descriptor[0] = 1; descriptor[1] = 2; descriptor[3] = (u32)arrays[i]; descriptor[4] = count;
    }
    preset_arrays[2][6] = preset_stride;
    preset_form[100/4] = 20;
    preset_form[244/4] = preset_form[256/4] = preset_stride;
    preset_form[248/4] = count;
    preset_form[472/4] = preset_size;
    preset_form[616/4] = (u32)preset_arrays[0];
    preset_form[620/4] = (u32)preset_arrays[1];
    preset_form[608/4] = (u32)preset_arrays[2];
    put((Variant *)((char *)preset_form+324),16777215);
    put((Variant *)((char *)preset_form+456),8421504);
    preset_form[0] = (u32)preset_form_vtable;
    int fields[] = {764,792,804,816,820,824,856};
    for (int i = 0; i < sizeof(fields)/sizeof(fields[0]); ++i) preset_form_vtable[fields[i]/4] = preset_get;
    preset_form_vtable[4/4] = preset_form_vtable[8/4] = preset_ignore;
    preset_form_vtable[1792/4] = preset_place_source;
    preset_form_vtable[1924/4] = preset_form_vtable[1948/4] = preset_ignore;
    preset_form_vtable[1936/4] = preset_paint;
    preset_form_vtable[2028/4] = preset_finish;
    preset_control_vtable[632/4] = preset_ignore;
    preset_control_vtable[492/4] = preset_menu;
    preset_control_vtable[184/4] = preset_get_resolution;
    int write_slots[] = {84,124,156,188,232,496};
    for (int i = 0; i < sizeof(write_slots)/sizeof(write_slots[0]); ++i)
        preset_control_vtable[write_slots[i]/4] = preset_write;
    install(0x4010e4, horn_obj_set);
    install(0x4012e8, release);
    install(0x4012ec, release);
    install(0x401248, preset_power);
    install(0x4010d0, preset_variant_power);
    install(0x401260, preset_to_int);
    install(0x4012e4, preset_to_int);
    install(0x401288, preset_fp_i4);
    put((Variant *)0x1187024,34400);
}

static void preset_fixture(Request *request) {
    static const u32 entries[] = {0x101e0c0,0x101f3d0,0x101fa90,0x1020640,0x1021010,0x1021a60,
        0x1025660,0x1026950,0x1027460,0x1027fe0,0x10240d0,0x1022820,0x101e5c0};
    preset_kind = request->input[0];
    if (preset_kind < 0 || preset_kind >= sizeof(entries)/sizeof(entries[0])) fail(95);
    raster_setup(request->input[1]);
    if (preset_kind == 6) {
        horn_install_text(1);
        install(0x401018, preset_copy);
        install(0x40128c, preset_copy);
        install(0x401278, preset_copy);
        install(0x401150, preset_equal);
        install(0x401264, preset_compare_equal);
        install(0x401170, preset_redim);
        install(0x401184, preset_redim);
        install(0x4011c4, to_double);
        preset_form_vtable[1932/4] = (void *)0x1012740;
    }
    ((void (STD *)(void *))entries[preset_kind])(preset_form);
    fail(99);
}
