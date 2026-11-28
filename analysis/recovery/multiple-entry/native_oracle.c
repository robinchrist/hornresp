/* Native simultaneous entry solve, starting after the section matrix construction. */
#define run unused_topology_run
#include "../topologies/native_oracle.c"
#undef run

static unsigned char form[4200], frame[0x1200];
static char *const locals = (char *)frame + 0x1100;
static int ways;
static Variant amps[5][3];
static int polarity[2];
static double STD decimal_power(double base,double exponent) {
    if (base==10 && exponent==-5) return 1e-5;
    if (base==10 && exponent==11) return 1e11;
    return power(base,exponent);
}
static double local(unsigned offset) { return number((Variant *)(locals-offset)); }
static double member(unsigned offset) { return number((Variant *)(form+offset)); }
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
    if (ways!=2 && ways!=3) fail(96);
    const unsigned short *offsets=ways==2?two:three;
    for(unsigned i=0;i<(ways==2?sizeof(two):sizeof(three))/sizeof(*offsets);++i)
        put((Variant *)(locals-offsets[i]),input[i]);
    if (ways==2)
        __asm__ volatile("mov %0,%%ebp\n mov 0x401270,%%ebx\n mov 0x4011a0,%%esi\n mov 0x401018,%%edi\n mov $0xaf3255,%%eax\n jmp *%%eax" :: "r"(locals) : "memory");
    else
        __asm__ volatile("mov %0,%%ebp\n mov 0x401270,%%ebx\n mov 0x401018,%%esi\n mov 0x4011a0,%%edi\n mov $0xb03aeb,%%eax\n jmp *%%eax" :: "r"(locals) : "memory");
    __builtin_unreachable();
}
