/* Private; appended to the existing bounded numeric Variant runtime. */

#define INPUT ((double *)0x31000000)
#define OUTPUT ((double *)0x31200000)
#define PLOT_SIZE 20001
#define SPECT_FREQ 339
#define SPECT_TIME 481
static u32 *arena = (u32 *)0x31400000;

static u32 *time_array(u32 bytes, int outer, int lower, int inner, int inner_lower) {
    u32 *d = arena;
    d[0] = inner ? 2 : 1;
    d[1] = bytes;
    d[3] = (u32)(arena + 8);
    d[4] = outer - lower + 1;
    d[5] = lower;
    d[6] = inner ? inner - inner_lower + 1 : 0;
    d[7] = inner_lower;
    arena += 8 + (d[4] * (inner ? d[6] : 1) * bytes + 3)/4;
    if (arena >= (u32 *)0x32000000) fail(80);
    return d;
}

static void time_redim(u32 flags, u32 size, u32 **dest, u32 type, u32 dims,
                       int upper, int lower, int inner, int inner_lower) {
    if ((flags != 0x880 && flags != 0x80) || (dims != 1 && dims != 2)) fail(81);
    *dest = time_array(size, upper, lower, dims == 2 ? inner : 0, dims == 2 ? inner_lower : 0);
}

static Variant *sample_data(u32 global) { return (Variant *)(*(u32 **)global)[3]; }

static void STD time_construct(u32 *descriptor, void *template_data, u32 type) {
    if (template_data != (void *)0x45c928 || type != 12) fail(82);
    descriptor[3] = time_array(16, 50, 0, 0, 0)[3];
}

static void STD time_erase(u32 flags, void **descriptor) { (void)flags; (void)descriptor; }
static int STD time_index(Variant *v) { return (int)number(v); }
static float STD time_single(Variant *v) { return (float)number(v); }
static short STD time_short(Variant *v) { return (short)number(v); }

static Variant *STD time_round(Variant *out, Variant *value, int digits) {
    double x = number(value), rounded;
    if (digits != 0) fail(83);
    __asm__ volatile("fldl %1; frndint; fstpl %0" : "=m"(rounded) : "m"(x) : "st");
    return put(out, rounded);
}

static double STD time_power(double base, double exponent) {
    Variant b, e, result;
    if (exponent == 2) return base * base;
    return number(variant_power(&result, put(&e, exponent), put(&b, base)));
}

static Variant *STD time_variant_power(Variant *out, Variant *right, Variant *left) {
    double x = number(left), exponent = number(right);
    if (exponent == 4) { double square = x*x; return put(out, square*square); }
    return variant_power(out, right, left);
}

static void *form_vt[593], *child_vt[174];
static u32 form[500], child[2];
static int STD ui_get_height(void *self, float *out) { *out = 400; return 0; }
static int STD ui_set_float(void *self, float value) { return 0; }
static void *STD ui_child(void *self) { return child; }
static void STD ui_no_argument(void *self) { (void)self; }
static void STD ui_do_events(void) {}
static int STD ui_show(void *self, void *other) { return 0; }
static int STD ui_get_child(void *self, void **out) { *out=child; return 0; }
static int STD ui_present(void *self, int a, int b, int c, int d, int e, int f, int g, int h) { return 0; }

static void setup_time(void) {
    setup();
    u16 control;
    __asm__ volatile("fnstcw %0" : "=m"(control));
    control=(control & ~0x300) | 0x200;
    __asm__ volatile("fldcw %0" : : "m"(control));
    install(0x401184, time_redim);
    install(0x40114c, time_construct);
    install(0x401118, time_erase); install(0x4010bc, time_erase);
    install(0x4010e4, horn_obj_set); install(0x4010ec, horn_obj_set);
    install(0x4012e8, release); install(0x4012ec, release); install(0x401060, release_list);
    install(0x4010f8, ui_do_events);
    install(0x401260, time_index); install(0x401178, time_single); install(0x4011c4, to_double);
    install(0x4011c8, time_round); install(0x401248, time_power); install(0x4010d0, time_variant_power);
    form[0] = (u32)form_vt;
    child[0] = (u32)child_vt;
    form_vt[1] = ui_no_argument; form_vt[2] = ui_no_argument;
    form_vt[191] = ui_child; form_vt[192] = ui_child;
    form_vt[195] = ui_child; form_vt[196] = ui_child;
    form_vt[460] = ui_no_argument;
    child_vt[32] = ui_get_height; child_vt[33] = ui_set_float; child_vt[39] = ui_set_float;
    child_vt[3] = ui_show;
}

static void set_global_array(u32 address, int upper, int stride) {
    *(u32 **)address = time_array(16, upper, 0, stride ? stride - 1 : 0, 0);
}

static void prepare_time_input(int count) {
    *(int *)0x1187238 = count;
    set_global_array(0x11882fc, count, 0);
    set_global_array(0x1188300, count, 3);
    set_global_array(0x11883a0, count, 0);
    set_global_array(0x11883a4, count, 0);
    set_global_array(0x11883a8, count + 1, 0);
    set_global_array(0x11883b8, count + 1, 0);
    form[305] = (u32)time_array(16, count, 0, 0, 0);
    form[306] = *(u32 *)0x11883a0;
    form[307] = *(u32 *)0x11883a4;
    for (int i = 1; i <= count; ++i) {
        const double *row = INPUT + 5*(i-1);
        put(sample_data(0x11882fc) + i, row[0]);
        put(sample_data(0x11883a0) + i, row[1]);
        put(sample_data(0x11883a4) + i, row[2]);
        put(sample_data(0x11883a8) + i, row[3]);
        put(sample_data(0x11883b8) + i, row[3]);
        put(sample_data(0x1188300) + i*3+2, row[4]);
        put((Variant *)((u32 *)form[305])[3] + i, row[4]);
    }
    put(sample_data(0x11883a8) + count + 1, INPUT[5*count]);
    put(sample_data(0x11883b8) + count + 1, INPUT[5*count]);
}

static void time_plot_output(int filter_mode) {
    int length = number(filter_mode ? (Variant *)(form+467) : (Variant *)0x11883d4);
    if (length < 1 || length > PLOT_SIZE) fail(84);
    Variant *crop = filter_mode ? (Variant *)((u32 *)form[462])[3] : sample_data(0x11883bc);
    Variant *times = filter_mode ? (Variant *)((u32 *)form[465])[3] : sample_data(0x11883cc);
    OUTPUT[0] = length;
    OUTPUT[1] = length/SPECT_TIME;
    for (int i=1; i<=PLOT_SIZE; ++i) OUTPUT[1+i] = number(sample_data(0x11883c8)+i);
    for (int i=0; i<length; ++i) {
        OUTPUT[2+PLOT_SIZE+i] = number(crop+i+1);
        OUTPUT[2+PLOT_SIZE+length+i] = number(times+i+1);
    }
    *(u32 *)0x30010080 = (2 + PLOT_SIZE + 2*length)*sizeof(double);
}

#define WIZARD_COLUMNS 12
static unsigned char wizard_frame[0x900] __attribute__((used));
static u32 wizard_saved_sp __attribute__((used));
static Variant *wizard_stop;

static __attribute__((naked,noinline)) void wizard_enter(u32 pc, u32 bx, u32 si, u32 di) {
    __asm__("push %ebp; push %ebx; push %esi; push %edi;"
            "mov %esp,wizard_saved_sp; mov 20(%esp),%eax; mov 24(%esp),%ebx;"
            "mov 28(%esp),%esi; mov 32(%esp),%edi; mov $wizard_frame+0x800,%ebp; jmp *%eax");
}

static __attribute__((naked,noreturn)) void wizard_leave(void) {
    __asm__("mov wizard_saved_sp,%esp; pop %edi; pop %esi; pop %ebx; pop %ebp; ret");
}

static Variant *FAST wizard_move(Variant *out, Variant *value) {
    copy(out, value);
    if (out == wizard_stop) wizard_leave();
    return out;
}

static void STD wizard_next_delay(Variant *row_index) {
    unsigned i = *(unsigned *)row_index->value.p;
    put((Variant *)0x118743c, INPUT[WIZARD_COLUMNS*(i-1)+4]);
    wizard_leave();
}

static Variant *wizard_local(unsigned offset) {
    return (Variant *)(wizard_frame + 0x800 - offset);
}

static void time_wizard(int count, int selector, double space, double voltage, double source_resistance,
                        int angular) {
    int all_rows = count+1;
    if (count != 532 || selector < 1 || selector > 3 ||
        *(unsigned *)0x300100e8 != (WIZARD_COLUMNS*all_rows+1)*sizeof(double)) fail(85);
    *(int *)0x1187238 = count;
    *(int *)0x1187a70 = 4;
    set_global_array(0x11882fc, all_rows, 0);
    set_global_array(0x1188304, all_rows, 8);
    set_global_array(0x11883b4, all_rows, 0);
    set_global_array(0x11883b8, all_rows, 0);
    for (int column=305; column<=307; ++column)
        form[column] = (u32)time_array(16, all_rows, 0, 0, 0);
    form_vt[592] = (void *)0x6d8cb0;
    put((Variant *)0x1187094, space);
    put((Variant *)0x11872b0, voltage);
    put((Variant *)0x11878e8, source_resistance);
    put((Variant *)0x1187d18, 1);
    *(unsigned *)0x11887b4 = 1;
    put((Variant *)0x118743c, INPUT[WIZARD_COLUMNS*all_rows]);
    /* Stop after the dry row is stored, at the call that computes the next delay. */
    install(0x4012f8, wizard_next_delay);
    *(u16 *)0x10ee6f0 = 0x25ff;
    *(u32 *)0x10ee6f2 = 0x4012f8;
    for (int i=1; i<=all_rows; ++i) {
        const double *row=INPUT + WIZARD_COLUMNS*(i-1);
        put(sample_data(0x11882fc)+i, row[0]);
        put((Variant *)0x11879a8, row[1]);
        put(wizard_local(0x20), row[2]);
        put((Variant *)0x118745c, row[3]);
        put((Variant *)0x1187cf8, row[7]);
        *(unsigned *)wizard_local(0x28)=i;
        wizard_enter(angular ? 0x6e3a36 : 0x6e3ade, (u32)copy, (u32)copy, 0);
    }
    for (int i=1; i<=count; ++i) {
        const double *row=INPUT + WIZARD_COLUMNS*(i-1);
        wizard_stop = (Variant *)((u32 *)form[307])[3]+i;
        if (selector == 1) {
            put(wizard_local(0xbc), row[8]);
            put(wizard_local(0x38), row[9]);
            put(wizard_local(0x9c), row[10]);
            put(wizard_local(0x48), row[11]);
            wizard_enter(0x6bf183, i, (u32)form, (u32)wizard_move);
        } else {
            put(wizard_local(0x68), row[5]);
            put(wizard_local(0xdc), row[6]);
            put(wizard_local(0xfc), row[8]);
            put(wizard_local(0x8c), row[9]);
            wizard_enter(selector == 2 ? 0x6be935 : 0x6bee42, i, (u32)form, (u32)wizard_move);
        }
    }
    ((void (STD *)(void *))0x6c02f0)(form);
    time_plot_output(1);
    u32 *output_bytes = (u32 *)0x30010080;
    double *out = OUTPUT + *output_bytes/sizeof(double);
    Variant *levels = (Variant *)((u32 *)form[305])[3];
    Variant *magnitude = (Variant *)((u32 *)form[306])[3];
    Variant *phase = (Variant *)((u32 *)form[307])[3];
    for (int i=1; i<=count; ++i) {
        *out++=number(sample_data(0x1188304)+i*8);
        *out++=number(levels+i);
        *out++=number(magnitude+i);
        *out++=number(phase+i);
        *out++=number(sample_data(0x11883b8)+i);
    }
    *out++=number(sample_data(0x11883b8)+all_rows);
    *output_bytes = (out-OUTPUT)*sizeof(double);
}

static void filter_chart(int count, int wrap, int passive, int clean) {
    if (count < 1 || count > 532 ||
        *(unsigned *)0x300100e8 != 4*count*sizeof(double)) fail(85);
    u32 *descriptor = time_array(16, count, 0, 0, 0);
    form[304] = (u32)descriptor;
    install(0x401018, wizard_move);
    install(0x40128c, wizard_move);
    for (int i=1; i<=count; ++i) {
        const double *row=INPUT + 4*(i-1);
        wizard_stop=(Variant *)descriptor[3]+i;
        put(wizard_local(0x5c), row[0]);
        *(unsigned *)wizard_local(0x4c)=i;
        wizard_enter(0x6ba087, 0, (u32)form, (u32)multiply);
        OUTPUT[3*(i-1)] = number(wizard_stop);

        put(wizard_stop, row[1]);
        *(unsigned *)wizard_local(0x6c)=i;
        if (wrap) wizard_enter(0x6ae9c0, (u32)descriptor, (u32)form, 0);
        OUTPUT[3*(i-1)+1] = number(wizard_stop);

        put(wizard_local(0x120), row[2]);
        put(wizard_local(0x24), row[3]);
        *(unsigned *)wizard_local(0x70)=i;
        wizard_enter(passive ? 0x6b3f8f : 0x6b4574, (u32)multiply, (u32)form, (u32)wizard_move);
    }
    /* Execute the original in-place cleanup body once per interior chart row. */
    wizard_stop = 0;
    install(0x4012f8, wizard_leave);
    *(u16 *)0x6b621d = 0x25ff;
    *(u32 *)0x6b621f = 0x4012f8;
    Variant *delays = (Variant *)descriptor[3];
    for (int i=3; clean && i<count; ++i) {
        put(wizard_local(0x100), i);
        wizard_enter(0x6b5e77, (u32)multiply, (u32)form, 0);
    }
    for (int i=1; i<=count; ++i) OUTPUT[3*(i-1)+2] = number(delays+i);
    *(u32 *)0x30010080 = 3*count*sizeof(double);
}

static void time_phase_chart(int right, double delay, double squared, double centered) {
    int rows = right+10;
    if (right < 0 || right > 532 ||
        *(unsigned *)0x300100e8 != 3*rows*sizeof(double)) fail(85);
    *(unsigned *)0x1187238 = right;
    *(u32 **)0x11882fc = time_array(16, right+1, -8, 0, 0);
    *(u32 **)0x1188838 = time_array(16, right+1, -8, 0, 0);
    *(u32 **)0x11887bc = time_array(16, right+1, -8, 0, 0);
    *(u32 **)0x1188300 = time_array(16, right+1, -8, 17, 0);
    double pi = 3.141592653589793;
    *(double *)0x1187760 = pi;
    put((Variant *)0x11887d0, delay);
    put((Variant *)0x1188818, squared);
    put((Variant *)0x1188828, centered);
    put((Variant *)(form+14), (2*delay)*pi/1000);
    Variant *chart = sample_data(0x1188300);
    for (int i=0; i<rows; ++i) {
        put(sample_data(0x11882fc)+i, INPUT[3*i]);
        put(sample_data(0x1188838)+i, INPUT[3*i+2]);
        put(chart + 18*i+5, 12345);
        put(chart + 18*i+8, INPUT[3*i+1]);
    }
    ((void (STD *)(void *))0x60cbc0)(form);
    for (int i=0; i<rows; ++i) {
        OUTPUT[2*i]=number(chart + 18*i+5);
        OUTPUT[2*i+1]=number(chart + 18*i+14);
    }
    *(u32 *)0x30010080 = 2*rows*sizeof(double);
}

static void time_spectrum(double scale, int fresh_impulse) {
    *(u16 *)0x118839c = fresh_impulse ? 0 : -1;
    put((Variant *)0x118760c, scale);
    *(void **)0x118a5d4 = child;
    *(void **)0x118926c = child;
    form_vt[460] = (void *)0xca7290;
    typedef void (STD *Fn)(void *);
    ((Fn)0xca5c70)(form);
    Variant *matrix = sample_data(0x11883f8);
    Variant *frequencies = sample_data(0x11883f4);
    for (int f=1; f<=SPECT_FREQ; ++f) {
        OUTPUT[f-1] = number(frequencies+f);
        for (int t=1; t<=SPECT_TIME; ++t)
            OUTPUT[SPECT_FREQ+(f-1)*SPECT_TIME+t-1] = number(matrix+f*(SPECT_TIME+1)+t);
    }
    *(u32 *)0x30010080 = SPECT_FREQ*(SPECT_TIME+1)*sizeof(double);
}

static void time_normalize(void) {
    *(u16 *)0x118839c=0;
    *(u16 *)0x118839e=-1;
    *(void **)0x118a5d4=child;
    *(void **)0x11892bc=child;
    *(void **)0x1189230=child;
    child_vt[4]=ui_show;
    child_vt[6]=ui_get_child;
    child_vt[31]=ui_set_float;
    child_vt[172]=ui_present;
    typedef void (STD *Fn)(void *);
    ((Fn)0x83a3b0)(form);
    int count=number((Variant *)0x11883d4);
    Variant *data=sample_data(0x11883c0);
    for (int i=0; i<count; ++i) OUTPUT[i]=number(data+i+1);
    *(u32 *)0x30010080=count*sizeof(double);
}

static unsigned wave_bytes;
static double wave_offset;
static u16 wave_filename[]={'p','r','o','b','e','.','w','a','v',0};

static short STD wave_free_file(Variant *ignored) { return 1; }
static void STD wave_open(int mode, int record_length, int number, void *name) {}
static Variant *STD wave_cat(Variant *out, Variant *right, Variant *left) {
    out->type=8;
    out->value.p=wave_filename;
    return out;
}
static void *STD wave_string(Variant *v) { return v->value.p; }
static void STD wave_fixed(unsigned n, u16 *out, const u16 *source) {
    for (unsigned i=0; i<n; ++i) out[i]=source[i];
}
static void STD wave_write(unsigned n, const unsigned char *source, int file) {
    if (file!=1 || wave_bytes+n>100000) fail(87);
    unsigned char *destination=(unsigned char *)OUTPUT+wave_bytes;
    for (unsigned i=0; i<n; ++i) destination[i]=source[i];
    wave_bytes+=n;
}
static void STD wave_write_fixed(unsigned n, const u16 *source, int file) {
    unsigned char ascii[4];
    if (n!=4) fail(88);
    for (unsigned i=0; i<n; ++i) ascii[i]=source[i];
    wave_write(n,ascii,file);
}
static void STD wave_close(int file) {
    if (file!=1) fail(87);
    *(u32 *)0x30010080=wave_bytes;
    fail(0);
}
static int STD wave_offset_text(void *self, void **out) { *out=&wave_offset; return 0; }
static double STD wave_number(double *value) { return *value; }
static __attribute__((naked)) short wave_fp_short(void) {
    __asm__ volatile("subl $4,%esp; fistps (%esp); movswl (%esp),%eax; addl $4,%esp; ret");
}
static __attribute__((naked)) void wave_allocate_stack(void) {
    __asm__ volatile("popl %ecx; subl %eax,%esp; jmp *%ecx");
}

static void time_wave(int floating, double offset_db, int peak) {
    install(0x401128,wave_allocate_stack);
    install(0x401280,wave_fp_short);
    install(0x4011f8,time_short);
    install(0x40108c,wave_fixed);
    install(0x40120c,wave_free_file);
    install(0x401204,wave_open);
    install(0x4011f0,wave_cat);
    install(0x401038,wave_string);
    install(0x4012a8,dispatch_string_move);
    install(0x401040,wave_write);
    install(0x4012ac,wave_write_fixed);
    install(0x40112c,wave_close);
    install(0x401214,wave_number);
    child_vt[40]=wave_offset_text;
    wave_offset=offset_db;
    *(u16 *)(form+34)=peak?0xffff:0;
    set_global_array(0x11883c8,PLOT_SIZE,0);
    for (int i=0; i<PLOT_SIZE; ++i) put(sample_data(0x11883c8)+i+1,INPUT[i]);
    Variant filename={8};
    filename.value.p=wave_filename;
    typedef void (STD *Fn)(void *, Variant *);
    ((Fn)(floating?0xfd1090:0xfbd8c0))(form,&filename);
}

void run(void) {
    setup_time();
    Request request = *(Request *)0x30010000;
    int count = request.input[0];
    if ((request.operation >= 1 && request.operation <= 3) || request.operation == 6) {
        if (count < 50 || count > 532 || *(unsigned *)0x300100e8 != (5*count+1)*sizeof(double)) fail(85);
        int filter_mode = request.operation == 3;
        int fresh_impulse = request.operation == 2 && request.input[2]!=0;
        prepare_time_input(count);
        *(int *)0x1187a70 = request.operation == 2 ? 5 : 4;
        typedef void (STD *Fn)(void *);
        if (!fresh_impulse) ((Fn)(filter_mode ? 0x6c02f0 : 0xca7290))(form);
        if (request.operation == 2) time_spectrum(request.input[1], request.input[2]!=0);
        else if (request.operation == 6) time_normalize();
        else time_plot_output(filter_mode);
        fail(0);
    }
    if (request.operation == 4 || request.operation == 5) {
        if (*(unsigned *)0x300100e8 != PLOT_SIZE*sizeof(double)) fail(85);
        time_wave(request.operation==5, request.input[0], request.input[1]!=0);
    }
    if (request.operation == 7) {
        time_wizard(count, request.input[1], request.input[2], request.input[3],
                    request.input[4], request.input[5]);
        fail(0);
    }
    if (request.operation == 8) {
        filter_chart(count, request.input[1], request.input[2], request.input[3]);
        fail(0);
    }
    if (request.operation == 9) {
        time_phase_chart(count, request.input[1], request.input[2], request.input[3]);
        fail(0);
    }
    fail(86);
}
