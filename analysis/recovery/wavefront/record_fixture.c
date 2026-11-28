/* Current Record executes 0x101b1b0 and the section rasterizer against
   prepared frmMain fields. Capture at the final aliasing callback. */
typedef struct {
    double parameters[4];
    double chamber_fields[4]; /* frmMain Text(29), (30), (32), (33) */
    double driver_area;
    double cutoff;
    double tangent;
    double sound_speed;
    int flags;
} RecordFields;

static u16 *record_captions[64];
static Variant record_joined_values[2][5];
static int record_arrays;
static u16 record_empty[] = {0};
static int STD record_menu_index(void *self, u16 *out) {
    if (self != &preset_control) fail(95);
    *out = 0;
    return 0;
}
static u16 *STD record_status_text(int value) {
    (void)value;
    return record_empty;
}
static u16 *STD record_status_append(void *a, void *b) {
    (void)a; (void)b;
    return record_empty;
}

static int STD record_get_caption(NumericControl *self, void **out) {
    if (self < dispatch_captions || self >= dispatch_captions + 64) fail(95);
    *out = record_captions[self->index];
    return 0;
}

static Variant *FAST record_unwrap(Variant *scratch, Variant *value) {
    Variant *v = unwrap(scratch,value);
    if (v->type != 9) return v;
    NumericControl *control = v->value.p;
    if (control < dispatch_captions || control >= dispatch_captions + 64) fail(95);
    scratch->type = 8;
    scratch->value.p = record_captions[control->index];
    return scratch;
}

static void STD record_array_construct(void *descriptor, void *template_data, u32 type) {
    (void)template_data;
    if (type != 12 || record_arrays >= 2) fail(95);
    *(Variant **)((char *)descriptor+12) = record_joined_values[record_arrays++];
}

static int STD record_loop_init(Variant *counter, Variant *limit, Variant *step,
                                Variant *start, Variant *end, Variant *increment) {
    copy(counter,start); copy(limit,end); copy(step,increment);
    return (number(step) > 0 ? number(counter) <= number(limit) : number(counter) >= number(limit)) ? -1 : 0;
}

static void STD record_section(void *self, Variant *x1, Variant *r1,
                               Variant *x2, Variant *r2, Variant *profile) {
    NumericControl *control = profile->value.p;
    if (profile->type != 9 || control < dispatch_captions || control >= dispatch_captions + 64)
        fail(95);
    int segment = (control->index-6)/4;
    const RecordFields *fields = (const RecordFields *)0x30010120;
    dispatch_values[11] = fields->parameters[segment];
    ((void (STD *)(void *,Variant *,Variant *,Variant *,Variant *,Variant *))0x1012740)
        (self,x1,r1,x2,r2,profile);
}

static void record_fixture(Request *request) {
    const RecordFields *fields = (const RecordFields *)0x30010120;
    raster_setup(request->input[0]);
    put((Variant *)0x1187024,fields->sound_speed);
    preset_kind = -1;
    const u32 profile_addresses[] = {0,0,0x4586e0,0x4586f8,0x458704,0x45857c,0x458394,0x4583a0,0x4583ac};
    static u16 record_profiles[][4] = {{'C','o','n',0},{'E','x','p',0},{'P','a','r',0}};
    int encoded_profiles = request->input[11];
    int layout = request->input[10];
    for (int i = 0; i < 64; ++i) {
        dispatch_controls[i] = (NumericControl){horn_control_vtable,i};
        dispatch_captions[i] = (NumericControl){dispatch_label_vtable,i};
        record_captions[i] = record_empty;
    }
    dispatch_vtable[205] = dispatch_get_controls;
    dispatch_vtable[210] = dispatch_get_labels;
    horn_array_vtable[16] = dispatch_get_control;
    horn_control_vtable[40] = dispatch_get_text;
    dispatch_label_vtable[20] = record_get_caption;
    *(void **)0x11890b4 = &dispatch_object;
    dispatch_values[4] = request->input[1];
    for (int i = 0; i < 4; ++i) {
        dispatch_values[4*i+5] = request->input[i+2];
        dispatch_values[4*i+6] = request->input[i+6];
        int profile = (encoded_profiles >> (4*i)) & 15;
        if (dispatch_values[4*i+6] == 0) continue;
        if (profile == 0) record_captions[4*i+6] = record_profiles[0];
        else if (profile == 1) record_captions[4*i+6] = record_profiles[1];
        else if (profile == 9) record_captions[4*i+6] = record_profiles[2];
        else if (profile <= 8) record_captions[4*i+6] = (u16 *)profile_addresses[profile];
        else fail(95);
    }
    dispatch_values[20] = fields->driver_area;
    put((Variant *)0x11879bc,request->input[1]);
    put((Variant *)0x11879cc,request->input[2]);
    dispatch_values[29] = fields->chamber_fields[0];
    dispatch_values[30] = fields->chamber_fields[1];
    dispatch_values[32] = fields->chamber_fields[2];
    dispatch_values[33] = fields->chamber_fields[3];
    if (fields->flags & 1) record_captions[29] = (u16 *)0x457d00; /* Ap1 */
    if (fields->flags & 2) record_captions[27] = (u16 *)0x45c404; /* CH */
    if (fields->flags & 4) record_captions[18] = dispatch_l45;
    if (fields->flags & 8) *(u16 *)0x1187662 = -1;
    if (layout == 1 || layout == 2) *(u16 *)(layout == 1 ? 0x1188418 : 0x118841a) = -1;
    if (layout == 3 || layout == 4) *(u16 *)(layout == 3 ? 0x1188428 : 0x118842a) = -1;
    if (layout == 5 || layout == 6) *(u16 *)(layout == 5 ? 0x1188410 : 0x1188412) = -1;
    if (layout == 7) *(u32 *)0x1188424 = 1;
    if (layout == 8) *(u16 *)0x118841c = -1;
    if (layout == 9) {
        *(u16 *)0x1188418 = -1;
        *(u16 *)0x118841e = -1;
    }
    if (layout == 10 || layout == 11) *(u16 *)(layout == 10 ? 0x1188414 : 0x1188416) = -1;

    install(0x401020, record_unwrap);
    install(0x401018, preset_copy);
    install(0x40128c, preset_copy);
    install(0x401278, preset_copy);
    install(0x401150, preset_equal);
    install(0x401264, preset_compare_equal);
    install(0x401170, preset_redim);
    install(0x401184, preset_redim);
    install(0x40114c, record_array_construct);
    install(0x4011c4, to_double);
    install(0x401214, dispatch_text_number);
    install(0x401014, record_status_text);
    install(0x401084, record_status_append);
    install(0x401144, dispatch_string_compare);
    install(0x4012a8, dispatch_string_move);
    install(0x401060, release_list);
    install(0x401238, release_list);
    install(0x4010cc, record_loop_init);
    preset_control_vtable[232/4] = record_menu_index;
    preset_form_vtable[1932/4] = record_section;
    for (int i = 836; i <= 856; i += 4) preset_form_vtable[i/4] = preset_get;
    if ((encoded_profiles & 15) == 4) {
        Variant cutoff, angle;
        put(&cutoff,fields->cutoff);
        put(&angle,fields->tangent);
        *(double *)((char *)preset_form+432) = fields->parameters[0];
        Variant t = {.type=0x4005,.value.p=(char *)preset_form+432};
        ((void (STD *)(Variant *,Variant *,Variant *,Variant *,Variant *))0x10c7fa0)
            ((Variant *)0x11879bc,(Variant *)0x11879cc,&cutoff,&t,&angle);
    }
    ((void (STD *)(void *))0x101b1b0)(preset_form);
    fail(99);
}
