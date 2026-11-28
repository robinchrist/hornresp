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
    *(u32 *)0x300100d4 = (u32)__builtin_return_address(0);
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
static int capture_tapped_prefix;
static int tapped_front_chamber_fixture;
static int tapped_expansion_fixture, tapped_expansion_caption;
static u16 *tapped_expansion_profile;
static unsigned char expansion_guard_frame[0x1000] __attribute__((used));
static u32 expansion_guard_stack __attribute__((used));
static int capture_ripole_prefix;
static int capture_ripole_output;
static int capture_ripole_source;
static int capture_ripole_late, source_diagnostics, ripole_filter_supplied;
static int source_phase, source_phase_stage;
static Variant source_displays[3][6];
static Variant source_limit_currents[6];
static int source_limit_enabled[6];
static int capture_compound_prefix;
static int capture_special_offset;
static int capture_paraflex_prefix;
static int capture_paraflex_mouth;
static int capture_paraflex_source;
static double paraflex_filter_magnitude, paraflex_filter_phase;
static int capture_ripole_radiation;
static unsigned char radiation_frame[0x2100] __attribute__((used));
static Variant *FAST copy(Variant *out, Variant *v) {
    put(out, number(v));
    if (capture_ripole_source && !ripole_filter_supplied && out == (Variant *)0x11889e0) {
        ripole_filter_supplied=1;
        put((Variant *)0x11889a8,paraflex_filter_magnitude);
        put(out,paraflex_filter_phase);
    }
    if(capture_special_offset==340) {
        Request *packet=(Request *)0x30010000;
        char *frame=__builtin_frame_address(1);
        if(packet->operation==346 && out==(Variant *)0x1187bd0) {
            /* Replace only inputs of the original selector for exact branch cases. */
            int offsets[]={0x4f0,0x30,0x460,0x750,0x440,0x730};
            for(int i=0;i<6;i++) put((Variant *)(frame-offsets[i]),packet->input[i+2]);
            put((Variant *)0x11877a4,packet->input[8]); put((Variant *)0x11877b4,packet->input[9]);
            put((Variant *)0x11889e0,packet->input[10]);
        }
        int cancelled=*(u16 *)0x11871e8!=0;
        if((source_phase_stage && out==(Variant *)0x1187740) ||
           (cancelled && out==(Variant *)0x11887a0)) {
            double *answer=(double *)0x30010080;
            u32 globals[]={0x118744c,0x11879a8,0x1187740,0x118745c,0x11877a4,0x11877b4};
            int offsets[]={0x4f0,0x30,0x460,0x750};
            for(int i=0;i<6;i++) answer[i]=number((Variant *)globals[i]);
            for(int i=0;i<4;i++) answer[6+i]=number((Variant *)(frame-offsets[i]));
            fail(0);
        }
    }
    if(capture_special_offset==324 && out==(Variant *)0x1187cf8) {
        char *frame=__builtin_frame_address(1);
        int offsets[]={0x4f0,0x30,0x460,0x750,0x500,0x6c0};
        for(int i=0;i<6;i++) ((double *)0x30010080)[i]=number((Variant *)(frame-offsets[i]));
        ((double *)0x30010080)[6]=number((Variant *)0x11877a4);
        ((double *)0x30010080)[7]=number((Variant *)0x11877b4);
        ((double *)0x30010080)[8]=number((Variant *)0x1188b10);
        ((double *)0x30010080)[9]=number((Variant *)0x1188b40);
        fail(0);
    }
    if(source_phase && out==(Variant *)0x118745c) source_phase_stage=1;
    if(source_phase && source_phase_stage && out==(Variant *)0x1187740) {
        char *frame=__builtin_frame_address(1);
        ((double *)0x30010080)[0]=number(out);
        ((double *)0x30010080)[1]=number((Variant *)0x118745c);
        if(capture_ripole_source) {
            int offsets[]={0x3e0,0x6b0,0x3a0,0x680,0x6e0,0x1f0};
            for(int i=0;i<6;i++) ((double *)0x30010080)[2+i]=number((Variant *)(frame-offsets[i]));
        }
        ((double *)0x30010080)[8]=number((Variant *)0x118744c);
        ((double *)0x30010080)[9]=number((Variant *)0x11877a4);
        fail(0);
    }
    if (capture_ripole_radiation && out == (Variant *)(radiation_frame+0x2000-0x3f0)) {
        ((double *)0x30010080)[0] = number(out);
        fail(0);
    }
    if (capture_tapped_prefix && __builtin_return_address(0) == (void *)0x10e8f76) {
        char *frame = __builtin_frame_address(1);
        int offsets[] = {0xe0, 0x3f4, 0x860, 0x2d0, 0xa0, 0x810, 0x130, 0x890};
        for (int i = 0; i < 8; ++i)
            ((double *)0x30010080)[i] = number((Variant *)(frame - offsets[i]));
        ((double *)0x30010080)[8] = *(u16 *)0x1187cda != 0;
        fail(0);
    }
    if (capture_ripole_prefix && __builtin_return_address(0) == (void *)0x1168ecb) {
        char *frame = __builtin_frame_address(1);
        if (capture_ripole_source) return out;
        if (capture_ripole_output) {
            /* Supply a source voltage equal to total Z, giving unit driver Q. */
            put((Variant *)(frame-0x334), number((Variant *)(frame-0x4f0)) + number((Variant *)(frame-0x304)));
            put((Variant *)(frame-0x620), number((Variant *)(frame-0x80)) + number((Variant *)(frame-0x5f0)));
            put((Variant *)(frame-0xa0), 0); put((Variant *)(frame-0x2f4), 0);
            return out;
        }
        int offsets[] = {0x4f0, 0x80, 0x304, 0x5f0, 0x314, 0x600, 0x284, 0x580};
        for (int i = 0; i < 8; ++i)
            ((double *)0x30010080)[i] = number((Variant *)(frame - offsets[i]));
        fail(0);
    }
    if (capture_ripole_late && !source_phase && out == (Variant *)0x1187cf8) {
        char *frame=__builtin_frame_address(1);
        if (source_diagnostics) {
            int offsets[]={0x530,0x650,0x3c0,0x2a4,0x490,0x20};
            for(int i=0;i<6;i++) ((double *)0x30010080)[i]=number((Variant *)(frame-offsets[i]));
            ((double *)0x30010080)[6]=number((Variant *)0x11877a4);
            ((double *)0x30010080)[7]=number((Variant *)0x11877b4);
            ((double *)0x30010080)[8]=*(int *)0x118844c;
            ((double *)0x30010080)[9]=number(out);
        } else {
            int offsets[]={0x324,0x610,0x6e0,0x1f0,0x5a0,0x100,0x3a0,0x680,0x490,0x20};
            for(int i=0;i<10;i++) ((double *)0x30010080)[i]=number((Variant *)(frame-offsets[i]))*(i>=8?1e6:1);
        }
        fail(0);
    }
    if (capture_ripole_output && !capture_ripole_late && __builtin_return_address(0) == (void *)0x1169aff) {
        char *frame = __builtin_frame_address(1);
        int offsets[] = {0x324, 0x610, 0x6e0, 0x1f0, 0x5a0, 0x100, 0x3a0, 0x680, 0x490, 0x20};
        for (int i = 0; i < 10; ++i)
            ((double *)0x30010080)[i] = number((Variant *)(frame - offsets[i]));
        fail(0);
    }
    if (capture_compound_prefix && __builtin_return_address(0) == (void *)0x10de729) {
        char *frame = __builtin_frame_address(1);
        int offsets[] = {0xb0, 0x294, 0x590, 0x1f0};
        for (int i = 0; i < 4; ++i)
            ((double *)0x30010080)[i] = number((Variant *)(frame - offsets[i]));
        fail(0);
    }
    void *return_pc = __builtin_return_address(0);
    if (capture_paraflex_prefix &&
        (return_pc == (void *)0x11448ab || return_pc == (void *)0x114d333 ||
         return_pc == (void *)0x115633c || return_pc == (void *)0x115fa76)) {
        char *frame = __builtin_frame_address(1);
        if (capture_paraflex_source) {
            /* Supply prepared filter transfer after the native entry initialized it. */
            put((Variant *)0x11889a8,paraflex_filter_magnitude);
            put((Variant *)0x11889e0,paraflex_filter_phase);
            return out;
        }
        if (capture_paraflex_mouth) {
            u32 targets[] = {0x1146e39, 0x114f8c1, 0x115885e, 0x1161f98};
            int flow_offsets[4][2] = {{0x2c0, 0x5f0}, {0x2d0, 0x620},
                                      {0x300, 0x6e0}, {0x330, 0x760}};
            put((Variant *)(frame-flow_offsets[capture_paraflex_prefix-1][0]), 1e-6);
            put((Variant *)(frame-flow_offsets[capture_paraflex_prefix-1][1]), 0);
            /* Continue at original mouth binding with unit cgs Q, bypassing source physics. */
            ((volatile u32 *)__builtin_frame_address(0))[1] = targets[capture_paraflex_prefix-1];
            return out;
        }
        int offsets[4][4] = {{0xe0, 0x454, 0x950, 0x310}, {0xe0, 0x474, 0x990, 0x330},
                             {0xe0, 0x504, 0xab0, 0x3a0}, {0xe0, 0x534, 0xb90, 0x3d0}};
        for (int i = 0; i < 4; ++i)
            ((double *)0x30010080)[i] = number((Variant *)(frame - offsets[capture_paraflex_prefix-1][i]));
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
static int topology_dispatch_fixture;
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
    if (r == 0) {
        *(u32 *)0x30010110=(u32)__builtin_return_address(0);
        if (((Request *)0x30010000)->operation==347) {
            double *answer=(double *)0x30010080;
            u32 globals[]={0x118744c,0x11879a8,0x1187740,0x118745c,0x11877a4,0x11877b4};
            for(int i=0;i<6;i++) answer[i]=number((Variant *)globals[i]);
            answer[6]=(u32)__builtin_return_address(0);
            answer[7]=*(u16 *)0x11871e8!=0;
            fail(0);
        }
        fail(93);
    }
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
static int STD dispatch_string_compare(void *a, void *b);
static short STD equal(Variant *right, Variant *left) {
    if ((capture_paraflex_prefix || capture_ripole_source) && (right->type & 0xfff) == 8 && (left->type & 0xfff) == 8) {
        void *r = right->type & 0x4000 ? *(void **)right->value.p : right->value.p;
        void *l = left->type & 0x4000 ? *(void **)left->value.p : left->value.p;
        return dispatch_string_compare(l, r) == 0 ? -1 : 0;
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
    if(capture_special_offset && base==10) {
        void *pc=__builtin_return_address(0);
        char *frame=__builtin_frame_address(1);
        if(capture_special_offset==320 && exponent==5 && pc==(void *)0x1139ad1) {
            int offsets[]={0x374,0x670,0x4e0,0x20,0x620,0x110,0x240,0x550,0x560,0xb0};
            for(int i=0;i<10;i++) ((double *)0x30010080)[i]=number((Variant *)(frame-offsets[i]));
            fail(0);
        }
        if((capture_special_offset==321 || capture_special_offset==325) && exponent==-7) {
            int offsets[]={0x374,0x670,0x4e0,0x20,0x4f0,0x30,0x460,0x750,0x304,0x610};
            if(capture_special_offset==325) {
                int pressure_offsets[]={0x4f0,0x30,0x6b0,0x180,0x630,0x120,0x1f0,0x4d0,0x130,0x400};
                for(int i=0;i<10;i++) offsets[i]=pressure_offsets[i];
            }
            for(int i=0;i<10;i++) ((double *)0x30010080)[i]=number((Variant *)(frame-offsets[i]));
            fail(0);
        }
        if(exponent==6) return 1e6;
        if(exponent==-7) return 1e-7;
    }

    if (capture_compound_prefix && base == 10 && exponent == 5 &&
        __builtin_return_address(0) == (void *)0x10de73d) {
        char *frame = __builtin_frame_address(1);
        int offsets[] = {0xb0, 0x294, 0x590, 0x1f0};
        for (int i = 0; i < 4; ++i)
            ((double *)0x30010080)[i] = number((Variant *)(frame-offsets[i]));
        fail(0);
    }
    /* This helper is used only for observed original constant powers. */
    if (base == 10 && exponent == -99) return 1e-99;
    if (base == 10 && exponent == -15) return 1e-15;
    if (base == 10 && exponent == -12) return 1e-12;
    if (base == 10 && exponent == 300 && gamma_fixture) return 1e300;
    if (base == 10 && exponent == -100 && bessel_sequence_fixture) return 1e-100;
    if (base == 10 && exponent == -6 && (linkwitz_design_fixture || capture_paraflex_source || capture_ripole_source)) return 1e-6;
    if (base == 10 && exponent == 99 && topology_dispatch_fixture) return 1e99;
    if (base == 10 && exponent == -4 && topology_dispatch_fixture) return 1e-4;
    if (base == 10 && exponent == 3 && (capture_paraflex_source || capture_ripole_source)) return 1e3;
    if (base == 10 && exponent == 5 && (capture_paraflex_source || capture_ripole_source)) return 1e5;
    if (base == 10 && exponent == -5 && (capture_paraflex_source || capture_ripole_source)) return 1e-5;
    if (base == 10 && exponent == -3 && (capture_paraflex_source || capture_ripole_source)) return 1e-3;
    if (base == 10 && exponent == 6 && (capture_paraflex_mouth || capture_ripole_late)) return 1e6;
    if (base == 10 && exponent == -7 && capture_paraflex_mouth) {
        if(source_phase) return 1e-7;
        char *frame = __builtin_frame_address(1);
        int offsets[4][4] = {{0x8c0, 0x2b0, 0x190, 0x530}, {0x8f0, 0x2b0, 0x4a4, 0x850},
                             {0xa00, 0x2e0, 0x534, 0x940}, {0xab0, 0x310, 0x920, 0x180}};
        for (int i = 0; i < 4; ++i)
            ((double *)0x30010080)[i] = number((Variant *)(frame-offsets[capture_paraflex_prefix-1][i]));
        if (capture_paraflex_source) {
            int flow_offsets[4][2] = {{0x2c0,0x5f0},{0x2d0,0x620},{0x300,0x6e0},{0x330,0x760}};
            for (int i=0;i<2;i++) ((double *)0x30010080)[4+i] =
                number((Variant *)(frame-flow_offsets[capture_paraflex_prefix-1][i]));
        }
        if (capture_paraflex_source) {
            ((double *)0x30010080)[6]=*(int *)0x118844c;
            for(int i=0;i<3;i++) ((double *)0x30010080)[7+i]=number(&source_limit_currents[1+i]);
        }
        fail(0);
    }
    *(double *)0x30010100 = base; *(double *)0x30010108 = exponent;
    *(u32 *)0x30010110 = (u32)__builtin_return_address(0);
    fail(94);
}
static Variant *STD design_round(Variant *out, Variant *value, int digits) {
    double x=number(value),scale,result;
    if(digits < 0 || digits > 3 || x < -1e18 || x > 1e18) fail(92);
    scale=digits==0?1:digits==1?10:digits==2?100:1000;
    x=x*scale;
    __asm__ volatile("fldl %1; frndint; fstpl %0" : "=m"(result) : "m"(x) : "st");
    return put(out,result/scale);
}

static Variant *STD rounded_fixture(Variant *out, Variant *value, int digits) {
    double x = number(value);
    if(capture_special_offset) return design_round(out,value,digits);
    if ((capture_paraflex_source || capture_ripole_source) && digits == 2 && x >= 0 && x <= 1000 && x*4 == (int)(x*4))
        return copy(out,value);
    /* Only exact binary inputs unchanged by the two observed decimal rounds. */
    if (!linkwitz_design_fixture || (digits != 1 && digits != 2) || x < 0 || x > 1000 ||
        (digits == 1 ? x * 2 != (int)(x * 2) : x * 4 != (int)(x * 4))) fail(92);
    return copy(out, value);
}
static Variant *STD variant_power(Variant *out, Variant *right, Variant *left) {
    double base = number(left), exponent = number(right), result;
    if (exponent == 2) return put(out, base * base);
    if (base <= 0) { *(double *)0x30010100=base; *(double *)0x30010108=exponent; *(u32 *)0x30010110=(u32)__builtin_return_address(0); fail(94); } /* shortcut: only positive bases beyond squares; extend when a traced caller needs more. */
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
    if ((capture_tapped_prefix || capture_ripole_prefix || capture_compound_prefix || capture_paraflex_prefix) && template_data == (void *)0x49a200 && type == 12) {
        *(Variant **)((char *)descriptor+12)=source_limit_currents;
        return;
    }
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

static u32 horn_arrays[4][6];
static Variant horn_areas[4], horn_lengths[4], horn_forward_areas[4], horn_forward_lengths[4];
static Variant *STD horn_array_lock(Variant **out, Variant *array) {
    if (array != (Variant *)horn_arrays[0] && array != (Variant *)horn_arrays[1] &&
        array != (Variant *)horn_arrays[2] && array != (Variant *)horn_arrays[3]) fail(95);
    *out = array;
    return array;
}
static void STD horn_array_unlock(void *array) { (void)array; }
static Variant *STD horn_round(Variant *out, Variant *value, int digits) {
    if (digits != 12) fail(92);
    double scaled = number(value) * 1e12, rounded;
    __asm__ volatile("fldl %1; frndint; fstpl %0" : "=m"(rounded) : "m"(scaled) : "st");
    return put(out, rounded / 1e12);
}
static void *horn_vtable[206], *horn_control_vtable[41], *horn_array_vtable[17];
static void **horn_object = horn_vtable, **horn_control = horn_control_vtable, **horn_control_array = horn_array_vtable;
static double horn_text_parameter;
static void *STD horn_get_controls(void *self) {
    if (self != &horn_object) fail(95);
    return &horn_control_array;
}
static int STD horn_get_control(void *self, int index, void **out) {
    if (self != &horn_control_array || index != 11) fail(95);
    *out = &horn_control;
    return 0;
}
static int STD horn_get_text(void *self, void **out) {
    if (self != &horn_control) fail(95);
    *out = &horn_text_parameter;
    return 0;
}
static void *STD horn_obj_set(void **out, void *value) { *out = value; return value; }
static double STD horn_text_number(void *text) {
    if (text != &horn_text_parameter) fail(95);
    return horn_text_parameter;
}
static void horn_install_text(double value) {
    horn_text_parameter = value;
    horn_vtable[205] = horn_get_controls;
    horn_array_vtable[16] = horn_get_control;
    horn_control_vtable[40] = horn_get_text;
    *(void **)0x11890b4 = &horn_object;
    install(0x4010e4, horn_obj_set); install(0x401214, horn_text_number);
    install(0x4012ec, release); install(0x4012e8, release);
    install(0x401060, release_list);
}

/* A deliberately narrow numeric-control fixture for the original load dispatcher.
 * It supplies already parsed input fields, not a Windows control implementation. */
typedef struct { void **vtable; int index; } NumericControl;
static void *dispatch_vtable[211], *dispatch_label_vtable[21];
static void **dispatch_object = dispatch_vtable, **dispatch_labels = horn_array_vtable;
static NumericControl dispatch_controls[64], dispatch_captions[64];
static double dispatch_values[64];
static u16 dispatch_zero[] = {'0', 0};
static u16 dispatch_con[] = {'C','o','n',0};
static u16 dispatch_exp[] = {'E','x','p',0};
static u16 dispatch_par[] = {'P','a','r',0};
static u16 dispatch_cyl[] = {'C','y','l',0};
static u16 dispatch_l45[] = {'L','4','5',0};
static u16 *dispatch_profile;
static u16 *dispatch_loop_profiles[2];
static int dispatch_segment_count;
static u16 *dispatch_neck_profile;
static int dispatch_neck_enabled;
static u32 dispatch_neck_caption = 0x45cffc;
static void *STD dispatch_get_controls(void *self) {
    if (self != &dispatch_object) fail(95);
    return &horn_control_array;
}
static void *STD dispatch_get_labels(void *self) {
    if (self != &dispatch_object) fail(95);
    return &dispatch_labels;
}
static int STD dispatch_get_control(void *self, int index, void **out) {
    if (self != &horn_control_array && self != &dispatch_labels) fail(94);
    if (index < 0 || index >= 64) fail(160+index);
    *out = self == &horn_control_array ? &dispatch_controls[index] : &dispatch_captions[index];
    return 0;
}
static int STD dispatch_get_text(NumericControl *self, void **out) {
    if (self < dispatch_controls || self >= dispatch_controls + 64) fail(95);
    *out = &dispatch_values[self->index];
    return 0;
}
static int STD dispatch_get_caption(NumericControl *self, void **out) {
    if (self < dispatch_captions || self >= dispatch_captions + 64) fail(95);
    if(tapped_expansion_fixture && self->index==29) {
        *out=tapped_expansion_caption?(void *)0x457d00:dispatch_con; return 0;
    }
    if (dispatch_neck_profile && self->index == 29) {
        *out = dispatch_neck_enabled ? (void *)dispatch_neck_caption : dispatch_con; return 0;
    }
    if (dispatch_neck_profile && self->index == 32) { *out = dispatch_neck_profile; return 0; }
    if (capture_paraflex_prefix && (self->index == 32 || self->index == 33)) {
        *out = dispatch_loop_profiles[self->index-32];
        return 0;
    }
    *out = self->index == 18 && dispatch_segment_count == 3 && capture_tapped_prefix ? dispatch_l45 : dispatch_profile;
    return 0;
}
static double STD dispatch_text_number(double *text) {
    if (text < dispatch_values || text >= dispatch_values + 64) fail(95);
    return *text;
}
static void *FAST dispatch_string_move(void **out, void *source) { *out = source; return source; }
static void *STD dispatch_int_string(short value) {
    if (value != 0) fail(95);
    return dispatch_zero;
}
static void STD dispatch_fixed_assign(int length, u16 *out, u16 *value) {
    if (!capture_paraflex_prefix || length != 3 ||
        (out != (u16 *)0x1187ce2 && out != (u16 *)0x1187ce8)) fail(95);
    for (int i = 0; i < 3; ++i) out[i] = value[i];
}
static u16 *STD dispatch_fixed_string(int length, u16 *value) {
    if(tapped_expansion_fixture && length==3 && value==(u16 *)0x1187cdc)
        return tapped_expansion_profile;
    if (!capture_paraflex_prefix || length != 3 ||
        (value != (u16 *)0x1187ce2 && value != (u16 *)0x1187ce8)) fail(95);
    return dispatch_loop_profiles[value == (u16 *)0x1187ce2 ? 0 : 1];
}
static int STD dispatch_string_compare(void *a, void *b) {
    if ((double *)a >= dispatch_values && (double *)a < dispatch_values + 64)
        return *(double *)a == 0 && b == dispatch_zero ? 0 : 1;
    if ((double *)b >= dispatch_values && (double *)b < dispatch_values + 64)
        return *(double *)b == 0 && a == dispatch_zero ? 0 : 1;
    u16 *first = a, *second = b;
    for (int i = 0; i < 8; ++i) {
        if (first[i] != second[i]) return first[i] < second[i] ? -1 : 1;
        if (!first[i]) return 0;
    }
    fail(95);
}
static Variant *STD dispatch_left_chars(Variant *out, Variant *value, int count) {
    if (count != 3 || value->type != 9 || value->value.p != &dispatch_controls[0]) fail(95);
    return put(out, dispatch_values[0]);
}
static void dispatch_setup(Request *request) {
    topology_dispatch_fixture = 1;
    dispatch_vtable[205] = dispatch_get_controls;
    dispatch_vtable[210] = dispatch_get_labels;
    horn_array_vtable[16] = dispatch_get_control;
    horn_control_vtable[40] = dispatch_get_text;
    dispatch_label_vtable[20] = dispatch_get_caption;
    for (int i = 0; i < 64; ++i) {
        dispatch_controls[i].vtable = horn_control_vtable; dispatch_controls[i].index = i;
        dispatch_captions[i].vtable = dispatch_label_vtable; dispatch_captions[i].index = i;
    }
    *(void **)0x11890b4 = &dispatch_object;
    install(0x4010e4, horn_obj_set); install(0x401214, dispatch_text_number);
    install(0x4012ec, release); install(0x4012e8, release);
    install(0x401060, release_list); install(0x401238, release_list);
    install(0x40122c, dispatch_string_move);
    install(0x4012a8, dispatch_string_move); install(0x401144, dispatch_string_compare);
    install(0x401008, dispatch_int_string); install(0x40129c, dispatch_left_chars);
    install(0x4011c4, to_double);
    int count = request->operation == 111 || request->operation == 121 || request->operation == 122 || request->operation == 124 || request->operation == 125 || request->operation == 140 || request->operation == 141 || (request->operation >= 160 && request->operation <= 163) || (request->operation >= 170 && request->operation <= 173) || (request->operation >= 150 && request->operation <= 153) ? 4 : 3;
    dispatch_segment_count = count;
    double frequency = request->input[count == 4 ? 10 : 8];
    int stubbed = request->operation >= 130 && request->operation <= 132;
    double space = stubbed || tapped_front_chamber_fixture ? 2 : request->input[count == 4 ? 11 : 9];
    dispatch_values[0] = space;
    for (int i = 0; i < count; ++i) {
        dispatch_values[4+i*4] = request->input[1+i];
        dispatch_values[5+i*4] = request->input[2+i];
        dispatch_values[6+i*4] = request->input[(count == 4 ? 6 : 5)+i];
    }
    int profile = capture_compound_prefix || capture_paraflex_prefix ? (int)request->input[0] : stubbed ? request->operation - 130 : count == 4 ? 0 : (int)request->input[11];
    int loop_code = -1;
    if (capture_paraflex_prefix && profile >= 3) {
        loop_code = profile/3-1;
        if (loop_code > 15) fail(95);
        profile %= 3;
    }
    if (profile < 0 || profile > 2 || (!stubbed && count != 4 && profile != request->input[11])) fail(95);
    dispatch_profile = profile == 0 ? dispatch_con : profile == 1 ? dispatch_exp : dispatch_par;
    if (capture_paraflex_prefix) {
        u16 *profiles[] = {dispatch_con, dispatch_exp, dispatch_par, dispatch_cyl};
        dispatch_loop_profiles[0] = loop_code < 0 ? dispatch_profile : profiles[loop_code%4];
        dispatch_loop_profiles[1] = loop_code < 0 ? dispatch_profile : profiles[loop_code/4];
    }
    int mode = (int)request->input[0];
    u32 flag = mode == 1 ? 0x1188418 : mode == 2 ? 0x118841a : mode == 3 ? 0x118841c : 0;
    if (stubbed) {
        if (mode < 1 || mode > 4) fail(95);
        *(u32 *)0x1188424 = mode;
        *(u32 *)0x11886dc = request->input[7] != 0 ? 3 : request->input[6] != 0 ? 2 : 1;
        dispatch_values[16] = request->input[9];
        dispatch_values[17] = request->input[10];
        dispatch_values[18] = request->input[11];
    } else if (!capture_tapped_prefix && !capture_compound_prefix && !capture_paraflex_prefix) {
        if (mode && !flag) fail(95);
        if (flag) *(u16 *)flag = 0xffff;
    }
    put((Variant *)0x1187320, frequency);
    put((Variant *)0x1187024, 34400); put((Variant *)0x1187044, .001205);
    put((Variant *)0x1187094, space ? space : 4);
    if (tapped_front_chamber_fixture) {
        double volume = request->input[0], area = request->input[count == 4 ? 11 : 9];
        put((Variant *)0x1187acc, volume); put((Variant *)0x1187118, area);
        put((Variant *)0x1187564, area ? volume/area : 0);
        put((Variant *)0x1187544, 0); put((Variant *)0x11870f0, 0);
        put((Variant *)0x1187554, 0); put((Variant *)0x1187ab8, 0);
    }
    struve_fixture = 1;
}

static void prepare_source(Request *request) {
        put((Variant *)0x1187950,100); put((Variant *)0x1187650,request->input[1]/1000);
        put((Variant *)0x11871d0,request->input[2]); put((Variant *)0x11878cc,request->input[3]);
        put((Variant *)0x1187158,request->input[4]); put((Variant *)0x11878fc,request->input[5]);
        put((Variant *)0x1187504,request->input[6]/1000); put((Variant *)0x11872b0,request->input[7]);
        put((Variant *)0x11878e8,request->input[8]);
        paraflex_filter_magnitude=request->input[10]; paraflex_filter_phase=request->input[11];
        int flags=(int)request->input[9];
        *(u16 *)0x1187532=flags&1?-1:0; *(u16 *)0x118862e=flags&2?-1:0;
        *(u16 *)0x118862c=flags&4?-1:0;
        put((Variant *)0x1187a34,1); put((Variant *)0x1187970,flags&8?2:1);
        put((Variant *)0x1187714,flags&8?3:1);
        put((Variant *)0x11889a8,request->input[10]); put((Variant *)0x11889e0,request->input[11]);
        put((Variant *)0x11885fc,request->input[5]); put((Variant *)0x118861c,.0002);
        put((Variant *)0x118855c,request->input[3]); put((Variant *)0x118857c,.0003);
        put((Variant *)0x118859c,.001); put((Variant *)0x11885bc,.03); put((Variant *)0x11885dc,20);
        *(int *)0x11872a8=flags&32?2:flags&64?3:1;
        source_diagnostics=flags&4096;
        source_phase=flags&8192;
        if(source_phase) {
            *(Variant **)0x1188784=source_displays[0];
            *(Variant **)0x118873c=source_displays[1];
            *(Variant **)0x1188720=source_displays[2];
            *(int *)0x1187cf4=flags&16384?3:flags&512?2:1;
            put((Variant *)0x1187034,344); put((Variant *)0x1187054,1.205);
            put((Variant *)0x118772c,0);
        }
        if(flags&128) {
            int selector=(flags>>16)&7;
            if(selector>5) fail(95);
            double thresholds[]={100,50,10,80,5};
            u32 addresses[]={0x1188468,0x11884b4,0x118842c,0x1187794,0x1187be0};
            if(selector) thresholds[selector-1]=.001;
            for(int i=0;i<5;i++) {put((Variant *)addresses[i],thresholds[i]); source_limit_enabled[i+1]=1;}
            *(int **)0x11884a8=source_limit_enabled;
            *(u16 *)0x1188450=-1;
            *(int *)0x11874a4=*(int *)0x118749c=1;
            put((Variant *)0x1187960,1); put((Variant *)0x1187704,1);
        }
        if(flags&(1024|2048)) {
            static Variant components[25],connections[5];
            static u16 series[]={'S',0};
            const double base[]={2,47,1.5,8,100,.8,1,22,2.2,12,68,.3};
            const double cleach[]={2,47,22,1.5,8,100,1,22,2.2,12,68,.3};
            *(u16 *)0x11889a6=-1; *(int *)0x11889f0=flags&2048?4:3;
            if(flags&1024) {
                for(int n=0;n<4;n++) {connections[n+1].type=8;connections[n+1].value.p=series;
                    for(int c=0;c<3;c++) put(&components[3*n+c+1],base[3*n+c]);}
                *(Variant **)0x1188998=connections;
            } else for(int n=0;n<12;n++) put(&components[n+13],cleach[n]);
            *(Variant **)0x1188a08=components;
        }
}

static __attribute__((naked,noreturn)) void ripole_radiation_entry(void) {
    __asm__ volatile("mov $radiation_frame+0x2000,%ebp; mov 0x401018,%esi; mov 0x4011a0,%edi; mov 0x401270,%ebx; jmp 0x116cbdf");
}

static __attribute__((naked)) void expansion_guard_return(void) {
    __asm__ volatile("mov expansion_guard_stack,%esp; pop %edi; pop %esi; pop %ebx; pop %ebp; ret");
}
static __attribute__((naked)) void expansion_guard_entry(void *object) {
    __asm__ volatile("push %ebp; push %ebx; push %esi; push %edi; mov %esp,expansion_guard_stack;"
                     "mov 20(%esp),%eax; mov $expansion_guard_frame+0x800,%ebp; mov %eax,8(%ebp); jmp 0x79db10");
}

static __attribute__((naked,noreturn)) void main_rear_phase_entry(void) {
    __asm__ volatile("mov $radiation_frame+0x2000,%ebp; mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp 0x10e2009");
}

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

void run(void) {
    setup();
    Request request = *(Request *)0x30010000;
    Variant inputs[12] = {0}, outputs[8] = {0}, index = {0};
    double result[10] = {0};
    for (int i = 0; i < 12; ++i) put(&inputs[i], request.input[i]);
    put(&index, 0);
    if(request.operation>=230 && request.operation<=232) {
        /* Vtc,Atc,Ap1,Lp1,Ap2,Lexp,f,profile0..4(4=Lrc),captionAp1. */
        capture_tapped_prefix=tapped_front_chamber_fixture=tapped_expansion_fixture=1;
        int count=request.operation==230?3:4;
        Request geometry={0}; geometry.operation=request.operation-107;
        double areas[]={100,200,400,500,600},lengths[]={30,25,50,40};
        geometry.input[0]=request.input[0];
        for(int i=0;i<=count;i++) geometry.input[1+i]=areas[i];
        for(int i=0;i<count;i++) geometry.input[(count==4?6:5)+i]=lengths[i];
        geometry.input[count==4?10:8]=request.input[6];
        geometry.input[count==4?11:9]=request.input[1]; dispatch_setup(&geometry);
        int profile=(int)request.input[7]; if(profile<0 || profile>4 || profile!=request.input[7]) fail(95);
        static u16 lrc[]={'L','r','c',0};
        u16 *profiles[]={dispatch_con,dispatch_exp,dispatch_par,dispatch_cyl,lrc};
        tapped_expansion_profile=profiles[profile]; tapped_expansion_caption=request.input[8]!=0;
        dispatch_values[28]=request.input[4]; dispatch_values[29]=request.input[2];
        dispatch_values[30]=request.input[0]; dispatch_values[31]=request.input[5];
        dispatch_values[32]=request.input[3]; dispatch_values[33]=request.input[1];
        install(0x401100,dispatch_fixed_string); install(0x4012fc,expansion_guard_return);
        expansion_guard_entry(&dispatch_object);
        put((Variant *)0x11870f0,request.input[2]);put((Variant *)0x1187544,request.input[3]);
        put((Variant *)0x1187ab8,1000*request.input[4]);put((Variant *)0x1187554,request.input[5]);
        put((Variant *)0x1187100,request.input[5]?1000*request.input[4]/request.input[5]:0);
        put((Variant *)0x11870c0,0);put((Variant *)0x1187534,0);
        *(u16 *)(request.operation==232?0x118842a:0x1188428)=-1;
        put((Variant *)0x1187950,100);
        typedef void (STD *Fn)(void);((Fn)0x10e4180)();fail(99);
    } else if (request.operation == 220) {
        /* Rear outward Qre/im, unfiltered voltage reference re/im, closed-first-caption flag. */
        source_phase=1;
        int offsets[]={0x130,0x350,0x310,0x520};
        for(int i=0;i<4;i++) put((Variant *)(radiation_frame+0x2000-offsets[i]),request.input[i]);
        put((Variant *)(radiation_frame+0x2000-0x530),1);
        *(u16 *)0x1187662=request.input[4]?-1:0;
        main_rear_phase_entry();
    } else if (request.operation == 142) {
        /* f, first/rear power, second/front power, signed Qfirst/Qsecond, space, spacing, c, rho. */
        capture_ripole_radiation = 1;
        put((Variant *)0x1187034, request.input[9]/100);
        put((Variant *)0x1187054, request.input[10]*1000);
        put((Variant *)0x11877a4, request.input[2]); put((Variant *)0x11877b4, request.input[1]);
        put((Variant *)0x11874a8, 6.2831853071795864769*request.input[0]/request.input[9]);
        put((Variant *)0x118772c, request.input[8]);
        put((Variant *)(radiation_frame+0x2000-0x570), request.input[7]*3.1415926535897932385);
        int offsets[] = {0x6e0, 0x1f0, 0x3a0, 0x680};
        for (int i = 0; i < 4; ++i)
            put((Variant *)(radiation_frame+0x2000-offsets[i]), request.input[3+i]);
        ripole_radiation_entry();
    } else if(request.operation==348) {
        run_offset_classifier(&request);
    } else if(request.operation==320 || request.operation==321 || request.operation==324 ||
       request.operation==325 || (request.operation>=330 && request.operation<=335) ||
       (request.operation>=340 && request.operation<=347)) {
        /* f,terminationMode,driverEntry,lineProfile,portProfile,Vrc,Lrc,Rleak,extra,Ap,Lp,Atc */
        int output_packet=request.operation>=340;
        int selector_packet=request.operation==346;
        int zero_packet=request.operation==347;
        capture_special_offset=output_packet?340:request.operation>=330?324:request.operation;
        int source_packet=request.operation>=330;
        Request driver=request;
        if(source_packet) {
            int code=selector_packet?1:zero_packet?request.input[5]-1:request.operation-(output_packet?340:330);
            double f=selector_packet || zero_packet?100:request.input[0];
            request=(Request){324,{f,1+code%3,1+code/3,0,0,0,0,0,0,80,10,0}};
            if(selector_packet) driver=(Request){0,{f,80,.0003,6,15,2,.5,2.83,.1,0,1,0}};
            if(zero_packet) driver=(Request){0,{f,80,.0003,6,15,2,.5,0,.1,0,1,0}};
            if(output_packet) driver.input[9]=(int)driver.input[9]|8192;
        }
        capture_compound_prefix=1;
        Request geometry={150,{(int)request.input[3]%3,100,200,400,500,600,30,25,50,40,request.input[0],2}};
        dispatch_setup(&geometry);
        if(request.input[3]==3) for(int i=0;i<4;i++) {dispatch_values[4+4*i]=100;dispatch_values[5+4*i]=100;}
        if(!source_packet) driver=(Request){0,{request.input[0],80,.0003,6,15,2,.5,2.83,.1,0,1,0}};
        prepare_source(&driver);capture_paraflex_source=1;capture_ripole_source=1;
        if(output_packet) {
            Request *packet=(Request *)0x30010000;
            double spacing=(int)driver.input[9]&(1<<20)?175:0;
            if(selector_packet) {
                *(int *)0x1187cf4=(int)packet->input[0];
                spacing=packet->input[1];
                put((Variant *)0x118745c,packet->input[11]);
                put((Variant *)0x118744c,.125);
            }
            if(zero_packet) {
                *(int *)0x1187cf4=(int)packet->input[4];
                spacing=packet->input[6];
                u32 globals[]={0x118744c,0x11879a8,0x1187740,0x118745c};
                for(int i=0;i<4;i++) put((Variant *)globals[i],packet->input[i]);
            }
            put((Variant *)0x118772c,spacing);
        }
        *(unsigned char*)0x1134990=0x55;*(unsigned char*)0x1134991=0x8b;*(unsigned char*)0x1134992=0xec;
        *(int*)0x11876b8=(int)request.input[1];
        *(u16*)((int)request.input[2]%10==1?0x1188418:0x118841a)=-1;
        if(request.input[2]>=10) dispatch_values[18]=0;
        if(request.input[5]>0 && request.input[6]>0) *(u16*)0x11876a6=-1;
        put((Variant*)0x1187100,request.input[6]>0?1000*request.input[5]/request.input[6]:0);
        put((Variant*)0x1187554,request.input[6]);
        put((Variant*)0x118785c,request.input[7]);
        *(u16*)0x11872ac=request.input[8]?-1:0;
        put((Variant*)0x11870c0,request.input[9]);
        put((Variant*)0x1187534,request.input[10]);
        put((Variant*)0x1187118,request.input[11]);
        put((Variant*)0x1188534,request.input[9]);
        put((Variant*)0x1188524,2);put((Variant*)0x1188504,.08);
        put((Variant*)0x11884f4,.0003);put((Variant*)0x11884e4,1);put((Variant*)0x1188514,0);
        dispatch_neck_profile=(int)request.input[4]==1?dispatch_exp:(int)request.input[4]==2?dispatch_par:dispatch_con;
        typedef void(STD *Fn)(void);((Fn)0x1135b80)();fail(99);
    } else if (request.operation == 210 || request.operation == 211) {
        capture_ripole_late=request.operation==211;
        /* Same prepared source packet as PH190..193; original OD3 source call is restored. */
        capture_ripole_prefix=capture_ripole_output=capture_ripole_source=1;
        Request geometry={140,{0,100,200,400,500,600,30,25,50,40,100,2}};
        geometry.input[10]=request.input[0]; dispatch_setup(&geometry); prepare_source(&request);
        *(unsigned char *)0x1134990=0x55; *(unsigned char *)0x1134991=0x8b;
        *(unsigned char *)0x1134992=0xec;
        typedef void (STD *Fn)(void);
        ((Fn)0x1167630)(); fail(99);
    } else if (request.operation >= 190 && request.operation <= 193) {
        /* f,Mmd_g,Cms,Re,Bl,Rms,Le_mH,voltage,Rs,flags,filterMagnitude,filterPhase. */
        capture_paraflex_prefix = request.operation-189;
        capture_paraflex_mouth = capture_paraflex_source = 1;
        Request geometry = {170, {0,100,200,400,500,600,30,25,50,40,100,2}};
        geometry.input[10] = request.input[0];
        if ((int)request.input[9]&16) geometry.input[11]=0;
        dispatch_setup(&geometry);
        dispatch_values[28]=150; dispatch_values[29]=300; dispatch_values[30]=250;
        dispatch_values[31]=20; dispatch_values[32]=25; dispatch_values[33]=35;
        install(0x40108c,dispatch_fixed_assign); install(0x4011f4,dispatch_fixed_assign);
        install(0x401100,dispatch_fixed_string);
        prepare_source(&request);
        typedef void (STD *Fn)(void);
        u32 entries[]={0x1140b20,0x1149590,0x1151c20,0x115ac70};
        ((Fn)entries[request.operation-190])(); fail(99);
    } else if ((request.operation >= 160 && request.operation <= 163) ||
               (request.operation >= 170 && request.operation <= 173)) {
        capture_paraflex_mouth = request.operation >= 170;
        int mode = request.operation - (capture_paraflex_mouth ? 170 : 160);
        capture_paraflex_prefix = mode+1;
        dispatch_setup(&request);
        dispatch_values[28] = 150; dispatch_values[29] = 300; dispatch_values[30] = 250;
        dispatch_values[31] = 20; dispatch_values[32] = 25; dispatch_values[33] = 35;
        put((Variant *)0x1187950, 100);
        install(0x40108c, dispatch_fixed_assign); install(0x4011f4, dispatch_fixed_assign);
        install(0x401100, dispatch_fixed_string);
        typedef void (STD *Fn)(void);
        u32 entries[] = {0x1140b20, 0x1149590, 0x1151c20, 0x115ac70};
        ((Fn)entries[mode])();
        fail(99);
    } else if (request.operation >= 200 && request.operation <= 203) {
        /* Vtc,Atc,neckArea,neckLen,VrcLitres,Lrc,f,frontLumped,rearLumped,neckProfile,enabled. */
        capture_compound_prefix = 1;
        Request geometry = {150, {0,100,200,400,500,600,30,25,50,40,100,2}};
        geometry.input[10] = request.input[6];
        dispatch_setup(&geometry);
        *(u16 *)(0x1188410+2*(request.operation-200)) = 0xffff;
        int profile = (int)request.input[9];
        if (profile < 0 || profile > 3 || profile != request.input[9]) fail(95);
        u16 *profiles[] = {dispatch_con, dispatch_exp, dispatch_par, dispatch_cyl};
        dispatch_neck_profile = profiles[profile]; dispatch_neck_enabled = request.input[10] != 0;
        dispatch_neck_caption = 0x457d00;
        put((Variant *)0x11870c0, request.input[2]); put((Variant *)0x1187534, request.input[3]);
        put((Variant *)0x1187acc, request.input[0]); put((Variant *)0x1187118, request.input[1]);
        put((Variant *)0x1187564, request.input[1] ? request.input[0]/request.input[1] : 0);
        put((Variant *)0x118718c, request.input[0]/(.001205*34400*34400));
        put((Variant *)0x118717c, 1000*request.input[4]/(.001205*34400*34400));
        put((Variant *)0x1187100, request.input[5] ? 1000*request.input[4]/request.input[5] : 0);
        put((Variant *)0x1187554, request.input[5]);
        *(u16 *)0x1187576 = request.input[7] || request.input[8] ? 0xffff : 0;
        /* Native uses a single lumped/distributed selector for both chambers. */
        if (request.input[7] != request.input[8]) fail(95);
        *(u32 *)0x11878dc = request.input[4] ? 0x45cb9c : 0x457efc;
        put((Variant *)0x1187950, 100);
        put((Variant *)0x118783c, 0); put((Variant *)0x1187bc0, 0);
        put((Variant *)0x1187adc, 6.2831853071795864769*request.input[6]);
        put((Variant *)0x11874a8, 6.2831853071795864769*request.input[6]/34400);
        typedef void (STD *Fn)(void);
        ((Fn)0x10c0d20)(); ((Fn)0x10d8070)(); fail(99);
    } else if (request.operation >= 150 && request.operation <= 153) {
        capture_compound_prefix = 1;
        dispatch_setup(&request);
        *(u16 *)(0x1188410 + 2*(request.operation-150)) = 0xffff;
        *(u32 *)0x11878dc = 0x457efc;
        put((Variant *)0x1187950, 100);
        put((Variant *)0x118783c, 0); put((Variant *)0x1187bc0, 0);
        put((Variant *)0x1187acc, 0); put((Variant *)0x1187118, 0);
        put((Variant *)0x1187adc, 6.2831853071795864769*request.input[10]);
        put((Variant *)0x11874a8, 6.2831853071795864769*request.input[10]/34400);
        typedef void (STD *Fn)(void);
        ((Fn)0x10c0d20)();
        ((Fn)0x10d8070)();
        fail(99);
    } else if (request.operation == 140 || request.operation == 141) {
        capture_ripole_prefix = 1;
        capture_ripole_output = request.operation == 141;
        dispatch_setup(&request);
        put((Variant *)0x1187950, 100);
        typedef void (STD *Fn)(void);
        ((Fn)0x1167630)();
        fail(99);
    } else if (request.operation == 180) {
        /* junction1..4, neck area, entered length, f, profile0..3, enabled. */
        Request geometry = {130, {1,100,200,400,500,30,25,50,100,150,300,60}};
        geometry.input[0] = request.input[0]; geometry.input[8] = request.input[3];
        dispatch_setup(&geometry);
        int profile = (int)request.input[4];
        if (profile < 0 || profile > 3 || profile != request.input[4]) fail(95);
        u16 *profiles[] = {dispatch_con, dispatch_exp, dispatch_par, dispatch_cyl};
        dispatch_neck_profile = profiles[profile]; dispatch_neck_enabled = request.input[5] != 0;
        put((Variant *)0x11870c0, request.input[1]); put((Variant *)0x1187534, request.input[2]);
        typedef void (STD *Fn)(void);
        ((Fn)0x10c0d20)();
        copy(&outputs[0], (Variant *)0x118783c); copy(&outputs[1], (Variant *)0x1187bc0);
        copy(&outputs[2], (Variant *)0x11886cc); copy(&outputs[3], (Variant *)0x11886e0);
    } else if (request.operation >= 133 && request.operation <= 138) {
        /* Rear Vrc/Lrc, front Vtc/Atc/duct area/length, f, rear duct area/length. */
        capture_tapped_prefix = 1;
        tapped_front_chamber_fixture = 1;
        Request geometry = {0};
        int layout = request.operation >= 136 ? request.operation-3 : request.operation;
        geometry.operation = layout-10;
        int count = layout == 133 ? 3 : 4;
        double areas[] = {100, 200, 400, 500, 600}, lengths[] = {30, 25, 50, 40};
        geometry.input[0] = request.input[2];
        for (int i = 0; i <= count; ++i) geometry.input[1+i] = areas[i];
        for (int i = 0; i < count; ++i) geometry.input[(count == 4 ? 6 : 5)+i] = lengths[i];
        geometry.input[count == 4 ? 10 : 8] = request.input[6];
        geometry.input[count == 4 ? 11 : 9] = request.input[3];
        dispatch_setup(&geometry);
        put((Variant *)0x11870f0, request.input[4]); put((Variant *)0x1187544, request.input[5]);
        put((Variant *)0x1187ab8, 1000*request.input[0]); put((Variant *)0x1187554, request.input[1]);
        put((Variant *)0x1187100, request.input[1] ? 1000*request.input[0]/request.input[1] : 0);
        put((Variant *)0x11870c0, request.operation >= 136 ? request.input[7] : 0);
        put((Variant *)0x1187534, request.operation >= 136 ? request.input[8] : 0);
        *(u16 *)0x1187cda = 0;
        *(u16 *)(layout == 135 ? 0x118842a : 0x1188428) = 0xffff;
        put((Variant *)0x1187950, 100);
        typedef void (STD *Fn)(void);
        ((Fn)0x10e4180)();
        fail(99);
    } else if (request.operation >= 126 && request.operation <= 128) {
        /* Vtc, Atc, duct area, entered duct length, f; fixed Con main geometry. */
        capture_tapped_prefix = 1;
        tapped_front_chamber_fixture = 1;
        Request geometry = {0};
        geometry.operation = request.operation-3;
        int count = request.operation == 126 ? 3 : 4;
        double areas[] = {100, 200, 400, 500, 600}, lengths[] = {30, 25, 50, 40};
        geometry.input[0] = request.input[0];
        for (int i = 0; i <= count; ++i) geometry.input[1+i] = areas[i];
        for (int i = 0; i < count; ++i) geometry.input[(count == 4 ? 6 : 5)+i] = lengths[i];
        geometry.input[count == 4 ? 10 : 8] = request.input[4];
        geometry.input[count == 4 ? 11 : 9] = request.input[1];
        dispatch_setup(&geometry);
        put((Variant *)0x11870f0, request.input[2]);
        put((Variant *)0x1187544, request.input[3]);
        *(u16 *)(request.operation == 128 ? 0x118842a : 0x1188428) = 0xffff;
        put((Variant *)0x1187950, 100);
        typedef void (STD *Fn)(void);
        ((Fn)0x10e4180)();
        fail(99);
    } else if (request.operation >= 120 && request.operation <= 125) {
        capture_tapped_prefix = 1;
        tapped_front_chamber_fixture = request.operation >= 123;
        dispatch_setup(&request);
        *(u16 *)(request.operation == 122 || request.operation == 125 ? 0x118842a : 0x1188428) = 0xffff;
        put((Variant *)0x1187950, 100);
        typedef void (STD *Fn)(void);
        ((Fn)0x10e4180)();
        fail(99);
    } else if (request.operation == 110 || request.operation == 111 ||
               (request.operation >= 130 && request.operation <= 132)) {
        dispatch_setup(&request);
        typedef void (STD *Fn)(void);
        ((Fn)0x10c0d20)();
        copy(&outputs[0], (Variant *)0x118783c); copy(&outputs[1], (Variant *)0x1187bc0);
        copy(&outputs[2], (Variant *)0x118787c); copy(&outputs[3], (Variant *)0x1187bd0);
        copy(&outputs[4], (Variant *)0x11879bc); copy(&outputs[5], (Variant *)0x1187a48);
    } else if (request.operation >= 100 && request.operation <= 102) {
        copy((Variant *)0x11874a8, &inputs[4]);
        copy((Variant *)0x1187024, &inputs[5]);
        copy((Variant *)0x1187044, &inputs[6]);
        if (request.operation == 100) {
            typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
            ((Fn)0x10fb840)(&inputs[0], &inputs[1], &inputs[2], &inputs[3],
                            &outputs[0], &outputs[1], &outputs[2], &outputs[3]);
        } else if (request.operation == 101) {
            copy((Variant *)0x118783c, &inputs[7]); copy((Variant *)0x1187bc0, &inputs[8]);
            typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *);
            ((Fn)0x10fb270)(&inputs[0], &inputs[1], &inputs[2], &inputs[3]);
            copy(&outputs[0], (Variant *)0x118783c); copy(&outputs[1], (Variant *)0x1187bc0);
        } else {
            typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
            ((Fn)0x10fb560)(&inputs[0], &inputs[1], &inputs[2], &inputs[3],
                            &inputs[7], &inputs[8], &inputs[9], &inputs[10]);
            for (int i = 0; i < 4; ++i) copy(&outputs[i], &inputs[7+i]);
        }
    } else if (request.operation == 106) {
        /* Two independent two-piece grids: reverse A3/L2, forward A3/L2, k, S1. */
        for (int i = 0; i < 3; ++i) {
            copy(&horn_areas[i], &inputs[i]);
            copy(&horn_forward_areas[i], &inputs[5+i]);
        }
        for (int i = 1; i <= 2; ++i) {
            copy(&horn_lengths[i], &inputs[2+i]);
            copy(&horn_forward_lengths[i], &inputs[7+i]);
        }
        Variant *grids[] = {horn_areas, horn_lengths, horn_forward_areas, horn_forward_lengths};
        for (int i = 0; i < 4; ++i) {
            horn_arrays[i][0] = 1; horn_arrays[i][1] = 16;
            horn_arrays[i][3] = (u32)grids[i]; horn_arrays[i][4] = 3;
        }
        *(u32 **)0x1188360 = horn_arrays[0]; *(u32 **)0x1188364 = horn_arrays[1];
        *(u32 **)0x1188358 = horn_arrays[2]; *(u32 **)0x118835c = horn_arrays[3];
        *(u32 *)0x11872d0 = 2;
        copy((Variant *)0x11874a8, &inputs[10]);
        put((Variant *)0x1187024, 34400); put((Variant *)0x1187044, .001205);
        copy((Variant *)0x11879bc, &inputs[11]);
        struve_fixture = 1;
        install(0x40126c, horn_array_lock); install(0x4012d0, horn_array_unlock);
        install(0x4011c8, horn_round); install(0x4011c4, to_double);
        typedef void (STD *Load)(void);
        ((Load)0x10bffc0)();
        copy(&outputs[0], (Variant *)0x118783c); copy(&outputs[1], (Variant *)0x1187bc0);
        put(&outputs[2], 1); put(&outputs[3], 0);
        copy(&outputs[4], &outputs[0]); copy(&outputs[5], &outputs[1]);
        typedef void (STD *Forward)(Variant *, Variant *, Variant *, Variant *);
        ((Forward)0x10d73a0)(&outputs[2], &outputs[3], &outputs[4], &outputs[5]);
    } else if (request.operation == 103 || request.operation == 104) {
        int count = (int)request.input[0];
        if (count != request.input[0] || count < 1 || count > 3) fail(95);
        for (int i = 0; i <= count; ++i) copy(&horn_areas[i], &inputs[1+i]);
        for (int i = 1; i <= count; ++i) copy(&horn_lengths[i], &inputs[4+i]);
        for (int i = 0; i < 2; ++i) {
            horn_arrays[i][0] = 1; horn_arrays[i][1] = 16;
            horn_arrays[i][3] = (u32)(i ? horn_lengths : horn_areas);
            horn_arrays[i][4] = count + 1;
        }
        *(u32 **)0x1188360 = horn_arrays[0]; *(u32 **)0x1188364 = horn_arrays[1];
        *(u32 **)0x1188358 = horn_arrays[0]; *(u32 **)0x118835c = horn_arrays[1];
        *(u32 *)0x11872d0 = count;
        copy((Variant *)0x11874a8, &inputs[8]); copy((Variant *)0x1187024, &inputs[9]);
        copy((Variant *)0x1187044, &inputs[10]); copy((Variant *)0x11879bc, &inputs[11]);
        struve_fixture = 1;
        install(0x40126c, horn_array_lock); install(0x4012d0, horn_array_unlock);
        install(0x4011c8, horn_round); install(0x4011c4, to_double);
        typedef void (STD *Load)(void);
        ((Load)0x10bffc0)();
        copy(&outputs[0], (Variant *)0x118783c); copy(&outputs[1], (Variant *)0x1187bc0);
        if (request.operation == 104) {
            put(&outputs[2], 1); put(&outputs[3], 0);
            copy(&outputs[4], &outputs[0]); copy(&outputs[5], &outputs[1]);
            typedef void (STD *Forward)(Variant *, Variant *, Variant *, Variant *);
            ((Forward)0x10d73a0)(&outputs[2], &outputs[3], &outputs[4], &outputs[5]);
        }
    } else if (request.operation == 105) {
        horn_install_text(request.input[3]);
        copy((Variant *)0x11879bc, &inputs[0]); copy((Variant *)0x1187320, &inputs[1]);
        copy((Variant *)0x1187350, &inputs[2]); copy((Variant *)0x1187024, &inputs[4]);
        copy((Variant *)0x1187044, &inputs[5]);
        typedef void (STD *Fn)(void);
        ((Fn)0x10c70c0)();
        copy(&outputs[0], (Variant *)0x118783c); copy(&outputs[1], (Variant *)0x1187bc0);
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
    } else fail(97);
    for (int i = 0; i < 8; ++i) result[i] = number(&outputs[i]);
    result[8] = number(&inputs[2]); result[9] = number(&inputs[3]);
    for (int i = 0; i < 10; ++i) ((double *)0x30010080)[i] = result[i];
    fail(0);
}

__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16, %esp\n call run\n ud2\n.popsection\n");
