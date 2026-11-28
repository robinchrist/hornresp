static unsigned char print_file[2048];

static int STD print_ascii(u32 cp, u32 flags, const u16 *text, int count, char *out, int capacity,
                           const char *fallback, int *used_fallback) {
    if (count==-1) return ascii_bytes(cp,flags,text,count,out,capacity,fallback,used_fallback);
    if (cp || flags || count<0 || count>1024 || fallback || used_fallback) finish(97);
    if (out) {
        if (capacity<count) finish(97);
        for (int i=0;i<count;++i) {
            if (text[i]>127) finish(97);
            out[i]=(char)text[i];
        }
    }
    return count;
}

static void *STD print_alloc_bytes(const char *source, unsigned size) {
    if (source || size>1024) finish(97);
    char *memory=allocate(1,0,size+8);
    *(unsigned *)memory=size;
    return memory+4;
}

static void STD print_free_bytes(void *memory) { (void)memory; }

static const u16 fixed_pattern[]={'0','.','0','0','0','0','0','0',0};

static Variant fixed_decimal(double value) {
    Variant in={0}, pattern={0}, out={0};
    put(&in,value);
    pattern.type=8;
    pattern.value.p=(void *)fixed_pattern;
    typedef Variant *(STD *Format)(Variant *,Variant *,Variant *,int,int);
    ((Format)0x7351753b)(&out,&in,&pattern,1,1);
    if (out.type!=8 || !out.value.p) finish(95);
    return out;
}

static void construction_print(Request *request) {
    /* Skip the debugger/SEH entry on this private mapped DLL image. */
    *(unsigned *)0x7351e04f=0x04c2c031;
    *(unsigned char *)0x7351e053=0;
    *(unsigned *)0x7351e9ff=0x000004c2;
    *(void **)0x73421214=print_ascii;
    *(void **)0x734219ec=print_alloc_bytes;
    *(void **)0x734219e0=print_free_bytes;
    *(unsigned *)(print_file+0x20)=1500;
    *(int *)(print_file+4)=-1;
    typedef int (STD *Print)(void *,int,const void *,void **);
    Print write=(Print)0x73445db0;
    struct { unsigned bytes; u16 text[2]; } separator={2,{0}};
    separator.text[0]=request->input[3] ? (locale_id==0x407 ? ';' : ',') : '\t';
    Variant sep={0};
    sep.type=8;
    sep.value.p=separator.text;
    unsigned shape=request->input[11];
    if (shape>4) finish(97);
    const unsigned labels[][7]={
        {0x495a8c,0x4950e4,0x495104,0x49661c},
        {0x495a8c,0x4950e4,0x494d40,0x494b48,0x494f14,0x494d20,0x489cd4},
        {0x495a8c,0x4950e4,0x494f14,0x494d20,0x494d40,0x494b48,0x489cf0},
        {0x495a8c,0x4950e4,0x495104,0x494778,0x494d40,0x494d20,0x496060},
        {0x496ba4,0x493bfc,0x49381c,0x49661c},
    };
    unsigned wide=shape>0 && shape<4, count=wide ? 7 : 4;
    void *args[13];
    for (unsigned i=0;i<count-1;++i) args[i*2+1]=&sep;
    if (request->operation==3) {
        Variant row[7];
        unsigned input_indices[]={0,4,5,6,7,8,9};
        for (unsigned i=0;i<count-wide;++i) {
            row[i]=fixed_decimal(request->input[input_indices[i]]);
            args[i*2]=row+i;
        }
        if (wide) {
            const unsigned tags[]={0x4522a0,0x4586ec,0x487008};
            static const struct { unsigned bytes; u16 text[2]; } five={2,{'5',0}};
            unsigned tag=request->input[9];
            if (tag>=3) finish(97);
            row[6].type=8;
            row[6].value.p=shape==3 ? (void *)five.text : (void *)tags[tag];
            args[12]=row+6;
        }
        if (write(print_file,1,(void *)(wide ? 0x494f34 : 0x495aa8),args)) finish(95);
    } else {
        for (unsigned i=0;i<count;++i) args[i*2]=(void *)labels[shape][i];
        void *blank[]={ (void *)0x452244 };
        if (write(print_file,1,(void *)(wide ? 0x494b68 : 0x495120),args)
                || write(print_file,1,(void *)0x452288,blank)) finish(95);
    }
    unsigned length=*(unsigned *)(print_file+0x24);
    *(unsigned *)0x30010200=length;
    for (unsigned i=0;i<length;++i) ((char *)0x30010204)[i]=print_file[0x38+i];
    finish(0);
}
