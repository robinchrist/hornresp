"""Build isolated integer-angle calls into the original x86 pattern routines."""

from pathlib import Path

HERE = Path(__file__).resolve().parent
BASE = HERE.parent / 'topologies'
OUT = HERE / 'native'
SOURCE = HERE / 'native_oracle.c'

code = (BASE / 'native_oracle.c').read_text()
code = code.replace('static double number(Variant *v) {', '''static double polar_control_number(void *value);
static double number(Variant *v) {
    if (v->type == 9) return polar_control_number(v->value.p);''', 1)
code = code.replace('static void dispatch_setup(Request *request) {', '''
static double polar_control_number(void *value) {
    if (value < (void *)dispatch_controls || value >= (void *)(dispatch_controls+64)) fail(95);
    return dispatch_values[((NumericControl *)value)->index];
}
static Variant *FAST polar_duplicate(Variant *out, Variant *value) {
    *out = *value;
    return out;
}
static Variant *STD polar_format(Variant *out, Variant *value, Variant *format, int first, int week) {
    /* Native tractrix passes an area already floored to two decimal places. */
    if (format->type != 8 || first != 1 || week != 1) fail(95);
    return put(out, number(value));
}
static void dispatch_setup(Request *request) {''', 1)
code = code.replace('    put(out, number(v));\n    if (capture_ripole_source', '''    if (directivity_fixture && v->type == 9) *out = *v;
    else put(out, number(v));
    if (directivity_fixture && __builtin_return_address(0) == (void *)0x9bb7e3) {
        ((double *)0x30010080)[9] = number(out);
        fail(0);
    }
    if (capture_ripole_source''', 1)
code = code.replace('static int source_phase,', 'static int directivity_fixture;\nstatic int source_phase,', 1)
code = code.replace('static int directivity_fixture;\nstatic int gamma_fixture;', 'static int gamma_fixture;', 1)
code = code.replace('static int redimensioned_arrays;', '''static int redimensioned_arrays;
static Variant directivity_arrays[2][91];
static u32 directivity_descriptors[2][6];
static u32 **directivity_slots[2];
static Variant directivity_geometry[3][8192];
static u32 directivity_geometry_descriptors[3][6];''', 1)
code = code.replace('    if (!bessel_sequence_fixture || flags != 2176', '''    if (directivity_fixture && flags == 2176 && element_size == 16 &&
        type == 12 && dimensions == 1 && lower == 0) {
        int geometry = out == (u32 **)0x1188370 || out == (u32 **)0x1188640 ? 0 :
                       out == (u32 **)0x1188374 || out == (u32 **)0x1188644 ? 1 :
                       out == (u32 **)0x1188648 ? 2 : -1;
        if (geometry >= 0 && upper >= 0 && upper < 8192) {
            u32 *d = directivity_geometry_descriptors[geometry];
            d[0] = 1; d[1] = 16; d[3] = (u32)directivity_geometry[geometry]; d[4] = upper+1;
            *out = d;
            return;
        }
        if (upper != 0 && upper != 90) fail(95);
        int slot = upper == 0 ? (out == directivity_slots[0] ? 0 : 1) : redimensioned_arrays++;
        if (slot > 1) fail(95);
        u32 *d = directivity_descriptors[slot];
        d[0] = 1; d[1] = 16; d[3] = (u32)directivity_arrays[slot]; d[4] = upper+1;
        directivity_slots[slot] = out;
        *out = d;
        return;
    }
    if (!bessel_sequence_fixture || flags != 2176''', 1)
code = code.replace('static void STD array_destruct(u32 flags, void **descriptor) {', '''
static void STD array_destruct(u32 flags, void **descriptor) {
    if (directivity_fixture && flags == 0 && (!*descriptor ||
        *descriptor == directivity_descriptors[0] || *descriptor == directivity_descriptors[1])) {
        *descriptor = 0;
        return;
    }''', 1)
code = code.replace('static void missing(void) { fail(91); }', '''
static void missing(void) {
    *(u32 *)0x30010110 = (u32)__builtin_return_address(0);
    fail(91);
}''', 1)
code = code.replace('    if (capture_compound_prefix && base == 10', '''
    if (directivity_fixture && exponent == 2) return base * base;
    if (directivity_fixture && base == 10 && exponent >= -6 && exponent <= 6) {
        double value = 1;
        for (int i = 0; i < exponent; ++i) value *= 10;
        for (int i = 0; i > exponent; --i) value /= 10;
        return value;
    }
    if (capture_compound_prefix && base == 10''', 1)
code = code.replace('    double x = number(v);\n    if (x < 0 || x > (bessel_sequence_fixture',
    '''    double x = number(v);
    if (directivity_fixture && x >= 0 && x <= 8191) {
        int result;
        __asm__ volatile("fldl %1; fistpl %0" : "=m"(result) : "m"(x) : "st");
        return result;
    }
    if (x < 0 || x > (bessel_sequence_fixture''', 1)
code = code.replace('    if (r == 0) fail(93);', '''    if (r == 0) {
        *(u32 *)0x30010110 = (u32)__builtin_return_address(0);
        fail(93);
    }''', 1)
code = code.replace('void run(void) {', '''
static __attribute__((naked,noreturn)) void angular_level_entry(void) {
    __asm__ volatile("mov $radiation_frame+0x2000,%ebp; mov 0x401018,%ebx; jmp 0x9bb748");
}

void run(void) {''', 1)
code = code.replace('} else if (request.operation == 35 || request.operation == 36) {', '''
    } else if (request.operation >= 350 && request.operation <= 354) {
        /* profile code, f, At, Am, L, angle, space, c, max, pattern stride, DI stride, sample start */
        const u32 entries[] = {0,0,0,0x111b8f0,0x111b8f0,0x111b4a0,0,0,0,0,
                               0x10ccf20,0x10cea80,0x10f5d80,0x10cac90,0x10cfdc0,
                               0x10d29f0,0x10d3bf0,0x110d270,0x10d5190,0x10d6110,
                               0x10ccf20,0x10cea80,0x10f5d80};
        int profile = (int)request.input[0];
        int rear = profile >= 100;
        if (rear) profile -= 100;
        if (profile < 0 || profile >= sizeof(entries)/sizeof(entries[0]) || !entries[profile]) fail(95);
        directivity_fixture = 1;
        int sampled_geometry = request.operation == 353;
        double parameter = sampled_geometry ? request.input[9] :
                           request.operation == 351 || request.operation == 352 ? request.input[11] : 0;
        int start = request.operation == 350 ? (int)request.input[11] : 15;
        if (start < 0 || start > 85) fail(95);
        u32 descriptor[6] = {1, 16, 0, (u32)polar_pattern, 181, 0};
        u32 *array = descriptor;
        *(int *)0x118728c = profile;
        *(int *)0x1187cf4 = profile == 5 ? 3 : rear ? 2 : 1;
        double space = request.input[6];
        *(int *)0x1187578 = sampled_geometry ? space == .5 ? 41 : space == 1 ? 60 : 90 : (int)request.input[8];
        *(int *)0x118746c = sampled_geometry ? 1 : (int)request.input[9];
        *(int *)0x1187470 = sampled_geometry ? space == .5 ? 1 : 2 : (int)request.input[10];
        put((Variant *)0x1187950, request.input[3]);
        if (profile == 4) {
            put((Variant *)0x1187950, request.input[2]);
            put((Variant *)0x1188534, request.input[3]);
            *(u16 *)0x1187728 = -1;
        }
        put((Variant *)0x11879bc, request.input[2]);
        put((Variant *)0x11879cc, request.input[3]);
        put((Variant *)0x11874f0, request.input[4]);
        put((Variant *)0x1187330, parameter);
        put((Variant *)0x1187024, request.input[7]);
        put((Variant *)0x1187094, request.input[6]);
        install(0x4011c4, to_double);
        install(0x401278, polar_duplicate);
        install(0x401090, polar_format);
        Request geometry = {150, {0,100,200,400,500,600,32,1,1,1,request.input[1],request.input[6]}};
        if (profile == 14 || profile == 16 || profile == 17 || profile == 18 || profile == 19 ||
            profile >= 20 || (rear && profile >= 10 && profile <= 12)) {
            dispatch_setup(&geometry);
            dispatch_values[7] = dispatch_values[11] = parameter;
            dispatch_values[16] = dispatch_values[33] = request.input[2];
            dispatch_values[17] = dispatch_values[29] = request.input[3];
            dispatch_values[18] = dispatch_values[32] = request.input[4];
        }
        if (sampled_geometry && profile == 17) {
            dispatch_values[15] = request.input[8];
            dispatch_values[3] = request.input[10];
            put((Variant *)0x118784c, request.input[11]);
        }
        if (sampled_geometry && profile == 18) {
            dispatch_values[7] = request.input[8];
            typedef void (STD *Geometry)(void);
            ((Geometry)0x10e3100)();
        }
        if (sampled_geometry && profile == 15) {
            Variant tangent = {0};
            put(&tangent, request.input[10] ? request.input[10] : 90);
            install(0x401170, redimension);
            typedef void (STD *Geometry)(Variant *, Variant *, Variant *, Variant *, Variant *);
            ((Geometry)0x10c7fa0)(&inputs[2], &inputs[3], &inputs[8], &inputs[9], &tangent);
        }
        typedef void (STD *Pattern)(Variant *, Variant *, Variant *, u32 **, Variant *);
        ((Pattern)entries[profile])(&inputs[1], &inputs[5], &outputs[0], &array, &outputs[1]);
        double *answer = (double *)0x30010080;
        answer[0] = number(&outputs[0]); answer[1] = number(&outputs[1]);
        answer[2] = number(&polar_pattern[0]); answer[3] = number(&polar_pattern[to_int(&inputs[5])]);
        for (int i = 0; i < 6; ++i) answer[4+i] = number(&polar_pattern[start+i]);
        if (request.operation == 352) {
            typedef void (STD *Beam)(u32 **, Variant *, Variant *);
            ((Beam)0x10b2d60)(&array, &outputs[1], &outputs[2]);
            answer[9] = number(&outputs[2]);
        }
        if (request.operation == 354) {
            copy((Variant *)(radiation_frame+0x2000-0x2c), &outputs[0]);
            copy((Variant *)0x11879a8, &inputs[11]);
            angular_level_entry();
        }
        fail(0);
    } else if (request.operation == 35 || request.operation == 36) {''', 1)
SOURCE.write_text(code)

base = BASE / 'build_native.py'
builder = base.read_text().replace('for start, end in [', '''for start, end in [
                   (0x10b2d60,0x10b3460), (0x10c7fa0,0x10c9c40), (0x10cac90,0x10d8070),
                   (0x10e3100,0x10e4180), (0x10f5d80,0x10f67f0),
                   (0x110d270,0x110f950),''', 1)
builder = builder.replace("out = root / 'analysis/recovery/topologies/native'", f'out = Path({str(OUT)!r})')
builder = builder.replace("str(root / 'analysis/recovery/topologies/native_oracle.c')", repr(str(SOURCE)))
exec(compile(builder, str(base), 'exec'), {'__file__':str(base)})
