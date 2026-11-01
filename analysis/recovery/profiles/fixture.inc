/* Fixed numeric-control fixture for the original profile exporter. */
static u32 profile_form_vtable[211], profile_collection_vtable[17], profile_control_vtable[41];
static u32 profile_form[600], profile_collection[1], profile_control[1];
static int profile_control_index, profile_labels;
static double profile_controls[24];
static u16 *profile_label;
static Variant profile_values[2][128];
static u32 profile_descriptors[2][6];
static void *STD profile_texts(void *self) { profile_labels = 0; return profile_collection; }
static void *STD profile_captions(void *self) { profile_labels = 1; return profile_collection; }
static int STD profile_item(void *self, int index, void **out) {
    if (index < 0 || index >= 24) fail(95);
    profile_control_index = index; *out = profile_control; return 0;
}
static int STD profile_get(void *self, void **out) {
    *out = profile_labels ? (void *)profile_label : (void *)&profile_controls[profile_control_index]; return 0;
}
static void *STD profile_object(void **out, void *source) { *out = source; return source; }
static void *FAST profile_string_move(void **out, void *source) { *out = source; return source; }
static double STD profile_parse(void *source) {
    for (int i = 0; i < 24; ++i) if (source == &profile_controls[i]) return profile_controls[i];
    fail(95);
}
static int STD profile_string_compare(u16 *a, u16 *b) {
    for (int i = 0; i < 8; ++i) { if (a[i] != b[i]) return a[i] - b[i]; if (!a[i]) return 0; }
    fail(95);
}
static void profile_redimension(u32 flags, u32 size, u32 **out, u32 type,
                               u32 dimensions, int upper, int lower) {
    int slot = out == (u32 **)0x1188638 ? 0 : out == (u32 **)0x118863c ? 1 : -1;
    if (slot < 0 || flags != 2176 || size != 16 || type != 12 || dimensions != 1 || lower != 0 || upper < 0 || upper >= 128) fail(95);
    u32 *d = profile_descriptors[slot];
    d[0] = 1; d[1] = 16; d[3] = (u32)profile_values[slot]; d[4] = upper + 1; d[5] = 0; *out = d;
}
static double STD profile_power(double base, double exponent) {
    Variant b = {0}, e = {0}, out = {0};
    put(&b, base); put(&e, exponent); variant_power(&out, &e, &b); return number(&out);
}
static int volume_format_fixture;
static Variant *FAST profile_duplicate(Variant *out, Variant *source) {
    if (source->type != 8 || source->value.p != (void *)0x4522bc && !volume_format_fixture) fail(95);
    *out = *source; return out;
}
static Variant *STD profile_format(Variant *out, Variant *value, Variant *format, int day, int week) {
    if (format->type != 8 || day != 1 || week != 1) fail(95);
    if (volume_format_fixture) {
        u16 *f = format->value.p;
        if (f[0] != '0' || f[1] != '.' || f[2] != '0' || f[3] != '0') fail(95);
        if (f[4] == 0) {
            double x = number(value) * 100, rounded;
            __asm__ volatile("fldl %1; frndint; fstpl %0" : "=m"(rounded) : "m"(x) : "st");
            return put(out, rounded / 100);
        }
        if (f[4] != '0' || f[5] != 0) fail(95);
        return copy(out, value); /* Capture before final three-decimal display formatting. */
    }
    if (format->value.p != (void *)0x4522bc) fail(95);
    /* Numeric value is already floored to hundredths by the original code. */
    return copy(out, value);
}
static Variant lec_values[3][8192];
static u32 lec_descriptors[3][6];
static int lec_last;
static void lec_redimension(u32 flags, u32 size, u32 **out, u32 type,
                           u32 dimensions, int upper, int lower) {
    int slot = out == (u32 **)0x1188640 ? 0 : out == (u32 **)0x1188644 ? 1 : out == (u32 **)0x1188648 ? 2 : -1;
    if (slot < 0 || flags != 2176 || size != 16 || type != 12 || dimensions != 1 || lower != 0 || upper < 0 || upper >= 8192) fail(95);
    lec_last = upper;
    u32 *d = lec_descriptors[slot];
    d[0] = 1; d[1] = 16; d[3] = (u32)lec_values[slot]; d[4] = upper + 1; d[5] = 0; *out = d;
}
static int STD lec_integer(Variant *v) {
    double n = number(v);
    if (n < 0 || n >= 8192 || n != (int)n) fail(92);
    return (int)n;
}
static void profile_setup(Request *request) {
    static u16 labels[10][4] = {{'C','o','n',0},{'E','x','p',0},{'P','a','r',0},
        {'B','e','s',0},{'H','y','p',0},{'O','b','l',0},{'R','a','d',0},{'S','p','h',0},{'T','r','a',0},{'L','e','c',0}};
    int kind = request->input[0];
    if (kind < 0 || kind > 9 || kind != request->input[0]) fail(95);
    profile_label = labels[kind];
    profile_controls[6] = request->input[3];
    profile_controls[7] = request->input[5];
    profile_controls[11] = request->input[4];
    profile_form[0] = (u32)profile_form_vtable;
    profile_collection[0] = (u32)profile_collection_vtable;
    profile_control[0] = (u32)profile_control_vtable;
    profile_form_vtable[820/4] = (u32)profile_texts;
    profile_form_vtable[840/4] = (u32)profile_captions;
    profile_collection_vtable[64/4] = (u32)profile_item;
    profile_control_vtable[160/4] = profile_control_vtable[80/4] = (u32)profile_get;
    *(void **)0x11890b4 = profile_form;
    put((Variant *)0x11879bc, request->input[1]);
    put((Variant *)0x11879cc, request->input[2]);
    put((Variant *)0x11874f0, request->input[3]);
    put((Variant *)0x1187330, request->input[4]);
    put((Variant *)0x1187024, request->input[6]);
    install(0x401248, profile_power); install(0x401278, profile_duplicate);
    install(0x401090, profile_format);
    install(0x4010e4, profile_object); install(0x4012a8, profile_string_move);
    install(0x401214, profile_parse); install(0x401144, profile_string_compare);
    install(0x401060, release_list); install(0x4012ec, release);
    install(0x401170, profile_redimension); install(0x4011c4, to_double);
}
static float STD profile_float(Variant *v) { return number(v); }
static int STD profile_line7(u32 a, u32 b, u32 c, u32 d, u32 e, u32 f, u32 g) { return 0; }
static int STD profile_line5(u32 a, u32 b, u32 c, u32 d, u32 e) { return 0; }
static Variant *FAST profile_copy(Variant *out, Variant *source) {
    if ((source->type & 0xfff) == 8) { *out = *source; return out; }
    return copy(out, source);
}
static short STD profile_equal(Variant *right, Variant *left) {
    if ((right->type & 0xfff) == 8 && (left->type & 0xfff) == 8)
        return profile_string_compare(right->value.p, left->value.p) == 0 ? -1 : 0;
    if ((right->type & 0xfff) == 8 || (left->type & 0xfff) == 8) return 0;
    return equal(right, left);
}
static Variant *STD profile_volume_round(Variant *out, Variant *value, int digits) {
    if (digits == 0) {
        double x = number(value), rounded;
        __asm__ volatile("fldl %1; frndint; fstpl %0" : "=m"(rounded) : "m"(x) : "st");
        return put(out, rounded);
    }
    if (digits != 3) fail(95);
    return copy(out, value); /* Capture unrounded litres; VB display rounding is not emulated. */
}

static Variant acoustic_values[5][2049];
static u32 acoustic_descriptors[5][6];
static int acoustic_slots;
static void acoustic_redimension(u32 flags, u32 size, u32 **out, u32 type,
                                 u32 dimensions, int upper, int lower) {
    if (flags != 2176 || size != 16 || type != 12 || dimensions != 1 || lower != 0 || upper < 0 || upper > 2048 || acoustic_slots >= 5) fail(95);
    int slot = acoustic_slots++;
    u32 *d = acoustic_descriptors[slot];
    d[0] = 1; d[1] = 16; d[3] = (u32)acoustic_values[slot]; d[4] = upper + 1; d[5] = 0; *out = d;
}
static void STD acoustic_destruct(u32 flags, void **descriptor) {
    if (flags != 0 || *descriptor != acoustic_descriptors[4]) fail(95);
}
static int STD acoustic_integer(Variant *v) {
    double n = number(v), rounded;
    __asm__ volatile("fldl %1; frndint; fstpl %0" : "=m"(rounded) : "m"(n) : "st");
    if (rounded < 0 || rounded > 2048) fail(92);
    return (int)rounded;
}
static Variant *STD acoustic_left(Variant *out, Variant *source, int count) {
    if (source->type != 9 || source->value.p != profile_control || count != 3) fail(95);
    return put(out, profile_controls[0]);
}

/* Native Tal storage is sign*(100-abs(UI percent)); zero denotes full filling. */
static Variant filling_values[4][8];
static unsigned char filling_object[2900];
static u16 *filling_labels[8];
static void filling_setup(Request *request, Variant *inputs, Variant *outputs) {
    static u16 labels[3][4] = {{'C','o','n',0},{'E','x','p',0},{'P','a','r',0}};
    int kind = request->input[0];
    if (kind < 0 || kind > 2 || kind != request->input[0]) fail(95);
    filling_labels[2] = labels[kind];
    *(u16 ***)(filling_object + 320) = filling_labels;
    static Variant original_lengths[8];
    copy(&original_lengths[2], &inputs[3]);
    *(Variant **)(filling_object + 2824) = original_lengths;
    u32 addresses[4] = {0x1188950, 0x1188934, 0x11888cc, 0x11888e8};
    for (int n = 0; n < 4; ++n) *(Variant **)addresses[n] = filling_values[n];
    copy(&filling_values[0][2], &inputs[4]);
    install(0x401144, profile_string_compare); install(0x4012ec, release);
    install(0x40122c, profile_string_move);
    install(0x401238, release_list); install(0x4011c8, profile_volume_round);
    Variant index = {0}; put(&index, 2);
    typedef void (STD *Fn)(void *, Variant *, Variant *, Variant *, Variant *, Variant *);
    ((Fn)0xdf99b0)(filling_object, &inputs[1], &inputs[2], &inputs[3], &index, &outputs[3]);
}
static void finish_filled_path(void) {
    Request *request = (Request *)0x30010000;
    Variant inputs[12] = {0}, outputs[8] = {0}, index = {0}, label = {0}, zero = {0};
    for (int i = 0; i < 12; ++i) put(&inputs[i], request->input[i]);
    filling_setup(request, inputs, outputs);
    install(0x401150, profile_equal);
    *(void **)0x11888b0 = segment_loss_enabled;
    segment_loss_enabled[2] = request->input[6] != 0 && request->input[4] != 100 && request->input[4] != -100 ? 0xffff : 0;
    put(&index, 2); put(&zero, 0);
    label.type = 8; label.value.p = filling_labels[2];
    copy((Variant *)0x118783c, &inputs[7]); copy((Variant *)0x1187bc0, &inputs[8]);
    typedef void (STD *Load)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
    ((Load)0x1165f30)(&zero, &zero, &inputs[2], &inputs[1], &inputs[3], &label, &index);
    double *result = (double *)0x30010080;
    result[0] = number((Variant *)0x118783c); result[1] = number((Variant *)0x1187bc0);
    typedef void (STD *Forward)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
    ((Forward)0x11667f0)(&inputs[1], &inputs[2], &inputs[3], &label,
                       &inputs[9], &inputs[10], &inputs[11], &zero, &index);
    result[2] = number(&inputs[9]); result[3] = number(&inputs[10]);
    result[4] = number(&inputs[11]); result[5] = number(&zero);
    for (int n = 0; n < 3; ++n) result[6+n] = number(&filling_values[n+1][2]);
    result[9] = number(&outputs[3]);
    fail(0);
}

static void *STD sampled_array_lock(void **out, void *array) {
    int found = 0;
    for (int i = 0; i < 4; ++i) if (array == acoustic_descriptors[i]) found = 1;
    if (!found) fail(95);
    *out = array;
    return array;
}
static void STD sampled_array_unlock(void *array) { (void)array; }
static Variant *STD sampled_round(Variant *out, Variant *value, int digits) {
    if (digits != 12) fail(92);
    double scaled = number(value) * 1e12, rounded;
    __asm__ volatile("fldl %1; frndint; fstpl %0" : "=m"(rounded) : "m"(scaled) : "st");
    return put(out, rounded / 1e12);
}

/* Bounded integer Tal entry -> real frmSpeaker preparation caller -> normal horn. */
static unsigned char serial_object[7000];
static u32 serial_vtable[1000];
static u16 serial_strings[8][8], serial_prefix[3];
static unsigned serial_string_slot;
static u16 *serial_labels[8];
static Variant serial_lengths[8], serial_resistivities[8], serial_arrays[4][8];
static Variant serial_constructor_values[2][5];
static int serial_constructed;
static void serial_prepare_and_load(void);
static void serial_finish_load(void);
static double serial_string_number(u16 *text) {
    int sign_value = 1, value = 0, count = 0;
    if (*text == '-') { sign_value = -1; ++text; }
    while (*text >= '0' && *text <= '9' && count < 3) {
        value = 10 * value + *text++ - '0'; ++count;
    }
    if (*text || !count || value > 100) fail(95);
    return sign_value * value;
}
static u16 *serial_string(double value) {
    if (value < -100 || value > 100 || value != (int)value || serial_string_slot >= 8) fail(95);
    u16 *out = serial_strings[serial_string_slot++];
    int n = (int)value, at = 0;
    if (n < 0) { out[at++] = '-'; n = -n; }
    if (n >= 100) out[at++] = '1';
    if (n >= 10) out[at++] = '0' + n / 10 % 10;
    out[at++] = '0' + n % 10; out[at] = 0;
    return out;
}
static void *FAST serial_string_copy(void **out, void *text) {
    *out = text;
    if (out == (void **)(serial_object + 632) && !*(u16 *)text && serial_arrays[0][1].type) {
        serial_prepare_and_load();
    }
    return text;
}
static void *FAST serial_string_move_variant(Variant *value) {
    return value->type == 8 ? value->value.p : serial_string(number(value));
}
static double STD serial_parse(void *text) { return serial_string_number(text); }
static void *STD serial_string_i2(int value) { return serial_string(value); }
static void *STD serial_string_r8(double value) { return serial_string(value); }
static short STD serial_numeric(Variant *value) { (void)number(value); return -1; }
static Variant *STD serial_round(Variant *out, Variant *value, int digits) {
    if (digits != 0 && digits != 3) fail(95);
    return put(out, number(value)); /* Integer input; volume display formatting is outside this fixture. */
}
static Variant *STD serial_left(Variant *out, Variant *value, int count) {
    if (value->type != 0x4008 || count != 2) fail(95);
    u16 *source = *(u16 **)value->value.p;
    serial_prefix[0] = source[0]; serial_prefix[1] = source[0] ? source[1] : 0;
    serial_prefix[2] = 0; out->type = 8; out->value.p = serial_prefix; return out;
}
static int STD serial_reference(void *self) { return 0; }
static void STD serial_constructor(void *descriptor, void *template_data, u32 type) {
    if (template_data == (void *)0x485970 && type == 12) {
        array_construct(descriptor, template_data, type);
        return;
    }
    if (template_data != (void *)0x485b40 || type != 12 || serial_constructed >= 2) fail(95);
    *(Variant **)((char *)descriptor + 12) = serial_constructor_values[serial_constructed++];
}
static void STD serial_split(void *object, Variant *first, Variant *second, Variant *length,
                             Variant *index, Variant *volume) {
    int n = number(index);
    if (n == 2) serial_finish_load();
    if (n != 1 || object != serial_object) fail(95);
    typedef void (STD *Fn)(void *, Variant *, Variant *, Variant *, Variant *, Variant *);
    ((Fn)0xdf99b0)(object, first, second, length, index, volume);
}
static void serial_prepare_and_load(void) {
    Request *request = (Request *)0x30010000;
    /* Static caller guard0xDA86D0: nonzero Fr and abs(nativeTal)!=100. */
    double tal = number(&serial_arrays[0][1]);
    segment_loss_enabled[0] = segment_loss_enabled[1] = request->input[6] > 0 && tal != 100 && tal != -100 ? 0xffff : 0;
    *(void **)0x11888b0 = segment_loss_enabled;
    install(0x40114c, serial_constructor); install(0x4011c8, serial_round);
    typedef void (STD *Fn)(void *);
    ((Fn)0xe761c0)(serial_object);
    fail(99);
}
static Variant *STD serial_compare_not_equal(Variant *out, Variant *right, Variant *left) {
    return put(out, number(left) != number(right) ? -1 : 0);
}
static void serial_finish_load(void) {
    Request *request = (Request *)0x30010000;
    install(0x401150, profile_equal); install(0x401248, profile_power);
    install(0x401080, serial_compare_not_equal);
    put((Variant *)0x1187320, request->input[5]);
    put((Variant *)0x1187024, 34400); put((Variant *)0x1187044, .001205); put((Variant *)0x1187054, 1.205);
    *(u16 *)(serial_object + 210) = *(u16 *)(serial_object + 228) = 0xffff;
    put((Variant *)(serial_object + 600), request->input[2]);
    put((Variant *)(serial_object + 1632), 2); put((Variant *)(serial_object + 1648), 2);
    typedef void (STD *Load)(void *, short *);
    short frequency_index = 1;
    ((Load)0xdd2f30)(serial_object, &frequency_index);
    double *result = (double *)0x30010080;
    result[0] = number(&serial_arrays[0][1]);
    result[1] = number(&serial_arrays[1][1]);
    result[2] = number(&serial_arrays[2][1]); result[3] = number(&serial_arrays[3][1]);
    result[4] = number((Variant *)0x118783c); result[5] = number((Variant *)0x1187bc0);
    Variant s1 = {0}, s2 = {0}, length = {0}, label = {0}, index = {0};
    Variant qr = {0}, qi = {0}, pr = {0}, pi = {0};
    put(&s1, request->input[1]); put(&s2, request->input[2]); put(&length, request->input[3]);
    label.type = 8; label.value.p = serial_labels[1]; put(&index, 1);
    put(&qr, 1); put(&qi, 0); put(&pr, result[4]); put(&pi, result[5]);
    typedef void (STD *Forward)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
    ((Forward)0x11667f0)(&s1, &s2, &length, &label, &qr, &qi, &pr, &pi, &index);
    result[6] = number(&qr); result[7] = number(&qi); result[8] = number(&pr); result[9] = number(&pi);
    fail(0);
}
static void serial_filling_entry(Request *request) {
    static u16 labels[3][4] = {{'C','o','n',0},{'E','x','p',0},{'P','a','r',0}};
    static u16 bypass[3][4] = {{'L','2','3',0},{'L','3','4',0},{'L','4','5',0}};
    int kind = request->input[0];
    if (kind < 0 || kind > 2 || kind != request->input[0]) fail(95);
    serial_numeric_mode = 1;
    *(void **)serial_object = serial_vtable;
    serial_vtable[1] = (u32)serial_reference; serial_vtable[3504/4] = (u32)serial_split;
    *(void **)(serial_object + 632) = serial_string(request->input[4]);
    serial_labels[1] = labels[kind];
    for (int n = 2; n <= 4; ++n) serial_labels[n] = bypass[n-2];
    *(void **)(serial_object + 320) = serial_labels;
    *(double *)(serial_object + 1424) = request->input[1];
    *(double *)(serial_object + 1432) = request->input[2];
    *(double *)(serial_object + 1568) = request->input[3];
    put(&serial_lengths[1], request->input[3]); put(&serial_resistivities[1], request->input[6]);
    *(Variant **)(serial_object + 2824) = serial_lengths;
    *(Variant **)(serial_object + 1952) = serial_resistivities;
    u32 addresses[4] = {0x1188950,0x1188934,0x11888cc,0x11888e8};
    for (int n = 0; n < 4; ++n) *(Variant **)addresses[n] = serial_arrays[n];
    install(0x40122c, serial_string_copy); install(0x4012a8, profile_string_move);
    install(0x401038, serial_string_move_variant); install(0x401188, serial_string_r8);
    install(0x401008, serial_string_i2); install(0x401214, serial_parse);
    install(0x401160, serial_numeric); install(0x40129c, serial_left);
    install(0x401150, profile_equal); install(0x4011c8, serial_round);
    install(0x401144, profile_string_compare); install(0x4012ec, release);
    install(0x401238, release_list);
    short selected = 1, key = 13;
    typedef void (STD *Entry)(void *, short *, short *);
    ((Entry)0xd7b130)(serial_object, &selected, &key);
    fail(99);
}

/* frmCalcDriver numeric boundaries: supplied scientific Cms, no VB rounding. */
static unsigned char conversion_object[512];
static Variant conversion_inputs[9], conversion_outputs[9], conversion_saved[9];
static double conversion_raw_cms, conversion_qes;
static int conversion_mass_rounds, conversion_quality_rounds, conversion_formats;
static void conversion_capture_forward(void) {
    double *result = (double *)0x30010080;
    result[0] = conversion_raw_cms;
    result[1] = number((Variant *)(conversion_object + 72));
    result[2] = number((Variant *)(conversion_object + 112));
    result[3] = number((Variant *)(conversion_object + 52));
    result[4] = number((Variant *)(conversion_object + 200));
    result[5] = conversion_formats;
    fail(0);
}
static Variant *STD conversion_round(Variant *out, Variant *value, int digits) {
    Request *request = (Request *)0x30010000;
    double numeric = number(value);
    if (digits != 2 && digits != 3) fail(95);
    if (numeric < 0 || numeric > 99999) fail(95);
    if (request->operation == 111 && value == (Variant *)(conversion_object + 112)) {
        if (++conversion_mass_rounds == 3) conversion_capture_forward();
    }
    if (request->operation == 112 && digits == 3) {
        if (++conversion_quality_rounds == 1) conversion_qes = numeric;
        else if (conversion_quality_rounds == 2) {
            double *result = (double *)0x30010080;
            result[0] = number((Variant *)(conversion_object + 92));
            result[1] = number((Variant *)(conversion_object + 232));
            result[2] = conversion_qes; result[3] = numeric;
            fail(0); /* Stop before rounded Qms or dependent Qts is stored. */
        } else fail(95);
    }
    /* Only separated validation bounds or independent later expressions run. */
    if (request->operation == 111 && numeric < .02) fail(95);
    return put(out, numeric);
}
static Variant *FAST conversion_duplicate(Variant *out, Variant *value) {
    if (value->type != 8) fail(95);
    *out = *value;
    return out;
}
static Variant *STD conversion_format(Variant *out, Variant *value, Variant *format,
                                      int first_day, int first_week) {
    static const u16 expected[] = {'0','.','0','0','E','+','0','0',0};
    if (value != (Variant *)(conversion_object + 72) || format->type != 8 ||
        first_day != 1 || first_week != 1 || conversion_formats >= 2) fail(95);
    const u16 *actual = format->value.p;
    for (int i = 0; i < 9; ++i) if (actual[i] != expected[i]) fail(95);
    if (conversion_formats++ == 0) conversion_raw_cms = number(value);
    Request *request = (Request *)0x30010000;
    return put(out, request->input[6]); /* Explicit prepared Cms, not guessed formatting. */
}
static void STD conversion_on_error(int mode) { if (mode != 1) fail(95); }
static void STD conversion_error(int code) { fail(98); }
static double STD conversion_power(double base, double exponent) {
    if (base != 10) fail(95);
    if (exponent == 6) return 1e6;
    if (exponent == -3) return 1e-3;
    if (exponent == -4) return 1e-4;
    return power(base, exponent);
}
static void conversion_entry(Request *request) {
    *(Variant **)(conversion_object + 268) = conversion_outputs;
    *(Variant **)(conversion_object + 324) = conversion_saved;
    *(Variant **)(conversion_object + 352) = conversion_inputs;
    *(Variant **)(conversion_object + 408) = conversion_saved;
    if (request->operation == 111) {
        for (int i = 0; i < 6; ++i) put(&conversion_inputs[i], request->input[i]);
    } else {
        for (int i = 0; i < 6; ++i) put(&conversion_outputs[i], request->input[i]);
    }
    double speed = request->input[request->operation == 111 ? 7 : 6];
    double density = request->input[request->operation == 111 ? 8 : 7];
    put((Variant *)0x1187024, speed); put((Variant *)0x1187034, speed / 100);
    put((Variant *)0x1187044, density); put((Variant *)0x1187054, density * 1000);
    install(0x4010e0, conversion_on_error); install(0x401088, conversion_error);
    install(0x401278, conversion_duplicate); install(0x401090, conversion_format);
    install(0x4011c8, conversion_round);
    install(0x401248, conversion_power);
    struve_fixture = 1;
    typedef void (STD *Fn)(void *);
    ((Fn)(request->operation == 111 ? 0x5cfda0 : 0x5d1130))(conversion_object);
    fail(99);
}
