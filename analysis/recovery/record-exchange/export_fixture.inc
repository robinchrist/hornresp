/* Execute the original frmMain saved-filter and status writer with prepared values. */
static u16 *STD exchange_fixstr(int width, const u16 *text) {
    return copy_text(text,width);
}

static Variant *STD exchange_trim(Variant *out,Variant *in) {
    u16 *text=variant_text(in);
    int end=text_count(text), start=0;
    while (start<end && text[start]==' ') ++start;
    while (end>start && text[end-1]==' ') --end;
    return char_slice(out,text,start,end-start);
}

static int exchange_print(const void *descriptor,int file,...) {
    typedef int (STD *Print)(void *,int,const void *,void **);
    if (((Print)0x73445db0)(print_file,file,descriptor,(void **)(&file+1))) finish(95);
    return 0;
}

static __attribute__((noreturn)) void STD close_writer(int file) {
    unsigned length=*(unsigned *)(print_file+0x24);
    if (file!=1 || length>sizeof(print_file)-0x38) finish(95);
    for (unsigned i=0;i<length;++i) ((char *)0x30014404)[i]=print_file[0x38+i];
    *(unsigned *)0x30014400=length;
    finish(0);
}

static __attribute__((noreturn,naked)) void enter_writer(u32 *base) {
    __asm__ volatile("mov 4(%esp),%ebp; mov $0xa19a84,%eax; jmp *%eax");
}

static __attribute__((noreturn)) void export_saved_filters(void) {
    setup();
    /* Use the native VB formatter and Print File worker through a memory sink. */
    *(unsigned *)0x7351e04f=0x04c2c031;
    *(unsigned char *)0x7351e053=0;
    *(unsigned *)0x7351e9ff=0x000004c2;
    *(void **)0x73421214=print_ascii;
    *(void **)0x734219ec=print_alloc_bytes;
    *(void **)0x734219e0=print_free_bytes;
    *(unsigned *)(print_file+0x20)=sizeof(print_file)-0x38;
    *(int *)(print_file+4)=-1;

    for (int i=0;i<114;++i) import_line(import_values+i,1);
    u16 *first_type=import_values[80];
    int count=text_count(first_type);
    if (count>7) finish(95);
    for (int i=0;i<7;++i) ((u16 *)0x1188086)[i]=i<count ? first_type[i] : ' ';
    u32 *ebp=import_frame+500;
    *(u16 ***)((char *)ebp-0x34)=import_values;
    install(0x401024,release); install(0x401038,import_str_value);
    install(0x401048,release_list); install(0x401100,exchange_fixstr);
    install(0x401104,exchange_trim); install(0x40112c,close_writer);
    install(0x401138,legacy_upper); install(0x4011ac,exchange_print);
    install(0x4011f0,legacy_concat); install(0x4011f8,import_file_number);
    install(0x401214,legacy_number); install(0x401278,legacy_move);
    install(0x4012a8,import_str_transfer); install(0x4012ec,import_release);
    enter_writer(ebp);
}
