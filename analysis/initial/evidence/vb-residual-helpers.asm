
__vbaVarDup export=0x735206ca IAT=0x401278
735206ca: 83ec10                 sub esp, 0x10
735206cd: 56                     push esi
735206ce: 8bf2                   mov esi, edx
735206d0: 57                     push edi
735206d1: 8bf9                   mov edi, ecx
735206d3: 668b06                 mov ax, word ptr [esi]
735206d6: f6c440                 test ah, 0x40
735206d9: 0f851f6f0000           jne 0x735275fe
735206df: 25ffff0000             and eax, 0xffff
735206e4: 83f811                 cmp eax, 0x11
735206e7: 0f873f6f0000           ja 0x7352762c
735206ed: 33c9                   xor ecx, ecx
735206ef: 8a88a8285273           mov cl, byte ptr [eax + 0x735228a8]
735206f5: ff248d8c285273         jmp dword ptr [ecx*4 + 0x7352288c]

__vbaStrCat export=0x734450eb IAT=0x401084
734450eb: 55                     push ebp
734450ec: 8bec                   mov ebp, esp
734450ee: 8d4508                 lea eax, [ebp + 8]
734450f1: 50                     push eax
734450f2: ff7508                 push dword ptr [ebp + 8]
734450f5: ff750c                 push dword ptr [ebp + 0xc]
734450f8: ff156cfe5273           call dword ptr [0x7352fe6c]
734450fe: 85c0                   test eax, eax
73445100: 0f8c50270200           jl 0x73467856
73445106: 8b4508                 mov eax, dword ptr [ebp + 8]
73445109: 5d                     pop ebp
7344510a: c20800                 ret 8

__vbaR4Var export=0x73508794 IAT=0x401178
73508794: b944885073             mov ecx, 0x73508844
73508799: eba9                   jmp 0x73508744

__vbaSetSystemError export=0x734f650b IAT=0x401094
734f650b: 56                     push esi
734f650c: ff1560104273           call dword ptr [0x73421060]
734f6512: ff35b0fe5273           push dword ptr [0x7352feb0]
734f6518: 8bf0                   mov esi, eax
734f651a: ff15ac104273           call dword ptr [0x734210ac]
734f6520: 89b09c000000           mov dword ptr [eax + 0x9c], esi
734f6526: 5e                     pop esi
734f6527: c3                     ret 

rtcDoEvents export=0x73447ba3 IAT=0x4010f8
73447ba3: 56                     push esi
73447ba4: 57                     push edi
73447ba5: e833000000             call 0x73447bdd
73447baa: 8bf0                   mov esi, eax
73447bac: 33ff                   xor edi, edi
73447bae: 83feff                 cmp esi, -1
73447bb1: 0f8410ba0100           je 0x734635c7
73447bb7: 393d30035373           cmp dword ptr [0x73530330], edi
73447bbd: 0f85f8b90100           jne 0x734635bb
73447bc3: a138035373             mov eax, dword ptr [0x73530338]
73447bc8: 3bc7                   cmp eax, edi
73447bca: 0f8508ba0100           jne 0x734635d8
73447bd0: 57                     push edi
73447bd1: ff15ec114273           call dword ptr [0x734211ec]
73447bd7: 668bc6                 mov ax, si
73447bda: 5f                     pop edi
73447bdb: 5e                     pop esi
73447bdc: c3                     ret 

rtcFreeFile export=0x7344545d IAT=0x40120c
7344545d: 55                     push ebp
7344545e: 8bec                   mov ebp, esp
73445460: 51                     push ecx
73445461: 51                     push ecx
73445462: 53                     push ebx
73445463: 56                     push esi
73445464: 57                     push edi
73445465: ff35b0fe5273           push dword ptr [0x7352feb0]
7344546b: ff15ac104273           call dword ptr [0x734210ac]
73445471: 8b7018                 mov esi, dword ptr [eax + 0x18]
73445474: 8d45f8                 lea eax, [ebp - 8]
73445477: 50                     push eax
73445478: e891000000             call 0x7344550e
7344547d: 85c0                   test eax, eax
7344547f: 0f853cea0100           jne 0x73463ec1
73445485: 8b4508                 mov eax, dword ptr [ebp + 8]
73445488: 6683380a               cmp word ptr [eax], 0xa
7344548c: 0f8535ea0100           jne 0x73463ec7
73445492: 81780804000280         cmp dword ptr [eax + 8], 0x80020004
73445499: 0f8528ea0100           jne 0x73463ec7
7344549f: 8365fc00               and dword ptr [ebp - 4], 0
734454a3: 66837dfc00             cmp word ptr [ebp - 4], 0
734454a8: 8b5e08                 mov ebx, dword ptr [esi + 8]
734454ab: 0fbf560c               movsx edx, word ptr [esi + 0xc]
734454af: 0f8520ea0100           jne 0x73463ed5
734454b5: 6a01                   push 1
734454b7: c74508ff000000         mov dword ptr [ebp + 8], 0xff
734454be: 5f                     pop edi
734454bf: 85db                   test ebx, ebx
734454c1: 742d                   je 0x734454f0
734454c3: 663b7d08               cmp di, word ptr [ebp + 8]
734454c7: 0f8f19ea0100           jg 0x73463ee6
734454cd: 33f6                   xor esi, esi
734454cf: 8bcb                   mov ecx, ebx
734454d1: 85d2                   test edx, edx
734454d3: 7e17                   jle 0x734454ec
734454d5: 66837dfc00             cmp word ptr [ebp - 4], 0
734454da: 7528                   jne 0x73445504
734454dc: 8b45f8                 mov eax, dword ptr [ebp - 8]
734454df: 3b4104                 cmp eax, dword ptr [ecx + 4]
734454e2: 7420                   je 0x73445504
734454e4: 83c10c                 add ecx, 0xc
734454e7: 46                     inc esi
734454e8: 3bf2                   cmp esi, edx
734454ea: 7ce9                   jl 0x734454d5
734454ec: 3bf2                   cmp esi, edx
734454ee: 751b                   jne 0x7344550b
734454f0: 663b7d08               cmp di, word ptr [ebp + 8]
734454f4: 0f8fece90100           jg 0x73463ee6
734454fa: 668bc7                 mov ax, di
734454fd: 5f                     pop edi
734454fe: 5e                     pop esi
734454ff: 5b                     pop ebx
73445500: c9                     leave 
73445501: c20400                 ret 4

__vbaFileOpen export=0x73445546 IAT=0x401204
73445546: 55                     push ebp
73445547: 8bec                   mov ebp, esp
73445549: 81ec18010000           sub esp, 0x118
7344554f: 8b4508                 mov eax, dword ptr [ebp + 8]
73445552: 53                     push ebx
73445553: 8ac8                   mov cl, al
73445555: 56                     push esi
73445556: 81e1ff000000           and ecx, 0xff
7344555c: 57                     push edi
7344555d: 8bd9                   mov ebx, ecx
7344555f: 8bc8                   mov ecx, eax
73445561: 2500f00000             and eax, 0xf000
73445566: 81e1000f0000           and ecx, 0xf00
7344556c: 8945f0                 mov dword ptr [ebp - 0x10], eax
7344556f: 8d45f8                 lea eax, [ebp - 8]
73445572: 50                     push eax
73445573: 895dfc                 mov dword ptr [ebp - 4], ebx
73445576: 894df4                 mov dword ptr [ebp - 0xc], ecx
73445579: e890ffffff             call 0x7344550e
7344557e: 85c0                   test eax, eax
73445580: 0f85d5e60100           jne 0x73463c5b
73445586: 0fbf7510               movsx esi, word ptr [ebp + 0x10]
7344558a: 6a01                   push 1
7344558c: 5f                     pop edi
7344558d: 3bf7                   cmp esi, edi
7344558f: 0f8ccce60100           jl 0x73463c61
73445595: 81fe00020000           cmp esi, 0x200
7344559b: 0f8fc0e60100           jg 0x73463c61
734455a1: ff7514                 push dword ptr [ebp + 0x14]
734455a4: 8d85e8feffff           lea eax, [ebp - 0x118]
734455aa: 50                     push eax
734455ab: e803fcffff             call 0x734451b3
734455b0: 6a00                   push 0
734455b2: 56                     push esi
734455b3: ff75f8                 push dword ptr [ebp - 8]
734455b6: e8d904ffff             call 0x73435a94
734455bb: 85c0                   test eax, eax
734455bd: 0f85a5e60100           jne 0x73463c68
734455c3: 66837d0cff             cmp word ptr [ebp + 0xc], -1
734455c8: 0f85a1e60100           jne 0x73463c6f
734455ce: 6683fb20               cmp bx, 0x20
734455d2: 0f84a9e60100           je 0x73463c81
734455d8: 66837d0cff             cmp word ptr [ebp + 0xc], -1
734455dd: 7516                   jne 0x734455f5
734455df: 33c0                   xor eax, eax
734455e1: 6683fb04               cmp bx, 4
734455e5: 0f95c0                 setne al
734455e8: 48                     dec eax
734455e9: 662580fe               and ax, 0xfe80
734455ed: 0500020000             add eax, 0x200
734455f2: 89450c                 mov dword ptr [ebp + 0xc], eax
734455f5: 8d85e8feffff           lea eax, [ebp - 0x118]
734455fb: 53                     push ebx
734455fc: 50                     push eax
734455fd: e87a010000             call 0x7344577c
73445602: 85c0                   test eax, eax
73445604: 0f857fe60100           jne 0x73463c89
7344560a: 0fb745f0               movzx eax, word ptr [ebp - 0x10]
7344560e: 834d08ff               or dword ptr [ebp + 8], 0xffffffff
73445612: c1e80c                 shr eax, 0xc
73445615: 8b348500065373         mov esi, dword ptr [eax*4 + 0x73530600]
7344561c: 0fb7c3                 movzx eax, bx
7344561f: 894514                 mov dword ptr [ebp + 0x14], eax
73445622: 48                     dec eax
73445623: 0f8434010000           je 0x7344575d
73445629: 48                     dec eax
7344562a: 0f84bce70100           je 0x73463dec
73445630: 48                     dec eax
73445631: 48                     dec eax
73445632: 0f8461e60100           je 0x73463c99
73445638: 83e804                 sub eax, 4
7344563b: 0f854fe60100           jne 0x73463c90
73445641: 8b5df4                 mov ebx, dword ptr [ebp - 0xc]
73445644: bf80010000             mov edi, 0x180
73445649: 6685db                 test bx, bx
7344564c: 0f859fe60100           jne 0x73463cf1
73445652: 57                     push edi
73445653: 56                     push esi
73445654: 8d85e8feffff           lea eax, [ebp - 0x118]
7344565a: 6802810000             push 0x8102
7344565f: 50                     push eax
73445660: e880010000             call 0x734457e5
73445665: 83f8ff                 cmp eax, -1
73445668: 894508                 mov dword ptr [ebp + 8], eax
7344566b: 0f8490e60100           je 0x73463d01
73445671: 837d08ff               cmp dword ptr [ebp + 8], -1
73445675: 0f84a7e60100           je 0x73463d22
7344567b: 6a02                   push 2
7344567d: 6a00                   push 0
7344567f: ff7508                 push dword ptr [ebp + 8]

__vbaRecDestruct export=0x73500768 IAT=0x401098
73500768: 8b4c2404               mov ecx, dword ptr [esp + 4]
7350076c: 6a00                   push 0
7350076e: 68ffff0000             push 0xffff
73500773: 6a00                   push 0
73500775: ff742414               push dword ptr [esp + 0x14]
73500779: e8f750f3ff             call 0x73435875
7350077e: 8b442408               mov eax, dword ptr [esp + 8]
73500782: c20800                 ret 8

__vbaGetOwner4 export=0x735090c7 IAT=0x4011ec
735090c7: ff742404               push dword ptr [esp + 4]
735090cb: 6a01                   push 1
735090cd: 6a00                   push 0
735090cf: ff742414               push dword ptr [esp + 0x14]
735090d3: 6a00                   push 0
735090d5: ff742420               push dword ptr [esp + 0x20]
735090d9: ff742428               push dword ptr [esp + 0x28]
735090dd: e813020000             call 0x735092f5
735090e2: c21000                 ret 0x10

__vbaFileCloseAll export=0x734fcf5a IAT=0x4010d8
734fcf5a: 6a00                   push 0
734fcf5c: e84c91f4ff             call 0x734460ad
734fcf61: c3                     ret 

rtcKillFiles export=0x7344510d IAT=0x401140
7344510d: 55                     push ebp
7344510e: 8bec                   mov ebp, esp
73445110: 81ec34020000           sub esp, 0x234
73445116: 53                     push ebx
73445117: 56                     push esi
73445118: 57                     push edi
73445119: ff35b0fe5273           push dword ptr [0x7352feb0]
7344511f: ff15ac104273           call dword ptr [0x734210ac]
73445125: 83c050                 add eax, 0x50
73445128: 668365ec00             and word ptr [ebp - 0x14], 0
7344512d: 8945fc                 mov dword ptr [ebp - 4], eax
73445130: 8d45ec                 lea eax, [ebp - 0x14]
73445133: 50                     push eax
73445134: ff7508                 push dword ptr [ebp + 8]
73445137: e84f000000             call 0x7344518b
7344513c: 8bf0                   mov esi, eax
7344513e: 66833e01               cmp word ptr [esi], 1
73445142: 0f8416f80100           je 0x7346495e
73445148: 668b0e                 mov cx, word ptr [esi]
7344514b: 6683f908               cmp cx, 8
7344514f: 0f8510f80100           jne 0x73464965
73445155: ff7608                 push dword ptr [esi + 8]
73445158: 8d85ccfdffff           lea eax, [ebp - 0x234]
7344515e: 50                     push eax
7344515f: e84f000000             call 0x734451b3
73445164: 8d85d4feffff           lea eax, [ebp - 0x12c]
7344516a: 50                     push eax
7344516b: 8d85ccfdffff           lea eax, [ebp - 0x234]
73445171: 50                     push eax
73445172: e809010000             call 0x73445280
73445177: 8bd8                   mov ebx, eax
73445179: 59                     pop ecx
7344517a: 83fbff                 cmp ebx, -1
7344517d: 59                     pop ecx
7344517e: 0f850bf80100           jne 0x7346498f
73445184: 6a35                   push 0x35
73445186: e8ce010000             call 0x73445359
7344518b: 56                     push esi
7344518c: 8b742408               mov esi, dword ptr [esp + 8]
73445190: 57                     push edi
73445191: f6460140               test byte ptr [esi + 1], 0x40
73445195: 740b                   je 0x734451a2
73445197: 56                     push esi
73445198: 8b742414               mov esi, dword ptr [esp + 0x14]
7344519c: 56                     push esi
7344519d: e83cb00d00             call 0x735201de
734451a2: 66833e09               cmp word ptr [esi], 9
734451a6: 0f84661d0200           je 0x73466f12
734451ac: 8bc6                   mov eax, esi
734451ae: 5f                     pop edi
734451af: 5e                     pop esi
734451b0: c20800                 ret 8

__vbaLsetFixstr export=0x7350ac2e IAT=0x40108c
7350ac2e: 55                     push ebp
7350ac2f: 8bec                   mov ebp, esp
7350ac31: 8b5508                 mov edx, dword ptr [ebp + 8]
7350ac34: 53                     push ebx
7350ac35: 56                     push esi
7350ac36: 81faffff0000           cmp edx, 0xffff
7350ac3c: 57                     push edi
7350ac3d: 0f858e000000           jne 0x7350acd1
7350ac43: 8b750c                 mov esi, dword ptr [ebp + 0xc]
7350ac46: 668b06                 mov ax, word ptr [esi]
7350ac49: f6c440                 test ah, 0x40
7350ac4c: 746f                   je 0x7350acbd
7350ac4e: 663d0840               cmp ax, 0x4008
7350ac52: 7407                   je 0x7350ac5b
7350ac54: 6a0d                   push 0xd
7350ac56: e8fea6f3ff             call 0x73445359
7350ac5b: 8b4608                 mov eax, dword ptr [esi + 8]
7350ac5e: 8b38                   mov edi, dword ptr [eax]
7350ac60: 897d0c                 mov dword ptr [ebp + 0xc], edi
7350ac63: 33d2                   xor edx, edx
7350ac65: 33c0                   xor eax, eax
7350ac67: 3bd0                   cmp edx, eax
7350ac69: 7506                   jne 0x7350ac71
7350ac6b: 3bf8                   cmp edi, eax
7350ac6d: 7567                   jne 0x7350acd6
7350ac6f: 33d2                   xor edx, edx
7350ac71: 3905d0fe5273           cmp dword ptr [0x7352fed0], eax
7350ac77: 8b7510                 mov esi, dword ptr [ebp + 0x10]
7350ac7a: 7470                   je 0x7350acec
7350ac7c: 3bf0                   cmp esi, eax
7350ac7e: 7405                   je 0x7350ac85
7350ac80: 8b46fc                 mov eax, dword ptr [esi - 4]
7350ac83: d1e8                   shr eax, 1
7350ac85: 3bd0                   cmp edx, eax
7350ac87: 7354                   jae 0x7350acdd
7350ac89: 8bc2                   mov eax, edx
7350ac8b: 8d0c00                 lea ecx, [eax + eax]
7350ac8e: 2bd0                   sub edx, eax
7350ac90: 894d10                 mov dword ptr [ebp + 0x10], ecx
7350ac93: 8bd9                   mov ebx, ecx
7350ac95: c1e902                 shr ecx, 2
7350ac98: f3a5                   rep movsd dword ptr es:[edi], dword ptr [esi]
7350ac9a: 8bcb                   mov ecx, ebx
7350ac9c: 8bc3                   mov eax, ebx
7350ac9e: 83e103                 and ecx, 3
7350aca1: 52                     push edx
7350aca2: f3a4                   rep movsb byte ptr es:[edi], byte ptr [esi]
7350aca4: 8b7d0c                 mov edi, dword ptr [ebp + 0xc]
7350aca7: 6a20                   push 0x20
7350aca9: 03c7                   add eax, edi
7350acab: 50                     push eax
7350acac: e8a5bdffff             call 0x73506a56
7350acb1: 83c40c                 add esp, 0xc
7350acb4: 8bc7                   mov eax, edi
7350acb6: 5f                     pop edi
7350acb7: 5e                     pop esi
7350acb8: 5b                     pop ebx
7350acb9: 5d                     pop ebp
7350acba: c20c00                 ret 0xc

__vbaPutOwner4 export=0x735090e5 IAT=0x401158
735090e5: ff742404               push dword ptr [esp + 4]
735090e9: 33c0                   xor eax, eax
735090eb: 50                     push eax
735090ec: 50                     push eax
735090ed: ff742414               push dword ptr [esp + 0x14]
735090f1: 50                     push eax
735090f2: ff742420               push dword ptr [esp + 0x20]
735090f6: ff742428               push dword ptr [esp + 0x28]
735090fa: e8f6010000             call 0x735092f5
735090ff: c21000                 ret 0x10

rtcTrimVar export=0x7350abcd IAT=0x401104
7350abcd: 55                     push ebp
7350abce: 8bec                   mov ebp, esp
7350abd0: 83ec10                 sub esp, 0x10
7350abd3: 56                     push esi
7350abd4: 57                     push edi
7350abd5: ff35b0fe5273           push dword ptr [0x7352feb0]
7350abdb: ff15ac104273           call dword ptr [0x734210ac]
7350abe1: 8d7050                 lea esi, [eax + 0x50]
7350abe4: 56                     push esi
7350abe5: ff750c                 push dword ptr [ebp + 0xc]
7350abe8: e84a9bf3ff             call 0x73444737
7350abed: 83f8ff                 cmp eax, -1
7350abf0: 7434                   je 0x7350ac26
7350abf2: 50                     push eax
7350abf3: e84698f3ff             call 0x7344443e
7350abf8: 66833e08               cmp word ptr [esi], 8
7350abfc: 8945f8                 mov dword ptr [ebp - 8], eax
7350abff: 66c745f00800           mov word ptr [ebp - 0x10], 8
7350ac05: 750d                   jne 0x7350ac14
7350ac07: ff7608                 push dword ptr [esi + 8]
7350ac0a: ff15e0194273           call dword ptr [0x734219e0]
7350ac10: 66832600               and word ptr [esi], 0
7350ac14: 8b4508                 mov eax, dword ptr [ebp + 8]
7350ac17: 8d75f0                 lea esi, [ebp - 0x10]
7350ac1a: 8bf8                   mov edi, eax
7350ac1c: a5                     movsd dword ptr es:[edi], dword ptr [esi]
7350ac1d: a5                     movsd dword ptr es:[edi], dword ptr [esi]
7350ac1e: a5                     movsd dword ptr es:[edi], dword ptr [esi]
7350ac1f: a5                     movsd dword ptr es:[edi], dword ptr [esi]
7350ac20: 5f                     pop edi
7350ac21: 5e                     pop esi
7350ac22: c9                     leave 
7350ac23: c20800                 ret 8

__vbaFpI2 export=0x73528dc5 IAT=0x401280
73528dc5: d9fc                   frndint 
73528dc7: 83ec0c                 sub esp, 0xc
73528dca: df1424                 fist word ptr [esp]
73528dcd: df7c2404               fistp qword ptr [esp + 4]
73528dd1: dfe0                   fnstsw ax
73528dd3: a80d                   test al, 0xd
73528dd5: 75aa                   jne 0x73528d81
73528dd7: 58                     pop eax
73528dd8: 83c408                 add esp, 8
73528ddb: c3                     ret 

rtcRound export=0x73502ffd IAT=0x4011c8
73502ffd: 55                     push ebp
73502ffe: 8bec                   mov ebp, esp
73503000: 83ec10                 sub esp, 0x10
73503003: 8b450c                 mov eax, dword ptr [ebp + 0xc]
73503006: 56                     push esi
73503007: 57                     push edi
73503008: f6400140               test byte ptr [eax + 1], 0x40
7350300c: 740d                   je 0x7350301b
7350300e: 50                     push eax
7350300f: 8d45f0                 lea eax, [ebp - 0x10]
73503012: 50                     push eax
73503013: e8c6d10100             call 0x735201de
73503018: 8d45f0                 lea eax, [ebp - 0x10]
7350301b: 8d4df0                 lea ecx, [ebp - 0x10]
7350301e: 51                     push ecx
7350301f: ff7510                 push dword ptr [ebp + 0x10]
73503022: 50                     push eax
73503023: ff155cfe5273           call dword ptr [0x7352fe5c]
73503029: 85c0                   test eax, eax
7350302b: 7d08                   jge 0x73503035
7350302d: 6a00                   push 0
7350302f: 50                     push eax
73503030: e89ea2f3ff             call 0x7343d2d3
73503035: 8b4508                 mov eax, dword ptr [ebp + 8]
73503038: 8d75f0                 lea esi, [ebp - 0x10]
7350303b: 8bf8                   mov edi, eax
7350303d: a5                     movsd dword ptr es:[edi], dword ptr [esi]
7350303e: a5                     movsd dword ptr es:[edi], dword ptr [esi]
7350303f: a5                     movsd dword ptr es:[edi], dword ptr [esi]
73503040: a5                     movsd dword ptr es:[edi], dword ptr [esi]
73503041: 5f                     pop edi
73503042: 5e                     pop esi
73503043: c9                     leave 
73503044: c20c00                 ret 0xc

rtcRgb export=0x73501bf1 IAT=0x40102c
73501bf1: 53                     push ebx
73501bf2: 8b5c240c               mov ebx, dword ptr [esp + 0xc]
73501bf6: 56                     push esi
73501bf7: 8b74240c               mov esi, dword ptr [esp + 0xc]
73501bfb: 57                     push edi
73501bfc: 8b7c2418               mov edi, dword ptr [esp + 0x18]
73501c00: 8bc7                   mov eax, edi
73501c02: 0bc3                   or eax, ebx
73501c04: 0bc6                   or eax, esi
73501c06: f6c480                 test ah, 0x80
73501c09: 7407                   je 0x73501c12
73501c0b: 6a05                   push 5
73501c0d: e84737f4ff             call 0x73445359
73501c12: b900ff0000             mov ecx, 0xff00
73501c17: b8ff000000             mov eax, 0xff
73501c1c: 6685f1                 test cx, si
73501c1f: 7402                   je 0x73501c23
73501c21: 8bf0                   mov esi, eax
73501c23: 6685d9                 test cx, bx
73501c26: 7402                   je 0x73501c2a
73501c28: 8bd8                   mov ebx, eax
73501c2a: 6685f9                 test cx, di
73501c2d: 7402                   je 0x73501c31
73501c2f: 8bf8                   mov edi, eax
73501c31: 0fbfc7                 movsx eax, di
73501c34: 0fbfcb                 movsx ecx, bx
73501c37: c1e008                 shl eax, 8
73501c3a: 03c1                   add eax, ecx
73501c3c: 5f                     pop edi
73501c3d: 0fbfce                 movsx ecx, si
73501c40: c1e008                 shl eax, 8
73501c43: 5e                     pop esi
73501c44: 03c1                   add eax, ecx
73501c46: 5b                     pop ebx
73501c47: c20c00                 ret 0xc

0x73508744 export=0x73508744 IAT=0x0
73508744: 55                     push ebp
73508745: 8bec                   mov ebp, esp
73508747: 8b5508                 mov edx, dword ptr [ebp + 8]
7350874a: 0fb702                 movzx eax, word ptr [edx]
7350874d: 83f811                 cmp eax, 0x11
73508750: 775e                   ja 0x735087b0
73508752: ff2481                 jmp dword ptr [ecx + eax*4]

0x73508844 export=0x73508844 IAT=0x0
73508844: 3e8b5073               mov edx, dword ptr ds:[eax + 0x73]
73508848: a98750734b             test eax, 0x4b735087
7350884d: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508850: 50                     push eax
73508851: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508854: 6c                     insb byte ptr es:[edi], dx
73508855: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508858: 95                     xchg ebp, eax
73508859: 8b5073                 mov edx, dword ptr [eax + 0x73]
7350885c: 9a8b5073958b50         lcall 0x508b, 0x9573508b
73508863: 7314                   jae 0x73508879
73508865: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508868: 148b                   adc al, 0x8b
7350886a: 50                     push eax
7350886b: 73a2                   jae 0x7350880f
7350886d: 875073                 xchg dword ptr [eax + 0x73], edx
73508870: 4b                     dec ebx
73508871: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508874: a2875073a2             mov byte ptr [0xa2735087], al
73508879: 875073                 xchg dword ptr [eax + 0x73], edx
7350887c: 148b                   adc al, 0x8b
7350887e: 50                     push eax
7350887f: 7314                   jae 0x73508895
73508881: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508884: 148b                   adc al, 0x8b
73508886: 50                     push eax
73508887: 7342                   jae 0x735088cb
73508889: 8b5073                 mov edx, dword ptr [eax + 0x73]
7350888c: 3e8b5073               mov edx, dword ptr ds:[eax + 0x73]
73508890: a98750734b             test eax, 0x4b735087
73508895: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508898: 55                     push ebp
73508899: 8b5073                 mov edx, dword ptr [eax + 0x73]
7350889c: 6c                     insb byte ptr es:[edi], dx
7350889d: 8b5073                 mov edx, dword ptr [eax + 0x73]
735088a0: 95                     xchg ebp, eax
735088a1: 8b5073                 mov edx, dword ptr [eax + 0x73]
735088a4: 9a8b5073958b50         lcall 0x508b, 0x9573508b
735088ab: 7314                   jae 0x735088c1
735088ad: 8b5073                 mov edx, dword ptr [eax + 0x73]
735088b0: 2a8b50732a8b           sub cl, byte ptr [ebx - 0x74d58cb0]
735088b6: 50                     push eax
735088b7: 734b                   jae 0x73508904
735088b9: 8b5073                 mov edx, dword ptr [eax + 0x73]
735088bc: a2875073a2             mov byte ptr [0xa2735087], al
735088c1: 875073                 xchg dword ptr [eax + 0x73], edx
735088c4: 148b                   adc al, 0x8b
735088c6: 50                     push eax
735088c7: 7314                   jae 0x735088dd
735088c9: 8b5073                 mov edx, dword ptr [eax + 0x73]
735088cc: 148b                   adc al, 0x8b
735088ce: 50                     push eax
735088cf: 7342                   jae 0x73508913
735088d1: 8b5073                 mov edx, dword ptr [eax + 0x73]
735088d4: bf8b5073a9             mov edi, 0xa973508b
735088d9: 875073                 xchg dword ptr [eax + 0x73], edx
735088dc: d88b5073de8b           fmul dword ptr [ebx - 0x74218cb0]
735088e2: 50                     push eax
735088e3: 73eb                   jae 0x735088d0
735088e5: 8b5073                 mov edx, dword ptr [eax + 0x73]
735088e8: 118c5073168c50         adc dword ptr [eax + edx*2 + 0x508c1673], ecx
735088ef: 7311                   jae 0x73508902
735088f1: 8c5073                 mov word ptr [eax + 0x73], ss
735088f4: a5                     movsd dword ptr es:[edi], dword ptr [esi]
735088f5: 8b5073                 mov edx, dword ptr [eax + 0x73]
735088f8: a5                     movsd dword ptr es:[edi], dword ptr [esi]
735088f9: 8b5073                 mov edx, dword ptr [eax + 0x73]
735088fc: a2875073d8             mov byte ptr [0xd8735087], al
73508901: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508904: a2875073a2             mov byte ptr [0xa2735087], al
73508909: 875073                 xchg dword ptr [eax + 0x73], edx
7350890c: a5                     movsd dword ptr es:[edi], dword ptr [esi]
7350890d: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508910: a5                     movsd dword ptr es:[edi], dword ptr [esi]
73508911: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508914: a5                     movsd dword ptr es:[edi], dword ptr [esi]
73508915: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508918: c88b5073               enter 0x508b, 0x73
7350891c: bf8b5073a9             mov edi, 0xa973508b
73508921: 875073                 xchg dword ptr [eax + 0x73], edx
73508924: d88b5073de8b           fmul dword ptr [ebx - 0x74218cb0]
7350892a: 50                     push eax
7350892b: 73eb                   jae 0x73508918
7350892d: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508930: 118c5073168c50         adc dword ptr [eax + edx*2 + 0x508c1673], ecx
73508937: 7311                   jae 0x7350894a
73508939: 8c5073                 mov word ptr [eax + 0x73], ss
7350893c: a5                     movsd dword ptr es:[edi], dword ptr [esi]
7350893d: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508940: b28b                   mov dl, 0x8b
73508942: 50                     push eax
73508943: 73b2                   jae 0x735088f7
73508945: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508948: d88b5073a287           fmul dword ptr [ebx - 0x785d8cb0]
7350894e: 50                     push eax
7350894f: 73a2                   jae 0x735088f3
73508951: 875073                 xchg dword ptr [eax + 0x73], edx
73508954: a5                     movsd dword ptr es:[edi], dword ptr [esi]
73508955: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508958: a5                     movsd dword ptr es:[edi], dword ptr [esi]
73508959: 8b5073                 mov edx, dword ptr [eax + 0x73]
7350895c: a5                     movsd dword ptr es:[edi], dword ptr [esi]
7350895d: 8b5073                 mov edx, dword ptr [eax + 0x73]
73508960: c88b5073               enter 0x508b, 0x73
73508964: 3b8d5073a987           cmp ecx, dword ptr [ebp - 0x78568cb0]
7350896a: 50                     push eax
7350896b: 734b                   jae 0x735089b8
7350896d: 8d5073                 lea edx, [eax + 0x73]
73508970: 55                     push ebp
73508971: 8d5073                 lea edx, [eax + 0x73]
73508974: 5d                     pop ebp
73508975: 8d5073                 lea edx, [eax + 0x73]
73508978: 7e8d                   jle 0x73508907
7350897a: 50                     push eax
7350897b: 7383                   jae 0x73508900
7350897d: 8d5073                 lea edx, [eax + 0x73]
73508980: 7e8d                   jle 0x7350890f
73508982: 50                     push eax

0x73445740 export=0x73445740 IAT=0x0
73445740: f7d1                   not ecx
73445742: 2bf9                   sub edi, ecx
73445744: 8bc1                   mov eax, ecx
73445746: 8bf7                   mov esi, edi
73445748: 8bfa                   mov edi, edx
7344574a: c1e902                 shr ecx, 2
7344574d: f3a5                   rep movsd dword ptr es:[edi], dword ptr [esi]
7344574f: 8bc8                   mov ecx, eax
73445751: 83e103                 and ecx, 3
73445754: f3a4                   rep movsb byte ptr es:[edi], byte ptr [esi]
73445756: 5f                     pop edi
73445757: 5e                     pop esi
73445758: 5b                     pop ebx
73445759: c9                     leave 
7344575a: c21000                 ret 0x10

0x73464a00 export=0x73464a00 IAT=0x0
73464a00: c9                     leave 
73464a01: ff33                   push dword ptr [ebx]
73464a03: c0f2ae                 sal dl, 0xae
73464a06: f7d1                   not ecx
73464a08: 49                     dec ecx
73464a09: 8d85d0feffff           lea eax, [ebp - 0x130]
73464a0f: 03ce                   add ecx, esi
73464a11: 3bc8                   cmp ecx, eax
73464a13: 760e                   jbe 0x73464a23
73464a15: 53                     push ebx
73464a16: e8f1a4feff             call 0x7344ef0c
73464a1b: 59                     pop ecx
73464a1c: 6a35                   push 0x35
73464a1e: e83609feff             call 0x73445359
73464a23: 8dbde8feffff           lea edi, [ebp - 0x118]
73464a29: 83c9ff                 or ecx, 0xffffffff
73464a2c: 33c0                   xor eax, eax
73464a2e: 6a07                   push 7
73464a30: f2ae                   repne scasb al, byte ptr es:[edi]
73464a32: f7d1                   not ecx
73464a34: 2bf9                   sub edi, ecx
73464a36: 8bc1                   mov eax, ecx
73464a38: 8bf7                   mov esi, edi
73464a3a: 8b7d08                 mov edi, dword ptr [ebp + 8]
73464a3d: c1e902                 shr ecx, 2
73464a40: f3a5                   rep movsd dword ptr es:[edi], dword ptr [esi]
73464a42: 8bc8                   mov ecx, eax
73464a44: 8d85ccfdffff           lea eax, [ebp - 0x234]
73464a4a: 83e103                 and ecx, 3
73464a4d: 50                     push eax
73464a4e: f3a4                   rep movsb byte ptr es:[edi], byte ptr [esi]
73464a50: e8270dfeff             call 0x7344577c
73464a55: 85c0                   test eax, eax
73464a57: 740e                   je 0x73464a67
73464a59: 53                     push ebx
73464a5a: e8ada4feff             call 0x7344ef0c
73464a5f: 59                     pop ecx
73464a60: 6a37                   push 0x37
73464a62: e8f208feff             call 0x73445359
73464a67: 8d85ccfdffff           lea eax, [ebp - 0x234]
73464a6d: 50                     push eax
73464a6e: e8cfb20a00             call 0x7350fd42
73464a73: 85c0                   test eax, eax
73464a75: 59                     pop ecx
73464a76: 7416                   je 0x73464a8e
73464a78: 53                     push ebx
73464a79: e88ea4feff             call 0x7344ef0c
73464a7e: 59                     pop ecx
73464a7f: e8ba850900             call 0x734fd03e
73464a84: 85c0                   test eax, eax
73464a86: 7406                   je 0x73464a8e
73464a88: 50                     push eax
73464a89: e8cb08feff             call 0x73445359
73464a8e: 8d85d4feffff           lea eax, [ebp - 0x12c]
73464a94: 50                     push eax
73464a95: 53                     push ebx
73464a96: e84fad0a00             call 0x7350f7ea
73464a9b: 59                     pop ecx
73464a9c: 85c0                   test eax, eax
73464a9e: 59                     pop ecx
73464a9f: 0f8444ffffff           je 0x734649e9
73464aa5: 53                     push ebx
73464aa6: e861a4feff             call 0x7344ef0c
73464aab: 59                     pop ecx
73464aac: 8b4dfc                 mov ecx, dword ptr [ebp - 4]
73464aaf: e8eab50b00             call 0x7352009e
73464ab4: 5f                     pop edi
73464ab5: 5e                     pop esi
73464ab6: 5b                     pop ebx
73464ab7: c9                     leave 
73464ab8: c20400                 ret 4

0x73520700 export=0x73520700 IAT=0x0
73520700: 048b                   add al, 0x8b

0x73528d81 export=0x73528d81 IAT=0x0
73528d81: a840                   test al, 0x40
73528d83: 7514                   jne 0x73528d99
73528d85: a804                   test al, 4
73528d87: b80b000000             mov eax, 0xb
73528d8c: 7505                   jne 0x73528d93
73528d8e: b806000000             mov eax, 6
73528d93: 50                     push eax
73528d94: e8c0c5f1ff             call 0x73445359
73528d99: b810000000             mov eax, 0x10
73528d9e: ebf3                   jmp 0x73528d93
