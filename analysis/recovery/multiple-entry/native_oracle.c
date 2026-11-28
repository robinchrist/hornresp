/* Native simultaneous entry solve, starting after the section matrix construction. */
#define run unused_topology_run
#include "../topologies/native_oracle.c"
#undef run

static unsigned char form[4200], frame[0x1200];
static char *const locals = (char *)frame + 0x1100;
static int ways;
static Variant amps[5][3];
static int polarity[2];
static double *packet_values;
static Variant duct_material[3];
static Variant media[4][4];

static void STD duct_prefix_array(void *descriptor, void *template_data, u32 type) {
    if (template_data == (void *)0x480474 && type == 12) return;
    array_construct(descriptor,template_data,type);
}

static void filled_duct(void) {
    int profile=(int)packet_values[6], entry=(int)packet_values[8];
    Variant areas[2], length, index, out[8];
    put(areas,packet_values[3]); put(areas+1,packet_values[4]);
    put(&length,packet_values[5]); put(&index,entry);
    const u32 curves[]={0x110f950,0x11116a0,0x1112b30};
    typedef void (STD *Fn)(Variant *,Variant *,Variant *,Variant *,Variant *,Variant *,
                           Variant *,Variant *,Variant *,Variant *,Variant *,Variant *);
    ((Fn)curves[profile])(areas,areas+1,&length,out,out+1,out+2,out+3,out+4,out+5,out+6,out+7,&index);
    for (int i=0;i<8;++i) ((double *)0x30010080)[i]=number(out+i);
    fail(0);
}
static double STD decimal_power(double base,double exponent) {
    if (base==10 && exponent==-5) return 1e-5;
    if (base==10 && exponent==11) return 1e11;
    return power(base,exponent);
}
static double local(unsigned offset) { return number((Variant *)(locals-offset)); }
static double member(unsigned offset) { return number((Variant *)(form+offset)); }
#include "record_fixture.inc"
static int STD filter_control_item(void *self,int index,void **out) {
    (void)self; (void)index;
    *out=&record_control;
    return 0;
}
static void crossover_fixture(double *input) {
    static void *wizard_vtable[256];
    static Variant coefficients[9][8], controls[9][2];
    const unsigned fields[]={3892,3920,3948,4004,4060,4032,4088,3836,3864};
    for(unsigned i=0;i<9;++i) {
        *(Variant **)(form+3584+28*i)=coefficients[i];
        *(Variant **)(form+fields[i])=controls[i];
        put(&controls[i][0],i<7 ? input[i+2] : 0);
        put(&controls[i][1],i<7 ? input[i+2] : 0);
        put(&coefficients[i][(int)input[9]-1],input[11+i]);
        put(&coefficients[i][(int)input[10]-1],input[20+i]);
    }
    *(void **)form=wizard_vtable;
    wizard_vtable[1]=wizard_vtable[2]=ignore_ref;
    wizard_vtable[251]=get_record_control;
    record_control_vtable[16]=filter_control_item;
    record_control_vtable[20]=read_record_caption;
    bind_ascii_caption(input[1] ? " On" : " Off");
    put((Variant *)0x1187320,input[0]);
    install(0x4010e4,horn_obj_set);
    install(0x401060,release_list);
    install(0x401144,compare_record_caption);
    install(0x4012e8,release);
    install(0x4012ec,release);
    ((void (STD *)(void *))0xafabc0)(form);
    ((double *)0x30010080)[0]=number(&controls[7][0]);
    ((double *)0x30010080)[1]=number(&controls[8][0]);
    fail(0);
}
static Variant *FAST store_result(Variant *out, Variant *source) {
    copy(out,source);
    if (ways==4 && (u32)__builtin_return_address(0)==0xaf102f) {
        const unsigned short pairs[] = {0x8c8,0x39c,0x30c,0x648,0x5b8,0x8b8,0x858,0x2ec};
        double *r=(double *)0x30010080;
        for (unsigned i=0; i<8; ++i) r[i]=local(pairs[i]);
        fail(0);
    }
    if (ways==7 && (u32)__builtin_return_address(0)==0xb00978) {
        const unsigned short pairs[] = {0xcec,0x4dc,0x41c,0x8dc,0x82c,0xcbc,
                                         0x84c,0xcdc,0xc1c,0x40c,0x31c,0x81c};
        double *r=(double *)0x30012000;
        for (unsigned i=0; i<12; ++i) r[i]=local(pairs[i]);
        fail(0);
    }
    if ((ways==2 && (char *)out==(char *)form+3440) ||
        (ways==3 && (char *)out==(char *)form+3520)) {
        double *r=(double *)0x30010080;
        r[0]=local(ways==2?0x5e8:0x87c); r[1]=local(0x20);
        r[2]=member(3344); r[3]=member(3472);
        r[4]=member(3360); r[5]=member(3488);
        r[6]=member(ways==2?3376:3392); r[7]=member(ways==2?3504:3520);
        r[8]=member(3312); r[9]=member(3440);
        fail(0);
    }
    return out;
}
void run(void) {
    const unsigned short two[] = {
        0x8c8,0x39c,0x30c,0x648, 0x5b8,0x8b8,0x858,0x2ec, 0xf0,0x478,
        0x2dc,0x708,0x60,0x6f8, 0x38c,0x7b8,0x130,0x7a8
    };
    const unsigned short three[] = {
        0xcec,0x4dc,0x41c,0x8dc,0x82c,0xcbc, 0x84c,0xcdc,0xc1c,0x40c,0x31c,0x81c, 0x550,0xa2c,
        0x3ec,0x9bc,0x70,0x9ac, 0x65c,0xbec,0x2ec,0xbdc,
        0x4cc,0xa9c,0x140,0xa8c, 0x5a0,0xb5c,0x200,0xb4c
    };
    /* Driving pressures, source impedances, tail load, between-entry matrices,
       then side duct matrices. Native coefficients are A, Im B, Im C, D. */
    ways=*(u32 *)0x30011000-370;
    setup();
    *(void **)(locals+8)=form;
    install(0x401018,store_result);
    double *input=(double *)0x30011004;
    if (ways==11 || ways==12) record_fixture(370+ways,input);
    if (ways==13) delay_fixture(input);
    if (ways==14) crossover_fixture(input);
    if (ways==8) {
        int entry=input[8];
        if (input[6]<0 || input[6]>2 || (entry!=2 && entry!=3) || (entry==3 && input[9]!=3)) fail(96);
        packet_values=input;
        put((Variant *)0x1187320,input[0]); put((Variant *)0x1187024,input[1]);
        put((Variant *)0x1187044,input[2]); put((Variant *)0x1187054,1000*input[2]);
        if (input[7]>0) {
            put(duct_material+entry-1,input[7]);
            *(u16 *)(form+836+(entry-2)*2)=0xffff;
        }
        *(Variant **)(form+2824)=duct_material;
        *(Variant **)0x11874c8=media[0]; *(Variant **)0x11874e4=media[1];
        *(Variant **)0x1187c30=media[2]; *(Variant **)0x1187c4c=media[3];
        install(0x40114c,duct_prefix_array);
        install(0x4012f8,filled_duct);
        ((void (STD *)(void *))(input[9]==3?0xafd9f0:0xaee890))(form);
        fail(99);
    }
    if (ways==4 || ways==7) {
        /* 0xaee890 after the crossover and equalizer, through the SI to cgs writes. */
        double omega=6.2831853071795864769*input[0];
        install(0x401248,decimal_power);
        put((Variant *)0x1187adc,omega);
        put((Variant *)0x11874a8,omega/input[1]);
        unsigned ptrs[] = {472,1116,3836,3864,360};
        for (unsigned i=0;i<5;++i) *(Variant **)(form+ptrs[i])=amps[i];
        int signs=(int)input[2];
        polarity[1]=signs>0?1:-1;
        polarity[0]=ways==4?signs:signs-10*polarity[1];
        *(int **)(form+1028)=polarity;
        *(int *)(form+448)=(int)input[ways==4?31:3];
        for (unsigned j=0;j<(ways==4?2:3);++j) {
            double *band=input+(ways==4?3:4)+12*j;
            for (unsigned i=0;i<7;++i) put((Variant *)(form+1620+272*j+32*i),band[i]);
            for (unsigned i=0;i<5;++i) put(amps[i]+j,band[7+i]);
        }
        if (ways==4)
            __asm__ volatile("mov %0,%%ebp\n mov 0x401270,%%ebx\n mov 0x4011a0,%%esi\n mov 0x401018,%%edi\n mov $0xaefbbd,%%eax\n jmp *%%eax" :: "r"(locals) : "memory");
        else
            __asm__ volatile("mov %0,%%ebp\n mov 0x401270,%%ebx\n mov 0x401018,%%esi\n mov 0x4011a0,%%edi\n mov $0xafeff7,%%eax\n jmp *%%eax" :: "r"(locals) : "memory");
        __builtin_unreachable();
    }
    int complex_ducts=ways==9 || ways==10;
    if (complex_ducts) ways-=7;
    if (ways!=2 && ways!=3) fail(96);
    const unsigned short *offsets=ways==2?two:three;
    for(unsigned i=0;i<(ways==2?sizeof(two):sizeof(three))/sizeof(*offsets);++i)
        put((Variant *)(locals-offsets[i]),input[i]);
    if (complex_ducts) {
        const unsigned short two_sides[]={0x38c,0x25c,0x848,0x7b8,0x24c,0x130,0x7a8,0x628};
        const unsigned short three_sides[]={0x4cc,0x30c,0xbfc,0xa9c,0x2fc,0x140,0xa8c,0x8cc,
                                           0x5a0,0x3dc,0xcac,0xb5c,0x3cc,0x200,0xb4c,0x99c};
        const unsigned short *sides=ways==2?two_sides:three_sides;
        int offset=8*ways-2;
        for(int i=0;i<8*(ways-1);++i) put((Variant *)(locals-sides[i]),input[offset+i]);
    }
    if (ways==2)
        __asm__ volatile("mov %0,%%ebp\n mov 0x401270,%%ebx\n mov 0x4011a0,%%esi\n mov 0x401018,%%edi\n mov $0xaf3255,%%eax\n jmp *%%eax" :: "r"(locals) : "memory");
    else
        __asm__ volatile("mov %0,%%ebp\n mov 0x401270,%%ebx\n mov 0x401018,%%esi\n mov 0x4011a0,%%edi\n mov $0xb03aeb,%%eax\n jmp *%%eax" :: "r"(locals) : "memory");
    __builtin_unreachable();
}
