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
73515402: 83ec2c                   sub esp, 0x2c
73515405: db7c240c                 fstp xword ptr [esp + 0xc]
73515409: db3c24                   fstp xword ptr [esp]
7351540c: e82afaffff               call 0x73514e3b
73515411: 83c42c                   add esp, 0x2c
73515414: c3                       ret 
73515415: 50                       push eax
73515416: 8b442408                 mov eax, dword ptr [esp + 8]
7351541a: 250000807f               and eax, 0x7f800000
7351541f: 3d0000807f               cmp eax, 0x7f800000
73515424: 7433                     je 0x73515459
73515426: dfe0                     fnstsw ax
73515428: 2500380000               and eax, 0x3800
7351542d: 740d                     je 0x7351543c
7351542f: d9442408                 fld dword ptr [esp + 8]
73515433: e8b7ffffff               call 0x735153ef
73515438: 58                       pop eax
73515439: c20400                   ret 4
7351543c: d9c9                     fxch st(1)
7351543e: 83ec0c                   sub esp, 0xc
73515441: db3c24                   fstp xword ptr [esp]
73515444: d9442414                 fld dword ptr [esp + 0x14]
73515448: e8a2ffffff               call 0x735153ef
7351544d: db2c24                   fld xword ptr [esp]
73515450: d9c9                     fxch st(1)
73515452: 83c40c                   add esp, 0xc
73515455: 58                       pop eax
73515456: c20400                   ret 4
73515459: d8742408                 fdiv dword ptr [esp + 8]
7351545d: 58                       pop eax
7351545e: c20400                   ret 4
735154ad: 50                       push eax
735154ae: dfe0                     fnstsw ax
735154b0: 2500380000               and eax, 0x3800
735154b5: 740d                     je 0x735154c4
735154b7: df442408                 fild word ptr [esp + 8]
735154bb: e82fffffff               call 0x735153ef
735154c0: 58                       pop eax
735154c1: c20400                   ret 4
735154c4: d9c9                     fxch st(1)
735154c6: 83ec0c                   sub esp, 0xc
735154c9: db3c24                   fstp xword ptr [esp]
735154cc: df442414                 fild word ptr [esp + 0x14]
735154d0: e81affffff               call 0x735153ef
735154d5: db2c24                   fld xword ptr [esp]
735154d8: d9c9                     fxch st(1)
735154da: 83c40c                   add esp, 0xc
735154dd: 58                       pop eax
735154de: c20400                   ret 4
735154e1: 50                       push eax
735154e2: dfe0                     fnstsw ax
735154e4: 2500380000               and eax, 0x3800
735154e9: 740d                     je 0x735154f8
735154eb: db442408                 fild dword ptr [esp + 8]
735154ef: e8fbfeffff               call 0x735153ef
735154f4: 58                       pop eax
735154f5: c20400                   ret 4
735154f8: d9c9                     fxch st(1)
735154fa: 83ec0c                   sub esp, 0xc
735154fd: db3c24                   fstp xword ptr [esp]
73515500: db442414                 fild dword ptr [esp + 0x14]
73515504: e8e6feffff               call 0x735153ef
73515509: db2c24                   fld xword ptr [esp]
7351550c: d9c9                     fxch st(1)
7351550e: 83c40c                   add esp, 0xc
73515511: 58                       pop eax
73515512: c20400                   ret 4
73515515: 50                       push eax
73515516: 8b442408                 mov eax, dword ptr [esp + 8]
7351551a: 250000807f               and eax, 0x7f800000
7351551f: 3d0000807f               cmp eax, 0x7f800000
73515524: 7433                     je 0x73515559
73515526: dfe0                     fnstsw ax
73515528: 2500380000               and eax, 0x3800
7351552d: 740d                     je 0x7351553c
7351552f: d9442408                 fld dword ptr [esp + 8]
73515533: e8cafeffff               call 0x73515402
73515538: 58                       pop eax
73515539: c20400                   ret 4
7351553c: d9c9                     fxch st(1)
7351553e: 83ec0c                   sub esp, 0xc
73515541: db3c24                   fstp xword ptr [esp]
73515544: d9442414                 fld dword ptr [esp + 0x14]
73515548: e8b5feffff               call 0x73515402
7351554d: db2c24                   fld xword ptr [esp]
73515550: d9c9                     fxch st(1)
73515552: 83c40c                   add esp, 0xc
73515555: 58                       pop eax
73515556: c20400                   ret 4
73515559: d87c2408                 fdivr dword ptr [esp + 8]
7351555d: 58                       pop eax
7351555e: c20400                   ret 4
73515561: 50                       push eax
73515562: 8b44240c                 mov eax, dword ptr [esp + 0xc]
73515566: 250000f07f               and eax, 0x7ff00000
7351556b: 3d0000f07f               cmp eax, 0x7ff00000
73515570: 7433                     je 0x735155a5
73515572: dfe0                     fnstsw ax
73515574: 2500380000               and eax, 0x3800
73515579: 740d                     je 0x73515588
7351557b: dd442408                 fld qword ptr [esp + 8]
7351557f: e87efeffff               call 0x73515402
73515584: 58                       pop eax
73515585: c20800                   ret 8
73515588: d9c9                     fxch st(1)
7351558a: 83ec0c                   sub esp, 0xc
7351558d: db3c24                   fstp xword ptr [esp]
73515590: dd442414                 fld qword ptr [esp + 0x14]
73515594: e869feffff               call 0x73515402
73515599: db2c24                   fld xword ptr [esp]
7351559c: d9c9                     fxch st(1)
7351559e: 83c40c                   add esp, 0xc
735155a1: 58                       pop eax
735155a2: c20800                   ret 8
735155a5: dc7c2408                 fdivr qword ptr [esp + 8]
735155a9: 58                       pop eax
735155aa: c20800                   ret 8
735155ad: 50                       push eax
735155ae: dfe0                     fnstsw ax
735155b0: 2500380000               and eax, 0x3800
735155b5: 740d                     je 0x735155c4
735155b7: df442408                 fild word ptr [esp + 8]
735155bb: e842feffff               call 0x73515402
735155c0: 58                       pop eax
735155c1: c20400                   ret 4
735155c4: d9c9                     fxch st(1)
735155c6: 83ec0c                   sub esp, 0xc
735155c9: db3c24                   fstp xword ptr [esp]
735155cc: df442414                 fild word ptr [esp + 0x14]
735155d0: e82dfeffff               call 0x73515402
735155d5: db2c24                   fld xword ptr [esp]
735155d8: d9c9                     fxch st(1)
735155da: 83c40c                   add esp, 0xc
735155dd: 58                       pop eax
735155de: c20400                   ret 4
735155e1: 50                       push eax
735155e2: dfe0                     fnstsw ax
735155e4: 2500380000               and eax, 0x3800
735155e9: 740d                     je 0x735155f8
735155eb: db442408                 fild dword ptr [esp + 8]
735155ef: e80efeffff               call 0x73515402
735155f4: 58                       pop eax
735155f5: c20400                   ret 4
735155f8: d9c9                     fxch st(1)
735155fa: 83ec0c                   sub esp, 0xc
735155fd: db3c24                   fstp xword ptr [esp]
73515600: db442414                 fild dword ptr [esp + 0x14]
73515604: e8f9fdffff               call 0x73515402
73515609: db2c24                   fld xword ptr [esp]
7351560c: d9c9                     fxch st(1)
7351560e: 83c40c                   add esp, 0xc
73515611: 58                       pop eax
73515612: c20400                   ret 4
