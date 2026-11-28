/* Bounded Wizard arithmetic with original methods and VB/OLE formatting. */
#include "format_support.inc"

static unsigned char editor[6200] __attribute__((used));
static unsigned char frame[4096] __attribute__((used));
static u32 editor_methods[932], main_methods[207], collection_methods[17], control_methods[80];
static u32 *main_object=main_methods, *collection=collection_methods, *control=control_methods;
static const struct {u32 bytes; u16 text[5];} decimal_pattern={8,{'0','.','0','0',0}};
static double saved[29];
static unsigned selection;
static Variant spectrum[3], frequency_index __attribute__((used));
static Variant dry_chart[8], overlay_chart[7];
static u32 dry_descriptor[8], overlay_descriptors[7][6];
static short pmax_visible;
static unsigned filter_probes;
static unsigned operation, count, last_save, drive_flags;
static u32 writes;
static double *const out=(double *)0x30010080;
static Variant frame_fr[5], frame_tal[5];
static unsigned frame_side;
static double boxplan_numbers[45];
static double *boxplan_rows[45];
static const u16 *boxplan_labels[45] __attribute__((used));
static const u16 *boxplan_profiles[6];
static unsigned label_kind, label_slider_position, label_strings_used;
static const u16 *label_caption;
static u16 label_strings[16][48];
static const u32 label_ts[]={0x456F00,0x456F18,0x456F24,0x456F30,0x456F0C};
static const u32 port_profiles[]={0x45CFF0,0x4522A0,0x4586EC,0x458588,0x45CFD8};
static const u16 profiles[3][4]={{'C','o','n',0},{'E','x','p',0},{'P','a','r',0}};
static const u32 flare_buttons[]={0x4522a0,0x4586ec,0x458588,0x45cff0,
                                  0x45d0c0,0x45d230,0x45d248};
static u16 *flare_captions[5];
static u16 export_decimal[2], export_separator[2];
static short export_filled;
static unsigned export_kind;
typedef Variant *(STD *Format)(Variant *,Variant *,Variant *,int,int);

static double *area(unsigned i) {return (double *)(editor+1424+8*i);}
static double *length(unsigned i) {return (double *)(editor+1568+8*i);}
static Variant *field(unsigned offset) {return (Variant *)(editor+offset);}

static void *STD get_collection(void *self) {return &collection;}
static void *STD get_control(void *self) {return &control;}
static u32 STD get_item(void *self,u32 index,void **item) {
    if(index>=29) finish(97);
    selection=index; *item=&control; return 0;
}
static u32 STD write_text(void *self,u16 *text) {
    if(writes&(1u<<selection)) finish(97);
    Variant str={.type=8,.value.p=text};
    saved[selection]=full_number(&str);
    writes|=1u<<selection;
    return 0;
}
static int STD compare_string(u16 *right,u16 *left) {
    static u16 empty[]={0};
    return profile_string_compare(right?right:empty,left?left:empty);
}
static short STD is_equal(Variant *right,Variant *left) {
    if((left->type&0xfff)==8 && (right->type&0xfff)==8)
        return profile_string_compare(right->value.p,left->value.p)==0?-1:0;
    return full_number(left)==full_number(right)?-1:0;
}
static double STD numeric(Variant *value) {return full_number(value);}
static Variant *STD absolute_numeric(Variant *out,Variant *value) {
    double n=full_number(value); return put(out,n<0?-n:n);
}
static double STD boxplan_number(const double *value) {return *value;}
static void FAST boxplan_copy(const u16 **dest,const u16 *source) {*dest=source;}
static double boxplan_value(unsigned offset) {
    Variant *value=field(offset);
    return value->type==8?boxplan_number(value->value.p):number(value);
}
static u16 *label_buffer(void) {
    if(label_strings_used>=16) finish(97);
    return label_strings[label_strings_used++];
}
static const u16 *STD label_integer(int number) {
    if(number<0 || number>9) finish(97);
    u16 *result=label_buffer(); *result='0'+number; return result;
}
static const u16 *STD label_cat(const u16 *right,const u16 *left) {
    u16 *result=label_buffer(), *next=result;
    while(*left) *next++=*left++;
    while(*right) *next++=*right++;
    return result;
}
static const u16 *FAST label_move(const u16 **dest,const u16 *source) {return *dest=source;}
static u32 STD label_get(void *self,const u16 **dest) {*dest=label_caption;return 0;}
static u32 STD label_set(void *self,const u16 *new_caption) {label_caption=new_caption;return 0;}
static u32 STD label_tick(void *self,u32 value) {label_slider_position=value;return 0;}
static u32 STD label_already_visible(void *self,short *dest) {*dest=-1;return 0;}
static u32 STD label_noop(void *self) {return 0;}
static Variant *STD label_right(Variant *out,Variant *value,unsigned chars) {
    if(chars!=1 || value->type!=9) finish(97);
    const u16 *end=label_caption;
    while(*(end+1)) ++end;
    out->type=8; out->value.p=(void *)end; return out;
}
static double STD label_digit(Variant *value) {
    if(value->type!=8) finish(97);
    return *(u16 *)value->value.p-'0';
}
static void capture(void) {
    if(operation==16) {
        out[0]=number(field(856)); out[1]=number(field(888));
        out[2]=number(frame_fr+frame_side); out[3]=number(frame_tal+frame_side);
    } else if(operation==20) {
        const unsigned offsets[]={0x284,0x224,0x174,0x324,0x1f4,0x384};
        for(unsigned i=0;i<6;++i) out[i]=number((Variant *)(frame+3500-offsets[i]));
        out[6]=number((Variant *)0x1187274);
        out[7]=number((Variant *)0x1187aa8);
    } else if(operation==19) {
        if(drive_flags&2) {
            out[0]=number(field(2520)); out[1]=*(short *)0x1188890!=0;
        } else {
            for(unsigned i=0;i<5;++i) if(boxplan_profiles[5]==(void *)port_profiles[i]) out[0]=i;
            out[1]=*(short *)(editor+224)!=0;
            out[2]=number((Variant *)0x11872dc);
        }
    } else if(operation==18) {
        switch(label_kind) {
            case 0: out[0]=*(int *)(editor+196); break;
            case 1: out[0]=*(int *)(editor+216); out[1]=number(field(1888)); break;
            case 2: out[0]=*(int *)(editor+448); out[1]=*(int *)(editor+456); break;
            case 3: for(unsigned i=0;i<5;++i)
                        if(*(u32 *)(editor+1236)==label_ts[i]) out[0]=i;
                    break;
            case 4: out[0]=number((Variant *)0x1188514); break;
            case 5: out[0]=label_slider_position; break;
            case 6: case 7: out[0]=*(short *)(editor+3528)!=0; break;
        }
    } else if(operation==17) {
        if(drive_flags&4) {
            const unsigned offsets[]={2744,1760,1840,2696,2264,2136,2616};
            for(unsigned i=0;i<7;++i) out[i]=boxplan_value(offsets[i]);
            out[7]=boxplan_value(2896); out[8]=boxplan_value(2520);
            out[9]=*(short *)0x1187662;
        } else {
            for(unsigned i=0;i<6;++i) out[i]=*area(i);
            for(unsigned i=0;i<3;++i) out[i+6]=*length(i);
            out[9]=boxplan_profiles[2]==profiles[1];
        }
    } else if(operation==1) {
        for(unsigned i=0;i<8;++i) out[i]=*area(i);
        out[8]=number(field(2896));
    } else if(operation==2) {
        unsigned base=last_save?9:0;
        for(unsigned i=base;i<count*3 && i<base+9;++i) {
            unsigned index=4+4*(i/3)+i%3;
            if(!(writes&(1u<<index))) finish(97);
            out[i-base]=saved[index];
        }
        out[9]=writes;
    } else if(operation==3) out[0]=number(field(2520));
    else if(operation==4) {
        for(unsigned i=0;i<4;++i) out[i]=*length(i);
        out[4]=number(field(116));
    }
    else if(operation==9) out[0]=number((Variant *)(frame+3500-0x48));
    else if(operation==13) {
        for(unsigned i=1;i<=4;++i)
            for(unsigned j=0;j<sizeof(flare_buttons)/sizeof(flare_buttons[0]);++j)
                if(flare_captions[i]==(void *)flare_buttons[j]) out[i-1]=j;
    } else if(operation==14) {
        for(unsigned i=0;i<8;++i) out[i]=*area(i);
    } else if(operation==15) {
        out[2]=export_kind==4?*(int *)(frame+3500-0x28):number((Variant *)0x1187320);
    } else if(operation==12) {
        if(filter_probes!=2) finish(97);
        for(unsigned i=0;i<7;++i) out[i]=number(overlay_chart+i);
        out[7]=number((Variant *)0x11873ac);
    }
    else if(operation==8 && (drive_flags&8)) {
        out[0]=number(field(1032)); out[1]=number(field(1048));
        out[2]=number(field(1000)); out[3]=number(field(1016));
        out[4]=number((Variant *)0x1187740);
        out[5]=number((Variant *)0x11879a8);
        for(unsigned i=0;i<3;++i) out[6+i]=number(spectrum+i);
        out[9]=(*(short *)0x1187290!=0) + 2*(*(short *)(editor+212)!=0);
    } else if(operation==8) {
        static const unsigned offsets[]={5836,5900,5852,5916,5212,5660};
        for(unsigned i=0;i<6;++i) out[i]=number(field(offsets[i]));
        out[6]=number((Variant *)0x1187c00); out[7]=number((Variant *)0x1187c10);
        out[8]=number((Variant *)0x1187274); out[9]=number(field(5964));
    } else if(operation==6) {
        if(writes!=(1u<<28)) finish(97);
        out[0]=saved[28];
    }
    finish(0);
}
static __attribute__((naked,noreturn)) void width(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%esi; mov $0xd810fc,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void path(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%esi; xor %ebx,%ebx; mov $0xda8c89,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void redistribute(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%esi; mov 0x401004,%ebx;"
                     "mov $0xd59074,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void save_volume(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%ebx; mov %ebx,8(%ebp);"
                     "mov 0x401278,%esi; mov 0x401090,%edi; mov $0xcf3af3,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void save(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%ebx; mov %ebx,8(%ebp);"
                     "mov 0x401278,%esi; mov 0x401090,%edi; mov $0xcf1cfa,%eax; jmp *%eax");
}
static u32 STD pmax_visibility(void *self, short *value) {
    *value=pmax_visible;
    return 0;
}
static u32 STD capture_filter_enable(void *self, u32 enabled) {
    if(selection!=5) finish(97);
    out[0]=(short)enabled!=0;
    finish(0);
}
static __attribute__((naked,noreturn)) void filter_enable(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%esi; mov $0xdbbf16,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void filter_overlay(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%esi; mov 0x401120,%ebx;"
                     "xor %edi,%edi; mov $0x634121,%eax; jmp *%eax");
}
static Variant *FAST wizard_varg_move(Variant *destination, Variant *source) {
    if(destination->type==0x4005) {
        *(double *)destination->value.p=full_number(source);
        return destination;
    }
    return full_copy(destination,source);
}
static Variant *STD export_find_decimal(Variant *out, int flags, Variant *what, Variant *text, int start) {
    if(flags || start!=1 || what->type!=8 || text->type!=8) finish(97);
    const u16 *value=text->value.p,*search=what->value.p;
    unsigned i=0;
    while(value[i] && value[i]!=search[0]) ++i;
    if(!value[i]) finish(97);
    return put(out,i+1);
}
static void STD export_replace_decimal(Variant *from,int count,int start,Variant *to) {
    if(count!=0x3fffffff || start<1 || from->type!=8 || to->type!=8) finish(97);
    ((u16 *)to->value.p)[start-1]=((u16 *)from->value.p)[0];
}
static short STD export_file(Variant *number) { return 1; }
static void export_print(void *descriptor,int file,...) {
    unsigned count=export_kind==2 || export_kind==3?3:5;
    void **args=(void **)(&file+1);
    unsigned bytes=0;
    unsigned long long chunks[7]={0};
    for(unsigned i=0;i<count;++i) {
        u16 *part;
        if(export_kind==4 && i%2==0) {
            part=args[i];
        } else {
            Variant *field=args[i];
            if(field->type!=8) finish(97);
            part=field->value.p;
        }
        while(*part) {
            if(bytes==42 || *part>127) finish(97);
            chunks[bytes/6]|=(unsigned long long)*part++ << ((bytes%6)*8);
            ++bytes;
        }
    }
    out[0]=bytes;
    for(unsigned i=0;i<7;++i) out[3+i]=(double)chunks[i];
    if(export_kind!=4) finish(0);
}
static __attribute__((naked,noreturn)) void export_enter(u32 address) {
    __asm__ volatile("lea frame+3500,%ebp; mov 4(%esp),%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void frame_enter(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%esi;"
                     "lea 2520(%esi),%ebx; lea 1424(%esi),%edi;"
                     "mov $0xdb74df,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void boxplan_enter(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%esi;"
                     "mov %esi,8(%ebp); movl $boxplan_labels,-0x28(%ebp);"
                     "mov $0xe01b08,%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void prepared_label_enter(u32 address) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%esi; mov $0x4005,%edi;"
                     "mov 4(%esp),%eax; jmp *%eax");
}
static __attribute__((naked,noreturn)) void ordinary_voltage_enter(void) {
    __asm__ volatile("lea frame+3500,%ebp; movl $editor,8(%ebp);"
                     "mov 0x401270,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi;"
                     "mov $0xdf4d97,%eax; jmp *%eax");
}
static Variant *STD square_air_speed(Variant *out, Variant *exponent, Variant *base) {
    if(number(exponent)!=2) finish(97);
    double c=number(base);
    return put(out,c*c);
}
static short STD test_greater(Variant *right,Variant *left) {
    return full_number(left)>full_number(right)?-1:0;
}
static short STD test_less(Variant *right,Variant *left) {
    return full_number(left)<full_number(right)?-1:0;
}
static u32 STD filter_probe(void *self, Variant *frequency, Variant *gain, Variant *angle) {
    Request *r=(Request *)0x30010000;
    if(filter_probes>=2) finish(97);
    out[8+filter_probes]=number(frequency);
    put(gain,r->input[1]);
    put(angle,r->input[3+filter_probes++]);
    return 0;
}
static void setup_runtime(void) {
    setup();
    serial_numeric_mode=1;
    install(0x401018,full_copy); install(0x401120,full_copy);
    install(0x4010a8,full_copy); install(0x40128c,full_copy);
    install(0x401278,conversion_duplicate); install(0x401090,(void *)0x7351753b);
    install(0x4011c8,(void *)0x73502ffd); *(u32 *)0x7352fe5c=0x77a312f7;
    install(0x4010e4,full_object_set); install(0x4010ec,full_object_set);
    install(0x4011e8,full_string_value);
    install(0x4012ec,release); install(0x401060,release_list); install(0x4012e8,release);
    install(0x401150,is_equal); install(0x401144,compare_string); install(0x40124c,numeric);
    install(0x4011c4,numeric); install(0x401004,full_subtract);
    install(0x401270,full_add); install(0x4011a0,full_multiply);
    install(0x4011c0,full_divide); install(0x40113c,absolute_numeric);
    install(0x40111c,full_greater); install(0x40123c,full_less);
    install(0x4012f8,capture);
    *(u32 *)editor=(u32)editor_methods;
    editor_methods[1]=(u32)get_control;
    editor_methods[2]=(u32)get_control;

}
static void pair(unsigned offset, double real, double imag) {
    put(field(offset),real); put(field(offset+16),imag);
}
static void tube(unsigned offset,double angle,double impedance) {
    double sine, cosine;
    __asm__ volatile("fsincos; fstpl %0; fstpl %1"
                     : "=m"(cosine), "=m"(sine) : "t"(angle) : "st");
    pair(offset,cosine,0);
    pair(offset+32,0,-impedance*sine);
    pair(offset+64,0,-sine/impedance);
    pair(offset+96,cosine,0);
}
static void identity_necks(void) {
    for(unsigned offset=4172;offset<=4428;offset+=128) {
        pair(offset,1,0); pair(offset+96,1,0);
    }
}
static void acoustic(Request *r) {
    const double *v=r->input;
    static const unsigned outputs[]={4956,5404,4972,5420,5084,5532,5100,5548,5212,5660};
    pair(4044,v[8],v[9]); pair(4108,v[10],v[11]);
    pair(4076,.31,.28); pair(4140,.47,-.51);
    put(field(5276),v[0]); put(field(5724),v[1]);
    put(field(5324),v[2]); put(field(5772),v[3]);
    tube(4556,v[4],v[5]); tube(4684,v[6],v[7]);
    identity_necks();
    ((void (STD *)(void *))0xe7bf90)(editor);
    for(unsigned i=0;i<10;++i) out[i]=number(field(outputs[i]));
}
static void store_complex(unsigned offset, double _Complex value) {
    put(field(offset),__real__ value); put(field(offset+448),__imag__ value);
}
static double _Complex piston(double area,double space) {
    Variant s,ang;
    ((void (STD *)(Variant *,Variant *))0x10d78c0)(put(&s,area),put(&ang,space));
    double _Complex result;
    __real__ result=number((Variant *)0x118783c);
    __imag__ result=number((Variant *)0x1187bc0);
    return result;
}
typedef struct {double _Complex a,b,c,d;} Matrix;
static Matrix transfer_tube(double angle,double characteristic) {
    double sine, cosine;
    __asm__ volatile("fsincos; fstpl %0; fstpl %1"
                     : "=m"(cosine), "=m"(sine) : "t"(angle) : "st");
    Matrix result={cosine,0,0,cosine};
    __imag__ result.b=-characteristic*sine;
    __imag__ result.c=-sine/characteristic;
    return result;
}
static Matrix dry_flare(u32 entry,double inlet,double outlet,double length) {
    typedef void (STD *Dry)(Variant *,Variant *,Variant *,Variant *,Variant *,Variant *,Variant *);
    Variant a={0}, b={0}, c={0}, d={0}, s1,s2,l;
    ((Dry)entry)(put(&s1,inlet),put(&s2,outlet),put(&l,length),&a,&b,&c,&d);
    Matrix result={number(&a),0,0,number(&d)};
    __imag__ result.b=number(&b); __imag__ result.c=number(&c);
    return result;
}
static void store_matrix(unsigned offset, Matrix m) {
    pair(offset,__real__ m.a,__imag__ m.a);
    pair(offset+32,__real__ m.b,__imag__ m.b);
    pair(offset+64,__real__ m.c,__imag__ m.c);
    pair(offset+96,__real__ m.d,__imag__ m.d);
}
static Matrix joined(Matrix left,Matrix right) {
    return (Matrix){
        left.a*right.a + left.b*right.c, left.a*right.b + left.b*right.d,
        left.c*right.a + left.d*right.c, left.c*right.b + left.d*right.d,
    };
}
static double _Complex impedance(Matrix m,double _Complex load) {
    return (m.a*load-m.b)/(m.d-m.c*load);
}
static double STD powers(double base,double exponent) {
    if(base==100 && exponent==2) return 1e4;
    if(base==100 && exponent==3) return 1e6;
    if(base==10 && exponent==5) return 1e5;
    if(base==10 && exponent==-5) return 1e-5;
    if(base==10 && exponent==-7) return 1e-7;
    if(base==10 && exponent==3) return 1e3;
    if(base==10 && exponent==-3) return 1e-3;
    if(base==10 && exponent==99) return 1e99;
    return power(base,exponent);
}
static __attribute__((naked,noreturn)) void driven(void) {
    __asm__ volatile("lea frame+3500,%ebp; lea editor,%ebx; mov %ebx,8(%ebp);"
                     "movl $frequency_index,12(%ebp); mov 0x401018,%esi; mov 0x4011a0,%edi; mov $0xe8377f,%eax; jmp *%eax");
}
static Matrix filled_matrix(Request *r,unsigned direction,double _Complex *load_result);
static void voltage(Request *r) {
    typedef void (STD *Source)(void *,Variant *,Variant *,Variant *,Variant *,Variant *,Variant *);
    unsigned series=drive_flags&1;
    unsigned termination=(drive_flags>>1)&3;
    double frequency=r->input[0], k=6.283185307179586*frequency/34400, z=34400*.001205;
    double first=r->input[3], middle=r->input[4], tail=r->input[5];
    double area=r->input[6], space=r->input[11];
    double tail4=r->input[7], area4=r->input[8], portlen=r->input[9], portarea=r->input[10];
    put((Variant *)0x11874a8,k); put((Variant *)0x1187024,34400);
    put((Variant *)0x1187044,.001205); put((Variant *)0x1187034,344);
    put((Variant *)0x1187054,1.205);
    put((Variant *)0x1187adc,6.283185307179586*frequency);
    put(field(96),8); put(field(1840),.001); put(field(1872),.001);
    put(field(2296),.025); put(field(2168),.0012);
    put(field(2616),6); put(field(2648),6); put(field(2664),r->input[2]);
    put(field(2696),2); put(field(2728),2); put(field(2792),.01);
    put(field(1888),r->input[1]); put(field(2312),series?1:2);
    put((Variant *)0x11878e8,r->input[2]);
    unsigned drive=(drive_flags>>16)&3;
    if(drive==1 || drive==2) *(int *)(editor+216)=drive+1;
    if(drive==3) {
        *(short *)(editor+534)=-1;
        put(field(2552),r->input[8]);
        put(field(3008),r->input[7]);
    }
    put(field(1632),space);
    put(field(2520),drive_flags&1024?0:middle/2+tail+(termination==1?tail4:0));
    if(drive_flags&8) *(short *)(editor+64)=-1;
    *(int *)(editor+808)=(drive_flags>>11)&7;
    *(Variant **)(editor+3176)=spectrum;
    *(Variant **)(editor+3204)=spectrum+1;
    *(Variant **)(editor+3232)=spectrum+2;
    if(drive!=3) put(field(2552),6);
    *length(1)=middle;
    for(unsigned i=0;i<8;++i) *(double *)(editor+1424+8*i)=area;
    const double _Complex closed=1e99+1e99i;
    const int rear=(drive_flags>>4)&3;
    const double depth=22, chamber_area=18000/depth;
    double _Complex rear_radiation=piston(100,space), back=rear_radiation;
    if(drive_flags&512) {
        double area=portarea, space_correction=space==2?4:space, correction;
        double pi=3.141592653589793;
        double radicand=(2/space_correction)*(area/pi);
        __asm__ volatile("fsqrt; fstpl %0" : "=m"(correction) : "t"(radicand) : "st");
        Variant in={0}, rounded={0};
        ((Variant *(STD *)(Variant *,Variant *,int))0x73502ffd)(
            &rounded, put(&in,pi*.1952*correction),2);
        portlen+=number(&rounded);
    }
    if(rear==1) {
        rear_radiation=0;
        back=impedance(transfer_tube(k*depth,z/chamber_area),closed);
    } else if(rear==2 || rear==3) {
        static u16 vented[]={'V','e','n','t','e','d',0};
        *(u16 **)0x11878dc=vented;
        rear_radiation=piston(portarea,space);
        double _Complex vent_load=impedance(transfer_tube(k*portlen,z/portarea),rear_radiation);
        put(field(1680),portarea); put(field(2184),portlen);
        put(field(1712),chamber_area); put(field(2216),depth);
        if(rear==2) {
            back=impedance(transfer_tube(k*depth,z/chamber_area),vent_load);
        } else {
            const double compliance=18000/(.001205*34400*34400);
            double _Complex admittance=0;
            __imag__ admittance=6.283185307179586*frequency*compliance;
            back=1/(1/vent_load+admittance);
            *(short *)0x1187576=-1;
            put(field(1808),compliance);
        }
    }
    const double _Complex closed_load=impedance(transfer_tube(k*first,z/area),closed);
    Matrix tail_matrix=transfer_tube(k*tail,z/area);
    double _Complex radical=piston(termination==1?area4:area,space);
    double _Complex tail_load=radical;
    if(termination==1) {
        tail_matrix=joined(tail_matrix,transfer_tube(k*tail4,z/area4));
    } else if(termination==2) {
        *(unsigned *)(editor+5996)=3;
        radical=piston(portarea,space);
        Matrix port=drive_flags&64
            ? dry_flare(drive_flags&256?0x10f67f0:drive_flags&128?0x10ca3b0:0x10c9c40,
                        portarea*.62,portarea,portlen)
            : transfer_tube(k*portlen,z/portarea);
        double _Complex port_load=impedance(port,radical);
        double _Complex stub_load=impedance(transfer_tube(k*tail4,z/area4),closed);
        tail_load=stub_load*port_load/(stub_load+port_load);
        store_complex(5340,stub_load);
        store_matrix(4812,port);
    }
    if((drive_flags&64) && termination!=2) {
        double first_area=area*.6, third_area=area*1.3, exit_area=area*2;
        u32 mid=(drive_flags&256)?0x10f67f0:(drive_flags&128)?0x10ca3b0:0x10c9c40;
        Matrix first_matrix=dry_flare(0x10c9c40,area,first_area,first);
        Matrix between=dry_flare(mid,area,third_area,middle);
        tail_matrix=dry_flare(0x10c9c40,third_area,exit_area,tail);
        radical=piston(exit_area,space);
        tail_load=radical;
        store_complex(5276,impedance(first_matrix,closed));
        store_matrix(4556,between);
    } else {
        store_complex(5276,closed_load);
        tube(4556,k*middle,z/area);
    }
    const unsigned filled=(drive_flags>>18)&3;
    if(filled) {
        double endpoints[3][2]={{area,area},{area,area},{area,area}};
        if(drive_flags&64) {
            endpoints[0][0]=area*.6; endpoints[1][1]=area*1.3;
            endpoints[2][0]=area*1.3; endpoints[2][1]=area*2;
        }
        double section_lengths[]={first,middle,tail};
        double _Complex terminal=filled==1?closed:tail_load, loaded;
        unsigned profile=(drive_flags&256)?2:(drive_flags&128)?1:0;
        Request material={0,{frequency,filled==2?profile:0,
            endpoints[filled-1][0],endpoints[filled-1][1],section_lengths[filled-1],
            r->input[7],r->input[8],__real__ terminal,__imag__ terminal,filled}};
        Matrix wet=filled_matrix(&material,filled==1,&loaded);
        if(filled==1) store_complex(5276,loaded);
        if(filled==2) store_matrix(4556,wet);
        if(filled==3) tail_matrix=wet;
    }
    store_complex(5292,back); store_complex(5308,back);
    store_complex(5324,impedance(tail_matrix,tail_load));
    put(field(5868),__real__ rear_radiation); put(field(5884),__real__ rear_radiation);
    put(field(5932),__imag__ rear_radiation); put(field(5948),__imag__ rear_radiation);
    put((Variant *)0x118783c,__real__ radical);
    put((Variant *)(frame+3500-0x250),__real__ radical);
    put((Variant *)0x1187bc0,__imag__ radical);
    *(Variant **)(frame+3500-0x938)=field(5308);
    *(Variant **)(frame+3500-0x93c)=field(5756);
    store_matrix(4684,tail_matrix);
    identity_necks();
    if(drive_flags&16384) {
        Matrix duct=transfer_tube(k*12,z/83);
        if(drive_flags&32768) duct=joined(duct,transfer_tube(k*9,z/91));
        store_matrix(4300,duct);
        store_matrix(4428,duct);
    }
    editor_methods[3704/4]=0xe7bf90;
    editor_methods[3708/4]=0xe7f280;
    editor_methods[3724/4]=0xe98100;
    Variant one,zero;
    Source source=(Source)editor_methods[(series?3724:3708)/4];
    source(editor,put(&one,1),put(&zero,0),field(4044),field(4060),field(4076),field(4092));
    for(unsigned i=0;i<4;++i) *field(4108+16*i)=*field(4044+16*i);
    driven();
}
static __attribute__((naked,noreturn)) void chart_delay(void) {
    __asm__ volatile("lea frame+3500,%ebp; mov $0xcf039a,%eax; jmp *%eax");
}
static __attribute__((naked)) void material_resume(void) {
    __asm__ volatile("pop %ebx; pop %edi; pop %esi; pop %ebp; ret");
}
static __attribute__((naked)) void prepare_material(void) {
    __asm__ volatile("push %ebp; push %esi; push %edi; push %ebx;"
                     "lea frame+3500,%ebp; lea editor,%ebx; mov 0x401018,%esi;"
                     "mov 0x4011a0,%edi; mov $0xe806ef,%eax; jmp *%eax");
}
static void prepare_air(double frequency) {
    const double omega=6.283185307179586*frequency;
    put((Variant *)0x11874a8,omega/34400);
    put((Variant *)0x1187024,34400);
    put((Variant *)0x1187044,.001205);
    put((Variant *)0x1187034,344);
    put((Variant *)0x1187054,1.205);
    put((Variant *)0x1187adc,omega);
}
static Matrix filled_matrix(Request *r,unsigned direction,double _Complex *load_result) {
    const double *v=r->input;
    Variant index, sd[3], results[8]={0}, s1,s2,len,label={.type=8}, ang,count;
    unsigned profile=(unsigned)v[1];
    unsigned segment=(unsigned)v[9];
    if(profile>2 || segment<1 || segment>4) finish(97);

    prepare_air(v[0]);
    put(&index,segment); put(&s1,v[2]); put(&s2,v[3]); put(&len,v[4]);
    put(&ang,2); put(&count,4);
    label.value.p=(void *)profiles[profile];
    static Variant lengths[8], fr[8];
    put(fr+segment,v[6]);
    put(lengths+segment,v[4]);
    *(Variant **)(editor+1952)=fr;
    *(Variant **)(editor+2824)=lengths;
    filling_labels[segment]=(u16 *)profiles[profile];
    *(u16 ***)(editor+320)=filling_labels;
    const u32 addresses[]={0x1188950,0x1188934,0x11888cc,0x11888e8};
    for(unsigned i=0;i<4;++i) *(Variant **)addresses[i]=filling_values[i];
    put(&filling_values[0][segment],v[5]);
    *(u16 **)0x11888b0=segment_loss_enabled;
    segment_loss_enabled[0]=segment_loss_enabled[segment]=-1;
    install(0x40122c,profile_string_move);
    install(0x401238,release_list);
    install(0x4011c8,profile_volume_round);
    typedef void (STD *Split)(void *,Variant *,Variant *,Variant *,Variant *,Variant *);
    ((Split)0xdf99b0)(editor,&s1,&s2,&len,&index,sd);
    install(0x4012f8,material_resume);
    prepare_material();
    install(0x4012f8,capture);
    typedef void (STD *Coeff)(Variant *,Variant *,Variant *,Variant *,Variant *,Variant *,
                               Variant *,Variant *,Variant *,Variant *,Variant *,Variant *,Variant *);
    ((Coeff)0x1164af0)(&s1,&s2,&len,&label,results,results+1,results+2,results+3,
                       results+4,results+5,results+6,results+7,&index);
    put((Variant *)0x118783c,v[7]); put((Variant *)0x1187bc0,v[8]);
    typedef void (STD *Load)(Variant *,Variant *,Variant *,Variant *,Variant *,Variant *,Variant *);
    Load load=(Load)(direction ? 0x1165f30 : 0x1165810);
    load(&ang,&count,&s1,&s2,&len,&label,&index);
    __real__ *load_result=number((Variant *)0x118783c);
    __imag__ *load_result=number((Variant *)0x1187bc0);
    Matrix result;
    double _Complex *entries[]={&result.a,&result.b,&result.c,&result.d};
    for(unsigned i=0;i<4;++i) {
        __real__ *entries[i]=number(results+2*i);
        __imag__ *entries[i]=number(results+2*i+1);
    }
    return result;
}
void run(void) {
    Request *r=(Request *)0x30010000;
    const unsigned flags=r->operation>>8;
    operation=r->operation&255;
    locale_id=operation==15 && flags&8?0x407:0x409;
    u16 fpu=0x27f;
    __asm__ volatile("fninit; fldcw %0"::"m"(fpu));
#include "oleaut_setup.inc"
    setup_runtime();
    install(0x401248,powers);
    if(operation==1) {
        *(short *)0x1187ac8=(flags&1)?-1:0;
        for(unsigned i=0;i<8;++i) {
            *area(i)=r->input[i];
            put(field(1992+16*i),r->input[i]/r->input[8]);
        }
        put(field(2120),r->input[10]*((flags&1)?1000:1)/r->input[8]);
        put(field(2896),r->input[10]);
        put(field(2976),r->input[9]);
        editor_methods[3484/4]=(u32)capture;
        width();
    } else if(operation==2 || operation==6) {
        count=flags&7; last_save=flags&8;
        *(u32 *)0x11890b4=(u32)&main_object;
        main_methods[820/4]=(u32)get_collection;
        collection_methods[64/4]=(u32)get_item;
        control_methods[164/4]=(u32)write_text;
        if(operation==6) {
            put(field(2896),r->input[0]);
            save_volume();
        }
        *(int *)(editor+956)=count;
        for(unsigned i=0;i<8;++i) *area(i)=r->input[i];
        for(unsigned i=0;i<4;++i) *length(i)=r->input[8+i];
        save();
    } else if(operation==3) {
        *(short *)0x1188890=(flags&1)?-1:0;
        *(int *)(editor+5996)=(flags&2)?3:0;
        for(unsigned i=0;i<4;++i) *length(i)=r->input[i];
        put(field(2520),r->input[4]);
        path();
    } else if(operation==4) {
        *(u32 *)0x1188894=0xffff0000|((flags&1)?0xffff:0);
        for(unsigned i=0;i<4;++i) *length(i)=r->input[i];
        put(field(1188),r->input[4]);
        put(field(116),r->input[5]);
        redistribute();
    } else if(operation==5) {
        typedef void (STD *Area)(void *,Variant *,Variant *,Variant *,Variant *,Variant *,Variant *);
        if(flags>=3) finish(97);
        Variant p={.type=8,.value.p=(void *)profiles[flags]}, values[4], result={0}, formatted={0};
        Variant pattern={.type=8,.value.p=(void *)decimal_pattern.text};
        for(unsigned i=0;i<4;++i) put(values+i,r->input[i]);
        ((Area)0xe4dc90)(editor,values,values+1,values+2,values+3,&p,&result);
        out[0]=number(&result);
        ((Format)0x7351753b)(&formatted,&result,&pattern,1,1);
        if(formatted.type!=8) finish(97);
        out[1]=full_number(&formatted);
        finish(0);
    } else if(operation==7) {
        acoustic(r);
        finish(0);
    } else if(operation==8) {
        drive_flags=flags;
        voltage(r);
    } else if(operation==9) {
        put((Variant *)(frame+3500-0x58),r->input[0]);
        put((Variant *)(frame+3500-0x30),r->input[1]);
        put((Variant *)0x118760c,r->input[2]);
        chart_delay();
    } else if(operation==10) {
        double _Complex load;
        Matrix m=filled_matrix(r,flags&1,&load);
        const double _Complex values[]={m.a,m.b,m.c,m.d,load};
        for(unsigned i=0;i<5;++i) {
            out[2*i]=__real__ values[i]; out[2*i+1]=__imag__ values[i];
        }
        finish(0);
    } else if(operation==11) {
        pmax_visible=(flags&1)?-1:0;
        *(int *)(editor+216)=flags>>1;
        editor_methods[912/4]=(u32)get_control;
        editor_methods[852/4]=(u32)get_collection;
        collection_methods[64/4]=(u32)get_item;
        control_methods[120/4]=(u32)pmax_visibility;
        control_methods[140/4]=(u32)capture_filter_enable;
        filter_enable();
    } else if(operation==12) {
        *(double *)0x1187760=3.141592653589793;
        *(u32 *)0x1187b4c=flags&1;
        *(u32 *)0x1188304=(u32)dry_descriptor;
        dry_descriptor[3]=(u32)dry_chart;
        dry_descriptor[6]=8;
        *(u32 *)0x1187b98=(u32)(dry_chart+0);
        *(u32 *)0x1187b24=(u32)(dry_chart+3);
        *(u32 *)0x1187b60=(u32)(dry_chart+7);
        *(u32 *)0x1187bb4=(u32)(dry_chart+6);
        put(dry_chart+0,r->input[5]);
        put(dry_chart+4,r->input[6]);
        put(dry_chart+5,r->input[7]);
        put(dry_chart+3,r->input[8]);
        put(dry_chart+7,r->input[9]);
        put(dry_chart+6,r->input[10]);
        for(unsigned i=0;i<7;++i) {
            *(u32 *)(editor+1316+4*i)=(u32)overlay_descriptors[i];
            overlay_descriptors[i][3]=(u32)(overlay_chart+i);
        }
        put((Variant *)0x1187320,r->input[0]);
        put((Variant *)(frame+3500-0x68),r->input[1]);
        put((Variant *)(frame+3500-0x78),r->input[2]);
        editor_methods[1808/4]=(u32)filter_probe;
        filter_overlay();
    } else if(operation==13 || operation==14) {
        typedef void (STD *Cycle)(void *,Variant *);
        typedef void (STD *Auto)(void *);
        *(void **)(editor+320)=flare_captions;
        *(short *)0x1187204=(flags&1)?0:-1;
        *(short *)0x1187662=(flags&2)?-1:0;
        *(short *)(editor+206)=(flags&4)?-1:0;
        for(unsigned i=0;i<3;++i) *(short *)(editor+1116+4*i)=(flags&(8<<i))?-1:0;
        for(unsigned i=0;i<4;++i) {
            unsigned profile=(unsigned)(operation==13?r->input[i+1]:flags>>8);
            if(profile>=sizeof(flare_buttons)/sizeof(flare_buttons[0])) finish(97);
            flare_captions[i+1]=(void *)flare_buttons[profile];
        }
        if(operation==13) {
            Variant index; put(&index,r->input[0]);
            install(0x40122c,profile_string_move);
            ((Cycle)0xe4e200)(editor,&index);
        }
        for(unsigned i=0;i<8;++i) *area(i)=r->input[i];
        for(unsigned i=0;i<4;++i) *length(i)=r->input[i+8];
        install(0x401120,wizard_varg_move);
        editor_methods[3636/4]=0xe4d490;
        editor_methods[3640/4]=0xe4dc90;
        editor_methods[1280/4]=(u32)capture;
        ((Auto)0xe4c2b0)(editor);
    } else if(operation==15) {
        static const u32 starts[]={0xe10c2c,0xe12086,0xe134f7,0xe13f8b,0xe1099e,0xe110c1};
        export_kind=flags&7;
        if(export_kind>=sizeof(starts)/sizeof(starts[0])) finish(97);
        export_decimal[0]=flags&8?',':'.';
        export_separator[0]=export_kind==3?(flags&8?';':','):9;
        export_filled=flags&16?-1:0;
        Variant separator={.type=8,.value.p=export_separator};
        *(Variant *)(frame+3500-(export_kind==2 || export_kind==3?0x4c:0x48))=separator;
        *(void **)0x1187284=export_decimal;
        *(void **)0x11888b0=&export_filled;
        put((Variant *)0x1187320,r->input[0]);
        put((Variant *)0x11879a8,r->input[1]); put((Variant *)0x1187c00,r->input[1]);
        put((Variant *)0x1187740,r->input[2]); put((Variant *)0x1187c10,r->input[2]);
        put((Variant *)0x1187274,r->input[1]); put((Variant *)0x118760c,r->input[3]);
        install(0x4011f8,export_file); install(0x4011ac,export_print);
        install(0x4011e0,export_find_decimal); install(0x4012b8,export_replace_decimal);
        export_enter(starts[export_kind]);
    } else if(operation==16) {
        frame_side=flags&1?4:1;
        *(short *)0x11873e2=flags&1?-1:0;
        *(short *)(editor+60)=flags&2?-1:0;
        *(Variant **)0x1188950=frame_tal;
        *(Variant **)(editor+1952)=frame_fr;
        put(frame_fr+frame_side,r->input[5]);
        *area(0)=r->input[0];
        *length(flags&1?3:0)=r->input[1];
        put(field(2520),r->input[2]);
        put((Variant *)0x1187034,r->input[3]);
        put((Variant *)0x1187054,r->input[4]);
        install(0x401000,test_greater); install(0x40110c,test_less);
        install(0x4010d0,square_air_speed);
        install(0x401024,release); install(0x401048,release_list);
        frame_enter();
    } else if(operation==17) {
        drive_flags=flags;
        *(double ***)0x118724c=boxplan_rows;
        *(const u16 ***)(editor+320)=boxplan_profiles;
        *(short *)(editor+206)=flags&1?-1:0;
        *(Variant **)(editor+1952)=frame_fr;
        boxplan_labels[3]=(const u16 *)(flags&2?0x45D11C:0x45CF6C);
        boxplan_labels[6]=profiles[0]; boxplan_labels[10]=profiles[1];
        boxplan_labels[14]=boxplan_labels[18]=profiles[2];
        boxplan_labels[30]=(const u16 *)0x455794;
        for(unsigned i=0;i<45;++i) boxplan_rows[i]=boxplan_numbers+i;
        const unsigned driver_rows[]={20,21,22,23,24,25,26,28,36};
        const unsigned driver_offsets[]={2744,1760,1840,2696,2264,2136,2616};
        const unsigned geometry_rows[]={4,5,8,9,12,13,16,17,6,10,14,18};
        for(unsigned i=0;i<7;++i) put(field(driver_offsets[i]),i+11);
        for(unsigned i=0;i<(flags&4?9:12);++i)
            boxplan_numbers[(flags&4?driver_rows:geometry_rows)[i]]=r->input[i];
        install(0x401214,boxplan_number); install(0x40122c,boxplan_copy);
        boxplan_enter();
    } else if(operation==18) {
        typedef void (STD *Handler)(void *);
        static const u32 entries[]={0xdbf490,0xdbfbb0,0xdc8f30,0xdc8980,0xdd0830,0xdcbcc0,0xdc58e0,0xdc8560};
        static const u32 coil_captions[]={0x456c9c,0x45cfa8,0x45cfb4};
        const unsigned input=(unsigned)r->input[0];
        label_kind=flags&7;
        for(unsigned i=0;i<4;++i) editor_methods[i]=(u32)label_noop;
        const unsigned getters[]={792,812,896,912,1084,1200,1224,1240,1368,1400};
        for(unsigned i=0;i<sizeof(getters)/sizeof(getters[0]);++i) editor_methods[getters[i]/4]=(u32)get_control;
        editor_methods[3044/4]=(u32)label_noop;
        control_methods[80/4]=(u32)label_get;
        control_methods[84/4]=(u32)label_set;
        control_methods[120/4]=(u32)pmax_visibility;
        control_methods[136/4]=(u32)label_already_visible;
        control_methods[168/4]=(u32)label_get;
        control_methods[188/4]=(u32)label_tick;
        control_methods[292/4]=(u32)label_noop;
        install(0x401014,label_integer); install(0x401084,label_cat); install(0x4012a8,label_move);
        install(0x40122c,boxplan_copy); install(0x401238,release_list);
        install(0x401048,release_list); install(0x4012bc,label_right); install(0x4011c4,label_digit);
        switch(label_kind) {
            case 0: label_caption=(void *)coil_captions[input]; *(int *)(editor+196)=input; break;
            case 1: pmax_visible=flags&8?-1:0; *(int *)(editor+216)=input; put(field(1888),r->input[1]); break;
            case 2: {
                const unsigned parallel=(unsigned)r->input[1];
                *(int *)(editor+448)=input; *(int *)(editor+456)=parallel;
                const u16 s[]={'s',0}, p[]={'p',0};
                label_caption=(void *)0x485edc;
                if(input>1 || parallel>1)
                    label_caption=label_cat(input>1?s:p,label_integer(input>1?input:parallel));
                break;
            }
            case 3: label_caption=(void *)0x455998; *(u32 *)(editor+1236)=label_ts[input]; break;
            case 4: {
                static const u32 sp_captions[]={0x4625a4,0x4627bc,0x466ca4,0x466cb0,0x466cbc,0x466cc8,0x466cd4,0x466ce0,0x466cec};
                label_caption=(void *)sp_captions[input-1];
                break;
            }
        }
        ((Handler)entries[label_kind])(editor);
        capture();
    } else if(operation==19) {
        drive_flags=flags;
        static const u32 entries[]={0xdc414d,0xdc489a,0xdb13ab,0xdc9d66};
        *(const u16 ***)(editor+320)=boxplan_profiles;
        boxplan_profiles[5]=(void *)port_profiles[(unsigned)r->input[0]];
        *(short *)(editor+224)=flags&4?-1:0;
        *(short *)0x1188890=flags&4?-1:0;
        *(int *)(editor+956)=(int)r->input[0];
        *(int *)0x11876b8=2;
        *length(1)=r->input[1]; *length(2)=r->input[2];
        put(field(2520),r->input[3]);
        put(field(1648),r->input[1]); put(field(1680),r->input[2]);
        *(double *)0x1187760=3.141592653589793;
        editor_methods[1260/4]=(u32)get_control;
        control_methods[84/4]=(u32)label_set;
        install(0x401024,release); install(0x401048,release_list); install(0x40122c,boxplan_copy);
        prepared_label_enter(entries[flags&3]);
    } else if(operation==20) {
        put((Variant *)0x1187adc,6.283185307179586*r->input[0]);
        put(field(1888),r->input[1]);
        put(field(2664),r->input[2]);
        put(field(2792),r->input[3]*1e-4);
        const unsigned offsets[]={0x274,0x294,0x344,0x1f4,0x384};
        for(unsigned i=0;i<5;++i) put((Variant *)(frame+3500-offsets[i]),r->input[i+4]);
        install(0x4010d0,square_air_speed); install(0x401024,release); install(0x401048,release_list);
        ordinary_voltage_enter();
    }
    finish(97);
}
__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16,%esp\n call run\n ud2\n.popsection\n");
