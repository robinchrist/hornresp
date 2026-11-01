; oant4.dll 2.40.4519.0 VarR8Round RVA0x809b3 imageBase0x766f0000 linear-to-next-export 85 bytes
767709b3 55                             push ebp
767709b4 8bec                           mov ebp, esp
767709b6 8b4d10                         mov ecx, dword ptr [ebp + 0x10]
767709b9 85c9                           test ecx, ecx
767709bb 7c42                           jl 0x767709ff
767709bd 83f916                         cmp ecx, 0x16
767709c0 7f3d                           jg 0x767709ff
767709c2 dd4508                         fld qword ptr [ebp + 8]
767709c5 d9c0                           fld st(0)
767709c7 d9e1                           fabs 
767709c9 dc1d88127076                   fcomp qword ptr [0x76701288]
767709cf dfe0                           fnstsw ax
767709d1 9e                             sahf 
767709d2 731e                           jae 0x767709f2
767709d4 dc0ccdf0f57776                 fmul qword ptr [ecx*8 + 0x7677f5f0]
767709db 8d04cdf0f57776                 lea eax, [ecx*8 + 0x7677f5f0]
767709e2 dd5d08                         fstp qword ptr [ebp + 8]
767709e5 dd4508                         fld qword ptr [ebp + 8]
767709e8 d9fc                           frndint 
767709ea dd5d08                         fstp qword ptr [ebp + 8]
767709ed dd4508                         fld qword ptr [ebp + 8]
767709f0 dc30                           fdiv qword ptr [eax]
767709f2 8b4514                         mov eax, dword ptr [ebp + 0x14]
767709f5 d9c0                           fld st(0)
767709f7 dd18                           fstp qword ptr [eax]
767709f9 33c0                           xor eax, eax
767709fb ddd8                           fstp st(0)
767709fd eb05                           jmp 0x76770a04
767709ff b857000780                     mov eax, 0x80070057
76770a04 5d                             pop ebp
76770a05 c21000                         ret 0x10

; oant4.dll 2.40.4519.0 VarRound RVA0x80757 imageBase0x766f0000 linear-to-next-export 431 bytes
76770757 55                             push ebp
76770758 8bec                           mov ebp, esp
7677075a 83ec18                         sub esp, 0x18
7677075d 837d0c00                       cmp dword ptr [ebp + 0xc], 0
76770761 53                             push ebx
76770762 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
76770765 56                             push esi
76770766 57                             push edi
76770767 7d0a                           jge 0x76770773
76770769 bf57000780                     mov edi, 0x80070057
7677076e e93f010000                     jmp 0x767708b2
76770773 8b7508                         mov esi, dword ptr [ebp + 8]
76770776 0fb706                         movzx eax, word ptr [esi]
76770779 83f811                         cmp eax, 0x11
7677077c 894508                         mov dword ptr [ebp + 8], eax
7677077f 0f8707010000                   ja 0x7677088c
76770785 ff2485be087776                 jmp dword ptr [eax*4 + 0x767708be]
7677078c 8d45e8                         lea eax, [ebp - 0x18]
7677078f 50                             push eax
76770790 6800040000                     push 0x400
76770795 ff7608                         push dword ptr [esi + 8]
76770798 e883d3faff                     call 0x7671db20
7677079d 8bf8                           mov edi, eax
7677079f 85ff                           test edi, edi
767707a1 0f8c0b010000                   jl 0x767708b2
767707a7 0fb745e8                       movzx eax, word ptr [ebp - 0x18]
767707ab 8d75e8                         lea esi, [ebp - 0x18]
767707ae ebc9                           jmp 0x76770779
767707b0 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
767707b3 c7450802000000                 mov dword ptr [ebp + 8], 2
767707ba 83630800                       and dword ptr [ebx + 8], 0
767707be e9b7000000                     jmp 0x7677087a
767707c3 c7450802000000                 mov dword ptr [ebp + 8], 2
767707ca 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
767707cd 8b4608                         mov eax, dword ptr [esi + 8]
767707d0 894308                         mov dword ptr [ebx + 8], eax
767707d3 e9a2000000                     jmp 0x7677087a
767707d8 8d45f8                         lea eax, [ebp - 8]
767707db d94608                         fld dword ptr [esi + 8]
767707de 50                             push eax
767707df ff750c                         push dword ptr [ebp + 0xc]
767707e2 51                             push ecx
767707e3 51                             push ecx
767707e4 dd1c24                         fstp qword ptr [esp]
767707e7 e8c7010000                     call 0x767709b3 ; VarR8Round
767707ec 8bf8                           mov edi, eax
767707ee 85ff                           test edi, edi
767707f0 0f8cbc000000                   jl 0x767708b2
767707f6 dd45f8                         fld qword ptr [ebp - 8]
767707f9 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
767707fc d95b08                         fstp dword ptr [ebx + 8]
767707ff eb79                           jmp 0x7677087a
76770801 8d45f8                         lea eax, [ebp - 8]
76770804 50                             push eax
76770805 6a00                           push 0
76770807 6800040000                     push 0x400
7677080c ff7608                         push dword ptr [esi + 8]
7677080f e86ce1faff                     call 0x7671e980
76770814 8bf8                           mov edi, eax
76770816 8d45e8                         lea eax, [ebp - 0x18]
76770819 3bf0                           cmp esi, eax
7677081b 7508                           jne 0x76770825
7677081d ff75f0                         push dword ptr [ebp - 0x10]
76770820 e83b8bfaff                     call 0x76719360
76770825 85ff                           test edi, edi
76770827 0f8c85000000                   jl 0x767708b2
7677082d dd45f8                         fld qword ptr [ebp - 8]
76770830 8d4308                         lea eax, [ebx + 8]
76770833 c7450805000000                 mov dword ptr [ebp + 8], 5
7677083a 50                             push eax
7677083b ff750c                         push dword ptr [ebp + 0xc]
7677083e eb0a                           jmp 0x7677084a
76770840 dd4608                         fld qword ptr [esi + 8]
76770843 8d4308                         lea eax, [ebx + 8]
76770846 50                             push eax
76770847 ff750c                         push dword ptr [ebp + 0xc]
7677084a 51                             push ecx
7677084b 51                             push ecx
7677084c dd1c24                         fstp qword ptr [esp]
7677084f e85f010000                     call 0x767709b3 ; VarR8Round
76770854 eb1e                           jmp 0x76770874
76770856 8d4308                         lea eax, [ebx + 8]
76770859 50                             push eax
7677085a ff750c                         push dword ptr [ebp + 0xc]
7677085d ff760c                         push dword ptr [esi + 0xc]
76770860 ff7608                         push dword ptr [esi + 8]
76770863 e89e000000                     call 0x76770906 ; VarCyRound
76770868 eb0a                           jmp 0x76770874
7677086a 53                             push ebx
7677086b ff750c                         push dword ptr [ebp + 0xc]
7677086e 56                             push esi
7677086f e83b470000                     call 0x76774faf ; VarDecRound
76770874 8bf8                           mov edi, eax
76770876 85ff                           test edi, edi
76770878 7c38                           jl 0x767708b2
7677087a 668b4508                       mov ax, word ptr [ebp + 8]
7677087e 668903                         mov word ptr [ebx], ax
76770881 33c0                           xor eax, eax
76770883 eb32                           jmp 0x767708b7
76770885 b805000280                     mov eax, 0x80020005
7677088a eb2b                           jmp 0x767708b7
7677088c f6450920                       test byte ptr [ebp + 9], 0x20
76770890 750b                           jne 0x7677089d
76770892 837d0824                       cmp dword ptr [ebp + 8], 0x24
76770896 bf08000280                     mov edi, 0x80020008
7677089b 7505                           jne 0x767708a2
7677089d bf05000280                     mov edi, 0x80020005
767708a2 8d45e8                         lea eax, [ebp - 0x18]
767708a5 3bf0                           cmp esi, eax
767708a7 7509                           jne 0x767708b2
767708a9 8d45e8                         lea eax, [ebp - 0x18]
767708ac 50                             push eax
767708ad e88eaefaff                     call 0x7671b740
767708b2 832300                         and dword ptr [ebx], 0
767708b5 8bc7                           mov eax, edi
767708b7 5f                             pop edi
767708b8 5e                             pop esi
767708b9 5b                             pop ebx
767708ba c9                             leave 
767708bb c20c00                         ret 0xc
767708be b007                           mov al, 7
767708c0 7776                           ja 0x76770938
767708c2 7a08                           jp 0x767708cc
767708c4 7776                           ja 0x7677093c
767708c6 ca0777                         retf 0x7707
767708c9 76ca                           jbe 0x76770895
767708cb 07                             pop es
767708cc 7776                           ja 0x76770944
767708ce d807                           fadd dword ptr [edi]
767708d0 7776                           ja 0x76770948
767708d2 40                             inc eax
767708d3 087776                         or byte ptr [edi + 0x76], dh
767708d6 56                             push esi
767708d7 087776                         or byte ptr [edi + 0x76], dh
767708da 40                             inc eax
767708db 087776                         or byte ptr [edi + 0x76], dh
767708de 0108                           add dword ptr [eax], ecx
767708e0 7776                           ja 0x76770958
767708e2 8c07                           mov word ptr [edi], es
767708e4 7776                           ja 0x7677095c
767708e6 8508                           test dword ptr [eax], ecx
767708e8 7776                           ja 0x76770960
767708ea c3                             ret 
767708eb 07                             pop es
767708ec 7776                           ja 0x76770964
767708ee 8c08                           mov word ptr [eax], cs
767708f0 7776                           ja 0x76770968
767708f2 8508                           test dword ptr [eax], ecx
767708f4 7776                           ja 0x7677096c
767708f6 6a08                           push 8
767708f8 7776                           ja 0x76770970
767708fa 8c08                           mov word ptr [eax], cs
767708fc 7776                           ja 0x76770974
767708fe 8c08                           mov word ptr [eax], cs
76770900 7776                           ja 0x76770978
76770902 ca0777                         retf 0x7707

