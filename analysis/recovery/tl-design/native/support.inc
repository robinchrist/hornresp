/* Isolated x86 execution of original Hornresp routines with numeric VB6 stubs.
 * No Windows startup, UI, exception handling, or general Variant emulation. */
typedef unsigned int u32;
typedef unsigned short u16;
typedef struct { u16 type, reserved[3]; union { double d; int i; short s; void *p; } value; } Variant;
typedef struct { u32 operation; double input[12]; } Request;
#define FAST __attribute__((fastcall))
#define STD __attribute__((stdcall))
static int serial_numeric_mode;
static double serial_string_number(u16 *text);

static __attribute__((noreturn)) void fail(int code) {
    *(int *)0x300100d0 = code;
    if (!*(u32 *)0x300100d4) *(u32 *)0x300100d4 = (u32)__builtin_return_address(0);
    __asm__ volatile("ljmp *0x300100d8");
    __builtin_unreachable();
}
static double number(Variant *v) {
    if (v->type == 0x400c) return number(v->value.p);
    if (serial_numeric_mode && v->type == 0x4005) return *(double *)v->value.p;
    if (serial_numeric_mode && v->type == 0x4008) return serial_string_number(*(u16 **)v->value.p);
    if (serial_numeric_mode && (v->type & 0xfff) == 8) return serial_string_number(v->value.p);
    if (v->type == 0x4003) return *(int *)v->value.p;
    switch (v->type & 0xfff) {
        case 0: return 0;
        case 2: case 11: return v->value.s;
        case 3: return v->value.i;
        case 5: return v->value.d;
        default: fail(90);
    }
}
static Variant *put(Variant *v, double d) {
    v->type = 5; v->reserved[0] = v->reserved[1] = v->reserved[2] = 0;
    v->value.d = d;
    return v;
}
static Variant *FAST unwrap(Variant *scratch, Variant *v) {
    if (serial_numeric_mode && v->type == 0x4005) return put(scratch, *(double *)v->value.p);
    if (serial_numeric_mode && v->type == 0x4008) {
        scratch->type = 8; scratch->value.p = *(u16 **)v->value.p; return scratch;
    }
    return v->type == 0x400c ? v->value.p : v;
}
static Variant *FAST copy(Variant *out, Variant *v) { return put(out, number(v)); }
static void FAST release(Variant *v) { (void)v; }
static void release_list(int count, ...) { (void)count; }
static double STD to_double(Variant *v) { return number(v); }
static int directivity_fixture;
static int gamma_fixture;
static int bessel_sequence_fixture;
static int linkwitz_design_fixture;
static int STD to_int(Variant *v) {
    double x = number(v);
    if (x < 0 || x > (bessel_sequence_fixture ? 512 : directivity_fixture ? 180 : gamma_fixture ? 170 : 12) || x != (int)x) fail(92);
    return (int)x; /* shortcut: fixture index and Bessel loop counts only; extend for other callers. */
}
static Variant *STD multiply(Variant *out, Variant *right, Variant *left) { return put(out, number(left) * number(right)); }
static Variant *STD add(Variant *out, Variant *right, Variant *left) { return put(out, number(left) + number(right)); }
static Variant *STD subtract(Variant *out, Variant *right, Variant *left) { return put(out, number(left) - number(right)); }
static Variant *STD divide(Variant *out, Variant *right, Variant *left) {
    double r = number(right);
    if (r == 0) fail(93);
    return put(out, number(left) / r);
}
static Variant *STD negate(Variant *out, Variant *v) { return put(out, -number(v)); }
static Variant *STD absolute(Variant *out, Variant *v) { double x = number(v); return put(out, x < 0 ? -x : x); }
static Variant *STD integer_floor(Variant *out, Variant *v) {
    double x = number(v), result;
    u16 saved, downward;
    __asm__ volatile("fnstcw %0" : "=m"(saved));
    downward = (saved & ~0xc00) | 0x400;
    __asm__ volatile("fldcw %1; fldl %2; frndint; fstpl %0; fldcw %3"
                     : "=m"(result) : "m"(downward), "m"(x), "m"(saved) : "st");
    return put(out, result);
}
static int struve_fixture;
static int STD search_loop_init(Variant *counter, Variant *limit, Variant *step,
                               Variant *start, Variant *end, Variant *increment) {
    /* shortcut: traced recurrence/Struve integer loops only; reject other loops. */
    double upper = number(end);
    if (bessel_sequence_fixture) {
        double first = number(start), stride = number(increment);
        if (first < -1 || first > 512 || upper < -1 || upper > 512 ||
            first != (int)first || upper != (int)upper || (stride != 1 && stride != -1)) fail(96);
        copy(counter, start); copy(limit, end); copy(step, increment);
        return (stride > 0 ? first <= upper : first >= upper) ? -1 : 0;
    }
    if (number(start) != 1 || number(increment) != 1) fail(96);
    if (struve_fixture ? (upper < 1 || upper > 60 || upper != (int)upper) : upper != 20) fail(96);
    copy(counter, start); copy(limit, end); copy(step, increment);
    return -1;
}
static int STD search_loop_next(Variant *counter, Variant *limit, Variant *step) {
    put(counter, number(counter) + number(step));
    return (number(step) > 0 ? number(counter) <= number(limit) : number(counter) >= number(limit)) ? -1 : 0;
}
static short STD equal(Variant *right, Variant *left) { return number(left) == number(right) ? -1 : 0; }
static short STD not_equal(Variant *right, Variant *left) { return number(left) != number(right) ? -1 : 0; }
static short STD less(Variant *right, Variant *left) { return number(left) < number(right) ? -1 : 0; }
static short STD greater(Variant *right, Variant *left) { return number(left) > number(right) ? -1 : 0; }
static short STD less_equal(Variant *right, Variant *left) { return number(left) <= number(right) ? -1 : 0; }
static short STD greater_equal(Variant *right, Variant *left) { return number(left) >= number(right) ? -1 : 0; }
static short STD sign(double value) { return (value > 0) - (value < 0); }
static Variant *STD compare_equal(Variant *out, Variant *right, Variant *left) { return put(out, equal(right, left)); }
static Variant *STD compare_less(Variant *out, Variant *right, Variant *left) { return put(out, less(right, left)); }
static Variant *STD compare_greater(Variant *out, Variant *right, Variant *left) { return put(out, greater(right, left)); }
static Variant *STD compare_less_equal(Variant *out, Variant *right, Variant *left) { return put(out, less_equal(right, left)); }
static Variant *STD compare_greater_equal(Variant *out, Variant *right, Variant *left) { return put(out, greater_equal(right, left)); }
static Variant *STD boolean_and(Variant *out, Variant *right, Variant *left) {
    double l = number(left), r = number(right);
    if ((l != 0 && l != -1) || (r != 0 && r != -1)) fail(90);
    return put(out, (int)l & (int)r);
}
static Variant *STD boolean_or(Variant *out, Variant *right, Variant *left) {
    double l = number(left), r = number(right);
    if ((l != 0 && l != -1) || (r != 0 && r != -1)) fail(90);
    return put(out, (int)l | (int)r);
}
static short STD boolean_value(Variant *v) { return number(v) != 0 ? -1 : 0; }
static double STD power(double base, double exponent) {
    /* This helper is used only for the observed zero-component replacement. */
    if (base == 10 && exponent == -99) return 1e-99;
    if (base == 10 && exponent == -15) return 1e-15;
    if (base == 10 && exponent == -12) return 1e-12;
    if (base == 10 && exponent == 300 && gamma_fixture) return 1e300;
    if (base == 10 && exponent == -100 && bessel_sequence_fixture) return 1e-100;
    if (base == 10 && exponent == -6 && linkwitz_design_fixture) return 1e-6;
    fail(94);
}
static Variant *STD rounded_fixture(Variant *out, Variant *value, int digits) {
    double x = number(value);
    /* Only exact binary inputs unchanged by the two observed decimal rounds. */
    if (!linkwitz_design_fixture || (digits != 1 && digits != 2) || x < 0 || x > 1000 ||
        (digits == 1 ? x * 2 != (int)(x * 2) : x * 4 != (int)(x * 4))) fail(92);
    return copy(out, value);
}
static Variant *STD variant_power(Variant *out, Variant *right, Variant *left) {
    double base = number(left), exponent = number(right), result;
    if (exponent == 2) return put(out, base * base);
    if (base <= 0) fail(94); /* shortcut: only positive bases beyond squares; extend when a traced caller needs more. */
    __asm__ volatile("fldl %1; fldl %2; fyl2x; fld %%st(0); frndint; fxch %%st(1);"
                     "fsub %%st(1), %%st; f2xm1; fld1; faddp; fscale; fstp %%st(1); fstpl %0"
                     : "=m"(result) : "m"(exponent), "m"(base) : "st");
    return put(out, result);
}
static void missing(void) { *(u32 *)0x300100d4 = (u32)__builtin_return_address(0); fail(91); }
static void install(u32 addr, void *function) { *(void **)addr = function; }
static Variant wave_real[8], wave_imag[8], impedance_real[8], impedance_imag[8];
static unsigned char loss_object[3000];
static Variant material_values[8];
static int loss_capture_index = 2;
static u16 segment_loss_enabled[8];
static Variant coefficient_arrays[4][13];
static Variant biquad_coefficients[6][7];
static Variant equalizer_settings[28], equalizer_values[2][7];
static int equalizer_fixture;
static int coefficient_fixture;
static Variant coefficient_work[9][7], coefficient_mode[5], coefficient_selection[3];
static void *FAST coefficient_caption(void **out, void *source) {
    /* shortcut: immutable classification caption only; no general BSTR copying. */
    if (!coefficient_fixture || out != (void **)0x11889f4) fail(95);
    *out = source;
    return source;
}
static Variant polar_pattern[181];
static Variant gamma_coefficients[27];
static Variant sequence_values[2][64];
static u32 sequence_descriptors[2][6];
static Variant *sequence_element(Variant *array, int dimensions, Variant *index) {
    if (!bessel_sequence_fixture || dimensions != 1 || array->type != 0x600c) fail(95);
    u32 *descriptor = *(u32 **)array->value.p;
    if (descriptor != sequence_descriptors[0] && descriptor != sequence_descriptors[1]) fail(95);
    double n = number(index);
    if (n < 0 || n >= 64 || n != (int)n) fail(95);
    return (Variant *)descriptor[3] + (int)n;
}
static Variant *index_store(Variant *array, int dimensions, Variant value, Variant index) {
    copy(sequence_element(array, dimensions, &index), &value);
    return array;
}
static Variant *index_load(Variant *out, Variant *array, int dimensions, Variant index) {
    return copy(out, sequence_element(array, dimensions, &index));
}
static int redimensioned_arrays;
static void redimension(u32 flags, u32 element_size, u32 **out, u32 type,
                        u32 dimensions, int upper, int lower) {
    if (!bessel_sequence_fixture || flags != 2176 || element_size != 16 ||
        type != 12 || dimensions != 1 || lower != 0 || upper < 1 || upper >= 64 ||
        redimensioned_arrays >= 2) fail(95);
    int slot = redimensioned_arrays++;
    u32 *d = sequence_descriptors[slot];
    d[0] = 1; d[1] = 16; d[3] = (u32)sequence_values[slot]; d[4] = upper + 1;
    *out = d;
}
static int active_arrays;
static void STD array_construct(void *descriptor, void *template_data, u32 type) {
    if (coefficient_fixture && template_data == (void *)0x457450 && type == 12 && active_arrays < 9) {
        *(Variant **)((char *)descriptor + 12) = coefficient_work[active_arrays++];
        return;
    }
    if (equalizer_fixture && template_data == (void *)0x457450 && type == 12 && active_arrays < 2) {
        *(Variant **)((char *)descriptor + 12) = equalizer_values[active_arrays++];
        return;
    }
    if (gamma_fixture && template_data == (void *)0x4997fc && type == 12 && active_arrays == 0) {
        ++active_arrays;
        *(Variant **)((char *)descriptor + 12) = gamma_coefficients;
        return;
    }
    if (template_data == (void *)0x485a70 && type == 12) return; /* Unused arrays before the prefix stop. */
    if (template_data != (void *)0x485970 || type != 12 || active_arrays >= 4) fail(95);
    /* shortcut: fixed Bessel coefficient arrays only; no general SAFEARRAY emulation. */
    Variant *data = coefficient_arrays[active_arrays++];
    for (int i = 0; i < 13; ++i) put(&data[i], 0);
    *(Variant **)((char *)descriptor + 12) = data;
}
static void STD array_destruct(u32 flags, void **descriptor) {
    if (bessel_sequence_fixture && flags == 0 &&
        (*descriptor == sequence_descriptors[0] || *descriptor == sequence_descriptors[1])) {
        *descriptor = 0;
        return;
    }
    if (flags != 0 || !*descriptor || active_arrays <= 0) fail(95);
    --active_arrays;
}
static void finish_filled_path(void);
static void finish_loss_prefix(void) {
    if (((Request *)0x30010000)->operation == 108) finish_filled_path();
    double *result = (double *)0x30010080;
    result[0] = number(wave_real + loss_capture_index); result[1] = number(wave_imag + loss_capture_index);
    result[2] = number(impedance_real + loss_capture_index); result[3] = number(impedance_imag + loss_capture_index);
    fail(0);
}

static void setup(void) {
    for (u32 a = 0x401000; a < 0x4012f8; a += 4) install(a, missing);
    install(0x401020, unwrap); install(0x401018, copy);
    install(0x401120, copy); install(0x4010a8, copy); install(0x40128c, copy);
    install(0x401024, release); install(0x401048, release_list);
    install(0x40124c, to_double); install(0x401260, to_int);
    install(0x4011a0, multiply); install(0x401270, add);
    install(0x401004, subtract); install(0x4011c0, divide);
    install(0x4012c0, negate); install(0x401150, equal); install(0x401248, power);
    install(0x401064, sign);
    install(0x4010d0, variant_power);
    install(0x40110c, less); install(0x401000, greater);
    install(0x4010b4, less_equal); install(0x401290, greater_equal);
    install(0x40114c, array_construct); install(0x4010bc, array_destruct);
    install(0x40113c, absolute);
    install(0x401220, integer_floor);
    install(0x4010cc, search_loop_init); install(0x4012d8, search_loop_next);
    install(0x401264, compare_equal); install(0x401198, boolean_and); install(0x401108, boolean_value);
    install(0x40116c, boolean_or);
    install(0x40123c, compare_less);
    install(0x40111c, compare_greater);
    install(0x4011c8, rounded_fixture);
    install(0x40122c, coefficient_caption);
    install(0x4010b8, compare_greater_equal); install(0x4011d8, compare_less_equal);
    install(0x40125c, not_equal);
    install(0x401054, index_store); install(0x4010f4, index_load);
    install(0x401184, redimension);
    install(0x4012f8, finish_loss_prefix);
    *(u32 *)0x1187000 = 0; /* Select the native x87 division path. */
    *(double *)0x1187760 = 3.141592653589793; /* Original initialization: 4*atan(1). */
    *(Variant **)0x11874c8 = wave_real; *(Variant **)0x11874e4 = wave_imag;
    *(Variant **)0x1187c30 = impedance_real; *(Variant **)0x1187c4c = impedance_imag;
}

