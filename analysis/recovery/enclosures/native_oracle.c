/* Reuse the already-qualified numeric VB helpers and compatibility-mode entry. */
#define run topology_run
#include "../topologies/native_oracle.c"
#undef run
#include "native/flow-layouts.h"

static unsigned char enclosure_object[4096];
static void *enclosure_vtable[700];
static Variant enclosure_arrays[10][8], enclosure_cache[10][8];
static u32 enclosure_descriptors[10][8];
static u32 enclosure_mode;
static int enclosure_scaling_calls;
static int enclosure_full_source;
static int enclosure_impedance_stores;
static u16 enclosure_selected_pr[]={'0',0};

static int STD enclosure_ready(void *self) { (void)self; return 0; }
static int STD enclosure_compare(u16 *first, u16 *second) {
    if (!first) first=enclosure_selected_pr;
    if (!second) second=enclosure_selected_pr;
    return dispatch_string_compare(first, second);
}
static void STD enclosure_source(Variant *sd, Variant *bl, Variant *mass,
    Variant *rms, Variant *cms, Variant *re, Variant *le, Variant *count,
    Variant *other, Variant *force_r, Variant *force_i, Variant *load_r, Variant *load_i) {
    (void)sd; (void)bl; (void)mass; (void)rms; (void)cms; (void)re; (void)le;
    (void)count; (void)other;
    put(force_r, 1); put(force_i, 0); put(load_r, .002); put(load_i, .003);
}
static double STD enclosure_power(double base, double exponent) {
    if (base == 10 && exponent == 5) {
        if(enclosure_full_source && enclosure_mode==40) return 1e5;
        if(enclosure_mode==120 && ++enclosure_scaling_calls<=4) return 1e5;
        char *frame=__builtin_frame_address(1);
        /* BP4 first-face and second-face loads before their SI conversion. */
        static const int layouts[][5]={
            {40,608,1008,992,256}, {61,608,1040,1008,240},
            {62,720,1184,1168,240}, {91,784,1360,1296,288},
            {81,560,976,944,240}, {82,704,1184,1120,304},
            {110,912,1552,1488,256}, {120,592,1008,992,192},
            {92,496,848,832,208}, {93,608,1040,1024,192},
            {100,528,928,912,192}};
        const int *offsets=0;
        for(int i=0;i<11;i++) if(layouts[i][0]==enclosure_mode) offsets=layouts[i]+1;
        if(!offsets) fail(98);
        for(int i=0;i<4;i++) ((double *)0x30010080)[i]=number((Variant *)(frame-offsets[i]));
        const int *flows=0;
        for(int i=0;i<11;i++) if(flow_layouts[i][0]==enclosure_mode) flows=flow_layouts[i]+1;
        for(int i=0;i<6;i++) ((double *)0x30010080)[i+4]=flows[i]?number((Variant *)(frame-flows[i])):0;
        if(enclosure_full_source) {
            static const int air_caches[][3]={{61,1,-1},{62,1,2},{91,1,2},{81,3,-1},
                {82,3,-1},{110,1,2},{120,1,-1},{92,3,-1},{93,2,3},{100,2,-1}};
            for(int i=0;i<10;i++) if(air_caches[i][0]==enclosure_mode)
                for(int j=0;j<2;j++) if(air_caches[i][j+1]>=0)
                    ((double *)0x30010080)[8+j]=number(&enclosure_cache[air_caches[i][j+1]][0]);
        }
        fail(0);
    }
    if(base==10 && exponent==-5) return 1e-5;
    if(base==10 && exponent==-7) return 1e-7;
    return power(base,exponent);
}
static Variant *FAST enclosure_store(Variant *out, Variant *source) {
    copy(out,source);
    if(enclosure_mode==40 && ((out==(Variant *)0x11879a8 && !*(u16 *)0x1187532)
        || (out==(Variant *)0x1187c10 && *(u16 *)0x1187532 && ++enclosure_impedance_stores==2))) {
        char *frame=__builtin_frame_address(1);
        const unsigned short fields[]={0x370,0x1a0,0x340,0x1f0,0x3b0};
        double *result=(double *)0x30010080;
        for(int i=0;i<5;++i) result[i]=number((Variant *)(frame-fields[i]));
        result[5]=number((Variant *)0x11879a8);
        result[6]=number((Variant *)0x1187d18);
        result[7]=number((Variant *)0x1187c00);
        result[8]=number((Variant *)0x1187c10);
        result[9]=number((Variant *)0x1187aa8);
        fail(0);
    }
    return out;
}
static void patch_jump(u32 address, void *target) {
    *(unsigned char *)address=0xe9;
    *(u32 *)(address+1)=(u32)target-address-5;
}
void run(void) {
    Request *packet=(Request *)0x30011000;
    double *inputs=(double *)(0x30011000+4);
    enclosure_full_source=(packet->operation & 0x1000)!=0;
    enclosure_mode=packet->operation & 0xff;
    u32 requested_mode=enclosure_mode;
    enclosure_selected_pr[0]='0'+(int)inputs[24];
    if((enclosure_mode==61 || enclosure_mode==62) && inputs[9]==0) enclosure_mode=40;
    setup(); topology_dispatch_fixture=1; struve_fixture=1;
    install(0x401248,enclosure_power);
    install(0x401144,enclosure_compare);
    install(0x4011c4,to_double);
    install(0x40128c,copy);
    if(enclosure_full_source) {
        /* The inherited topology image bypasses this helper for OD3 prefixes. */
        *(unsigned char *)0x1134990=0x55;
        *(unsigned char *)0x1134991=0x8b;
        *(unsigned char *)0x1134992=0xec;
        install(0x401018,enclosure_store);
    } else {
        patch_jump(0x1134990,enclosure_source);
    }
    *(void **)enclosure_object=enclosure_vtable;
    enclosure_vtable[1784/4]=enclosure_ready;
    enclosure_vtable[2716/4]=(void *)0x5c8e50;
    enclosure_vtable[2720/4]=(void *)0x5c9140;
    enclosure_vtable[2724/4]=(void *)0x5c9250;
    enclosure_vtable[2728/4]=(void *)0x5c9380;
    enclosure_vtable[2732/4]=(void *)0x5c94b0;
    enclosure_vtable[2736/4]=(void *)0x5c95e0;
    u32 fields[]={1316,1400,1456,1484,1344,212,1568,1680,1624};
    for(int a=0;a<9;a++) {
        *(Variant **)(enclosure_object+fields[a])=enclosure_arrays[a];
        for(int i=0;i<8;i++) put(&enclosure_arrays[a][i],0);
    }
    for(int i=0;i<3;i++) {
        put(&enclosure_arrays[0][i],inputs[1+2*i]);
        put(&enclosure_arrays[1][i],inputs[2+2*i]);
        put(&enclosure_arrays[2][i],inputs[2+2*i]*inputs[13+i]);
        put(&enclosure_arrays[3][i],inputs[2+2*i]*(1-inputs[13+i]));
        put(&enclosure_arrays[4][i],inputs[7+2*i]);
        put(&enclosure_arrays[5][i],inputs[8+2*i]);
        put(&enclosure_arrays[6][i],inputs[16+i]);
        put(&enclosure_arrays[8][i],inputs[1+2*i]*inputs[2+2*i]/1000);
        put((Variant *)(enclosure_object+580+16*i),inputs[19+i]);
    }
    for(int i=0;i<10;i++) {
        enclosure_descriptors[i][3]=(u32)enclosure_cache[i];
        enclosure_descriptors[i][5]=0;
        *(u32 **)(enclosure_object+2400+4*i)=enclosure_descriptors[i];
        for(int j=0;j<8;j++) put(&enclosure_cache[i][j],0);
    }
    *(u16 *)(enclosure_object+190)=0xffff;
    put((Variant *)(enclosure_object+1076),2);
    double *driver=(double *)0x30011104;
    double area_cm2=enclosure_full_source?driver[0]:500;
    put((Variant *)(enclosure_object+1268),area_cm2);
    if(enclosure_full_source) {
        put((Variant *)(enclosure_object+1284),area_cm2*1e-4);
        put((Variant *)(enclosure_object+1124),driver[2]);
        put((Variant *)(enclosure_object+1172),driver[1]/1000);
        put((Variant *)(enclosure_object+1220),driver[3]);
        put((Variant *)(enclosure_object+84),driver[4]*driver[17]);
        put((Variant *)(enclosure_object+1108),driver[4]);
        put((Variant *)(enclosure_object+1252),driver[5]);
        put((Variant *)(enclosure_object+1156),driver[6]/1000);
        put((Variant *)(enclosure_object+1944),driver[9]);
        put((Variant *)(enclosure_object+1960),driver[10]);
        put((Variant *)0x11872b0,driver[7]);
        put((Variant *)0x11878e8,driver[8]);
        *(u16 *)0x118862e=driver[11]>0 ? -1 : 0;
        put((Variant *)0x118861c,driver[11]);
        put((Variant *)0x11885fc,driver[5]);
        *(u16 *)0x118862c=driver[16]>0 ? -1 : 0;
        for(int i=0;i<5;++i) put((Variant *)(0x118855c+32*i),driver[12+i]);
        *(u16 *)0x1187532=driver[18] ? -1 : 0;
        *(int *)0x11887b4=(int)driver[19];
        put((Variant *)0x1187034,344);
        put((Variant *)0x1187054,1.205);
    }
    put((Variant *)(enclosure_object+932),inputs[22]);
    put((Variant *)(enclosure_object+964),inputs[23]);
    put((Variant *)(enclosure_object+948),inputs[22]*1e-4);
    put((Variant *)(enclosure_object+980),inputs[23]*1e-4);
    put((Variant *)(enclosure_object+900),inputs[27]);
    put((Variant *)(enclosure_object+864),inputs[25]*1e-3);
    put((Variant *)(enclosure_object+800),inputs[26]);
    put((Variant *)0x1187320,inputs[0]);
    put((Variant *)0x1187024,34400); put((Variant *)0x1187044,.001205);
    put((Variant *)0x1187adc,6.2831853071795864769*inputs[0]);
    put((Variant *)0x11874a8,6.2831853071795864769*inputs[0]/34400);
    {
        Variant area,space;
        put(&space,2);
        typedef void (STD *Radiation)(Variant *,Variant *);
        double areas[]={area_cm2,inputs[7],inputs[9],inputs[11]};
        if(enclosure_mode==120) areas[1]=inputs[22];
        if(inputs[24]>0) areas[(int)inputs[24]]=inputs[22];
        for(int i=0;i<4;i++) {
            if(areas[i]==0) continue;
            put(&area,areas[i]); ((Radiation)0x10d78c0)(&area,&space);
            put(&enclosure_cache[i][0],number((Variant *)0x118783c));
            put(&enclosure_cache[i+6][0],number((Variant *)0x1187bc0));
        }
    }
    typedef void (STD *Solver)(void *,int *);
    static const u32 entries[][2]={{40,0x585ec0},{61,0x588ae0},{62,0x58bc80},
        {91,0x58fe70},{81,0x594ab0},{82,0x597ea0},{110,0x59c1c0},
        {120,0x5a1730},{92,0x5b6530},{93,0x5b9380},{100,0x5bd590}};
    int slots[]={2632,2636,2640,2644,2648,2652,2656,2660,2692,2696,2700};
    for(int i=0;i<11;i++) enclosure_vtable[slots[i]/4]=(void *)entries[i][1];
    *(u32 *)(enclosure_object+100)=requested_mode;
    int index=0;
    typedef void (STD *Dispatch)(void *,int *,int *);
    ((Dispatch)0x584440)(enclosure_object,&index,&index);
    fail(99);
}
