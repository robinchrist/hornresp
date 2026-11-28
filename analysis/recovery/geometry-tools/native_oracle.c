/* Included after the shared numeric Variant support. */

static unsigned char geometry_frame[0x900] __attribute__((used));
static u32 geometry_stack __attribute__((used));
static Variant diameters[3], angles[2], tube[8];
static u32 geometry_form[512];
static void *geometry_vtable[470];
static double tube_crossover_view;

static void STD geometry_on_error(unsigned mode) { (void)mode; }

static Variant *STD geometry_round(Variant *out, Variant *source, int digits) {
    double scale = digits==1 ? 10 : digits==2 ? 100 : digits==3 ? 1000 : 1;
    double scaled = number(source)*scale, rounded;
    __asm__("fldl %1; frndint; fstpl %0" : "=m"(rounded) : "m"(scaled) : "st");
    return put(out, rounded/scale);
}

static void STD test_tube_dip(void *form) {
    char *fields = form;
    put((Variant *)(fields+56), tube_crossover_view / number((Variant *)(fields+76)));
}

static void finish_tube_length(void) {
    ((double *)0x30010080)[0] = number((Variant *)((char *)geometry_form+76));
    fail(0);
}

static void geometry_exit_proc(void) {}
static Variant profile_widths[2], taper_labels[2];
static u16 taper_names[3][4] = {{'C','o','n',0}, {'E','x','p',0}, {'U','n','i',0}};
static Variant exact_rows[5][8192];
static u32 exact_descriptors[5][6];

static void exact_resize(unsigned type, Variant *array, unsigned dimensions, int upper, int lower) {
    if (type != 0x200c || array->type != 0x600c || dimensions != 1 || lower || upper < 0 || upper >= 8192)
        fail(87);
    u32 **target = array->value.p;
    if (!*target) fail(87);
    (*target)[4] = upper+1;
}

static void exact_resize_native(unsigned flags, unsigned bytes, u32 **target, unsigned type,
                                unsigned dimensions, int upper, int lower) {
    if (flags != 0x880 || bytes != 16 || type != 12 || dimensions != 1 || lower || upper >= 8192)
        fail(88);
    *target = exact_descriptors[4];
    (*target)[4] = upper+1;
}

static Variant *exact_element(Variant *array, unsigned dimensions, Variant *index) {
    if (array->type != 0x600c || dimensions != 1) fail(89);
    u32 *descriptor = *(u32 **)array->value.p;
    int i = number(index);
    if (i < 0 || i >= descriptor[4]) fail(89);
    return (Variant *)descriptor[3]+i;
}

static Variant *exact_store(Variant *array, unsigned dimensions, Variant value, Variant index) {
    return copy(exact_element(array, dimensions, &index), &value);
}

static Variant *exact_load(Variant *out, Variant *array, unsigned dimensions, Variant index) {
    return copy(out, exact_element(array, dimensions, &index));
}

static int exact_index, exact_count;

static void exact_erase(int unused, void *array) {
    if (unused || array != (void *)0x1188634) fail(89);
    int row = exact_index < 0 ? exact_count-1 : exact_index;
    if (row >= exact_count || row < 0) fail(89);
    double *out = (double *)0x30010080;
    out[0]=exact_count;
    for (int i=0;i<4;++i) {
        out[1+i]=number(exact_rows[i]+row);
        out[5+i]=number(exact_rows[i]+exact_count-1);
    }
    fail(0);
}

static Variant *FAST exact_move(Variant *out, Variant *value) {
    if (out->type == 0x4003) {
        *(int *)out->value.p = number(value);
        return out;
    }
    return copy(out,value);
}

static Variant *FAST geometry_copy(Variant *out, Variant *source) {
    if ((source->type & 0xfff)==8) {
        *out = *source;
        return out;
    }
    return copy(out,source);
}

static short STD geometry_equal(Variant *right, Variant *left) {
    if ((right->type & 0xfff)==8 && (left->type & 0xfff)==8) {
        u16 *a=right->value.p, *b=left->value.p;
        while (*a && *a==*b) { ++a; ++b; }
        return *a==*b ? -1 : 0;
    }
    return equal(right,left);
}

static __attribute__((naked,noinline)) void enter_geometry(u32 target, u32 form, u32 move, u32 bx) {
    __asm__("push %ebp; push %ebx; push %esi; push %edi;"
            "mov %esp,geometry_stack; mov 20(%esp),%eax; mov 24(%esp),%esi;"
            "mov 28(%esp),%edi; mov 32(%esp),%ebx; mov $geometry_frame+0x800,%ebp; jmp *%eax");
}

static __attribute__((naked)) void resume_adaptor_radius(void) {
    __asm__("mov $2,%ebx; jmp 0x4c0a6a");
}

static __attribute__((naked,noreturn)) void leave_geometry(void) {
    __asm__("mov geometry_stack,%esp; pop %edi; pop %esi; pop %ebx; pop %ebp; ret");
}

static void fixture_jump(u32 address) {
    *(u16 *)address = 0x25ff;
    *(u32 *)(address+2) = 0x4012f8;
}

static Variant *geometry_local(unsigned offset) {
    return (Variant *)(geometry_frame+0x800-offset);
}

static Variant volume_slots[9];

static void finish_system_volume(void) {
    double *out=(double *)0x30010080;
    out[0]=number(geometry_local(0x15c));
    for (int i=1;i<=8;++i) out[i]=number(volume_slots+i);
    fail(0);
}

static Variant *FAST adaptor_move(Variant *out, Variant *value) {
    copy(out, value);
    if (out == (Variant *)0x1187074) leave_geometry();
    return out;
}

static Variant *FAST tube_move(Variant *out, Variant *value) {
    copy(out, value);
    if (out == tube+7) leave_geometry();
    return out;
}

#include "construction_fixture.inc"

void run(void) {
    setup();
    u16 control;
    __asm__ volatile("fnstcw %0" : "=m"(control));
    control = (control & ~0x300) | 0x200;
    __asm__ volatile("fldcw %0" : : "m"(control));
    install(0x4011c4, to_double);
    install(0x4011c8, geometry_round);
    install(0x4010e0, geometry_on_error);
    install(0x4010d4, geometry_exit_proc);
    Request request = *(Request *)0x30010000;
    double *out = (double *)0x30010080;
    if (request.operation == 1) {
        put(diameters, request.input[0]);
        put(diameters+1, request.input[1]);
        put(angles, request.input[2]);
        put(angles+1, request.input[3]);
        *(Variant **)0x118722c = diameters;
        *(Variant **)0x11879fc = angles;
        /* Skip the textbox length display between the two numeric blocks. */
        install(0x4012f8, resume_adaptor_radius);
        fixture_jump(0x4c0963);
        enter_geometry(0x4c0711, 0, (u32)adaptor_move, 0);
        out[0] = number(diameters+2);
        out[1] = number((Variant *)0x1187074);
        fail(0);
    }
    if (request.operation >= 2 && request.operation <= 4) {
        geometry_form[25]=(u32)tube;
        put(geometry_local(0x9c), request.input[0]);
        put(geometry_local(0x4c), request.input[1]);
        put(geometry_local(0x110), request.input[2]);
        put(geometry_local(0x164), request.input[request.operation == 4 ? 0 : 1]);
        put(geometry_local(0x7c), request.input[2]);
        put(geometry_local(0xc0), 3);
        u32 entry = request.operation == 2 ? 0x10ade43 :
                    request.operation == 3 ? 0x10aec30 : 0x10ae54e;
        enter_geometry(entry,
                       (u32)geometry_form, (u32)tube_move, (u32)equal);
        for (int i=0; i<8; ++i) out[i] = number(tube+i);
        fail(0);
    }
    if (request.operation == 5) {
        Variant input[6];
        for (int i=0;i<5;++i) put(input+i, request.input[i]);
        *(u16 *)0x118841e = request.input[5] != 0;
        *(u16 *)0x11873e2 = request.input[6] != 0;
        *(u16 *)0x11873e4 = request.input[7] != 0;
        typedef void (STD *Fn)(Variant *, Variant *, Variant *, Variant *, Variant *, Variant *);
        ((Fn)0x1180330)(input,input+1,input+2,input+3,input+4,input+5);
        out[0] = number(input+5);
        out[1] = number((Variant *)0x1188870);
        out[2] = number((Variant *)0x1188880);
        fail(0);
    }
    if (request.operation == 6) {
        Variant points[8];
        for (int i=0;i<6;++i) put(points+i, request.input[i]);
        typedef void (STD *Fn)(void *, Variant *, Variant *, Variant *, Variant *,
                              Variant *, Variant *, Variant *, Variant *);
        ((Fn)0xfca120)(geometry_form,points,points+1,points+2,points+3,points+4,points+5,points+6,points+7);
        out[0]=number(points+6);
        out[1]=number(points+7);
        fail(0);
    }
    if (request.operation == 7) {
        geometry_form[0] = (u32)geometry_vtable;
        geometry_vtable[456] = test_tube_dip;
        put((Variant *)((char *)geometry_form+76), request.input[0]);
        put((Variant *)0x11870c0, request.input[1]);
        put((Variant *)0x1187ab8, request.input[2]);
        put((Variant *)0x1187024, request.input[3]);
        tube_crossover_view = request.input[0]*request.input[4];
        fixture_jump(0xff128b);
        install(0x4012f8, finish_tube_length);
        ((void (STD *)(void *))0xff0f80)(geometry_form);
    }
    if (request.operation == 8) {
        unsigned taper=request.input[0];
        if (taper>2) fail(85);
        put(profile_widths,request.input[1]);
        put(profile_widths+1,request.input[2]);
        taper_labels[1].type = 8;
        taper_labels[1].value.p = taper_names[taper];
        *(Variant **)0x1187418 = profile_widths;
        *(Variant **)0x11873f8 = taper_labels;
        install(0x401018,geometry_copy); install(0x40128c,geometry_copy);
        install(0x401150,geometry_equal);
        Variant input[8];
        put(input,1);
        for (int i=1;i<6;++i) put(input+i,request.input[2+i]);
        typedef void (STD *Fn)(void *, Variant *, Variant *, Variant *, Variant *,
                              Variant *, Variant *, Variant *, Variant *);
        ((Fn)0xfbb420)(geometry_form,input,input+1,input+2,input+3,input+4,input+5,input+6,input+7);
        out[0]=number(input+6);
        out[1]=number(input+7);
        fail(0);
    }
    if (request.operation == 9) {
        Variant input[3], count_arg, arrays[4];
        u32 *descriptors[4];
        exact_index=request.input[4];
        count_arg.type=0x4003;
        count_arg.value.p=&exact_count;
        for (int i=0;i<3;++i) put(input+i,request.input[i]);
        put((Variant *)0x1187024, request.input[3]);
        for (int i=0;i<5;++i) {
            exact_descriptors[i][0]=1;
            exact_descriptors[i][1]=16;
            exact_descriptors[i][3]=(u32)exact_rows[i];
            if (i==4) break;
            descriptors[i]=exact_descriptors[i];
            arrays[i].type=0x600c;
            arrays[i].value.p=&descriptors[i];
        }
        install(0x40101c,exact_resize);
        install(0x401194,exact_resize);
        install(0x401170,exact_resize_native);
        install(0x401054,exact_store);
        install(0x4010f4,exact_load);
        install(0x401118,exact_erase);
        install(0x401120,exact_move);
        typedef void (STD *Fn)(void *, Variant *, Variant *, Variant *, Variant *,
                               Variant *, Variant *, Variant *, Variant *);
        ((Fn)0xfccc90)(geometry_form,input,input+1,input+2,&count_arg,arrays,arrays+1,arrays+2,arrays+3);
    }
    if (request.operation == 10) construction_run(request);
    if (request.operation == 11) construction_wireframe(request);
    if (request.operation == 12) {
        double matrix[16];
        typedef void (STD *Fn)(double *, const double *, const double *);
        ((Fn)0x10b0a30)(matrix,request.input,request.input+1);
        for (int y=0;y<3;++y)
            for (int x=0;x<3;++x) out[y*3+x]=matrix[y*4+x];
        fail(0);
    }
    if (request.operation == 13) {
        for (int i=0;i<8;++i) put(volume_slots+i+1,request.input[i]);
        *(Variant **)0x1187a8c=volume_slots;
        put((Variant *)((char *)geometry_form+0x670),!request.input[8]);
        install(0x401278,geometry_copy);
        install(0x401090,construction_format);
        install(0x4012f8,finish_system_volume);
        fixture_jump(0xe8edba);
        enter_geometry(0xe8ec79,(u32)geometry_form,(u32)copy,0);
    }
    fail(86);
}
