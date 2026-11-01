73514e3b: db6c2410                 fld xword ptr [esp + 0x10]
73514e3f: db6c2404                 fld xword ptr [esp + 4]
73514e43: 8b442408                 mov eax, dword ptr [esp + 8]
73514e47: 03c0                     add eax, eax
73514e49: 0f8386000000             jae 0x73514ed5
73514e4f: 350000000e               xor eax, 0xe000000
73514e54: a90000000e               test eax, 0xe000000
73514e59: 7403                     je 0x73514e5e
73514e5b: def9                     fdivp st(1)
73514e5d: c3                       ret 
73514e5e: c1e81c                   shr eax, 0x1c
73514e61: 80b82013537300           cmp byte ptr [eax + 0x73531320], 0
73514e68: 7503                     jne 0x73514e6d
73514e6a: def9                     fdivp st(1)
73514e6c: c3                       ret 
73514e6d: 8b44240c                 mov eax, dword ptr [esp + 0xc]
73514e71: 25ff7f0000               and eax, 0x7fff
73514e76: 7467                     je 0x73514edf
73514e78: 3dff7f0000               cmp eax, 0x7fff
73514e7d: 7460                     je 0x73514edf
73514e7f: d97c241c                 fnstcw word ptr [esp + 0x1c]
73514e83: 8b44241c                 mov eax, dword ptr [esp + 0x1c]
73514e87: 0d3f030000               or eax, 0x33f
73514e8c: 25fff30000               and eax, 0xf3ff
73514e91: 89442420                 mov dword ptr [esp + 0x20], eax
73514e95: d96c2420                 fldcw word ptr [esp + 0x20]
73514e99: 8b442418                 mov eax, dword ptr [esp + 0x18]
73514e9d: 25ff7f0000               and eax, 0x7fff
73514ea2: 83f801                   cmp eax, 1
73514ea5: 7417                     je 0x73514ebe
73514ea7: d80d30135373             fmul dword ptr [0x73531330]
73514ead: d9c9                     fxch st(1)
73514eaf: d80d30135373             fmul dword ptr [0x73531330]
73514eb5: d9c9                     fxch st(1)
73514eb7: d96c241c                 fldcw word ptr [esp + 0x1c]
73514ebb: def9                     fdivp st(1)
73514ebd: c3                       ret 
73514ebe: d80d34135373             fmul dword ptr [0x73531334]
73514ec4: d9c9                     fxch st(1)
73514ec6: d80d34135373             fmul dword ptr [0x73531334]
73514ecc: d9c9                     fxch st(1)
73514ece: d96c241c                 fldcw word ptr [esp + 0x1c]
73514ed2: def9                     fdivp st(1)
73514ed4: c3                       ret 
73514ed5: 8b442404                 mov eax, dword ptr [esp + 4]
73514ed9: 0b442408                 or eax, dword ptr [esp + 8]
73514edd: 7503                     jne 0x73514ee2
73514edf: def9                     fdivp st(1)
73514ee1: c3                       ret 
73514ee2: 8b44240c                 mov eax, dword ptr [esp + 0xc]
73514ee6: 25ff7f0000               and eax, 0x7fff
73514eeb: 75f2                     jne 0x73514edf
73514eed: d97c241c                 fnstcw word ptr [esp + 0x1c]
73514ef1: 8b44241c                 mov eax, dword ptr [esp + 0x1c]
73514ef5: 0d3f030000               or eax, 0x33f
73514efa: 25fff30000               and eax, 0xf3ff
73514eff: 89442420                 mov dword ptr [esp + 0x20], eax
73514f03: d96c2420                 fldcw word ptr [esp + 0x20]
73514f07: 8b442418                 mov eax, dword ptr [esp + 0x18]
73514f0b: 25ff7f0000               and eax, 0x7fff
73514f10: 742f                     je 0x73514f41
73514f12: 3dff7f0000               cmp eax, 0x7fff
73514f17: 7430                     je 0x73514f49
73514f19: 8b442414                 mov eax, dword ptr [esp + 0x14]
73514f1d: 03c0                     add eax, eax
73514f1f: 7328                     jae 0x73514f49
73514f21: d9c9                     fxch st(1)
73514f23: ddd8                     fstp st(0)
73514f25: d9c0                     fld st(0)
73514f27: d80d38135373             fmul dword ptr [0x73531338]
73514f2d: db7c2404                 fstp xword ptr [esp + 4]
73514f31: db6c2410                 fld xword ptr [esp + 0x10]
73514f35: d9c9                     fxch st(1)
73514f37: 9b                       wait 
73514f38: d96c241c                 fldcw word ptr [esp + 0x1c]
73514f3c: e902ffffff               jmp 0x73514e43
73514f41: 8b442414                 mov eax, dword ptr [esp + 0x14]
73514f45: 03c0                     add eax, eax
73514f47: 73d8                     jae 0x73514f21
73514f49: d96c241c                 fldcw word ptr [esp + 0x1c]
73514f4d: def9                     fdivp st(1)
73514f4f: c3                       ret 
735153ef: 83ec2c                   sub esp, 0x2c
735153f2: db3c24                   fstp xword ptr [esp]
735153f5: db7c240c                 fstp xword ptr [esp + 0xc]
735153f9: e83dfaffff               call 0x73514e3b
735153fe: 83c42c                   add esp, 0x2c
73515401: c3                       ret 
73515461: 50                       push eax
73515462: 8b44240c                 mov eax, dword ptr [esp + 0xc]
73515466: 250000f07f               and eax, 0x7ff00000
7351546b: 3d0000f07f               cmp eax, 0x7ff00000
73515470: 7433                     je 0x735154a5
73515472: dfe0                     fnstsw ax
73515474: 2500380000               and eax, 0x3800
73515479: 740d                     je 0x73515488
7351547b: dd442408                 fld qword ptr [esp + 8]
7351547f: e86bffffff               call 0x735153ef
73515484: 58                       pop eax
73515485: c20800                   ret 8
73515488: d9c9                     fxch st(1)
7351548a: 83ec0c                   sub esp, 0xc
7351548d: db3c24                   fstp xword ptr [esp]
73515490: dd442414                 fld qword ptr [esp + 0x14]
73515494: e856ffffff               call 0x735153ef
73515499: db2c24                   fld xword ptr [esp]
7351549c: d9c9                     fxch st(1)
7351549e: 83c40c                   add esp, 0xc
735154a1: 58                       pop eax
735154a2: c20800                   ret 8
735154a5: dc742408                 fdiv qword ptr [esp + 8]
735154a9: 58                       pop eax
735154aa: c20800                   ret 8
