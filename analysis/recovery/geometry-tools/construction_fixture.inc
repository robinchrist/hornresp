/* Included by the geometry harness for 0xfaea90 construction rows and export. */
static Variant construction_rows[9][256], construction_fields[16];
static u32 construction_arrays[9][6];
static u32 **construction_bindings[9];
static unsigned construction_array_count, construction_row;
static void *construction_main, *construction_fields_object, *construction_field_object;
static void *construction_main_slots[211], *construction_fields_slots[17], *construction_field_slots[41];
static u16 construction_names[][4] = {
    {'B','e','s',0}, {'H','y','p',0}, {'O','b','l',0}, {'R','a','d',0},
    {'S','p','h',0}, {'T','r','a',0}, {'C','o','n',0}, {'P','a','r',0},
    {'E','x','p',0}, {'L','e','c',0},
};
static Variant construction_lec_values[3][11];
static u32 construction_lec_arrays[3][6];

static void construction_resize(unsigned flags, unsigned bytes, u32 **target, unsigned type,
                                unsigned dimensions, int upper, int lower) {
    if (flags != 0x880 || bytes != 16 || type != 12 || dimensions != 1 || lower || upper >= 256)
        fail(87);
    unsigned slot = 0;
    while (slot < construction_array_count && construction_bindings[slot] != target) ++slot;
    if (slot >= 9) fail(87);
    if (slot == construction_array_count) {
        construction_bindings[slot] = target;
        ++construction_array_count;
    }
    u32 *descriptor = construction_arrays[slot];
    descriptor[0]=1;
    descriptor[1]=16;
    descriptor[3]=(u32)construction_rows[slot];
    descriptor[4]=upper+1;
    *target = descriptor;
}

static Variant *FAST construction_copy(Variant *out, Variant *value) {
    geometry_copy(out,value);
    Variant *angle = (Variant *)(*(u32 **)0x1188630 ? (*(u32 **)0x1188630)[3] : 0);
    if (angle && out == angle+construction_row) {
        double *row = (double *)0x30010080;
        row[0]=number((Variant *)(*(u32 **)0x1188638)[3]+construction_row);
        row[1]=number(construction_rows[4]+construction_row);
        row[2]=number((Variant *)(*(u32 **)0x118863c)[3]+construction_row);
        row[3]=number(out);
        fail(0);
    }
    return out;
}

static unsigned construction_field;
static void *STD construction_get_fields(void *form) {
    (void)form;
    return &construction_fields_object;
}
static int STD construction_get_field(void *fields, unsigned index, void **out) {
    (void)fields;
    if (index >= 16) fail(87);
    construction_field=index;
    *out=&construction_field_object;
    return 0;
}
static int STD construction_get_text(void *field, void **out) {
    (void)field;
    *out=construction_fields+construction_field;
    return 0;
}
static void *STD construction_set_object(void **out, void *object) {
    *out=object;
    return object;
}
static void FAST construction_free_string(void **value) { *value=0; }
static void STD construction_fake_dimensions(void *form, Variant *section, Variant *throat, Variant *mouth,
                                            Variant *length, Variant *area, Variant *x, Variant *a, Variant *b) {
    (void)form; (void)section; (void)throat; (void)mouth; (void)length; (void)area; (void)x;
    put(a,1);
    put(b,1);
}
static double STD construction_power(double base, double exponent) {
    if (base == 10 && exponent == -6) return 1e-6;
    if (exponent == 2) return base*base;
    return power(base,exponent);
}
static Variant *STD construction_format(Variant *out, Variant *value, Variant *pattern, int first, int week) {
    if (first != 1 || week != 1 || (pattern->type & 0xfff) != 8) fail(87);
    return copy(out,value); /* The prepared tractrix area was already truncated to cents. */
}

static int STD construction_int(Variant *value) { return number(value); }

static void construction_lec(void) {
    const double values[3][10] = {
        {0,1,2,3,4,5,6,5,4,3}, {2,2.3,2.7,3.2,4,5,7,8,8.5,9},
        {0,.12,.15,.28,.5,1,2,-5,-1,-.25},
    };
    unsigned locations[] = {0x1188644, 0x1188648, 0x1188640};
    for (int i=0;i<3;++i) {
        u32 *descriptor=construction_lec_arrays[i];
        descriptor[0]=1;
        descriptor[1]=16;
        descriptor[3]=(u32)construction_lec_values[i];
        descriptor[4]=11;
        *(u32 **)locations[i]=descriptor;
        for (int j=0;j<10;++j) put(construction_lec_values[i]+j+1, values[i][j]);
    }
    put((Variant *)0x118868c,10);
    put((Variant *)0x11886a8,7);
    install(0x401260,construction_int);
}

static void construction_run(Request request) {
    unsigned profile=request.input[0];
    construction_row=request.input[8];
    if (profile >= sizeof(construction_names)/sizeof(construction_names[0]) || construction_row >= 256) fail(86);
    Variant args[7];
    put(args,1);
    put(args+1,1);
    for (int i=0;i<4;++i) put(args+2+i,request.input[1+i]);
    args[6].type=8;
    args[6].value.p=construction_names[profile];
    put((Variant *)0x1187330,request.input[5]);
    put((Variant *)0x11874f0,request.input[4]);
    put((Variant *)0x1187024,request.input[7]);
    put(construction_fields+3,request.input[9]);
    put(construction_fields+5,request.input[3]);
    put(construction_fields+7,request.input[6]);
    put(construction_fields+11,request.input[profile==5 ? 10 : 5]);
    put(construction_fields+15,request.input[10]);
    geometry_form[0]=(u32)geometry_vtable;
    geometry_vtable[456]=construction_fake_dimensions;
    construction_main=construction_main_slots;
    construction_fields_object=construction_fields_slots;
    construction_field_object=construction_field_slots;
    construction_main_slots[205]=construction_get_fields;
    construction_fields_slots[16]=construction_get_field;
    construction_field_slots[40]=construction_get_text;
    *(void **)0x11890b4=&construction_main;
    install(0x401018,construction_copy);
    install(0x40128c,construction_copy);
    install(0x401150,geometry_equal);
    install(0x4010e4,construction_set_object);
    install(0x401060,release_list);
    install(0x4012ec,construction_free_string);
    install(0x401214,to_double);
    install(0x401248,construction_power);
    install(0x401170,construction_resize);
    install(0x401278,geometry_copy);
    install(0x401090,construction_format);
    if (profile==9) construction_lec();
    typedef void (STD *Fn)(void *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
    ((Fn)0xfaea90)(geometry_form,args,args+1,args+2,args+3,args+4,args+5,args+6);
}

static unsigned wire_vertex_count, wire_edge_count, wire_vertex_index, wire_edge_index;
static unsigned wire_profile;

static int STD wire_get_label(void *field, void **out) {
    (void)field;
    *out=construction_names[wire_profile];
    return 0;
}

static int STD wire_compare(u16 *first, u16 *second) {
    while (*first && *first==*second) { ++first; ++second; }
    return *first-*second;
}

static void STD wire_vertex(void *form, double x, double y, double z) {
    (void)form;
    if (++wire_vertex_count == wire_vertex_index) {
        double *out=(double *)0x30010080;
        out[0]=x; out[1]=y; out[2]=z;
    }
}

static void STD wire_edge(void *form, unsigned high, unsigned low) {
    (void)form;
    if (++wire_edge_count == wire_edge_index) {
        double *out=(double *)0x30010080;
        out[3]=(u16)high; out[4]=(u16)low;
    }
    if (wire_vertex_count==186 && wire_edge_count==152) {
        ((double *)0x30010080)[5]=wire_vertex_count;
        ((double *)0x30010080)[6]=wire_edge_count;
        fail(0);
    }
}

static void construction_wireframe(Request request) {
    geometry_form[0]=(u32)geometry_vtable;
    *(u16 *)((char *)geometry_form+516)=2;
    geometry_vtable[457]=wire_edge;
    geometry_vtable[458]=wire_vertex;
    wire_vertex_index=request.input[7];
    wire_edge_index=request.input[8];
    construction_main=construction_main_slots;
    construction_fields_object=construction_fields_slots;
    construction_field_object=construction_field_slots;
    construction_main_slots[210]=construction_get_fields;
    construction_fields_slots[16]=construction_get_field;
    wire_profile=request.input[6] ? 9 : 6;
    construction_field_slots[20]=wire_get_label;
    *(void **)0x11890b4=&construction_main;
    unsigned locations[]={0x1188638,0x118863c};
    for (int j=0;j<2;++j) {
        construction_resize(0x880,16,(u32 **)locations[j],12,1,2,0);
        for (int i=0;i<3;++i) put(construction_rows[j]+i,request.input[2*i+j]);
    }
    install(0x401018,geometry_copy);
    install(0x4010e4,construction_set_object);
    install(0x401060,release_list);
    install(0x4012ec,construction_free_string);
    install(0x4011f8,construction_int);
    install(0x401144,wire_compare);
    ((void (STD *)(void *))0xff4820)(geometry_form);
}
