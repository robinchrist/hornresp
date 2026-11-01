
__vbaObjSet export=0x73443fa7 IAT=0x4010e4
73443fa7: 56                     push esi
73443fa8: 8b742408               mov esi, dword ptr [esp + 8]
73443fac: 6a01                   push 1
73443fae: 56                     push esi
73443faf: ff742414               push dword ptr [esp + 0x14]
73443fb3: e8bcbf0d00             call 0x7351ff74
73443fb8: 8b06                   mov eax, dword ptr [esi]
73443fba: 5e                     pop esi
73443fbb: c20800                 ret 8

__vbaHresultCheckObj export=0x734448a5 IAT=0x4010a0
734448a5: ff35b0fe5273           push dword ptr [0x7352feb0]
734448ab: ff15ac104273           call dword ptr [0x734210ac]
734448b1: f6407602               test byte ptr [eax + 0x76], 2
734448b5: 0f85ae1a0200           jne 0x73466369
734448bb: 8b442404               mov eax, dword ptr [esp + 4]
734448bf: 85c0                   test eax, eax
734448c1: 0f8db61a0200           jge 0x7346637d
734448c7: 3d689c0a80             cmp eax, 0x800a9c68
734448cc: 0f84a11a0200           je 0x73466373
734448d2: ff742410               push dword ptr [esp + 0x10]
734448d6: ff742410               push dword ptr [esp + 0x10]
734448da: ff742410               push dword ptr [esp + 0x10]
734448de: 50                     push eax
734448df: e805000000             call 0x734448e9
734448e4: e9941a0200             jmp 0x7346637d

__vbaFreeObj export=0x73444d9b IAT=0x4012e8
73444d9b: 56                     push esi
73444d9c: 8bf1                   mov esi, ecx
73444d9e: 8b06                   mov eax, dword ptr [esi]
73444da0: 85c0                   test eax, eax
73444da2: 7409                   je 0x73444dad
73444da4: 8b08                   mov ecx, dword ptr [eax]
73444da6: 50                     push eax
73444da7: ff5108                 call dword ptr [ecx + 8]
73444daa: 832600                 and dword ptr [esi], 0
73444dad: 5e                     pop esi
73444dae: c3                     ret 

__vbaFreeStr export=0x734444c2 IAT=0x4012ec
734444c2: 56                     push esi
734444c3: 8bf1                   mov esi, ecx
734444c5: 8b06                   mov eax, dword ptr [esi]
734444c7: 85c0                   test eax, eax
734444c9: 740a                   je 0x734444d5
734444cb: 50                     push eax
734444cc: ff15e0194273           call dword ptr [0x734219e0]
734444d2: 832600                 and dword ptr [esi], 0
734444d5: 5e                     pop esi
734444d6: c3                     ret 

__vbaFreeObjList export=0x7344638d IAT=0x401060
7344638d: 53                     push ebx
7344638e: 56                     push esi
7344638f: 8b742410               mov esi, dword ptr [esp + 0x10]
73446393: 57                     push edi
73446394: 8d7c2418               lea edi, [esp + 0x18]
73446398: 33db                   xor ebx, ebx
7344639a: eb0c                   jmp 0x734463a8

__vbaFreeStrList export=0x73444574 IAT=0x401238
73444574: 53                     push ebx
73444575: 56                     push esi
73444576: 8b742410               mov esi, dword ptr [esp + 0x10]
7344457a: 57                     push edi
7344457b: 8d7c2418               lea edi, [esp + 0x18]
7344457f: 33db                   xor ebx, ebx
73444581: 8b06                   mov eax, dword ptr [esi]
73444583: 85c0                   test eax, eax
73444585: 740a                   je 0x73444591
73444587: 50                     push eax
73444588: ff15e0194273           call dword ptr [0x734219e0]
7344458e: 832600                 and dword ptr [esi], 0
73444591: 43                     inc ebx
73444592: 3b5c2410               cmp ebx, dword ptr [esp + 0x10]
73444596: 7307                   jae 0x7344459f
73444598: 8b37                   mov esi, dword ptr [edi]
7344459a: 83c704                 add edi, 4
7344459d: ebe2                   jmp 0x73444581

__vbaStrCmp export=0x734444d7 IAT=0x401144
734444d7: ff742408               push dword ptr [esp + 8]
734444db: ff742408               push dword ptr [esp + 8]
734444df: 6a00                   push 0
734444e1: e803000000             call 0x734444e9
734444e6: c20800                 ret 8

__vbaStrVarMove export=0x734450d1 IAT=0x401038
734450d1: 56                     push esi
734450d2: 8b742408               mov esi, dword ptr [esp + 8]
734450d6: 66833e08               cmp word ptr [esi], 8
734450da: 0f85591e0200           jne 0x73466f39
734450e0: 66832600               and word ptr [esi], 0
734450e4: 8b4608                 mov eax, dword ptr [esi + 8]
734450e7: 5e                     pop esi
734450e8: c20400                 ret 4

__vbaStrVarVal export=0x73505b6e IAT=0x4011e8
73505b6e: 8b442408               mov eax, dword ptr [esp + 8]
73505b72: 66833808               cmp word ptr [eax], 8
73505b76: 750d                   jne 0x73505b85
73505b78: 8b4c2404               mov ecx, dword ptr [esp + 4]
73505b7c: 8b4008                 mov eax, dword ptr [eax + 8]
73505b7f: 832100                 and dword ptr [ecx], 0
73505b82: c20800                 ret 8

__vbaStrCopy export=0x734441ba IAT=0x40122c
734441ba: 56                     push esi
734441bb: 57                     push edi
734441bc: 85d2                   test edx, edx
734441be: 8bf9                   mov edi, ecx
734441c0: 0f849e360200           je 0x73467864
734441c6: ff72fc                 push dword ptr [edx - 4]
734441c9: 52                     push edx
734441ca: ff15ec194273           call dword ptr [0x734219ec]
734441d0: 8bf0                   mov esi, eax
734441d2: 85f6                   test esi, esi
734441d4: 0f8483360200           je 0x7346785d
734441da: 8b07                   mov eax, dword ptr [edi]
734441dc: 85c0                   test eax, eax
734441de: 7507                   jne 0x734441e7
734441e0: 8937                   mov dword ptr [edi], esi
734441e2: 8bc6                   mov eax, esi
734441e4: 5f                     pop edi
734441e5: 5e                     pop esi
734441e6: c3                     ret 

__vbaStrMove export=0x73444422 IAT=0x4012a8
73444422: 56                     push esi
73444423: 8bf1                   mov esi, ecx
73444425: 57                     push edi
73444426: 8bfa                   mov edi, edx
73444428: 8b06                   mov eax, dword ptr [esi]
7344442a: 85c0                   test eax, eax
7344442c: 7507                   jne 0x73444435
7344442e: 893e                   mov dword ptr [esi], edi
73444430: 8bc7                   mov eax, edi
73444432: 5f                     pop edi
73444433: 5e                     pop esi
73444434: c3                     ret 

__vbaVarCat export=0x7350a2bd IAT=0x4011f0
7350a2bd: 55                     push ebp
7350a2be: 8bec                   mov ebp, esp
7350a2c0: 83ec20                 sub esp, 0x20
7350a2c3: 53                     push ebx
7350a2c4: 56                     push esi
7350a2c5: 57                     push edi
7350a2c6: e890e4f3ff             call 0x7344875b
7350a2cb: 83f801                 cmp eax, 1
7350a2ce: bbffbfffff             mov ebx, 0xffffbfff
7350a2d3: 0f85d2000000           jne 0x7350a3ab
7350a2d9: 8b750c                 mov esi, dword ptr [ebp + 0xc]
7350a2dc: 0fb706                 movzx eax, word ptr [esi]
7350a2df: 23c3                   and eax, ebx
7350a2e1: 83f807                 cmp eax, 7
7350a2e4: 751d                   jne 0x7350a303
7350a2e6: 668365f000             and word ptr [ebp - 0x10], 0
7350a2eb: 6a08                   push 8
7350a2ed: 6a08                   push 8
7350a2ef: e8d563f2ff             call 0x734306c9
7350a2f4: 50                     push eax
7350a2f5: 8d45f0                 lea eax, [ebp - 0x10]
7350a2f8: 56                     push esi
7350a2f9: 50                     push eax
7350a2fa: ff15441a4273           call dword ptr [0x73421a44]
7350a300: 8d75f0                 lea esi, [ebp - 0x10]
7350a303: 8b7d10                 mov edi, dword ptr [ebp + 0x10]
7350a306: 0fb707                 movzx eax, word ptr [edi]
7350a309: 23c3                   and eax, ebx
7350a30b: 83f807                 cmp eax, 7
7350a30e: 751d                   jne 0x7350a32d
7350a310: 668365e000             and word ptr [ebp - 0x20], 0
7350a315: 6a08                   push 8
7350a317: 6a08                   push 8
7350a319: e8ab63f2ff             call 0x734306c9
7350a31e: 50                     push eax
7350a31f: 8d45e0                 lea eax, [ebp - 0x20]
7350a322: 57                     push edi
7350a323: 50                     push eax
7350a324: ff15441a4273           call dword ptr [0x73421a44]
7350a32a: 8d7de0                 lea edi, [ebp - 0x20]
7350a32d: 0fb706                 movzx eax, word ptr [esi]
7350a330: 23c3                   and eax, ebx
7350a332: 83f80b                 cmp eax, 0xb
7350a335: 7514                   jne 0x7350a34b
7350a337: 668365f000             and word ptr [ebp - 0x10], 0
7350a33c: 6a08                   push 8
7350a33e: 8d45f0                 lea eax, [ebp - 0x10]
7350a341: 56                     push esi
7350a342: 50                     push eax
7350a343: e859b6ffff             call 0x735059a1
7350a348: 8d75f0                 lea esi, [ebp - 0x10]
7350a34b: 0fb707                 movzx eax, word ptr [edi]
7350a34e: 23c3                   and eax, ebx
7350a350: 83f80b                 cmp eax, 0xb
7350a353: 7514                   jne 0x7350a369
7350a355: 668365e000             and word ptr [ebp - 0x20], 0
7350a35a: 6a08                   push 8
7350a35c: 8d45e0                 lea eax, [ebp - 0x20]
7350a35f: 57                     push edi
7350a360: 50                     push eax
7350a361: e83bb6ffff             call 0x735059a1
7350a366: 8d7de0                 lea edi, [ebp - 0x20]
7350a369: ff7508                 push dword ptr [ebp + 8]
7350a36c: 56                     push esi
7350a36d: 57                     push edi
7350a36e: ff151cfe5273           call dword ptr [0x7352fe1c]
7350a374: 8b1dcc194273           mov ebx, dword ptr [0x734219cc]
7350a37a: 894510                 mov dword ptr [ebp + 0x10], eax
7350a37d: 8d45f0                 lea eax, [ebp - 0x10]
7350a380: 3bf0                   cmp esi, eax
7350a382: 7503                   jne 0x7350a387
7350a384: 56                     push esi
7350a385: ffd3                   call ebx
7350a387: 8d45e0                 lea eax, [ebp - 0x20]
7350a38a: 3bf8                   cmp edi, eax
7350a38c: 7503                   jne 0x7350a391
7350a38e: 57                     push edi
7350a38f: ffd3                   call ebx
7350a391: 837d1000               cmp dword ptr [ebp + 0x10], 0
7350a395: 7d0a                   jge 0x7350a3a1
7350a397: 6a00                   push 0
7350a399: ff7510                 push dword ptr [ebp + 0x10]
7350a39c: e8322ff3ff             call 0x7343d2d3
7350a3a1: 8b4508                 mov eax, dword ptr [ebp + 8]
7350a3a4: 5f                     pop edi
7350a3a5: 5e                     pop esi
7350a3a6: 5b                     pop ebx
7350a3a7: c9                     leave 
7350a3a8: c20c00                 ret 0xc

__vbaVarOr export=0x7352ab42 IAT=0x40116c
7352ab42: ff742404               push dword ptr [esp + 4]
7352ab46: ff74240c               push dword ptr [esp + 0xc]
7352ab4a: ff742414               push dword ptr [esp + 0x14]
7352ab4e: ff1538fe5273           call dword ptr [0x7352fe38]
7352ab54: 85c0                   test eax, eax
7352ab56: 7d0c                   jge 0x7352ab64
7352ab58: 50                     push eax
7352ab59: e8999ef1ff             call 0x734449f7
7352ab5e: 50                     push eax
7352ab5f: e8f5a7f1ff             call 0x73445359
7352ab64: 8b442404               mov eax, dword ptr [esp + 4]
7352ab68: c20c00                 ret 0xc

__vbaI2Var export=0x73508763 IAT=0x4011f8
73508763: b9f4895073             mov ecx, 0x735089f4
73508768: ebda                   jmp 0x73508744
