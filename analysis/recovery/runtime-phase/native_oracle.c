/* Reuse existing bounded numeric stubs, substituting actual supplied rtcRound. */
#define run root_fixture_unused
#include "../../../tools/native_oracle.c"
#undef run

static Variant chart_data[6][18], frequency_data[6], series_data[3][6], saved_chart[6][18];
static u32 series_descriptors[3][6];
static int series_count, prefix_only, energy_stores;
static Variant *FAST phase_copy(Variant *out,Variant *value) {
    put(out,number(value));
    if(out==(Variant *)0x1188828) ++energy_stores;
    if(prefix_only && out==&saved_chart[5][17]) {
        double *result=(double *)0x30010080;
        for(int n=0;n<6;n++) result[n]=number(&series_data[1][n]);
        for(int n=0;n<4;n++) result[6+n]=number(&series_data[2][n]);
        fail(0);
    }
    return out;
}
static void phase_redim(u32 flags,u32 size,u32 **out,u32 type,u32 dims,int upper,int lower) {
    if(flags!=2176 || size!=16 || type!=12 || dims!=1 || upper!=-5 ||
       series_count>=3 || lower!=(series_count==1?-10:-8)) fail(95);
    u32 *d=series_descriptors[series_count];
    d[0]=1;d[1]=16;d[3]=(u32)series_data[series_count];d[4]=upper-lower+1;d[5]=lower;
    *out=d;++series_count;
}
void run(void) {
    setup();
    Request request=*(Request *)0x30010000;
    u32 *entries=(u32 *)0x30010100;
    if(request.operation>3) fail(94);
    prefix_only=request.operation<2;
    u32 chart[8]={2,16,0,(u32)chart_data,6,(u32)-10,18,0};
    u32 grid[6]={1,16,0,(u32)frequency_data,6,(u32)-10};
    u32 saved[8]={2,16,0,(u32)saved_chart,6,(u32)-10,18,0};
    *(u32 **)0x1188300=chart;*(u32 **)0x11882fc=grid;*(u32 **)0x118874c=saved;
    *(int *)0x1187238=-6;
    *(u16 *)0x1188428=request.operation&1?-1:0;
    *(u32 *)0x7352fe5c=entries[1];
    install(0x401018,phase_copy);install(0x40128c,phase_copy);
    install(0x401184,phase_redim);install(0x4011c8,(void *)entries[2]);
    const double fixed_frequencies[]={.8,.9,1,2,3,4};
    for(int n=0;n<6;n++) {
        put(&frequency_data[n],prefix_only?request.input[n]:fixed_frequencies[n]);
        put(&chart_data[n][5],request.input[prefix_only?n+6:n]);
        if(!prefix_only) put(&chart_data[n][2],request.input[n+6]);
    }
    __asm__ volatile("fninit" : : : "st","st(1)","st(2)","st(3)","st(4)","st(5)","st(6)","st(7)");
    ((void (*)(void))0x73422869)();
    ((void (STD *)(void))0x10fa3b0)();
    if(prefix_only) fail(96);
    double *result=(double *)0x30010080;
    result[0]=number((Variant *)0x11873d0);result[1]=number((Variant *)0x1188808);
    result[2]=number((Variant *)0x1188818);result[3]=number((Variant *)0x1188828);
    result[4]=*(int *)0x1188804;
    result[5]=result[4]+energy_stores-2;
    for(int n=0;n<4;n++) result[6+n]=number(&series_data[0][n]);
    fail(0);
}
