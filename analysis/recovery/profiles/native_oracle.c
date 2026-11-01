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

#include "fixture.inc"

void run(void) {
    setup();
    Request request = *(Request *)0x30010000;
    Variant inputs[12] = {0}, outputs[8] = {0}, index = {0};
    double result[10] = {0};
    for (int i = 0; i < 12; ++i) put(&inputs[i], request.input[i]);
    put(&index, 0);
    if (request.operation <= 1) {
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *);
        Fn fn = (Fn)(request.operation == 0 ? 0x1116af0 : 0x1117010);
        fn(&inputs[0], &inputs[1], &outputs[0], &outputs[1]);
    } else if (request.operation <= 3) {
        typedef Variant *(STD *Fn)(Variant *, Variant *);
        Fn fn = (Fn)(request.operation == 2 ? 0x111b240 : 0x111b370);
        fn(&outputs[0], &inputs[0]);
    } else if (request.operation == 4) {
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
        copy(wave_real, &inputs[2]); copy(wave_imag, &inputs[3]);
        copy(impedance_real, &inputs[4]); copy(impedance_imag, &inputs[5]);
        ((Fn)0x1110ea0)(&inputs[0], &inputs[1], &outputs[0], &outputs[1], &outputs[2], &outputs[3], &outputs[4], &outputs[5], &outputs[6], &outputs[7], &index);
    } else if (request.operation <= 8) {
        typedef Variant *(STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *);
        u32 entries[] = {0x1134280, 0x1134390, 0x11344a0, 0x1134720};
        ((Fn)entries[request.operation - 5])(&outputs[0], &inputs[0], &inputs[1], &inputs[2], &inputs[3]);
    } else if (request.operation == 9 || request.operation == 11 || request.operation == 16) {
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
        copy(wave_real, &inputs[3]); copy(wave_imag, &inputs[4]);
        copy(impedance_real, &inputs[5]); copy(impedance_imag, &inputs[6]);
        Fn fn = (Fn)(request.operation == 9 ? 0x11116a0 : request.operation == 11 ? 0x110f950 : 0x1112b30);
        fn(&inputs[0], &inputs[1], &inputs[2], &outputs[0], &outputs[1], &outputs[2], &outputs[3], &outputs[4], &outputs[5], &outputs[6], &outputs[7], &index);
    } else if (request.operation == 10) {
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *);
        ((Fn)0x11171d0)(&inputs[0], &inputs[1], &outputs[0], &outputs[1]);
    } else if (request.operation == 12) {
        typedef Variant *(STD *Fn)(Variant *, Variant *, Variant *);
        ((Fn)0x11169b0)(&outputs[0], &inputs[0], &inputs[1]);
    } else if (request.operation == 13) {
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *);
        ((Fn)0x1116cb0)(&inputs[0], &inputs[1], &outputs[0], &outputs[1]);
    } else if (request.operation == 14) {
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *);
        ((Fn)0x1116e00)(&inputs[0], &inputs[1], &inputs[2], &outputs[0], &outputs[1]);
    } else if (request.operation == 15) {
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
        ((Fn)0x1117470)(&inputs[0], &inputs[1], &outputs[0], &outputs[1], &outputs[2], &outputs[3], &outputs[4], &outputs[5], &outputs[6], &outputs[7]);
    } else if (request.operation >= 17 && request.operation <= 22) {
        copy(wave_real, &inputs[3]); copy(wave_imag, &inputs[4]);
        copy(impedance_real, &inputs[5]); copy(impedance_imag, &inputs[6]);
        if (request.operation <= 19) {
            typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *);
            u32 entries[] = {0x1114a80, 0x1114f20, 0x11153c0};
            copy((Variant *)0x118783c, &inputs[7]); copy((Variant *)0x1187bc0, &inputs[8]);
            ((Fn)entries[request.operation - 17])(&inputs[0], &inputs[1], &inputs[2], &index);
            copy(&outputs[0], (Variant *)0x118783c); copy(&outputs[1], (Variant *)0x1187bc0);
        } else {
            typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
            u32 entries[] = {0x1115900, 0x1115e90, 0x1116420};
            ((Fn)entries[request.operation - 20])(&inputs[0], &inputs[1], &inputs[2], &inputs[7], &inputs[8], &inputs[9], &inputs[10], &index);
            for (int i = 0; i < 4; ++i) copy(&outputs[i], &inputs[i + 7]);
        }
    } else if (request.operation == 23) {
        copy((Variant *)0x1187320, &inputs[0]); copy((Variant *)0x1187024, &inputs[1]);
        copy((Variant *)0x1187044, &inputs[2]); copy((Variant *)0x1187054, &inputs[3]);
        copy(material_values + 1, &inputs[4]);
        *(u16 *)(loss_object + 836) = request.input[5] != 0 ? 0xffff : 0;
        *(Variant **)(loss_object + 2824) = material_values;
        typedef void (STD *Fn)(void *);
        ((Fn)0xaee890)(loss_object);
        fail(99); /* The prefix must exit through its explicit capture hook. */
    } else if (request.operation == 24) {
        typedef Variant *(STD *Fn)(Variant *, Variant *);
        ((Fn)0x10b25e0)(&outputs[0], &inputs[0]);
    } else if (request.operation == 25) {
        typedef Variant *(STD *Fn)(Variant *, Variant *, Variant *);
        ((Fn)0x112c490)(&outputs[0], &inputs[0], &inputs[1]);
        copy(&outputs[1], &inputs[0]);
    } else if (request.operation == 26) {
        typedef Variant *(STD *Fn)(Variant *, Variant *, Variant *);
        ((Fn)0x112b9b0)(&outputs[0], &inputs[0], &inputs[1]);
    } else if (request.operation == 27) {
        typedef double (STD *Fn)(const double *);
        put(&outputs[0], ((Fn)0x10b0bb0)(&request.input[0]));
    } else if (request.operation == 28 || request.operation == 29) {
        double matrix[16] = {0}, transformed[4];
        int row = (int)request.input[request.operation == 28 ? 8 : 2];
        if (row < 0 || row > 3 || row != request.input[request.operation == 28 ? 8 : 2]) fail(92);
        typedef double *(STD *Fn)(double *, const double *, const double *);
        if (request.operation == 28) {
            /* A variable row in an identity matrix covers each native row/stride. */
            for (int i = 0; i < 4; ++i) matrix[5*i] = 1;
            for (int i = 0; i < 4; ++i) matrix[4*row+i] = request.input[4+i];
            ((Fn)0x10b0970)(transformed, request.input, matrix);
            for (int i = 0; i < 4; ++i) put(&outputs[i], transformed[i]);
        } else {
            ((Fn)0x10b0a30)(matrix, &request.input[0], &request.input[1]);
            for (int i = 0; i < 4; ++i) put(&outputs[i], matrix[4*row+i]);
        }
    } else if (request.operation == 30) {
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *);
        ((Fn)0x112beb0)(&outputs[0], &inputs[0], &inputs[1], &inputs[2]);
        copy(&outputs[1], &inputs[1]);
    } else if (request.operation == 31) {
        int slot = (int)request.input[7];
        if (slot < 0 || slot > 2 || slot != request.input[7]) fail(92);
        u32 addresses[] = {0x1188dd0, 0x1188dec, 0x1188e08,
                           0x1188d7c, 0x1188d98, 0x1188db4};
        for (int i = 0; i < 6; ++i) {
            copy(&biquad_coefficients[i][slot], &inputs[1+i]);
            *(Variant **)addresses[i] = biquad_coefficients[i];
        }
        put(&index, slot);
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *);
        ((Fn)0x1121850)(&index, &inputs[0], &outputs[0], &outputs[1]);
    } else if (request.operation == 32 || request.operation == 33) {
        typedef Variant *(STD *Fn)(Variant *, Variant *);
        u32 address = request.operation == 32 ? 0x10b0c00 : 0x10b0dd0;
        ((Fn)address)(&outputs[0], &inputs[0]);
    } else if (request.operation == 34) {
        typedef Variant *(STD *Fn)(Variant *, Variant *);
        ((Fn)0x10b0fa0)(&outputs[0], &inputs[0]);
    } else if (request.operation == 35 || request.operation == 36) {
        /* Fixed SAFEARRAY fixture: zero lower bound and at most 180 degrees. */
        directivity_fixture = 1;
        int maximum = to_int(&inputs[6]), step = to_int(&inputs[7]);
        int angle = to_int(&inputs[5]);
        if (maximum < 90 || step < 1 || angle > maximum) fail(92);
        u32 descriptor[6] = {1, 16, 0, (u32)polar_pattern, 181, 0};
        u32 *array = descriptor;
        *(int *)0x1187578 = maximum; *(int *)0x1187470 = step;
        copy((Variant *)0x1187950, &inputs[1]);
        copy((Variant *)0x1188534, &inputs[2]);
        copy((Variant *)0x1187024, &inputs[3]);
        *(short *)0x1187728 = number(&inputs[4]) != 0;
        copy((Variant *)0x1187094, &inputs[8]);
        install(0x4011c4, to_double);
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, u32 **, Variant *);
        ((Fn)(request.operation == 35 ? 0x111b4a0 : 0x111b8f0))(
            &inputs[0], &inputs[5], &outputs[0], &array, &outputs[1]);
        int samples[] = {0, 1, 30, 60, 90, maximum};
        for (int i = 0; i < 6; ++i) copy(&outputs[i+2], &polar_pattern[samples[i]]);
    } else if (request.operation == 37) {
        struve_fixture = 1;
        typedef Variant *(STD *Fn)(Variant *, Variant *);
        ((Fn)0x10b18d0)(&outputs[0], &inputs[0]);
    } else if (request.operation == 38) {
        struve_fixture = 1;
        copy((Variant *)0x11874a8, &inputs[2]);
        copy((Variant *)0x1187024, &inputs[3]);
        copy((Variant *)0x1187044, &inputs[4]);
        typedef void (STD *Fn)(Variant *, Variant *);
        ((Fn)0x10d78c0)(&inputs[0], &inputs[1]);
        copy(&outputs[0], (Variant *)0x118783c);
        copy(&outputs[1], (Variant *)0x1187bc0);
    } else if (request.operation == 39 || request.operation == 40 || request.operation == 47) {
        copy((Variant *)0x11874a8, &inputs[3]);
        copy((Variant *)0x1187024, &inputs[4]);
        copy((Variant *)0x1187044, &inputs[5]);
        typedef void (STD *Fn)(Variant *, Variant *, Variant *);
        ((Fn)(request.operation == 39 ? 0x10c6a50 : request.operation == 40 ? 0x10c6e10 : 0x10f58d0))(
            &inputs[0], &inputs[1], &inputs[2]);
        copy(&outputs[0], (Variant *)0x118783c);
        copy(&outputs[1], (Variant *)0x1187bc0);
    } else if ((request.operation >= 41 && request.operation <= 43) || request.operation == 48) {
        copy((Variant *)0x11874a8, &inputs[3]);
        copy((Variant *)0x1187024, &inputs[4]);
        copy((Variant *)0x1187044, &inputs[5]);
        if (request.operation == 41) {
            typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
            ((Fn)0x10ca1e0)(&inputs[0], &inputs[2], &outputs[0], &outputs[1], &outputs[2], &outputs[3]);
        } else {
            typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
            ((Fn)(request.operation == 42 ? 0x10c9c40 : request.operation == 43 ? 0x10ca3b0 : 0x10f67f0))(
                &inputs[0], &inputs[1], &inputs[2], &outputs[0], &outputs[1], &outputs[2], &outputs[3]);
        }
    } else if (request.operation >= 44 && request.operation <= 46) {
        typedef Variant *(STD *Fn)(Variant *, Variant *);
        u32 address = request.operation == 44 ? 0x10f7570 : request.operation == 45 ? 0x10f7e30 : 0x10f8760;
        ((Fn)address)(&outputs[0], &inputs[0]);
    } else if (request.operation >= 49 && request.operation <= 51) {
        copy((Variant *)0x11874a8, &inputs[3]);
        copy((Variant *)0x1187024, &inputs[4]);
        copy((Variant *)0x1187044, &inputs[5]);
        copy((Variant *)0x118783c, &inputs[6]);
        copy((Variant *)0x1187bc0, &inputs[7]);
        typedef void (STD *Fn)(Variant *, Variant *, Variant *);
        u32 address = request.operation == 49 ? 0x10bfcd0 : request.operation == 50 ? 0x10c0550 : 0x10f55e0;
        ((Fn)address)(&inputs[0], &inputs[1], &inputs[2]);
        copy(&outputs[0], (Variant *)0x118783c);
        copy(&outputs[1], (Variant *)0x1187bc0);
    } else if (request.operation == 52) {
        typedef Variant *(STD *Fn)(Variant *, Variant *, Variant *);
        ((Fn)0x10ee450)(&outputs[0], &inputs[0], &inputs[1]);
    } else if (request.operation == 53) {
        gamma_fixture = 1;
        typedef Variant *(STD *Fn)(Variant *, Variant *);
        ((Fn)0x112af00)(&outputs[0], &inputs[0]);
    } else if (request.operation == 54) {
        bessel_sequence_fixture = gamma_fixture = 1;
        double order = number(&inputs[0]), selected = number(&inputs[2]);
        if (order < 0 || order >= 63 || selected < 0 || selected >= 64 || selected != (int)selected) fail(95);
        Variant arrays[2] = {0};
        u32 *descriptors[2] = {sequence_descriptors[0], sequence_descriptors[1]};
        for (int n = 0; n < 2; ++n) {
            descriptors[n][0] = 1; descriptors[n][1] = 16;
            descriptors[n][3] = (u32)sequence_values[n]; descriptors[n][4] = 64;
            arrays[n].type = 0x600c; arrays[n].value.p = &descriptors[n];
        }
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *);
        ((Fn)0x1128100)(&inputs[0], &inputs[1], &arrays[0], &arrays[1]);
        int slots[] = {0, 1, (int)order, (int)selected};
        for (int n = 0; n < 4; ++n) {
            copy(&outputs[n], &sequence_values[0][slots[n]]);
            copy(&outputs[n+4], &sequence_values[1][slots[n]]);
        }
    } else if (request.operation == 55) {
        bessel_sequence_fixture = gamma_fixture = 1;
        copy((Variant *)0x11874a8, &inputs[4]);
        copy((Variant *)0x1187024, &inputs[5]);
        copy((Variant *)0x1187044, &inputs[6]);
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *);
        ((Fn)0x112c740)(&inputs[0], &inputs[1], &inputs[2], &inputs[3]);
        copy(&outputs[0], (Variant *)0x118783c);
        copy(&outputs[1], (Variant *)0x1187bc0);
    } else if (request.operation >= 56 && request.operation <= 58) {
        bessel_sequence_fixture = gamma_fixture = 1;
        copy((Variant *)0x1187330, &inputs[3]);
        copy((Variant *)0x11874a8, &inputs[4]);
        copy((Variant *)0x1187024, &inputs[5]);
        copy((Variant *)0x1187044, &inputs[6]);
        if (request.operation == 57) {
            copy((Variant *)0x118783c, &inputs[7]);
            copy((Variant *)0x1187bc0, &inputs[8]);
            typedef void (STD *Fn)(Variant *, Variant *, Variant *);
            ((Fn)0x112d0d0)(&inputs[0], &inputs[1], &inputs[2]);
            copy(&outputs[0], (Variant *)0x118783c);
            copy(&outputs[1], (Variant *)0x1187bc0);
        } else {
            if (request.operation == 58)
                for (int n = 0; n < 4; ++n) copy(&outputs[n], &inputs[n + 7]);
            typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
            ((Fn)(request.operation == 56 ? 0x112d3c0 : 0x112e6b0))(
                &inputs[0], &inputs[1], &inputs[2], &outputs[0], &outputs[1], &outputs[2], &outputs[3]);
        }
    } else if (request.operation == 59) {
        u32 addresses[] = {0x1188b58, 0x1188b68, 0x1188b78, 0x1188be8, 0x1188bf8, 0x1188c08};
        for (int n = 0; n < 6; ++n) copy((Variant *)addresses[n], &inputs[n + 1]);
        typedef void (STD *Fn)(Variant *, Variant *, Variant *);
        ((Fn)0x11846f0)(&inputs[0], &outputs[0], &outputs[1]);
    } else if (request.operation == 60) {
        equalizer_fixture = 1;
        int active = (int)request.input[1], zero = (int)request.input[2];
        if (active < 0 || active > 63 || active != request.input[1] ||
            zero < 0 || zero > 63 || zero != request.input[2] ||
            (request.input[5] != 0 && request.input[5] != 1)) fail(92);
        u32 addresses[] = {0x1188dd0, 0x1188dec, 0x1188e08, 0x1188d7c, 0x1188d98, 0x1188db4};
        for (int n = 1; n <= 6; ++n) {
            double coefficients[] = {1 + 0.05 * n, -0.4, 0.08, 1, -0.6, 0.12};
            for (int c = 0; c < 6; ++c) {
                put(&biquad_coefficients[c][n], coefficients[c]);
                *(Variant **)addresses[c] = biquad_coefficients[c];
            }
            put(&equalizer_settings[4*n], (active & (1 << (n-1))) ? -7 : -6);
            put(&equalizer_settings[4*n-3], (zero & (1 << (n-1))) ? 0 : 1);
        }
        copy(&equalizer_settings[4], &inputs[3]);
        copy(&equalizer_settings[1], &inputs[4]);
        *(Variant **)0x1188a24 = equalizer_settings;
        *(short *)0x1188b54 = request.input[5] ? -1 : 0;
        u32 components[] = {0x1188b58, 0x1188b68, 0x1188b78, 0x1188be8, 0x1188bf8, 0x1188c08};
        double values[] = {100e-9, 47e-9, 22e-9, 10000, 22000, 47000};
        for (int n = 0; n < 6; ++n) put((Variant *)components[n], values[n]);
        typedef void (STD *Fn)(Variant *, Variant *, Variant *);
        ((Fn)0x111c020)(&inputs[0], &outputs[0], &outputs[1]);
    } else if (request.operation == 61) {
        linkwitz_design_fixture = 1;
        static unsigned char filter_object[1140];
        static Variant frequency_slots[2], q_slots[2];
        copy(&frequency_slots[1], &inputs[1]);
        copy(&q_slots[1], &inputs[3]);
        *(Variant **)(filter_object + 1076) = frequency_slots;
        *(Variant **)(filter_object + 1132) = q_slots;
        copy((Variant *)0x1188b98, &inputs[0]);
        copy((Variant *)0x1188bd8, &inputs[2]);
        typedef void (STD *Fn)(void *);
        ((Fn)0x6ed610)(filter_object);
        u32 addresses[] = {0x1188b58, 0x1188b68, 0x1188b78, 0x1188be8,
                           0x1188bf8, 0x1188c08, 0x1188ba8, 0x1188bb8};
        for (int n = 0; n < 8; ++n) copy(&outputs[n], (Variant *)addresses[n]);
    } else if (request.operation == 62) {
        coefficient_fixture = 1;
        *(u32 *)0x11889a4 = 0xffff0000;
        *(u32 *)0x11889f0 = 2;
        *(Variant **)0x1188a40 = coefficient_mode;
        *(Variant **)0x1188b34 = coefficient_selection;
        put(&coefficient_selection[2], 3);
        *(Variant **)0x1188a24 = equalizer_settings;
        u32 addresses[] = {0x1188dd0, 0x1188dec, 0x1188e08, 0x1188d7c, 0x1188d98, 0x1188db4};
        for (int n = 1; n <= 6; ++n) {
            copy(&equalizer_settings[4*n-3], &inputs[1]);
            copy(&equalizer_settings[4*n-2], &inputs[2]);
            copy(&equalizer_settings[4*n-1], &inputs[3]);
            put(&equalizer_settings[4*n], -11);
            for (int c = 0; c < 6; ++c) {
                put(&biquad_coefficients[c][n], 101 + c);
                *(Variant **)addresses[c] = biquad_coefficients[c];
            }
        }
        copy(&equalizer_settings[4], &inputs[0]);
        typedef void (STD *Fn)(void *);
        ((Fn)0x9bd180)(0);
        for (int c = 0; c < 6; ++c) copy(&outputs[c], &biquad_coefficients[c][1]);
    } else if (request.operation == 100) {
        profile_setup(&request);
        static unsigned char export_object[520];
        typedef void (STD *Fn)(void *);
        ((Fn)0xff51b0)(export_object);
        int selected = request.input[7];
        if (selected < 0 || selected > 40 || selected != request.input[7]) fail(95);
        for (int n = 0; n < 5; ++n) copy(&outputs[n], &profile_values[1][n*10]);
        copy(&outputs[5], &profile_values[0][selected]);
        copy(&outputs[6], &profile_values[1][selected]);
        put(&outputs[7], *(short *)(export_object + 516));
    } else if (request.operation == 101) {
        install(0x401184, lec_redimension); install(0x401170, lec_redimension);
        install(0x401248, profile_power); install(0x401260, lec_integer);
        install(0x4011c4, to_double);
        copy((Variant *)0x1187024, &inputs[5]);
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *);
        ((Fn)0x10c7fa0)(&inputs[0], &inputs[1], &inputs[2], &inputs[3], &inputs[4]);
        int selected = request.input[6];
        if (selected < 1 || selected > lec_last || selected != request.input[6]) fail(95);
        for (int n = 0; n < 3; ++n) copy(&outputs[n], &lec_values[n][selected]);
        put(&outputs[3], lec_last);
        copy(&outputs[4], (Variant *)0x118868c);
        copy(&outputs[5], (Variant *)0x11886a8);
        copy(&outputs[6], (Variant *)0x11886b8);
        copy(&outputs[7], &inputs[4]);
    } else if (request.operation == 102) {
        static u32 draw_vtable[182];
        static unsigned char draw_object[240];
        static u16 labels[4][4] = {{'C','o','n',0},{'E','x','p',0},{'P','a','r',0},{'H','y','p',0}};
        int kind = request.input[0];
        if (kind < 0 || kind > 3) fail(95);
        Variant label = {0}, display[5] = {0};
        label.type = 8; label.value.p = labels[kind];
        *(u32 *)draw_object = (u32)draw_vtable;
        draw_vtable[712/4] = (u32)profile_line7;
        draw_vtable[724/4] = (u32)profile_line5;
        copy((Variant *)(draw_object + 220), &inputs[4]);
        *(u32 *)0x1187784 = 1; *(u32 *)0x118778c = 1; *(u32 *)0x1187790 = 1;
        put(&display[0], 0); put(&display[1], 0); put(&display[2], 10);
        put(&display[3], 40); put(&display[4], 20);
        install(0x401178, profile_float); install(0x4011c8, profile_volume_round);
        install(0x401018, profile_copy); install(0x401120, profile_copy);
        install(0x4010a8, profile_copy); install(0x40128c, profile_copy);
        install(0x401150, profile_equal); install(0x401260, lec_integer);
        typedef void (STD *Fn)(void *, Variant *, Variant *, Variant *, Variant *,
                               Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
        ((Fn)0x721250)(draw_object, &inputs[1], &inputs[2], &inputs[3], &outputs[0],
                      &display[0], &display[1], &display[2], &display[3], &display[4], &label);
    } else if (request.operation == 103) {
        profile_setup(&request);
        install(0x401184, lec_redimension); install(0x401170, lec_redimension);
        install(0x401260, lec_integer);
        typedef void (STD *Build)(Variant *, Variant *, Variant *, Variant *, Variant *);
        Variant tangent = {0}; put(&tangent, 90);
        ((Build)0x10c7fa0)(&inputs[1], &inputs[2], &inputs[5], &inputs[4], &tangent);
        profile_controls[6] = request.input[3] > 0 ? request.input[3] : number((Variant *)0x118866c);
        install(0x401170, profile_redimension);
        static unsigned char export_object[520];
        typedef void (STD *Export)(void *);
        ((Export)0xff51b0)(export_object);
        int count = *(short *)(export_object + 516);
        int selected = request.input[7];
        if (selected < 0 || selected > count || (request.operation == 105 && selected != request.input[7])) fail(95);
        for (int n = 0; n < 5; ++n) copy(&outputs[n], &profile_values[1][n*10]);
        copy(&outputs[5], &profile_values[0][selected]);
        copy(&outputs[6], &profile_values[1][selected]);
        put(&outputs[7], count);
    } else if (request.operation == 104) {
        profile_setup(&request);
        volume_format_fixture = 1;
        install(0x401018, profile_copy); install(0x401120, profile_copy);
        install(0x4010a8, profile_copy); install(0x40128c, profile_copy);
        install(0x401150, profile_equal); install(0x401260, lec_integer);
        *(u32 *)0x1187784 = 1;
        Variant label = {0}, angle = {0}; label.type = 8; label.value.p = profile_label;
        copy(&angle, &inputs[4]);
        if (request.input[0] == 9) {
            install(0x401184, lec_redimension); install(0x401170, lec_redimension);
            Variant tangent = {0}; put(&tangent, 90);
            typedef void (STD *Build)(Variant *, Variant *, Variant *, Variant *, Variant *);
            ((Build)0x10c7fa0)(&inputs[1], &inputs[2], &inputs[5], &inputs[4], &tangent);
        }
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
        ((Fn)0x10eece0)(&inputs[1], &inputs[2], &inputs[3], &inputs[5], &label, &inputs[4], &angle, &outputs[0]);
        copy(&outputs[1], &inputs[3]);
    } else if (request.operation == 105 || request.operation == 109) {
        profile_setup(&request);
        profile_controls[0] = request.input[8];
        profile_controls[4] = request.input[1]; profile_controls[5] = request.input[2];
        install(0x401018, profile_copy); install(0x401120, profile_copy);
        install(0x4010a8, profile_copy); install(0x40128c, profile_copy);
        install(0x401150, profile_equal); install(0x401260, acoustic_integer);
        install(0x401184, acoustic_redimension); install(0x4010bc, acoustic_destruct);
        install(0x401238, release_list); install(0x40129c, acoustic_left); install(0x4012e8, release);
        put((Variant *)0x1187094, request.input[8]);
        put((Variant *)0x1187750, request.input[10]);
        *(u32 *)0x11874a0 = request.input[9] ? 0xffff : 0;
        put((Variant *)0x118784c, request.input[11]);
        if (request.input[0] == 9) {
            install(0x401184, lec_redimension); install(0x401170, lec_redimension);
            Variant tangent = {0}; put(&tangent, 90);
            typedef void (STD *Build)(Variant *, Variant *, Variant *, Variant *, Variant *);
            ((Build)0x10c7fa0)(&inputs[1], &inputs[2], &inputs[5], &inputs[4], &tangent);
            profile_controls[3] = number(&tangent);
            install(0x401184, acoustic_redimension);
        }
        typedef void (STD *Fn)(void *);
        ((Fn)0x8a5e60)(profile_form);
        int count = *(int *)0x11872d0, selected = request.operation == 109 ? 0 : request.input[7];
        if (selected < 0 || selected > count || (request.operation == 105 && selected != request.input[7])) fail(95);
        for (int n = 0; n < 4; ++n) copy(&outputs[n], &acoustic_values[n][selected]);
        put(&outputs[4], count);
        copy(&outputs[5], (Variant *)0x11874f0);
        copy(&outputs[6], (Variant *)0x11879cc);
        copy(&outputs[7], &acoustic_values[1][0]);
        if (request.operation == 109) {
            put((Variant *)0x11874a8, 2 * *(double *)0x1187760 * request.input[7] / request.input[6]);
            put((Variant *)0x1187044, .001205);
            struve_fixture = 1;
            install(0x40126c, sampled_array_lock); install(0x4012d0, sampled_array_unlock);
            install(0x4011c8, sampled_round); install(0x4011c4, to_double);
            typedef void (STD *Load)(void);
            ((Load)0x10bffc0)();
            copy(&outputs[0], (Variant *)0x118783c); copy(&outputs[1], (Variant *)0x1187bc0);
            put(&outputs[2], 1); put(&outputs[3], 0);
            copy(&outputs[4], &outputs[0]); copy(&outputs[5], &outputs[1]);
            typedef void (STD *Forward)(Variant *, Variant *, Variant *, Variant *);
            ((Forward)0x10d73a0)(&outputs[2], &outputs[3], &outputs[4], &outputs[5]);
            put(&outputs[6], count); copy(&outputs[7], (Variant *)0x11879cc);
        }
    } else if (request.operation == 106) {
        copy((Variant *)0x1187320, &inputs[0]); copy((Variant *)0x1187024, &inputs[1]);
        copy((Variant *)0x1187044, &inputs[2]); copy((Variant *)0x1187054, &inputs[3]);
        for (int i = 1; i <= 7; ++i) copy(material_values + i, &inputs[i + 3]);
        loss_capture_index = request.input[11];
        if (loss_capture_index < 1 || loss_capture_index > 7 || loss_capture_index != request.input[11]) fail(95);
        segment_loss_enabled[0] = 0xffff;
        *(void **)0x11888b0 = segment_loss_enabled;
        *(Variant **)(loss_object + 1984) = material_values;
        typedef void (STD *Fn)(void *);
        ((Fn)0xc05fb0)(loss_object);
        fail(99);
    } else if (request.operation == 107) {
        filling_setup(&request, inputs, outputs);
        for (int n = 0; n < 3; ++n) copy(&outputs[n], &filling_values[n + 1][2]);
    } else if (request.operation == 108) {
        copy((Variant *)0x1187320, &inputs[5]); put((Variant *)0x1187024, 34400);
        put((Variant *)0x1187044, .001205); put((Variant *)0x1187054, 1.205);
        copy(material_values + 1, &inputs[6]);
        *(u16 *)(loss_object + 836) = request.input[6] != 0 ? 0xffff : 0;
        *(Variant **)(loss_object + 2824) = material_values;
        typedef void (STD *Fn)(void *);
        ((Fn)0xaee890)(loss_object);
        fail(99);
    } else if (request.operation == 110) {
        serial_filling_entry(&request);
        fail(99);
    } else if (request.operation == 111 || request.operation == 112) {
        conversion_entry(&request);
        fail(99);
    } else fail(97);
    for (int i = 0; i < 8; ++i) result[i] = number(&outputs[i]);
    result[8] = request.operation == 109 ? number((Variant *)0x11874f0) : request.operation == 105 ? number((Variant *)0x118784c) : number(&inputs[2]); result[9] = number(&inputs[3]);
    for (int i = 0; i < 10; ++i) ((double *)0x30010080)[i] = result[i];
    fail(0);
}

__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16, %esp\n call run\n ud2\n.popsection\n");
