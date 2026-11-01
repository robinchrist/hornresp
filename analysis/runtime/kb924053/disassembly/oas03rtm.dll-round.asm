; oas03rtm.dll 5.2.3790.569 VarR8Round RVA0x6793e imageBase0x770e0000 linear-to-next-export 82 bytes
7714793e 55                             push ebp
7714793f 8bec                           mov ebp, esp
77147941 8b4d10                         mov ecx, dword ptr [ebp + 0x10]
77147944 85c9                           test ecx, ecx
77147946 7c3f                           jl 0x77147987
77147948 83f916                         cmp ecx, 0x16
7714794b 7f3a                           jg 0x77147987
7714794d dd4508                         fld qword ptr [ebp + 8]
77147950 d9c0                           fld st(0)
77147952 d9e1                           fabs 
77147954 dc1d98a10e77                   fcomp qword ptr [0x770ea198]
7714795a dfe0                           fnstsw ax
7714795c f6c405                         test ah, 5
7714795f 7a19                           jp 0x7714797a
77147961 8d04cdc0421577                 lea eax, [ecx*8 + 0x771542c0]
77147968 dc08                           fmul qword ptr [eax]
7714796a dd5d08                         fstp qword ptr [ebp + 8]
7714796d dd4508                         fld qword ptr [ebp + 8]
77147970 d9fc                           frndint 
77147972 dd5d08                         fstp qword ptr [ebp + 8]
77147975 dd4508                         fld qword ptr [ebp + 8]
77147978 dc30                           fdiv qword ptr [eax]
7714797a 8b4514                         mov eax, dword ptr [ebp + 0x14]
7714797d d9c0                           fld st(0)
7714797f dd18                           fstp qword ptr [eax]
77147981 33c0                           xor eax, eax
77147983 ddd8                           fstp st(0)
77147985 eb05                           jmp 0x7714798c
77147987 b857000780                     mov eax, 0x80070057
7714798c 5d                             pop ebp
7714798d c21000                         ret 0x10

; oas03rtm.dll 5.2.3790.569 VarRound RVA0x67990 imageBase0x770e0000 linear-to-next-export 768 bytes
77147990 55                             push ebp
77147991 8bec                           mov ebp, esp
77147993 83ec18                         sub esp, 0x18
77147996 837d0c00                       cmp dword ptr [ebp + 0xc], 0
7714799a 53                             push ebx
7714799b 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
7714799e 56                             push esi
7714799f 57                             push edi
771479a0 7d07                           jge 0x771479a9
771479a2 bf57000780                     mov edi, 0x80070057
771479a7 eb62                           jmp 0x77147a0b
771479a9 8b7508                         mov esi, dword ptr [ebp + 8]
771479ac 0fb706                         movzx eax, word ptr [esi]
771479af eb2f                           jmp 0x771479e0
771479b1 8b4508                         mov eax, dword ptr [ebp + 8]
771479b4 0fb6803a7b1477                 movzx eax, byte ptr [eax + 0x77147b3a]
771479bb ff2485067b1477                 jmp dword ptr [eax*4 + 0x77147b06]
771479c2 8d45e8                         lea eax, [ebp - 0x18]
771479c5 50                             push eax
771479c6 6800040000                     push 0x400
771479cb ff7608                         push dword ptr [esi + 8]
771479ce e819fefbff                     call 0x771077ec
771479d3 8bf8                           mov edi, eax
771479d5 85ff                           test edi, edi
771479d7 7c32                           jl 0x77147a0b
771479d9 0fb745e8                       movzx eax, word ptr [ebp - 0x18]
771479dd 8d75e8                         lea esi, [ebp - 0x18]
771479e0 83f815                         cmp eax, 0x15
771479e3 894508                         mov dword ptr [ebp + 8], eax
771479e6 76c9                           jbe 0x771479b1
771479e8 f6450920                       test byte ptr [ebp + 9], 0x20
771479ec 750b                           jne 0x771479f9
771479ee 837d0824                       cmp dword ptr [ebp + 8], 0x24
771479f2 bf08000280                     mov edi, 0x80020008
771479f7 7505                           jne 0x771479fe
771479f9 bf05000280                     mov edi, 0x80020005
771479fe 8d45e8                         lea eax, [ebp - 0x18]
77147a01 3bf0                           cmp esi, eax
77147a03 7506                           jne 0x77147a0b
77147a05 50                             push eax
77147a06 e8b2f9fbff                     call 0x771073bd
77147a0b 832300                         and dword ptr [ebx], 0
77147a0e 8bc7                           mov eax, edi
77147a10 5f                             pop edi
77147a11 5e                             pop esi
77147a12 5b                             pop ebx
77147a13 c9                             leave 
77147a14 c20c00                         ret 0xc
77147a17 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
77147a1a 83630800                       and dword ptr [ebx + 8], 0
77147a1e c7450802000000                 mov dword ptr [ebp + 8], 2
77147a25 e9c4000000                     jmp 0x77147aee
77147a2a c7450802000000                 mov dword ptr [ebp + 8], 2
77147a31 8b4608                         mov eax, dword ptr [esi + 8]
77147a34 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
77147a37 894308                         mov dword ptr [ebx + 8], eax
77147a3a e9af000000                     jmp 0x77147aee
77147a3f 8b4608                         mov eax, dword ptr [esi + 8]
77147a42 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
77147a45 894308                         mov dword ptr [ebx + 8], eax
77147a48 8b460c                         mov eax, dword ptr [esi + 0xc]
77147a4b 89430c                         mov dword ptr [ebx + 0xc], eax
77147a4e e99b000000                     jmp 0x77147aee
77147a53 d94608                         fld dword ptr [esi + 8]
77147a56 8d45f8                         lea eax, [ebp - 8]
77147a59 50                             push eax
77147a5a ff750c                         push dword ptr [ebp + 0xc]
77147a5d 51                             push ecx
77147a5e 51                             push ecx
77147a5f dd1c24                         fstp qword ptr [esp]
77147a62 e8d7feffff                     call 0x7714793e ; VarR8Round
77147a67 8bf8                           mov edi, eax
77147a69 85ff                           test edi, edi
77147a6b 7c9e                           jl 0x77147a0b
77147a6d dd45f8                         fld qword ptr [ebp - 8]
77147a70 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
77147a73 d95b08                         fstp dword ptr [ebx + 8]
77147a76 eb76                           jmp 0x77147aee
77147a78 8d45f8                         lea eax, [ebp - 8]
77147a7b 50                             push eax
77147a7c 6a00                           push 0
77147a7e 6800040000                     push 0x400
77147a83 ff7608                         push dword ptr [esi + 8]
77147a86 e835aefaff                     call 0x770f28c0
77147a8b 8bf8                           mov edi, eax
77147a8d 8d45e8                         lea eax, [ebp - 0x18]
77147a90 3bf0                           cmp esi, eax
77147a92 7508                           jne 0x77147a9c
77147a94 ff75f0                         push dword ptr [ebp - 0x10]
77147a97 e8ae50fbff                     call 0x770fcb4a
77147a9c 85ff                           test edi, edi
77147a9e 0f8c67ffffff                   jl 0x77147a0b
77147aa4 dd45f8                         fld qword ptr [ebp - 8]
77147aa7 c7450805000000                 mov dword ptr [ebp + 8], 5
77147aae eb03                           jmp 0x77147ab3
77147ab0 dd4608                         fld qword ptr [esi + 8]
77147ab3 8d4308                         lea eax, [ebx + 8]
77147ab6 50                             push eax
77147ab7 ff750c                         push dword ptr [ebp + 0xc]
77147aba 51                             push ecx
77147abb 51                             push ecx
77147abc dd1c24                         fstp qword ptr [esp]
77147abf e87afeffff                     call 0x7714793e ; VarR8Round
77147ac4 eb1e                           jmp 0x77147ae4
77147ac6 8d4308                         lea eax, [ebx + 8]
77147ac9 50                             push eax
77147aca ff750c                         push dword ptr [ebp + 0xc]
77147acd ff760c                         push dword ptr [esi + 0xc]
77147ad0 ff7608                         push dword ptr [esi + 8]
77147ad3 e8c9fdffff                     call 0x771478a1 ; VarCyRound
77147ad8 eb0a                           jmp 0x77147ae4
77147ada 53                             push ebx
77147adb ff750c                         push dword ptr [ebp + 0xc]
77147ade 56                             push esi
77147adf e8ef470000                     call 0x7714c2d3 ; VarDecRound
77147ae4 8bf8                           mov edi, eax
77147ae6 85ff                           test edi, edi
77147ae8 0f8c1dffffff                   jl 0x77147a0b
77147aee 668b4508                       mov ax, word ptr [ebp + 8]
77147af2 668903                         mov word ptr [ebx], ax
77147af5 33c0                           xor eax, eax
77147af7 e914ffffff                     jmp 0x77147a10
77147afc b805000280                     mov eax, 0x80020005
77147b01 e90affffff                     jmp 0x77147a10
77147b06 17                             pop ss
77147b07 7a14                           jp 0x77147b1d
77147b09 77ee                           ja 0x77147af9
77147b0b 7a14                           jp 0x77147b21
77147b0d 7731                           ja 0x77147b40
77147b0f 7a14                           jp 0x77147b25
77147b11 7753                           ja 0x77147b66
77147b13 7a14                           jp 0x77147b29
77147b15 77b0                           ja 0x77147ac7
77147b17 7a14                           jp 0x77147b2d
77147b19 77c6                           ja 0x77147ae1
77147b1b 7a14                           jp 0x77147b31
77147b1d 7778                           ja 0x77147b97
77147b1f 7a14                           jp 0x77147b35
77147b21 77c2                           ja 0x77147ae5
77147b23 7914                           jns 0x77147b39
77147b25 77fc                           ja 0x77147b23
77147b27 7a14                           jp 0x77147b3d
77147b29 772a                           ja 0x77147b55
77147b2b 7a14                           jp 0x77147b41
77147b2d 77da                           ja 0x77147b09
77147b2f 7a14                           jp 0x77147b45
77147b31 773f                           ja 0x77147b72
77147b33 7a14                           jp 0x77147b49
77147b35 77e8                           ja 0x77147b1f
77147b37 7914                           jns 0x77147b4d
77147b39 7700                           ja 0x77147b3b
77147b3b 0102                           add dword ptr [edx], eax
77147b3d 0203                           add al, byte ptr [ebx]
77147b3f 0405                           add al, 5
77147b41 0406                           add al, 6
77147b43 07                             pop es
77147b44 0809                           or byte ptr [ecx], cl
77147b46 0c08                           or al, 8
77147b48 0a0c0c                         or cl, byte ptr [esp + ecx]
77147b4b 020c0c                         add cl, byte ptr [esp + ecx]
77147b4e 0b0b                           or ecx, dword ptr [ebx]
77147b50 8b4c2404                       mov ecx, dword ptr [esp + 4]
77147b54 85c9                           test ecx, ecx
77147b56 7504                           jne 0x77147b5c
77147b58 33c0                           xor eax, eax
77147b5a eb03                           jmp 0x77147b5f
77147b5c 8b41fc                         mov eax, dword ptr [ecx - 4]
77147b5f 50                             push eax
77147b60 51                             push ecx
77147b61 e87750fbff                     call 0x770fcbdd
77147b66 c20400                         ret 4
77147b69 55                             push ebp
77147b6a 8bec                           mov ebp, esp
77147b6c 83ec30                         sub esp, 0x30
77147b6f 53                             push ebx
77147b70 56                             push esi
77147b71 8b7510                         mov esi, dword ptr [ebp + 0x10]
77147b74 0fb706                         movzx eax, word ptr [esi]
77147b77 bbffbfffff                     mov ebx, 0xffffbfff
77147b7c 23c3                           and eax, ebx
77147b7e 83f808                         cmp eax, 8
77147b81 57                             push edi
77147b82 0f848d000000                   je 0x77147c15
77147b88 33ff                           xor edi, edi
77147b8a 668b06                         mov ax, word ptr [esi]
77147b8d 663d0100                       cmp ax, 1
77147b91 0f84b2000000                   je 0x77147c49
77147b97 0fb7c0                         movzx eax, ax
77147b9a 23c3                           and eax, ebx
77147b9c 83f809                         cmp eax, 9
77147b9f 897dd0                         mov dword ptr [ebp - 0x30], edi
77147ba2 0f85ae000000                   jne 0x77147c56
77147ba8 897df0                         mov dword ptr [ebp - 0x10], edi
77147bab f6460140                       test byte ptr [esi + 1], 0x40
77147baf 7407                           je 0x77147bb8
77147bb1 8b4608                         mov eax, dword ptr [esi + 8]
77147bb4 8b30                           mov esi, dword ptr [eax]
77147bb6 eb03                           jmp 0x77147bbb
77147bb8 8b7608                         mov esi, dword ptr [esi + 8]
77147bbb 3bf7                           cmp esi, edi
77147bbd 66897df0                       mov word ptr [ebp - 0x10], di
77147bc1 747f                           je 0x77147c42
77147bc3 57                             push edi
77147bc4 57                             push edi
77147bc5 8d4df0                         lea ecx, [ebp - 0x10]
77147bc8 51                             push ecx
77147bc9 8d4de0                         lea ecx, [ebp - 0x20]
77147bcc 51                             push ecx
77147bcd 6a02                           push 2
77147bcf 6800040000                     push 0x400
77147bd4 68d4fa0e77                     push 0x770efad4
77147bd9 57                             push edi
77147bda 897de8                         mov dword ptr [ebp - 0x18], edi
77147bdd 897de0                         mov dword ptr [ebp - 0x20], edi
77147be0 897dec                         mov dword ptr [ebp - 0x14], edi
77147be3 897de4                         mov dword ptr [ebp - 0x1c], edi
77147be6 8b06                           mov eax, dword ptr [esi]
77147be8 56                             push esi
77147be9 ff5018                         call dword ptr [eax + 0x18]
77147bec 3bc7                           cmp eax, edi
77147bee 0f8c95000000                   jl 0x77147c89
77147bf4 66837df009                     cmp word ptr [ebp - 0x10], 9
77147bf9 743e                           je 0x77147c39
77147bfb 3bc7                           cmp eax, edi
77147bfd 0f8c86000000                   jl 0x77147c89
77147c03 0fb745f0                       movzx eax, word ptr [ebp - 0x10]
77147c07 23c3                           and eax, ebx
77147c09 83f808                         cmp eax, 8
77147c0c 8d75f0                         lea esi, [ebp - 0x10]
77147c0f 0f8575ffffff                   jne 0x77147b8a
77147c15 f6460140                       test byte ptr [esi + 1], 0x40
77147c19 8b4608                         mov eax, dword ptr [esi + 8]
77147c1c 7402                           je 0x77147c20
77147c1e 8b00                           mov eax, dword ptr [eax]
77147c20 8b4d08                         mov ecx, dword ptr [ebp + 8]
77147c23 8901                           mov dword ptr [ecx], eax
77147c25 8d4df0                         lea ecx, [ebp - 0x10]
77147c28 2bf1                           sub esi, ecx
77147c2a f7de                           neg esi
77147c2c 1bf6                           sbb esi, esi
77147c2e f7d6                           not esi
77147c30 23f0                           and esi, eax
77147c32 8b450c                         mov eax, dword ptr [ebp + 0xc]
77147c35 8930                           mov dword ptr [eax], esi
77147c37 eb4e                           jmp 0x77147c87
77147c39 8d45f0                         lea eax, [ebp - 0x10]
77147c3c 50                             push eax
77147c3d e87bf7fbff                     call 0x771073bd
77147c42 b805000280                     mov eax, 0x80020005
77147c47 eb40                           jmp 0x77147c89
77147c49 8b4508                         mov eax, dword ptr [ebp + 8]
77147c4c 8308ff                         or dword ptr [eax], 0xffffffff
77147c4f 8b450c                         mov eax, dword ptr [ebp + 0xc]
77147c52 8938                           mov dword ptr [eax], edi
77147c54 eb31                           jmp 0x77147c87
77147c56 6a08                           push 8
77147c58 6a10                           push 0x10
77147c5a 6800040000                     push 0x400
77147c5f 56                             push esi
77147c60 8d45d0                         lea eax, [ebp - 0x30]
77147c63 50                             push eax
77147c64 e8d9fbfbff                     call 0x77107842
77147c69 3bc7                           cmp eax, edi
77147c6b 7c1c                           jl 0x77147c89
77147c6d 8b45d8                         mov eax, dword ptr [ebp - 0x28]
77147c70 8b4d0c                         mov ecx, dword ptr [ebp + 0xc]
77147c73 8901                           mov dword ptr [ecx], eax
77147c75 8b4d08                         mov ecx, dword ptr [ebp + 8]
77147c78 8901                           mov dword ptr [ecx], eax
77147c7a 8d45f0                         lea eax, [ebp - 0x10]
77147c7d 3bf0                           cmp esi, eax
77147c7f 7506                           jne 0x77147c87
77147c81 50                             push eax
77147c82 e836f7fbff                     call 0x771073bd
77147c87 33c0                           xor eax, eax
77147c89 5f                             pop edi
77147c8a 5e                             pop esi
77147c8b 5b                             pop ebx
77147c8c c9                             leave 
77147c8d c20c00                         ret 0xc

