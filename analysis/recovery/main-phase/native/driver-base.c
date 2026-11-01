static void main_phase_setup(void);
static void main_phase_prepare_entry(void);
/* Isolated x86 execution of original Hornresp routines with numeric VB6 stubs.
 * No Windows startup, UI, exception handling, or general Variant emulation. */
typedef unsigned int u32;
typedef unsigned short u16;
typedef struct { u16 type, reserved[3]; union { double d; int i; short s; void *p; } value; } Variant;
typedef struct { u32 operation; double input[12]; } Request;
#define FAST __attribute__((fastcall))
#define STD __attribute__((stdcall))

static __attribute__((noreturn)) void fail(int code) {
    *(int *)0x300100d0 = code;
    __asm__ volatile("ljmp *0x300100d8");
    __builtin_unreachable();
}
static double number(Variant *v) {
    if (v->type == 0x400c) return number(v->value.p);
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
    (void)scratch;
    return v->type == 0x400c ? v->value.p : v;
}
static int thermal_fixture, thermal_enabled, thermal_advanced;
static double thermal_re, thermal_r0;
static __attribute__((noreturn)) void thermal_driver_continue(void);
static int rear_output_fixture;
static int vented_output_fixture, rear_cylinder_calls, rear_cylinders_expected;
static int pr_output_fixture;
static Variant rear_speed_display[6], rear_pressure_display[6];
static Variant rear_output_values[4];
static int main_driver_fixture;
static int main_driver_output;
static int main_driver_limited;
static int main_driver_passive;
static Variant limit_currents[6];
static int limit_enabled[6];
static int unlined_fixture;
static int lining_setup_fixture;
static int radiation_fixture;
static int front_fixture;
static int lined_fixture;
static int vented_load_fixture;
static int factor_fixture;
static double factor_output;
static int coupling_fixture;
static int passive_fixture;
static int scaling_fixture;
static int correction_fixture;
static u32 driver_frame;
static int injected_driver_load;
static double driver_loads[4];
static double driver_values[7];
static Variant driver_select[2];
static Variant *FAST copy(Variant *out, Variant *v) {
    u32 pc=(u32)__builtin_return_address(0);
    if(pc==0xa20060) driver_frame=(u32)out+0x160;
    if(pc==0xa200e9 && injected_driver_load) {
        put((Variant*)(driver_frame-0x80),driver_loads[0]);
        put((Variant*)(driver_frame-0x170),driver_loads[1]);
        put((Variant*)(driver_frame-0x290),driver_loads[2]);
        put((Variant*)(driver_frame-0x100),driver_loads[3]);
    }
    if(pc>=0xa1feb0 && pc<0xa21b60 && driver_frame) {
        u32 offset=driver_frame-(u32)out;
        if(offset==0x250) driver_values[0]=number(v);
        if(offset==0x1f0) driver_values[1]=number(v);
        if(offset==0x130) driver_values[2]=number(v);
        if(offset==0x220) driver_values[3]=number(v);
        if(offset==0xf0) driver_values[4]=number(v);
        if(offset==0x1e0) driver_values[5]=number(v);
        if(offset==0x230) driver_values[6]=number(v);
    }
    put(out, number(v));
    if(pr_output_fixture && out==&rear_pressure_display[3]) {
        for(int i=0;i<4;i++) ((double*)0x30010080)[i]=number(&rear_output_values[i]);
        ((double*)0x30010080)[4]=number(&rear_speed_display[3]);
        ((double*)0x30010080)[5]=number(&rear_pressure_display[3]);
        ((double*)0x30010080)[6]=rear_cylinder_calls;
        fail(0);
    }
    if(vented_load_fixture && (pc==0x10dc230 ||
       ((pc==0x10dbef5 || pc==0x10dbf48) && number((Variant*)0x118785c)<=0))) {
        u32 frame=(u32)out+0x1f0;
        ((double*)0x30010080)[0]=number((Variant*)(frame-0x590));
        ((double*)0x30010080)[1]=number(out);
        ((double*)0x30010080)[2]=number((Variant*)(frame-0x160));
        ((double*)0x30010080)[3]=number((Variant*)(frame-0x1d0));
        fail(0);
    }
    if(thermal_fixture && (pc==0x83c57b || pc==0x83c656)) thermal_driver_continue();
    if(rear_output_fixture && pc==0x10fcc61) ++rear_cylinder_calls;
    if(rear_output_fixture && ((!vented_output_fixture && (pc==0x10b64d2 || pc==0x10fcc61)) ||
       (vented_output_fixture && pc==0x10fcc61 && rear_cylinder_calls==rear_cylinders_expected))) {
        for(int i=0;i<4;i++) ((double*)0x30010080)[i]=number(&rear_output_values[i]);
        fail(0);
    }
    if(main_driver_fixture && pc==0x10e122d) {
        u32 frame=(u32)out+0x3b0;
        int offsets[]={0x4a0,0x3c0,0x450,0x4c0,0x2f0,0x264,0x1b0,0x3b0};
        for(int i=0;i<8;i++) ((double*)0x30010080)[i]=number((Variant*)(frame-offsets[i]));
        ((double*)0x30010080)[8]=number((Variant*)0x1187d18);
        ((double*)0x30010080)[9]=number((Variant*)0x1187cf8);
        if(main_driver_output) {
            u32 addresses[]={0x11877a4,0x11877b4,0x1187aa8,0x1187274,0x1187d08,0x1187cf8,0x1187d18};
            for(int i=0;i<7;i++) ((double*)0x30010080)[i]=number((Variant*)addresses[i]);
            ((double*)0x30010080)[7]=number((Variant*)(frame-0x1b0));
            ((double*)0x30010080)[8]=number((Variant*)(frame-0x3b0));
            ((double*)0x30010080)[9]=number((Variant*)0x118785c);
        }
        if(main_driver_passive) {
            int offsets[]={0x140,0x360};
            for(int i=0;i<2;i++) ((double*)0x30010080)[i]=number((Variant*)(frame-offsets[i]));
            ((double*)0x30010080)[2]=number((Variant*)0x11889a8);
            ((double*)0x30010080)[3]=number((Variant*)0x11889e0);
            int currents[]={0x2f0,0x264,0x1b0,0x3b0};
            for(int i=0;i<4;i++) ((double*)0x30010080)[4+i]=number((Variant*)(frame-currents[i]));
            ((double*)0x30010080)[8]=number((Variant*)0x1187d18);
            ((double*)0x30010080)[9]=number((Variant*)0x1187cf8);
        }
        if(main_driver_limited) {
            for(int i=0;i<5;i++) ((double*)0x30010080)[i]=number(&limit_currents[i+1]);
            ((double*)0x30010080)[5]=*(int*)0x118844c;
            u32 addresses[]={0x1187d08,0x1187d18,0x1187cf8,0x1187274};
            for(int i=0;i<4;i++) ((double*)0x30010080)[6+i]=number((Variant*)addresses[i]);
        }
        fail(0);
    }
    if(unlined_fixture && (pc==0x10db3dc || pc==0x10db4df)) {
        ((double*)0x30010080)[0]=0;
        ((double*)0x30010080)[1]=number(out);
        fail(0);
    }
    if(lining_setup_fixture && pc==0x7ad96d) {
        ((double*)0x30010080)[0]=number((Variant*)0x118786c);
        ((double*)0x30010080)[1]=number((Variant*)0x1187128);
        ((double*)0x30010080)[2]=number((Variant*)0x1187138);
        fail(0);
    }
    if(radiation_fixture && (pc==0x10e1845 || pc==0x10e1990 || pc==0x10e14ac)) {
        ((double*)0x30010080)[0]=pc==0x10e14ac?0:number(out);
        fail(0);
    }
    if(front_fixture && (pc==0x10d9090 || pc==0x10d90e3)) {
        u32 frame=(u32)out+0x294;
        ((double*)0x30010080)[0]=number((Variant*)(frame-0xb0));
        ((double*)0x30010080)[1]=number(out);
        fail(0);
    }
    if(lined_fixture && pc==0x10db967) {
        u32 frame=(u32)out+0x1f0;
        ((double*)0x30010080)[0]=number((Variant*)(frame-0x590));
        ((double*)0x30010080)[1]=number(out);
        ((double*)0x30010080)[2]=number((Variant*)(frame-0x1c0));
        fail(0);
    }
    if(factor_fixture && pc>=0xa1e9f9 && pc<=0xa1ebb3) factor_output=number(out);
    if(coupling_fixture && pc==0x10e8f76) {
        u32 frame=(u32)out+0x2d0;
        int offsets[]={0xe0,0x3f4,0x860,0x2d0,0xa0,0x810,0x130,0x890};
        for(int i=0;i<8;i++) ((double*)0x30010080)[i]=number((Variant*)(frame-offsets[i]));
        fail(0);
    }
    if(scaling_fixture && pc==0xa1e9f9) {
        u32 addresses[]={0x1187950,0x1187650,0x11871d0,0x11878cc,0x1187158,0x11878fc,0x1187504};
        for(int i=0;i<7;i++) ((double*)0x30010080)[i]=number((Variant*)addresses[i]);
        fail(0);
    }
    if(correction_fixture && pc==0xa1f1a8) {
        ((double*)0x30010080)[0]=number((Variant*)((char*)out+0x10));
        ((double*)0x30010080)[1]=number(out);
        fail(0);
    }
    if(passive_fixture && pc==0x10dbbeb) {
        ((double*)0x30010080)[0]=number((Variant*)0x118783c);
        ((double*)0x30010080)[1]=number((Variant*)0x1187bc0);
        fail(0);
    }
    return out;
}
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
static int passive_fixture;
static short STD equal(Variant *right, Variant *left) {
    if(thermal_fixture && (u32)__builtin_return_address(0)==0x83c54c) return thermal_enabled?0:-1;
    if ((right->type & 0xfff) == 8 || (left->type & 0xfff) == 8) {
        if (!passive_fixture || (right->type & 0xfff) != 8 || (left->type & 0xfff) != 8) fail(90);
        u16 *r = right->value.p, *l = left->value.p;
        if ((r[0] != 'S' && r[0] != 'P') || r[1] || (l[0] != 'S' && l[0] != 'P') || l[1]) fail(90);
        return r[0] == l[0] ? -1 : 0;
    }
    return number(left) == number(right) ? -1 : 0;
}
static short STD not_equal(Variant *right, Variant *left) { return number(left) != number(right) ? -1 : 0; }
static short STD less(Variant *right, Variant *left) { return number(left) < number(right) ? -1 : 0; }
static short STD greater(Variant *right, Variant *left) { return number(left) > number(right) ? -1 : 0; }
static short STD less_equal(Variant *right, Variant *left) { return number(left) <= number(right) ? -1 : 0; }
static short STD greater_equal(Variant *right, Variant *left) { return number(left) >= number(right) ? -1 : 0; }
static short STD sign(double value) { return (value > 0) - (value < 0); }
static Variant *STD compare_equal(Variant *out, Variant *right, Variant *left) { return put(out, equal(right, left)); }
static Variant *STD compare_not_equal(Variant *out, Variant *right, Variant *left) { return put(out, not_equal(right, left)); }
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
    if(factor_fixture && (u32)__builtin_return_address(0)==0xa1ebc7) {
        ((double*)0x30010080)[0]=factor_output; fail(0);
    }
    /* This helper is used only for the observed zero-component replacement. */
    if (base == 10 && exponent == -99) return 1e-99;
    if (base == 10 && exponent == -15) return 1e-15;
    if (base == 10 && exponent == -12) return 1e-12;
    if (base == 10 && exponent == 300 && gamma_fixture) return 1e300;
    if (base == 10 && exponent == -100 && bessel_sequence_fixture) return 1e-100;
    if (base == 10 && exponent == -6 && (linkwitz_design_fixture || passive_fixture)) return 1e-6;
    if (base == 10 && exponent == -3 && passive_fixture) return 1e-3;
    if(base==10 && exponent==-4) return 1e-4;
    if(base==10 && exponent==5) return 1e5;
    if(base==10 && exponent==-3) return 1e-3; if(base==10 && exponent==-5) return 1e-5; if(base==10 && exponent==3) return 1e3; if(base==10 && exponent==6) return 1e6; if(base==10 && exponent==99) return 1e99;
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
    if (base == 0 && exponent > 0) return put(out, 0);
    if (base <= 0) fail(94); /* shortcut: only positive bases beyond squares; extend when a traced caller needs more. */
    __asm__ volatile("fldl %1; fldl %2; fyl2x; fld %%st(0); frndint; fxch %%st(1);"
                     "fsub %%st(1), %%st; f2xm1; fld1; faddp; fscale; fstp %%st(1); fstpl %0"
                     : "=m"(result) : "m"(exponent), "m"(base) : "st");
    return put(out, result);
}
static void missing(void) { fail(91); }
static void install(u32 addr, void *function) { *(void **)addr = function; }
static Variant wave_real[3], wave_imag[3], impedance_real[3], impedance_imag[3];
static unsigned char loss_object[3000];
static Variant material_values[2];
static Variant coefficient_arrays[4][13];
static Variant biquad_coefficients[6][7];
static Variant equalizer_settings[28], equalizer_values[2][7];
static int equalizer_fixture;
static int coefficient_fixture;
static Variant active_polynomials[9][18], active_mode[4], active_parameters[5];
static void *polynomial_vtable[3];
static void **polynomial_object = polynomial_vtable;
static int STD polynomial_reference(void *object) {
    if (object != &polynomial_object) fail(95);
    return 1;
}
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
static void finish_loss_prefix(void) {
    double *result = (double *)0x30010080;
    result[0] = number(wave_real + 2); result[1] = number(wave_imag + 2);
    result[2] = number(impedance_real + 2); result[3] = number(impedance_imag + 2);
    fail(0);
}

static Variant group_delay_phases[2][2], group_delay_frequencies[2];
static int group_delay_calls;
void group_delay_sample_fixture(void) {
    if (group_delay_calls >= 2) fail(92);
    copy(&group_delay_frequencies[group_delay_calls], (Variant *)0x1187320);
    copy((Variant *)0x1187740, &group_delay_phases[group_delay_calls][0]);
    copy((Variant *)0x118745c, &group_delay_phases[group_delay_calls][1]);
    ++group_delay_calls;
}

static unsigned char component_frame[0x2100] __attribute__((used));
static __attribute__((naked,noreturn)) void rear_output_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; xor %eax,%eax; mov $2,%edi; mov 0x4010d0,%ebx; mov 0x401020,%esi; jmp 0x10b6367");
}
static __attribute__((naked,noreturn)) void thermal_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov 0x401018,%ebx; jmp 0x83c4cc");
}
static __attribute__((naked,noreturn)) void main_driver_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10de729");
}
static Variant *STD thermal_round_capture(Variant *out, Variant *value, int digits) {
    (void)out;
    if(digits!=2) fail(92);
    ((double*)0x30010080)[0]=number((Variant*)0x1187a34);
    ((double*)0x30010080)[1]=number(value);
    ((double*)0x30010080)[2]=*(short*)0x1187a6c;
    ((double*)0x30010080)[3]=*(short*)0x1188450;
    fail(0);
}
static __attribute__((noreturn)) void thermal_driver_continue(void) {
    put((Variant*)0x1187adc,100*6.283185307179586);
    put((Variant*)0x11878cc,thermal_re); put((Variant*)0x118855c,thermal_r0);
    put((Variant*)0x1187650,.08); put((Variant*)0x11871d0,.0003);
    put((Variant*)0x1187158,15); put((Variant*)0x11878fc,2); put((Variant*)0x1187504,.0005);
    put((Variant*)0x1187970,1); put((Variant*)0x1187714,1);
    *(u16*)0x118862e=0; *(u16*)0x118862c=thermal_advanced?-1:0;
    put((Variant*)0x118857c,.0003); put((Variant*)0x118859c,.001);
    put((Variant*)0x11885bc,.03); put((Variant*)0x11885dc,20);
    put((Variant*)0x118785c,0);
    int offsets[]={0xb0,0x294,0x590,0x1f0};
    double loads[]={.01,.02,.004,-.01};
    for(int i=0;i<4;i++) put((Variant*)(component_frame+0x2000-offsets[i]),loads[i]);
    put((Variant*)(component_frame+0x2000-0x274),.05);
    put((Variant*)(component_frame+0x2000-0x4b0),1);
    put((Variant*)(component_frame+0x2000-0x3a0),1);
    main_driver_entry();
}
static Variant *STD prepared_round(Variant *out, Variant *value, int digits) {
    double x=number(value);
    if(digits!=2 || x!=x || x<0 || x>1000) fail(92);
    volatile double prepared=(double)(int)(x*100+.5)/100;
    if(x!=prepared) fail(92);
    return copy(out,value);
}
static __attribute__((naked,noreturn)) void unlined_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; xor %eax,%eax; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10db376");
}
static __attribute__((naked)) void adjusted_sqrt(void) { __asm__ volatile("fsqrt; ret"); }
static __attribute__((naked,noreturn)) void lining_setup_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; jmp 0x7acd72");
}
static __attribute__((naked,noreturn)) void radiation_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10e13e1");
}
static __attribute__((naked,noreturn)) void front_lumped_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10d8e06");
}
static __attribute__((naked,noreturn)) void front_distributed_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10d90b2");
}
static __attribute__((naked,noreturn)) void lined_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10db568");
}
static __attribute__((naked,noreturn)) void vented_load_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10dbc0a");
}
static __attribute__((naked,noreturn)) void passive_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; xor %eax,%eax; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10db9c7");
}
static __attribute__((naked,noreturn)) void scaling_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov 0x401018,%esi; mov 0x4011a0,%edi; mov 0x4011c0,%ebx; jmp 0xa1e61a");
}
static __attribute__((naked,noreturn)) void correction_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov 0x401018,%esi; mov 0x4011a0,%edi; mov 0x4011c0,%ebx; jmp 0xa1f022");
}
static __attribute__((naked,noreturn)) void coupling_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov 0x401018,%edi; mov 0x4011a0,%esi; mov 0x401270,%ebx; jmp 0x10e8404");
}
static __attribute__((naked,noreturn)) void factor_entry(void) {
    __asm__ volatile("mov $component_frame+0x2000,%ebp; mov 0x401018,%esi; mov 0x4011a0,%edi; mov 0x4011c0,%ebx; jmp 0xa1e9f9");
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
    install(0x401080, compare_not_equal);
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

void base_run(void) {
    setup();
    main_phase_setup();
    Request request = *(Request *)0x30010000;
    Variant inputs[12] = {0}, outputs[8] = {0}, index = {0};
    double result[10] = {0};
    for (int i = 0; i < 12; ++i) put(&inputs[i], request.input[i]);
    put(&index, 0);
    if(request.operation==570 || request.operation==571) {
        thermal_fixture=1; thermal_enabled=request.input[1]!=0;
        thermal_advanced=request.operation==571;
        thermal_re=request.input[2]; thermal_r0=request.input[3];
        put((Variant*)0x1187a5c,request.input[0]);
        *(u16*)0x1188450=-1; *(u16*)0x1187a6c=thermal_enabled?0:-1;
        install(0x4011c8,thermal_round_capture);
        thermal_entry();
    } else if(request.operation==240 || request.operation==241 || request.operation==580 || request.operation==581 || request.operation==586 || request.operation==587) {
        rear_output_fixture=1;
        vented_output_fixture=request.operation>=580;
        pr_output_fixture=request.operation==586 || request.operation==587;
        rear_cylinders_expected=request.operation==580?1:2;
        if(vented_output_fixture) {
            put((Variant*)0x11870c0,request.input[9]);
            put((Variant*)0x1187534,request.input[10]);
            put((Variant*)0x11872dc,request.input[11]);
            *(Variant**)0x118873c=rear_speed_display;
            *(Variant**)0x1188720=rear_pressure_display;
            *(u16*)0x1188410=0; *(u16*)0x1188412=0;
            *(u16*)0x1188414=0; *(u16*)0x1188416=0; *(u16*)0x1187728=0;
            if(pr_output_fixture) {
                *(u16*)0x1187728=-1;
                put((Variant*)0x1188534,request.input[9]);
            }
        }
        put((Variant*)0x1187adc,request.input[0]*6.283185307179586);
        put((Variant*)0x11874a8,request.input[0]*6.283185307179586/34400);
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,.001205);
        put((Variant*)0x118717c,request.input[1]);
        put((Variant*)0x1187100,request.input[2]); put((Variant*)0x1187554,request.input[3]);
        put((Variant*)0x118785c,request.input[4]);
        *(u16*)0x1187576=request.operation==240 || request.operation==580 || request.operation==586?-1:0;
        for(int i=0;i<4;i++) {
            put(&rear_output_values[i],request.input[5+i]);
            *(Variant**)(component_frame+0x2000+0x30+4*i)=&rear_output_values[i];
        }
        rear_output_entry();
    } else if((request.operation>=140 && request.operation<=235) || (request.operation>=250 && request.operation<=457) || (request.operation>=470 && request.operation<=565)) {
        main_driver_fixture=1;
        int mode=request.operation>=470?(request.operation-470)%16:request.operation>=250?(request.operation-250)%16:(request.operation-140)%16;
        main_driver_output=request.operation>=156;
        install(0x4011c8,prepared_round);
        put((Variant*)0x1187adc,request.input[0]*6.283185307179586);
        put((Variant*)0x11878cc,request.input[4]); put((Variant*)0x1187650,request.input[2]/1000);
        put((Variant*)0x11871d0,request.input[3]); put((Variant*)0x1187158,request.input[5]);
        put((Variant*)0x11878fc,request.input[6]); put((Variant*)0x1187504,request.input[7]/1000);
        put((Variant*)0x1187a34,1); put((Variant*)0x11872b0,2.83); put((Variant*)0x11878e8,.1);
        put((Variant*)0x1187970,(mode&4)?2:1); put((Variant*)0x1187714,(mode&4)?3:1);
        put((Variant*)0x11889a8,(mode&8)?.6:1); put((Variant*)0x11889e0,(mode&8)?.4:0);
        put((Variant*)0x118785c,((request.operation>=172 && request.operation<=187) || (request.operation>=220 && request.operation<=235))?.05:0);
        *(int*)0x11872a8=request.operation>=188 && request.operation<=203?2:request.operation>=204 && request.operation<=219?3:1;
        *(u16*)0x1187728=request.operation>=220 && request.operation<=235?-1:0;
        put((Variant*)(component_frame+0x2000-0x160),.2);
        put((Variant*)(component_frame+0x2000-0x1d0),.5);
        *(u16*)0x118862e=(mode&1)?-1:0; *(u16*)0x118862c=(mode&2)?-1:0;
        put((Variant*)0x11885fc,request.input[6]); put((Variant*)0x118861c,.0002);
        put((Variant*)0x118855c,request.input[4]); put((Variant*)0x118857c,.0003);
        put((Variant*)0x118859c,.001); put((Variant*)0x11885bc,.03); put((Variant*)0x11885dc,20);
        int offsets[]={0xb0,0x294,0x590,0x1f0};
        for(int i=0;i<4;i++) put((Variant*)(component_frame+0x2000-offsets[i]),request.input[8+i]);
        put((Variant*)(component_frame+0x2000-0x274),request.input[1]*1e-4);
        put((Variant*)(component_frame+0x2000-0x4b0),(mode&8)?.73:1);
        put((Variant*)(component_frame+0x2000-0x3a0),1);
        if(request.operation>=250 && request.operation<=457) {
            main_driver_limited=1;
            int group=(request.operation-250)/16;
            double thresholds[]={100,50,10,80,5};
            if(group>=1 && group<=5) thresholds[group-1]=.001;
            if(group==12) for(int i=0;i<5;i++) thresholds[i]=0;
            u32 addresses[]={0x1188468,0x11884b4,0x118842c,0x1187794,0x1187be0};
            for(int i=0;i<5;i++) {
                put((Variant*)addresses[i],thresholds[i]);
                limit_enabled[i+1]=group==6?0:group>=7 && group<=11?group==i+7:1;
            }
            *(int**)0x11884a8=limit_enabled;
            *(Variant**)(component_frame+0x2000-0x2d0)=limit_currents;
            *(u16*)0x1188450=-1;
            *(int*)0x11874a4=(mode&4)?2:1; *(int*)0x118749c=(mode&4)?3:1;
            put((Variant*)0x1187960,(mode&4)?3:1); put((Variant*)0x1187704,(mode&4)?2:1);
        }
        if(request.operation>=470) {
            main_driver_passive=1; passive_fixture=1;
            int group=(request.operation-470)/16;
            *(u16*)0x11889a6=-1; *(int*)0x11889f0=group%2?4:3;
            put((Variant*)0x1187320,request.input[0]);
            static Variant components[25], connections[5];
            static u16 series[]={'S',0}, parallel[]={'P',0};
            const double base[]={2,47,1.5,8,100,.8,1,22,2.2,12,68,.3};
            const double cleach[]={2,47,22,1.5,8,100,1,22,2.2,12,68,.3};
            if(group%2==0) {
                for(int n=0;n<4;n++) {
                    connections[n+1].type=8;
                    connections[n+1].value.p=group==4 && n%2==0?parallel:series;
                    for(int c=0;c<3;c++) put(&components[3*n+c+1],group==2 || (group==4 && c==n%3)?0:base[3*n+c]);
                }
                *(Variant**)0x1188998=connections;
            } else {
                for(int n=0;n<12;n++) put(&components[n+13],group==3 || (group==5 && n%3==1)?0:cleach[n]);
            }
            *(Variant**)0x1188a08=components;
        }
        main_phase_prepare_entry();
        main_driver_entry();
    } else if(request.operation==584 || request.operation==585) {
        vented_load_fixture=1; struve_fixture=1;
        install(0x4011c4,to_double);
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,.001205);
        put((Variant*)0x1187adc,request.input[0]*6.283185307179586);
        put((Variant*)0x11874a8,request.input[0]*6.283185307179586/34400);
        put((Variant*)0x118717c,request.input[1]*1000/(.001205*34400*34400));
        put((Variant*)0x1187100,request.input[1]*1000/request.input[2]);
        put((Variant*)0x1187554,request.input[2]);
        double count=request.input[8];
        if(count<1 || count!=(int)count) fail(92);
        put((Variant*)0x1188534,request.input[3]*count);
        put((Variant*)0x1188504,request.input[4]*.001*count);
        put((Variant*)0x11884f4,request.input[5]/count);
        put((Variant*)0x1188524,request.input[6]*count);
        put((Variant*)0x11884e4,request.input[7]); put((Variant*)0x1188514,count);
        put((Variant*)0x1187094,request.input[9]);
        put((Variant*)0x118785c,request.input[10]);
        *(u16*)0x1187576=request.operation==584?-1:0;
        passive_entry();
    } else if(request.operation==582 || request.operation==583) {
        vented_load_fixture=1; struve_fixture=1;
        install(0x4011c4,to_double);
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,.001205);
        put((Variant*)0x1187adc,request.input[0]*6.283185307179586);
        put((Variant*)0x11874a8,request.input[0]*6.283185307179586/34400);
        put((Variant*)0x118717c,request.input[1]*1000/(.001205*34400*34400));
        put((Variant*)0x1187100,request.input[1]*1000/request.input[2]);
        put((Variant*)0x1187554,request.input[2]);
        put((Variant*)0x11870c0,request.input[3]);
        put((Variant*)0x1187534,request.input[4]);
        put((Variant*)0x11872dc,request.input[5]);
        put((Variant*)0x1187094,request.input[6]);
        put((Variant*)0x118785c,request.input[7]);
        *(u16*)0x1187576=request.operation==582?-1:0;
        *(u16*)0x11872ac=request.input[5]!=0?-1:0;
        vented_load_entry();
    } else if(request.operation==133 || request.operation==134) {
        unlined_fixture=1;
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,.001205);
        put((Variant*)0x1187adc,request.input[0]*6.283185307179586);
        put((Variant*)0x11874a8,request.input[0]*6.283185307179586/34400);
        put((Variant*)0x1187554,request.input[2]);
        put((Variant*)0x1187100,request.input[1]*1000/request.input[2]);
        put((Variant*)0x118717c,request.input[1]*1000/(.001205*34400*34400));
        *(u16*)0x1187576=request.operation==134?-1:0;
        unlined_entry();
    } else if(request.operation==132) {
        lining_setup_fixture=1;
        install(0x401190,adjusted_sqrt); install(0x4011c4,to_double);
        put((Variant*)0x1187ab8,request.input[0]*1000);
        put((Variant*)0x1187100,request.input[0]*1000/request.input[1]);
        put((Variant*)0x1187554,request.input[1]); put((Variant*)0x1187a08,request.input[2]);
        put((Variant*)0x1187950,request.input[3]); put((Variant*)0x1187360,request.input[4]);
        *(u16*)0x1187576=0;
        lining_setup_entry();
    } else if(request.operation==131) {
        radiation_fixture=1;
        put((Variant*)0x1187034,344); put((Variant*)0x1187054,1.205);
        put((Variant*)0x11874a8,request.input[0]*6.283185307179586/34400);
        put((Variant*)0x11877a4,request.input[1]); put((Variant*)0x11877b4,request.input[2]);
        int offsets[]={0x220,0x420,0x130,0x350};
        for(int i=0;i<4;i++) put((Variant*)(component_frame+0x2000-offsets[i]),request.input[3+i]);
        put((Variant*)(component_frame+0x2000-0x480),request.input[7]*3.141592653589793);
        put((Variant*)0x118772c,request.input[8]);
        radiation_entry();
    } else if(request.operation==129 || request.operation==130) {
        front_fixture=1; install(0x4011c4,to_double);
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,.001205);
        put((Variant*)0x1187adc,request.input[0]*6.283185307179586);
        put((Variant*)0x11874a8,request.input[0]*6.283185307179586/34400);
        put((Variant*)0x118783c,request.input[1]); put((Variant*)0x1187bc0,request.input[2]);
        put((Variant*)0x1187118,request.input[4]);
        put((Variant*)0x1187564,request.input[3]/request.input[4]);
        put((Variant*)0x118718c,request.input[3]/(.001205*34400*34400));
        if(request.operation==129) front_distributed_entry(); else front_lumped_entry();
    } else if(request.operation==128) {
        lined_fixture=1; struve_fixture=1;
        u32 addresses[]={0x1187320,0x118717c,0x118786c,0x1187128,0x1187a08,0x1187100,0x1187554,0x1187950};
        for(int i=0;i<8;i++) put((Variant*)addresses[i],request.input[i]);
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,.001205);
        put((Variant*)0x1187adc,request.input[0]*6.283185307179586);
        put((Variant*)0x11874a8,request.input[0]*6.283185307179586/34400);
        *(u16*)0x118728a=request.input[8]?-1:0;
        lined_entry();
    } else if(request.operation==127) {
        factor_fixture=1;
        put((Variant*)0x11878cc,request.input[0]); put((Variant*)0x1187504,request.input[1]/1000);
        *(u16*)0x1187532=request.input[2]?-1:0;
        factor_entry();
    } else if(request.operation>=123 && request.operation<=126) {
        coupling_fixture=1;
        int offsets[]={0x330,0x700,0x110,0x6f0, 0x2b0,0x690,0x80,0x680, 0x3c4,0x790,0x1a0,0x780};
        for(int i=0;i<12;i++) put((Variant*)(component_frame+0x2000-offsets[i]),request.input[i]);
        double loads[4][4]={{.03,.02,.04,-.03},{1e99,1e99,.001,.02},{.1,-.2,.01,.03},{.002,.3,.02,0}};
        int load_offsets[]={0x210,0xc0,0x6e0,0x590};
        for(int i=0;i<4;i++) put((Variant*)(component_frame+0x2000-load_offsets[i]),loads[request.operation-123][i]);
        coupling_entry();
    } else if(request.operation==121) {
        scaling_fixture=1;
        u32 addresses[]={0x1187950,0x1187650,0x11871d0,0x11878cc,0x1187158,0x11878fc,0x1187504};
        for(int i=0;i<7;i++) put((Variant*)addresses[i],request.input[i]);
        *(int*)0x11874a4=(int)request.input[7]; *(int*)0x118749c=(int)request.input[8];
        put((Variant*)0x1187960,request.input[9]); put((Variant*)0x1187704,request.input[10]);
        *(int*)0x11871e0=(int)request.input[11];
        scaling_entry();
    } else if(request.operation==122) {
        correction_fixture=1;
        put((Variant*)0x1187094,request.input[1]); *(u16*)0x11872ac=request.input[2]?-1:0;
        put((Variant*)(component_frame+0x2000-0x104),request.input[0]);
        correction_entry();
    } else if(request.operation==120) {
        passive_fixture=1; struve_fixture=1;
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,.001205);
        put((Variant*)0x1187094,request.input[7]);
        double count=request.input[6];
        put((Variant*)0x1188534,request.input[1]*count);
        put((Variant*)0x1188504,request.input[2]*.001*count);
        put((Variant*)0x11884f4,request.input[3]/count);
        put((Variant*)0x1188524,request.input[4]*count);
        put((Variant*)0x11884e4,request.input[5]); put((Variant*)0x1188514,count);
        put((Variant*)0x1187adc,request.input[0]*6.283185307179586);
        put((Variant*)0x11874a8,request.input[0]*6.283185307179586/34400);
        passive_entry();
    } else if (request.operation >= 100 && request.operation <= 115) {
        struve_fixture=1;
        if(request.operation>=104) {
            injected_driver_load=1;
            for(int i=0;i<4;i++) driver_loads[i]=request.input[8+i];
            *(unsigned char*)0xa200e9=0xe9;
            *(int*)0xa200ea=0xa20868-0xa200ee;
        }
        put((Variant*)0x1187024,34400); put((Variant*)0x1187044,0.001205);
        put((Variant*)0x1187034,344); put((Variant*)0x1187054,1.205);
        put((Variant*)0x1187094,2); put((Variant*)0x1187950,request.input[1]);
        put((Variant*)0x1187650,request.input[2]/1000); put((Variant*)0x11871d0,request.input[3]);
        put((Variant*)0x11878cc,request.input[4]); put((Variant*)0x1187158,request.input[5]);
        put((Variant*)0x11878fc,request.input[6]); put((Variant*)0x1187504,request.input[7]/1000);
        put((Variant*)0x118717c,request.input[8]*1000/(0.001205*34400*34400));
        put((Variant*)0x11870c0,request.input[9]); put((Variant*)0x1187534,request.input[10]);
        put((Variant*)0x118785c,request.input[11]); put((Variant*)0x11878e8,0.1);
        put((Variant*)0x11872b0,2.83); *(int*)0x11872a8=request.operation>=112?3:request.operation>=108?2:1;
        put(&driver_select[0],0); put(&driver_select[1],0); *(Variant**)0x1187990=driver_select;
        *(u16*)0x1187576=0; *(u16*)0x11872ac=0; *(u16*)0x1188450=0;
        *(u16*)0x118862e=(request.operation&1)?-1:0;
        *(u16*)0x118862c=(request.operation&2)?-1:0;
        put((Variant*)0x11885fc,request.input[6]); put((Variant*)0x118861c,0.0002);
        put((Variant*)0x118855c,request.input[4]); put((Variant*)0x118857c,0.0003);
        put((Variant*)0x118859c,0.001); put((Variant*)0x11885bc,0.03); put((Variant*)0x11885dc,20);
        put(&inputs[1],0); put(&inputs[2],1);
        install(0x4011c4,to_double);
        typedef void(STD *Fn)(void*,Variant*,Variant*,Variant*,Variant*);
        ((Fn)0xa1feb0)(0,&inputs[1],&inputs[2],&inputs[0],&outputs[0]);
        copy(&outputs[1],(Variant*)0x1187aa8); copy(&outputs[2],(Variant*)0x11877a4);
        for(int i=0;i<4;i++) put(&outputs[3+i],driver_values[i]);
        put(&outputs[7],driver_values[6]);
        put(&inputs[2],driver_values[4]); put(&inputs[3],driver_values[5]);
    } else if (request.operation <= 1) {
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
    } else if (request.operation == 62 || request.operation == 63) {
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
        if (request.operation == 63) {
            put(&index, 1);
            typedef void (STD *Response)(Variant *, Variant *, Variant *, Variant *);
            ((Response)0x1121850)(&index, &inputs[4], &outputs[0], &outputs[1]);
        }
    } else if (request.operation == 64 || request.operation == 65) {
        for (int n = 0; n < 9; ++n) *(Variant **)(0x1188c38 + 36*n) = active_polynomials[n];
        polynomial_vtable[1] = polynomial_vtable[2] = polynomial_reference;
        typedef void (STD *Init)(void *);
        ((Init)0x6ad620)(&polynomial_object);
        if (request.operation == 65) {
            double order = number(&inputs[0]), column = number(&inputs[1]);
            if (order < 1 || order > 8 || order != (int)order || (column != 0 && column != 1)) fail(92);
            int slot = 2 * (int)order + (int)column;
            for (int n = 0; n < 8; ++n) copy(&outputs[n], &active_polynomials[n][slot]);
            copy(&inputs[2], &active_polynomials[8][slot]);
        } else {
            *(Variant **)0x1188b34 = coefficient_selection;
            put(&coefficient_selection[2], number(&inputs[6]) ? 3 : 0);
            *(Variant **)0x1188974 = active_mode;
            copy(&active_mode[3], &inputs[1]);
            *(Variant **)0x1188a40 = coefficient_mode;
            copy(&coefficient_mode[3], &inputs[2]);
            copy(&coefficient_mode[4], &inputs[3]);
            for (u32 address = 0x1188a80; address <= 0x1188af0; address += 28)
                *(Variant **)address = active_parameters;
            copy(&active_parameters[3], &inputs[4]);
            copy(&active_parameters[4], &inputs[5]);
            typedef void (STD *Fn)(Variant *, Variant *, Variant *);
            ((Fn)0x111c790)(&inputs[0], &outputs[0], &outputs[1]);
        }
    } else if (request.operation == 66) {
        passive_fixture = 1;
        static Variant components[13], connections[5];
        static u16 series[] = {'S', 0}, parallel[] = {'P', 0};
        const double base[4][3] = {{2,47,1.5},{8,100,.8},{1,22,2.2},{12,68,.3}};
        double mask = number(&inputs[4]), enabled = number(&inputs[5]);
        if (mask < 0 || mask > 15 || mask != (int)mask ||
            enabled < 0 || enabled > 15 || enabled != (int)enabled) fail(92);
        for (int n = 0; n < 4; ++n) {
            connections[n+1].type = 8;
            connections[n+1].value.p = ((int)mask & (1 << n)) ? parallel : series;
            for (int c = 0; c < 3; ++c)
                put(&components[3*n+c+1], ((int)enabled & (1 << n)) ? base[n][c] * number(&inputs[6+c]) : 0);
        }
        *(Variant **)0x1188998 = connections;
        *(Variant **)0x1188a08 = components;
        copy((Variant *)0x11878e8, &inputs[3]);
        copy((Variant *)0x11872b0, &inputs[9]);
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
        ((Fn)0x1121f10)(&inputs[0], &outputs[0], &outputs[1], &outputs[2], &outputs[3], &inputs[1], &inputs[2]);
    } else if (request.operation == 67) {
        passive_fixture = 1;
        static Variant components[25];
        const double base[12] = {2,47,22,1.5,8,100,1,22,2.2,12,68,.3};
        const int kinds[12] = {0,1,1,2,0,1,0,1,2,0,1,2};
        double enabled = number(&inputs[4]);
        if (enabled < 0 || enabled > 4095 || enabled != (int)enabled) fail(92);
        for (int n = 0; n < 12; ++n)
            put(&components[n+13], ((int)enabled & (1 << n)) ? base[n] * number(&inputs[5+kinds[n]]) : 0);
        *(Variant **)0x1188a08 = components;
        copy((Variant *)0x11878e8, &inputs[3]);
        copy((Variant *)0x11872b0, &inputs[8]);
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
        ((Fn)0x1124680)(&inputs[0], &outputs[0], &outputs[1], &outputs[2], &outputs[3], &inputs[1], &inputs[2]);
    } else if (request.operation == 68) {
        copy((Variant *)0x1187320, &inputs[0]);
        copy((Variant *)0x118760c, &inputs[1]);
        *(u32 *)0x1187a70 = 9; /* Skip unrelated chart impedance array storage. */
        copy(&group_delay_phases[0][0], &inputs[2]);
        copy(&group_delay_phases[1][0], &inputs[3]);
        copy(&group_delay_phases[0][1], &inputs[4]);
        copy(&group_delay_phases[1][1], &inputs[5]);
        typedef void (STD *Fn)(Variant *);
        ((Fn)0x10ee6f0)(&index);
        copy(&outputs[0], (Variant *)0x11873ac);
        copy(&outputs[1], (Variant *)0x118743c);
        copy(&outputs[2], (Variant *)0x1187320);
        copy(&outputs[3], &group_delay_frequencies[0]);
        copy(&outputs[4], &group_delay_frequencies[1]);
        put(&outputs[5], group_delay_calls);
    } else fail(97);
    for (int i = 0; i < 8; ++i) result[i] = number(&outputs[i]);
    result[8] = number(&inputs[2]); result[9] = number(&inputs[3]);
    for (int i = 0; i < 10; ++i) ((double *)0x30010080)[i] = result[i];
    fail(0);
}

__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16, %esp\n call run\n ud2\n.popsection\n");
