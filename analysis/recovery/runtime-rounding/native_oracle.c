/* Execute original OLEAUT32 rounding and the supplied VB rtcRound wrapper.
 * Numeric VT_R8 only; DLL startup/Windows services are not invoked. */
typedef unsigned int u32;
typedef unsigned short u16;
typedef struct { u16 type, reserved[3]; union { double d; int i; short s; } value; } Variant;
typedef struct { u32 operation; double input[12]; } Request;
#define STD __attribute__((stdcall))
static __attribute__((noreturn)) void finish(int status) {
    *(int *)0x300100d0=status;
    __asm__ volatile("ljmp *0x300100d8");
    __builtin_unreachable();
}
void run(void) {
    Request request=*(Request *)0x30010000;
    u32 *entries=(u32 *)0x30010100;
    double *result=(double *)0x30010080;
    int digits=(int)request.input[1];
    u16 control=(u16)request.input[2], before,after;
    if(request.input[1]!=digits || request.input[2]!=control ||
       (control & 0xf0ff)!=0x007f || (control & 0x300)==0x100) finish(92);
    __asm__ volatile("fninit; fldcw %0; fnstcw %1" : "+m"(control), "=m"(before) : :
                     "st","st(1)","st(2)","st(3)","st(4)","st(5)","st(6)","st(7)");
    if(request.operation==3) {
        ((void (*)(void))0x73422869)(); /* Original VB PC53 initializer after FNINIT. */
        __asm__ volatile("fnstcw %0" : "=m"(before));
    }
    Variant in={0},out={0};
    in.type=5; in.value.d=request.input[0];
    out.type=5; out.value.d=123.25;
    int status=0;
    if(request.operation==0) {
        typedef int (STD *Fn)(double,int,double *);
        status=((Fn)entries[0])(in.value.d,digits,&out.value.d);
    } else if(request.operation==1) {
        typedef int (STD *Fn)(Variant *,int,Variant *);
        status=((Fn)entries[1])(&in,digits,&out);
    } else if(request.operation==2 || request.operation==3) {
        typedef Variant *(STD *Fn)(Variant *,Variant *,int);
        if(digits<0 || digits>22) finish(93); /* Error-raising VB path is outside this fixture. */
        *(u32 *)0x7352fe5c=entries[1]; /* Exact runtime-resolved VarRound slot. */
        ((Fn)entries[2])(&out,&in,digits);
    } else finish(94);
    __asm__ volatile("fnstcw %0" : "=m"(after));
    result[0]=out.value.d; result[1]=status; result[2]=out.type;
    result[3]=before; result[4]=after; result[5]=in.value.d;
    finish(0);
}
__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16,%esp\n call run\n ud2\n.popsection\n");
