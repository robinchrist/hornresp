/* Appended to the existing bounded Variant runtime. */
#define INPUT ((double *)0x30010200)
#define OUTPUT ((double *)0x30012000)
#define SLOTS 533
#define RECORDS 64

static Variant imported_frequencies[RECORDS+1], imported_gains[RECORDS+1];
static Variant kept_frequencies[RECORDS+1], kept_gains[RECORDS+1];
static Variant chart_frequencies[SLOTS+1], chart_gains[SLOTS+1];
static Variant dry_spl[SLOTS+12], chart_columns[SLOTS+12][3];
static short chart_mask[SLOTS+1];
static u32 descriptors[7][8];
static char importer_frame[1024];

static double STD room_power(double base, double exponent) {
    Variant b, e, result;
    return number(variant_power(&result, put(&e, exponent), put(&b, base)));
}

static u32 *describe(int index, Variant *values, int count) {
    u32 *descriptor = descriptors[index];
    descriptor[0] = 1;
    descriptor[1] = sizeof(Variant);
    descriptor[3] = (u32)values;
    descriptor[4] = count;
    return descriptor;
}

static void finish_room_chart(void) {
    OUTPUT[0] = *(int *)0x11886f8;
    OUTPUT[1] = *(int *)0x11886f0;
    for (int i=1; i<=SLOTS; ++i) {
        OUTPUT[2+3*(i-1)] = number(chart_frequencies+i);
        OUTPUT[3+3*(i-1)] = number(INPUT[1] ? &chart_columns[i+10][2] : chart_gains+i);
        OUTPUT[4+3*(i-1)] = chart_mask[i] != 0;
    }
    fail(0);
}

extern void enter_room_stage(void *frame, u32 address);
__asm__(".text\nenter_room_stage:\n mov 4(%esp), %ebp\n mov 0x401024, %ebx\n mov 8(%esp), %eax\n jmp *%eax\n");

static void stop_at(u32 address, const unsigned char before[6], void *capture) {
    static const unsigned char after[]={0xff,0x25,0xf8,0x12,0x40,0};
    unsigned char *entry=(unsigned char *)address;
    for (int i=0; i<sizeof(after); ++i) {
        if (entry[i] != before[i]) fail(95);
        entry[i]=after[i];
    }
    install(0x4012f8, capture);
}

static void stop_room_import(void) {
    int view=(int)INPUT[1];
    if (!view) finish_room_chart();
    if (view < 1 || view > 3) fail(95);
    for (int i=0; i<SLOTS+12; ++i) put(dry_spl+i, 80.+(i-10)*.0625);
    u32 *dry=describe(5, dry_spl, SLOTS+12);
    dry[5]=-10;
    *(u32 **)0x1188308=dry;
    u32 *chart=describe(6, chart_columns[0], SLOTS+12);
    chart[5]=-10;
    chart[6]=3;
    *(u32 **)0x1188300=chart;
    static const unsigned char before[][6] = {
        {0x8b,0x3d,0x18,0x10,0x40,0}, {0xbf,0x02,0,0,0,0x8d}, {0x8b,0x3d,0x18,0x10,0x40,0}
    };
    static const u32 stops[]={0x850bda,0x8516c7,0x85213f};
    static const u32 entries[]={0x850b8f,0x8515ff,0x8520fe};
    stop_at(stops[view-1], before[view-1], finish_room_chart);
    enter_room_stage(importer_frame+sizeof(importer_frame), entries[view-1]);
    fail(99);
}

static void missing_room_helper(void) {
    *(u32 *)0x30010110 = (u32)__builtin_return_address(0);
    fail(91);
}

void run(void) {
    setup();
    int records = (int)INPUT[0];
    if (records < 1 || records > RECORDS) fail(95);
    char *frame = importer_frame+sizeof(importer_frame);
    *(int *)(frame-0x3c) = records;
    *(int *)(frame-0x68) = records;
    *(u32 **)(frame-0x74) = describe(2, kept_frequencies, records+1);
    *(u32 **)(frame-0x44) = describe(3, kept_gains, records+1);
    *(u32 **)0x1188330 = describe(0, imported_frequencies, records+1);
    *(u32 **)0x1188334 = describe(1, imported_gains, records+1);
    *(u32 **)0x11882fc = describe(4, chart_frequencies, SLOTS+1);
    *(Variant **)0x1188324 = chart_gains;
    *(short **)0x1188348 = chart_mask;
    for (int i=1; i<=records; ++i) {
        put(imported_frequencies+i, INPUT[2*i]);
        put(imported_gains+i, INPUT[2*i+1]);
    }
    for (u32 a=0x401000; a<0x4012f8; a+=4)
        if (*(void **)a == missing) install(a, missing_room_helper);
    install(0x401248, room_power);
    static const unsigned char before[]={0xc7,0x85,0xbc,0xfe,0xff,0xff};
    stop_at(0xfed517, before, stop_room_import);
    enter_room_stage(frame,0xfed0c0);
    fail(99);
}
