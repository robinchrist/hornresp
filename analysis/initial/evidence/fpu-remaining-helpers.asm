
_adj_fdiv_m32 export=0x73515415 IAT=0x4010b0
73515415: 50                     push eax
73515416: 8b442408               mov eax, dword ptr [esp + 8]
7351541a: 250000807f             and eax, 0x7f800000
7351541f: 3d0000807f             cmp eax, 0x7f800000
73515424: 7433                   je 0x73515459
73515426: dfe0                   fnstsw ax
73515428: 2500380000             and eax, 0x3800
7351542d: 740d                   je 0x7351543c
7351542f: d9442408               fld dword ptr [esp + 8]
73515433: e8b7ffffff             call 0x735153ef
73515438: 58                     pop eax
73515439: c20400                 ret 4

_adj_fdivr_m32 export=0x73515515 IAT=0x401244
73515515: 50                     push eax
73515516: 8b442408               mov eax, dword ptr [esp + 8]
7351551a: 250000807f             and eax, 0x7f800000
7351551f: 3d0000807f             cmp eax, 0x7f800000
73515524: 7433                   je 0x73515559
73515526: dfe0                   fnstsw ax
73515528: 2500380000             and eax, 0x3800
7351552d: 740d                   je 0x7351553c
7351552f: d9442408               fld dword ptr [esp + 8]
73515533: e8cafeffff             call 0x73515402
73515538: 58                     pop eax
73515539: c20400                 ret 4

_adj_fdivr_m64 export=0x73515561 IAT=0x4011b8
73515561: 50                     push eax
73515562: 8b44240c               mov eax, dword ptr [esp + 0xc]
73515566: 250000f07f             and eax, 0x7ff00000
7351556b: 3d0000f07f             cmp eax, 0x7ff00000
73515570: 7433                   je 0x735155a5
73515572: dfe0                   fnstsw ax
73515574: 2500380000             and eax, 0x3800
73515579: 740d                   je 0x73515588
7351557b: dd442408               fld qword ptr [esp + 8]
7351557f: e87efeffff             call 0x73515402
73515584: 58                     pop eax
73515585: c20800                 ret 8

_adj_fdiv_m16i export=0x735154ad IAT=0x4010e8
735154ad: 50                     push eax
735154ae: dfe0                   fnstsw ax
735154b0: 2500380000             and eax, 0x3800
735154b5: 740d                   je 0x735154c4
735154b7: df442408               fild word ptr [esp + 8]
735154bb: e82fffffff             call 0x735153ef
735154c0: 58                     pop eax
735154c1: c20400                 ret 4

_adj_fdiv_m32i export=0x735154e1 IAT=0x401224
735154e1: 50                     push eax
735154e2: dfe0                   fnstsw ax
735154e4: 2500380000             and eax, 0x3800
735154e9: 740d                   je 0x735154f8
735154eb: db442408               fild dword ptr [esp + 8]
735154ef: e8fbfeffff             call 0x735153ef
735154f4: 58                     pop eax
735154f5: c20400                 ret 4

_adj_fdivr_m16i export=0x735155ad IAT=0x4010f0
735155ad: 50                     push eax
735155ae: dfe0                   fnstsw ax
735155b0: 2500380000             and eax, 0x3800
735155b5: 740d                   je 0x735155c4
735155b7: df442408               fild word ptr [esp + 8]
735155bb: e842feffff             call 0x73515402
735155c0: 58                     pop eax
735155c1: c20400                 ret 4

_adj_fdivr_m32i export=0x735155e1 IAT=0x401228
735155e1: 50                     push eax
735155e2: dfe0                   fnstsw ax
735155e4: 2500380000             and eax, 0x3800
735155e9: 740d                   je 0x735155f8
735155eb: db442408               fild dword ptr [esp + 8]
735155ef: e80efeffff             call 0x73515402
735155f4: 58                     pop eax
735155f5: c20400                 ret 4

_adj_fdiv_r export=0x73514f50 IAT=0x401250
73514f50: 83ec2c                 sub esp, 0x2c
73514f53: 83e03f                 and eax, 0x3f
73514f56: ff24856e135373         jmp dword ptr [eax*4 + 0x7353136e]

_adj_fptan export=0x73515ba0 IAT=0x401010
73515ba0: d9f2                   fptan 
73515ba2: c3                     ret 

_adj_fprem export=0x73515830 IAT=0x4011b4
73515830: 52                     push edx
73515831: 83ec30                 sub esp, 0x30
73515834: db7c2418               fstp xword ptr [esp + 0x18]
73515838: db3c24                 fstp xword ptr [esp]
7351583b: 33d2                   xor edx, edx
7351583d: 8b442406               mov eax, dword ptr [esp + 6]
73515841: a90000ff7f             test eax, 0x7fff0000
73515846: 740a                   je 0x73515852
73515848: e8ddfdffff             call 0x7351562a
7351584d: 83c430                 add esp, 0x30
73515850: 5a                     pop edx
73515851: c3                     ret 

_adj_fprem1 export=0x73515ae8 IAT=0x401070
73515ae8: 52                     push edx
73515ae9: 83ec30                 sub esp, 0x30
73515aec: db7c2418               fstp xword ptr [esp + 0x18]
73515af0: db3c24                 fstp xword ptr [esp]
73515af3: ba00000000             mov edx, 0
73515af8: 8b442406               mov eax, dword ptr [esp + 6]
73515afc: a90000ff7f             test eax, 0x7fff0000
73515b01: 740a                   je 0x73515b0d
73515b03: e8dafdffff             call 0x735158e2
73515b08: 83c430                 add esp, 0x30
73515b0b: 5a                     pop edx
73515b0c: c3                     ret 
