/* Original labelled and legacy imports with an in-memory VB Line Input stream. */
static u32 import_frame[512];
static const u16 *import_cursor=(const u16 *)0x30010400;
static u16 *import_labels[115], *import_values[115];
static const u16 *empty_text;
static int legacy;
static u32 *record_frame;

static int STD text_count(const u16 *text) {
    return text ? ((const u32 *)text)[-1]/2 : 0;
}

static u16 *copy_text(const u16 *text, int count) {
    if (count < 0 || count > 8192) finish(95);
    u32 *allocation=allocate(1,0,4+2*(count+1));
    *allocation=count*2;
    u16 *result=(u16 *)(allocation+1);
    for (int i=0;i<count;++i) result[i]=text[i];
    result[count]=0;
    return result;
}

static void STD import_line(u16 **output, int file) {
    if (file!=1 || !*import_cursor) finish(95);
    const u16 *start=import_cursor;
    while (*import_cursor && *import_cursor!='\r' && *import_cursor!='\n') ++import_cursor;
    *output=copy_text(start,import_cursor-start);
    if (*import_cursor=='\r') ++import_cursor;
    if (*import_cursor=='\n') ++import_cursor;
}

static u16 *variant_text(Variant *value) {
    if ((value->type&0x7fff)==8) return value->value.p;
    if (value->type!=0x4008) finish(95);
    return *(u16 **)value->value.p;
}

static Variant *char_slice(Variant *output, u16 *text, int start, int count) {
    output->type=8;
    output->value.p=copy_text(text+start,count);
    return output;
}

static Variant *STD left_chars(Variant *output, Variant *input, int count) {
    u16 *text=variant_text(input);
    int size=text_count(text);
    return char_slice(output,text,0,count < size ? count : size);
}

static Variant *STD right_chars(Variant *output, Variant *input, int count) {
    u16 *text=variant_text(input);
    int size=text_count(text);
    if (count>size) count=size;
    return char_slice(output,text,size-count,count);
}

static u16 *STD import_str_value(Variant *input) { return variant_text(input); }
static u16 *FAST import_str_transfer(u16 **out, u16 *in) { return *out=in; }
static void FAST import_release(u16 **value) { *value=0; }

static int STD compare_text(u16 *left, u16 *right) {
    const u16 *a=left ? left : empty_text, *b=right ? right : empty_text;
    while (*a && *a==*b) { ++a; ++b; }
    return (int)*a-(int)*b;
}

static Variant *STD import_ne(Variant *out,Variant *right,Variant *left) {
    out->type=11;
    out->value.s=compare_text(variant_text(left),variant_text(right)) ? -1 : 0;
    return out;
}

static Variant *STD import_and(Variant *out,Variant *right,Variant *left) {
    if (right->type!=11 || left->type!=11) finish(95);
    out->type=11;
    out->value.s=right->value.s&left->value.s;
    return out;
}

static short STD import_bool(Variant *value) {
    if (value->type!=11) finish(95);
    return value->value.s;
}

static int STD find_text(int flags, const u16 *target, const u16 *source, int start) {
    if (flags || start!=1 || text_count(target)!=1) finish(95);
    for (int i=0;i<text_count(source);++i) if (source[i]==target[0]) return i+1;
    return 0;
}

static void STD replace_char(int flags, const u16 *replacement, int count, int start, u16 **dest) {
    if (flags || count!=0x3fffffff || start<1 || start>text_count(*dest)) finish(95);
    (*dest)[start-1]=replacement[0];
}

static short STD import_file_number(Variant *unused) { (void)unused; return 1; }
static u16 *STD import_integer(int value) {
    int remaining=(short)value, index=8;
    u16 numeric[8];
    if (remaining<0) finish(95);
    do { numeric[--index]='0'+remaining%10; remaining/=10; } while (remaining);
    return copy_text(numeric+index,8-index);
}

static u16 *STD import_half(double value) {
    const u16 half[]={'0','.','5'};
    if (value!=0.5) finish(95);
    return copy_text(half,3);
}

static double STD legacy_number(u16 *text) {
    double integral=0, fractional=0, place=1;
    int negative=0;
    if (!text) return 0;
    while (*text==' ') ++text;
    if (*text=='-') { negative=1; ++text; }
    while (*text>='0' && *text<='9') integral=10*integral+*text++-'0';
    if (*text=='.' || *text==',') {
        while (*++text>='0' && *text<='9') {
            place/=10; fractional+=place*(*text-'0');
        }
    }
    if (*text && *text!=' ') finish(95);
    return negative ? -(integral+fractional) : integral+fractional;
}

static short STD legacy_equal(Variant *right, Variant *left) {
    if ((right->type&0xfff)!=8 || (left->type&0xfff)!=8) return 0;
    return compare_text(variant_text(right),variant_text(left)) ? 0 : -1;
}

static Variant *STD legacy_equal_value(Variant *out, Variant *right, Variant *left) {
    out->type=11;
    out->value.s=legacy_equal(right,left);
    return out;
}

static Variant *STD legacy_mid(Variant *out, Variant *in, int start, Variant *count) {
    u16 *text=variant_text(in);
    int size=text_count(text), amount=number(count);
    if (start<1 || amount<0) finish(95);
    --start;
    if (start>size) start=size;
    if (amount>size-start) amount=size-start;
    return char_slice(out,text,start,amount);
}

static Variant *STD legacy_upper(Variant *out, Variant *in) {
    u16 *text=variant_text(in);
    int length=text_count(text);
    char_slice(out,text,0,length);
    u16 *output=out->value.p;
    for (int i=0;i<length;++i) {
        if (output[i]>='a' && output[i]<='z') output[i]-='a'-'A';
        if (output[i]==0xe9) output[i]=0xc9; /* Le Cléac'h heading */
    }
    return out;
}

static Variant *STD legacy_concat(Variant *out, Variant *right, Variant *left) {
    u16 *a=variant_text(left), *b=variant_text(right);
    int a_len=text_count(a), b_len=text_count(b);
    /* Allocate the whole output before copying the second string. */
    u32 *allocation=allocate(1,0,4+2*(a_len+b_len+1));
    *allocation=(a_len+b_len)*2;
    u16 *combined=(u16 *)(allocation+1);
    for (int i=0;i<a_len;++i) combined[i]=a[i];
    for (int i=0;i<b_len;++i) combined[a_len+i]=b[i];
    combined[a_len+b_len]=0;
    out->type=8;
    out->value.p=combined;
    return out;
}

static Variant *FAST legacy_move(Variant *out, Variant *in) { *out=*in; return out; }

static void output_field(const u16 *text, u16 **output) {
    unsigned count=text_count(text);
    *(*output)++=count;
    for (unsigned i=0;i<count;++i) *(*output)++=text[i];
}

static __attribute__((noreturn)) void STD close_exchange(int file) {
    if (file!=1) finish(95);
    u16 *output=(u16 *)0x30014404;
    output_field(*(u16 **)((char *)record_frame-(legacy ? 0x68 : 0x50)),&output);
    for (int i=0;i<(legacy ? 115 : 114);++i) {
        output_field(import_labels[i],&output);
        output_field(import_values[i],&output);
    }
    if (legacy) output_field(variant_text((Variant *)0x11871f0),&output);
    *(unsigned *)0x30014400=(char *)output-(char *)0x30014404;
    finish(0);
}

static __attribute__((noreturn,naked)) void enter_import(u32 *base) {
    __asm__ volatile("mov 4(%esp),%ebp; mov 0x4011f8,%ebx; mov 0x401038,%edi;"
                     "mov 0x4012a8,%esi; mov $0xfd2696,%eax; jmp *%eax");
}

static __attribute__((noreturn,naked)) void enter_legacy(u32 *base) {
    __asm__ volatile("mov 4(%esp),%ebp; mov 0x4012a8,%ebx; mov 0x4012ec,%esi;"
                     "mov $0xfbe933,%eax; jmp *%eax");
}

static __attribute__((noreturn)) void import_exchange(Request *request) {
    u32 *ebp=import_frame+500;
    record_frame=ebp;
    legacy=request->operation==2;
    *(u16 **)((char *)ebp-0x28)= (u16 *)import_labels;
    *(u16 ***)0x118724c=import_values;
    const u16 dot=locale_id==0x407 ? ',' : '.';
    *(u16 **)0x1187284=copy_text(&dot,1);
    empty_text=copy_text(0,0);
    install(0x401008,import_integer); install(0x401024,release);
    install(0x401030,import_line); install(0x401034,text_count);
    install(0x401038,import_str_value); install(0x401048,release_list);
    install(0x401080,import_ne); install(0x401108,import_bool);
    install(0x40112c,close_exchange); install(0x401144,compare_text);
    install(0x401198,import_and); install(0x4011f8,import_file_number);
    install(0x401210,find_text); install(0x40122c,import_str_transfer);
    install(0x40129c,left_chars); install(0x4012a8,import_str_transfer);
    install(0x4012bc,right_chars); install(0x4012e0,replace_char);
    install(0x4012ec,import_release);
    if (legacy) {
        Variant *version=(Variant *)0x1187428;
        if (request->input[0]==0) {
            version->type=8;
            version->value.p=(void *)0x4558b8; /* BOXPLAN */
        } else {
            put(version,request->input[0]);
        }
        *(Variant *)0x11871f0=(Variant){.type=8,.value.p=(void *)empty_text};
        u16 *unused;
        import_line(&unused,1);
        install(0x401018,legacy_move); install(0x40110c,less);
        install(0x401124,legacy_mid); install(0x401138,legacy_upper); install(0x401150,legacy_equal);
        install(0x401188,import_half); install(0x4011f0,legacy_concat);
        install(0x401214,legacy_number); install(0x401264,legacy_equal_value);
        enter_legacy(ebp);
    }
    enter_import(ebp);
}
