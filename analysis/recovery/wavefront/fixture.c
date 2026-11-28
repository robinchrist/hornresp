/* Prepared frmWavefront form memory for the original 0x1010eb0 iterator. */
static int wave_iterations;
static u32 wave_form[208], wave_descriptors[8][6];
static void *wave_form_vtable[204], *wave_control_vtable[47];
static void **wave_control = wave_control_vtable;
enum { WAVE_SIDE = 7, WAVE_COUNT = WAVE_SIDE*WAVE_SIDE };
static Variant wave_p[WAVE_COUNT], wave_q[WAVE_COUNT], wave_gain[WAVE_COUNT];
static Variant wave_power_db[WAVE_COUNT], wave_delay[WAVE_COUNT];
static u16 wave_flags[WAVE_COUNT], wave_walls[WAVE_COUNT];
static int wave_source[WAVE_COUNT], wave_polarity[WAVE_COUNT];

static void *STD wave_get_control(void *self) {
    if (self != wave_form) fail(95);
    return &wave_control;
}

static int STD wave_control_value(void *self, u16 *out) {
    if (self != &wave_control) fail(95);
    *out = wave_iterations;
    return 0;
}

static void *STD wave_text(void **out, Variant *value) {
    /* Supply the already-entered dB value to the two observed text calls. */
    *out = value;
    return *out;
}

static double STD wave_parse(const void *value) {
    return number((Variant *)value);
}

static double STD wave_power(double base, double exponent) {
    if (base == 10 && exponent == 0) return 1;
    if (base == 10 && exponent == 1) return 10;
    if (base == 10 && exponent == -1) return .1;
    fail(94);
}

static void wave_bind_array(int slot, int size, void *data, int descriptor) {
    u32 *d = wave_descriptors[descriptor];
    d[0] = 1; d[1] = size; d[3] = (u32)data; d[4] = WAVE_COUNT;
    wave_form[slot/4] = (u32)d;
}

static void wave_fixture(Request *request) {
    wave_iterations = (int)request->input[0];
    int layout = (int)request->input[1];
    int sources = (int)request->input[2];
    double cell = request->input[5], frequency = request->input[6];
    double seed = request->input[8], border_gain = request->input[11];
    int sample = (int)request->input[10];
    if (wave_iterations < 1 || wave_iterations > 15 || layout < 0 || layout > 3 ||
        sources < -1 || sources > 2 || sample < 0 || sample > WAVE_COUNT-4) fail(95);
    for (int i = 0; i < WAVE_COUNT; ++i) {
        int x = i % WAVE_SIDE, y = i / WAVE_SIDE;
        put(&wave_p[i], seed*((i*7)%13-6));
        put(&wave_q[i], seed*((i*3)%11-5));
        put(&wave_gain[i], x == 1 || y == 1 ? border_gain : 1);
        put(&wave_power_db[i], request->input[3]);
        put(&wave_delay[i], request->input[4]);
        wave_polarity[i] = 1;
    }
    wave_walls[16] = !!(layout & 1);
    wave_walls[17] = !!(layout & 2);
    for (int y = 1; y < WAVE_SIDE-1; ++y) {
        for (int x = 1; x < WAVE_SIDE-1; ++x) {
            int i = y*WAVE_SIDE+x;
            wave_flags[i] = wave_walls[i] || wave_walls[i-1] || wave_walls[i+1] ||
                            wave_walls[i-WAVE_SIDE] || wave_walls[i+WAVE_SIDE] ||
                            ((x == 1 || x == WAVE_SIDE-2) && (y == 1 || y == WAVE_SIDE-2));
        }
    }
    if (sources) {
        wave_source[24] = 1;
        wave_polarity[24] = sources == -1 ? -1 : 1;
    }
    if (sources == 2) wave_source[31] = -1;
    wave_form_vtable[812/4] = wave_get_control;
    wave_control_vtable[184/4] = wave_control_value;
    wave_form[0] = (u32)wave_form_vtable;
    wave_form[240/4] = frequency;
    wave_form[244/4] = WAVE_SIDE;
    wave_form[248/4] = WAVE_COUNT;
    wave_form[256/4] = WAVE_SIDE;
    *(u16 *)((char *)wave_form+278) = request->input[9] ? -1 : 0;
    *(double *)((char *)wave_form+224) = 3.141592653589793*cell/34400;
    *(double *)((char *)wave_form+232) = request->input[7];
    *(double *)((char *)wave_form+440) = .25;
    wave_bind_array(512, 16, wave_gain, 0);
    wave_bind_array(520, 2, wave_flags, 1);
    wave_bind_array(552, 16, wave_p, 2);
    wave_bind_array(556, 16, wave_q, 3);
    wave_bind_array(560, 16, wave_power_db, 4);
    wave_bind_array(572, 4, wave_polarity, 5);
    wave_bind_array(604, 4, wave_source, 6);
    wave_bind_array(612, 16, wave_delay, 7);
    static u32 walls[6] = {1, 2, 0, (u32)wave_walls, WAVE_COUNT, 0};
    wave_form[616/4] = (u32)walls;
    install(0x4010e4, horn_obj_set);
    install(0x4011e8, wave_text);
    install(0x4012e8, release);
    install(0x4012ec, release);
    install(0x4012f0, wave_parse);
    install(0x401248, wave_power);
    ((void (STD *)(void *))0x1010eb0)(wave_form);
    double *out = (double *)0x30010080;
    for (int j = 0; j < 4; ++j) {
        out[2*j] = number(&wave_p[sample+j]);
        out[2*j+1] = number(&wave_q[sample+j]);
    }
    out[8] = *(double *)((char *)wave_form+432);
    out[9] = *(u16 *)((char *)wave_form+278) != 0;
    fail(0);
}
