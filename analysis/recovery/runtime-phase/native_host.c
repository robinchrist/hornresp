#define main rounding_host_main
#include "../runtime-rounding/native_host.c"
#undef main
int main(int argc,char **argv) {
    if(argc!=9) return 105;
    load(argv[8],0x400000,0xdb0000);
    return rounding_host_main(8,argv);
}
