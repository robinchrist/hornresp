typedef struct {
    double _Complex load, mouth_q, mouth_p;
    double radiation_r;
} FrameFace;

static double _Complex variant_pair(Variant *real, Variant *imag) {
    double _Complex number_pair;
    __real__ number_pair=number(real);
    __imag__ number_pair=number(imag);
    return number_pair;
}

static void put_pair(Variant *values, double _Complex pair) {
    put(values,__real__ pair); put(values+1,__imag__ pair);
}

static FrameFace frame_face(Request *r, unsigned rear, double _Complex q) {
    const double *v=r->input;
    double depth=v[4+rear], fr=v[6+rear], tal=v[8+rear];
    double a=depth>.1?v[1]:v[2];
    double _Complex terminal=piston(a,v[3]);
    FrameFace result={.load=terminal,.mouth_q=q,.mouth_p=q*terminal,.radiation_r=__real__ terminal};
    if (depth<=.1) return result;
    unsigned segment=rear?4:1;
    Variant area,length,index,label={.type=8,.value.p=(void *)profiles[0]};
    put(&area,a); put(&length,depth); put(&index,segment);
    int filled=fr>0 && tal!=100 && tal!=-100;
    if (filled) {
        Request material={0,{v[0],0,a,a,depth,tal,fr,
                            __real__ terminal,__imag__ terminal,segment,v[3],0}};
        filled_matrix(&material,rear,&result.load);
    } else {
        typedef void (STD *Load)(Variant *,Variant *);
        ((Load)0x10c01f0)(&area,&length);
        result.load=variant_pair((Variant *)0x118783c,(Variant *)0x1187bc0);
    }
    Variant state[4];
    put_pair(state,q); put_pair(state+2,q*result.load);
    if (filled) {
        typedef void (STD *Forward)(Variant *,Variant *,Variant *,Variant *,Variant *,
                                    Variant *,Variant *,Variant *,Variant *);
        ((Forward)(rear?0x1166f10:0x11667f0))(&area,&area,&length,&label,state,state+1,
                                                state+2,state+3,&index);
    } else {
        typedef void (STD *Forward)(Variant *,Variant *,Variant *,Variant *,Variant *,Variant *);
        ((Forward)0x10fca10)(&area,&length,state,state+1,state+2,state+3);
    }
    result.mouth_q=variant_pair(state,state+1);
    result.mouth_p=variant_pair(state+2,state+3);
    return result;
}

static __attribute__((noreturn)) void capture_watts(void) {
    out[8]=number((Variant *)0x11877a4);
    out[9]=number((Variant *)0x11877b4);
    finish(0);
}

static __attribute__((naked,noreturn)) void original_frame_watts(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%eax; mov %eax,8(%ebp);"
                     "mov 0x401270,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi;"
                     "mov $0xdf587e,%eax; jmp *%eax");
}

static void measure_frame(Request *r,unsigned capture_rear) {
    const double *v=r->input;
    if(capture_rear>1) finish(97);
    double _Complex q;
    __real__ q=v[10]; __imag__ q=v[11];
    prepare_air(v[0]);
    FrameFace front=frame_face(r,0,q), rear=frame_face(r,1,q);
    FrameFace selected=capture_rear ? rear : front;
    out[0]=__real__ front.load; out[1]=__imag__ front.load;
    out[2]=__real__ rear.load; out[3]=__imag__ rear.load;
    out[4]=__real__ selected.mouth_q; out[5]=__imag__ selected.mouth_q;
    out[6]=__real__ selected.mouth_p; out[7]=__imag__ selected.mouth_p;
    char *base=(char *)frame+3500;
    put((Variant *)(base-0x1e4),__real__ front.mouth_q);
    put((Variant *)(base-0x374),__imag__ front.mouth_q);
    put((Variant *)(base-0x114),__real__ rear.mouth_q);
    put((Variant *)(base-0x2d4),__imag__ rear.mouth_q);
    put((Variant *)(base-0x204),rear.radiation_r);
    put(field(840),front.radiation_r);
    double q2=v[10]*v[10]+v[11]*v[11];
    put((Variant *)0x11877a4,1e-7*q2*__real__ front.load);
    put((Variant *)0x11877b4,1e-7*q2*__real__ rear.load);
    *(short *)0x11873e2=v[4]<=.1?-1:0;
    *(short *)0x11873e4=v[5]<=.1?-1:0;
    *(short *)0x1188410=-1;
    *(void **)0x11888b0=segment_loss_enabled;
    install(0x4012f8,capture_watts);
    original_frame_watts();
}

static __attribute__((noreturn)) void capture_angular_pressure(void) {
    out[0]=number((Variant *)(frame+3500-0x2b4));
    finish(0);
}

static __attribute__((naked,noreturn)) void original_angular_pressure(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%eax; mov %eax,8(%ebp);"
                     "mov 0x401270,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi;"
                     "mov $0xdf72c1,%eax; jmp *%eax");
}

static void measure_angular_pressure(Request *r) {
    const double *v=r->input;
    char *base=(char *)frame+3500;
    prepare_air(v[0]);
    put(field(2520), v[1]);
    put(field(636), v[2]);
    put((Variant *)(base-0x394),v[3]); put((Variant *)(base-0x264),v[4]);
    put((Variant *)(base-0x244),v[5]); put((Variant *)(base-0x134),v[6]);
    install(0x4012f8,capture_angular_pressure);
    original_angular_pressure();
}
