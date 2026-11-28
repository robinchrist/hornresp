/* Actual VB/OLE formatter, positive R8 and literal0.00E+00 only. */
#define run profile_run
#include "native/profile_support.inc"
#undef run
static unsigned char tls[4096], heap[65536];
static u32 used;
static u32 locale_id;
static __attribute__((noreturn)) void finish(int status) {
    *(int *)0x300100d0 = status;
    __asm__ volatile("ljmp *0x300100d8");
    __builtin_unreachable();
}
static void format_missing(void) {
    *(u32 *)0x300100d4 = (u32)__builtin_return_address(0);
    finish(91);
}
static int same(const char *a,const char *b) {
    while (*a && *a == *b) {++a; ++b;}
    return *a == *b;
}
static u32 STD lcid(void) {return locale_id;}
static void *STD tls_get(u32 index) {return tls;}
static int STD critical(void *object) {return 1;}
static u32 STD increment(u32 *value) {return ++*value;}
static u32 STD decrement(u32 *value) {return --*value;}
static u32 STD process_heap(void) {return 1;}
static void *STD allocate(u32 handle,u32 flags,u32 size) {
    u32 rounded = (size + 31) & ~15;
    if (rounded > sizeof(heap) - used) finish(93);
    *(u32 *)(heap+used)=size;
    void *result = heap + used + 16; used += rounded;
    return result;
}
static int STD free_heap(u32 handle,u32 flags,void *memory) {return 1;}
static void *STD malloc_allocate(void *self,u32 size) {return allocate(1,0,size);}
static void STD malloc_free(void *self,void *memory) {}
static u32 STD malloc_size(void *self,void *memory) {return *((u32 *)memory-4);}
static void *STD malloc_reallocate(void *self,void *memory,u32 size) {
    unsigned char *result=allocate(1,0,size),*original=memory;
    if(memory) {
        u32 old=malloc_size(self,memory),count=old<size?old:size;
        for(u32 i=0;i<count;++i) result[i]=original[i];
    }
    return result;
}
static const char *locale_value(u32 locale,u32 type) {
    ((double *)0x30010080)[8] = locale;
    ((double *)0x30010080)[9] = type;
    if((locale!=0x409 && locale!=0x407) || (type & ~0x8000ffffu)) finish(92);
    switch(type & 0xffff) {
        case 0x14: return locale==0x407?"EUR":"$";
        case 0x15: return locale==0x407?"EUR":"USD";
        case 0xe: case 0x16: return locale==0x407?",":".";
        case 0xf: case 0x17: return locale==0x407?".":",";
        case 0x10: case 0x18: return "3;0";
        case 0x11: case 0x19: case 0x1a: return "2";
        case 0x12: case 0x54: case 0x56: case 0x1010: return "1";
        case 0x1b: case 0x1c: case 0x53: case 0x55: case 0x57: return "0";
        case 0x50: return "+"; case 0x51: return "-"; case 0x52: return "3";
        default: finish(92);
    }
}
static int STD locale_wide(u32 locale,u32 type,u16 *data,int size) {
    const char *value=locale_value(locale,type);
    int n=0; while(value[n]) ++n;
    if(size==0) return n+1;
    if(size<n+1 || !data) finish(92);
    for(int i=0;i<=n;++i) data[i]=(u16)value[i];
    return n+1;
}
static int STD locale_bytes(u32 locale,u32 type,char *data,int size) {
    const char *value=locale_value(locale,type);
    int n=0; while(value[n]) ++n;
    if(size==0) return n+1;
    if(size<n+1 || !data) finish(92);
    for(int i=0;i<=n;++i) data[i]=value[i];
    return n+1;
}
static int STD compare_ascii(u32 locale,u32 flags,const u16 *a,int na,const u16 *b,int nb) {
    ((double *)0x30010080)[8]=locale; ((double *)0x30010080)[9]=flags;
    ((double *)0x30010080)[0]=na; ((double *)0x30010080)[1]=nb;
    if ((locale!=0x409 && locale!=0x407) || flags!=3 || na<0 || nb<0 || na>64 || nb>64) finish(97);
    for (int i=0;i<na && i<nb;++i) {
        u16 x=a[i],y=b[i];
        if(x>127 || y>127) finish(97);
        if(x>='A' && x<='Z') x+='a'-'A';
        if(y>='A' && y<='Z') y+='a'-'A';
        if(x!=y) return x<y ? 1 : 3;
    }
    return na==nb ? 2 : na<nb ? 1 : 3;
}
static int STD ascii_bytes(u32 codepage,u32 flags,const u16 *text,int count,char *out,int capacity,
                          const char *fallback,int *used_fallback) {
    if(codepage || flags || count!=-1 || fallback || used_fallback) finish(97);
    int i=0;
    do {
        if(i>=capacity || text[i]>127) finish(97);
        out[i]=(char)text[i];
    } while(text[i++]);
    return i;
}
static int STD ascii_wide(u32 codepage,u32 flags,const unsigned char *text,int count,u16 *out,int capacity) {
    if(codepage || flags!=1 || count!=-1) finish(97);
    int i=0;
    do {
        if(i>=capacity || text[i]>127) finish(97);
        out[i]=(u16)text[i];
    } while(text[i++]);
    return i;
}
static int STD map_ascii(u32 locale,u32 flags,const u16 *text,int count,u16 *out,int capacity) {
    ((double *)0x30010080)[8]=locale; ((double *)0x30010080)[9]=flags;
    if((locale!=0x409 && locale!=0x407) || (flags!=0x100 && flags!=0x200 && flags!=0x400100 && flags!=0x800200) || count < -1 || count>64) finish(97);
    if(count==-1) {count=0; while(text[count]) ++count; ++count;}
    if(capacity==0) return count;
    if(capacity<count) finish(97);
    for(int i=0;i<count;++i) {
        u16 value=text[i]; if(value>127) finish(97);
        if((flags==0x200 || flags==0x800200) && value>='a' && value<='z') value+='A'-'a';
        if((flags==0x100 || flags==0x400100) && value>='A' && value<='Z') value+='a'-'A';
        out[i]=value;
    }
    return count;
}
static int STD classify_ascii(u32 locale,u32 type,const u16 *text,int count,u16 *out) {
    ((double *)0x30010080)[8]=locale; ((double *)0x30010080)[9]=type;
    if((locale!=0x409 && locale!=0x407) || type!=1 || count < -1 || count>64) finish(97);
    if(count==-1) {count=0; while(text[count]) ++count; ++count;}
    for(int i=0;i<count;++i) {
        u16 c=text[i],bits=0x200;
        if(c>127) finish(97);
        if(c<' ' || c==127) bits|=0x20;
        if(c==' ' || (c>=9 && c<=13)) bits|=8;
        if(c==' ' || c==9) bits|=0x40;
        if(c>='0' && c<='9') bits|=4|0x80;
        else if(c>='A' && c<='Z') bits|=1|0x100|(c<='F'?0x80:0);
        else if(c>='a' && c<='z') bits|=2|0x100|(c<='f'?0x80:0);
        else if(c>' ' && c<127) bits|=0x10;
        out[i]=bits;
    }
    return 1;
}
#include "native/imports.inc"
static unsigned char full_object[512];
static Variant full_em[9],full_ts[9],full_saved[9];
static u32 full_methods[220],full_collection_methods[22],full_text_methods[22];
static u32 *full_collection=full_collection_methods,*full_text=full_text_methods;
static double full_number(Variant *value) {
    if((value->type&0xfff)==8) {
        typedef double (STD *Fn)(Variant *);
        return ((Fn)0x7350879b)(value);
    }
    return number(value);
}
static Variant *FAST full_copy(Variant *out,Variant *value) {*out=*value; return out;}
static Variant *STD full_multiply(Variant *out,Variant *right,Variant *left) {return put(out,full_number(left)*full_number(right));}
static Variant *STD full_add(Variant *out,Variant *right,Variant *left) {return put(out,full_number(left)+full_number(right));}
static Variant *STD full_subtract(Variant *out,Variant *right,Variant *left) {return put(out,full_number(left)-full_number(right));}
static Variant *STD full_divide(Variant *out,Variant *right,Variant *left) {return put(out,full_number(left)/full_number(right));}
static Variant *STD full_less(Variant *out,Variant *right,Variant *left) {return put(out,full_number(left)<full_number(right)?-1:0);}
static Variant *STD full_greater(Variant *out,Variant *right,Variant *left) {return put(out,full_number(left)>full_number(right)?-1:0);}
static double STD full_power(double base,double exponent) {
    if(base==10 && exponent==3) return 1000;
    if(base==10 && exponent==4) return 10000;
    return conversion_power(base,exponent);
}
static void full_capture(void) {
    Request *request=(Request *)0x30010000;
    double *result=(double *)0x30010080;
    Variant *values=request->operation==10?full_em:full_ts;
    for(int i=0;i<(request->operation==10?6:8);++i) result[i]=full_number(&values[i]);
    finish(0);
}
static void *STD full_first_ui(void *self) {
    if(((Request *)0x30010000)->operation==10) full_capture();
    return &full_collection;
}
static void *STD full_last_ui(void *self) {full_capture(); return 0;}
static int STD full_item(void *self,u32 index,void **out) {
    if(index!=6) finish(97);
    *out=&full_text; return 0;
}
static int STD full_set_text(void *self,u16 *text) {return 0;}
static void *STD full_object_set(void **out,void *object) {*out=object; return object;}
static void *STD full_string_value(void **out,Variant *value) {
    if(value->type!=8) finish(97);
    *out=value->value.p; return *out;
}
static void full_conversion(Request *request) {
    setup();
    *(void **)full_object=full_methods;
    full_methods[812/4]=(u32)full_first_ui; full_methods[784/4]=(u32)full_last_ui;
    full_collection_methods[64/4]=(u32)full_item; full_text_methods[84/4]=(u32)full_set_text;
    *(Variant **)(full_object+268)=full_em; *(Variant **)(full_object+352)=full_ts;
    *(Variant **)(full_object+324)=full_saved; *(Variant **)(full_object+408)=full_saved;
    Variant *inputs=request->operation==10?full_ts:full_em;
    for(int i=0;i<6;++i) put(&inputs[i],request->input[i]);
    put((Variant *)0x1187024,request->input[6]);
    put((Variant *)0x1187034,request->input[6]/100);
    put((Variant *)0x1187044,request->input[7]);
    put((Variant *)0x1187054,request->input[7]*1000);
    install(0x401018,full_copy); install(0x401120,full_copy); install(0x4010a8,full_copy); install(0x40128c,full_copy);
    install(0x4011a0,full_multiply); install(0x401270,full_add); install(0x401004,full_subtract); install(0x4011c0,full_divide);
    install(0x40123c,full_less); install(0x40111c,full_greater);
    install(0x4010e0,conversion_on_error); install(0x401088,conversion_error);
    install(0x401278,conversion_duplicate); install(0x401248,full_power);
    install(0x401090,(void *)0x7351753b); install(0x4011c8,(void *)0x73502ffd);
    install(0x4010e4,full_object_set); install(0x4011e8,full_string_value);
    install(0x4012ec,release); install(0x401060,release_list);
    struve_fixture=1;
    *(u32 *)0x7352fe5c=0x77a312f7; /* Original oa2k VarRound. */
    typedef void (STD *Fn)(void *);
    ((Fn)(request->operation==10?0x5cfda0:0x5d1130))(full_object);
    finish(99);
}
void run(void) {
    Request *request = (Request *)0x30010000;
    locale_id=(u32)request->input[request->operation>=10?8:2];
    if ((request->operation!=2 && request->input[0] <= 0) ||
        (request->operation<10 && request->input[1] != 0x27f) ||
        (locale_id!=0x409 && locale_id!=0x407) ||
        (request->operation!=0 && request->operation!=1 && request->operation!=2 && request->operation!=10 && request->operation!=11)) finish(94);
    u16 control = 0x27f;
    __asm__ volatile("fninit; fldcw %0" : : "m"(control));
    for (u32 i = 0; i < sizeof(imports)/sizeof(imports[0]); ++i) {
        void *function = format_missing;
        if (same(imports[i].name,"GetUserDefaultLCID") || same(imports[i].name,"GetSystemDefaultLCID")) function=lcid;
        if (same(imports[i].name,"TlsGetValue")) function=tls_get;
        if (same(imports[i].name,"EnterCriticalSection") || same(imports[i].name,"LeaveCriticalSection")) function=critical;
        if (same(imports[i].name,"HeapAlloc")) function=allocate;
        if (same(imports[i].name,"HeapFree")) function=free_heap;
        if (same(imports[i].name,"GetProcessHeap")) function=process_heap;
        if (same(imports[i].name,"GetLocaleInfoA")) function=locale_bytes;
        if (same(imports[i].name,"GetLocaleInfoW")) function=locale_wide;
        if (same(imports[i].name,"CompareStringW")) function=compare_ascii;
        if (same(imports[i].name,"InterlockedIncrement")) function=increment;
        if (same(imports[i].name,"InterlockedDecrement")) function=decrement;
        if (same(imports[i].name,"WideCharToMultiByte")) function=ascii_bytes;
        if (same(imports[i].name,"LCMapStringW")) function=map_ascii;
        if (same(imports[i].name,"GetStringTypeExW")) function=classify_ascii;
        if (same(imports[i].name,"MultiByteToWideChar")) function=ascii_wide;
        *(void **)imports[i].address = function;
    }
    /* Original oa2k startup's fallback NLS cache counter, no NLS override service. */
    *(u32 *)0x77a3bbbc = 0x779c2690;
    static void *allocator_methods[9];
    static void **allocator=allocator_methods;
    allocator_methods[3]=malloc_allocate; allocator_methods[4]=malloc_reallocate;
    allocator_methods[5]=malloc_free; allocator_methods[6]=malloc_size;
    *(void **)tls=&allocator;
    *(u32 *)0x7352fdf8 = 0x779f1d60;
    *(u32 *)0x73421a44 = 0x779dbe30;
    *(void **)0x734210ac = tls_get;
    if(request->operation>=10) full_conversion(request);
    Variant in={0},format={0},out={0};
    static const u16 pattern[] = {'0','.','0','0','E','+','0','0',0};
    static const u16 integer_pattern[]={'0','.','0','0','0',0};
    in.type=5; in.value.d=request->input[0]; format.type=8;
    format.value.p=(void *)(request->operation==2?integer_pattern:pattern);
    if(request->operation==0 || request->operation==2) {
        typedef Variant *(STD *Fn)(Variant *,Variant *,Variant *,int,int);
        ((Fn)0x7351753b)(&out,&in,&format,1,1);
    } else {
        typedef int (STD *Fn)(Variant *,Variant *,u32,u32,u16);
        if(((Fn)0x779dbe30)(&out,&in,0x409,4,8)<0) finish(95);
    }
    if(out.type!=8 || !out.value.p) finish(95);
    typedef double (STD *Coerce)(Variant *);
    double prepared=((Coerce)0x7350879b)(&out);
    double *result=(double *)0x30010080;
    for(u32 i=0;i<10;++i) result[i]=0;
    result[0]=in.value.d; result[1]=out.type; result[3]=prepared;
    u16 *text=out.value.p, *destination=(u16 *)(result+4);
    u32 i=0;
    while (text[i] && i<23) {destination[i]=text[i]; ++i;}
    if (text[i]) finish(96);
    result[2]=i;
    finish(0);
}
__asm__(".pushsection .text.start,\"ax\"\n.global _start\n_start:\n andl $-16,%esp\n call run\n ud2\n.popsection\n");
