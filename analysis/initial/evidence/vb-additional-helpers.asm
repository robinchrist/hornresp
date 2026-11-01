
__vbaR4ErrVar export=0x73508786 IAT=0x4011b0
73508786: b98c885073             mov ecx, 0x7350888c
7350878b: ebb7                   jmp 0x73508744

0x73508744 export=0x73508744 IAT=0x0
73508744: 55                     push ebp
73508745: 8bec                   mov ebp, esp
73508747: 8b5508                 mov edx, dword ptr [ebp + 8]
7350874a: 0fb702                 movzx eax, word ptr [edx]
7350874d: 83f811                 cmp eax, 0x11
73508750: 775e                   ja 0x735087b0
73508752: ff2481                 jmp dword ptr [ecx + eax*4]

0x73508b3e export=0x73508b3e IAT=0x0
73508b3e: d9ee                   fldz 
73508b40: ebda                   jmp 0x73508b1c

0x735087a9 export=0x735087a9 IAT=0x0
735087a9: 6a5e                   push 0x5e
735087ab: e8a9cbf3ff             call 0x73445359
735087b0: ff6120                 jmp dword ptr [ecx + 0x20]

0x73508b4b export=0x73508b4b IAT=0x0
73508b4b: df4208                 fild word ptr [edx + 8]
73508b4e: ebcc                   jmp 0x73508b1c

0x73508b55 export=0x73508b55 IAT=0x0
73508b55: db4208                 fild dword ptr [edx + 8]
73508b58: 83ec04                 sub esp, 4
73508b5b: d91c24                 fstp dword ptr [esp]
73508b5e: d90424                 fld dword ptr [esp]
73508b61: dfe0                   fnstsw ax
73508b63: a80d                   test al, 0xd
73508b65: 74b5                   je 0x73508b1c
73508b67: e915020200             jmp 0x73528d81

0x73508b6c export=0x73508b6c IAT=0x0
73508b6c: d94208                 fld dword ptr [edx + 8]
73508b6f: ebab                   jmp 0x73508b1c

0x73508b95 export=0x73508b95 IAT=0x0
73508b95: dd4208                 fld qword ptr [edx + 8]
73508b98: ebbe                   jmp 0x73508b58

0x73508b9a export=0x73508b9a IAT=0x0
73508b9a: df6a08                 fild qword ptr [edx + 8]
73508b9d: d835688d5273           fdiv dword ptr [0x73528d68]
73508ba3: ebb3                   jmp 0x73508b58

0x73508b14 export=0x73508b14 IAT=0x0
73508b14: ff7508                 push dword ptr [ebp + 8]
73508b17: e824bcffff             call 0x73504740
73508b1c: c9                     leave 
73508b1d: c20400                 ret 4

0x73508b2a export=0x73508b2a IAT=0x0
73508b2a: ff7508                 push dword ptr [ebp + 8]
73508b2d: e829beffff             call 0x7350495b
73508b32: ebe8                   jmp 0x73508b1c

0x735087a2 export=0x735087a2 IAT=0x0
735087a2: 6a0d                   push 0xd
735087a4: e8b0cbf3ff             call 0x73445359
735087a9: 6a5e                   push 0x5e
735087ab: e8a9cbf3ff             call 0x73445359
735087b0: ff6120                 jmp dword ptr [ecx + 0x20]

0x73508b42 export=0x73508b42 IAT=0x0
73508b42: 660fb64208             movzx ax, byte ptr [edx + 8]
73508b47: 66894208               mov word ptr [edx + 8], ax
73508b4b: df4208                 fild word ptr [edx + 8]
73508b4e: ebcc                   jmp 0x73508b1c

__vbaFPInt export=0x7350ccf0 IAT=0x4012d4
7350ccf0: 9b                     wait 
7350ccf1: dfe0                   fnstsw ax
7350ccf3: d92d708d5273           fldcw word ptr [0x73528d70]
7350ccf9: d9fc                   frndint 
7350ccfb: d92d20ea5173           fldcw word ptr [0x7351ea20]
7350cd01: c3                     ret 

__vbaFpI4 export=0x73528ddc IAT=0x401288
73528ddc: d9fc                   frndint 
73528dde: 83ec0c                 sub esp, 0xc
73528de1: db1424                 fist dword ptr [esp]
73528de4: df7c2404               fistp qword ptr [esp + 4]
73528de8: dfe0                   fnstsw ax
73528dea: a80d                   test al, 0xd
73528dec: 7593                   jne 0x73528d81
73528dee: 58                     pop eax
73528def: 83c408                 add esp, 8
73528df2: c3                     ret 

rtcVarFromFormatVar export=0x7351753b IAT=0x401090
7351753b: 55                     push ebp
7351753c: 8bec                   mov ebp, esp
7351753e: 83ec10                 sub esp, 0x10
73517541: 56                     push esi
73517542: 57                     push edi
73517543: ff7518                 push dword ptr [ebp + 0x18]
73517546: ff7514                 push dword ptr [ebp + 0x14]
73517549: ff7510                 push dword ptr [ebp + 0x10]
7351754c: ff750c                 push dword ptr [ebp + 0xc]
7351754f: e804ffffff             call 0x73517458
73517554: 8945f8                 mov dword ptr [ebp - 8], eax
73517557: 8b4508                 mov eax, dword ptr [ebp + 8]
7351755a: 8d75f0                 lea esi, [ebp - 0x10]
7351755d: 8bf8                   mov edi, eax
7351755f: 66c745f00800           mov word ptr [ebp - 0x10], 8
73517565: a5                     movsd dword ptr es:[edi], dword ptr [esi]
73517566: a5                     movsd dword ptr es:[edi], dword ptr [esi]
73517567: a5                     movsd dword ptr es:[edi], dword ptr [esi]
73517568: a5                     movsd dword ptr es:[edi], dword ptr [esi]
73517569: 5f                     pop edi
7351756a: 5e                     pop esi
7351756b: c9                     leave 
7351756c: c21400                 ret 0x14

rtcMsgBox export=0x73502096 IAT=0x4010dc
73502096: 55                     push ebp
73502097: 8bec                   mov ebp, esp
73502099: 83ec4c                 sub esp, 0x4c
7350209c: 8b4d14                 mov ecx, dword ptr [ebp + 0x14]
7350209f: 53                     push ebx
735020a0: 56                     push esi
735020a1: 57                     push edi
735020a2: 6683390a               cmp word ptr [ecx], 0xa
735020a6: b804000280             mov eax, 0x80020004
735020ab: 0f85fc000000           jne 0x735021ad
735020b1: 394108                 cmp dword ptr [ecx + 8], eax
735020b4: 0f85f3000000           jne 0x735021ad
735020ba: 834dfcff               or dword ptr [ebp - 4], 0xffffffff
735020be: 33f6                   xor esi, esi
735020c0: 8b4d18                 mov ecx, dword ptr [ebp + 0x18]
735020c3: 6683390a               cmp word ptr [ecx], 0xa
735020c7: 0f85ea000000           jne 0x735021b7
735020cd: 394108                 cmp dword ptr [ecx + 8], eax
735020d0: 0f85e1000000           jne 0x735021b7
735020d6: 834df8ff               or dword ptr [ebp - 8], 0xffffffff
735020da: 8b7d10                 mov edi, dword ptr [ebp + 0x10]
735020dd: 66833f0a               cmp word ptr [edi], 0xa
735020e1: 0f85d8000000           jne 0x735021bf
735020e7: 394708                 cmp dword ptr [edi + 8], eax
735020ea: 0f85cf000000           jne 0x735021bf
735020f0: 834df4ff               or dword ptr [ebp - 0xc], 0xffffffff
735020f4: ff7508                 push dword ptr [ebp + 8]
735020f7: 8d45d4                 lea eax, [ebp - 0x2c]
735020fa: 8975f0                 mov dword ptr [ebp - 0x10], esi
735020fd: 50                     push eax
735020fe: e8a5040000             call 0x735025a8
73502103: 8bd8                   mov ebx, eax
73502105: 8b45dc                 mov eax, dword ptr [ebp - 0x24]
73502108: 8945e8                 mov dword ptr [ebp - 0x18], eax
7350210b: 8b450c                 mov eax, dword ptr [ebp + 0xc]
7350210e: 83e00f                 and eax, 0xf
73502111: 895de4                 mov dword ptr [ebp - 0x1c], ebx
73502114: 3c05                   cmp al, 5
73502116: 7f1c                   jg 0x73502134
73502118: 8b450c                 mov eax, dword ptr [ebp + 0xc]
7350211b: 25f0000000             and eax, 0xf0
73502120: 83f840                 cmp eax, 0x40
73502123: 7f0f                   jg 0x73502134
73502125: 8b450c                 mov eax, dword ptr [ebp + 0xc]
73502128: 25000f0000             and eax, 0xf00
7350212d: 3d00030000             cmp eax, 0x300
73502132: 7e03                   jle 0x73502137
73502134: 89750c                 mov dword ptr [ebp + 0xc], esi
73502137: 663975f4               cmp word ptr [ebp - 0xc], si
7350213b: 8b35e0194273           mov esi, dword ptr [0x734219e0]
73502141: 0f8480000000           je 0x735021c7
73502147: 83651000               and dword ptr [ebp + 0x10], 0
7350214b: 83650800               and dword ptr [ebp + 8], 0
7350214f: 33c0                   xor eax, eax
73502151: 663945fc               cmp word ptr [ebp - 4], ax
73502155: 0f84a7000000           je 0x73502202
7350215b: 663945f8               cmp word ptr [ebp - 8], ax
7350215f: 0f8497000000           je 0x735021fc
73502165: 8945ec                 mov dword ptr [ebp - 0x14], eax
73502168: 33ff                   xor edi, edi
7350216a: 8b55e8                 mov edx, dword ptr [ebp - 0x18]
7350216d: 85d2                   test edx, edx
7350216f: 7503                   jne 0x73502174
73502171: 8d55f0                 lea edx, [ebp - 0x10]
73502174: 8b4d08                 mov ecx, dword ptr [ebp + 8]
73502177: 85c9                   test ecx, ecx
73502179: 7509                   jne 0x73502184
7350217b: 66394df4               cmp word ptr [ebp - 0xc], cx
7350217f: 7503                   jne 0x73502184
73502181: 8d4df0                 lea ecx, [ebp - 0x10]
73502184: 6a01                   push 1
73502186: 50                     push eax
73502187: 57                     push edi
73502188: ff750c                 push dword ptr [ebp + 0xc]
7350218b: 51                     push ecx
7350218c: 52                     push edx
7350218d: e88dbdf9ff             call 0x7349df1f
73502192: ff75e4                 push dword ptr [ebp - 0x1c]
73502195: 8bf8                   mov edi, eax
73502197: ffd6                   call esi
73502199: ff7510                 push dword ptr [ebp + 0x10]
7350219c: ffd6                   call esi
7350219e: ff75ec                 push dword ptr [ebp - 0x14]
735021a1: ffd6                   call esi
735021a3: 0fbfc7                 movsx eax, di
735021a6: 5f                     pop edi
735021a7: 5e                     pop esi
735021a8: 5b                     pop ebx
735021a9: c9                     leave 
735021aa: c21400                 ret 0x14

__vbaErase export=0x7350106e IAT=0x401118
7350106e: ff742404               push dword ptr [esp + 4]
73501072: ff74240c               push dword ptr [esp + 0xc]
73501076: e899ffffff             call 0x73501014
7350107b: 85c0                   test eax, eax
7350107d: 7406                   je 0x73501085
7350107f: 50                     push eax
73501080: e8d442f4ff             call 0x73445359
73501085: c20800                 ret 8

_adj_fpatan export=0x73515b9d IAT=0x401174
73515b9d: d9f3                   fpatan 
73515b9f: c3                     ret 

_adj_fdiv_m64 export=0x73515461 IAT=0x40104c
73515461: 50                     push eax
73515462: 8b44240c               mov eax, dword ptr [esp + 0xc]
73515466: 250000f07f             and eax, 0x7ff00000
7351546b: 3d0000f07f             cmp eax, 0x7ff00000
73515470: 7433                   je 0x735154a5
73515472: dfe0                   fnstsw ax
73515474: 2500380000             and eax, 0x3800
73515479: 740d                   je 0x73515488
7351547b: dd442408               fld qword ptr [esp + 8]
7351547f: e86bffffff             call 0x735153ef
73515484: 58                     pop eax
73515485: c20800                 ret 8
