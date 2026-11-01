Original mapped instructions; no code bytes were modified by this fixture.
Prepared runtime/import/locale/TLS data are documented separately.

VB wrapper/coercion native/vb-image.bin SHA256=45c90d501e89ee16185ca7eeebd00ec45463e609a250787a540bf4a8f69c2298
RANGE 73517458..7351756f SHA256=a41b72d2c131b00b9f69b0337229588a37f2c99d244be657910627e7d3dd5e8a
73517458 55                       push ebp
73517459 8bec                     mov ebp, esp
7351745b 51                       push ecx
7351745c 51                       push ecx
7351745d 8b450c                   mov eax, dword ptr [ebp + 0xc]
73517460 53                       push ebx
73517461 33db                     xor ebx, ebx
73517463 56                       push esi
73517464 668b08                   mov cx, word ptr [eax]
73517467 57                       push edi
73517468 6683f90a                 cmp cx, 0xa
7351746c 895dfc                   mov dword ptr [ebp - 4], ebx
7351746f 895df8                   mov dword ptr [ebp - 8], ebx
73517472 754f                     jne 0x735174c3
73517474 81780804000280           cmp dword ptr [eax + 8], 0x80020004
7351747b 7546                     jne 0x735174c3
7351747d 83caff                   or edx, 0xffffffff
73517480 663bd3                   cmp dx, bx
73517483 bfffbfffff               mov edi, 0xffffbfff
73517488 7514                     jne 0x7351749e
7351748a 0fb7d1                   movzx edx, cx
7351748d 23d7                     and edx, edi
7351748f 83fa08                   cmp edx, 8
73517492 7538                     jne 0x735174cc
73517494 f6c540                   test ch, 0x40
73517497 742e                     je 0x735174c7
73517499 8b4008                   mov eax, dword ptr [eax + 8]
7351749c 8b18                     mov ebx, dword ptr [eax]
7351749e 8b7508                   mov esi, dword ptr [ebp + 8]
735174a1 668b06                   mov ax, word ptr [esi]
735174a4 0fb7c8                   movzx ecx, ax
735174a7 23cf                     and ecx, edi
735174a9 83f909                   cmp ecx, 9
735174ac 752b                     jne 0x735174d9
735174ae f6c440                   test ah, 0x40
735174b1 8b4608                   mov eax, dword ptr [esi + 8]
735174b4 7402                     je 0x735174b8
735174b6 8b00                     mov eax, dword ptr [eax]
735174b8 85c0                     test eax, eax
735174ba 751d                     jne 0x735174d9
735174bc 6a5b                     push 0x5b
735174be e896def2ff               call 0x73445359
735174c3 33d2                     xor edx, edx
735174c5 ebb9                     jmp 0x73517480
735174c7 8b5808                   mov ebx, dword ptr [eax + 8]
735174ca ebd2                     jmp 0x7351749e
735174cc 50                       push eax
735174cd e89819f3ff               call 0x73448e6a
735174d2 8bd8                     mov ebx, eax
735174d4 895dfc                   mov dword ptr [ebp - 4], ebx
735174d7 ebc5                     jmp 0x7351749e
735174d9 33ff                     xor edi, edi
735174db 66393e                   cmp word ptr [esi], di
735174de 7505                     jne 0x735174e5
735174e0 66c7060100               mov word ptr [esi], 1
735174e5 e87112f3ff               call 0x7344875b
735174ea 83f801                   cmp eax, 1
735174ed 7507                     jne 0x735174f6
735174ef c745f808000000           mov dword ptr [ebp - 8], 8
735174f6 8d450c                   lea eax, [ebp + 0xc]
735174f9 50                       push eax
735174fa ff75f8                   push dword ptr [ebp - 8]
735174fd ff7514                   push dword ptr [ebp + 0x14]
73517500 ff7510                   push dword ptr [ebp + 0x10]
73517503 53                       push ebx
73517504 56                       push esi
73517505 ff15f8fd5273             call dword ptr [0x7352fdf8]
7351750b 397dfc                   cmp dword ptr [ebp - 4], edi
7351750e 8bf0                     mov esi, eax
73517510 7409                     je 0x7351751b
73517512 ff75fc                   push dword ptr [ebp - 4]
73517515 ff15e0194273             call dword ptr [0x734219e0]
7351751b 3bf7                     cmp esi, edi
7351751d 7d12                     jge 0x73517531
7351751f 81fe09000280             cmp esi, 0x80020009
73517525 7503                     jne 0x7351752a
73517527 83c6fc                   add esi, -4
7351752a 57                       push edi
7351752b 56                       push esi
7351752c e8a25df2ff               call 0x7343d2d3
73517531 8b450c                   mov eax, dword ptr [ebp + 0xc]
73517534 5f                       pop edi
73517535 5e                       pop esi
73517536 5b                       pop ebx
73517537 c9                       leave 
73517538 c21000                   ret 0x10
7351753b 55                       push ebp
7351753c 8bec                     mov ebp, esp
7351753e 83ec10                   sub esp, 0x10
73517541 56                       push esi
73517542 57                       push edi
73517543 ff7518                   push dword ptr [ebp + 0x18]
73517546 ff7514                   push dword ptr [ebp + 0x14]
73517549 ff7510                   push dword ptr [ebp + 0x10]
7351754c ff750c                   push dword ptr [ebp + 0xc]
7351754f e804ffffff               call 0x73517458
73517554 8945f8                   mov dword ptr [ebp - 8], eax
73517557 8b4508                   mov eax, dword ptr [ebp + 8]
7351755a 8d75f0                   lea esi, [ebp - 0x10]
7351755d 8bf8                     mov edi, eax
7351755f 66c745f00800             mov word ptr [ebp - 0x10], 8
73517565 a5                       movsd dword ptr es:[edi], dword ptr [esi]
73517566 a5                       movsd dword ptr es:[edi], dword ptr [esi]
73517567 a5                       movsd dword ptr es:[edi], dword ptr [esi]
73517568 a5                       movsd dword ptr es:[edi], dword ptr [esi]
73517569 5f                       pop edi
7351756a 5e                       pop esi
7351756b c9                       leave 
7351756c c21400                   ret 0x14

RANGE 73508744..735087b0 SHA256=5f286e72dc9a6a2c1133d69e5488ee1563ce6043da657dffde918e2c01adcfc4
73508744 55                       push ebp
73508745 8bec                     mov ebp, esp
73508747 8b5508                   mov edx, dword ptr [ebp + 8]
7350874a 0fb702                   movzx eax, word ptr [edx]
7350874d 83f811                   cmp eax, 0x11
73508750 775e                     ja 0x735087b0
73508752 ff2481                   jmp dword ptr [ecx + eax*4]
73508755 b9848a5073               mov ecx, 0x73508a84
7350875a ebe8                     jmp 0x73508744
7350875c b93c8a5073               mov ecx, 0x73508a3c
73508761 ebe1                     jmp 0x73508744
73508763 b9f4895073               mov ecx, 0x735089f4
73508768 ebda                     jmp 0x73508744
7350876a b9ac895073               mov ecx, 0x735089ac
7350876f ebd3                     jmp 0x73508744
73508771 b964895073               mov ecx, 0x73508964
73508776 ebcc                     jmp 0x73508744
73508778 b91c895073               mov ecx, 0x7350891c
7350877d ebc5                     jmp 0x73508744
7350877f b9d4885073               mov ecx, 0x735088d4
73508784 ebbe                     jmp 0x73508744
73508786 b98c885073               mov ecx, 0x7350888c
7350878b ebb7                     jmp 0x73508744
7350878d b9fc875073               mov ecx, 0x735087fc
73508792 ebb0                     jmp 0x73508744
73508794 b944885073               mov ecx, 0x73508844
73508799 eba9                     jmp 0x73508744
7350879b b9b4875073               mov ecx, 0x735087b4
735087a0 eba2                     jmp 0x73508744
735087a2 6a0d                     push 0xd
735087a4 e8b0cbf3ff               call 0x73445359
735087a9 6a5e                     push 0x5e
735087ab e8a9cbf3ff               call 0x73445359

RANGE 7350478e..735047dc SHA256=a021eaf6df517a1109aaa61853de806e0a62937a62c623e1527a991c0197e096
7350478e 55                       push ebp
7350478f 8bec                     mov ebp, esp
73504791 83ec30                   sub esp, 0x30
73504794 8b4508                   mov eax, dword ptr [ebp + 8]
73504797 668b08                   mov cx, word ptr [eax]
7350479a 0fb7d1                   movzx edx, cx
7350479d 80e6bf                   and dh, 0xbf
735047a0 83fa05                   cmp edx, 5
735047a3 7513                     jne 0x735047b8
735047a5 f6c540                   test ch, 0x40
735047a8 7409                     je 0x735047b3
735047aa 8b4008                   mov eax, dword ptr [eax + 8]
735047ad dd00                     fld qword ptr [eax]
735047af c9                       leave 
735047b0 c20400                   ret 4
735047b3 dd4008                   fld qword ptr [eax + 8]
735047b6 ebf7                     jmp 0x735047af
735047b8 8d4dd0                   lea ecx, [ebp - 0x30]
735047bb 668365f000               and word ptr [ebp - 0x10], 0
735047c0 51                       push ecx
735047c1 8d4dd0                   lea ecx, [ebp - 0x30]
735047c4 51                       push ecx
735047c5 6a05                     push 5
735047c7 50                       push eax
735047c8 8d45f0                   lea eax, [ebp - 0x10]
735047cb 50                       push eax
735047cc e86b3cf4ff               call 0x7344843c
735047d1 50                       push eax
735047d2 e8fc8af3ff               call 0x7343d2d3
735047d7 dd45f8                   fld qword ptr [ebp - 8]
735047da ebd3                     jmp 0x735047af

RANGE 7344843c..7344851a SHA256=f39fe6c223f11a7b9ea72cff42cb0a297d9a971a4bc9f9e6367c97470ffc933c
7344843c 55                       push ebp
7344843d 8bec                     mov ebp, esp
7344843f 83ec1c                   sub esp, 0x1c
73448442 53                       push ebx
73448443 56                       push esi
73448444 8b750c                   mov esi, dword ptr [ebp + 0xc]
73448447 57                       push edi
73448448 8b7d14                   mov edi, dword ptr [ebp + 0x14]
7344844b 6a08                     push 8
7344844d 59                       pop ecx
7344844e 33c0                     xor eax, eax
73448450 f3ab                     rep stosd dword ptr es:[edi], eax
73448452 33d2                     xor edx, edx
73448454 bfffbf0000               mov edi, 0xbfff
73448459 668955e4                 mov word ptr [ebp - 0x1c], dx
7344845d bb00400000               mov ebx, 0x4000
73448462 668b0e                   mov cx, word ptr [esi]
73448465 8bc1                     mov eax, ecx
73448467 894df8                   mov dword ptr [ebp - 8], ecx
7344846a 23c7                     and eax, edi
7344846c 663d0900                 cmp ax, 9
73448470 7541                     jne 0x734484b3
73448472 6685cb                   test bx, cx
73448475 0f852de90100             jne 0x73466da8
7344847b 8b7608                   mov esi, dword ptr [esi + 8]
7344847e ff7514                   push dword ptr [ebp + 0x14]
73448481 8d45e4                   lea eax, [ebp - 0x1c]
73448484 50                       push eax
73448485 6a03                     push 3
73448487 52                       push edx
73448488 52                       push edx
73448489 52                       push edx
7344848a 52                       push edx
7344848b 56                       push esi
7344848c e889000000               call 0x7344851a
73448491 85c0                     test eax, eax
73448493 7c7e                     jl 0x73448513
73448495 8b45e4                   mov eax, dword ptr [ebp - 0x1c]
73448498 668b4d10                 mov cx, word ptr [ebp + 0x10]
7344849c 8945f8                   mov dword ptr [ebp - 8], eax
7344849f 23c7                     and eax, edi
734484a1 663b4de4                 cmp cx, word ptr [ebp - 0x1c]
734484a5 8d75e4                   lea esi, [ebp - 0x1c]
734484a8 0f840ce90100             je 0x73466dba
734484ae 8b4df8                   mov ecx, dword ptr [ebp - 8]
734484b1 33d2                     xor edx, edx
734484b3 6681f90c40               cmp cx, 0x400c
734484b8 0f84f4e80100             je 0x73466db2
734484be 663d0b00                 cmp ax, 0xb
734484c2 0f8408e90100             je 0x73466dd0
734484c8 663d0800                 cmp ax, 8
734484cc 0f845be90100             je 0x73466e2d
734484d2 ff7510                   push dword ptr [ebp + 0x10]
734484d5 e881020000               call 0x7344875b
734484da 48                       dec eax
734484db f7d8                     neg eax
734484dd 1bc0                     sbb eax, eax
734484df 24f8                     and al, 0xf8
734484e1 83c00a                   add eax, 0xa
734484e4 50                       push eax
734484e5 6800040000               push 0x400
734484ea 56                       push esi
734484eb ff7508                   push dword ptr [ebp + 8]
734484ee ff15441a4273             call dword ptr [0x73421a44]
734484f4 8945fc                   mov dword ptr [ebp - 4], eax
734484f7 66837de400               cmp word ptr [ebp - 0x1c], 0
734484fc 7408                     je 0x73448506
734484fe 8d4de4                   lea ecx, [ebp - 0x1c]
73448501 e8987b0d00               call 0x7352009e
73448506 8b45fc                   mov eax, dword ptr [ebp - 4]
73448509 85c0                     test eax, eax
7344850b 0f8ce1e90100             jl 0x73466ef2
73448511 33c0                     xor eax, eax
73448513 5f                       pop edi
73448514 5e                       pop esi
73448515 5b                       pop ebx
73448516 c9                       leave 
73448517 c21000                   ret 0x10

OLEAUT numeric formatting native/oa2k.image.bin SHA256=8c5dc2ac49802e31684bfb91ad6f875282d1682b838c12b1cfbd3a8151567caa
RANGE 779df490..779df4b6 SHA256=02aad0aa0e9d5fbc7b252dfa8bffde7c217c2b9d1b5b1a1bda36eca7fd677f27
779df490 8b442414                 mov eax, dword ptr [esp + 0x14]
779df494 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779df498 8b54240c                 mov edx, dword ptr [esp + 0xc]
779df49c 6a0f                     push 0xf
779df49e 50                       push eax
779df49f 8b442410                 mov eax, dword ptr [esp + 0x10]
779df4a3 51                       push ecx
779df4a4 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779df4a8 52                       push edx
779df4a9 50                       push eax
779df4aa 51                       push ecx
779df4ab e820fcffff               call 0x779df0d0
779df4b0 83c418                   add esp, 0x18
779df4b3 c21400                   ret 0x14

RANGE 779db46c..779db4ae SHA256=b8d67980ad70c57ae13e14df998d47c5b0109f742ca5048121ec637924398e59
779db46c 55                       push ebp
779db46d 8bec                     mov ebp, esp
779db46f 83c4f4                   add esp, -0xc
779db472 d97dfe                   fnstcw word ptr [ebp - 2]
779db475 d92da2b29d77             fldcw word ptr [0x779db2a2]
779db47b dd4508                   fld qword ptr [ebp + 8]
779db47e d9c0                     fld st(0)
779db480 db7df4                   fstp xword ptr [ebp - 0xc]
779db483 0fb745fc                 movzx eax, word ptr [ebp - 4]
779db487 80e47f                   and ah, 0x7f
779db48a 2d38400000               sub eax, 0x4038
779db48f 69c0104d0000             imul eax, eax, 0x4d10
779db495 05ffff0000               add eax, 0xffff
779db49a c1f810                   sar eax, 0x10
779db49d e8a3000000               call 0x779db545
779db4a2 8b5510                   mov edx, dword ptr [ebp + 0x10]
779db4a5 df32                     fbstp tbyte ptr [edx]
779db4a7 d96dfe                   fldcw word ptr [ebp - 2]
779db4aa c9                       leave 
779db4ab c20c00                   ret 0xc

RANGE 779db543..779db584 SHA256=f8bd291ffd1d1bd70bcde2fa9e346fadb4d42f99d3bd57e8913d207c99258c6b
779db543 f7d8                     neg eax
779db545 0bc0                     or eax, eax
779db547 743a                     je 0x779db583
779db549 53                       push ebx
779db54a 8bd0                     mov edx, eax
779db54c b9bab69d77               mov ecx, 0x779db6ba
779db551 7907                     jns 0x779db55a
779db553 b984b59d77               mov ecx, 0x779db584
779db558 f7da                     neg edx
779db55a 81faff010000             cmp edx, 0x1ff
779db560 7605                     jbe 0x779db567
779db562 baff010000               mov edx, 0x1ff
779db567 8bda                     mov ebx, edx
779db569 83e30f                   and ebx, 0xf
779db56c 7409                     je 0x779db577
779db56e 4b                       dec ebx
779db56f 6bdb0a                   imul ebx, ebx, 0xa
779db572 db2c19                   fld xword ptr [ecx + ebx]
779db575 dec9                     fmulp st(1)
779db577 81c196000000             add ecx, 0x96
779db57d c1ea04                   shr edx, 4
779db580 75e5                     jne 0x779db567
779db582 5b                       pop ebx
779db583 c3                       ret 

RANGE 779df1d3..779df28b SHA256=f4ebe5eb4031d6ae093aff589b6d495c8fea131e7c7b113a10c29fc5530ca4d1
779df1d3 8b442470                 mov eax, dword ptr [esp + 0x70]
779df1d7 8d542410                 lea edx, [esp + 0x10]
779df1db 52                       push edx
779df1dc 55                       push ebp
779df1dd 50                       push eax
779df1de e889c2ffff               call 0x779db46c
779df1e3 8a4c2418                 mov cl, byte ptr [esp + 0x18]
779df1e7 8bf8                     mov edi, eax
779df1e9 83c711                   add edi, 0x11
779df1ec b801000000               mov eax, 1
779df1f1 f6c1f0                   test cl, 0xf0
779df1f4 897c2478                 mov dword ptr [esp + 0x78], edi
779df1f8 7507                     jne 0x779df201
779df1fa 4f                       dec edi
779df1fb 33c0                     xor eax, eax
779df1fd 897c2478                 mov dword ptr [esp + 0x78], edi
779df201 be08000000               mov esi, 8
779df206 8d4c441c                 lea ecx, [esp + eax*2 + 0x1c]
779df20a 8a443410                 mov al, byte ptr [esp + esi + 0x10]
779df20e 83c102                   add ecx, 2
779df211 8ad0                     mov dl, al
779df213 240f                     and al, 0xf
779df215 c0ea04                   shr dl, 4
779df218 660fb6d2                 movzx dx, dl
779df21c 83c230                   add edx, 0x30
779df21f 660fb6c0                 movzx ax, al
779df223 668951fe                 mov word ptr [ecx - 2], dx
779df227 83c030                   add eax, 0x30
779df22a 668901                   mov word ptr [ecx], ax
779df22d 83c102                   add ecx, 2
779df230 4e                       dec esi
779df231 79d7                     jns 0x779df20a
779df233 8b942484000000           mov edx, dword ptr [esp + 0x84]
779df23a 8d4a01                   lea ecx, [edx + 1]
779df23d 8bf1                     mov esi, ecx
779df23f 668b44741c               mov ax, word ptr [esp + esi*2 + 0x1c]
779df244 4e                       dec esi
779df245 663d3500                 cmp ax, 0x35
779df249 8d44741c                 lea eax, [esp + esi*2 + 0x1c]
779df24d 722c                     jb 0x779df27b
779df24f 66833839                 cmp word ptr [eax], 0x39
779df253 750a                     jne 0x779df25f
779df255 83e802                   sub eax, 2
779df258 4e                       dec esi
779df259 66833839                 cmp word ptr [eax], 0x39
779df25d 74f6                     je 0x779df255
779df25f 66ff44741c               inc word ptr [esp + esi*2 + 0x1c]
779df264 85f6                     test esi, esi
779df266 7523                     jne 0x779df28b
779df268 47                       inc edi
779df269 66c744241e3100           mov word ptr [esp + 0x1e], 0x31
779df270 be01000000               mov esi, 1
779df275 897c2478                 mov dword ptr [esp + 0x78], edi
779df279 eb10                     jmp 0x779df28b
779df27b 66833830                 cmp word ptr [eax], 0x30
779df27f 750a                     jne 0x779df28b
779df281 83e802                   sub eax, 2
779df284 4e                       dec esi
779df285 66833830                 cmp word ptr [eax], 0x30
779df289 74f6                     je 0x779df281

RANGE 779f1d60..779f1dfd SHA256=4a2c80930699ab0ce338d3edd5f79dbeaa236f04a4e8f253dbdeeb6ad21b9f9a
779f1d60 81ec2c010000             sub esp, 0x12c
779f1d66 53                       push ebx
779f1d67 55                       push ebp
779f1d68 56                       push esi
779f1d69 57                       push edi
779f1d6a ff154c229b77             call dword ptr [0x779b224c]
779f1d70 8bac2440010000           mov ebp, dword ptr [esp + 0x140]
779f1d77 8bf8                     mov edi, eax
779f1d79 85ed                     test ebp, ebp
779f1d7b 746e                     je 0x779f1deb
779f1d7d 8b9c2454010000           mov ebx, dword ptr [esp + 0x154]
779f1d84 85db                     test ebx, ebx
779f1d86 7463                     je 0x779f1deb
779f1d88 8b8c2448010000           mov ecx, dword ptr [esp + 0x148]
779f1d8f 85c9                     test ecx, ecx
779f1d91 7c58                     jl 0x779f1deb
779f1d93 83f907                   cmp ecx, 7
779f1d96 7f53                     jg 0x779f1deb
779f1d98 8b84244c010000           mov eax, dword ptr [esp + 0x14c]
779f1d9f 85c0                     test eax, eax
779f1da1 7c48                     jl 0x779f1deb
779f1da3 83f803                   cmp eax, 3
779f1da6 7f43                     jg 0x779f1deb
779f1da8 8bb42444010000           mov esi, dword ptr [esp + 0x144]
779f1daf 6a00                     push 0
779f1db1 57                       push edi
779f1db2 50                       push eax
779f1db3 51                       push ecx
779f1db4 8d442420                 lea eax, [esp + 0x20]
779f1db8 682c010000               push 0x12c
779f1dbd 50                       push eax
779f1dbe 56                       push esi
779f1dbf e84cfdffff               call 0x779f1b10
779f1dc4 85c0                     test eax, eax
779f1dc6 7c28                     jl 0x779f1df0
779f1dc8 8b8c2450010000           mov ecx, dword ptr [esp + 0x150]
779f1dcf 57                       push edi
779f1dd0 53                       push ebx
779f1dd1 8d542418                 lea edx, [esp + 0x18]
779f1dd5 51                       push ecx
779f1dd6 52                       push edx
779f1dd7 56                       push esi
779f1dd8 55                       push ebp
779f1dd9 e882d9ffff               call 0x779ef760
779f1dde 5f                       pop edi
779f1ddf 5e                       pop esi
779f1de0 5d                       pop ebp
779f1de1 5b                       pop ebx
779f1de2 81c42c010000             add esp, 0x12c
779f1de8 c21800                   ret 0x18
779f1deb b857000780               mov eax, 0x80070057
779f1df0 5f                       pop edi
779f1df1 5e                       pop esi
779f1df2 5d                       pop ebp
779f1df3 5b                       pop ebx
779f1df4 81c42c010000             add esp, 0x12c
779f1dfa c21800                   ret 0x18

RANGE 779ef760..779f1758 SHA256=a36c6a2db0dc87b12db5cc318d382df4958020a7af1b7c425dc6a48921c5d245
779ef760 81eca00a0000             sub esp, 0xaa0
779ef766 53                       push ebx
779ef767 55                       push ebp
779ef768 56                       push esi
779ef769 8bb424b00a0000           mov esi, dword ptr [esp + 0xab0]
779ef770 33db                     xor ebx, ebx
779ef772 57                       push edi
779ef773 3bf3                     cmp esi, ebx
779ef775 895c2410                 mov dword ptr [esp + 0x10], ebx
779ef779 895c2440                 mov dword ptr [esp + 0x40], ebx
779ef77d 895c244c                 mov dword ptr [esp + 0x4c], ebx
779ef781 895c2474                 mov dword ptr [esp + 0x74], ebx
779ef785 895c245c                 mov dword ptr [esp + 0x5c], ebx
779ef789 895c2454                 mov dword ptr [esp + 0x54], ebx
779ef78d 895c2450                 mov dword ptr [esp + 0x50], ebx
779ef791 0f8437020000             je 0x779ef9ce
779ef797 8bbc24c40a0000           mov edi, dword ptr [esp + 0xac4]
779ef79e 3bfb                     cmp edi, ebx
779ef7a0 0f8428020000             je 0x779ef9ce
779ef7a6 8d442460                 lea eax, [esp + 0x60]
779ef7aa 50                       push eax
779ef7ab e840c0feff               call 0x779db7f0
779ef7b0 668b06                   mov ax, word ptr [esi]
779ef7b3 891f                     mov dword ptr [edi], ebx
779ef7b5 8bf8                     mov edi, eax
779ef7b7 8dac24b0000000           lea ebp, [esp + 0xb0]
779ef7be 81e7ffff0000             and edi, 0xffff
779ef7c4 81e7ffbfffff             and edi, 0xffffbfff
779ef7ca 83ff09                   cmp edi, 9
779ef7cd 755b                     jne 0x779ef82a
779ef7cf 2500400000               and eax, 0x4000
779ef7d4 663bc3                   cmp ax, bx
779ef7d7 7423                     je 0x779ef7fc
779ef7d9 395e08                   cmp dword ptr [esi + 8], ebx
779ef7dc 7512                     jne 0x779ef7f0
779ef7de b805000280               mov eax, 0x80020005
779ef7e3 5f                       pop edi
779ef7e4 5e                       pop esi
779ef7e5 5d                       pop ebp
779ef7e6 5b                       pop ebx
779ef7e7 81c4a00a0000             add esp, 0xaa0
779ef7ed c21800                   ret 0x18
779ef7f0 663bc3                   cmp ax, bx
779ef7f3 7407                     je 0x779ef7fc
779ef7f5 8b4e08                   mov ecx, dword ptr [esi + 8]
779ef7f8 8b31                     mov esi, dword ptr [ecx]
779ef7fa eb03                     jmp 0x779ef7ff
779ef7fc 8b7608                   mov esi, dword ptr [esi + 8]
779ef7ff 8b8424c80a0000           mov eax, dword ptr [esp + 0xac8]
779ef806 8d542460                 lea edx, [esp + 0x60]
779ef80a 52                       push edx
779ef80b 50                       push eax
779ef80c 56                       push esi
779ef80d e8cee3feff               call 0x779ddbe0
779ef812 3bc3                     cmp eax, ebx
779ef814 7406                     je 0x779ef81c
779ef816 0f8cb7010000             jl 0x779ef9d3
779ef81c 8b7c2460                 mov edi, dword ptr [esp + 0x60]
779ef820 8d742460                 lea esi, [esp + 0x60]
779ef824 81e7ffff0000             and edi, 0xffff
779ef82a 8b8424bc0a0000           mov eax, dword ptr [esp + 0xabc]
779ef831 3bc3                     cmp eax, ebx
779ef833 7405                     je 0x779ef83a
779ef835 803800                   cmp byte ptr [eax], 0
779ef838 7567                     jne 0x779ef8a1
779ef83a 83ff08                   cmp edi, 8
779ef83d 7535                     jne 0x779ef874
779ef83f 8b8c24c80a0000           mov ecx, dword ptr [esp + 0xac8]
779ef846 8d542460                 lea edx, [esp + 0x60]
779ef84a 51                       push ecx
779ef84b 56                       push esi
779ef84c 52                       push edx
779ef84d e8befdffff               call 0x779ef610
779ef852 83c40c                   add esp, 0xc
779ef855 85c0                     test eax, eax
779ef857 7d0d                     jge 0x779ef866
779ef859 c78424bc0a0000f0cd9b77   mov dword ptr [esp + 0xabc], 0x779bcdf0
779ef864 eb3b                     jmp 0x779ef8a1
779ef866 8b7c2460                 mov edi, dword ptr [esp + 0x60]
779ef86a 8d742460                 lea esi, [esp + 0x60]
779ef86e 81e7ffff0000             and edi, 0xffff
779ef874 83ff0b                   cmp edi, 0xb
779ef877 750d                     jne 0x779ef886
779ef879 c78424bc0a0000f0cd9b77   mov dword ptr [esp + 0xabc], 0x779bcdf0
779ef884 eb1b                     jmp 0x779ef8a1
779ef886 83ff07                   cmp edi, 7
779ef889 c78424bc0a000048cd9b77   mov dword ptr [esp + 0xabc], 0x779bcd48
779ef894 740b                     je 0x779ef8a1
779ef896 c78424bc0a0000e8cd9b77   mov dword ptr [esp + 0xabc], 0x779bcde8
779ef8a1 8b8c24bc0a0000           mov ecx, dword ptr [esp + 0xabc]
779ef8a8 33db                     xor ebx, ebx
779ef8aa 33c0                     xor eax, eax
779ef8ac 8a5902                   mov bl, byte ptr [ecx + 2]
779ef8af 8a4101                   mov al, byte ptr [ecx + 1]
779ef8b2 85db                     test ebx, ebx
779ef8b4 89442478                 mov dword ptr [esp + 0x78], eax
779ef8b8 895c2418                 mov dword ptr [esp + 0x18], ebx
779ef8bc 0f84ee000000             je 0x779ef9b0
779ef8c2 eb04                     jmp 0x779ef8c8
779ef8c4 8b442478                 mov eax, dword ptr [esp + 0x78]
779ef8c8 83f804                   cmp eax, 4
779ef8cb 0f8769060000             ja 0x779eff3a
779ef8d1 ff248558179f77           jmp dword ptr [eax*4 + 0x779f1758]
779ef8d8 83ff01                   cmp edi, 1
779ef8db 0f8468050000             je 0x779efe49
779ef8e1 8b8424c00a0000           mov eax, dword ptr [esp + 0xac0]
779ef8e8 8b8c24c80a0000           mov ecx, dword ptr [esp + 0xac8]
779ef8ef 6a07                     push 7
779ef8f1 50                       push eax
779ef8f2 51                       push ecx
779ef8f3 8d54246c                 lea edx, [esp + 0x6c]
779ef8f7 56                       push esi
779ef8f8 52                       push edx
779ef8f9 e832c5feff               call 0x779dbe30
779ef8fe 85c0                     test eax, eax
779ef900 0f8dda000000             jge 0x779ef9e0
779ef906 83ff08                   cmp edi, 8
779ef909 0f85c4000000             jne 0x779ef9d3
779ef90f 8b8424c80a0000           mov eax, dword ptr [esp + 0xac8]
779ef916 8d4c2460                 lea ecx, [esp + 0x60]
779ef91a 50                       push eax
779ef91b 56                       push esi
779ef91c 51                       push ecx
779ef91d e8eefcffff               call 0x779ef610
779ef922 83c40c                   add esp, 0xc
779ef925 85c0                     test eax, eax
779ef927 7c10                     jl 0x779ef939
779ef929 8b7c2460                 mov edi, dword ptr [esp + 0x60]
779ef92d 8d742460                 lea esi, [esp + 0x60]
779ef931 81e7ffff0000             and edi, 0xffff
779ef937 eba8                     jmp 0x779ef8e1
779ef939 f68424c00a000020         test byte ptr [esp + 0xac0], 0x20
779ef941 0f858c000000             jne 0x779ef9d3
779ef947 eb3c                     jmp 0x779ef985
779ef949 83ff11                   cmp edi, 0x11
779ef94c 770f                     ja 0x779ef95d
779ef94e 33d2                     xor edx, edx
779ef950 8a978c179f77             mov dl, byte ptr [edi + 0x779f178c]
779ef956 ff24956c179f77           jmp dword ptr [edx*4 + 0x779f176c]
779ef95d 8b8424c80a0000           mov eax, dword ptr [esp + 0xac8]
779ef964 8d4c2460                 lea ecx, [esp + 0x60]
779ef968 50                       push eax
779ef969 56                       push esi
779ef96a 51                       push ecx
779ef96b e8a0fcffff               call 0x779ef610
779ef970 83c40c                   add esp, 0xc
779ef973 85c0                     test eax, eax
779ef975 0f8d07010000             jge 0x779efa82
779ef97b f68424c00a000020         test byte ptr [esp + 0xac0], 0x20
779ef983 754e                     jne 0x779ef9d3
779ef985 33db                     xor ebx, ebx
779ef987 33d2                     xor edx, edx
779ef989 8a1df2cd9b77             mov bl, byte ptr [0x779bcdf2]
779ef98f 8a15f1cd9b77             mov dl, byte ptr [0x779bcdf1]
779ef995 85db                     test ebx, ebx
779ef997 c78424bc0a0000f0cd9b77   mov dword ptr [esp + 0xabc], 0x779bcdf0
779ef9a2 89542478                 mov dword ptr [esp + 0x78], edx
779ef9a6 895c2418                 mov dword ptr [esp + 0x18], ebx
779ef9aa 0f8514ffffff             jne 0x779ef8c4
779ef9b0 be57000780               mov esi, 0x80070057
779ef9b5 8d442460                 lea eax, [esp + 0x60]
779ef9b9 50                       push eax
779ef9ba e841befeff               call 0x779db800
779ef9bf 8bc6                     mov eax, esi
779ef9c1 5f                       pop edi
779ef9c2 5e                       pop esi
779ef9c3 5d                       pop ebp
779ef9c4 5b                       pop ebx
779ef9c5 81c4a00a0000             add esp, 0xaa0
779ef9cb c21800                   ret 0x18
779ef9ce b857000780               mov eax, 0x80070057
779ef9d3 5f                       pop edi
779ef9d4 5e                       pop esi
779ef9d5 5d                       pop ebp
779ef9d6 5b                       pop ebx
779ef9d7 81c4a00a0000             add esp, 0xaa0
779ef9dd c21800                   ret 0x18
779ef9e0 8b8c24c00a0000           mov ecx, dword ptr [esp + 0xac0]
779ef9e7 8b54246c                 mov edx, dword ptr [esp + 0x6c]
779ef9eb 8d442420                 lea eax, [esp + 0x20]
779ef9ef 50                       push eax
779ef9f0 8b44246c                 mov eax, dword ptr [esp + 0x6c]
779ef9f4 51                       push ecx
779ef9f5 52                       push edx
779ef9f6 50                       push eax
779ef9f7 e8d41dfdff               call 0x779c17d0
779ef9fc 8bf0                     mov esi, eax
779ef9fe 85f6                     test esi, esi
779efa00 7402                     je 0x779efa04
779efa02 7cb1                     jl 0x779ef9b5
779efa04 8b9424c00a0000           mov edx, dword ptr [esp + 0xac0]
779efa0b 8b8424c80a0000           mov eax, dword ptr [esp + 0xac8]
779efa12 8d4c2410                 lea ecx, [esp + 0x10]
779efa16 81e200000080             and edx, 0x80000000
779efa1c 51                       push ecx
779efa1d 52                       push edx
779efa1e 50                       push eax
779efa1f e8ec41fdff               call 0x779c3c10
779efa24 8bf0                     mov esi, eax
779efa26 83c40c                   add esp, 0xc
779efa29 85f6                     test esi, esi
779efa2b 7402                     je 0x779efa2f
779efa2d 7c86                     jl 0x779ef9b5
779efa2f c744247c00000000         mov dword ptr [esp + 0x7c], 0
779efa37 e9fe040000               jmp 0x779eff3a
779efa3c f6460140                 test byte ptr [esi + 1], 0x40
779efa40 8b4e08                   mov ecx, dword ptr [esi + 8]
779efa43 740f                     je 0x779efa54
779efa45 8b11                     mov edx, dword ptr [ecx]
779efa47 8b4104                   mov eax, dword ptr [ecx + 4]
779efa4a 89542468                 mov dword ptr [esp + 0x68], edx
779efa4e 8944246c                 mov dword ptr [esp + 0x6c], eax
779efa52 eb36                     jmp 0x779efa8a
779efa54 8b560c                   mov edx, dword ptr [esi + 0xc]
779efa57 894c2468                 mov dword ptr [esp + 0x68], ecx
779efa5b 8954246c                 mov dword ptr [esp + 0x6c], edx
779efa5f eb29                     jmp 0x779efa8a
779efa61 8b8424bc0a0000           mov eax, dword ptr [esp + 0xabc]
779efa68 33db                     xor ebx, ebx
779efa6a 8a5805                   mov bl, byte ptr [eax + 5]
779efa6d 85db                     test ebx, ebx
779efa6f 0f84d4030000             je 0x779efe49
779efa75 c744241400000000         mov dword ptr [esp + 0x14], 0
779efa7d e9b8040000               jmp 0x779eff3a
779efa82 66837c246007             cmp word ptr [esp + 0x60], 7
779efa88 7507                     jne 0x779efa91
779efa8a 66c74424600500           mov word ptr [esp + 0x60], 5
779efa91 8b442478                 mov eax, dword ptr [esp + 0x78]
779efa95 8d742460                 lea esi, [esp + 0x60]
779efa99 83f801                   cmp eax, 1
779efa9c 6a08                     push 8
779efa9e 7539                     jne 0x779efad9
779efaa0 8b8c24cc0a0000           mov ecx, dword ptr [esp + 0xacc]
779efaa7 6a00                     push 0
779efaa9 51                       push ecx
779efaaa 8d54246c                 lea edx, [esp + 0x6c]
779efaae 56                       push esi
779efaaf 52                       push edx
779efab0 e87bc3feff               call 0x779dbe30
779efab5 85c0                     test eax, eax
779efab7 0f8c16ffffff             jl 0x779ef9d3
779efabd 8b8c24c40a0000           mov ecx, dword ptr [esp + 0xac4]
779efac4 8b442468                 mov eax, dword ptr [esp + 0x68]
779efac8 8901                     mov dword ptr [ecx], eax
779efaca 33c0                     xor eax, eax
779efacc 5f                       pop edi
779efacd 5e                       pop esi
779eface 5d                       pop ebp
779efacf 5b                       pop ebx
779efad0 81c4a00a0000             add esp, 0xaa0
779efad6 c21800                   ret 0x18
779efad9 6a04                     push 4
779efadb 6809040000               push 0x409
779efae0 8d54246c                 lea edx, [esp + 0x6c]
779efae4 56                       push esi
779efae5 52                       push edx
779efae6 e845c3feff               call 0x779dbe30
779efaeb 85c0                     test eax, eax
779efaed 0f8ce0feffff             jl 0x779ef9d3
779efaf3 8b442468                 mov eax, dword ptr [esp + 0x68]
779efaf7 8bf8                     mov edi, eax
779efaf9 50                       push eax
779efafa 897c243c                 mov dword ptr [esp + 0x3c], edi
779efafe e88d99feff               call 0x779d9490
779efb03 66833f2d                 cmp word ptr [edi], 0x2d
779efb07 8d1447                   lea edx, [edi + eax*2]
779efb0a c744245800000000         mov dword ptr [esp + 0x58], 0
779efb12 750f                     jne 0x779efb23
779efb14 83c702                   add edi, 2
779efb17 c744245801000000         mov dword ptr [esp + 0x58], 1
779efb1f 897c2438                 mov dword ptr [esp + 0x38], edi
779efb23 8bca                     mov ecx, edx
779efb25 8bc7                     mov eax, edi
779efb27 2bcf                     sub ecx, edi
779efb29 d1f9                     sar ecx, 1
779efb2b 740c                     je 0x779efb39
779efb2d 6683382e                 cmp word ptr [eax], 0x2e
779efb31 7408                     je 0x779efb3b
779efb33 83c002                   add eax, 2
779efb36 49                       dec ecx
779efb37 75f4                     jne 0x779efb2d
779efb39 33c0                     xor eax, eax
779efb3b 85c0                     test eax, eax
779efb3d 89442444                 mov dword ptr [esp + 0x44], eax
779efb41 7405                     je 0x779efb48
779efb43 8d7002                   lea esi, [eax + 2]
779efb46 eb02                     jmp 0x779efb4a
779efb48 8bf7                     mov esi, edi
779efb4a 8bca                     mov ecx, edx
779efb4c 8bc6                     mov eax, esi
779efb4e 2bce                     sub ecx, esi
779efb50 d1f9                     sar ecx, 1
779efb52 740c                     je 0x779efb60
779efb54 66833845                 cmp word ptr [eax], 0x45
779efb58 7408                     je 0x779efb62
779efb5a 83c002                   add eax, 2
779efb5d 49                       dec ecx
779efb5e 75f4                     jne 0x779efb54
779efb60 33c0                     xor eax, eax
779efb62 85c0                     test eax, eax
779efb64 8bf8                     mov edi, eax
779efb66 7412                     je 0x779efb7a
779efb68 83c002                   add eax, 2
779efb6b 50                       push eax
779efb6c e8ff530300               call 0x77a24f70
779efb71 83c404                   add esp, 4
779efb74 8944243c                 mov dword ptr [esp + 0x3c], eax
779efb78 eb0a                     jmp 0x779efb84
779efb7a 8bfa                     mov edi, edx
779efb7c c744243c00000000         mov dword ptr [esp + 0x3c], 0
779efb84 8b442444                 mov eax, dword ptr [esp + 0x44]
779efb88 85c0                     test eax, eax
779efb8a 7425                     je 0x779efbb1
779efb8c 8b4c243c                 mov ecx, dword ptr [esp + 0x3c]
779efb90 8bc7                     mov eax, edi
779efb92 2bc6                     sub eax, esi
779efb94 8b542444                 mov edx, dword ptr [esp + 0x44]
779efb98 d1f8                     sar eax, 1
779efb9a 2bc8                     sub ecx, eax
779efb9c 894c243c                 mov dword ptr [esp + 0x3c], ecx
779efba0 8d0c00                   lea ecx, [eax + eax]
779efba3 51                       push ecx
779efba4 56                       push esi
779efba5 52                       push edx
779efba6 e8155e0300               call 0x77a259c0
779efbab 83c40c                   add esp, 0xc
779efbae 83ef02                   sub edi, 2
779efbb1 8b442438                 mov eax, dword ptr [esp + 0x38]
779efbb5 66833830                 cmp word ptr [eax], 0x30
779efbb9 750d                     jne 0x779efbc8
779efbbb 83c002                   add eax, 2
779efbbe 66833830                 cmp word ptr [eax], 0x30
779efbc2 74f7                     je 0x779efbbb
779efbc4 89442438                 mov dword ptr [esp + 0x38], eax
779efbc8 8b8c24c80a0000           mov ecx, dword ptr [esp + 0xac8]
779efbcf 8d442440                 lea eax, [esp + 0x40]
779efbd3 50                       push eax
779efbd4 6a00                     push 0
779efbd6 51                       push ecx
779efbd7 e834e1feff               call 0x779ddd10
779efbdc 8bf0                     mov esi, eax
779efbde 83c40c                   add esp, 0xc
779efbe1 85f6                     test esi, esi
779efbe3 7406                     je 0x779efbeb
779efbe5 0f8ccafdffff             jl 0x779ef9b5
779efbeb 2b7c2438                 sub edi, dword ptr [esp + 0x38]
779efbef d1ff                     sar edi, 1
779efbf1 897c2414                 mov dword ptr [esp + 0x14], edi
779efbf5 0f844b010000             je 0x779efd46
779efbfb 8b442458                 mov eax, dword ptr [esp + 0x58]
779efbff 85c0                     test eax, eax
779efc01 7429                     je 0x779efc2c
779efc03 8bbc24bc0a0000           mov edi, dword ptr [esp + 0xabc]
779efc0a 33c0                     xor eax, eax
779efc0c 8a4703                   mov al, byte ptr [edi + 3]
779efc0f 85c0                     test eax, eax
779efc11 740f                     je 0x779efc22
779efc13 807c380502               cmp byte ptr [eax + edi + 5], 2
779efc18 7408                     je 0x779efc22
779efc1a 8bd8                     mov ebx, eax
779efc1c 895c2418                 mov dword ptr [esp + 0x18], ebx
779efc20 eb11                     jmp 0x779efc33
779efc22 c744245401000000         mov dword ptr [esp + 0x54], 1
779efc2a eb07                     jmp 0x779efc33
779efc2c 8bbc24bc0a0000           mov edi, dword ptr [esp + 0xabc]
779efc33 8b742414                 mov esi, dword ptr [esp + 0x14]
779efc37 33c9                     xor ecx, ecx
779efc39 8a0c3b                   mov cl, byte ptr [ebx + edi]
779efc3c 85f6                     test esi, esi
779efc3e 894c241c                 mov dword ptr [esp + 0x1c], ecx
779efc42 0f845d010000             je 0x779efda5
779efc48 8b74243c                 mov esi, dword ptr [esp + 0x3c]
779efc4c f6c101                   test cl, 1
779efc4f 7409                     je 0x779efc5a
779efc51 33d2                     xor edx, edx
779efc53 8a543b01                 mov dl, byte ptr [ebx + edi + 1]
779efc57 8d3456                   lea esi, [esi + edx*2]
779efc5a 33c0                     xor eax, eax
779efc5c 8a443b02                 mov al, byte ptr [ebx + edi + 2]
779efc60 8bd0                     mov edx, eax
779efc62 c1e202                   shl edx, 2
779efc65 2bd0                     sub edx, eax
779efc67 f7da                     neg edx
779efc69 03f2                     add esi, edx
779efc6b 83e102                   and ecx, 2
779efc6e 894c2470                 mov dword ptr [esp + 0x70], ecx
779efc72 7422                     je 0x779efc96
779efc74 8b8424bc0a0000           mov eax, dword ptr [esp + 0xabc]
779efc7b 8bbc24bc0a0000           mov edi, dword ptr [esp + 0xabc]
779efc82 8a540304                 mov dl, byte ptr [ebx + eax + 4]
779efc86 8bca                     mov ecx, edx
779efc88 81e1ff000000             and ecx, 0xff
779efc8e 33c0                     xor eax, eax
779efc90 8a443b03                 mov al, byte ptr [ebx + edi + 3]
779efc94 eb19                     jmp 0x779efcaf
779efc96 8b8c24bc0a0000           mov ecx, dword ptr [esp + 0xabc]
779efc9d 8b442414                 mov eax, dword ptr [esp + 0x14]
779efca1 8a540b04                 mov dl, byte ptr [ebx + ecx + 4]
779efca5 8bca                     mov ecx, edx
779efca7 81e1ff000000             and ecx, 0xff
779efcad 03c6                     add eax, esi
779efcaf 03c1                     add eax, ecx
779efcb1 85c0                     test eax, eax
779efcb3 7d02                     jge 0x779efcb7
779efcb5 33c0                     xor eax, eax
779efcb7 8a5c241c                 mov bl, byte ptr [esp + 0x1c]
779efcbb 8b7c2414                 mov edi, dword ptr [esp + 0x14]
779efcbf f6c320                   test bl, 0x20
779efcc2 7553                     jne 0x779efd17
779efcc4 3bc7                     cmp eax, edi
779efcc6 7d4f                     jge 0x779efd17
779efcc8 8b5c2438                 mov ebx, dword ptr [esp + 0x38]
779efccc 66833c4335               cmp word ptr [ebx + eax*2], 0x35
779efcd1 8d0443                   lea eax, [ebx + eax*2]
779efcd4 721c                     jb 0x779efcf2
779efcd6 3bc3                     cmp eax, ebx
779efcd8 7410                     je 0x779efcea
779efcda 83e802                   sub eax, 2
779efcdd 66ff00                   inc word ptr [eax]
779efce0 6683383a                 cmp word ptr [eax], 0x3a
779efce4 750f                     jne 0x779efcf5
779efce6 3bc3                     cmp eax, ebx
779efce8 75f0                     jne 0x779efcda
779efcea 66c7003100               mov word ptr [eax], 0x31
779efcef 46                       inc esi
779efcf0 eb03                     jmp 0x779efcf5
779efcf2 83e802                   sub eax, 2
779efcf5 3bc3                     cmp eax, ebx
779efcf7 720d                     jb 0x779efd06
779efcf9 66833830                 cmp word ptr [eax], 0x30
779efcfd 7507                     jne 0x779efd06
779efcff 83e802                   sub eax, 2
779efd02 3bc3                     cmp eax, ebx
779efd04 73f3                     jae 0x779efcf9
779efd06 2bc3                     sub eax, ebx
779efd08 d1f8                     sar eax, 1
779efd0a 2bf8                     sub edi, eax
779efd0c 8d743eff                 lea esi, [esi + edi - 1]
779efd10 8d7801                   lea edi, [eax + 1]
779efd13 897c2414                 mov dword ptr [esp + 0x14], edi
779efd17 8b442470                 mov eax, dword ptr [esp + 0x70]
779efd1b 85c0                     test eax, eax
779efd1d 756f                     jne 0x779efd8e
779efd1f 03fe                     add edi, esi
779efd21 03f9                     add edi, ecx
779efd23 85ff                     test edi, edi
779efd25 7f67                     jg 0x779efd8e
779efd27 8b5c2418                 mov ebx, dword ptr [esp + 0x18]
779efd2b 8b8c24bc0a0000           mov ecx, dword ptr [esp + 0xabc]
779efd32 8a440b03                 mov al, byte ptr [ebx + ecx + 3]
779efd36 84c0                     test al, al
779efd38 7504                     jne 0x779efd3e
779efd3a 84d2                     test dl, dl
779efd3c 7454                     je 0x779efd92
779efd3e 8b442450                 mov eax, dword ptr [esp + 0x50]
779efd42 85c0                     test eax, eax
779efd44 754c                     jne 0x779efd92
779efd46 8b8c24bc0a0000           mov ecx, dword ptr [esp + 0xabc]
779efd4d 33c0                     xor eax, eax
779efd4f c744245001000000         mov dword ptr [esp + 0x50], 1
779efd57 8a4104                   mov al, byte ptr [ecx + 4]
779efd5a 85c0                     test eax, eax
779efd5c 741a                     je 0x779efd78
779efd5e 807c080502               cmp byte ptr [eax + ecx + 5], 2
779efd63 7413                     je 0x779efd78
779efd65 8bd8                     mov ebx, eax
779efd67 c744245400000000         mov dword ptr [esp + 0x54], 0
779efd6f 895c2418                 mov dword ptr [esp + 0x18], ebx
779efd73 e9b4feffff               jmp 0x779efc2c
779efd78 33db                     xor ebx, ebx
779efd7a c744245400000000         mov dword ptr [esp + 0x54], 0
779efd82 8a5902                   mov bl, byte ptr [ecx + 2]
779efd85 895c2418                 mov dword ptr [esp + 0x18], ebx
779efd89 e99efeffff               jmp 0x779efc2c
779efd8e 8b5c2418                 mov ebx, dword ptr [esp + 0x18]
779efd92 8bbc24bc0a0000           mov edi, dword ptr [esp + 0xabc]
779efd99 8b4c241c                 mov ecx, dword ptr [esp + 0x1c]
779efd9d 8974243c                 mov dword ptr [esp + 0x3c], esi
779efda1 8b742414                 mov esi, dword ptr [esp + 0x14]
779efda5 8b542438                 mov edx, dword ptr [esp + 0x38]
779efda9 89542450                 mov dword ptr [esp + 0x50], edx
779efdad 33d2                     xor edx, edx
779efdaf 8a543b03                 mov dl, byte ptr [ebx + edi + 3]
779efdb3 f6c102                   test cl, 2
779efdb6 89542434                 mov dword ptr [esp + 0x34], edx
779efdba 7415                     je 0x779efdd1
779efdbc 85f6                     test esi, esi
779efdbe 7411                     je 0x779efdd1
779efdc0 8b44243c                 mov eax, dword ptr [esp + 0x3c]
779efdc4 2bf2                     sub esi, edx
779efdc6 03c6                     add eax, esi
779efdc8 8944243c                 mov dword ptr [esp + 0x3c], eax
779efdcc e970010000               jmp 0x779eff41
779efdd1 8b44243c                 mov eax, dword ptr [esp + 0x3c]
779efdd5 03c6                     add eax, esi
779efdd7 3bd0                     cmp edx, eax
779efdd9 0f8d62010000             jge 0x779eff41
779efddf 89442434                 mov dword ptr [esp + 0x34], eax
779efde3 e959010000               jmp 0x779eff41
779efde8 83ff01                   cmp edi, 1
779efdeb 7448                     je 0x779efe35
779efded 83ff08                   cmp edi, 8
779efdf0 7512                     jne 0x779efe04
779efdf2 f6460140                 test byte ptr [esi + 1], 0x40
779efdf6 7407                     je 0x779efdff
779efdf8 8b4e08                   mov ecx, dword ptr [esi + 8]
779efdfb 8b31                     mov esi, dword ptr [ecx]
779efdfd eb28                     jmp 0x779efe27
779efdff 8b7608                   mov esi, dword ptr [esi + 8]
779efe02 eb23                     jmp 0x779efe27
779efe04 8b9424c80a0000           mov edx, dword ptr [esp + 0xac8]
779efe0b 6a08                     push 8
779efe0d 6a02                     push 2
779efe0f 52                       push edx
779efe10 8d44246c                 lea eax, [esp + 0x6c]
779efe14 56                       push esi
779efe15 50                       push eax
779efe16 e815c0feff               call 0x779dbe30
779efe1b 85c0                     test eax, eax
779efe1d 0f8cb0fbffff             jl 0x779ef9d3
779efe23 8b742468                 mov esi, dword ptr [esp + 0x68]
779efe27 56                       push esi
779efe28 8974244c                 mov dword ptr [esp + 0x4c], esi
779efe2c e85f96feff               call 0x779d9490
779efe31 85c0                     test eax, eax
779efe33 7529                     jne 0x779efe5e
779efe35 8b8c24bc0a0000           mov ecx, dword ptr [esp + 0xabc]
779efe3c 33c0                     xor eax, eax
779efe3e 8a4103                   mov al, byte ptr [ecx + 3]
779efe41 85c0                     test eax, eax
779efe43 89442418                 mov dword ptr [esp + 0x18], eax
779efe47 750f                     jne 0x779efe58
779efe49 33c0                     xor eax, eax
779efe4b 5f                       pop edi
779efe4c 5e                       pop esi
779efe4d 5d                       pop ebp
779efe4e 5b                       pop ebx
779efe4f 81c4a00a0000             add esp, 0xaa0
779efe55 c21800                   ret 0x18
779efe58 33f6                     xor esi, esi
779efe5a 89742448                 mov dword ptr [esp + 0x48], esi
779efe5e 56                       push esi
779efe5f e82c96feff               call 0x779d9490
779efe64 3dff000000               cmp eax, 0xff
779efe69 89442414                 mov dword ptr [esp + 0x14], eax
779efe6d 7e08                     jle 0x779efe77
779efe6f c7442414ff000000         mov dword ptr [esp + 0x14], 0xff
779efe77 8b442418                 mov eax, dword ptr [esp + 0x18]
779efe7b 8bb424bc0a0000           mov esi, dword ptr [esp + 0xabc]
779efe82 33db                     xor ebx, ebx
779efe84 33d2                     xor edx, edx
779efe86 8a1c30                   mov bl, byte ptr [eax + esi]
779efe89 8a543003                 mov dl, byte ptr [eax + esi + 3]
779efe8d 8bc3                     mov eax, ebx
779efe8f 8bfa                     mov edi, edx
779efe91 83e003                   and eax, 3
779efe94 897c2434                 mov dword ptr [esp + 0x34], edi
779efe98 7449                     je 0x779efee3
779efe9a 83f803                   cmp eax, 3
779efe9d 7444                     je 0x779efee3
779efe9f 8b742414                 mov esi, dword ptr [esp + 0x14]
779efea3 8bd3                     mov edx, ebx
779efea5 8b4c2448                 mov ecx, dword ptr [esp + 0x48]
779efea9 80e201                   and dl, 1
779efeac f6da                     neg dl
779efeae 1bd2                     sbb edx, edx
779efeb0 8d8424b0080000           lea eax, [esp + 0x8b0]
779efeb7 6800010000               push 0x100
779efebc 80e200                   and dl, 0
779efebf 50                       push eax
779efec0 8b8424d00a0000           mov eax, dword ptr [esp + 0xad0]
779efec7 56                       push esi
779efec8 81c200020000             add edx, 0x200
779efece 51                       push ecx
779efecf 52                       push edx
779efed0 50                       push eax
779efed1 e87a3bffff               call 0x779e3a50
779efed6 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779efedd 894c2448                 mov dword ptr [esp + 0x48], ecx
779efee1 eb04                     jmp 0x779efee7
779efee3 8b742414                 mov esi, dword ptr [esp + 0x14]
779efee7 3bf7                     cmp esi, edi
779efee9 7e4b                     jle 0x779eff36
779efeeb f6c304                   test bl, 4
779efeee 7446                     je 0x779eff36
779efef0 2bf7                     sub esi, edi
779efef2 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779efef9 8d1436                   lea edx, [esi + esi]
779efefc 8d8414b0000000           lea eax, [esp + edx + 0xb0]
779eff03 3bc1                     cmp eax, ecx
779eff05 0f83a5faffff             jae 0x779ef9b0
779eff0b 8b442448                 mov eax, dword ptr [esp + 0x48]
779eff0f 8bca                     mov ecx, edx
779eff11 8bd9                     mov ebx, ecx
779eff13 8bf0                     mov esi, eax
779eff15 8dbc24b0000000           lea edi, [esp + 0xb0]
779eff1c c1e902                   shr ecx, 2
779eff1f f3a5                     rep movsd dword ptr es:[edi], dword ptr [esi]
779eff21 8bcb                     mov ecx, ebx
779eff23 83e103                   and ecx, 3
779eff26 03c2                     add eax, edx
779eff28 8b542434                 mov edx, dword ptr [esp + 0x34]
779eff2c 89442448                 mov dword ptr [esp + 0x48], eax
779eff30 f3a4                     rep movsb byte ptr es:[edi], byte ptr [esi]
779eff32 89542414                 mov dword ptr [esp + 0x14], edx
779eff36 8b5c2418                 mov ebx, dword ptr [esp + 0x18]
779eff3a 8bbc24bc0a0000           mov edi, dword ptr [esp + 0xabc]
779eff41 03fb                     add edi, ebx
779eff43 33db                     xor ebx, ebx
779eff45 89bc2480000000           mov dword ptr [esp + 0x80], edi
779eff4c 8a1f                     mov bl, byte ptr [edi]
779eff4e 8d4705                   lea eax, [edi + 5]
779eff51 895c241c                 mov dword ptr [esp + 0x1c], ebx
779eff55 33c9                     xor ecx, ecx
779eff57 8a08                     mov cl, byte ptr [eax]
779eff59 40                       inc eax
779eff5a 83f941                   cmp ecx, 0x41
779eff5d 894c2418                 mov dword ptr [esp + 0x18], ecx
779eff61 898424bc0a0000           mov dword ptr [esp + 0xabc], eax
779eff68 0f8725170000             ja 0x779f1693
779eff6e 8bc1                     mov eax, ecx
779eff70 ff2485a0179f77           jmp dword ptr [eax*4 + 0x779f17a0]
779eff77 8b442418                 mov eax, dword ptr [esp + 0x18]
779eff7b 83c004                   add eax, 4
779eff7e 83f841                   cmp eax, 0x41
779eff81 89442418                 mov dword ptr [esp + 0x18], eax
779eff85 76e9                     jbe 0x779eff70
779eff87 e907170000               jmp 0x779f1693
779eff8c 8b442454                 mov eax, dword ptr [esp + 0x54]
779eff90 85c0                     test eax, eax
779eff92 7428                     je 0x779effbc
779eff94 8d4502                   lea eax, [ebp + 2]
779eff97 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779eff9e 3bc1                     cmp eax, ecx
779effa0 0f830afaffff             jae 0x779ef9b0
779effa6 8b542440                 mov edx, dword ptr [esp + 0x40]
779effaa c744245400000000         mov dword ptr [esp + 0x54], 0
779effb2 668b4a34                 mov cx, word ptr [edx + 0x34]
779effb6 66894d00                 mov word ptr [ebp], cx
779effba 8be8                     mov ebp, eax
779effbc 8b8c24bc0a0000           mov ecx, dword ptr [esp + 0xabc]
779effc3 33d2                     xor edx, edx
779effc5 33c0                     xor eax, eax
779effc7 8db424b0080000           lea esi, [esp + 0x8b0]
779effce 8a11                     mov dl, byte ptr [ecx]
779effd0 8a4101                   mov al, byte ptr [ecx + 1]
779effd3 41                       inc ecx
779effd4 41                       inc ecx
779effd5 898c24bc0a0000           mov dword ptr [esp + 0xabc], ecx
779effdc 8d0c00                   lea ecx, [eax + eax]
779effdf 8d440d00                 lea eax, [ebp + ecx]
779effe3 3bc6                     cmp eax, esi
779effe5 0f83c5f9ffff             jae 0x779ef9b0
779effeb 8bb424b80a0000           mov esi, dword ptr [esp + 0xab8]
779efff2 85f6                     test esi, esi
779efff4 0f84d4f9ffff             je 0x779ef9ce
779efffa 8d3456                   lea esi, [esi + edx*2]
779efffd 8bd1                     mov edx, ecx
779effff 8bfd                     mov edi, ebp
779f0001 8be8                     mov ebp, eax
779f0003 c1e902                   shr ecx, 2
779f0006 f3a5                     rep movsd dword ptr es:[edi], dword ptr [esi]
779f0008 8bca                     mov ecx, edx
779f000a 83e103                   and ecx, 3
779f000d f3a4                     rep movsb byte ptr es:[edi], byte ptr [esi]
779f000f e97f160000               jmp 0x779f1693
779f0014 8b8c24bc0a0000           mov ecx, dword ptr [esp + 0xabc]
779f001b 33c0                     xor eax, eax
779f001d 8a01                     mov al, byte ptr [ecx]
779f001f 41                       inc ecx
779f0020 03c0                     add eax, eax
779f0022 898c24bc0a0000           mov dword ptr [esp + 0xabc], ecx
779f0029 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f0030 8d540500                 lea edx, [ebp + eax]
779f0034 3bd1                     cmp edx, ecx
779f0036 0f8374f9ffff             jae 0x779ef9b0
779f003c 8b9c24bc0a0000           mov ebx, dword ptr [esp + 0xabc]
779f0043 8bc8                     mov ecx, eax
779f0045 8bfd                     mov edi, ebp
779f0047 8be9                     mov ebp, ecx
779f0049 8bf3                     mov esi, ebx
779f004b c1e902                   shr ecx, 2
779f004e f3a5                     rep movsd dword ptr es:[edi], dword ptr [esi]
779f0050 8bcd                     mov ecx, ebp
779f0052 8bea                     mov ebp, edx
779f0054 83e103                   and ecx, 3
779f0057 03d8                     add ebx, eax
779f0059 899c24bc0a0000           mov dword ptr [esp + 0xabc], ebx
779f0060 8b5c241c                 mov ebx, dword ptr [esp + 0x1c]
779f0064 f3a4                     rep movsb byte ptr es:[edi], byte ptr [esi]
779f0066 e928160000               jmp 0x779f1693
779f006b 8b44245c                 mov eax, dword ptr [esp + 0x5c]
779f006f 85c0                     test eax, eax
779f0071 0f85c1010000             jne 0x779f0238
779f0077 8b44244c                 mov eax, dword ptr [esp + 0x4c]
779f007b 85c0                     test eax, eax
779f007d 0f842e160000             je 0x779f16b1
779f0083 898424bc0a0000           mov dword ptr [esp + 0xabc], eax
779f008a c744244c00000000         mov dword ptr [esp + 0x4c], 0
779f0092 e9fc150000               jmp 0x779f1693
779f0097 8b442410                 mov eax, dword ptr [esp + 0x10]
779f009b 8d9424b0080000           lea edx, [esp + 0x8b0]
779f00a2 52                       push edx
779f00a3 83c054                   add eax, 0x54
779f00a6 55                       push ebp
779f00a7 50                       push eax
779f00a8 e853f3ffff               call 0x779ef400
779f00ad 83c40c                   add esp, 0xc
779f00b0 8d6c4500                 lea ebp, [ebp + eax*2]
779f00b4 e9da150000               jmp 0x779f1693
779f00b9 8b542410                 mov edx, dword ptr [esp + 0x10]
779f00bd 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f00c4 51                       push ecx
779f00c5 83c244                   add edx, 0x44
779f00c8 55                       push ebp
779f00c9 52                       push edx
779f00ca e831f3ffff               call 0x779ef400
779f00cf 83c40c                   add esp, 0xc
779f00d2 8d6c4500                 lea ebp, [ebp + eax*2]
779f00d6 e9b8150000               jmp 0x779f1693
779f00db 66837c24260a             cmp word ptr [esp + 0x26], 0xa
779f00e1 7235                     jb 0x779f0118
779f00e3 8d7502                   lea esi, [ebp + 2]
779f00e6 8d8424b0080000           lea eax, [esp + 0x8b0]
779f00ed 3bf0                     cmp esi, eax
779f00ef 0f83bbf8ffff             jae 0x779ef9b0
779f00f5 8b4c2426                 mov ecx, dword ptr [esp + 0x26]
779f00f9 b867666666               mov eax, 0x66666667
779f00fe 81e1ffff0000             and ecx, 0xffff
779f0104 f7e9                     imul ecx
779f0106 c1fa02                   sar edx, 2
779f0109 8bca                     mov ecx, edx
779f010b c1e91f                   shr ecx, 0x1f
779f010e 8d540a30                 lea edx, [edx + ecx + 0x30]
779f0112 66895500                 mov word ptr [ebp], dx
779f0116 8bee                     mov ebp, esi
779f0118 8d4d02                   lea ecx, [ebp + 2]
779f011b 8d8424b0080000           lea eax, [esp + 0x8b0]
779f0122 3bc8                     cmp ecx, eax
779f0124 0f8386f8ffff             jae 0x779ef9b0
779f012a 8b442426                 mov eax, dword ptr [esp + 0x26]
779f012e be0a000000               mov esi, 0xa
779f0133 25ffff0000               and eax, 0xffff
779f0138 c744247c01000000         mov dword ptr [esp + 0x7c], 1
779f0140 99                       cdq 
779f0141 f7fe                     idiv esi
779f0143 83c230                   add edx, 0x30
779f0146 66895500                 mov word ptr [ebp], dx
779f014a 8be9                     mov ebp, ecx
779f014c e942150000               jmp 0x779f1693
779f0151 8b8c24c80a0000           mov ecx, dword ptr [esp + 0xac8]
779f0158 51                       push ecx
779f0159 e8d2fcfeff               call 0x779dfe30
779f015e 85c0                     test eax, eax
779f0160 742f                     je 0x779f0191
779f0162 8b442424                 mov eax, dword ptr [esp + 0x24]
779f0166 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779f016a 8d9424b0080000           lea edx, [esp + 0x8b0]
779f0171 25ffff0000               and eax, 0xffff
779f0176 52                       push edx
779f0177 55                       push ebp
779f0178 8d94c1340d0000           lea edx, [ecx + eax*8 + 0xd34]
779f017f 52                       push edx
779f0180 e87bf2ffff               call 0x779ef400
779f0185 83c40c                   add esp, 0xc
779f0188 8d6c4500                 lea ebp, [ebp + eax*2]
779f018c e902150000               jmp 0x779f1693
779f0191 8b4c2424                 mov ecx, dword ptr [esp + 0x24]
779f0195 8b542410                 mov edx, dword ptr [esp + 0x10]
779f0199 81e1ffff0000             and ecx, 0xffff
779f019f 8d8424b0080000           lea eax, [esp + 0x8b0]
779f01a6 c1e105                   shl ecx, 5
779f01a9 50                       push eax
779f01aa 55                       push ebp
779f01ab 8d84113c070000           lea eax, [ecx + edx + 0x73c]
779f01b2 50                       push eax
779f01b3 e848f2ffff               call 0x779ef400
779f01b8 83c40c                   add esp, 0xc
779f01bb 8d6c4500                 lea ebp, [ebp + eax*2]
779f01bf e9cf140000               jmp 0x779f1693
779f01c4 8b8c24c80a0000           mov ecx, dword ptr [esp + 0xac8]
779f01cb 51                       push ecx
779f01cc e85ffcfeff               call 0x779dfe30
779f01d1 85c0                     test eax, eax
779f01d3 0f84b6020000             je 0x779f048f
779f01d9 8b442424                 mov eax, dword ptr [esp + 0x24]
779f01dd 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779f01e1 25ffff0000               and eax, 0xffff
779f01e6 8d9424b0080000           lea edx, [esp + 0x8b0]
779f01ed c1e005                   shl eax, 5
779f01f0 52                       push edx
779f01f1 55                       push ebp
779f01f2 8d9408540c0000           lea edx, [eax + ecx + 0xc54]
779f01f9 52                       push edx
779f01fa e801f2ffff               call 0x779ef400
779f01ff 83c40c                   add esp, 0xc
779f0202 8d6c4500                 lea ebp, [ebp + eax*2]
779f0206 e988140000               jmp 0x779f1693
779f020b 66837c24220c             cmp word ptr [esp + 0x22], 0xc
779f0211 0f85dc000000             jne 0x779f02f3
779f0217 66837c24261e             cmp word ptr [esp + 0x26], 0x1e
779f021d 0f85d0000000             jne 0x779f02f3
779f0223 66817c24206b07           cmp word ptr [esp + 0x20], 0x76b
779f022a 0f85c3000000             jne 0x779f02f3
779f0230 8b44245c                 mov eax, dword ptr [esp + 0x5c]
779f0234 85c0                     test eax, eax
779f0236 741a                     je 0x779f0252
779f0238 8d4502                   lea eax, [ebp + 2]
779f023b 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f0242 3bc1                     cmp eax, ecx
779f0244 0f8366f7ffff             jae 0x779ef9b0
779f024a 66c745002000             mov word ptr [ebp], 0x20
779f0250 8be8                     mov ebp, eax
779f0252 66837c242800             cmp word ptr [esp + 0x28], 0
779f0258 7536                     jne 0x779f0290
779f025a 66837c242a00             cmp word ptr [esp + 0x2a], 0
779f0260 752e                     jne 0x779f0290
779f0262 66837c242c00             cmp word ptr [esp + 0x2c], 0
779f0268 7526                     jne 0x779f0290
779f026a 66837c24220c             cmp word ptr [esp + 0x22], 0xc
779f0270 7574                     jne 0x779f02e6
779f0272 66837c24261e             cmp word ptr [esp + 0x26], 0x1e
779f0278 756c                     jne 0x779f02e6
779f027a 66817c24206b07           cmp word ptr [esp + 0x20], 0x76b
779f0281 740d                     je 0x779f0290
779f0283 c744245c00000000         mov dword ptr [esp + 0x5c], 0
779f028b e903140000               jmp 0x779f1693
779f0290 8b542410                 mov edx, dword ptr [esp + 0x10]
779f0294 8b8a880d0000             mov ecx, dword ptr [edx + 0xd88]
779f029a 8d82880d0000             lea eax, [edx + 0xd88]
779f02a0 85c9                     test ecx, ecx
779f02a2 7516                     jne 0x779f02ba
779f02a4 8b8c24c80a0000           mov ecx, dword ptr [esp + 0xac8]
779f02ab 51                       push ecx
779f02ac 50                       push eax
779f02ad 6803100000               push 0x1003
779f02b2 e8c9f2ffff               call 0x779ef580
779f02b7 83c40c                   add esp, 0xc
779f02ba 8b542410                 mov edx, dword ptr [esp + 0x10]
779f02be 8b82880d0000             mov eax, dword ptr [edx + 0xd88]
779f02c4 85c0                     test eax, eax
779f02c6 0f846e140000             je 0x779f173a
779f02cc 8b4c245c                 mov ecx, dword ptr [esp + 0x5c]
779f02d0 85c9                     test ecx, ecx
779f02d2 750b                     jne 0x779f02df
779f02d4 8b8c24bc0a0000           mov ecx, dword ptr [esp + 0xabc]
779f02db 894c244c                 mov dword ptr [esp + 0x4c], ecx
779f02df 898424bc0a0000           mov dword ptr [esp + 0xabc], eax
779f02e6 c744245c00000000         mov dword ptr [esp + 0x5c], 0
779f02ee e9a0130000               jmp 0x779f1693
779f02f3 8b542410                 mov edx, dword ptr [esp + 0x10]
779f02f7 c744247401000000         mov dword ptr [esp + 0x74], 1
779f02ff 8b8a800d0000             mov ecx, dword ptr [edx + 0xd80]
779f0305 8d82800d0000             lea eax, [edx + 0xd80]
779f030b 85c9                     test ecx, ecx
779f030d 7513                     jne 0x779f0322
779f030f 8b8c24c80a0000           mov ecx, dword ptr [esp + 0xac8]
779f0316 51                       push ecx
779f0317 50                       push eax
779f0318 6a1f                     push 0x1f
779f031a e861f2ffff               call 0x779ef580
779f031f 83c40c                   add esp, 0xc
779f0322 8b542410                 mov edx, dword ptr [esp + 0x10]
779f0326 8b82800d0000             mov eax, dword ptr [edx + 0xd80]
779f032c 85c0                     test eax, eax
779f032e 0f8406140000             je 0x779f173a
779f0334 8b8c24bc0a0000           mov ecx, dword ptr [esp + 0xabc]
779f033b 66837c242800             cmp word ptr [esp + 0x28], 0
779f0341 894c244c                 mov dword ptr [esp + 0x4c], ecx
779f0345 898424bc0a0000           mov dword ptr [esp + 0xabc], eax
779f034c 7514                     jne 0x779f0362
779f034e 66837c242a00             cmp word ptr [esp + 0x2a], 0
779f0354 750c                     jne 0x779f0362
779f0356 66837c242c00             cmp word ptr [esp + 0x2c], 0
779f035c 0f8431130000             je 0x779f1693
779f0362 c744245c01000000         mov dword ptr [esp + 0x5c], 1
779f036a e924130000               jmp 0x779f1693
779f036f 8b542410                 mov edx, dword ptr [esp + 0x10]
779f0373 8b8a800d0000             mov ecx, dword ptr [edx + 0xd80]
779f0379 8d82800d0000             lea eax, [edx + 0xd80]
779f037f 85c9                     test ecx, ecx
779f0381 7513                     jne 0x779f0396
779f0383 8b8c24c80a0000           mov ecx, dword ptr [esp + 0xac8]
779f038a 51                       push ecx
779f038b 50                       push eax
779f038c 6a1f                     push 0x1f
779f038e e8edf1ffff               call 0x779ef580
779f0393 83c40c                   add esp, 0xc
779f0396 8b542410                 mov edx, dword ptr [esp + 0x10]
779f039a 8b82800d0000             mov eax, dword ptr [edx + 0xd80]
779f03a0 85c0                     test eax, eax
779f03a2 0f8492130000             je 0x779f173a
779f03a8 8b8c24bc0a0000           mov ecx, dword ptr [esp + 0xabc]
779f03af 898424bc0a0000           mov dword ptr [esp + 0xabc], eax
779f03b6 894c244c                 mov dword ptr [esp + 0x4c], ecx
779f03ba e9d4120000               jmp 0x779f1693
779f03bf 8b542410                 mov edx, dword ptr [esp + 0x10]
779f03c3 8b8a840d0000             mov ecx, dword ptr [edx + 0xd84]
779f03c9 8d82840d0000             lea eax, [edx + 0xd84]
779f03cf 85c9                     test ecx, ecx
779f03d1 7513                     jne 0x779f03e6
779f03d3 8b8c24c80a0000           mov ecx, dword ptr [esp + 0xac8]
779f03da 51                       push ecx
779f03db 50                       push eax
779f03dc 6a20                     push 0x20
779f03de e89df1ffff               call 0x779ef580
779f03e3 83c40c                   add esp, 0xc
779f03e6 8b542410                 mov edx, dword ptr [esp + 0x10]
779f03ea 8b82840d0000             mov eax, dword ptr [edx + 0xd84]
779f03f0 85c0                     test eax, eax
779f03f2 0f8442130000             je 0x779f173a
779f03f8 8b8c24bc0a0000           mov ecx, dword ptr [esp + 0xabc]
779f03ff 898424bc0a0000           mov dword ptr [esp + 0xabc], eax
779f0406 894c244c                 mov dword ptr [esp + 0x4c], ecx
779f040a e984120000               jmp 0x779f1693
779f040f 8b542410                 mov edx, dword ptr [esp + 0x10]
779f0413 8b8a8c0d0000             mov ecx, dword ptr [edx + 0xd8c]
779f0419 8d828c0d0000             lea eax, [edx + 0xd8c]
779f041f 85c9                     test ecx, ecx
779f0421 7511                     jne 0x779f0434
779f0423 8b8c24c80a0000           mov ecx, dword ptr [esp + 0xac8]
779f042a 51                       push ecx
779f042b 50                       push eax
779f042c e8aff0ffff               call 0x779ef4e0
779f0431 83c408                   add esp, 8
779f0434 8b542410                 mov edx, dword ptr [esp + 0x10]
779f0438 8b828c0d0000             mov eax, dword ptr [edx + 0xd8c]
779f043e 85c0                     test eax, eax
779f0440 0f84f4120000             je 0x779f173a
779f0446 8b8c24bc0a0000           mov ecx, dword ptr [esp + 0xabc]
779f044d 898424bc0a0000           mov dword ptr [esp + 0xabc], eax
779f0454 894c244c                 mov dword ptr [esp + 0x4c], ecx
779f0458 e936120000               jmp 0x779f1693
779f045d 8b442424                 mov eax, dword ptr [esp + 0x24]
779f0461 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779f0465 25ffff0000               and eax, 0xffff
779f046a 8d9424b0080000           lea edx, [esp + 0x8b0]
779f0471 c1e005                   shl eax, 5
779f0474 52                       push edx
779f0475 55                       push ebp
779f0476 8d94083c070000           lea edx, [eax + ecx + 0x73c]
779f047d 52                       push edx
779f047e e87defffff               call 0x779ef400
779f0483 83c40c                   add esp, 0xc
779f0486 8d6c4500                 lea ebp, [ebp + eax*2]
779f048a e904120000               jmp 0x779f1693
779f048f 8b4c2424                 mov ecx, dword ptr [esp + 0x24]
779f0493 8b542410                 mov edx, dword ptr [esp + 0x10]
779f0497 81e1ffff0000             and ecx, 0xffff
779f049d 8d8424b0080000           lea eax, [esp + 0x8b0]
779f04a4 c1e106                   shl ecx, 6
779f04a7 50                       push eax
779f04a8 55                       push ebp
779f04a9 8d84117c050000           lea eax, [ecx + edx + 0x57c]
779f04b0 50                       push eax
779f04b1 e84aefffff               call 0x779ef400
779f04b6 83c40c                   add esp, 0xc
779f04b9 8d6c4500                 lea ebp, [ebp + eax*2]
779f04bd e9d1110000               jmp 0x779f1693
779f04c2 66837c24220a             cmp word ptr [esp + 0x22], 0xa
779f04c8 7235                     jb 0x779f04ff
779f04ca 8d7502                   lea esi, [ebp + 2]
779f04cd 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f04d4 3bf1                     cmp esi, ecx
779f04d6 0f83d4f4ffff             jae 0x779ef9b0
779f04dc 8b4c2422                 mov ecx, dword ptr [esp + 0x22]
779f04e0 b867666666               mov eax, 0x66666667
779f04e5 81e1ffff0000             and ecx, 0xffff
779f04eb f7e9                     imul ecx
779f04ed c1fa02                   sar edx, 2
779f04f0 8bc2                     mov eax, edx
779f04f2 c1e81f                   shr eax, 0x1f
779f04f5 8d4c0230                 lea ecx, [edx + eax + 0x30]
779f04f9 66894d00                 mov word ptr [ebp], cx
779f04fd 8bee                     mov ebp, esi
779f04ff 8d4d02                   lea ecx, [ebp + 2]
779f0502 8d9424b0080000           lea edx, [esp + 0x8b0]
779f0509 3bca                     cmp ecx, edx
779f050b 0f839ff4ffff             jae 0x779ef9b0
779f0511 8b442422                 mov eax, dword ptr [esp + 0x22]
779f0515 be0a000000               mov esi, 0xa
779f051a 25ffff0000               and eax, 0xffff
779f051f 99                       cdq 
779f0520 f7fe                     idiv esi
779f0522 83c230                   add edx, 0x30
779f0525 66895500                 mov word ptr [ebp], dx
779f0529 8be9                     mov ebp, ecx
779f052b e963110000               jmp 0x779f1693
779f0530 f68424c00a000008         test byte ptr [esp + 0xac0], 8
779f0538 742c                     je 0x779f0566
779f053a 8b4c2422                 mov ecx, dword ptr [esp + 0x22]
779f053e 8d8424b0080000           lea eax, [esp + 0x8b0]
779f0545 81e1ffff0000             and ecx, 0xffff
779f054b 50                       push eax
779f054c 55                       push ebp
779f054d 8b148ddc8b9b77           mov edx, dword ptr [ecx*4 + 0x779b8bdc]
779f0554 52                       push edx
779f0555 e8a6eeffff               call 0x779ef400
779f055a 83c40c                   add esp, 0xc
779f055d 8d6c4500                 lea ebp, [ebp + eax*2]
779f0561 e92d110000               jmp 0x779f1693
779f0566 8b8424c80a0000           mov eax, dword ptr [esp + 0xac8]
779f056d 50                       push eax
779f056e e8bdf8feff               call 0x779dfe30
779f0573 85c0                     test eax, eax
779f0575 0f8408010000             je 0x779f0683
779f057b 8b542422                 mov edx, dword ptr [esp + 0x22]
779f057f 8b442410                 mov eax, dword ptr [esp + 0x10]
779f0583 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f058a 81e2ffff0000             and edx, 0xffff
779f0590 51                       push ecx
779f0591 55                       push ebp
779f0592 8d8cd0ec0b0000           lea ecx, [eax + edx*8 + 0xbec]
779f0599 51                       push ecx
779f059a e861eeffff               call 0x779ef400
779f059f 83c40c                   add esp, 0xc
779f05a2 8d6c4500                 lea ebp, [ebp + eax*2]
779f05a6 e9e8100000               jmp 0x779f1693
779f05ab f68424c00a000008         test byte ptr [esp + 0xac0], 8
779f05b3 7415                     je 0x779f05ca
779f05b5 8b442422                 mov eax, dword ptr [esp + 0x22]
779f05b9 25ffff0000               and eax, 0xffff
779f05be 8b0485dc8b9b77           mov eax, dword ptr [eax*4 + 0x779b8bdc]
779f05c5 e92f050000               jmp 0x779f0af9
779f05ca 837c247c01               cmp dword ptr [esp + 0x7c], 1
779f05cf 7544                     jne 0x779f0615
779f05d1 8b8424c80a0000           mov eax, dword ptr [esp + 0xac8]
779f05d8 25ff030000               and eax, 0x3ff
779f05dd 83f801                   cmp eax, 1
779f05e0 7433                     je 0x779f0615
779f05e2 8b542410                 mov edx, dword ptr [esp + 0x10]
779f05e6 8d8c2484000000           lea ecx, [esp + 0x84]
779f05ed 51                       push ecx
779f05ee 8b4208                   mov eax, dword ptr [edx + 8]
779f05f1 50                       push eax
779f05f2 e8d915fdff               call 0x779c1bd0
779f05f7 8b842484000000           mov eax, dword ptr [esp + 0x84]
779f05fe 85c0                     test eax, eax
779f0600 7413                     je 0x779f0615
779f0602 8b4c2422                 mov ecx, dword ptr [esp + 0x22]
779f0606 81e1ffff0000             and ecx, 0xffff
779f060c 8b4488fc                 mov eax, dword ptr [eax + ecx*4 - 4]
779f0610 e9e4040000               jmp 0x779f0af9
779f0615 8b9424c80a0000           mov edx, dword ptr [esp + 0xac8]
779f061c 52                       push edx
779f061d e80ef8feff               call 0x779dfe30
779f0622 85c0                     test eax, eax
779f0624 741c                     je 0x779f0642
779f0626 8b442422                 mov eax, dword ptr [esp + 0x22]
779f062a 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779f062e 25ffff0000               and eax, 0xffff
779f0633 c1e006                   shl eax, 6
779f0636 8d8408b4080000           lea eax, [eax + ecx + 0x8b4]
779f063d e9b7040000               jmp 0x779f0af9
779f0642 8b542422                 mov edx, dword ptr [esp + 0x22]
779f0646 8b442410                 mov eax, dword ptr [esp + 0x10]
779f064a 81e2ffff0000             and edx, 0xffff
779f0650 c1e206                   shl edx, 6
779f0653 8d440230                 lea eax, [edx + eax + 0x30]
779f0657 e99d040000               jmp 0x779f0af9
779f065c 8a8c24c00a0000           mov cl, byte ptr [esp + 0xac0]
779f0663 33c0                     xor eax, eax
779f0665 f6c108                   test cl, 8
779f0668 7411                     je 0x779f067b
779f066a 8b542422                 mov edx, dword ptr [esp + 0x22]
779f066e 81e2ffff0000             and edx, 0xffff
779f0674 8b0495dc8b9b77           mov eax, dword ptr [edx*4 + 0x779b8bdc]
779f067b 85c0                     test eax, eax
779f067d 0f8576040000             jne 0x779f0af9
779f0683 8b442422                 mov eax, dword ptr [esp + 0x22]
779f0687 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779f068b 25ffff0000               and eax, 0xffff
779f0690 8d9424b0080000           lea edx, [esp + 0x8b0]
779f0697 c1e005                   shl eax, 5
779f069a 52                       push edx
779f069b 55                       push ebp
779f069c 8d940850030000           lea edx, [eax + ecx + 0x350]
779f06a3 52                       push edx
779f06a4 e857edffff               call 0x779ef400
779f06a9 83c40c                   add esp, 0xc
779f06ac 8d6c4500                 lea ebp, [ebp + eax*2]
779f06b0 e9de0f0000               jmp 0x779f1693
779f06b5 8a8c24c00a0000           mov cl, byte ptr [esp + 0xac0]
779f06bc 33c0                     xor eax, eax
779f06be f6c108                   test cl, 8
779f06c1 7410                     je 0x779f06d3
779f06c3 8b442422                 mov eax, dword ptr [esp + 0x22]
779f06c7 25ffff0000               and eax, 0xffff
779f06cc 8b0485dc8b9b77           mov eax, dword ptr [eax*4 + 0x779b8bdc]
779f06d3 85c0                     test eax, eax
779f06d5 0f851e040000             jne 0x779f0af9
779f06db 8b442422                 mov eax, dword ptr [esp + 0x22]
779f06df 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779f06e3 25ffff0000               and eax, 0xffff
779f06e8 8d9424b0080000           lea edx, [esp + 0x8b0]
779f06ef c1e006                   shl eax, 6
779f06f2 52                       push edx
779f06f3 55                       push ebp
779f06f4 8d540830                 lea edx, [eax + ecx + 0x30]
779f06f8 52                       push edx
779f06f9 e802edffff               call 0x779ef400
779f06fe 83c40c                   add esp, 0xc
779f0701 8d6c4500                 lea ebp, [ebp + eax*2]
779f0705 e9890f0000               jmp 0x779f1693
779f070a 8b442474                 mov eax, dword ptr [esp + 0x74]
779f070e 85c0                     test eax, eax
779f0710 0f842a010000             je 0x779f0840
779f0716 8b442410                 mov eax, dword ptr [esp + 0x10]
779f071a 8b542420                 mov edx, dword ptr [esp + 0x20]
779f071e c744247400000000         mov dword ptr [esp + 0x74], 0
779f0726 0fbf88780d0000           movsx ecx, word ptr [eax + 0xd78]
779f072d 8bc2                     mov eax, edx
779f072f 25ffff0000               and eax, 0xffff
779f0734 8d719d                   lea esi, [ecx - 0x63]
779f0737 3bc6                     cmp eax, esi
779f0739 7c0e                     jl 0x779f0749
779f073b 3bc1                     cmp eax, ecx
779f073d 0f8e01010000             jle 0x779f0844
779f0743 eb04                     jmp 0x779f0749
779f0745 8b542420                 mov edx, dword ptr [esp + 0x20]
779f0749 81e2ffff0000             and edx, 0xffff
779f074f b81f85eb51               mov eax, 0x51eb851f
779f0754 8bca                     mov ecx, edx
779f0756 c744247400000000         mov dword ptr [esp + 0x74], 0
779f075e f7e9                     imul ecx
779f0760 c1fa05                   sar edx, 5
779f0763 8bca                     mov ecx, edx
779f0765 c1e91f                   shr ecx, 0x1f
779f0768 03d1                     add edx, ecx
779f076a 8bf2                     mov esi, edx
779f076c 8b9424c80a0000           mov edx, dword ptr [esp + 0xac8]
779f0773 52                       push edx
779f0774 e887f8feff               call 0x779e0000
779f0779 85c0                     test eax, eax
779f077b 747e                     je 0x779f07fb
779f077d 8b8424c00a0000           mov eax, dword ptr [esp + 0xac0]
779f0784 a880                     test al, 0x80
779f0786 7513                     jne 0x779f079b
779f0788 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779f078c 6683b97e0d000007         cmp word ptr [ecx + 0xd7e], 7
779f0794 7565                     jne 0x779f07fb
779f0796 f6c401                   test ah, 1
779f0799 7560                     jne 0x779f07fb
779f079b 8b4c2420                 mov ecx, dword ptr [esp + 0x20]
779f079f b81f85eb51               mov eax, 0x51eb851f
779f07a4 81e1ffff0000             and ecx, 0xffff
779f07aa 81c11f020000             add ecx, 0x21f
779f07b0 f7e9                     imul ecx
779f07b2 c1fa05                   sar edx, 5
779f07b5 8bc2                     mov eax, edx
779f07b7 c1e81f                   shr eax, 0x1f
779f07ba 03d0                     add edx, eax
779f07bc 8bf2                     mov esi, edx
779f07be 83fe64                   cmp esi, 0x64
779f07c1 7c38                     jl 0x779f07fb
779f07c3 8d4d0a                   lea ecx, [ebp + 0xa]
779f07c6 8d9424b0080000           lea edx, [esp + 0x8b0]
779f07cd 3bca                     cmp ecx, edx
779f07cf 0f83dbf1ffff             jae 0x779ef9b0
779f07d5 b81f85eb51               mov eax, 0x51eb851f
779f07da 83c502                   add ebp, 2
779f07dd f7ee                     imul esi
779f07df c1fa05                   sar edx, 5
779f07e2 8bc2                     mov eax, edx
779f07e4 c1e81f                   shr eax, 0x1f
779f07e7 8d4c0230                 lea ecx, [edx + eax + 0x30]
779f07eb 8bc6                     mov eax, esi
779f07ed 66894dfe                 mov word ptr [ebp - 2], cx
779f07f1 b964000000               mov ecx, 0x64
779f07f6 99                       cdq 
779f07f7 f7f9                     idiv ecx
779f07f9 8bf2                     mov esi, edx
779f07fb 8d5508                   lea edx, [ebp + 8]
779f07fe 8d8424b0080000           lea eax, [esp + 0x8b0]
779f0805 3bd0                     cmp edx, eax
779f0807 0f83a3f1ffff             jae 0x779ef9b0
779f080d b867666666               mov eax, 0x66666667
779f0812 83c502                   add ebp, 2
779f0815 f7ee                     imul esi
779f0817 c1fa02                   sar edx, 2
779f081a 8bca                     mov ecx, edx
779f081c 8bc6                     mov eax, esi
779f081e c1e91f                   shr ecx, 0x1f
779f0821 8d540a30                 lea edx, [edx + ecx + 0x30]
779f0825 b90a000000               mov ecx, 0xa
779f082a 668955fe                 mov word ptr [ebp - 2], dx
779f082e 99                       cdq 
779f082f f7f9                     idiv ecx
779f0831 83c230                   add edx, 0x30
779f0834 66895500                 mov word ptr [ebp], dx
779f0838 83c502                   add ebp, 2
779f083b e9cafeffff               jmp 0x779f070a
779f0840 8b542420                 mov edx, dword ptr [esp + 0x20]
779f0844 8bc2                     mov eax, edx
779f0846 b964000000               mov ecx, 0x64
779f084b 25ffff0000               and eax, 0xffff
779f0850 99                       cdq 
779f0851 f7f9                     idiv ecx
779f0853 8bf2                     mov esi, edx
779f0855 8b9424c80a0000           mov edx, dword ptr [esp + 0xac8]
779f085c 52                       push edx
779f085d e89ef7feff               call 0x779e0000
779f0862 85c0                     test eax, eax
779f0864 7436                     je 0x779f089c
779f0866 8b8424c00a0000           mov eax, dword ptr [esp + 0xac0]
779f086d a880                     test al, 0x80
779f086f 7513                     jne 0x779f0884
779f0871 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779f0875 6683b97e0d000007         cmp word ptr [ecx + 0xd7e], 7
779f087d 751d                     jne 0x779f089c
779f087f f6c401                   test ah, 1
779f0882 7518                     jne 0x779f089c
779f0884 8b442420                 mov eax, dword ptr [esp + 0x20]
779f0888 b964000000               mov ecx, 0x64
779f088d 25ffff0000               and eax, 0xffff
779f0892 051f020000               add eax, 0x21f
779f0897 99                       cdq 
779f0898 f7f9                     idiv ecx
779f089a 8bf2                     mov esi, edx
779f089c 8d5504                   lea edx, [ebp + 4]
779f089f 8d8424b0080000           lea eax, [esp + 0x8b0]
779f08a6 3bd0                     cmp edx, eax
779f08a8 0f8302f1ffff             jae 0x779ef9b0
779f08ae b867666666               mov eax, 0x66666667
779f08b3 83c502                   add ebp, 2
779f08b6 f7ee                     imul esi
779f08b8 c1fa02                   sar edx, 2
779f08bb 8bca                     mov ecx, edx
779f08bd 8bc6                     mov eax, esi
779f08bf c1e91f                   shr ecx, 0x1f
779f08c2 8d540a30                 lea edx, [edx + ecx + 0x30]
779f08c6 b90a000000               mov ecx, 0xa
779f08cb 668955fe                 mov word ptr [ebp - 2], dx
779f08cf 99                       cdq 
779f08d0 f7f9                     idiv ecx
779f08d2 83c230                   add edx, 0x30
779f08d5 66895500                 mov word ptr [ebp], dx
779f08d9 83c502                   add ebp, 2
779f08dc e9b20d0000               jmp 0x779f1693
779f08e1 66837c24280a             cmp word ptr [esp + 0x28], 0xa
779f08e7 7235                     jb 0x779f091e
779f08e9 8d7502                   lea esi, [ebp + 2]
779f08ec 8d9424b0080000           lea edx, [esp + 0x8b0]
779f08f3 3bf2                     cmp esi, edx
779f08f5 0f83b5f0ffff             jae 0x779ef9b0
779f08fb 8b4c2428                 mov ecx, dword ptr [esp + 0x28]
779f08ff b867666666               mov eax, 0x66666667
779f0904 81e1ffff0000             and ecx, 0xffff
779f090a f7e9                     imul ecx
779f090c c1fa02                   sar edx, 2
779f090f 8bc2                     mov eax, edx
779f0911 c1e81f                   shr eax, 0x1f
779f0914 8d4c0230                 lea ecx, [edx + eax + 0x30]
779f0918 66894d00                 mov word ptr [ebp], cx
779f091c 8bee                     mov ebp, esi
779f091e 8d4d02                   lea ecx, [ebp + 2]
779f0921 8d9424b0080000           lea edx, [esp + 0x8b0]
779f0928 3bca                     cmp ecx, edx
779f092a 0f8380f0ffff             jae 0x779ef9b0
779f0930 8b442428                 mov eax, dword ptr [esp + 0x28]
779f0934 be0a000000               mov esi, 0xa
779f0939 25ffff0000               and eax, 0xffff
779f093e 99                       cdq 
779f093f f7fe                     idiv esi
779f0941 83c230                   add edx, 0x30
779f0944 66895500                 mov word ptr [ebp], dx
779f0948 8be9                     mov ebp, ecx
779f094a e9440d0000               jmp 0x779f1693
779f094f 8b4c2428                 mov ecx, dword ptr [esp + 0x28]
779f0953 81e1ffff0000             and ecx, 0xffff
779f0959 83f90c                   cmp ecx, 0xc
779f095c 7e05                     jle 0x779f0963
779f095e 83e90c                   sub ecx, 0xc
779f0961 eb09                     jmp 0x779f096c
779f0963 85c9                     test ecx, ecx
779f0965 7505                     jne 0x779f096c
779f0967 b90c000000               mov ecx, 0xc
779f096c 837c241821               cmp dword ptr [esp + 0x18], 0x21
779f0971 7405                     je 0x779f0978
779f0973 83f90a                   cmp ecx, 0xa
779f0976 7c2b                     jl 0x779f09a3
779f0978 8d7502                   lea esi, [ebp + 2]
779f097b 8d8424b0080000           lea eax, [esp + 0x8b0]
779f0982 3bf0                     cmp esi, eax
779f0984 0f8326f0ffff             jae 0x779ef9b0
779f098a b867666666               mov eax, 0x66666667
779f098f f7e9                     imul ecx
779f0991 c1fa02                   sar edx, 2
779f0994 8bc2                     mov eax, edx
779f0996 c1e81f                   shr eax, 0x1f
779f0999 8d540230                 lea edx, [edx + eax + 0x30]
779f099d 66895500                 mov word ptr [ebp], dx
779f09a1 8bee                     mov ebp, esi
779f09a3 8d7502                   lea esi, [ebp + 2]
779f09a6 8d8424b0080000           lea eax, [esp + 0x8b0]
779f09ad 3bf0                     cmp esi, eax
779f09af 0f83fbefffff             jae 0x779ef9b0
779f09b5 8bc1                     mov eax, ecx
779f09b7 b90a000000               mov ecx, 0xa
779f09bc 99                       cdq 
779f09bd f7f9                     idiv ecx
779f09bf 83c230                   add edx, 0x30
779f09c2 66895500                 mov word ptr [ebp], dx
779f09c6 8bee                     mov ebp, esi
779f09c8 e9c60c0000               jmp 0x779f1693
779f09cd 66837c242a0a             cmp word ptr [esp + 0x2a], 0xa
779f09d3 7235                     jb 0x779f0a0a
779f09d5 8d7502                   lea esi, [ebp + 2]
779f09d8 8d9424b0080000           lea edx, [esp + 0x8b0]
779f09df 3bf2                     cmp esi, edx
779f09e1 0f83c9efffff             jae 0x779ef9b0
779f09e7 8b4c242a                 mov ecx, dword ptr [esp + 0x2a]
779f09eb b867666666               mov eax, 0x66666667
779f09f0 81e1ffff0000             and ecx, 0xffff
779f09f6 f7e9                     imul ecx
779f09f8 c1fa02                   sar edx, 2
779f09fb 8bc2                     mov eax, edx
779f09fd c1e81f                   shr eax, 0x1f
779f0a00 8d4c0230                 lea ecx, [edx + eax + 0x30]
779f0a04 66894d00                 mov word ptr [ebp], cx
779f0a08 8bee                     mov ebp, esi
779f0a0a 8d4d02                   lea ecx, [ebp + 2]
779f0a0d 8d9424b0080000           lea edx, [esp + 0x8b0]
779f0a14 3bca                     cmp ecx, edx
779f0a16 0f8394efffff             jae 0x779ef9b0
779f0a1c 8b44242a                 mov eax, dword ptr [esp + 0x2a]
779f0a20 be0a000000               mov esi, 0xa
779f0a25 25ffff0000               and eax, 0xffff
779f0a2a 99                       cdq 
779f0a2b f7fe                     idiv esi
779f0a2d 83c230                   add edx, 0x30
779f0a30 66895500                 mov word ptr [ebp], dx
779f0a34 8be9                     mov ebp, ecx
779f0a36 e9580c0000               jmp 0x779f1693
779f0a3b 66837c242c0a             cmp word ptr [esp + 0x2c], 0xa
779f0a41 7235                     jb 0x779f0a78
779f0a43 8d7502                   lea esi, [ebp + 2]
779f0a46 8d8424b0080000           lea eax, [esp + 0x8b0]
779f0a4d 3bf0                     cmp esi, eax
779f0a4f 0f835befffff             jae 0x779ef9b0
779f0a55 8b4c242c                 mov ecx, dword ptr [esp + 0x2c]
779f0a59 b867666666               mov eax, 0x66666667
779f0a5e 81e1ffff0000             and ecx, 0xffff
779f0a64 f7e9                     imul ecx
779f0a66 c1fa02                   sar edx, 2
779f0a69 8bca                     mov ecx, edx
779f0a6b c1e91f                   shr ecx, 0x1f
779f0a6e 8d540a30                 lea edx, [edx + ecx + 0x30]
779f0a72 66895500                 mov word ptr [ebp], dx
779f0a76 8bee                     mov ebp, esi
779f0a78 8d4d02                   lea ecx, [ebp + 2]
779f0a7b 8d8424b0080000           lea eax, [esp + 0x8b0]
779f0a82 3bc8                     cmp ecx, eax
779f0a84 0f8326efffff             jae 0x779ef9b0
779f0a8a 8b44242c                 mov eax, dword ptr [esp + 0x2c]
779f0a8e be0a000000               mov esi, 0xa
779f0a93 25ffff0000               and eax, 0xffff
779f0a98 99                       cdq 
779f0a99 f7fe                     idiv esi
779f0a9b 83c230                   add edx, 0x30
779f0a9e 66895500                 mov word ptr [ebp], dx
779f0aa2 8be9                     mov ebp, ecx
779f0aa4 e9ea0b0000               jmp 0x779f1693
779f0aa9 8d7502                   lea esi, [ebp + 2]
779f0aac 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f0ab3 3bf1                     cmp esi, ecx
779f0ab5 0f83f5eeffff             jae 0x779ef9b0
779f0abb 8b4c2422                 mov ecx, dword ptr [esp + 0x22]
779f0abf b856555555               mov eax, 0x55555556
779f0ac4 81e1ffff0000             and ecx, 0xffff
779f0aca 49                       dec ecx
779f0acb f7e9                     imul ecx
779f0acd 8bc2                     mov eax, edx
779f0acf c1e81f                   shr eax, 0x1f
779f0ad2 8d4c0231                 lea ecx, [edx + eax + 0x31]
779f0ad6 66894d00                 mov word ptr [ebp], cx
779f0ada 8bee                     mov ebp, esi
779f0adc e9b20b0000               jmp 0x779f1693
779f0ae1 66837c24280c             cmp word ptr [esp + 0x28], 0xc
779f0ae7 7309                     jae 0x779f0af2
779f0ae9 8b542410                 mov edx, dword ptr [esp + 0x10]
779f0aed 8d4214                   lea eax, [edx + 0x14]
779f0af0 eb07                     jmp 0x779f0af9
779f0af2 8b442410                 mov eax, dword ptr [esp + 0x10]
779f0af6 83c02c                   add eax, 0x2c
779f0af9 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f0b00 51                       push ecx
779f0b01 55                       push ebp
779f0b02 50                       push eax
779f0b03 e8f8e8ffff               call 0x779ef400
779f0b08 83c40c                   add esp, 0xc
779f0b0b 8d6c4500                 lea ebp, [ebp + eax*2]
779f0b0f e97f0b0000               jmp 0x779f1693
779f0b14 8d5504                   lea edx, [ebp + 4]
779f0b17 8d8424b0080000           lea eax, [esp + 0x8b0]
779f0b1e 3bd0                     cmp edx, eax
779f0b20 0f838aeeffff             jae 0x779ef9b0
779f0b26 66837c24280c             cmp word ptr [esp + 0x28], 0xc
779f0b2c 1ac9                     sbb cl, cl
779f0b2e 83c502                   add ebp, 2
779f0b31 80e1f1                   and cl, 0xf1
779f0b34 80c150                   add cl, 0x50
779f0b37 83c502                   add ebp, 2
779f0b3a 660fbed1                 movsx dx, cl
779f0b3e 668955fc                 mov word ptr [ebp - 4], dx
779f0b42 66c745fe4d00             mov word ptr [ebp - 2], 0x4d
779f0b48 e9460b0000               jmp 0x779f1693
779f0b4d 8d4504                   lea eax, [ebp + 4]
779f0b50 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f0b57 3bc1                     cmp eax, ecx
779f0b59 0f8351eeffff             jae 0x779ef9b0
779f0b5f 66837c24280c             cmp word ptr [esp + 0x28], 0xc
779f0b65 1ad2                     sbb dl, dl
779f0b67 83c502                   add ebp, 2
779f0b6a 80e2f1                   and dl, 0xf1
779f0b6d 80c270                   add dl, 0x70
779f0b70 83c502                   add ebp, 2
779f0b73 660fbec2                 movsx ax, dl
779f0b77 668945fc                 mov word ptr [ebp - 4], ax
779f0b7b 66c745fe6d00             mov word ptr [ebp - 2], 0x6d
779f0b81 e90d0b0000               jmp 0x779f1693
779f0b86 8d4502                   lea eax, [ebp + 2]
779f0b89 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f0b90 3bc1                     cmp eax, ecx
779f0b92 0f8318eeffff             jae 0x779ef9b0
779f0b98 66837c24280c             cmp word ptr [esp + 0x28], 0xc
779f0b9e 1ad2                     sbb dl, dl
779f0ba0 80e2f1                   and dl, 0xf1
779f0ba3 80c250                   add dl, 0x50
779f0ba6 660fbeca                 movsx cx, dl
779f0baa 66894d00                 mov word ptr [ebp], cx
779f0bae 8be8                     mov ebp, eax
779f0bb0 e9de0a0000               jmp 0x779f1693
779f0bb5 8d4502                   lea eax, [ebp + 2]
779f0bb8 8d9424b0080000           lea edx, [esp + 0x8b0]
779f0bbf 3bc2                     cmp eax, edx
779f0bc1 0f83e9edffff             jae 0x779ef9b0
779f0bc7 66837c24280c             cmp word ptr [esp + 0x28], 0xc
779f0bcd 1ac9                     sbb cl, cl
779f0bcf 80e1f1                   and cl, 0xf1
779f0bd2 80c170                   add cl, 0x70
779f0bd5 660fbed1                 movsx dx, cl
779f0bd9 66895500                 mov word ptr [ebp], dx
779f0bdd 8be8                     mov ebp, eax
779f0bdf e9af0a0000               jmp 0x779f1693
779f0be4 8d4d02                   lea ecx, [ebp + 2]
779f0be7 8d8424b0080000           lea eax, [esp + 0x8b0]
779f0bee 3bc8                     cmp ecx, eax
779f0bf0 0f83baedffff             jae 0x779ef9b0
779f0bf6 66837c24280c             cmp word ptr [esp + 0x28], 0xc
779f0bfc 7316                     jae 0x779f0c14
779f0bfe 8b542410                 mov edx, dword ptr [esp + 0x10]
779f0c02 8d4214                   lea eax, [edx + 0x14]
779f0c05 668b5214                 mov dx, word ptr [edx + 0x14]
779f0c09 66895500                 mov word ptr [ebp], dx
779f0c0d 8be9                     mov ebp, ecx
779f0c0f e97f0a0000               jmp 0x779f1693
779f0c14 8b442410                 mov eax, dword ptr [esp + 0x10]
779f0c18 83c02c                   add eax, 0x2c
779f0c1b 668b10                   mov dx, word ptr [eax]
779f0c1e 66895500                 mov word ptr [ebp], dx
779f0c22 8be9                     mov ebp, ecx
779f0c24 e96a0a0000               jmp 0x779f1693
779f0c29 8b4c2430                 mov ecx, dword ptr [esp + 0x30]
779f0c2d 81e1ffff0000             and ecx, 0xffff
779f0c33 83f964                   cmp ecx, 0x64
779f0c36 0f8c3f010000             jl 0x779f0d7b
779f0c3c 8d7502                   lea esi, [ebp + 2]
779f0c3f 8d8424b0080000           lea eax, [esp + 0x8b0]
779f0c46 3bf0                     cmp esi, eax
779f0c48 0f8362edffff             jae 0x779ef9b0
779f0c4e b81f85eb51               mov eax, 0x51eb851f
779f0c53 f7e9                     imul ecx
779f0c55 c1fa05                   sar edx, 5
779f0c58 8bc2                     mov eax, edx
779f0c5a c1e81f                   shr eax, 0x1f
779f0c5d 8d540230                 lea edx, [edx + eax + 0x30]
779f0c61 8bc1                     mov eax, ecx
779f0c63 66895500                 mov word ptr [ebp], dx
779f0c67 b964000000               mov ecx, 0x64
779f0c6c 99                       cdq 
779f0c6d f7f9                     idiv ecx
779f0c6f 8bee                     mov ebp, esi
779f0c71 8bca                     mov ecx, edx
779f0c73 e908010000               jmp 0x779f0d80
779f0c78 8b442420                 mov eax, dword ptr [esp + 0x20]
779f0c7c 8d9424b0080000           lea edx, [esp + 0x8b0]
779f0c83 25ffff0000               and eax, 0xffff
779f0c88 52                       push edx
779f0c89 99                       cdq 
779f0c8a b964000000               mov ecx, 0x64
779f0c8f 55                       push ebp
779f0c90 f7f9                     idiv ecx
779f0c92 6a01                     push 1
779f0c94 6a02                     push 2
779f0c96 52                       push edx
779f0c97 e8a4e7ffff               call 0x779ef440
779f0c9c 83c414                   add esp, 0x14
779f0c9f 8d6c4500                 lea ebp, [ebp + eax*2]
779f0ca3 e9eb090000               jmp 0x779f1693
779f0ca8 8b8424bc0a0000           mov eax, dword ptr [esp + 0xabc]
779f0caf 33c9                     xor ecx, ecx
779f0cb1 8a08                     mov cl, byte ptr [eax]
779f0cb3 40                       inc eax
779f0cb4 85c9                     test ecx, ecx
779f0cb6 898424bc0a0000           mov dword ptr [esp + 0xabc], eax
779f0cbd 750b                     jne 0x779f0cca
779f0cbf 8b542410                 mov edx, dword ptr [esp + 0x10]
779f0cc3 0fbf8a7a0d0000           movsx ecx, word ptr [edx + 0xd7a]
779f0cca 8d7502                   lea esi, [ebp + 2]
779f0ccd 8d8424b0080000           lea eax, [esp + 0x8b0]
779f0cd4 3bf0                     cmp esi, eax
779f0cd6 0f83d4ecffff             jae 0x779ef9b0
779f0cdc 8b442424                 mov eax, dword ptr [esp + 0x24]
779f0ce0 25ffff0000               and eax, 0xffff
779f0ce5 2bc1                     sub eax, ecx
779f0ce7 b907000000               mov ecx, 7
779f0cec 83c008                   add eax, 8
779f0cef 99                       cdq 
779f0cf0 f7f9                     idiv ecx
779f0cf2 83c231                   add edx, 0x31
779f0cf5 66895500                 mov word ptr [ebp], dx
779f0cf9 8bee                     mov ebp, esi
779f0cfb e993090000               jmp 0x779f1693
779f0d00 8b9424bc0a0000           mov edx, dword ptr [esp + 0xabc]
779f0d07 33c9                     xor ecx, ecx
779f0d09 8a0a                     mov cl, byte ptr [edx]
779f0d0b 42                       inc edx
779f0d0c 85c9                     test ecx, ecx
779f0d0e 750b                     jne 0x779f0d1b
779f0d10 8b442410                 mov eax, dword ptr [esp + 0x10]
779f0d14 0fbf887a0d0000           movsx ecx, word ptr [eax + 0xd7a]
779f0d1b 33c0                     xor eax, eax
779f0d1d 8a02                     mov al, byte ptr [edx]
779f0d1f 42                       inc edx
779f0d20 85c0                     test eax, eax
779f0d22 899424bc0a0000           mov dword ptr [esp + 0xabc], edx
779f0d29 750b                     jne 0x779f0d36
779f0d2b 8b542410                 mov edx, dword ptr [esp + 0x10]
779f0d2f 0fbf827c0d0000           movsx eax, word ptr [edx + 0xd7c]
779f0d36 8b9424c00a0000           mov edx, dword ptr [esp + 0xac0]
779f0d3d 52                       push edx
779f0d3e 8b9424cc0a0000           mov edx, dword ptr [esp + 0xacc]
779f0d45 52                       push edx
779f0d46 50                       push eax
779f0d47 51                       push ecx
779f0d48 8b4c2430                 mov ecx, dword ptr [esp + 0x30]
779f0d4c 8b542434                 mov edx, dword ptr [esp + 0x34]
779f0d50 83ec14                   sub esp, 0x14
779f0d53 8bc4                     mov eax, esp
779f0d55 8908                     mov dword ptr [eax], ecx
779f0d57 8b4c244c                 mov ecx, dword ptr [esp + 0x4c]
779f0d5b 895004                   mov dword ptr [eax + 4], edx
779f0d5e 8b542450                 mov edx, dword ptr [esp + 0x50]
779f0d62 894808                   mov dword ptr [eax + 8], ecx
779f0d65 668b4c2454               mov cx, word ptr [esp + 0x54]
779f0d6a 89500c                   mov dword ptr [eax + 0xc], edx
779f0d6d 66894810                 mov word ptr [eax + 0x10], cx
779f0d71 e85ad9ffff               call 0x779ee6d0
779f0d76 83c424                   add esp, 0x24
779f0d79 8bc8                     mov ecx, eax
779f0d7b 83f90a                   cmp ecx, 0xa
779f0d7e 7c37                     jl 0x779f0db7
779f0d80 8d7502                   lea esi, [ebp + 2]
779f0d83 8d9424b0080000           lea edx, [esp + 0x8b0]
779f0d8a 3bf2                     cmp esi, edx
779f0d8c 0f831eecffff             jae 0x779ef9b0
779f0d92 b867666666               mov eax, 0x66666667
779f0d97 f7e9                     imul ecx
779f0d99 c1fa02                   sar edx, 2
779f0d9c 8bc2                     mov eax, edx
779f0d9e c1e81f                   shr eax, 0x1f
779f0da1 8d540230                 lea edx, [edx + eax + 0x30]
779f0da5 8bc1                     mov eax, ecx
779f0da7 66895500                 mov word ptr [ebp], dx
779f0dab b90a000000               mov ecx, 0xa
779f0db0 99                       cdq 
779f0db1 f7f9                     idiv ecx
779f0db3 8bee                     mov ebp, esi
779f0db5 8bca                     mov ecx, edx
779f0db7 8d4502                   lea eax, [ebp + 2]
779f0dba 8d9424b0080000           lea edx, [esp + 0x8b0]
779f0dc1 3bc2                     cmp eax, edx
779f0dc3 0f83e7ebffff             jae 0x779ef9b0
779f0dc9 83c130                   add ecx, 0x30
779f0dcc 66894d00                 mov word ptr [ebp], cx
779f0dd0 8be8                     mov ebp, eax
779f0dd2 e9bc080000               jmp 0x779f1693
779f0dd7 8b442410                 mov eax, dword ptr [esp + 0x10]
779f0ddb 05880d0000               add eax, 0xd88
779f0de0 833800                   cmp dword ptr [eax], 0
779f0de3 7516                     jne 0x779f0dfb
779f0de5 8b8c24c80a0000           mov ecx, dword ptr [esp + 0xac8]
779f0dec 51                       push ecx
779f0ded 50                       push eax
779f0dee 6803100000               push 0x1003
779f0df3 e888e7ffff               call 0x779ef580
779f0df8 83c40c                   add esp, 0xc
779f0dfb 8b542410                 mov edx, dword ptr [esp + 0x10]
779f0dff 8b82880d0000             mov eax, dword ptr [edx + 0xd88]
779f0e05 85c0                     test eax, eax
779f0e07 0f842d090000             je 0x779f173a
779f0e0d 8b8c24bc0a0000           mov ecx, dword ptr [esp + 0xabc]
779f0e14 898424bc0a0000           mov dword ptr [esp + 0xabc], eax
779f0e1b 894c244c                 mov dword ptr [esp + 0x4c], ecx
779f0e1f e96f080000               jmp 0x779f1693
779f0e24 8bbc24c80a0000           mov edi, dword ptr [esp + 0xac8]
779f0e2b 33f6                     xor esi, esi
779f0e2d 57                       push edi
779f0e2e e84df0feff               call 0x779dfe80
779f0e33 85c0                     test eax, eax
779f0e35 746d                     je 0x779f0ea4
779f0e37 8b542420                 mov edx, dword ptr [esp + 0x20]
779f0e3b 8b4c2428                 mov ecx, dword ptr [esp + 0x28]
779f0e3f 8b442424                 mov eax, dword ptr [esp + 0x24]
779f0e43 89942488000000           mov dword ptr [esp + 0x88], edx
779f0e4a 8b54242c                 mov edx, dword ptr [esp + 0x2c]
779f0e4e 898c2490000000           mov dword ptr [esp + 0x90], ecx
779f0e55 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779f0e59 89942494000000           mov dword ptr [esp + 0x94], edx
779f0e60 8984248c000000           mov dword ptr [esp + 0x8c], eax
779f0e67 668b442430               mov ax, word ptr [esp + 0x30]
779f0e6c 8d942488000000           lea edx, [esp + 0x88]
779f0e73 51                       push ecx
779f0e74 52                       push edx
779f0e75 66898424a0000000         mov word ptr [esp + 0xa0], ax
779f0e7d e8ee5afdff               call 0x779c6970
779f0e82 83c408                   add esp, 8
779f0e85 85c0                     test eax, eax
779f0e87 0f8c23010000             jl 0x779f0fb0
779f0e8d 8b4c2418                 mov ecx, dword ptr [esp + 0x18]
779f0e91 8d14c1                   lea edx, [ecx + eax*8]
779f0e94 8b442410                 mov eax, dword ptr [esp + 0x10]
779f0e98 8bb49090070000           mov esi, dword ptr [eax + edx*4 + 0x790]
779f0e9f e90c010000               jmp 0x779f0fb0
779f0ea4 57                       push edi
779f0ea5 e856f0feff               call 0x779dff00
779f0eaa 85c0                     test eax, eax
779f0eac 0f848e000000             je 0x779f0f40
779f0eb2 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779f0eb6 8b81740d0000             mov eax, dword ptr [ecx + 0xd74]
779f0ebc 85c0                     test eax, eax
779f0ebe 7434                     je 0x779f0ef4
779f0ec0 8b442418                 mov eax, dword ptr [esp + 0x18]
779f0ec4 83f828                   cmp eax, 0x28
779f0ec7 0f86e3000000             jbe 0x779f0fb0
779f0ecd 66817c24207807           cmp word ptr [esp + 0x20], 0x778
779f0ed4 730e                     jae 0x779f0ee4
779f0ed6 8bd1                     mov edx, ecx
779f0ed8 8bb48280070000           mov esi, dword ptr [edx + eax*4 + 0x780]
779f0edf e9cc000000               jmp 0x779f0fb0
779f0ee4 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779f0ee8 8bb48190070000           mov esi, dword ptr [ecx + eax*4 + 0x790]
779f0eef e9bc000000               jmp 0x779f0fb0
779f0ef4 8bbc24bc0a0000           mov edi, dword ptr [esp + 0xabc]
779f0efb 803f00                   cmp byte ptr [edi], 0
779f0efe 0f85ac000000             jne 0x779f0fb0
779f0f04 33c9                     xor ecx, ecx
779f0f06 33d2                     xor edx, edx
779f0f08 8a4f02                   mov cl, byte ptr [edi + 2]
779f0f0b 8a5701                   mov dl, byte ptr [edi + 1]
779f0f0e 33c0                     xor eax, eax
779f0f10 85c9                     test ecx, ecx
779f0f12 7e1c                     jle 0x779f0f30
779f0f14 8b9c24b80a0000           mov ebx, dword ptr [esp + 0xab8]
779f0f1b 8d1453                   lea edx, [ebx + edx*2]
779f0f1e 66833a20                 cmp word ptr [edx], 0x20
779f0f22 7508                     jne 0x779f0f2c
779f0f24 40                       inc eax
779f0f25 83c202                   add edx, 2
779f0f28 3bc1                     cmp eax, ecx
779f0f2a 7cf2                     jl 0x779f0f1e
779f0f2c 8b5c241c                 mov ebx, dword ptr [esp + 0x1c]
779f0f30 3bc1                     cmp eax, ecx
779f0f32 757c                     jne 0x779f0fb0
779f0f34 83c703                   add edi, 3
779f0f37 89bc24bc0a0000           mov dword ptr [esp + 0xabc], edi
779f0f3e eb70                     jmp 0x779f0fb0
779f0f40 57                       push edi
779f0f41 e87aeffeff               call 0x779dfec0
779f0f46 85c0                     test eax, eax
779f0f48 7423                     je 0x779f0f6d
779f0f4a 837c241829               cmp dword ptr [esp + 0x18], 0x29
779f0f4f 765f                     jbe 0x779f0fb0
779f0f51 8b542410                 mov edx, dword ptr [esp + 0x10]
779f0f55 6683ba7e0d000005         cmp word ptr [edx + 0xd7e], 5
779f0f5d 7507                     jne 0x779f0f66
779f0f5f be60d09b77               mov esi, 0x779bd060
779f0f64 eb4a                     jmp 0x779f0fb0
779f0f66 be68d09b77               mov esi, 0x779bd068
779f0f6b eb43                     jmp 0x779f0fb0
779f0f6d 57                       push edi
779f0f6e e88df0feff               call 0x779e0000
779f0f73 85c0                     test eax, eax
779f0f75 7439                     je 0x779f0fb0
779f0f77 8b442410                 mov eax, dword ptr [esp + 0x10]
779f0f7b 6683b87e0d000007         cmp word ptr [eax + 0xd7e], 7
779f0f83 7514                     jne 0x779f0f99
779f0f85 8b8c24c00a0000           mov ecx, dword ptr [esp + 0xac0]
779f0f8c f6c501                   test ch, 1
779f0f8f 7508                     jne 0x779f0f99
779f0f91 8bb03c080000             mov esi, dword ptr [eax + 0x83c]
779f0f97 eb17                     jmp 0x779f0fb0
779f0f99 f68424c00a000080         test byte ptr [esp + 0xac0], 0x80
779f0fa1 7408                     je 0x779f0fab
779f0fa3 8bb03c080000             mov esi, dword ptr [eax + 0x83c]
779f0fa9 eb05                     jmp 0x779f0fb0
779f0fab bee00aa477               mov esi, 0x77a40ae0
779f0fb0 85f6                     test esi, esi
779f0fb2 0f84db060000             je 0x779f1693
779f0fb8 8d8424b0080000           lea eax, [esp + 0x8b0]
779f0fbf 50                       push eax
779f0fc0 55                       push ebp
779f0fc1 56                       push esi
779f0fc2 e839e4ffff               call 0x779ef400
779f0fc7 83c40c                   add esp, 0xc
779f0fca 8d6c4500                 lea ebp, [ebp + eax*2]
779f0fce e9c0060000               jmp 0x779f1693
779f0fd3 8b4c2418                 mov ecx, dword ptr [esp + 0x18]
779f0fd7 8b9c24c80a0000           mov ebx, dword ptr [esp + 0xac8]
779f0fde 53                       push ebx
779f0fdf be04000000               mov esi, 4
779f0fe4 8d79d6                   lea edi, [ecx - 0x2a]
779f0fe7 e894eefeff               call 0x779dfe80
779f0fec 85c0                     test eax, eax
779f0fee 0f8480000000             je 0x779f1074
779f0ff4 8b542420                 mov edx, dword ptr [esp + 0x20]
779f0ff8 8b4c2428                 mov ecx, dword ptr [esp + 0x28]
779f0ffc 8b442424                 mov eax, dword ptr [esp + 0x24]
779f1000 8994249c000000           mov dword ptr [esp + 0x9c], edx
779f1007 8b54242c                 mov edx, dword ptr [esp + 0x2c]
779f100b 898c24a4000000           mov dword ptr [esp + 0xa4], ecx
779f1012 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779f1016 899424a8000000           mov dword ptr [esp + 0xa8], edx
779f101d 898424a0000000           mov dword ptr [esp + 0xa0], eax
779f1024 668b442430               mov ax, word ptr [esp + 0x30]
779f1029 8d94249c000000           lea edx, [esp + 0x9c]
779f1030 51                       push ecx
779f1031 52                       push edx
779f1032 66898424b4000000         mov word ptr [esp + 0xb4], ax
779f103a e83159fdff               call 0x779c6970
779f103f 83c408                   add esp, 8
779f1042 85c0                     test eax, eax
779f1044 7c20                     jl 0x779f1066
779f1046 8b4c2410                 mov ecx, dword ptr [esp + 0x10]
779f104a c1e005                   shl eax, 5
779f104d 0fbf94081c080000         movsx edx, word ptr [eax + ecx + 0x81c]
779f1055 8b442420                 mov eax, dword ptr [esp + 0x20]
779f1059 25ffff0000               and eax, 0xffff
779f105e 2bc2                     sub eax, edx
779f1060 40                       inc eax
779f1061 e99a000000               jmp 0x779f1100
779f1066 8b442420                 mov eax, dword ptr [esp + 0x20]
779f106a 25ffff0000               and eax, 0xffff
779f106f e98c000000               jmp 0x779f1100
779f1074 53                       push ebx
779f1075 e886eefeff               call 0x779dff00
779f107a 85c0                     test eax, eax
779f107c 743d                     je 0x779f10bb
779f107e 8b442410                 mov eax, dword ptr [esp + 0x10]
779f1082 8b88740d0000             mov ecx, dword ptr [eax + 0xd74]
779f1088 8b442420                 mov eax, dword ptr [esp + 0x20]
779f108c 85c9                     test ecx, ecx
779f108e 7424                     je 0x779f10b4
779f1090 663d7807                 cmp ax, 0x778
779f1094 7312                     jae 0x779f10a8
779f1096 25ffff0000               and eax, 0xffff
779f109b b978070000               mov ecx, 0x778
779f10a0 2bc8                     sub ecx, eax
779f10a2 894c2438                 mov dword ptr [esp + 0x38], ecx
779f10a6 eb5c                     jmp 0x779f1104
779f10a8 25ffff0000               and eax, 0xffff
779f10ad 2d77070000               sub eax, 0x777
779f10b2 eb4c                     jmp 0x779f1100
779f10b4 25ffff0000               and eax, 0xffff
779f10b9 eb45                     jmp 0x779f1100
779f10bb 53                       push ebx
779f10bc e8ffedfeff               call 0x779dfec0
779f10c1 85c0                     test eax, eax
779f10c3 743f                     je 0x779f1104
779f10c5 8b442420                 mov eax, dword ptr [esp + 0x20]
779f10c9 8b4c2418                 mov ecx, dword ptr [esp + 0x18]
779f10cd 25ffff0000               and eax, 0xffff
779f10d2 83f92b                   cmp ecx, 0x2b
779f10d5 751a                     jne 0x779f10f1
779f10d7 051d090000               add eax, 0x91d
779f10dc b964000000               mov ecx, 0x64
779f10e1 99                       cdq 
779f10e2 f7f9                     idiv ecx
779f10e4 be02000000               mov esi, 2
779f10e9 8bfe                     mov edi, esi
779f10eb 89542438                 mov dword ptr [esp + 0x38], edx
779f10ef eb13                     jmp 0x779f1104
779f10f1 be05000000               mov esi, 5
779f10f6 bf01000000               mov edi, 1
779f10fb 051d090000               add eax, 0x91d
779f1100 89442438                 mov dword ptr [esp + 0x38], eax
779f1104 8b442438                 mov eax, dword ptr [esp + 0x38]
779f1108 8d9424b0080000           lea edx, [esp + 0x8b0]
779f110f 52                       push edx
779f1110 55                       push ebp
779f1111 57                       push edi
779f1112 56                       push esi
779f1113 50                       push eax
779f1114 e827e3ffff               call 0x779ef440
779f1119 8b5c2430                 mov ebx, dword ptr [esp + 0x30]
779f111d 83c414                   add esp, 0x14
779f1120 8d6c4500                 lea ebp, [ebp + eax*2]
779f1124 e96a050000               jmp 0x779f1693
779f1129 8b442440                 mov eax, dword ptr [esp + 0x40]
779f112d 8db424b0080000           lea esi, [esp + 0x8b0]
779f1134 8b4810                   mov ecx, dword ptr [eax + 0x10]
779f1137 d1e1                     shl ecx, 1
779f1139 8d540d00                 lea edx, [ebp + ecx]
779f113d 3bd6                     cmp edx, esi
779f113f 0f836be8ffff             jae 0x779ef9b0
779f1145 8d7018                   lea esi, [eax + 0x18]
779f1148 8bc1                     mov eax, ecx
779f114a 8bfd                     mov edi, ebp
779f114c c1e902                   shr ecx, 2
779f114f f3a5                     rep movsd dword ptr es:[edi], dword ptr [esi]
779f1151 8bc8                     mov ecx, eax
779f1153 83e103                   and ecx, 3
779f1156 f3a4                     rep movsb byte ptr es:[edi], byte ptr [esi]
779f1158 8b4c2440                 mov ecx, dword ptr [esp + 0x40]
779f115c 8b5110                   mov edx, dword ptr [ecx + 0x10]
779f115f 8d6c5500                 lea ebp, [ebp + edx*2]
779f1163 e92b050000               jmp 0x779f1693
779f1168 8d4502                   lea eax, [ebp + 2]
779f116b 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f1172 3bc1                     cmp eax, ecx
779f1174 0f8336e8ffff             jae 0x779ef9b0
779f117a 8b542440                 mov edx, dword ptr [esp + 0x40]
779f117e 668b4a34                 mov cx, word ptr [edx + 0x34]
779f1182 66894d00                 mov word ptr [ebp], cx
779f1186 8be8                     mov ebp, eax
779f1188 e906050000               jmp 0x779f1693
779f118d f6c701                   test bh, 1
779f1190 741f                     je 0x779f11b1
779f1192 8d4502                   lea eax, [ebp + 2]
779f1195 8d9424b0080000           lea edx, [esp + 0x8b0]
779f119c 3bc2                     cmp eax, edx
779f119e 0f830ce8ffff             jae 0x779ef9b0
779f11a4 66c745002e00             mov word ptr [ebp], 0x2e
779f11aa 8be8                     mov ebp, eax
779f11ac e9e2040000               jmp 0x779f1693
779f11b1 8b442454                 mov eax, dword ptr [esp + 0x54]
779f11b5 85c0                     test eax, eax
779f11b7 7428                     je 0x779f11e1
779f11b9 8d4502                   lea eax, [ebp + 2]
779f11bc 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f11c3 3bc1                     cmp eax, ecx
779f11c5 0f83e5e7ffff             jae 0x779ef9b0
779f11cb 8b542440                 mov edx, dword ptr [esp + 0x40]
779f11cf c744245400000000         mov dword ptr [esp + 0x54], 0
779f11d7 668b4a34                 mov cx, word ptr [edx + 0x34]
779f11db 66894d00                 mov word ptr [ebp], cx
779f11df 8be8                     mov ebp, eax
779f11e1 8b442434                 mov eax, dword ptr [esp + 0x34]
779f11e5 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f11ec 8d544502                 lea edx, [ebp + eax*2 + 2]
779f11f0 3bd1                     cmp edx, ecx
779f11f2 0f83b8e7ffff             jae 0x779ef9b0
779f11f8 85c0                     test eax, eax
779f11fa 7e37                     jle 0x779f1233
779f11fc 8b742414                 mov esi, dword ptr [esp + 0x14]
779f1200 8b542450                 mov edx, dword ptr [esp + 0x50]
779f1204 8bc8                     mov ecx, eax
779f1206 85f6                     test esi, esi
779f1208 7411                     je 0x779f121b
779f120a 668b02                   mov ax, word ptr [edx]
779f120d 4e                       dec esi
779f120e 83c202                   add edx, 2
779f1211 89742414                 mov dword ptr [esp + 0x14], esi
779f1215 89542450                 mov dword ptr [esp + 0x50], edx
779f1219 eb05                     jmp 0x779f1220
779f121b b830000000               mov eax, 0x30
779f1220 8b7c2434                 mov edi, dword ptr [esp + 0x34]
779f1224 66894500                 mov word ptr [ebp], ax
779f1228 83c502                   add ebp, 2
779f122b 4f                       dec edi
779f122c 49                       dec ecx
779f122d 897c2434                 mov dword ptr [esp + 0x34], edi
779f1231 75d3                     jne 0x779f1206
779f1233 8d4502                   lea eax, [ebp + 2]
779f1236 8d9424b0080000           lea edx, [esp + 0x8b0]
779f123d 3bc2                     cmp eax, edx
779f123f 0f836be7ffff             jae 0x779ef9b0
779f1245 8b4c2440                 mov ecx, dword ptr [esp + 0x40]
779f1249 f6c308                   test bl, 8
779f124c 7406                     je 0x779f1254
779f124e 668b5136                 mov dx, word ptr [ecx + 0x36]
779f1252 eb04                     jmp 0x779f1258
779f1254 668b512c                 mov dx, word ptr [ecx + 0x2c]
779f1258 83e3fb                   and ebx, 0xfffffffb
779f125b 66895500                 mov word ptr [ebp], dx
779f125f 80cf01                   or bh, 1
779f1262 8be8                     mov ebp, eax
779f1264 895c241c                 mov dword ptr [esp + 0x1c], ebx
779f1268 e926040000               jmp 0x779f1693
779f126d 8d7d02                   lea edi, [ebp + 2]
779f1270 8d8424b0080000           lea eax, [esp + 0x8b0]
779f1277 3bf8                     cmp edi, eax
779f1279 0f8331e7ffff             jae 0x779ef9b0
779f127f 8b442418                 mov eax, dword ptr [esp + 0x18]
779f1283 66c745004500             mov word ptr [ebp], 0x45
779f1289 83c002                   add eax, 2
779f128c 89442418                 mov dword ptr [esp + 0x18], eax
779f1290 eb18                     jmp 0x779f12aa
779f1292 8d7d02                   lea edi, [ebp + 2]
779f1295 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f129c 3bf9                     cmp edi, ecx
779f129e 0f830ce7ffff             jae 0x779ef9b0
779f12a4 66c745006500             mov word ptr [ebp], 0x65
779f12aa 8b4c243c                 mov ecx, dword ptr [esp + 0x3c]
779f12ae 85c9                     test ecx, ecx
779f12b0 7d26                     jge 0x779f12d8
779f12b2 8d4702                   lea eax, [edi + 2]
779f12b5 8d9424b0080000           lea edx, [esp + 0x8b0]
779f12bc 3bc2                     cmp eax, edx
779f12be 0f83ece6ffff             jae 0x779ef9b0
779f12c4 66c7072d00               mov word ptr [edi], 0x2d
779f12c9 8bf8                     mov edi, eax
779f12cb 8bc1                     mov eax, ecx
779f12cd 99                       cdq 
779f12ce 33c2                     xor eax, edx
779f12d0 2bc2                     sub eax, edx
779f12d2 8944243c                 mov dword ptr [esp + 0x3c], eax
779f12d6 eb20                     jmp 0x779f12f8
779f12d8 837c241839               cmp dword ptr [esp + 0x18], 0x39
779f12dd 7519                     jne 0x779f12f8
779f12df 8d4702                   lea eax, [edi + 2]
779f12e2 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f12e9 3bc1                     cmp eax, ecx
779f12eb 0f83bfe6ffff             jae 0x779ef9b0
779f12f1 66c7072b00               mov word ptr [edi], 0x2b
779f12f6 8bf8                     mov edi, eax
779f12f8 8b8424bc0a0000           mov eax, dword ptr [esp + 0xabc]
779f12ff 33d2                     xor edx, edx
779f1301 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f1308 8a10                     mov dl, byte ptr [eax]
779f130a 40                       inc eax
779f130b 8bf2                     mov esi, edx
779f130d 898424bc0a0000           mov dword ptr [esp + 0xabc], eax
779f1314 8d0477                   lea eax, [edi + esi*2]
779f1317 3bc1                     cmp eax, ecx
779f1319 0f8391e6ffff             jae 0x779ef9b0
779f131f 8b54243c                 mov edx, dword ptr [esp + 0x3c]
779f1323 6a0a                     push 0xa
779f1325 57                       push edi
779f1326 52                       push edx
779f1327 e814460300               call 0x77a25940
779f132c 83c40c                   add esp, 0xc
779f132f 57                       push edi
779f1330 e83b3b0300               call 0x77a24e70
779f1335 8be8                     mov ebp, eax
779f1337 83c404                   add esp, 4
779f133a 2bf5                     sub esi, ebp
779f133c 85f6                     test esi, esi
779f133e 7e2c                     jle 0x779f136c
779f1340 8d442d00                 lea eax, [ebp + ebp]
779f1344 8d1c77                   lea ebx, [edi + esi*2]
779f1347 50                       push eax
779f1348 57                       push edi
779f1349 53                       push ebx
779f134a e871460300               call 0x77a259c0
779f134f 83c40c                   add esp, 0xc
779f1352 85f6                     test esi, esi
779f1354 7610                     jbe 0x779f1366
779f1356 8bce                     mov ecx, esi
779f1358 b830003000               mov eax, 0x300030
779f135d d1e9                     shr ecx, 1
779f135f f3ab                     rep stosd dword ptr es:[edi], eax
779f1361 13c9                     adc ecx, ecx
779f1363 66f3ab                   rep stosw word ptr es:[edi], ax
779f1366 8bfb                     mov edi, ebx
779f1368 8b5c241c                 mov ebx, dword ptr [esp + 0x1c]
779f136c 8d2c6f                   lea ebp, [edi + ebp*2]
779f136f e91f030000               jmp 0x779f1693
779f1374 8b8424bc0a0000           mov eax, dword ptr [esp + 0xabc]
779f137b 33d2                     xor edx, edx
779f137d 8a10                     mov dl, byte ptr [eax]
779f137f 40                       inc eax
779f1380 898424bc0a0000           mov dword ptr [esp + 0xabc], eax
779f1387 8d8424b0080000           lea eax, [esp + 0x8b0]
779f138e 8d4c5500                 lea ecx, [ebp + edx*2]
779f1392 89542458                 mov dword ptr [esp + 0x58], edx
779f1396 3bc8                     cmp ecx, eax
779f1398 0f8312e6ffff             jae 0x779ef9b0
779f139e f6c304                   test bl, 4
779f13a1 743a                     je 0x779f13dd
779f13a3 8b7c2440                 mov edi, dword ptr [esp + 0x40]
779f13a7 c744244403000000         mov dword ptr [esp + 0x44], 3
779f13af f6c318                   test bl, 0x18
779f13b2 668b4f2e                 mov cx, word ptr [edi + 0x2e]
779f13b6 66894c2470               mov word ptr [esp + 0x70], cx
779f13bb 7424                     je 0x779f13e1
779f13bd f6c310                   test bl, 0x10
779f13c0 7409                     je 0x779f13cb
779f13c2 8b473c                   mov eax, dword ptr [edi + 0x3c]
779f13c5 89442444                 mov dword ptr [esp + 0x44], eax
779f13c9 eb16                     jmp 0x779f13e1
779f13cb 8b4f48                   mov ecx, dword ptr [edi + 0x48]
779f13ce 668b4738                 mov ax, word ptr [edi + 0x38]
779f13d2 894c2444                 mov dword ptr [esp + 0x44], ecx
779f13d6 6689442470               mov word ptr [esp + 0x70], ax
779f13db eb04                     jmp 0x779f13e1
779f13dd 8b7c2440                 mov edi, dword ptr [esp + 0x40]
779f13e1 8b8c2480000000           mov ecx, dword ptr [esp + 0x80]
779f13e8 33c0                     xor eax, eax
779f13ea 8a4103                   mov al, byte ptr [ecx + 3]
779f13ed 8b4c2434                 mov ecx, dword ptr [esp + 0x34]
779f13f1 3bc8                     cmp ecx, eax
779f13f3 7e08                     jle 0x779f13fd
779f13f5 2bc8                     sub ecx, eax
779f13f7 03d1                     add edx, ecx
779f13f9 89542458                 mov dword ptr [esp + 0x58], edx
779f13fd 85d2                     test edx, edx
779f13ff 0f8e8e020000             jle 0x779f1693
779f1405 8b4c2414                 mov ecx, dword ptr [esp + 0x14]
779f1409 8b742434                 mov esi, dword ptr [esp + 0x34]
779f140d 8b5c2470                 mov ebx, dword ptr [esp + 0x70]
779f1411 eb04                     jmp 0x779f1417
779f1413 8b7c2440                 mov edi, dword ptr [esp + 0x40]
779f1417 85c9                     test ecx, ecx
779f1419 7e7a                     jle 0x779f1495
779f141b 8b442454                 mov eax, dword ptr [esp + 0x54]
779f141f 85c0                     test eax, eax
779f1421 7424                     je 0x779f1447
779f1423 8d4502                   lea eax, [ebp + 2]
779f1426 8d9424b0080000           lea edx, [esp + 0x8b0]
779f142d 3bc2                     cmp eax, edx
779f142f 0f837be5ffff             jae 0x779ef9b0
779f1435 668b5734                 mov dx, word ptr [edi + 0x34]
779f1439 c744245400000000         mov dword ptr [esp + 0x54], 0
779f1441 66895500                 mov word ptr [ebp], dx
779f1445 8be8                     mov ebp, eax
779f1447 8b54241c                 mov edx, dword ptr [esp + 0x1c]
779f144b f6c202                   test dl, 2
779f144e 750a                     jne 0x779f145a
779f1450 8b44243c                 mov eax, dword ptr [esp + 0x3c]
779f1454 03c1                     add eax, ecx
779f1456 3bc6                     cmp eax, esi
779f1458 7534                     jne 0x779f148e
779f145a 8d4502                   lea eax, [ebp + 2]
779f145d 8dbc24b0080000           lea edi, [esp + 0x8b0]
779f1464 3bc7                     cmp eax, edi
779f1466 0f8344e5ffff             jae 0x779ef9b0
779f146c 8b7c2450                 mov edi, dword ptr [esp + 0x50]
779f1470 668b3f                   mov di, word ptr [edi]
779f1473 66897d00                 mov word ptr [ebp], di
779f1477 8b7c2450                 mov edi, dword ptr [esp + 0x50]
779f147b 83c702                   add edi, 2
779f147e 49                       dec ecx
779f147f 8be8                     mov ebp, eax
779f1481 897c2450                 mov dword ptr [esp + 0x50], edi
779f1485 894c2414                 mov dword ptr [esp + 0x14], ecx
779f1489 e99a000000               jmp 0x779f1528
779f148e f6c603                   test dh, 3
779f1491 757b                     jne 0x779f150e
779f1493 eb14                     jmp 0x779f14a9
779f1495 f644241c02               test byte ptr [esp + 0x1c], 2
779f149a 7409                     je 0x779f14a5
779f149c 8b44241c                 mov eax, dword ptr [esp + 0x1c]
779f14a0 f6c401                   test ah, 1
779f14a3 7465                     je 0x779f150a
779f14a5 8b54241c                 mov edx, dword ptr [esp + 0x1c]
779f14a9 8bc2                     mov eax, edx
779f14ab 2500030000               and eax, 0x300
779f14b0 3d00020000               cmp eax, 0x200
779f14b5 7457                     je 0x779f150e
779f14b7 837c241834               cmp dword ptr [esp + 0x18], 0x34
779f14bc 0f85ac000000             jne 0x779f156e
779f14c2 f6c601                   test dh, 1
779f14c5 7447                     je 0x779f150e
779f14c7 85c9                     test ecx, ecx
779f14c9 7d43                     jge 0x779f150e
779f14cb 03c9                     add ecx, ecx
779f14cd 8bd5                     mov edx, ebp
779f14cf 2bd1                     sub edx, ecx
779f14d1 8d8424b0080000           lea eax, [esp + 0x8b0]
779f14d8 3bd0                     cmp edx, eax
779f14da 0f83d0e4ffff             jae 0x779ef9b0
779f14e0 8b4c2414                 mov ecx, dword ptr [esp + 0x14]
779f14e4 f7d9                     neg ecx
779f14e6 7410                     je 0x779f14f8
779f14e8 b830003000               mov eax, 0x300030
779f14ed 8bfd                     mov edi, ebp
779f14ef d1e9                     shr ecx, 1
779f14f1 f3ab                     rep stosd dword ptr es:[edi], eax
779f14f3 13c9                     adc ecx, ecx
779f14f5 66f3ab                   rep stosw word ptr es:[edi], ax
779f14f8 8b742434                 mov esi, dword ptr [esp + 0x34]
779f14fc c744241400000000         mov dword ptr [esp + 0x14], 0
779f1504 8b4c2414                 mov ecx, dword ptr [esp + 0x14]
779f1508 8bea                     mov ebp, edx
779f150a 8b54241c                 mov edx, dword ptr [esp + 0x1c]
779f150e 8d4502                   lea eax, [ebp + 2]
779f1511 8dbc24b0080000           lea edi, [esp + 0x8b0]
779f1518 3bc7                     cmp eax, edi
779f151a 0f8390e4ffff             jae 0x779ef9b0
779f1520 66c745003000             mov word ptr [ebp], 0x30
779f1526 8be8                     mov ebp, eax
779f1528 80ce02                   or dh, 2
779f152b f6c204                   test dl, 4
779f152e 8954241c                 mov dword ptr [esp + 0x1c], edx
779f1532 7444                     je 0x779f1578
779f1534 83fe01                   cmp esi, 1
779f1537 7e3f                     jle 0x779f1578
779f1539 8b442444                 mov eax, dword ptr [esp + 0x44]
779f153d 85c0                     test eax, eax
779f153f 7e37                     jle 0x779f1578
779f1541 8bc6                     mov eax, esi
779f1543 99                       cdq 
779f1544 f77c2444                 idiv dword ptr [esp + 0x44]
779f1548 83fa01                   cmp edx, 1
779f154b 7407                     je 0x779f1554
779f154d 837c244401               cmp dword ptr [esp + 0x44], 1
779f1552 7524                     jne 0x779f1578
779f1554 8d4502                   lea eax, [ebp + 2]
779f1557 8d9424b0080000           lea edx, [esp + 0x8b0]
779f155e 3bc2                     cmp eax, edx
779f1560 0f834ae4ffff             jae 0x779ef9b0
779f1566 66895d00                 mov word ptr [ebp], bx
779f156a 8be8                     mov ebp, eax
779f156c eb0a                     jmp 0x779f1578
779f156e f6c601                   test dh, 1
779f1571 7405                     je 0x779f1578
779f1573 49                       dec ecx
779f1574 894c2414                 mov dword ptr [esp + 0x14], ecx
779f1578 8b442458                 mov eax, dword ptr [esp + 0x58]
779f157c 48                       dec eax
779f157d 4e                       dec esi
779f157e 85c0                     test eax, eax
779f1580 89442458                 mov dword ptr [esp + 0x58], eax
779f1584 89742434                 mov dword ptr [esp + 0x34], esi
779f1588 0f8f85feffff             jg 0x779f1413
779f158e 8b5c241c                 mov ebx, dword ptr [esp + 0x1c]
779f1592 e9fc000000               jmp 0x779f1693
779f1597 33ff                     xor edi, edi
779f1599 eb0c                     jmp 0x779f15a7
779f159b bf01000000               mov edi, 1
779f15a0 eb05                     jmp 0x779f15a7
779f15a2 bf02000000               mov edi, 2
779f15a7 8b9c24c80a0000           mov ebx, dword ptr [esp + 0xac8]
779f15ae be30c29b77               mov esi, 0x779bc230
779f15b3 33d2                     xor edx, edx
779f15b5 b834c29b77               mov eax, 0x779bc234
779f15ba 668b08                   mov cx, word ptr [eax]
779f15bd 6685c9                   test cx, cx
779f15c0 7412                     je 0x779f15d4
779f15c2 81e3ff030000             and ebx, 0x3ff
779f15c8 663bcb                   cmp cx, bx
779f15cb 7419                     je 0x779f15e6
779f15cd 8b9c24c80a0000           mov ebx, dword ptr [esp + 0xac8]
779f15d4 3b58fc                   cmp ebx, dword ptr [eax - 4]
779f15d7 740d                     je 0x779f15e6
779f15d9 83c024                   add eax, 0x24
779f15dc 42                       inc edx
779f15dd 3db8c59b77               cmp eax, 0x779bc5b8
779f15e2 7cd6                     jl 0x779f15ba
779f15e4 eb0a                     jmp 0x779f15f0
779f15e6 8d04d2                   lea eax, [edx + edx*8]
779f15e9 8d348530c29b77           lea esi, [eax*4 + 0x779bc230]
779f15f0 8b5c2414                 mov ebx, dword ptr [esp + 0x14]
779f15f4 33d2                     xor edx, edx
779f15f6 85db                     test ebx, ebx
779f15f8 0f9fc2                   setg dl
779f15fb 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f1602 8d447a02                 lea eax, [edx + edi*2 + 2]
779f1606 51                       push ecx
779f1607 55                       push ebp
779f1608 8b0c86                   mov ecx, dword ptr [esi + eax*4]
779f160b 51                       push ecx
779f160c e8efddffff               call 0x779ef400
779f1611 8b5c2428                 mov ebx, dword ptr [esp + 0x28]
779f1615 83c40c                   add esp, 0xc
779f1618 8d6c4500                 lea ebp, [ebp + eax*2]
779f161c eb75                     jmp 0x779f1693
779f161e 8b8c24bc0a0000           mov ecx, dword ptr [esp + 0xabc]
779f1625 33c0                     xor eax, eax
779f1627 8a01                     mov al, byte ptr [ecx]
779f1629 41                       inc ecx
779f162a 898c24bc0a0000           mov dword ptr [esp + 0xabc], ecx
779f1631 8d8c24b0080000           lea ecx, [esp + 0x8b0]
779f1638 8d544500                 lea edx, [ebp + eax*2]
779f163c 3bd1                     cmp edx, ecx
779f163e 0f836ce3ffff             jae 0x779ef9b0
779f1644 85c0                     test eax, eax
779f1646 7e4b                     jle 0x779f1693
779f1648 8b542414                 mov edx, dword ptr [esp + 0x14]
779f164c 85d2                     test edx, edx
779f164e 7e27                     jle 0x779f1677
779f1650 3b542434                 cmp edx, dword ptr [esp + 0x34]
779f1654 7d05                     jge 0x779f165b
779f1656 f6c304                   test bl, 4
779f1659 741c                     je 0x779f1677
779f165b 8b4c2448                 mov ecx, dword ptr [esp + 0x48]
779f165f 83c502                   add ebp, 2
779f1662 668b31                   mov si, word ptr [ecx]
779f1665 83c102                   add ecx, 2
779f1668 668975fe                 mov word ptr [ebp - 2], si
779f166c 4a                       dec edx
779f166d 894c2448                 mov dword ptr [esp + 0x48], ecx
779f1671 89542414                 mov dword ptr [esp + 0x14], edx
779f1675 eb10                     jmp 0x779f1687
779f1677 837c241840               cmp dword ptr [esp + 0x18], 0x40
779f167c 7509                     jne 0x779f1687
779f167e 66c745002000             mov word ptr [ebp], 0x20
779f1684 83c502                   add ebp, 2
779f1687 8b542434                 mov edx, dword ptr [esp + 0x34]
779f168b 4a                       dec edx
779f168c 48                       dec eax
779f168d 89542434                 mov dword ptr [esp + 0x34], edx
779f1691 75b5                     jne 0x779f1648
779f1693 8d5514                   lea edx, [ebp + 0x14]
779f1696 8d8424b0080000           lea eax, [esp + 0x8b0]
779f169d 3bd0                     cmp edx, eax
779f169f 0f830be3ffff             jae 0x779ef9b0
779f16a5 8b8424bc0a0000           mov eax, dword ptr [esp + 0xabc]
779f16ac e9a4e8ffff               jmp 0x779eff55
779f16b1 837c247804               cmp dword ptr [esp + 0x78], 4
779f16b6 7535                     jne 0x779f16ed
779f16b8 8b442414                 mov eax, dword ptr [esp + 0x14]
779f16bc 85c0                     test eax, eax
779f16be 742d                     je 0x779f16ed
779f16c0 8bc8                     mov ecx, eax
779f16c2 8d9424b0080000           lea edx, [esp + 0x8b0]
779f16c9 03c9                     add ecx, ecx
779f16cb 8d440d00                 lea eax, [ebp + ecx]
779f16cf 3bc2                     cmp eax, edx
779f16d1 0f83d9e2ffff             jae 0x779ef9b0
779f16d7 8b742448                 mov esi, dword ptr [esp + 0x48]
779f16db 8bd1                     mov edx, ecx
779f16dd 8bfd                     mov edi, ebp
779f16df 8be8                     mov ebp, eax
779f16e1 c1e902                   shr ecx, 2
779f16e4 f3a5                     rep movsd dword ptr es:[edi], dword ptr [esi]
779f16e6 8bca                     mov ecx, edx
779f16e8 83e103                   and ecx, 3
779f16eb f3a4                     rep movsb byte ptr es:[edi], byte ptr [esi]
779f16ed 8d8424b0000000           lea eax, [esp + 0xb0]
779f16f4 8d8c24b0000000           lea ecx, [esp + 0xb0]
779f16fb 2be8                     sub ebp, eax
779f16fd d1fd                     sar ebp, 1
779f16ff 55                       push ebp
779f1700 51                       push ecx
779f1701 e82a7bfeff               call 0x779d9230
779f1706 8bf0                     mov esi, eax
779f1708 8b9424c40a0000           mov edx, dword ptr [esp + 0xac4]
779f170f f7de                     neg esi
779f1711 1bf6                     sbb esi, esi
779f1713 8902                     mov dword ptr [edx], eax
779f1715 8d442460                 lea eax, [esp + 0x60]
779f1719 81e6f2fff87f             and esi, 0x7ff8fff2
779f171f 50                       push eax
779f1720 81c60e000780             add esi, 0x8007000e
779f1726 e8d5a0feff               call 0x779db800
779f172b 8bc6                     mov eax, esi
779f172d 5f                       pop edi
779f172e 5e                       pop esi
779f172f 5d                       pop ebp
779f1730 5b                       pop ebx
779f1731 81c4a00a0000             add esp, 0xaa0
779f1737 c21800                   ret 0x18
779f173a 8d442460                 lea eax, [esp + 0x60]
779f173e be0e000780               mov esi, 0x8007000e
779f1743 50                       push eax
779f1744 e8b7a0feff               call 0x779db800
779f1749 8bc6                     mov eax, esi
779f174b 5f                       pop edi
779f174c 5e                       pop esi
779f174d 5d                       pop ebp
779f174e 5b                       pop ebx
779f174f 81c4a00a0000             add esp, 0xaa0
779f1755 c21800                   ret 0x18

RANGE 779c2690..779c2696 SHA256=8d9cd2462f531a0403238c7cf552993fe51fca043d783d9298689b542cda7dc3
779c2690 a1c0bba377               mov eax, dword ptr [0x77a3bbc0]
779c2695 c3                       ret 

