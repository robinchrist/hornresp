#define run unused_topology_run
#include "../topologies/native_oracle.c"
#undef run

static Variant contour_arrays[4][31];
static void STD construct(void *descriptor,void *template,u32 type) {
    if (active_arrays>=4 || template!=(void *)0x48243c || type!=12) fail(95);
    *(Variant **)((char *)descriptor+12)=contour_arrays[active_arrays++];
}
static void STD erase(u32 flags,void *slot) {}
static double STD contour_power(double b,double e) {
    Variant a,t,r;
    put(&a,b); put(&t,e);
    return number(variant_power(&r,&t,&a));
}
static Variant station_values[6];
static __attribute__((naked,noreturn)) void station_entry(void) {
    __asm__ volatile("mov $radiation_frame+0x2000,%ebp; mov $2,%edi; mov 0x401020,%esi;"
                     "mov 0x4010d0,%ebx; jmp 0x10bfa04");
}
static Variant *FAST report_move(Variant *out, Variant *value) {
    copy(out,value);
    if (out==station_values+5) {
        ((double *)0x30010080)[0]=number(station_values+4);
        ((double *)0x30010080)[1]=number(out);
        fail(0);
    }
    if (out==(Variant *)0x11887a0) {
        double *result=(double *)0x30010080;
        result[0]=number((Variant *)0x1187064);
        result[1]=number((Variant *)0x11872c0);
        result[2]=number(out);
        fail(0);
    }
    return out;
}
static __attribute__((naked,noreturn)) void report_entry(u32 address) {
    __asm__ volatile("mov 4(%esp),%eax; mov $radiation_frame+0x2000,%ebp;"
                     "mov $2,%ebx; mov 0x4011a0,%esi; mov 0x401018,%edi; jmp *%eax");
}
void run(void) {
    Request *req=(Request *)0x30010000;
    setup();
    if (req->operation>=386 && req->operation<=390) {
        derived_throat=req->operation;
        req->operation=req->operation==390 ? 211 : req->operation-196;
        /* Let the already qualified original source continue past its mouth fixture. */
        req->input[9]=(int)req->input[9] | 8192;
        unused_topology_run();
    }
    if (req->operation==385) {
        for (int i=0;i<4;i++) {
            put(station_values+i,req->input[i]);
            *(Variant **)(radiation_frame+0x2020+4*i)=station_values+i;
        }
        put((Variant *)0x1187950,req->input[4]);
        *(Variant **)0x118873c=station_values+4;
        *(Variant **)0x1188720=station_values+5;
        install(0x401018,report_move);
        station_entry();
    }
    if (req->operation>=381 && req->operation<=384) {
        const u32 entries[]={0x10e2382,0x10e1f5c,0x10e1ade,0x10e14ac};
        const u32 globals[]={0x11877a4,0x11877b4,0x1187970,0x1187714};
        for (int i=0;i<4;i++) put((Variant *)globals[i],req->input[i]);
        put((Variant *)(radiation_frame+0x2000-0x254),req->input[4]);
        put((Variant *)(radiation_frame+0x2000-0x450),req->input[5]);
        install(0x401018,report_move);
        report_entry(entries[req->operation-381]);
    }
    if (req->operation!=380) fail(96);
    install(0x40114c,construct);
    install(0x401118,erase);
    install(0x401248,contour_power);
    Variant f,p,phon={0},sone={0};
    put(&f,req->input[0]); put(&p,req->input[1]);
    ((void (STD *)(void *,Variant *,Variant *,Variant *,Variant *))0xa0ac00)(0,&f,&p,&phon,&sone);
    ((double *)0x30010080)[0]=number(&phon);
    ((double *)0x30010080)[1]=number(&sone);
    fail(0);
}
