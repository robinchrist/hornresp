
__vbaVarDup (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
735206ca: 83ec10                   sub esp, 0x10
735206cd: 56                       push esi
735206ce: 8bf2                     mov esi, edx
735206d0: 57                       push edi
735206d1: 8bf9                     mov edi, ecx
735206d3: 668b06                   mov ax, word ptr [esi]
735206d6: f6c440                   test ah, 0x40
735206d9: 0f851f6f0000             jne 0x735275fe
735206df: 25ffff0000               and eax, 0xffff
735206e4: 83f811                   cmp eax, 0x11
735206e7: 0f873f6f0000             ja 0x7352762c
735206ed: 33c9                     xor ecx, ecx
735206ef: 8a88a8285273             mov cl, byte ptr [eax + 0x735228a8]
735206f5: ff248d8c285273           jmp dword ptr [ecx*4 + 0x7352288c]
735206fc: 8b0e                     mov ecx, dword ptr [esi]
735206fe: 8b5604                   mov edx, dword ptr [esi + 4]
73520701: 8bc7                     mov eax, edi
73520703: 8908                     mov dword ptr [eax], ecx
73520705: 8b4e08                   mov ecx, dword ptr [esi + 8]
73520708: 895004                   mov dword ptr [eax + 4], edx
7352070b: 8b560c                   mov edx, dword ptr [esi + 0xc]
7352070e: 894808                   mov dword ptr [eax + 8], ecx
73520711: 89500c                   mov dword ptr [eax + 0xc], edx
73520714: 5f                       pop edi
73520715: 5e                       pop esi
73520716: 83c410                   add esp, 0x10
73520719: c3                       ret 
735275fe: 8d442408                 lea eax, [esp + 8]
73527602: 56                       push esi
73527603: 50                       push eax
73527604: e8d58bffff               call 0x735201de
73527609: 8d742408                 lea esi, [esp + 8]
7352760d: 8b442408                 mov eax, dword ptr [esp + 8]
73527611: e9c990ffff               jmp 0x735206df
73527616: 8b4608                   mov eax, dword ptr [esi + 8]
73527619: 85c0                     test eax, eax
7352761b: 0f84db90ffff             je 0x735206fc
73527621: 8b10                     mov edx, dword ptr [eax]
73527623: 50                       push eax
73527624: ff5204                   call dword ptr [edx + 4]
73527627: e9d090ffff               jmp 0x735206fc
7352762c: 8bd6                     mov edx, esi
7352762e: 8bcf                     mov ecx, edi
73527630: e8078effff               call 0x7352043c
73527635: 8bc7                     mov eax, edi
73527637: 5f                       pop edi
73527638: 5e                       pop esi
73527639: 83c410                   add esp, 0x10
7352763c: c3                       ret 

__vbaStrCat (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
734450eb: 55                       push ebp
734450ec: 8bec                     mov ebp, esp
734450ee: 8d4508                   lea eax, [ebp + 8]
734450f1: 50                       push eax
734450f2: ff7508                   push dword ptr [ebp + 8]
734450f5: ff750c                   push dword ptr [ebp + 0xc]
734450f8: ff156cfe5273             call dword ptr [0x7352fe6c]
734450fe: 85c0                     test eax, eax
73445100: 0f8c50270200             jl 0x73467856
73445106: 8b4508                   mov eax, dword ptr [ebp + 8]
73445109: 5d                       pop ebp
7344510a: c20800                   ret 8
73467856: 6a0e                     push 0xe
73467858: e8fcdafdff               call 0x73445359

__vbaR4Var (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
73508744: 55                       push ebp
73508745: 8bec                     mov ebp, esp
73508747: 8b5508                   mov edx, dword ptr [ebp + 8]
7350874a: 0fb702                   movzx eax, word ptr [edx]
7350874d: 83f811                   cmp eax, 0x11
73508750: 775e                     ja 0x735087b0
73508752: ff2481                   jmp dword ptr [ecx + eax*4]
73508794: b944885073               mov ecx, 0x73508844
73508799: eba9                     jmp 0x73508744
735087a2: 6a0d                     push 0xd
735087a4: e8b0cbf3ff               call 0x73445359
735087a9: 6a5e                     push 0x5e
735087ab: e8a9cbf3ff               call 0x73445359
735087b0: ff6120                   jmp dword ptr [ecx + 0x20]
73508b14: ff7508                   push dword ptr [ebp + 8]
73508b17: e824bcffff               call 0x73504740
73508b1c: c9                       leave 
73508b1d: c20400                   ret 4
73508b3e: d9ee                     fldz 
73508b40: ebda                     jmp 0x73508b1c
73508b42: 660fb64208               movzx ax, byte ptr [edx + 8]
73508b47: 66894208                 mov word ptr [edx + 8], ax
73508b4b: df4208                   fild word ptr [edx + 8]
73508b4e: ebcc                     jmp 0x73508b1c
73508b50: db4208                   fild dword ptr [edx + 8]
73508b53: ebc7                     jmp 0x73508b1c
73508b58: 83ec04                   sub esp, 4
73508b5b: d91c24                   fstp dword ptr [esp]
73508b5e: d90424                   fld dword ptr [esp]
73508b61: dfe0                     fnstsw ax
73508b63: a80d                     test al, 0xd
73508b65: 74b5                     je 0x73508b1c
73508b67: e915020200               jmp 0x73528d81
73508b6c: d94208                   fld dword ptr [edx + 8]
73508b6f: ebab                     jmp 0x73508b1c
73508b95: dd4208                   fld qword ptr [edx + 8]
73508b98: ebbe                     jmp 0x73508b58
73508b9a: df6a08                   fild qword ptr [edx + 8]
73508b9d: d835688d5273             fdiv dword ptr [0x73528d68]
73508ba3: ebb3                     jmp 0x73508b58
73528d81: a840                     test al, 0x40
73528d83: 7514                     jne 0x73528d99
73528d85: a804                     test al, 4
73528d87: b80b000000               mov eax, 0xb
73528d8c: 7505                     jne 0x73528d93
73528d8e: b806000000               mov eax, 6
73528d93: 50                       push eax
73528d94: e8c0c5f1ff               call 0x73445359
73528d99: b810000000               mov eax, 0x10
73528d9e: ebf3                     jmp 0x73528d93

__vbaSetSystemError (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
734f650b: 56                       push esi
734f650c: ff1560104273             call dword ptr [0x73421060]
734f6512: ff35b0fe5273             push dword ptr [0x7352feb0]
734f6518: 8bf0                     mov esi, eax
734f651a: ff15ac104273             call dword ptr [0x734210ac]
734f6520: 89b09c000000             mov dword ptr [eax + 0x9c], esi
734f6526: 5e                       pop esi
734f6527: c3                       ret 

rtcDoEvents (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
73447ba3: 56                       push esi
73447ba4: 57                       push edi
73447ba5: e833000000               call 0x73447bdd
73447baa: 8bf0                     mov esi, eax
73447bac: 33ff                     xor edi, edi
73447bae: 83feff                   cmp esi, -1
73447bb1: 0f8410ba0100             je 0x734635c7
73447bb7: 393d30035373             cmp dword ptr [0x73530330], edi
73447bbd: 0f85f8b90100             jne 0x734635bb
73447bc3: a138035373               mov eax, dword ptr [0x73530338]
73447bc8: 3bc7                     cmp eax, edi
73447bca: 0f8508ba0100             jne 0x734635d8
73447bd0: 57                       push edi
73447bd1: ff15ec114273             call dword ptr [0x734211ec]
73447bd7: 668bc6                   mov ax, si
73447bda: 5f                       pop edi
73447bdb: 5e                       pop esi
73447bdc: c3                       ret 
734635bb: e81d46feff               call 0x73447bdd
734635c0: 8bf0                     mov esi, eax
734635c2: e9e745feff               jmp 0x73447bae
734635c7: 393d30035373             cmp dword ptr [0x73530330], edi
734635cd: 0f84f045feff             je 0x73447bc3
734635d3: e9f845feff               jmp 0x73447bd0
734635d8: 50                       push eax
734635d9: ff1540124273             call dword ptr [0x73421240]
734635df: ff3538035373             push dword ptr [0x73530338]
734635e5: ff1544124273             call dword ptr [0x73421244]
734635eb: 893d38035373             mov dword ptr [0x73530338], edi
734635f1: 893d3c035373             mov dword ptr [0x7353033c], edi
734635f7: 893d40035373             mov dword ptr [0x73530340], edi
734635fd: e9ce45feff               jmp 0x73447bd0

rtcFreeFile (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
7344545d: 55                       push ebp
7344545e: 8bec                     mov ebp, esp
73445460: 51                       push ecx
73445461: 51                       push ecx
73445462: 53                       push ebx
73445463: 56                       push esi
73445464: 57                       push edi
73445465: ff35b0fe5273             push dword ptr [0x7352feb0]
7344546b: ff15ac104273             call dword ptr [0x734210ac]
73445471: 8b7018                   mov esi, dword ptr [eax + 0x18]
73445474: 8d45f8                   lea eax, [ebp - 8]
73445477: 50                       push eax
73445478: e891000000               call 0x7344550e
7344547d: 85c0                     test eax, eax
7344547f: 0f853cea0100             jne 0x73463ec1
73445485: 8b4508                   mov eax, dword ptr [ebp + 8]
73445488: 6683380a                 cmp word ptr [eax], 0xa
7344548c: 0f8535ea0100             jne 0x73463ec7
73445492: 81780804000280           cmp dword ptr [eax + 8], 0x80020004
73445499: 0f8528ea0100             jne 0x73463ec7
7344549f: 8365fc00                 and dword ptr [ebp - 4], 0
734454a3: 66837dfc00               cmp word ptr [ebp - 4], 0
734454a8: 8b5e08                   mov ebx, dword ptr [esi + 8]
734454ab: 0fbf560c                 movsx edx, word ptr [esi + 0xc]
734454af: 0f8520ea0100             jne 0x73463ed5
734454b5: 6a01                     push 1
734454b7: c74508ff000000           mov dword ptr [ebp + 8], 0xff
734454be: 5f                       pop edi
734454bf: 85db                     test ebx, ebx
734454c1: 742d                     je 0x734454f0
734454c3: 663b7d08                 cmp di, word ptr [ebp + 8]
734454c7: 0f8f19ea0100             jg 0x73463ee6
734454cd: 33f6                     xor esi, esi
734454cf: 8bcb                     mov ecx, ebx
734454d1: 85d2                     test edx, edx
734454d3: 7e17                     jle 0x734454ec
734454d5: 66837dfc00               cmp word ptr [ebp - 4], 0
734454da: 7528                     jne 0x73445504
734454dc: 8b45f8                   mov eax, dword ptr [ebp - 8]
734454df: 3b4104                   cmp eax, dword ptr [ecx + 4]
734454e2: 7420                     je 0x73445504
734454e4: 83c10c                   add ecx, 0xc
734454e7: 46                       inc esi
734454e8: 3bf2                     cmp esi, edx
734454ea: 7ce9                     jl 0x734454d5
734454ec: 3bf2                     cmp esi, edx
734454ee: 751b                     jne 0x7344550b
734454f0: 663b7d08                 cmp di, word ptr [ebp + 8]
734454f4: 0f8fece90100             jg 0x73463ee6
734454fa: 668bc7                   mov ax, di
734454fd: 5f                       pop edi
734454fe: 5e                       pop esi
734454ff: 5b                       pop ebx
73445500: c9                       leave 
73445501: c20400                   ret 4
73445504: 663b39                   cmp di, word ptr [ecx]
73445507: 75db                     jne 0x734454e4
73445509: ebe1                     jmp 0x734454ec
7344550b: 47                       inc edi
7344550c: ebb5                     jmp 0x734454c3
73463ec1: 50                       push eax
73463ec2: e89214feff               call 0x73445359
73463ec7: 50                       push eax
73463ec8: e822080a00               call 0x735046ef
73463ecd: 8945fc                   mov dword ptr [ebp - 4], eax
73463ed0: e9ce15feff               jmp 0x734454a3
73463ed5: bf00010000               mov edi, 0x100
73463eda: c7450800020000           mov dword ptr [ebp + 8], 0x200
73463ee1: e9d915feff               jmp 0x734454bf
73463ee6: 6a43                     push 0x43
73463ee8: e86c14feff               call 0x73445359

__vbaFileOpen (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
73445546: 55                       push ebp
73445547: 8bec                     mov ebp, esp
73445549: 81ec18010000             sub esp, 0x118
7344554f: 8b4508                   mov eax, dword ptr [ebp + 8]
73445552: 53                       push ebx
73445553: 8ac8                     mov cl, al
73445555: 56                       push esi
73445556: 81e1ff000000             and ecx, 0xff
7344555c: 57                       push edi
7344555d: 8bd9                     mov ebx, ecx
7344555f: 8bc8                     mov ecx, eax
73445561: 2500f00000               and eax, 0xf000
73445566: 81e1000f0000             and ecx, 0xf00
7344556c: 8945f0                   mov dword ptr [ebp - 0x10], eax
7344556f: 8d45f8                   lea eax, [ebp - 8]
73445572: 50                       push eax
73445573: 895dfc                   mov dword ptr [ebp - 4], ebx
73445576: 894df4                   mov dword ptr [ebp - 0xc], ecx
73445579: e890ffffff               call 0x7344550e
7344557e: 85c0                     test eax, eax
73445580: 0f85d5e60100             jne 0x73463c5b
73445586: 0fbf7510                 movsx esi, word ptr [ebp + 0x10]
7344558a: 6a01                     push 1
7344558c: 5f                       pop edi
7344558d: 3bf7                     cmp esi, edi
7344558f: 0f8ccce60100             jl 0x73463c61
73445595: 81fe00020000             cmp esi, 0x200
7344559b: 0f8fc0e60100             jg 0x73463c61
734455a1: ff7514                   push dword ptr [ebp + 0x14]
734455a4: 8d85e8feffff             lea eax, [ebp - 0x118]
734455aa: 50                       push eax
734455ab: e803fcffff               call 0x734451b3
734455b0: 6a00                     push 0
734455b2: 56                       push esi
734455b3: ff75f8                   push dword ptr [ebp - 8]
734455b6: e8d904ffff               call 0x73435a94
734455bb: 85c0                     test eax, eax
734455bd: 0f85a5e60100             jne 0x73463c68
734455c3: 66837d0cff               cmp word ptr [ebp + 0xc], -1
734455c8: 0f85a1e60100             jne 0x73463c6f
734455ce: 6683fb20                 cmp bx, 0x20
734455d2: 0f84a9e60100             je 0x73463c81
734455d8: 66837d0cff               cmp word ptr [ebp + 0xc], -1
734455dd: 7516                     jne 0x734455f5
734455df: 33c0                     xor eax, eax
734455e1: 6683fb04                 cmp bx, 4
734455e5: 0f95c0                   setne al
734455e8: 48                       dec eax
734455e9: 662580fe                 and ax, 0xfe80
734455ed: 0500020000               add eax, 0x200
734455f2: 89450c                   mov dword ptr [ebp + 0xc], eax
734455f5: 8d85e8feffff             lea eax, [ebp - 0x118]
734455fb: 53                       push ebx
734455fc: 50                       push eax
734455fd: e87a010000               call 0x7344577c
73445602: 85c0                     test eax, eax
73445604: 0f857fe60100             jne 0x73463c89
7344560a: 0fb745f0                 movzx eax, word ptr [ebp - 0x10]
7344560e: 834d08ff                 or dword ptr [ebp + 8], 0xffffffff
73445612: c1e80c                   shr eax, 0xc
73445615: 8b348500065373           mov esi, dword ptr [eax*4 + 0x73530600]
7344561c: 0fb7c3                   movzx eax, bx
7344561f: 894514                   mov dword ptr [ebp + 0x14], eax
73445622: 48                       dec eax
73445623: 0f8434010000             je 0x7344575d
73445629: 48                       dec eax
7344562a: 0f84bce70100             je 0x73463dec
73445630: 48                       dec eax
73445631: 48                       dec eax
73445632: 0f8461e60100             je 0x73463c99
73445638: 83e804                   sub eax, 4
7344563b: 0f854fe60100             jne 0x73463c90
73445641: 8b5df4                   mov ebx, dword ptr [ebp - 0xc]
73445644: bf80010000               mov edi, 0x180
73445649: 6685db                   test bx, bx
7344564c: 0f859fe60100             jne 0x73463cf1
73445652: 57                       push edi
73445653: 56                       push esi
73445654: 8d85e8feffff             lea eax, [ebp - 0x118]
7344565a: 6802810000               push 0x8102
7344565f: 50                       push eax
73445660: e880010000               call 0x734457e5
73445665: 83f8ff                   cmp eax, -1
73445668: 894508                   mov dword ptr [ebp + 8], eax
7344566b: 0f8490e60100             je 0x73463d01
73445671: 837d08ff                 cmp dword ptr [ebp + 8], -1
73445675: 0f84a7e60100             je 0x73463d22
7344567b: 6a02                     push 2
7344567d: 6a00                     push 0
7344567f: ff7508                   push dword ptr [ebp + 8]
73445682: e88d040000               call 0x73445b14
73445687: 83f8ff                   cmp eax, -1
7344568a: 0f84d1e60100             je 0x73463d61
73445690: 837d08ff                 cmp dword ptr [ebp + 8], -1
73445694: 0f84b4e60100             je 0x73463d4e
7344569a: 8dbde8feffff             lea edi, [ebp - 0x118]
734456a0: 83c9ff                   or ecx, 0xffffffff
734456a3: 33c0                     xor eax, eax
734456a5: 0fbf5d0c                 movsx ebx, word ptr [ebp + 0xc]
734456a9: f2ae                     repne scasb al, byte ptr es:[edi]
734456ab: f7d1                     not ecx
734456ad: 49                       dec ecx
734456ae: 8d44193c                 lea eax, [ecx + ebx + 0x3c]
734456b2: 50                       push eax
734456b3: e80ba7feff               call 0x7342fdc3
734456b8: 8bf0                     mov esi, eax
734456ba: 33ff                     xor edi, edi
734456bc: 3bf7                     cmp esi, edi
734456be: 0f8438e70100             je 0x73463dfc
734456c4: 56                       push esi
734456c5: ff7510                   push dword ptr [ebp + 0x10]
734456c8: ff75f8                   push dword ptr [ebp - 8]
734456cb: e895050000               call 0x73445c65
734456d0: 85c0                     test eax, eax
734456d2: 0f8433e70100             je 0x73463e0b
734456d8: 8b4514                   mov eax, dword ptr [ebp + 0x14]
734456db: 66837dfc04               cmp word ptr [ebp - 4], 4
734456e0: 8906                     mov dword ptr [esi], eax
734456e2: 8b4508                   mov eax, dword ptr [ebp + 8]
734456e5: 894604                   mov dword ptr [esi + 4], eax
734456e8: 897e0c                   mov dword ptr [esi + 0xc], edi
734456eb: 895e20                   mov dword ptr [esi + 0x20], ebx
734456ee: 897e24                   mov dword ptr [esi + 0x24], edi
734456f1: 897e28                   mov dword ptr [esi + 0x28], edi
734456f4: 897e2c                   mov dword ptr [esi + 0x2c], edi
734456f7: 897e08                   mov dword ptr [esi + 8], edi
734456fa: 0f8420e70100             je 0x73463e20
73445700: 66837dfc20               cmp word ptr [ebp - 4], 0x20
73445705: 0f8415e70100             je 0x73463e20
7344570b: 33c0                     xor eax, eax
7344570d: 66837dfc04               cmp word ptr [ebp - 4], 4
73445712: 894630                   mov dword ptr [esi + 0x30], eax
73445715: 897e34                   mov dword ptr [esi + 0x34], edi
73445718: c7461001000000           mov dword ptr [esi + 0x10], 1
7344571f: 897e1c                   mov dword ptr [esi + 0x1c], edi
73445722: c74618ffffff7f           mov dword ptr [esi + 0x18], 0x7fffffff
73445729: 0f84f8e60100             je 0x73463e27
7344572f: 8dbde8feffff             lea edi, [ebp - 0x118]
73445735: 83c9ff                   or ecx, 0xffffffff
73445738: 33c0                     xor eax, eax
7344573a: 8d541e38                 lea edx, [esi + ebx + 0x38]
7344573e: f2ae                     repne scasb al, byte ptr es:[edi]
73445740: f7d1                     not ecx
73445742: 2bf9                     sub edi, ecx
73445744: 8bc1                     mov eax, ecx
73445746: 8bf7                     mov esi, edi
73445748: 8bfa                     mov edi, edx
7344574a: c1e902                   shr ecx, 2
7344574d: f3a5                     rep movsd dword ptr es:[edi], dword ptr [esi]
7344574f: 8bc8                     mov ecx, eax
73445751: 83e103                   and ecx, 3
73445754: f3a4                     rep movsb byte ptr es:[edi], byte ptr [esi]
73445756: 5f                       pop edi
73445757: 5e                       pop esi
73445758: 5b                       pop ebx
73445759: c9                       leave 
7344575a: c21000                   ret 0x10
7344575d: 6880010000               push 0x180
73445762: 56                       push esi
73445763: 6800800000               push 0x8000
73445768: 8d85e8feffff             lea eax, [ebp - 0x118]
7344576e: 50                       push eax
7344576f: e871000000               call 0x734457e5
73445774: 894508                   mov dword ptr [ebp + 8], eax
73445777: e914ffffff               jmp 0x73445690
73463c5b: 50                       push eax
73463c5c: e8f816feff               call 0x73445359
73463c61: 6a34                     push 0x34
73463c63: e8f116feff               call 0x73445359
73463c68: 6a37                     push 0x37
73463c6a: e8ea16feff               call 0x73445359
73463c6f: 66837d0c00               cmp word ptr [ebp + 0xc], 0
73463c74: 0f8f5419feff             jg 0x734455ce
73463c7a: 6a05                     push 5
73463c7c: e8d816feff               call 0x73445359
73463c81: 897d0c                   mov dword ptr [ebp + 0xc], edi
73463c84: e96c19feff               jmp 0x734455f5
73463c89: 6a37                     push 0x37
73463c8b: e8c916feff               call 0x73445359
73463c90: 83e818                   sub eax, 0x18
73463c93: 0f85f719feff             jne 0x73445690
73463c99: 8b5df4                   mov ebx, dword ptr [ebp - 0xc]
73463c9c: bf80010000               mov edi, 0x180
73463ca1: 6685db                   test bx, bx
73463ca4: 740b                     je 0x73463cb1
73463ca6: 6681fb0003               cmp bx, 0x300
73463cab: 0f85cb000000             jne 0x73463d7c
73463cb1: 57                       push edi
73463cb2: 56                       push esi
73463cb3: 8d85e8feffff             lea eax, [ebp - 0x118]
73463cb9: 6802810000               push 0x8102
73463cbe: 50                       push eax
73463cbf: e8211bfeff               call 0x734457e5
73463cc4: 83f8ff                   cmp eax, -1
73463cc7: 894508                   mov dword ptr [ebp + 8], eax
73463cca: 0f85ac000000             jne 0x73463d7c
73463cd0: e8e32bfdff               call 0x734368b8
73463cd5: 83380d                   cmp dword ptr [eax], 0xd
73463cd8: 0f849e000000             je 0x73463d7c
73463cde: e85b930900               call 0x734fd03e
73463ce3: 85c0                     test eax, eax
73463ce5: 0f8491000000             je 0x73463d7c
73463ceb: 50                       push eax
73463cec: e86816feff               call 0x73445359
73463cf1: 6681fb0003               cmp bx, 0x300
73463cf6: 0f857519feff             jne 0x73445671
73463cfc: e95119feff               jmp 0x73445652
73463d01: e8b22bfdff               call 0x734368b8
73463d06: 83380d                   cmp dword ptr [eax], 0xd
73463d09: 0f846219feff             je 0x73445671
73463d0f: e82a930900               call 0x734fd03e
73463d14: 85c0                     test eax, eax
73463d16: 0f845519feff             je 0x73445671
73463d1c: 50                       push eax
73463d1d: e83716feff               call 0x73445359
73463d22: 6685db                   test bx, bx
73463d25: 7407                     je 0x73463d2e
73463d27: 6681fb0002               cmp bx, 0x200
73463d2c: 7516                     jne 0x73463d44
73463d2e: 57                       push edi
73463d2f: 56                       push esi
73463d30: 8d85e8feffff             lea eax, [ebp - 0x118]
73463d36: 6801810000               push 0x8101
73463d3b: 50                       push eax
73463d3c: e8a41afeff               call 0x734457e5
73463d41: 894508                   mov dword ptr [ebp + 8], eax
73463d44: 837d08ff                 cmp dword ptr [ebp + 8], -1
73463d48: 0f852d19feff             jne 0x7344567b
73463d4e: e8eb920900               call 0x734fd03e
73463d53: 85c0                     test eax, eax
73463d55: 0f843f19feff             je 0x7344569a
73463d5b: 50                       push eax
73463d5c: e8f815feff               call 0x73445359
73463d61: ff7508                   push dword ptr [ebp + 8]
73463d64: e8cf24feff               call 0x73446238
73463d69: e8d0920900               call 0x734fd03e
73463d6e: 85c0                     test eax, eax
73463d70: 0f841a19feff             je 0x73445690
73463d76: 50                       push eax
73463d77: e8dd15feff               call 0x73445359
73463d7c: 837d08ff                 cmp dword ptr [ebp + 8], -1
73463d80: 0f851419feff             jne 0x7344569a
73463d86: 6685db                   test bx, bx
73463d89: 7407                     je 0x73463d92
73463d8b: 6681fb0002               cmp bx, 0x200
73463d90: 7534                     jne 0x73463dc6
73463d92: 57                       push edi
73463d93: 56                       push esi
73463d94: 8d85e8feffff             lea eax, [ebp - 0x118]
73463d9a: 6801810000               push 0x8101
73463d9f: 50                       push eax
73463da0: e8401afeff               call 0x734457e5
73463da5: 83f8ff                   cmp eax, -1
73463da8: 894508                   mov dword ptr [ebp + 8], eax
73463dab: 7519                     jne 0x73463dc6
73463dad: e8062bfdff               call 0x734368b8
73463db2: 83380d                   cmp dword ptr [eax], 0xd
73463db5: 740f                     je 0x73463dc6
73463db7: e882920900               call 0x734fd03e
73463dbc: 85c0                     test eax, eax
73463dbe: 7406                     je 0x73463dc6
73463dc0: 50                       push eax
73463dc1: e89315feff               call 0x73445359
73463dc6: 837d08ff                 cmp dword ptr [ebp + 8], -1
73463dca: 0f85ca18feff             jne 0x7344569a
73463dd0: 6685db                   test bx, bx
73463dd3: 740b                     je 0x73463de0
73463dd5: 6681fb0001               cmp bx, 0x100
73463dda: 0f85b018feff             jne 0x73445690
73463de0: 57                       push edi
73463de1: 56                       push esi
73463de2: 6800810000               push 0x8100
73463de7: e97c19feff               jmp 0x73445768
73463dec: 6880010000               push 0x180
73463df1: 56                       push esi
73463df2: 6801830000               push 0x8301
73463df7: e96c19feff               jmp 0x73445768
73463dfc: ff7508                   push dword ptr [ebp + 8]
73463dff: e83424feff               call 0x73446238
73463e04: 6a07                     push 7
73463e06: e84e15feff               call 0x73445359
73463e0b: 56                       push esi
73463e0c: e8c639fdff               call 0x734377d7
73463e11: ff7508                   push dword ptr [ebp + 8]
73463e14: e81f24feff               call 0x73446238
73463e19: 6a07                     push 7
73463e1b: e83915feff               call 0x73445359
73463e20: 8bc3                     mov eax, ebx
73463e22: e9e618feff               jmp 0x7344570d
73463e27: 66837d0c02               cmp word ptr [ebp + 0xc], 2
73463e2c: 0f8efd18feff             jle 0x7344572f
73463e32: 8bc3                     mov eax, ebx
73463e34: 33d2                     xor edx, edx
73463e36: f7d8                     neg eax
73463e38: f7f3                     div ebx
73463e3a: 40                       inc eax
73463e3b: 894618                   mov dword ptr [esi + 0x18], eax
73463e3e: e9ec18feff               jmp 0x7344572f

__vbaRecDestruct (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
73500768: 8b4c2404                 mov ecx, dword ptr [esp + 4]
7350076c: 6a00                     push 0
7350076e: 68ffff0000               push 0xffff
73500773: 6a00                     push 0
73500775: ff742414                 push dword ptr [esp + 0x14]
73500779: e8f750f3ff               call 0x73435875
7350077e: 8b442408                 mov eax, dword ptr [esp + 8]
73500782: c20800                   ret 8

__vbaGetOwner4 (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
735090c7: ff742404                 push dword ptr [esp + 4]
735090cb: 6a01                     push 1
735090cd: 6a00                     push 0
735090cf: ff742414                 push dword ptr [esp + 0x14]
735090d3: 6a00                     push 0
735090d5: ff742420                 push dword ptr [esp + 0x20]
735090d9: ff742428                 push dword ptr [esp + 0x28]
735090dd: e813020000               call 0x735092f5
735090e2: c21000                   ret 0x10

__vbaFileCloseAll (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
734fcf5a: 6a00                     push 0
734fcf5c: e84c91f4ff               call 0x734460ad
734fcf61: c3                       ret 

rtcKillFiles (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
7344510d: 55                       push ebp
7344510e: 8bec                     mov ebp, esp
73445110: 81ec34020000             sub esp, 0x234
73445116: 53                       push ebx
73445117: 56                       push esi
73445118: 57                       push edi
73445119: ff35b0fe5273             push dword ptr [0x7352feb0]
7344511f: ff15ac104273             call dword ptr [0x734210ac]
73445125: 83c050                   add eax, 0x50
73445128: 668365ec00               and word ptr [ebp - 0x14], 0
7344512d: 8945fc                   mov dword ptr [ebp - 4], eax
73445130: 8d45ec                   lea eax, [ebp - 0x14]
73445133: 50                       push eax
73445134: ff7508                   push dword ptr [ebp + 8]
73445137: e84f000000               call 0x7344518b
7344513c: 8bf0                     mov esi, eax
7344513e: 66833e01                 cmp word ptr [esi], 1
73445142: 0f8416f80100             je 0x7346495e
73445148: 668b0e                   mov cx, word ptr [esi]
7344514b: 6683f908                 cmp cx, 8
7344514f: 0f8510f80100             jne 0x73464965
73445155: ff7608                   push dword ptr [esi + 8]
73445158: 8d85ccfdffff             lea eax, [ebp - 0x234]
7344515e: 50                       push eax
7344515f: e84f000000               call 0x734451b3
73445164: 8d85d4feffff             lea eax, [ebp - 0x12c]
7344516a: 50                       push eax
7344516b: 8d85ccfdffff             lea eax, [ebp - 0x234]
73445171: 50                       push eax
73445172: e809010000               call 0x73445280
73445177: 8bd8                     mov ebx, eax
73445179: 59                       pop ecx
7344517a: 83fbff                   cmp ebx, -1
7344517d: 59                       pop ecx
7344517e: 0f850bf80100             jne 0x7346498f
73445184: 6a35                     push 0x35
73445186: e8ce010000               call 0x73445359
7346495e: 6a5e                     push 0x5e
73464960: e8f409feff               call 0x73445359
73464965: 0fb7c1                   movzx eax, cx
73464968: 85c0                     test eax, eax
7346496a: 7c0a                     jl 0x73464976
7346496c: 83f80e                   cmp eax, 0xe
7346496f: 7e1a                     jle 0x7346498b
73464971: 83f811                   cmp eax, 0x11
73464974: 7415                     je 0x7346498b
73464976: f6c520                   test ch, 0x20
73464979: 7510                     jne 0x7346498b
7346497b: 6683f924                 cmp cx, 0x24
7346497f: 740a                     je 0x7346498b
73464981: 68ca010000               push 0x1ca
73464986: e8ce09feff               call 0x73445359
7346498b: 6a0d                     push 0xd
7346498d: ebf7                     jmp 0x73464986
7346498f: f685d4feffff16           test byte ptr [ebp - 0x12c], 0x16
73464996: 741f                     je 0x734649b7
73464998: 8d85d4feffff             lea eax, [ebp - 0x12c]
7346499e: 50                       push eax
7346499f: 53                       push ebx
734649a0: e845ae0a00               call 0x7350f7ea
734649a5: 59                       pop ecx
734649a6: 85c0                     test eax, eax
734649a8: 59                       pop ecx
734649a9: 74e4                     je 0x7346498f
734649ab: 53                       push ebx
734649ac: e85ba5feff               call 0x7344ef0c
734649b1: 59                       pop ecx
734649b2: e9cd07feff               jmp 0x73445184
734649b7: 8d85ccfdffff             lea eax, [ebp - 0x234]
734649bd: 6a5c                     push 0x5c
734649bf: 50                       push eax
734649c0: e8d839feff               call 0x7344839d
734649c5: 59                       pop ecx
734649c6: 8bf0                     mov esi, eax
734649c8: 59                       pop ecx
734649c9: 46                       inc esi
734649ca: 8bfe                     mov edi, esi
734649cc: 83c9ff                   or ecx, 0xffffffff
734649cf: 33c0                     xor eax, eax
734649d1: 897508                   mov dword ptr [ebp + 8], esi
734649d4: f2ae                     repne scasb al, byte ptr es:[edi]
734649d6: f7d1                     not ecx
734649d8: 49                       dec ecx
734649d9: 7511                     jne 0x734649ec
734649db: 53                       push ebx
734649dc: e82ba5feff               call 0x7344ef0c
734649e1: 59                       pop ecx
734649e2: 6a35                     push 0x35
734649e4: e87009feff               call 0x73445359
734649e9: 8b7508                   mov esi, dword ptr [ebp + 8]
734649ec: f685d4feffff16           test byte ptr [ebp - 0x12c], 0x16
734649f3: 0f8595000000             jne 0x73464a8e
734649f9: 8dbde8feffff             lea edi, [ebp - 0x118]
734649ff: 83c9ff                   or ecx, 0xffffffff
73464a02: 33c0                     xor eax, eax
73464a04: f2ae                     repne scasb al, byte ptr es:[edi]
73464a06: f7d1                     not ecx
73464a08: 49                       dec ecx
73464a09: 8d85d0feffff             lea eax, [ebp - 0x130]
73464a0f: 03ce                     add ecx, esi
73464a11: 3bc8                     cmp ecx, eax
73464a13: 760e                     jbe 0x73464a23
73464a15: 53                       push ebx
73464a16: e8f1a4feff               call 0x7344ef0c
73464a1b: 59                       pop ecx
73464a1c: 6a35                     push 0x35
73464a1e: e83609feff               call 0x73445359
73464a23: 8dbde8feffff             lea edi, [ebp - 0x118]
73464a29: 83c9ff                   or ecx, 0xffffffff
73464a2c: 33c0                     xor eax, eax
73464a2e: 6a07                     push 7
73464a30: f2ae                     repne scasb al, byte ptr es:[edi]
73464a32: f7d1                     not ecx
73464a34: 2bf9                     sub edi, ecx
73464a36: 8bc1                     mov eax, ecx
73464a38: 8bf7                     mov esi, edi
73464a3a: 8b7d08                   mov edi, dword ptr [ebp + 8]
73464a3d: c1e902                   shr ecx, 2
73464a40: f3a5                     rep movsd dword ptr es:[edi], dword ptr [esi]
73464a42: 8bc8                     mov ecx, eax
73464a44: 8d85ccfdffff             lea eax, [ebp - 0x234]
73464a4a: 83e103                   and ecx, 3
73464a4d: 50                       push eax
73464a4e: f3a4                     rep movsb byte ptr es:[edi], byte ptr [esi]
73464a50: e8270dfeff               call 0x7344577c
73464a55: 85c0                     test eax, eax
73464a57: 740e                     je 0x73464a67
73464a59: 53                       push ebx
73464a5a: e8ada4feff               call 0x7344ef0c
73464a5f: 59                       pop ecx
73464a60: 6a37                     push 0x37
73464a62: e8f208feff               call 0x73445359
73464a67: 8d85ccfdffff             lea eax, [ebp - 0x234]
73464a6d: 50                       push eax
73464a6e: e8cfb20a00               call 0x7350fd42
73464a73: 85c0                     test eax, eax
73464a75: 59                       pop ecx
73464a76: 7416                     je 0x73464a8e
73464a78: 53                       push ebx
73464a79: e88ea4feff               call 0x7344ef0c
73464a7e: 59                       pop ecx
73464a7f: e8ba850900               call 0x734fd03e
73464a84: 85c0                     test eax, eax
73464a86: 7406                     je 0x73464a8e
73464a88: 50                       push eax
73464a89: e8cb08feff               call 0x73445359
73464a8e: 8d85d4feffff             lea eax, [ebp - 0x12c]
73464a94: 50                       push eax
73464a95: 53                       push ebx
73464a96: e84fad0a00               call 0x7350f7ea
73464a9b: 59                       pop ecx
73464a9c: 85c0                     test eax, eax
73464a9e: 59                       pop ecx
73464a9f: 0f8444ffffff             je 0x734649e9
73464aa5: 53                       push ebx
73464aa6: e861a4feff               call 0x7344ef0c
73464aab: 59                       pop ecx
73464aac: 8b4dfc                   mov ecx, dword ptr [ebp - 4]
73464aaf: e8eab50b00               call 0x7352009e
73464ab4: 5f                       pop edi
73464ab5: 5e                       pop esi
73464ab6: 5b                       pop ebx
73464ab7: c9                       leave 
73464ab8: c20400                   ret 4

__vbaLsetFixstr (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
7350ac2e: 55                       push ebp
7350ac2f: 8bec                     mov ebp, esp
7350ac31: 8b5508                   mov edx, dword ptr [ebp + 8]
7350ac34: 53                       push ebx
7350ac35: 56                       push esi
7350ac36: 81faffff0000             cmp edx, 0xffff
7350ac3c: 57                       push edi
7350ac3d: 0f858e000000             jne 0x7350acd1
7350ac43: 8b750c                   mov esi, dword ptr [ebp + 0xc]
7350ac46: 668b06                   mov ax, word ptr [esi]
7350ac49: f6c440                   test ah, 0x40
7350ac4c: 746f                     je 0x7350acbd
7350ac4e: 663d0840                 cmp ax, 0x4008
7350ac52: 7407                     je 0x7350ac5b
7350ac54: 6a0d                     push 0xd
7350ac56: e8fea6f3ff               call 0x73445359
7350ac5b: 8b4608                   mov eax, dword ptr [esi + 8]
7350ac5e: 8b38                     mov edi, dword ptr [eax]
7350ac60: 897d0c                   mov dword ptr [ebp + 0xc], edi
7350ac63: 33d2                     xor edx, edx
7350ac65: 33c0                     xor eax, eax
7350ac67: 3bd0                     cmp edx, eax
7350ac69: 7506                     jne 0x7350ac71
7350ac6b: 3bf8                     cmp edi, eax
7350ac6d: 7567                     jne 0x7350acd6
7350ac6f: 33d2                     xor edx, edx
7350ac71: 3905d0fe5273             cmp dword ptr [0x7352fed0], eax
7350ac77: 8b7510                   mov esi, dword ptr [ebp + 0x10]
7350ac7a: 7470                     je 0x7350acec
7350ac7c: 3bf0                     cmp esi, eax
7350ac7e: 7405                     je 0x7350ac85
7350ac80: 8b46fc                   mov eax, dword ptr [esi - 4]
7350ac83: d1e8                     shr eax, 1
7350ac85: 3bd0                     cmp edx, eax
7350ac87: 7354                     jae 0x7350acdd
7350ac89: 8bc2                     mov eax, edx
7350ac8b: 8d0c00                   lea ecx, [eax + eax]
7350ac8e: 2bd0                     sub edx, eax
7350ac90: 894d10                   mov dword ptr [ebp + 0x10], ecx
7350ac93: 8bd9                     mov ebx, ecx
7350ac95: c1e902                   shr ecx, 2
7350ac98: f3a5                     rep movsd dword ptr es:[edi], dword ptr [esi]
7350ac9a: 8bcb                     mov ecx, ebx
7350ac9c: 8bc3                     mov eax, ebx
7350ac9e: 83e103                   and ecx, 3
7350aca1: 52                       push edx
7350aca2: f3a4                     rep movsb byte ptr es:[edi], byte ptr [esi]
7350aca4: 8b7d0c                   mov edi, dword ptr [ebp + 0xc]
7350aca7: 6a20                     push 0x20
7350aca9: 03c7                     add eax, edi
7350acab: 50                       push eax
7350acac: e8a5bdffff               call 0x73506a56
7350acb1: 83c40c                   add esp, 0xc
7350acb4: 8bc7                     mov eax, edi
7350acb6: 5f                       pop edi
7350acb7: 5e                       pop esi
7350acb8: 5b                       pop ebx
7350acb9: 5d                       pop ebp
7350acba: c20c00                   ret 0xc
7350acbd: 663d0800                 cmp ax, 8
7350acc1: 7409                     je 0x7350accc
7350acc3: 6a08                     push 8
7350acc5: 56                       push esi
7350acc6: 56                       push esi
7350acc7: e8d5acffff               call 0x735059a1
7350accc: 8b7e08                   mov edi, dword ptr [esi + 8]
7350accf: eb8f                     jmp 0x7350ac60
7350acd1: 8b7d0c                   mov edi, dword ptr [ebp + 0xc]
7350acd4: eb8f                     jmp 0x7350ac65
7350acd6: 8b57fc                   mov edx, dword ptr [edi - 4]
7350acd9: d1ea                     shr edx, 1
7350acdb: eb94                     jmp 0x7350ac71
7350acdd: 85f6                     test esi, esi
7350acdf: 7504                     jne 0x7350ace5
7350ace1: 33c0                     xor eax, eax
7350ace3: eba6                     jmp 0x7350ac8b
7350ace5: 8b46fc                   mov eax, dword ptr [esi - 4]
7350ace8: d1e8                     shr eax, 1
7350acea: eb9f                     jmp 0x7350ac8b
7350acec: 3bf0                     cmp esi, eax
7350acee: 8bde                     mov ebx, esi
7350acf0: 8bcf                     mov ecx, edi
7350acf2: 752f                     jne 0x7350ad23
7350acf4: 33c0                     xor eax, eax
7350acf6: 3bd0                     cmp edx, eax
7350acf8: 7330                     jae 0x7350ad2a
7350acfa: 8bc2                     mov eax, edx
7350acfc: 8d7447fe                 lea esi, [edi + eax*2 - 2]
7350ad00: 3bfe                     cmp edi, esi
7350ad02: 7712                     ja 0x7350ad16
7350ad04: 668b03                   mov ax, word ptr [ebx]
7350ad07: 43                       inc ebx
7350ad08: 43                       inc ebx
7350ad09: 668901                   mov word ptr [ecx], ax
7350ad0c: 3bce                     cmp ecx, esi
7350ad0e: 41                       inc ecx
7350ad0f: 7328                     jae 0x7350ad39
7350ad11: 41                       inc ecx
7350ad12: 3bce                     cmp ecx, esi
7350ad14: 76ee                     jbe 0x7350ad04
7350ad16: 8d0457                   lea eax, [edi + edx*2]
7350ad19: 2bc1                     sub eax, ecx
7350ad1b: d1f8                     sar eax, 1
7350ad1d: 50                       push eax
7350ad1e: 6a20                     push 0x20
7350ad20: 51                       push ecx
7350ad21: eb89                     jmp 0x7350acac
7350ad23: 8b46fc                   mov eax, dword ptr [esi - 4]
7350ad26: d1e8                     shr eax, 1
7350ad28: ebcc                     jmp 0x7350acf6
7350ad2a: 85f6                     test esi, esi
7350ad2c: 7504                     jne 0x7350ad32
7350ad2e: 33c0                     xor eax, eax
7350ad30: ebca                     jmp 0x7350acfc
7350ad32: 8b46fc                   mov eax, dword ptr [esi - 4]
7350ad35: d1e8                     shr eax, 1
7350ad37: ebc3                     jmp 0x7350acfc
7350ad39: 41                       inc ecx
7350ad3a: ebda                     jmp 0x7350ad16

__vbaPutOwner4 (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
735090e5: ff742404                 push dword ptr [esp + 4]
735090e9: 33c0                     xor eax, eax
735090eb: 50                       push eax
735090ec: 50                       push eax
735090ed: ff742414                 push dword ptr [esp + 0x14]
735090f1: 50                       push eax
735090f2: ff742420                 push dword ptr [esp + 0x20]
735090f6: ff742428                 push dword ptr [esp + 0x28]
735090fa: e8f6010000               call 0x735092f5
735090ff: c21000                   ret 0x10

rtcTrimVar (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
7350abcd: 55                       push ebp
7350abce: 8bec                     mov ebp, esp
7350abd0: 83ec10                   sub esp, 0x10
7350abd3: 56                       push esi
7350abd4: 57                       push edi
7350abd5: ff35b0fe5273             push dword ptr [0x7352feb0]
7350abdb: ff15ac104273             call dword ptr [0x734210ac]
7350abe1: 8d7050                   lea esi, [eax + 0x50]
7350abe4: 56                       push esi
7350abe5: ff750c                   push dword ptr [ebp + 0xc]
7350abe8: e84a9bf3ff               call 0x73444737
7350abed: 83f8ff                   cmp eax, -1
7350abf0: 7434                     je 0x7350ac26
7350abf2: 50                       push eax
7350abf3: e84698f3ff               call 0x7344443e
7350abf8: 66833e08                 cmp word ptr [esi], 8
7350abfc: 8945f8                   mov dword ptr [ebp - 8], eax
7350abff: 66c745f00800             mov word ptr [ebp - 0x10], 8
7350ac05: 750d                     jne 0x7350ac14
7350ac07: ff7608                   push dword ptr [esi + 8]
7350ac0a: ff15e0194273             call dword ptr [0x734219e0]
7350ac10: 66832600                 and word ptr [esi], 0
7350ac14: 8b4508                   mov eax, dword ptr [ebp + 8]
7350ac17: 8d75f0                   lea esi, [ebp - 0x10]
7350ac1a: 8bf8                     mov edi, eax
7350ac1c: a5                       movsd dword ptr es:[edi], dword ptr [esi]
7350ac1d: a5                       movsd dword ptr es:[edi], dword ptr [esi]
7350ac1e: a5                       movsd dword ptr es:[edi], dword ptr [esi]
7350ac1f: a5                       movsd dword ptr es:[edi], dword ptr [esi]
7350ac20: 5f                       pop edi
7350ac21: 5e                       pop esi
7350ac22: c9                       leave 
7350ac23: c20800                   ret 8
7350ac26: 66c745f00100             mov word ptr [ebp - 0x10], 1
7350ac2c: ebe6                     jmp 0x7350ac14

__vbaFpI2 (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
73528d81: a840                     test al, 0x40
73528d83: 7514                     jne 0x73528d99
73528d85: a804                     test al, 4
73528d87: b80b000000               mov eax, 0xb
73528d8c: 7505                     jne 0x73528d93
73528d8e: b806000000               mov eax, 6
73528d93: 50                       push eax
73528d94: e8c0c5f1ff               call 0x73445359
73528d99: b810000000               mov eax, 0x10
73528d9e: ebf3                     jmp 0x73528d93
73528dc5: d9fc                     frndint 
73528dc7: 83ec0c                   sub esp, 0xc
73528dca: df1424                   fist word ptr [esp]
73528dcd: df7c2404                 fistp qword ptr [esp + 4]
73528dd1: dfe0                     fnstsw ax
73528dd3: a80d                     test al, 0xd
73528dd5: 75aa                     jne 0x73528d81
73528dd7: 58                       pop eax
73528dd8: 83c408                   add esp, 8
73528ddb: c3                       ret 

rtcRound (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
73502ffd: 55                       push ebp
73502ffe: 8bec                     mov ebp, esp
73503000: 83ec10                   sub esp, 0x10
73503003: 8b450c                   mov eax, dword ptr [ebp + 0xc]
73503006: 56                       push esi
73503007: 57                       push edi
73503008: f6400140                 test byte ptr [eax + 1], 0x40
7350300c: 740d                     je 0x7350301b
7350300e: 50                       push eax
7350300f: 8d45f0                   lea eax, [ebp - 0x10]
73503012: 50                       push eax
73503013: e8c6d10100               call 0x735201de
73503018: 8d45f0                   lea eax, [ebp - 0x10]
7350301b: 8d4df0                   lea ecx, [ebp - 0x10]
7350301e: 51                       push ecx
7350301f: ff7510                   push dword ptr [ebp + 0x10]
73503022: 50                       push eax
73503023: ff155cfe5273             call dword ptr [0x7352fe5c]
73503029: 85c0                     test eax, eax
7350302b: 7d08                     jge 0x73503035
7350302d: 6a00                     push 0
7350302f: 50                       push eax
73503030: e89ea2f3ff               call 0x7343d2d3
73503035: 8b4508                   mov eax, dword ptr [ebp + 8]
73503038: 8d75f0                   lea esi, [ebp - 0x10]
7350303b: 8bf8                     mov edi, eax
7350303d: a5                       movsd dword ptr es:[edi], dword ptr [esi]
7350303e: a5                       movsd dword ptr es:[edi], dword ptr [esi]
7350303f: a5                       movsd dword ptr es:[edi], dword ptr [esi]
73503040: a5                       movsd dword ptr es:[edi], dword ptr [esi]
73503041: 5f                       pop edi
73503042: 5e                       pop esi
73503043: c9                       leave 
73503044: c20c00                   ret 0xc

rtcRgb (normal returns; calls are not traversed; internal error dispatch 0x73445359 is terminal)
73501bf1: 53                       push ebx
73501bf2: 8b5c240c                 mov ebx, dword ptr [esp + 0xc]
73501bf6: 56                       push esi
73501bf7: 8b74240c                 mov esi, dword ptr [esp + 0xc]
73501bfb: 57                       push edi
73501bfc: 8b7c2418                 mov edi, dword ptr [esp + 0x18]
73501c00: 8bc7                     mov eax, edi
73501c02: 0bc3                     or eax, ebx
73501c04: 0bc6                     or eax, esi
73501c06: f6c480                   test ah, 0x80
73501c09: 7407                     je 0x73501c12
73501c0b: 6a05                     push 5
73501c0d: e84737f4ff               call 0x73445359
73501c12: b900ff0000               mov ecx, 0xff00
73501c17: b8ff000000               mov eax, 0xff
73501c1c: 6685f1                   test cx, si
73501c1f: 7402                     je 0x73501c23
73501c21: 8bf0                     mov esi, eax
73501c23: 6685d9                   test cx, bx
73501c26: 7402                     je 0x73501c2a
73501c28: 8bd8                     mov ebx, eax
73501c2a: 6685f9                   test cx, di
73501c2d: 7402                     je 0x73501c31
73501c2f: 8bf8                     mov edi, eax
73501c31: 0fbfc7                   movsx eax, di
73501c34: 0fbfcb                   movsx ecx, bx
73501c37: c1e008                   shl eax, 8
73501c3a: 03c1                     add eax, ecx
73501c3c: 5f                       pop edi
73501c3d: 0fbfce                   movsx ecx, si
73501c40: c1e008                   shl eax, 8
73501c43: 5e                       pop esi
73501c44: 03c1                     add eax, ecx
73501c46: 5b                       pop ebx
73501c47: c20c00                   ret 0xc

Internal error dispatch (no return)
73445359: 56                       push esi
7344535a: 57                       push edi
7344535b: ff35b0fe5273             push dword ptr [0x7352feb0]
73445361: ff15ac104273             call dword ptr [0x734210ac]
73445367: 8bf8                     mov edi, eax
73445369: 8b74240c                 mov esi, dword ptr [esp + 0xc]
7344536d: 81fe689c0000             cmp esi, 0x9c68
73445373: 741e                     je 0x73445393
73445375: 8bc6                     mov eax, esi
73445377: 83c778                   add edi, 0x78
7344537a: 81ce00000a80             or esi, 0x800a0000
73445380: 57                       push edi
73445381: f7d8                     neg eax
73445383: 1bc0                     sbb eax, eax
73445385: 23c6                     and eax, esi
73445387: 50                       push eax
73445388: e82e000000               call 0x734453bb
7344538d: 57                       push edi
7344538e: e8ecf6ffff               call 0x73444a7f
73445393: 57                       push edi
73445394: e877f1feff               call 0x73434510
73445399: 85c0                     test eax, eax
7344539b: 74d8                     je 0x73445375
7344539d: f6402804                 test byte ptr [eax + 0x28], 4
734453a1: 7504                     jne 0x734453a7
734453a3: 804f7602                 or byte ptr [edi + 0x76], 2
734453a7: 85c0                     test eax, eax
734453a9: 74ca                     je 0x73445375
734453ab: 50                       push eax
734453ac: e86d8b0000               call 0x7344df1e
734453b1: 50                       push eax
734453b2: 6a13                     push 0x13
734453b4: e88900ffff               call 0x73435442
734453b9: ebba                     jmp 0x73445375
