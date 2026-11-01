; oas03sp1.dll 5.2.3790.2759 VarR8Round RVA0x79cd1 imageBase0x49e50000 linear-to-next-export 99 bytes
49ec9cd1 8bff                           mov edi, edi
49ec9cd3 55                             push ebp
49ec9cd4 8bec                           mov ebp, esp
49ec9cd6 8b4d10                         mov ecx, dword ptr [ebp + 0x10]
49ec9cd9 85c9                           test ecx, ecx
49ec9cdb 7c4b                           jl 0x49ec9d28
49ec9cdd 83f916                         cmp ecx, 0x16
49ec9ce0 7f46                           jg 0x49ec9d28
49ec9ce2 dd4508                         fld qword ptr [ebp + 8]
49ec9ce5 d9c0                           fld st(0)
49ec9ce7 d9e1                           fabs 
49ec9ce9 dc1d209dec49                   fcomp qword ptr [0x49ec9d20]
49ec9cef dfe0                           fnstsw ax
49ec9cf1 f6c405                         test ah, 5
49ec9cf4 7a19                           jp 0x49ec9d0f
49ec9cf6 8d04cdb83eed49                 lea eax, [ecx*8 + 0x49ed3eb8]
49ec9cfd dc08                           fmul qword ptr [eax]
49ec9cff dd5d08                         fstp qword ptr [ebp + 8]
49ec9d02 dd4508                         fld qword ptr [ebp + 8]
49ec9d05 d9fc                           frndint 
49ec9d07 dd5d08                         fstp qword ptr [ebp + 8]
49ec9d0a dd4508                         fld qword ptr [ebp + 8]
49ec9d0d dc30                           fdiv qword ptr [eax]
49ec9d0f 8b4514                         mov eax, dword ptr [ebp + 0x14]
49ec9d12 d9c0                           fld st(0)
49ec9d14 dd18                           fstp qword ptr [eax]
49ec9d16 33c0                           xor eax, eax
49ec9d18 ddd8                           fstp st(0)
49ec9d1a 5d                             pop ebp
49ec9d1b c21000                         ret 0x10
49ec9d1e 90                             nop 
49ec9d1f 90                             nop 
49ec9d20 0080e03779c3                   add byte ptr [eax - 0x3c86c820], al
49ec9d26 41                             inc ecx
49ec9d27 43                             inc ebx
49ec9d28 b857000780                     mov eax, 0x80070057
49ec9d2d ebeb                           jmp 0x49ec9d1a
49ec9d2f 90                             nop 
49ec9d30 90                             nop 
49ec9d31 90                             nop 
49ec9d32 90                             nop 
49ec9d33 90                             nop 

; oas03sp1.dll 5.2.3790.2759 VarRound RVA0x79d34 imageBase0x49e50000 linear-to-next-export 3143 bytes
49ec9d34 8bff                           mov edi, edi
49ec9d36 55                             push ebp
49ec9d37 8bec                           mov ebp, esp
49ec9d39 83ec18                         sub esp, 0x18
49ec9d3c 837d0c00                       cmp dword ptr [ebp + 0xc], 0
49ec9d40 53                             push ebx
49ec9d41 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
49ec9d44 56                             push esi
49ec9d45 57                             push edi
49ec9d46 7d11                           jge 0x49ec9d59
49ec9d48 bf57000780                     mov edi, 0x80070057
49ec9d4d 832300                         and dword ptr [ebx], 0
49ec9d50 8bc7                           mov eax, edi
49ec9d52 5f                             pop edi
49ec9d53 5e                             pop esi
49ec9d54 5b                             pop ebx
49ec9d55 c9                             leave 
49ec9d56 c20c00                         ret 0xc
49ec9d59 8b7508                         mov esi, dword ptr [ebp + 8]
49ec9d5c 0fb706                         movzx eax, word ptr [esi]
49ec9d5f 83f815                         cmp eax, 0x15
49ec9d62 894508                         mov dword ptr [ebp + 8], eax
49ec9d65 7625                           jbe 0x49ec9d8c
49ec9d67 f6450920                       test byte ptr [ebp + 9], 0x20
49ec9d6b 750b                           jne 0x49ec9d78
49ec9d6d 837d0824                       cmp dword ptr [ebp + 8], 0x24
49ec9d71 bf08000280                     mov edi, 0x80020008
49ec9d76 7505                           jne 0x49ec9d7d
49ec9d78 bf05000280                     mov edi, 0x80020005
49ec9d7d 8d45e8                         lea eax, [ebp - 0x18]
49ec9d80 3bf0                           cmp esi, eax
49ec9d82 75c9                           jne 0x49ec9d4d
49ec9d84 50                             push eax
49ec9d85 e8b6a5f8ff                     call 0x49e54340
49ec9d8a ebc1                           jmp 0x49ec9d4d
49ec9d8c 8b4508                         mov eax, dword ptr [ebp + 8]
49ec9d8f 0fb6807530e849                 movzx eax, byte ptr [eax + 0x49e83075]
49ec9d96 ff24854130e849                 jmp dword ptr [eax*4 + 0x49e83041]
49ec9d9d 8d45e8                         lea eax, [ebp - 0x18]
49ec9da0 50                             push eax
49ec9da1 6800040000                     push 0x400
49ec9da6 ff7608                         push dword ptr [esi + 8]
49ec9da9 e8d10cfbff                     call 0x49e7aa7f
49ec9dae 8bf8                           mov edi, eax
49ec9db0 85ff                           test edi, edi
49ec9db2 7c99                           jl 0x49ec9d4d
49ec9db4 0fb745e8                       movzx eax, word ptr [ebp - 0x18]
49ec9db8 8d75e8                         lea esi, [ebp - 0x18]
49ec9dbb eba2                           jmp 0x49ec9d5f
49ec9dbd 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
49ec9dc0 83630800                       and dword ptr [ebx + 8], 0
49ec9dc4 c7450802000000                 mov dword ptr [ebp + 8], 2
49ec9dcb 668b4508                       mov ax, word ptr [ebp + 8]
49ec9dcf 668903                         mov word ptr [ebx], ax
49ec9dd2 33c0                           xor eax, eax
49ec9dd4 e979ffffff                     jmp 0x49ec9d52
49ec9dd9 c7450802000000                 mov dword ptr [ebp + 8], 2
49ec9de0 8b4608                         mov eax, dword ptr [esi + 8]
49ec9de3 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
49ec9de6 894308                         mov dword ptr [ebx + 8], eax
49ec9de9 ebe0                           jmp 0x49ec9dcb
49ec9deb 8b4608                         mov eax, dword ptr [esi + 8]
49ec9dee 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
49ec9df1 894308                         mov dword ptr [ebx + 8], eax
49ec9df4 8b460c                         mov eax, dword ptr [esi + 0xc]
49ec9df7 89430c                         mov dword ptr [ebx + 0xc], eax
49ec9dfa ebcf                           jmp 0x49ec9dcb
49ec9dfc d94608                         fld dword ptr [esi + 8]
49ec9dff 8d45f8                         lea eax, [ebp - 8]
49ec9e02 50                             push eax
49ec9e03 ff750c                         push dword ptr [ebp + 0xc]
49ec9e06 51                             push ecx
49ec9e07 51                             push ecx
49ec9e08 dd1c24                         fstp qword ptr [esp]
49ec9e0b e8c1feffff                     call 0x49ec9cd1 ; VarR8Round
49ec9e10 8bf8                           mov edi, eax
49ec9e12 85ff                           test edi, edi
49ec9e14 0f8c33ffffff                   jl 0x49ec9d4d
49ec9e1a dd45f8                         fld qword ptr [ebp - 8]
49ec9e1d 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
49ec9e20 d95b08                         fstp dword ptr [ebx + 8]
49ec9e23 eba6                           jmp 0x49ec9dcb
49ec9e25 8d45f8                         lea eax, [ebp - 8]
49ec9e28 50                             push eax
49ec9e29 6a00                           push 0
49ec9e2b 6800040000                     push 0x400
49ec9e30 ff7608                         push dword ptr [esi + 8]
49ec9e33 e85c1afaff                     call 0x49e6b894
49ec9e38 8bf8                           mov edi, eax
49ec9e3a 8d45e8                         lea eax, [ebp - 0x18]
49ec9e3d 3bf0                           cmp esi, eax
49ec9e3f 7508                           jne 0x49ec9e49
49ec9e41 ff75f0                         push dword ptr [ebp - 0x10]
49ec9e44 e8c79df8ff                     call 0x49e53c10
49ec9e49 85ff                           test edi, edi
49ec9e4b 0f8cfcfeffff                   jl 0x49ec9d4d
49ec9e51 dd45f8                         fld qword ptr [ebp - 8]
49ec9e54 c7450805000000                 mov dword ptr [ebp + 8], 5
49ec9e5b 8d4308                         lea eax, [ebx + 8]
49ec9e5e 50                             push eax
49ec9e5f ff750c                         push dword ptr [ebp + 0xc]
49ec9e62 51                             push ecx
49ec9e63 51                             push ecx
49ec9e64 dd1c24                         fstp qword ptr [esp]
49ec9e67 e865feffff                     call 0x49ec9cd1 ; VarR8Round
49ec9e6c 8bf8                           mov edi, eax
49ec9e6e 85ff                           test edi, edi
49ec9e70 0f8d55ffffff                   jge 0x49ec9dcb
49ec9e76 e9d2feffff                     jmp 0x49ec9d4d
49ec9e7b dd4608                         fld qword ptr [esi + 8]
49ec9e7e ebdb                           jmp 0x49ec9e5b
49ec9e80 8d4308                         lea eax, [ebx + 8]
49ec9e83 50                             push eax
49ec9e84 ff750c                         push dword ptr [ebp + 0xc]
49ec9e87 ff760c                         push dword ptr [esi + 0xc]
49ec9e8a ff7608                         push dword ptr [esi + 8]
49ec9e8d e89efdffff                     call 0x49ec9c30 ; VarCyRound
49ec9e92 ebd8                           jmp 0x49ec9e6c
49ec9e94 53                             push ebx
49ec9e95 ff750c                         push dword ptr [ebp + 0xc]
49ec9e98 56                             push esi
49ec9e99 e8b886fbff                     call 0x49e82556 ; VarDecRound
49ec9e9e ebcc                           jmp 0x49ec9e6c
49ec9ea0 b805000280                     mov eax, 0x80020005
49ec9ea5 e9a8feffff                     jmp 0x49ec9d52
49ec9eaa b80e000780                     mov eax, 0x8007000e
49ec9eaf e973cffaff                     jmp 0x49e76e27
49ec9eb4 33ff                           xor edi, edi
49ec9eb6 668b06                         mov ax, word ptr [esi]
49ec9eb9 6683f801                       cmp ax, 1
49ec9ebd 0f849d000000                   je 0x49ec9f60
49ec9ec3 0fb7c0                         movzx eax, ax
49ec9ec6 23c3                           and eax, ebx
49ec9ec8 83f809                         cmp eax, 9
49ec9ecb 897dd0                         mov dword ptr [ebp - 0x30], edi
49ec9ece 0f859c000000                   jne 0x49ec9f70
49ec9ed4 897df0                         mov dword ptr [ebp - 0x10], edi
49ec9ed7 f6460140                       test byte ptr [esi + 1], 0x40
49ec9edb 7464                           je 0x49ec9f41
49ec9edd 8b4608                         mov eax, dword ptr [esi + 8]
49ec9ee0 8b30                           mov esi, dword ptr [eax]
49ec9ee2 3bf7                           cmp esi, edi
49ec9ee4 66897df0                       mov word ptr [ebp - 0x10], di
49ec9ee8 746c                           je 0x49ec9f56
49ec9eea 57                             push edi
49ec9eeb 57                             push edi
49ec9eec 8d4df0                         lea ecx, [ebp - 0x10]
49ec9eef 51                             push ecx
49ec9ef0 8d4de0                         lea ecx, [ebp - 0x20]
49ec9ef3 51                             push ecx
49ec9ef4 6a02                           push 2
49ec9ef6 6800040000                     push 0x400
49ec9efb 68e043e549                     push 0x49e543e0
49ec9f00 57                             push edi
49ec9f01 897de8                         mov dword ptr [ebp - 0x18], edi
49ec9f04 897de0                         mov dword ptr [ebp - 0x20], edi
49ec9f07 897dec                         mov dword ptr [ebp - 0x14], edi
49ec9f0a 897de4                         mov dword ptr [ebp - 0x1c], edi
49ec9f0d 8b06                           mov eax, dword ptr [esi]
49ec9f0f 56                             push esi
49ec9f10 ff5018                         call dword ptr [eax + 0x18]
49ec9f13 3bc7                           cmp eax, edi
49ec9f15 0f8c4e3cfaff                   jl 0x49e6db69
49ec9f1b 66837df009                     cmp word ptr [ebp - 0x10], 9
49ec9f20 742b                           je 0x49ec9f4d
49ec9f22 3bc7                           cmp eax, edi
49ec9f24 0f8c3f3cfaff                   jl 0x49e6db69
49ec9f2a 0fb745f0                       movzx eax, word ptr [ebp - 0x10]
49ec9f2e 23c3                           and eax, ebx
49ec9f30 83f808                         cmp eax, 8
49ec9f33 8d75f0                         lea esi, [ebp - 0x10]
49ec9f36 0f84073cfaff                   je 0x49e6db43
49ec9f3c e975ffffff                     jmp 0x49ec9eb6
49ec9f41 8b7608                         mov esi, dword ptr [esi + 8]
49ec9f44 eb9c                           jmp 0x49ec9ee2
49ec9f46 8b00                           mov eax, dword ptr [eax]
49ec9f48 e9033cfaff                     jmp 0x49e6db50
49ec9f4d 8d45f0                         lea eax, [ebp - 0x10]
49ec9f50 50                             push eax
49ec9f51 e8eaa3f8ff                     call 0x49e54340
49ec9f56 b805000280                     mov eax, 0x80020005
49ec9f5b e9093cfaff                     jmp 0x49e6db69
49ec9f60 8b4508                         mov eax, dword ptr [ebp + 8]
49ec9f63 8308ff                         or dword ptr [eax], 0xffffffff
49ec9f66 8b450c                         mov eax, dword ptr [ebp + 0xc]
49ec9f69 8938                           mov dword ptr [eax], edi
49ec9f6b e9f73bfaff                     jmp 0x49e6db67
49ec9f70 6a08                           push 8
49ec9f72 6a10                           push 0x10
49ec9f74 6800040000                     push 0x400
49ec9f79 56                             push esi
49ec9f7a 8d45d0                         lea eax, [ebp - 0x30]
49ec9f7d 50                             push eax
49ec9f7e e875b1f8ff                     call 0x49e550f8
49ec9f83 3bc7                           cmp eax, edi
49ec9f85 0f8cde3bfaff                   jl 0x49e6db69
49ec9f8b 8b45d8                         mov eax, dword ptr [ebp - 0x28]
49ec9f8e 8b4d0c                         mov ecx, dword ptr [ebp + 0xc]
49ec9f91 8901                           mov dword ptr [ecx], eax
49ec9f93 8b4d08                         mov ecx, dword ptr [ebp + 8]
49ec9f96 8901                           mov dword ptr [ecx], eax
49ec9f98 8d45f0                         lea eax, [ebp - 0x10]
49ec9f9b 3bf0                           cmp esi, eax
49ec9f9d 0f85c43bfaff                   jne 0x49e6db67
49ec9fa3 50                             push eax
49ec9fa4 e897a3f8ff                     call 0x49e54340
49ec9fa9 e9b93bfaff                     jmp 0x49e6db67
49ec9fae ff75fc                         push dword ptr [ebp - 4]
49ec9fb1 e85a9cf8ff                     call 0x49e53c10
49ec9fb6 832700                         and dword ptr [edi], 0
49ec9fb9 e9573bfaff                     jmp 0x49e6db15
49ec9fbe 837d08ff                       cmp dword ptr [ebp + 8], -1
49ec9fc2 750f                           jne 0x49ec9fd3
49ec9fc4 8b4510                         mov eax, dword ptr [ebp + 0x10]
49ec9fc7 66c7000100                     mov word ptr [eax], 1
49ec9fcc 33c0                           xor eax, eax
49ec9fce e9443bfaff                     jmp 0x49e6db17
49ec9fd3 83650c00                       and dword ptr [ebp + 0xc], 0
49ec9fd7 e90b3bfaff                     jmp 0x49e6dae7
49ec9fdc 83650800                       and dword ptr [ebp + 8], 0
49ec9fe0 e9023bfaff                     jmp 0x49e6dae7
49ec9fe5 83f814                         cmp eax, 0x14
49ec9fe8 0f84adc8faff                   je 0x49e7689b
49ec9fee f6c420                         test ah, 0x20
49ec9ff1 750c                           jne 0x49ec9fff
49ec9ff3 83f824                         cmp eax, 0x24
49ec9ff6 c7450c08000280                 mov dword ptr [ebp + 0xc], 0x80020008
49ec9ffd 7507                           jne 0x49eca006
49ec9fff c7450c05000280                 mov dword ptr [ebp + 0xc], 0x80020005
49eca006 8d45e8                         lea eax, [ebp - 0x18]
49eca009 3bf0                           cmp esi, eax
49eca00b 7506                           jne 0x49eca013
49eca00d 50                             push eax
49eca00e e82da3f8ff                     call 0x49e54340
49eca013 8d45d8                         lea eax, [ebp - 0x28]
49eca016 3bf8                           cmp edi, eax
49eca018 7506                           jne 0x49eca020
49eca01a 50                             push eax
49eca01b e820a3f8ff                     call 0x49e54340
49eca020 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca023 832000                         and dword ptr [eax], 0
49eca026 8b450c                         mov eax, dword ptr [ebp + 0xc]
49eca029 e9b3c8faff                     jmp 0x49e768e1
49eca02e 8d45e8                         lea eax, [ebp - 0x18]
49eca031 50                             push eax
49eca032 53                             push ebx
49eca033 ff7608                         push dword ptr [esi + 8]
49eca036 e8440afbff                     call 0x49e7aa7f
49eca03b 85c0                           test eax, eax
49eca03d 89450c                         mov dword ptr [ebp + 0xc], eax
49eca040 7cde                           jl 0x49eca020
49eca042 8d75e8                         lea esi, [ebp - 0x18]
49eca045 e942c8faff                     jmp 0x49e7688c
49eca04a 8d45d8                         lea eax, [ebp - 0x28]
49eca04d 50                             push eax
49eca04e 53                             push ebx
49eca04f ff7708                         push dword ptr [edi + 8]
49eca052 e8280afbff                     call 0x49e7aa7f
49eca057 85c0                           test eax, eax
49eca059 89450c                         mov dword ptr [ebp + 0xc], eax
49eca05c 7ca8                           jl 0x49eca006
49eca05e 8d7dd8                         lea edi, [ebp - 0x28]
49eca061 e926c8faff                     jmp 0x49e7688c
49eca066 c7450c05000280                 mov dword ptr [ebp + 0xc], 0x80020005
49eca06d ebb1                           jmp 0x49eca020
49eca06f 33db                           xor ebx, ebx
49eca071 43                             inc ebx
49eca072 e962c8faff                     jmp 0x49e768d9
49eca077 33db                           xor ebx, ebx
49eca079 43                             inc ebx
49eca07a e966cefaff                     jmp 0x49e76ee5
49eca07f 668b4608                       mov ax, word ptr [esi + 8]
49eca083 8b4d10                         mov ecx, dword ptr [ebp + 0x10]
49eca086 66894108                       mov word ptr [ecx + 8], ax
49eca08a 6a02                           push 2
49eca08c e947c8faff                     jmp 0x49e768d8
49eca091 668b4708                       mov ax, word ptr [edi + 8]
49eca095 ebec                           jmp 0x49eca083
49eca097 8bf7                           mov esi, edi
49eca099 8b7d10                         mov edi, dword ptr [ebp + 0x10]
49eca09c a5                             movsd dword ptr es:[edi], dword ptr [esi]
49eca09d a5                             movsd dword ptr es:[edi], dword ptr [esi]
49eca09e a5                             movsd dword ptr es:[edi], dword ptr [esi]
49eca09f a5                             movsd dword ptr es:[edi], dword ptr [esi]
49eca0a0 e93ac8faff                     jmp 0x49e768df
49eca0a5 8d45e8                         lea eax, [ebp - 0x18]
49eca0a8 3bf0                           cmp esi, eax
49eca0aa 7414                           je 0x49eca0c0
49eca0ac ff7608                         push dword ptr [esi + 8]
49eca0af e9e4cefaff                     jmp 0x49e76f98
49eca0b4 c7450c0e000780                 mov dword ptr [ebp + 0xc], 0x8007000e
49eca0bb e960ffffff                     jmp 0x49eca020
49eca0c0 8b45f0                         mov eax, dword ptr [ebp - 0x10]
49eca0c3 e9ddcefaff                     jmp 0x49e76fa5
49eca0c8 8b45e0                         mov eax, dword ptr [ebp - 0x20]
49eca0cb e9d5cefaff                     jmp 0x49e76fa5
49eca0d0 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca0d3 6683600800                     and word ptr [eax + 8], 0
49eca0d8 ebb0                           jmp 0x49eca08a
49eca0da 0fb64608                       movzx eax, byte ptr [esi + 8]
49eca0de e9dbc7faff                     jmp 0x49e768be
49eca0e3 0fbf4608                       movsx eax, word ptr [esi + 8]
49eca0e7 0fb64f08                       movzx ecx, byte ptr [edi + 8]
49eca0eb e9d2c7faff                     jmp 0x49e768c2
49eca0f0 894108                         mov dword ptr [ecx + 8], eax
49eca0f3 6a03                           push 3
49eca0f5 e9dec7faff                     jmp 0x49e768d8
49eca0fa 0fb67608                       movzx esi, byte ptr [esi + 8]
49eca0fe 8b7f08                         mov edi, dword ptr [edi + 8]
49eca101 897d0c                         mov dword ptr [ebp + 0xc], edi
49eca104 8d0437                         lea eax, [edi + esi]
49eca107 33fe                           xor edi, esi
49eca109 bb00000080                     mov ebx, 0x80000000
49eca10e 85fb                           test ebx, edi
49eca110 897508                         mov dword ptr [ebp + 8], esi
49eca113 0f85bc000000                   jne 0x49eca1d5
49eca119 33f0                           xor esi, eax
49eca11b 85f3                           test ebx, esi
49eca11d 0f84b2000000                   je 0x49eca1d5
49eca123 db450c                         fild dword ptr [ebp + 0xc]
49eca126 da4508                         fiadd dword ptr [ebp + 8]
49eca129 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca12c dd5808                         fstp qword ptr [eax + 8]
49eca12f 6a05                           push 5
49eca131 e9a2c7faff                     jmp 0x49e768d8
49eca136 8b7608                         mov esi, dword ptr [esi + 8]
49eca139 0fb67f08                       movzx edi, byte ptr [edi + 8]
49eca13d ebc2                           jmp 0x49eca101
49eca13f 0fb64608                       movzx eax, byte ptr [esi + 8]
49eca143 99                             cdq 
49eca144 8945f8                         mov dword ptr [ebp - 8], eax
49eca147 8955fc                         mov dword ptr [ebp - 4], edx
49eca14a 8b4708                         mov eax, dword ptr [edi + 8]
49eca14d 8b570c                         mov edx, dword ptr [edi + 0xc]
49eca150 8945f0                         mov dword ptr [ebp - 0x10], eax
49eca153 0345f8                         add eax, dword ptr [ebp - 8]
49eca156 8bf2                           mov esi, edx
49eca158 1375fc                         adc esi, dword ptr [ebp - 4]
49eca15b 8955f4                         mov dword ptr [ebp - 0xc], edx
49eca15e 3355fc                         xor edx, dword ptr [ebp - 4]
49eca161 bb00000080                     mov ebx, 0x80000000
49eca166 23d3                           and edx, ebx
49eca168 33c9                           xor ecx, ecx
49eca16a 0bca                           or ecx, edx
49eca16c 0f859a000000                   jne 0x49eca20c
49eca172 8bd6                           mov edx, esi
49eca174 3355fc                         xor edx, dword ptr [ebp - 4]
49eca177 33c9                           xor ecx, ecx
49eca179 23d3                           and edx, ebx
49eca17b 0bca                           or ecx, edx
49eca17d 0f8489000000                   je 0x49eca20c
49eca183 df6df0                         fild qword ptr [ebp - 0x10]
49eca186 df6df8                         fild qword ptr [ebp - 8]
49eca189 dec1                           faddp st(1)
49eca18b eb9c                           jmp 0x49eca129
49eca18d 8b4608                         mov eax, dword ptr [esi + 8]
49eca190 8945f8                         mov dword ptr [ebp - 8], eax
49eca193 8b460c                         mov eax, dword ptr [esi + 0xc]
49eca196 8945fc                         mov dword ptr [ebp - 4], eax
49eca199 0fb64708                       movzx eax, byte ptr [edi + 8]
49eca19d 99                             cdq 
49eca19e ebb0                           jmp 0x49eca150
49eca1a0 0fbf7608                       movsx esi, word ptr [esi + 8]
49eca1a4 e955ffffff                     jmp 0x49eca0fe
49eca1a9 8b7608                         mov esi, dword ptr [esi + 8]
49eca1ac 0fbf7f08                       movsx edi, word ptr [edi + 8]
49eca1b0 e94cffffff                     jmp 0x49eca101
49eca1b5 0fbf4608                       movsx eax, word ptr [esi + 8]
49eca1b9 eb88                           jmp 0x49eca143
49eca1bb 8b4608                         mov eax, dword ptr [esi + 8]
49eca1be 8945f8                         mov dword ptr [ebp - 8], eax
49eca1c1 8b460c                         mov eax, dword ptr [esi + 0xc]
49eca1c4 8945fc                         mov dword ptr [ebp - 4], eax
49eca1c7 0fbf4708                       movsx eax, word ptr [edi + 8]
49eca1cb ebd0                           jmp 0x49eca19d
49eca1cd 8b7608                         mov esi, dword ptr [esi + 8]
49eca1d0 e929ffffff                     jmp 0x49eca0fe
49eca1d5 8b4d10                         mov ecx, dword ptr [ebp + 0x10]
49eca1d8 6a03                           push 3
49eca1da 894108                         mov dword ptr [ecx + 8], eax
49eca1dd e9f6c6faff                     jmp 0x49e768d8
49eca1e2 8b4608                         mov eax, dword ptr [esi + 8]
49eca1e5 e959ffffff                     jmp 0x49eca143
49eca1ea 8b4608                         mov eax, dword ptr [esi + 8]
49eca1ed 8945f8                         mov dword ptr [ebp - 8], eax
49eca1f0 8b460c                         mov eax, dword ptr [esi + 0xc]
49eca1f3 8945fc                         mov dword ptr [ebp - 4], eax
49eca1f6 8b4708                         mov eax, dword ptr [edi + 8]
49eca1f9 eba2                           jmp 0x49eca19d
49eca1fb 8b4608                         mov eax, dword ptr [esi + 8]
49eca1fe 8945f8                         mov dword ptr [ebp - 8], eax
49eca201 8b460c                         mov eax, dword ptr [esi + 0xc]
49eca204 8945fc                         mov dword ptr [ebp - 4], eax
49eca207 e93effffff                     jmp 0x49eca14a
49eca20c 8b4d10                         mov ecx, dword ptr [ebp + 0x10]
49eca20f 6a14                           push 0x14
49eca211 894108                         mov dword ptr [ecx + 8], eax
49eca214 89710c                         mov dword ptr [ecx + 0xc], esi
49eca217 e9bcc6faff                     jmp 0x49e768d8
49eca21c 6a05                           push 5
49eca21e 6a00                           push 0
49eca220 53                             push ebx
49eca221 56                             push esi
49eca222 8d45e8                         lea eax, [ebp - 0x18]
49eca225 50                             push eax
49eca226 e8cdaef8ff                     call 0x49e550f8
49eca22b 85c0                           test eax, eax
49eca22d 89450c                         mov dword ptr [ebp + 0xc], eax
49eca230 0f8cd0fdffff                   jl 0x49eca006
49eca236 6a05                           push 5
49eca238 6a00                           push 0
49eca23a 53                             push ebx
49eca23b 57                             push edi
49eca23c 8d45d8                         lea eax, [ebp - 0x28]
49eca23f 50                             push eax
49eca240 e8b3aef8ff                     call 0x49e550f8
49eca245 85c0                           test eax, eax
49eca247 89450c                         mov dword ptr [ebp + 0xc], eax
49eca24a 0f8cb6fdffff                   jl 0x49eca006
49eca250 dd45e0                         fld qword ptr [ebp - 0x20]
49eca253 dc45f0                         fadd qword ptr [ebp - 0x10]
49eca256 dd55f8                         fst qword ptr [ebp - 8]
49eca259 b80000f07f                     mov eax, 0x7ff00000
49eca25e 8b4dfc                         mov ecx, dword ptr [ebp - 4]
49eca261 23c8                           and ecx, eax
49eca263 3bc8                           cmp ecx, eax
49eca265 6a05                           push 5
49eca267 5b                             pop ebx
49eca268 0f848d000000                   je 0x49eca2fb
49eca26e 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca271 dd5808                         fstp qword ptr [eax + 8]
49eca274 e960c6faff                     jmp 0x49e768d9
49eca279 db4608                         fild dword ptr [esi + 8]
49eca27c d84708                         fadd dword ptr [edi + 8]
49eca27f e9a5feffff                     jmp 0x49eca129
49eca284 df6e08                         fild qword ptr [esi + 8]
49eca287 ebf3                           jmp 0x49eca27c
49eca289 d94608                         fld dword ptr [esi + 8]
49eca28c da4708                         fiadd dword ptr [edi + 8]
49eca28f e995feffff                     jmp 0x49eca129
49eca294 d94608                         fld dword ptr [esi + 8]
49eca297 df6f08                         fild qword ptr [edi + 8]
49eca29a e9eafeffff                     jmp 0x49eca189
49eca29f 0fb64708                       movzx eax, byte ptr [edi + 8]
49eca2a3 89450c                         mov dword ptr [ebp + 0xc], eax
49eca2a6 db450c                         fild dword ptr [ebp + 0xc]
49eca2a9 dc4608                         fadd qword ptr [esi + 8]
49eca2ac eba8                           jmp 0x49eca256
49eca2ae 0fbf4708                       movsx eax, word ptr [edi + 8]
49eca2b2 89450c                         mov dword ptr [ebp + 0xc], eax
49eca2b5 db450c                         fild dword ptr [ebp + 0xc]
49eca2b8 ebef                           jmp 0x49eca2a9
49eca2ba db4708                         fild dword ptr [edi + 8]
49eca2bd ebea                           jmp 0x49eca2a9
49eca2bf df6f08                         fild qword ptr [edi + 8]
49eca2c2 ebe5                           jmp 0x49eca2a9
49eca2c4 d94708                         fld dword ptr [edi + 8]
49eca2c7 ebe0                           jmp 0x49eca2a9
49eca2c9 0fb64608                       movzx eax, byte ptr [esi + 8]
49eca2cd 89450c                         mov dword ptr [ebp + 0xc], eax
49eca2d0 db450c                         fild dword ptr [ebp + 0xc]
49eca2d3 dc4708                         fadd qword ptr [edi + 8]
49eca2d6 e97bffffff                     jmp 0x49eca256
49eca2db 0fbf4608                       movsx eax, word ptr [esi + 8]
49eca2df 89450c                         mov dword ptr [ebp + 0xc], eax
49eca2e2 db450c                         fild dword ptr [ebp + 0xc]
49eca2e5 ebec                           jmp 0x49eca2d3
49eca2e7 db4608                         fild dword ptr [esi + 8]
49eca2ea ebe7                           jmp 0x49eca2d3
49eca2ec df6e08                         fild qword ptr [esi + 8]
49eca2ef ebe2                           jmp 0x49eca2d3
49eca2f1 d94608                         fld dword ptr [esi + 8]
49eca2f4 ebdd                           jmp 0x49eca2d3
49eca2f6 dd4608                         fld qword ptr [esi + 8]
49eca2f9 ebd8                           jmp 0x49eca2d3
49eca2fb ddd8                           fstp st(0)
49eca2fd dbe2                           fnclex 
49eca2ff c7450c0a000280                 mov dword ptr [ebp + 0xc], 0x8002000a
49eca306 e915fdffff                     jmp 0x49eca020
49eca30b 0fb64608                       movzx eax, byte ptr [esi + 8]
49eca30f 89450c                         mov dword ptr [ebp + 0xc], eax
49eca312 db450c                         fild dword ptr [ebp + 0xc]
49eca315 d84708                         fadd dword ptr [edi + 8]
49eca318 dc15d071e749                   fcom qword ptr [0x49e771d0]
49eca31e dfe0                           fnstsw ax
49eca320 f6c441                         test ah, 0x41
49eca323 7a4b                           jp 0x49eca370
49eca325 dc151072e749                   fcom qword ptr [0x49e77210]
49eca32b dfe0                           fnstsw ax
49eca32d f6c401                         test ah, 1
49eca330 753e                           jne 0x49eca370
49eca332 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca335 d95808                         fstp dword ptr [eax + 8]
49eca338 6a04                           push 4
49eca33a e999c5faff                     jmp 0x49e768d8
49eca33f 0fbf4608                       movsx eax, word ptr [esi + 8]
49eca343 89450c                         mov dword ptr [ebp + 0xc], eax
49eca346 db450c                         fild dword ptr [ebp + 0xc]
49eca349 ebca                           jmp 0x49eca315
49eca34b 0fb64708                       movzx eax, byte ptr [edi + 8]
49eca34f d94608                         fld dword ptr [esi + 8]
49eca352 89450c                         mov dword ptr [ebp + 0xc], eax
49eca355 db450c                         fild dword ptr [ebp + 0xc]
49eca358 dec1                           faddp st(1)
49eca35a ebbc                           jmp 0x49eca318
49eca35c 0fbf4708                       movsx eax, word ptr [edi + 8]
49eca360 d94608                         fld dword ptr [esi + 8]
49eca363 89450c                         mov dword ptr [ebp + 0xc], eax
49eca366 db450c                         fild dword ptr [ebp + 0xc]
49eca369 ebed                           jmp 0x49eca358
49eca36b d94608                         fld dword ptr [esi + 8]
49eca36e eba5                           jmp 0x49eca315
49eca370 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca373 dd5808                         fstp qword ptr [eax + 8]
49eca376 6a05                           push 5
49eca378 e95bc5faff                     jmp 0x49e768d8
49eca37d 6a06                           push 6
49eca37f 6a00                           push 0
49eca381 53                             push ebx
49eca382 56                             push esi
49eca383 8d45e8                         lea eax, [ebp - 0x18]
49eca386 50                             push eax
49eca387 e86cadf8ff                     call 0x49e550f8
49eca38c 85c0                           test eax, eax
49eca38e 89450c                         mov dword ptr [ebp + 0xc], eax
49eca391 0f8c6ffcffff                   jl 0x49eca006
49eca397 8d75e8                         lea esi, [ebp - 0x18]
49eca39a 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca39d 83c008                         add eax, 8
49eca3a0 50                             push eax
49eca3a1 ff770c                         push dword ptr [edi + 0xc]
49eca3a4 ff7708                         push dword ptr [edi + 8]
49eca3a7 ff760c                         push dword ptr [esi + 0xc]
49eca3aa ff7608                         push dword ptr [esi + 8]
49eca3ad e84374fbff                     call 0x49e817f5
49eca3b2 85c0                           test eax, eax
49eca3b4 89450c                         mov dword ptr [ebp + 0xc], eax
49eca3b7 0f8c63fcffff                   jl 0x49eca020
49eca3bd 6a06                           push 6
49eca3bf e914c5faff                     jmp 0x49e768d8
49eca3c4 6a06                           push 6
49eca3c6 6a00                           push 0
49eca3c8 53                             push ebx
49eca3c9 57                             push edi
49eca3ca 8d45d8                         lea eax, [ebp - 0x28]
49eca3cd 50                             push eax
49eca3ce e825adf8ff                     call 0x49e550f8
49eca3d3 85c0                           test eax, eax
49eca3d5 89450c                         mov dword ptr [ebp + 0xc], eax
49eca3d8 0f8c28fcffff                   jl 0x49eca006
49eca3de 8d7dd8                         lea edi, [ebp - 0x28]
49eca3e1 ebb7                           jmp 0x49eca39a
49eca3e3 6a05                           push 5
49eca3e5 6a00                           push 0
49eca3e7 53                             push ebx
49eca3e8 56                             push esi
49eca3e9 8d45e8                         lea eax, [ebp - 0x18]
49eca3ec 50                             push eax
49eca3ed e806adf8ff                     call 0x49e550f8
49eca3f2 85c0                           test eax, eax
49eca3f4 89450c                         mov dword ptr [ebp + 0xc], eax
49eca3f7 0f8c09fcffff                   jl 0x49eca006
49eca3fd dd45f0                         fld qword ptr [ebp - 0x10]
49eca400 dc4708                         fadd qword ptr [edi + 8]
49eca403 dd55f8                         fst qword ptr [ebp - 8]
49eca406 b80000f07f                     mov eax, 0x7ff00000
49eca40b 8b4dfc                         mov ecx, dword ptr [ebp - 4]
49eca40e 23c8                           and ecx, eax
49eca410 3bc8                           cmp ecx, eax
49eca412 745b                           je 0x49eca46f
49eca414 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca417 d9c0                           fld st(0)
49eca419 dd5808                         fstp qword ptr [eax + 8]
49eca41c dc15f89be649                   fcom qword ptr [0x49e69bf8]
49eca422 dfe0                           fnstsw ax
49eca424 f6c405                         test ah, 5
49eca427 7a3f                           jp 0x49eca468
49eca429 dc1d009ee649                   fcomp qword ptr [0x49e69e00]
49eca42f dfe0                           fnstsw ax
49eca431 f6c441                         test ah, 0x41
49eca434 0f85f5fcffff                   jne 0x49eca12f
49eca43a 6a07                           push 7
49eca43c e997c4faff                     jmp 0x49e768d8
49eca441 6a05                           push 5
49eca443 6a00                           push 0
49eca445 53                             push ebx
49eca446 57                             push edi
49eca447 8d45d8                         lea eax, [ebp - 0x28]
49eca44a 50                             push eax
49eca44b e8a8acf8ff                     call 0x49e550f8
49eca450 85c0                           test eax, eax
49eca452 89450c                         mov dword ptr [ebp + 0xc], eax
49eca455 0f8cabfbffff                   jl 0x49eca006
49eca45b dd45e0                         fld qword ptr [ebp - 0x20]
49eca45e dc4608                         fadd qword ptr [esi + 8]
49eca461 eba0                           jmp 0x49eca403
49eca463 dd4608                         fld qword ptr [esi + 8]
49eca466 eb98                           jmp 0x49eca400
49eca468 ddd8                           fstp st(0)
49eca46a e9c0fcffff                     jmp 0x49eca12f
49eca46f ddd8                           fstp st(0)
49eca471 dbe2                           fnclex 
49eca473 e987feffff                     jmp 0x49eca2ff
49eca478 50                             push eax
49eca479 e8c29ef8ff                     call 0x49e54340
49eca47e e96dcafaff                     jmp 0x49e76ef0
49eca483 0fb64f08                       movzx ecx, byte ptr [edi + 8]
49eca487 0fb64608                       movzx eax, byte ptr [esi + 8]
49eca48b 03c1                           add eax, ecx
49eca48d 3dff000000                     cmp eax, 0xff
49eca492 8b4d10                         mov ecx, dword ptr [ebp + 0x10]
49eca495 0f8febfbffff                   jg 0x49eca086
49eca49b 884108                         mov byte ptr [ecx + 8], al
49eca49e 6a11                           push 0x11
49eca4a0 e933c4faff                     jmp 0x49e768d8
49eca4a5 6a0e                           push 0xe
49eca4a7 6a00                           push 0
49eca4a9 53                             push ebx
49eca4aa 56                             push esi
49eca4ab 8d45e8                         lea eax, [ebp - 0x18]
49eca4ae 50                             push eax
49eca4af e844acf8ff                     call 0x49e550f8
49eca4b4 85c0                           test eax, eax
49eca4b6 89450c                         mov dword ptr [ebp + 0xc], eax
49eca4b9 0f8c47fbffff                   jl 0x49eca006
49eca4bf 8d75e8                         lea esi, [ebp - 0x18]
49eca4c2 ff7510                         push dword ptr [ebp + 0x10]
49eca4c5 57                             push edi
49eca4c6 56                             push esi
49eca4c7 e83b79fbff                     call 0x49e81e07
49eca4cc 85c0                           test eax, eax
49eca4ce 89450c                         mov dword ptr [ebp + 0xc], eax
49eca4d1 0f8c49fbffff                   jl 0x49eca020
49eca4d7 6a0e                           push 0xe
49eca4d9 e9fac3faff                     jmp 0x49e768d8
49eca4de 6a0e                           push 0xe
49eca4e0 6a00                           push 0
49eca4e2 53                             push ebx
49eca4e3 57                             push edi
49eca4e4 8d45d8                         lea eax, [ebp - 0x28]
49eca4e7 50                             push eax
49eca4e8 e80bacf8ff                     call 0x49e550f8
49eca4ed 85c0                           test eax, eax
49eca4ef 89450c                         mov dword ptr [ebp + 0xc], eax
49eca4f2 0f8c0efbffff                   jl 0x49eca006
49eca4f8 8d7dd8                         lea edi, [ebp - 0x28]
49eca4fb ebc5                           jmp 0x49eca4c2
49eca4fd f6c520                         test ch, 0x20
49eca500 0f85f9faffff                   jne 0x49ec9fff
49eca506 83f924                         cmp ecx, 0x24
49eca509 e9e8faffff                     jmp 0x49ec9ff6
49eca50e 83f814                         cmp eax, 0x14
49eca511 0f84c6cdfaff                   je 0x49e772dd
49eca517 f6c420                         test ah, 0x20
49eca51a 750c                           jne 0x49eca528
49eca51c 83f824                         cmp eax, 0x24
49eca51f c7450c08000280                 mov dword ptr [ebp + 0xc], 0x80020008
49eca526 7507                           jne 0x49eca52f
49eca528 c7450c05000280                 mov dword ptr [ebp + 0xc], 0x80020005
49eca52f 8d45e0                         lea eax, [ebp - 0x20]
49eca532 3bf0                           cmp esi, eax
49eca534 7506                           jne 0x49eca53c
49eca536 50                             push eax
49eca537 e8049ef8ff                     call 0x49e54340
49eca53c 8d45d0                         lea eax, [ebp - 0x30]
49eca53f 3bf8                           cmp edi, eax
49eca541 7506                           jne 0x49eca549
49eca543 50                             push eax
49eca544 e8f79df8ff                     call 0x49e54340
49eca549 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca54c 832000                         and dword ptr [eax], 0
49eca54f 8b450c                         mov eax, dword ptr [ebp + 0xc]
49eca552 e9d5cdfaff                     jmp 0x49e7732c
49eca557 8d45e0                         lea eax, [ebp - 0x20]
49eca55a 50                             push eax
49eca55b 53                             push ebx
49eca55c ff7608                         push dword ptr [esi + 8]
49eca55f e81b05fbff                     call 0x49e7aa7f
49eca564 85c0                           test eax, eax
49eca566 89450c                         mov dword ptr [ebp + 0xc], eax
49eca569 7cde                           jl 0x49eca549
49eca56b 8d75e0                         lea esi, [ebp - 0x20]
49eca56e e95bcdfaff                     jmp 0x49e772ce
49eca573 8d45d0                         lea eax, [ebp - 0x30]
49eca576 50                             push eax
49eca577 53                             push ebx
49eca578 ff7708                         push dword ptr [edi + 8]
49eca57b e8ff04fbff                     call 0x49e7aa7f
49eca580 85c0                           test eax, eax
49eca582 89450c                         mov dword ptr [ebp + 0xc], eax
49eca585 7cc2                           jl 0x49eca549
49eca587 8d7dd0                         lea edi, [ebp - 0x30]
49eca58a e93fcdfaff                     jmp 0x49e772ce
49eca58f 6a05                           push 5
49eca591 6a00                           push 0
49eca593 53                             push ebx
49eca594 56                             push esi
49eca595 8d45e0                         lea eax, [ebp - 0x20]
49eca598 50                             push eax
49eca599 e85aabf8ff                     call 0x49e550f8
49eca59e 85c0                           test eax, eax
49eca5a0 89450c                         mov dword ptr [ebp + 0xc], eax
49eca5a3 7dc6                           jge 0x49eca56b
49eca5a5 eb88                           jmp 0x49eca52f
49eca5a7 6a05                           push 5
49eca5a9 6a00                           push 0
49eca5ab 53                             push ebx
49eca5ac 57                             push edi
49eca5ad 8d45d0                         lea eax, [ebp - 0x30]
49eca5b0 50                             push eax
49eca5b1 e842abf8ff                     call 0x49e550f8
49eca5b6 85c0                           test eax, eax
49eca5b8 89450c                         mov dword ptr [ebp + 0xc], eax
49eca5bb 7dca                           jge 0x49eca587
49eca5bd e96dffffff                     jmp 0x49eca52f
49eca5c2 c7450c05000280                 mov dword ptr [ebp + 0xc], 0x80020005
49eca5c9 e97bffffff                     jmp 0x49eca549
49eca5ce 33d2                           xor edx, edx
49eca5d0 42                             inc edx
49eca5d1 e94ecdfaff                     jmp 0x49e77324
49eca5d6 668b4608                       mov ax, word ptr [esi + 8]
49eca5da 8b4d10                         mov ecx, dword ptr [ebp + 0x10]
49eca5dd 66894108                       mov word ptr [ecx + 8], ax
49eca5e1 6a02                           push 2
49eca5e3 e93bcdfaff                     jmp 0x49e77323
49eca5e8 668b4708                       mov ax, word ptr [edi + 8]
49eca5ec 66f7d8                         neg ax
49eca5ef ebe9                           jmp 0x49eca5da
49eca5f1 8b7d10                         mov edi, dword ptr [ebp + 0x10]
49eca5f4 a5                             movsd dword ptr es:[edi], dword ptr [esi]
49eca5f5 a5                             movsd dword ptr es:[edi], dword ptr [esi]
49eca5f6 a5                             movsd dword ptr es:[edi], dword ptr [esi]
49eca5f7 a5                             movsd dword ptr es:[edi], dword ptr [esi]
49eca5f8 e92dcdfaff                     jmp 0x49e7732a
49eca5fd ff7510                         push dword ptr [ebp + 0x10]
49eca600 57                             push edi
49eca601 e8c0efffff                     call 0x49ec95c6
49eca606 e921cdfaff                     jmp 0x49e7732c
49eca60b 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca60e 6683600800                     and word ptr [eax + 8], 0
49eca613 ebcc                           jmp 0x49eca5e1
49eca615 0fb64608                       movzx eax, byte ptr [esi + 8]
49eca619 e96fcbfaff                     jmp 0x49e7718d
49eca61e 0fbf4608                       movsx eax, word ptr [esi + 8]
49eca622 0fb64f08                       movzx ecx, byte ptr [edi + 8]
49eca626 e966cbfaff                     jmp 0x49e77191
49eca62b 894108                         mov dword ptr [ecx + 8], eax
49eca62e 6a03                           push 3
49eca630 e9eeccfaff                     jmp 0x49e77323
49eca635 0fb67608                       movzx esi, byte ptr [esi + 8]
49eca639 e9c1ccfaff                     jmp 0x49e772ff
49eca63e 8b7608                         mov esi, dword ptr [esi + 8]
49eca641 0fb67f08                       movzx edi, byte ptr [edi + 8]
49eca645 e9b8ccfaff                     jmp 0x49e77302
49eca64a 0fb64608                       movzx eax, byte ptr [esi + 8]
49eca64e 99                             cdq 
49eca64f 8bc8                           mov ecx, eax
49eca651 8955fc                         mov dword ptr [ebp - 4], edx
49eca654 8b4708                         mov eax, dword ptr [edi + 8]
49eca657 8b570c                         mov edx, dword ptr [edi + 0xc]
49eca65a 8b75fc                         mov esi, dword ptr [ebp - 4]
49eca65d 894df8                         mov dword ptr [ebp - 8], ecx
49eca660 2bc8                           sub ecx, eax
49eca662 1bf2                           sbb esi, edx
49eca664 8955f4                         mov dword ptr [ebp - 0xc], edx
49eca667 3355fc                         xor edx, dword ptr [ebp - 4]
49eca66a 8945f0                         mov dword ptr [ebp - 0x10], eax
49eca66d bb00000080                     mov ebx, 0x80000000
49eca672 23d3                           and edx, ebx
49eca674 33c0                           xor eax, eax
49eca676 0bc2                           or eax, edx
49eca678 0f8480000000                   je 0x49eca6fe
49eca67e 8bd6                           mov edx, esi
49eca680 3355fc                         xor edx, dword ptr [ebp - 4]
49eca683 33c0                           xor eax, eax
49eca685 23d3                           and edx, ebx
49eca687 0bc2                           or eax, edx
49eca689 7473                           je 0x49eca6fe
49eca68b df6df8                         fild qword ptr [ebp - 8]
49eca68e df6df0                         fild qword ptr [ebp - 0x10]
49eca691 dee9                           fsubp st(1)
49eca693 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca696 dd5808                         fstp qword ptr [eax + 8]
49eca699 6a05                           push 5
49eca69b e983ccfaff                     jmp 0x49e77323
49eca6a0 8b460c                         mov eax, dword ptr [esi + 0xc]
49eca6a3 8945fc                         mov dword ptr [ebp - 4], eax
49eca6a6 0fb64708                       movzx eax, byte ptr [edi + 8]
49eca6aa 8b4e08                         mov ecx, dword ptr [esi + 8]
49eca6ad 99                             cdq 
49eca6ae ebaa                           jmp 0x49eca65a
49eca6b0 0fbf7608                       movsx esi, word ptr [esi + 8]
49eca6b4 e946ccfaff                     jmp 0x49e772ff
49eca6b9 0fbf4608                       movsx eax, word ptr [esi + 8]
49eca6bd eb8f                           jmp 0x49eca64e
49eca6bf 8b460c                         mov eax, dword ptr [esi + 0xc]
49eca6c2 8945fc                         mov dword ptr [ebp - 4], eax
49eca6c5 0fbf4708                       movsx eax, word ptr [edi + 8]
49eca6c9 ebdf                           jmp 0x49eca6aa
49eca6cb 33f0                           xor esi, eax
49eca6cd 85f3                           test ebx, esi
49eca6cf 0f8446ccfaff                   je 0x49e7731b
49eca6d5 db450c                         fild dword ptr [ebp + 0xc]
49eca6d8 da6508                         fisub dword ptr [ebp + 8]
49eca6db ebb6                           jmp 0x49eca693
49eca6dd 8b460c                         mov eax, dword ptr [esi + 0xc]
49eca6e0 8945fc                         mov dword ptr [ebp - 4], eax
49eca6e3 8b4708                         mov eax, dword ptr [edi + 8]
49eca6e6 ebc2                           jmp 0x49eca6aa
49eca6e8 8b4608                         mov eax, dword ptr [esi + 8]
49eca6eb e95effffff                     jmp 0x49eca64e
49eca6f0 8b460c                         mov eax, dword ptr [esi + 0xc]
49eca6f3 8b4e08                         mov ecx, dword ptr [esi + 8]
49eca6f6 8945fc                         mov dword ptr [ebp - 4], eax
49eca6f9 e956ffffff                     jmp 0x49eca654
49eca6fe 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca701 6a14                           push 0x14
49eca703 894808                         mov dword ptr [eax + 8], ecx
49eca706 89700c                         mov dword ptr [eax + 0xc], esi
49eca709 e915ccfaff                     jmp 0x49e77323
49eca70e db4608                         fild dword ptr [esi + 8]
49eca711 d86708                         fsub dword ptr [edi + 8]
49eca714 e97affffff                     jmp 0x49eca693
49eca719 d94608                         fld dword ptr [esi + 8]
49eca71c da6708                         fisub dword ptr [edi + 8]
49eca71f e96fffffff                     jmp 0x49eca693
49eca724 df6e08                         fild qword ptr [esi + 8]
49eca727 ebe8                           jmp 0x49eca711
49eca729 d94608                         fld dword ptr [esi + 8]
49eca72c df6f08                         fild qword ptr [edi + 8]
49eca72f e95dffffff                     jmp 0x49eca691
49eca734 0fb64708                       movzx eax, byte ptr [edi + 8]
49eca738 89450c                         mov dword ptr [ebp + 0xc], eax
49eca73b db450c                         fild dword ptr [ebp + 0xc]
49eca73e dc6e08                         fsubr qword ptr [esi + 8]
49eca741 e9b0d2faff                     jmp 0x49e779f6
49eca746 0fbf4708                       movsx eax, word ptr [edi + 8]
49eca74a 89450c                         mov dword ptr [ebp + 0xc], eax
49eca74d db450c                         fild dword ptr [ebp + 0xc]
49eca750 ebec                           jmp 0x49eca73e
49eca752 db4708                         fild dword ptr [edi + 8]
49eca755 ebe7                           jmp 0x49eca73e
49eca757 df6f08                         fild qword ptr [edi + 8]
49eca75a ebe2                           jmp 0x49eca73e
49eca75c d94708                         fld dword ptr [edi + 8]
49eca75f ebdd                           jmp 0x49eca73e
49eca761 0fb64608                       movzx eax, byte ptr [esi + 8]
49eca765 89450c                         mov dword ptr [ebp + 0xc], eax
49eca768 db450c                         fild dword ptr [ebp + 0xc]
49eca76b e983d2faff                     jmp 0x49e779f3
49eca770 0fbf4608                       movsx eax, word ptr [esi + 8]
49eca774 89450c                         mov dword ptr [ebp + 0xc], eax
49eca777 db450c                         fild dword ptr [ebp + 0xc]
49eca77a e974d2faff                     jmp 0x49e779f3
49eca77f db4608                         fild dword ptr [esi + 8]
49eca782 e96cd2faff                     jmp 0x49e779f3
49eca787 df6e08                         fild qword ptr [esi + 8]
49eca78a e964d2faff                     jmp 0x49e779f3
49eca78f d94608                         fld dword ptr [esi + 8]
49eca792 e95cd2faff                     jmp 0x49e779f3
49eca797 ddd8                           fstp st(0)
49eca799 dbe2                           fnclex 
49eca79b c7450c0a000280                 mov dword ptr [ebp + 0xc], 0x8002000a
49eca7a2 e9a2fdffff                     jmp 0x49eca549
49eca7a7 0fb64608                       movzx eax, byte ptr [esi + 8]
49eca7ab 89450c                         mov dword ptr [ebp + 0xc], eax
49eca7ae db450c                         fild dword ptr [ebp + 0xc]
49eca7b1 e925cafaff                     jmp 0x49e771db
49eca7b6 0fbf4608                       movsx eax, word ptr [esi + 8]
49eca7ba 89450c                         mov dword ptr [ebp + 0xc], eax
49eca7bd db450c                         fild dword ptr [ebp + 0xc]
49eca7c0 e916cafaff                     jmp 0x49e771db
49eca7c5 0fb64708                       movzx eax, byte ptr [edi + 8]
49eca7c9 d94608                         fld dword ptr [esi + 8]
49eca7cc 89450c                         mov dword ptr [ebp + 0xc], eax
49eca7cf db450c                         fild dword ptr [ebp + 0xc]
49eca7d2 dee9                           fsubp st(1)
49eca7d4 e905cafaff                     jmp 0x49e771de
49eca7d9 0fbf4708                       movsx eax, word ptr [edi + 8]
49eca7dd d94608                         fld dword ptr [esi + 8]
49eca7e0 89450c                         mov dword ptr [ebp + 0xc], eax
49eca7e3 db450c                         fild dword ptr [ebp + 0xc]
49eca7e6 ebea                           jmp 0x49eca7d2
49eca7e8 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca7eb dd5808                         fstp qword ptr [eax + 8]
49eca7ee 6a05                           push 5
49eca7f0 e92ecbfaff                     jmp 0x49e77323
49eca7f5 6a06                           push 6
49eca7f7 6a00                           push 0
49eca7f9 53                             push ebx
49eca7fa 56                             push esi
49eca7fb 8d45e0                         lea eax, [ebp - 0x20]
49eca7fe 50                             push eax
49eca7ff e8f4a8f8ff                     call 0x49e550f8
49eca804 85c0                           test eax, eax
49eca806 89450c                         mov dword ptr [ebp + 0xc], eax
49eca809 0f8c20fdffff                   jl 0x49eca52f
49eca80f 8d75e0                         lea esi, [ebp - 0x20]
49eca812 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca815 83c008                         add eax, 8
49eca818 50                             push eax
49eca819 ff770c                         push dword ptr [edi + 0xc]
49eca81c ff7708                         push dword ptr [edi + 8]
49eca81f ff760c                         push dword ptr [esi + 0xc]
49eca822 ff7608                         push dword ptr [esi + 8]
49eca825 e8f26ffbff                     call 0x49e8181c
49eca82a 85c0                           test eax, eax
49eca82c 89450c                         mov dword ptr [ebp + 0xc], eax
49eca82f 0f8c14fdffff                   jl 0x49eca549
49eca835 6a06                           push 6
49eca837 e9e7cafaff                     jmp 0x49e77323
49eca83c 6a06                           push 6
49eca83e 6a00                           push 0
49eca840 53                             push ebx
49eca841 57                             push edi
49eca842 8d45d0                         lea eax, [ebp - 0x30]
49eca845 50                             push eax
49eca846 e8ada8f8ff                     call 0x49e550f8
49eca84b 85c0                           test eax, eax
49eca84d 89450c                         mov dword ptr [ebp + 0xc], eax
49eca850 0f8cd9fcffff                   jl 0x49eca52f
49eca856 8d7dd0                         lea edi, [ebp - 0x30]
49eca859 ebb7                           jmp 0x49eca812
49eca85b 6a05                           push 5
49eca85d 6a00                           push 0
49eca85f 53                             push ebx
49eca860 56                             push esi
49eca861 8d45e0                         lea eax, [ebp - 0x20]
49eca864 50                             push eax
49eca865 e88ea8f8ff                     call 0x49e550f8
49eca86a 85c0                           test eax, eax
49eca86c 89450c                         mov dword ptr [ebp + 0xc], eax
49eca86f 0f8cbafcffff                   jl 0x49eca52f
49eca875 dd45e8                         fld qword ptr [ebp - 0x18]
49eca878 dc6708                         fsub qword ptr [edi + 8]
49eca87b dd55f0                         fst qword ptr [ebp - 0x10]
49eca87e b80000f07f                     mov eax, 0x7ff00000
49eca883 8b4df4                         mov ecx, dword ptr [ebp - 0xc]
49eca886 23c8                           and ecx, eax
49eca888 3bc8                           cmp ecx, eax
49eca88a 745b                           je 0x49eca8e7
49eca88c 8b4510                         mov eax, dword ptr [ebp + 0x10]
49eca88f d9c0                           fld st(0)
49eca891 dd5808                         fstp qword ptr [eax + 8]
49eca894 dc15f89be649                   fcom qword ptr [0x49e69bf8]
49eca89a dfe0                           fnstsw ax
49eca89c f6c405                         test ah, 5
49eca89f 7a3f                           jp 0x49eca8e0
49eca8a1 dc1d009ee649                   fcomp qword ptr [0x49e69e00]
49eca8a7 dfe0                           fnstsw ax
49eca8a9 f6c441                         test ah, 0x41
49eca8ac 0f85e7fdffff                   jne 0x49eca699
49eca8b2 6a07                           push 7
49eca8b4 e96acafaff                     jmp 0x49e77323
49eca8b9 6a05                           push 5
49eca8bb 6a00                           push 0
49eca8bd 53                             push ebx
49eca8be 57                             push edi
49eca8bf 8d45d0                         lea eax, [ebp - 0x30]
49eca8c2 50                             push eax
49eca8c3 e830a8f8ff                     call 0x49e550f8
49eca8c8 85c0                           test eax, eax
49eca8ca 89450c                         mov dword ptr [ebp + 0xc], eax
49eca8cd 0f8c5cfcffff                   jl 0x49eca52f
49eca8d3 dd4608                         fld qword ptr [esi + 8]
49eca8d6 dc65d8                         fsub qword ptr [ebp - 0x28]
49eca8d9 eba0                           jmp 0x49eca87b
49eca8db dd4608                         fld qword ptr [esi + 8]
49eca8de eb98                           jmp 0x49eca878
49eca8e0 ddd8                           fstp st(0)
49eca8e2 e9b2fdffff                     jmp 0x49eca699
49eca8e7 ddd8                           fstp st(0)
49eca8e9 dbe2                           fnclex 
49eca8eb e9abfeffff                     jmp 0x49eca79b
49eca8f0 0fb64f08                       movzx ecx, byte ptr [edi + 8]
49eca8f4 0fb64608                       movzx eax, byte ptr [esi + 8]
49eca8f8 2bc1                           sub eax, ecx
49eca8fa 8b4d10                         mov ecx, dword ptr [ebp + 0x10]
49eca8fd 0f88dafcffff                   js 0x49eca5dd
49eca903 884108                         mov byte ptr [ecx + 8], al
49eca906 6a11                           push 0x11
49eca908 e916cafaff                     jmp 0x49e77323
49eca90d 6a0e                           push 0xe
49eca90f 6a00                           push 0
49eca911 53                             push ebx
49eca912 56                             push esi
49eca913 8d45e0                         lea eax, [ebp - 0x20]
49eca916 50                             push eax
49eca917 e8dca7f8ff                     call 0x49e550f8
49eca91c 85c0                           test eax, eax
49eca91e 89450c                         mov dword ptr [ebp + 0xc], eax
49eca921 0f8c08fcffff                   jl 0x49eca52f
49eca927 8d75e0                         lea esi, [ebp - 0x20]
49eca92a ff7510                         push dword ptr [ebp + 0x10]
49eca92d 57                             push edi
49eca92e 56                             push esi
49eca92f e8c774fbff                     call 0x49e81dfb
49eca934 85c0                           test eax, eax
49eca936 89450c                         mov dword ptr [ebp + 0xc], eax
49eca939 0f8c0afcffff                   jl 0x49eca549
49eca93f 6a0e                           push 0xe
49eca941 e9ddc9faff                     jmp 0x49e77323
49eca946 6a0e                           push 0xe
49eca948 6a00                           push 0
49eca94a 53                             push ebx
49eca94b 57                             push edi
49eca94c 8d45d0                         lea eax, [ebp - 0x30]
49eca94f 50                             push eax
49eca950 e8a3a7f8ff                     call 0x49e550f8
49eca955 85c0                           test eax, eax
49eca957 89450c                         mov dword ptr [ebp + 0xc], eax
49eca95a 0f8ccffbffff                   jl 0x49eca52f
49eca960 8d7dd0                         lea edi, [ebp - 0x30]
49eca963 ebc5                           jmp 0x49eca92a
49eca965 f6c520                         test ch, 0x20
49eca968 0f85bafbffff                   jne 0x49eca528
49eca96e 83f924                         cmp ecx, 0x24
49eca971 e9a9fbffff                     jmp 0x49eca51f
49eca976 90                             nop 
49eca977 90                             nop 
49eca978 90                             nop 
49eca979 90                             nop 
49eca97a 90                             nop 

