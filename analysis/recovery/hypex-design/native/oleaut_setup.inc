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
