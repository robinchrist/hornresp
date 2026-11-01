; oant4ts.dll 2.40.4519.0 VarR8Round RVA0x809b3 imageBase0x703f0000 linear-to-next-export 85 bytes
704709b3 55                             push ebp
704709b4 8bec                           mov ebp, esp
704709b6 8b4d10                         mov ecx, dword ptr [ebp + 0x10]
704709b9 85c9                           test ecx, ecx
704709bb 7c42                           jl 0x704709ff
704709bd 83f916                         cmp ecx, 0x16
704709c0 7f3d                           jg 0x704709ff
704709c2 dd4508                         fld qword ptr [ebp + 8]
704709c5 d9c0                           fld st(0)
704709c7 d9e1                           fabs 
704709c9 dc1d88124070                   fcomp qword ptr [0x70401288]
704709cf dfe0                           fnstsw ax
704709d1 9e                             sahf 
704709d2 731e                           jae 0x704709f2
704709d4 dc0ccdf0f54770                 fmul qword ptr [ecx*8 + 0x7047f5f0]
704709db 8d04cdf0f54770                 lea eax, [ecx*8 + 0x7047f5f0]
704709e2 dd5d08                         fstp qword ptr [ebp + 8]
704709e5 dd4508                         fld qword ptr [ebp + 8]
704709e8 d9fc                           frndint 
704709ea dd5d08                         fstp qword ptr [ebp + 8]
704709ed dd4508                         fld qword ptr [ebp + 8]
704709f0 dc30                           fdiv qword ptr [eax]
704709f2 8b4514                         mov eax, dword ptr [ebp + 0x14]
704709f5 d9c0                           fld st(0)
704709f7 dd18                           fstp qword ptr [eax]
704709f9 33c0                           xor eax, eax
704709fb ddd8                           fstp st(0)
704709fd eb05                           jmp 0x70470a04
704709ff b857000780                     mov eax, 0x80070057
70470a04 5d                             pop ebp
70470a05 c21000                         ret 0x10

; oant4ts.dll 2.40.4519.0 VarRound RVA0x80757 imageBase0x703f0000 linear-to-next-export 431 bytes
70470757 55                             push ebp
70470758 8bec                           mov ebp, esp
7047075a 83ec18                         sub esp, 0x18
7047075d 837d0c00                       cmp dword ptr [ebp + 0xc], 0
70470761 53                             push ebx
70470762 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
70470765 56                             push esi
70470766 57                             push edi
70470767 7d0a                           jge 0x70470773
70470769 bf57000780                     mov edi, 0x80070057
7047076e e93f010000                     jmp 0x704708b2
70470773 8b7508                         mov esi, dword ptr [ebp + 8]
70470776 0fb706                         movzx eax, word ptr [esi]
70470779 83f811                         cmp eax, 0x11
7047077c 894508                         mov dword ptr [ebp + 8], eax
7047077f 0f8707010000                   ja 0x7047088c
70470785 ff2485be084770                 jmp dword ptr [eax*4 + 0x704708be]
7047078c 8d45e8                         lea eax, [ebp - 0x18]
7047078f 50                             push eax
70470790 6800040000                     push 0x400
70470795 ff7608                         push dword ptr [esi + 8]
70470798 e883d3faff                     call 0x7041db20
7047079d 8bf8                           mov edi, eax
7047079f 85ff                           test edi, edi
704707a1 0f8c0b010000                   jl 0x704708b2
704707a7 0fb745e8                       movzx eax, word ptr [ebp - 0x18]
704707ab 8d75e8                         lea esi, [ebp - 0x18]
704707ae ebc9                           jmp 0x70470779
704707b0 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
704707b3 c7450802000000                 mov dword ptr [ebp + 8], 2
704707ba 83630800                       and dword ptr [ebx + 8], 0
704707be e9b7000000                     jmp 0x7047087a
704707c3 c7450802000000                 mov dword ptr [ebp + 8], 2
704707ca 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
704707cd 8b4608                         mov eax, dword ptr [esi + 8]
704707d0 894308                         mov dword ptr [ebx + 8], eax
704707d3 e9a2000000                     jmp 0x7047087a
704707d8 8d45f8                         lea eax, [ebp - 8]
704707db d94608                         fld dword ptr [esi + 8]
704707de 50                             push eax
704707df ff750c                         push dword ptr [ebp + 0xc]
704707e2 51                             push ecx
704707e3 51                             push ecx
704707e4 dd1c24                         fstp qword ptr [esp]
704707e7 e8c7010000                     call 0x704709b3 ; VarR8Round
704707ec 8bf8                           mov edi, eax
704707ee 85ff                           test edi, edi
704707f0 0f8cbc000000                   jl 0x704708b2
704707f6 dd45f8                         fld qword ptr [ebp - 8]
704707f9 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
704707fc d95b08                         fstp dword ptr [ebx + 8]
704707ff eb79                           jmp 0x7047087a
70470801 8d45f8                         lea eax, [ebp - 8]
70470804 50                             push eax
70470805 6a00                           push 0
70470807 6800040000                     push 0x400
7047080c ff7608                         push dword ptr [esi + 8]
7047080f e86ce1faff                     call 0x7041e980
70470814 8bf8                           mov edi, eax
70470816 8d45e8                         lea eax, [ebp - 0x18]
70470819 3bf0                           cmp esi, eax
7047081b 7508                           jne 0x70470825
7047081d ff75f0                         push dword ptr [ebp - 0x10]
70470820 e83b8bfaff                     call 0x70419360
70470825 85ff                           test edi, edi
70470827 0f8c85000000                   jl 0x704708b2
7047082d dd45f8                         fld qword ptr [ebp - 8]
70470830 8d4308                         lea eax, [ebx + 8]
70470833 c7450805000000                 mov dword ptr [ebp + 8], 5
7047083a 50                             push eax
7047083b ff750c                         push dword ptr [ebp + 0xc]
7047083e eb0a                           jmp 0x7047084a
70470840 dd4608                         fld qword ptr [esi + 8]
70470843 8d4308                         lea eax, [ebx + 8]
70470846 50                             push eax
70470847 ff750c                         push dword ptr [ebp + 0xc]
7047084a 51                             push ecx
7047084b 51                             push ecx
7047084c dd1c24                         fstp qword ptr [esp]
7047084f e85f010000                     call 0x704709b3 ; VarR8Round
70470854 eb1e                           jmp 0x70470874
70470856 8d4308                         lea eax, [ebx + 8]
70470859 50                             push eax
7047085a ff750c                         push dword ptr [ebp + 0xc]
7047085d ff760c                         push dword ptr [esi + 0xc]
70470860 ff7608                         push dword ptr [esi + 8]
70470863 e89e000000                     call 0x70470906 ; VarCyRound
70470868 eb0a                           jmp 0x70470874
7047086a 53                             push ebx
7047086b ff750c                         push dword ptr [ebp + 0xc]
7047086e 56                             push esi
7047086f e83b470000                     call 0x70474faf ; VarDecRound
70470874 8bf8                           mov edi, eax
70470876 85ff                           test edi, edi
70470878 7c38                           jl 0x704708b2
7047087a 668b4508                       mov ax, word ptr [ebp + 8]
7047087e 668903                         mov word ptr [ebx], ax
70470881 33c0                           xor eax, eax
70470883 eb32                           jmp 0x704708b7
70470885 b805000280                     mov eax, 0x80020005
7047088a eb2b                           jmp 0x704708b7
7047088c f6450920                       test byte ptr [ebp + 9], 0x20
70470890 750b                           jne 0x7047089d
70470892 837d0824                       cmp dword ptr [ebp + 8], 0x24
70470896 bf08000280                     mov edi, 0x80020008
7047089b 7505                           jne 0x704708a2
7047089d bf05000280                     mov edi, 0x80020005
704708a2 8d45e8                         lea eax, [ebp - 0x18]
704708a5 3bf0                           cmp esi, eax
704708a7 7509                           jne 0x704708b2
704708a9 8d45e8                         lea eax, [ebp - 0x18]
704708ac 50                             push eax
704708ad e88eaefaff                     call 0x7041b740
704708b2 832300                         and dword ptr [ebx], 0
704708b5 8bc7                           mov eax, edi
704708b7 5f                             pop edi
704708b8 5e                             pop esi
704708b9 5b                             pop ebx
704708ba c9                             leave 
704708bb c20c00                         ret 0xc
704708be b007                           mov al, 7
704708c0 47                             inc edi
704708c1 707a                           jo 0x7047093d
704708c3 084770                         or byte ptr [edi + 0x70], al
704708c6 ca0747                         retf 0x4707
704708c9 70ca                           jo 0x70470895
704708cb 07                             pop es
704708cc 47                             inc edi
704708cd 70d8                           jo 0x704708a7
704708cf 07                             pop es
704708d0 47                             inc edi
704708d1 7040                           jo 0x70470913
704708d3 084770                         or byte ptr [edi + 0x70], al
704708d6 56                             push esi
704708d7 084770                         or byte ptr [edi + 0x70], al
704708da 40                             inc eax
704708db 084770                         or byte ptr [edi + 0x70], al
704708de 0108                           add dword ptr [eax], ecx
704708e0 47                             inc edi
704708e1 708c                           jo 0x7047086f
704708e3 07                             pop es
704708e4 47                             inc edi
704708e5 7085                           jo 0x7047086c
704708e7 084770                         or byte ptr [edi + 0x70], al
704708ea c3                             ret 
704708eb 07                             pop es
704708ec 47                             inc edi
704708ed 708c                           jo 0x7047087b
704708ef 084770                         or byte ptr [edi + 0x70], al
704708f2 8508                           test dword ptr [eax], ecx
704708f4 47                             inc edi
704708f5 706a                           jo 0x70470961
704708f7 084770                         or byte ptr [edi + 0x70], al
704708fa 8c08                           mov word ptr [eax], cs
704708fc 47                             inc edi
704708fd 708c                           jo 0x7047088b
704708ff 084770                         or byte ptr [edi + 0x70], al
70470902 ca0747                         retf 0x4707

