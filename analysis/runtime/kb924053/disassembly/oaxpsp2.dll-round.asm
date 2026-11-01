; oaxpsp2.dll 5.1.2600.2958 VarR8Round RVA0x79c42 imageBase0x77120000 linear-to-next-export 99 bytes
77199c42 8bff                           mov edi, edi
77199c44 55                             push ebp
77199c45 8bec                           mov ebp, esp
77199c47 8b4d10                         mov ecx, dword ptr [ebp + 0x10]
77199c4a 85c9                           test ecx, ecx
77199c4c 7c3f                           jl 0x77199c8d
77199c4e 83f916                         cmp ecx, 0x16
77199c51 7f3a                           jg 0x77199c8d
77199c53 dd4508                         fld qword ptr [ebp + 8]
77199c56 d9c0                           fld st(0)
77199c58 d9e1                           fabs 
77199c5a dc1d989c1977                   fcomp qword ptr [0x77199c98]
77199c60 dfe0                           fnstsw ax
77199c62 f6c405                         test ah, 5
77199c65 7a19                           jp 0x77199c80
77199c67 8d04cd782e1a77                 lea eax, [ecx*8 + 0x771a2e78]
77199c6e dc08                           fmul qword ptr [eax]
77199c70 dd5d08                         fstp qword ptr [ebp + 8]
77199c73 dd4508                         fld qword ptr [ebp + 8]
77199c76 d9fc                           frndint 
77199c78 dd5d08                         fstp qword ptr [ebp + 8]
77199c7b dd4508                         fld qword ptr [ebp + 8]
77199c7e dc30                           fdiv qword ptr [eax]
77199c80 8b4514                         mov eax, dword ptr [ebp + 0x14]
77199c83 d9c0                           fld st(0)
77199c85 dd18                           fstp qword ptr [eax]
77199c87 33c0                           xor eax, eax
77199c89 ddd8                           fstp st(0)
77199c8b eb05                           jmp 0x77199c92
77199c8d b857000780                     mov eax, 0x80070057
77199c92 5d                             pop ebp
77199c93 c21000                         ret 0x10
77199c96 90                             nop 
77199c97 90                             nop 
77199c98 0080e03779c3                   add byte ptr [eax - 0x3c86c820], al
77199c9e 41                             inc ecx
77199c9f 43                             inc ebx
77199ca0 90                             nop 
77199ca1 90                             nop 
77199ca2 90                             nop 
77199ca3 90                             nop 
77199ca4 90                             nop 

; oaxpsp2.dll 5.1.2600.2958 VarRound RVA0x79ca5 imageBase0x77120000 linear-to-next-export 455 bytes
77199ca5 8bff                           mov edi, edi
77199ca7 55                             push ebp
77199ca8 8bec                           mov ebp, esp
77199caa 83ec18                         sub esp, 0x18
77199cad 837d0c00                       cmp dword ptr [ebp + 0xc], 0
77199cb1 53                             push ebx
77199cb2 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
77199cb5 56                             push esi
77199cb6 57                             push edi
77199cb7 7d07                           jge 0x77199cc0
77199cb9 bf57000780                     mov edi, 0x80070057
77199cbe eb62                           jmp 0x77199d22
77199cc0 8b7508                         mov esi, dword ptr [ebp + 8]
77199cc3 0fb706                         movzx eax, word ptr [esi]
77199cc6 eb2f                           jmp 0x77199cf7
77199cc8 8b4508                         mov eax, dword ptr [ebp + 8]
77199ccb 0fb680519e1977                 movzx eax, byte ptr [eax + 0x77199e51]
77199cd2 ff24851d9e1977                 jmp dword ptr [eax*4 + 0x77199e1d]
77199cd9 8d45e8                         lea eax, [ebp - 0x18]
77199cdc 50                             push eax
77199cdd 6800040000                     push 0x400
77199ce2 ff7608                         push dword ptr [esi + 8]
77199ce5 e86579fdff                     call 0x7717164f
77199cea 8bf8                           mov edi, eax
77199cec 85ff                           test edi, edi
77199cee 7c32                           jl 0x77199d22
77199cf0 0fb745e8                       movzx eax, word ptr [ebp - 0x18]
77199cf4 8d75e8                         lea esi, [ebp - 0x18]
77199cf7 83f815                         cmp eax, 0x15
77199cfa 894508                         mov dword ptr [ebp + 8], eax
77199cfd 76c9                           jbe 0x77199cc8
77199cff f6450920                       test byte ptr [ebp + 9], 0x20
77199d03 750b                           jne 0x77199d10
77199d05 837d0824                       cmp dword ptr [ebp + 8], 0x24
77199d09 bf08000280                     mov edi, 0x80020008
77199d0e 7505                           jne 0x77199d15
77199d10 bf05000280                     mov edi, 0x80020005
77199d15 8d45e8                         lea eax, [ebp - 0x18]
77199d18 3bf0                           cmp esi, eax
77199d1a 7506                           jne 0x77199d22
77199d1c 50                             push eax
77199d1d e8feabf8ff                     call 0x77124920
77199d22 832300                         and dword ptr [ebx], 0
77199d25 8bc7                           mov eax, edi
77199d27 5f                             pop edi
77199d28 5e                             pop esi
77199d29 5b                             pop ebx
77199d2a c9                             leave 
77199d2b c20c00                         ret 0xc
77199d2e 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
77199d31 83630800                       and dword ptr [ebx + 8], 0
77199d35 c7450802000000                 mov dword ptr [ebp + 8], 2
77199d3c e9c4000000                     jmp 0x77199e05
77199d41 c7450802000000                 mov dword ptr [ebp + 8], 2
77199d48 8b4608                         mov eax, dword ptr [esi + 8]
77199d4b 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
77199d4e 894308                         mov dword ptr [ebx + 8], eax
77199d51 e9af000000                     jmp 0x77199e05
77199d56 8b4608                         mov eax, dword ptr [esi + 8]
77199d59 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
77199d5c 894308                         mov dword ptr [ebx + 8], eax
77199d5f 8b460c                         mov eax, dword ptr [esi + 0xc]
77199d62 89430c                         mov dword ptr [ebx + 0xc], eax
77199d65 e99b000000                     jmp 0x77199e05
77199d6a d94608                         fld dword ptr [esi + 8]
77199d6d 8d45f8                         lea eax, [ebp - 8]
77199d70 50                             push eax
77199d71 ff750c                         push dword ptr [ebp + 0xc]
77199d74 51                             push ecx
77199d75 51                             push ecx
77199d76 dd1c24                         fstp qword ptr [esp]
77199d79 e8c4feffff                     call 0x77199c42 ; VarR8Round
77199d7e 8bf8                           mov edi, eax
77199d80 85ff                           test edi, edi
77199d82 7c9e                           jl 0x77199d22
77199d84 dd45f8                         fld qword ptr [ebp - 8]
77199d87 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
77199d8a d95b08                         fstp dword ptr [ebx + 8]
77199d8d eb76                           jmp 0x77199e05
77199d8f 8d45f8                         lea eax, [ebp - 8]
77199d92 50                             push eax
77199d93 6a00                           push 0
77199d95 6800040000                     push 0x400
77199d9a ff7608                         push dword ptr [esi + 8]
77199d9d e85828faff                     call 0x7713c5fa
77199da2 8bf8                           mov edi, eax
77199da4 8d45e8                         lea eax, [ebp - 0x18]
77199da7 3bf0                           cmp esi, eax
77199da9 7508                           jne 0x77199db3
77199dab ff75f0                         push dword ptr [ebp - 0x10]
77199dae e8cdaaf8ff                     call 0x77124880
77199db3 85ff                           test edi, edi
77199db5 0f8c67ffffff                   jl 0x77199d22
77199dbb dd45f8                         fld qword ptr [ebp - 8]
77199dbe c7450805000000                 mov dword ptr [ebp + 8], 5
77199dc5 eb03                           jmp 0x77199dca
77199dc7 dd4608                         fld qword ptr [esi + 8]
77199dca 8d4308                         lea eax, [ebx + 8]
77199dcd 50                             push eax
77199dce ff750c                         push dword ptr [ebp + 0xc]
77199dd1 51                             push ecx
77199dd2 51                             push ecx
77199dd3 dd1c24                         fstp qword ptr [esp]
77199dd6 e867feffff                     call 0x77199c42 ; VarR8Round
77199ddb eb1e                           jmp 0x77199dfb
77199ddd 8d4308                         lea eax, [ebx + 8]
77199de0 50                             push eax
77199de1 ff750c                         push dword ptr [ebp + 0xc]
77199de4 ff760c                         push dword ptr [esi + 0xc]
77199de7 ff7608                         push dword ptr [esi + 8]
77199dea e8affdffff                     call 0x77199b9e ; VarCyRound
77199def eb0a                           jmp 0x77199dfb
77199df1 53                             push ebx
77199df2 ff750c                         push dword ptr [ebp + 0xc]
77199df5 56                             push esi
77199df6 e81889fbff                     call 0x77152713 ; VarDecRound
77199dfb 8bf8                           mov edi, eax
77199dfd 85ff                           test edi, edi
77199dff 0f8c1dffffff                   jl 0x77199d22
77199e05 668b4508                       mov ax, word ptr [ebp + 8]
77199e09 668903                         mov word ptr [ebx], ax
77199e0c 33c0                           xor eax, eax
77199e0e e914ffffff                     jmp 0x77199d27
77199e13 b805000280                     mov eax, 0x80020005
77199e18 e90affffff                     jmp 0x77199d27
77199e1d 2e9d                           popfd 
77199e1f 197705                         sbb dword ptr [edi + 5], esi
77199e22 9e                             sahf 
77199e23 197748                         sbb dword ptr [edi + 0x48], esi
77199e26 9d                             popfd 
77199e27 19776a                         sbb dword ptr [edi + 0x6a], esi
77199e2a 9d                             popfd 
77199e2b 1977c7                         sbb dword ptr [edi - 0x39], esi
77199e2e 9d                             popfd 
77199e2f 1977dd                         sbb dword ptr [edi - 0x23], esi
77199e32 9d                             popfd 
77199e33 19778f                         sbb dword ptr [edi - 0x71], esi
77199e36 9d                             popfd 
77199e37 1977d9                         sbb dword ptr [edi - 0x27], esi
77199e3a 9c                             pushfd 
77199e3b 197713                         sbb dword ptr [edi + 0x13], esi
77199e3e 9e                             sahf 
77199e3f 197741                         sbb dword ptr [edi + 0x41], esi
77199e42 9d                             popfd 
77199e43 1977f1                         sbb dword ptr [edi - 0xf], esi
77199e46 9d                             popfd 
77199e47 197756                         sbb dword ptr [edi + 0x56], esi
77199e4a 9d                             popfd 
77199e4b 1977ff                         sbb dword ptr [edi - 1], esi
77199e4e 9c                             pushfd 
77199e4f 197700                         sbb dword ptr [edi], esi
77199e52 0102                           add dword ptr [edx], eax
77199e54 0203                           add al, byte ptr [ebx]
77199e56 0405                           add al, 5
77199e58 0406                           add al, 6
77199e5a 07                             pop es
77199e5b 0809                           or byte ptr [ecx], cl
77199e5d 0c08                           or al, 8
77199e5f 0a0c0c                         or cl, byte ptr [esp + ecx]
77199e62 020c0c                         add cl, byte ptr [esp + ecx]
77199e65 0b0b                           or ecx, dword ptr [ebx]
77199e67 90                             nop 
77199e68 90                             nop 
77199e69 90                             nop 
77199e6a 90                             nop 
77199e6b 90                             nop 

