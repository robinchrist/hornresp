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
void run(void) {
    Request *req=(Request *)0x30010000;
    setup();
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
