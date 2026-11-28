/* Original selected/combined radiation tails with explicitly prepared Q and caches. */
#define run topology_run
#include "../topologies/native_oracle.c"
#undef run

static unsigned char radiation_object[4096];
static Variant radiation_cache[4][8], radiation_displays[3][8];
static u32 radiation_descriptors[4][8];
static int radiation_index;
static double STD radiation_power(double base, double exponent) {
    if(base==10 && exponent==-7) return 1e-7;
    return power(base,exponent);
}
static Variant *FAST radiation_copy(Variant *out, Variant *value) {
    put(out,number(value));
    if(out==(Variant *)0x1187740) {
        ((double *)0x30010080)[0]=number((Variant *)0x11879a8);
        ((double *)0x30010080)[1]=number(out);
        fail(0);
    }
    return out;
}
static __attribute__((naked,noreturn)) void abc_radiation_entry(void) {
    __asm__ volatile("mov $radiation_frame+0x2000,%ebp; mov 0x4011a0,%esi; mov 0x401018,%edi; mov 0x401270,%ebx; jmp 0x59e9ba");
}
static __attribute__((naked,noreturn)) void bp6p_radiation_entry(void) {
    __asm__ volatile("mov $radiation_frame+0x2000,%ebp; mov 0x4011a0,%edi; mov 0x401018,%esi; mov 0x401270,%ebx; jmp 0x58e2ab");
}
void run(void) {
    Request *packet=(Request *)0x30011000;
    double *x=(double *)(0x30011000+4);
    setup(); install(0x401248,radiation_power);
    install(0x401018,radiation_copy);
    install(0x401120,radiation_copy); install(0x4010a8,radiation_copy);
    install(0x40128c,radiation_copy);
    char *frame=(char *)radiation_frame+0x2000;
    *(void **)(frame+8)=radiation_object;
    *(void **)(frame+12)=&radiation_index;
    *(void **)(frame+16)=&radiation_index;
    *(u32 *)(radiation_object+508)=(int)x[3];
    put((Variant *)(radiation_object+512),x[1]);
    *(u32 *)(radiation_object+544)=(int)x[2];
    for(int i=0;i<4;i++) {
        radiation_descriptors[i][3]=(u32)radiation_cache[i];
        *(u32 **)(radiation_object+2400+4*i)=radiation_descriptors[i];
        put(&radiation_cache[i][0],x[10+i]);
    }
    for(int i=0;i<3;i++) *(Variant **)(radiation_object+2324+28*i)=radiation_displays[i];
    put((Variant *)0x1187054,x[16]);
    put((Variant *)0x1187034,x[15]/100);
    put((Variant *)0x11874a8,6.2831853071795864769*x[0]/x[15]);
    if(packet->operation==110) {
        int offsets[]={0x510,0x20,0x480,0x6d0,0x410,0x660};
        for(int i=0;i<6;i++) put((Variant *)(frame-offsets[i]),x[4+i]);
        put((Variant *)(frame-0x5b0),3.14159265358979323846*x[14]);
        abc_radiation_entry();
    } else if(packet->operation==62) {
        int offsets[]={0x4e0,0x190,0x150,0x360};
        for(int i=0;i<4;i++) put((Variant *)(frame-offsets[i]),x[4+i]);
        put((Variant *)(frame-0x470),3.14159265358979323846*x[14]);
        bp6p_radiation_entry();
    }
    fail(99);
}
