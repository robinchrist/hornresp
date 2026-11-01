
0x7346637d export=0x7346637d IAT=0x0
7346637d: c21000                 ret 0x10

0x734463a8 export=0x734463a8 IAT=0x0
734463a8: 8b06                   mov eax, dword ptr [esi]
734463aa: 85c0                   test eax, eax
734463ac: 74ee                   je 0x7344639c
734463ae: 8b08                   mov ecx, dword ptr [eax]
734463b0: 50                     push eax
734463b1: ff5108                 call dword ptr [ecx + 8]
734463b4: 832600                 and dword ptr [esi], 0
734463b7: ebe3                   jmp 0x7344639c

0x7344459f export=0x7344459f IAT=0x0
7344459f: 5f                     pop edi
734445a0: 5e                     pop esi
734445a1: 5b                     pop ebx
734445a2: c3                     ret 

0x73508744 export=0x73508744 IAT=0x0
73508744: 55                     push ebp
73508745: 8bec                   mov ebp, esp
73508747: 8b5508                 mov edx, dword ptr [ebp + 8]
7350874a: 0fb702                 movzx eax, word ptr [edx]
7350874d: 83f811                 cmp eax, 0x11
73508750: 775e                   ja 0x735087b0
73508752: ff2481                 jmp dword ptr [ecx + eax*4]

__vbaObjSetAddref export=0x7344425c IAT=0x4010ec
7344425c: 56                     push esi
7344425d: 8b742408               mov esi, dword ptr [esp + 8]
73444261: 6a00                   push 0
73444263: 56                     push esi
73444264: ff742414               push dword ptr [esp + 0x14]
73444268: e807bd0d00             call 0x7351ff74
7344426d: 8b06                   mov eax, dword ptr [esi]
7344426f: 5e                     pop esi
73444270: c20800                 ret 8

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

__vbaVarCmpGt export=0x7352ad63 IAT=0x40111c
7352ad63: ff74240c               push dword ptr [esp + 0xc]
7352ad67: ff74240c               push dword ptr [esp + 0xc]
7352ad6b: 6a00                   push 0
7352ad6d: e8a552ffff             call 0x73520017
7352ad72: 8bc8                   mov ecx, eax
7352ad74: 8b442404               mov eax, dword ptr [esp + 4]
7352ad78: 83f902                 cmp ecx, 2
7352ad7b: 7508                   jne 0x7352ad85
7352ad7d: 66c7000100             mov word ptr [eax], 1
7352ad82: c20c00                 ret 0xc

__vbaVarCmpLt export=0x7352adcd IAT=0x40123c
7352adcd: ff74240c               push dword ptr [esp + 0xc]
7352add1: ff74240c               push dword ptr [esp + 0xc]
7352add5: 6a00                   push 0
7352add7: e83b52ffff             call 0x73520017
7352addc: 8bc8                   mov ecx, eax
7352adde: 8b442404               mov eax, dword ptr [esp + 4]
7352ade2: 83f902                 cmp ecx, 2
7352ade5: 7508                   jne 0x7352adef
7352ade7: 66c7000100             mov word ptr [eax], 1
7352adec: c20c00                 ret 0xc

__vbaVarTstNe export=0x7351fffe IAT=0x40125c
7351fffe: ff742408               push dword ptr [esp + 8]
73520002: ff742408               push dword ptr [esp + 8]
73520006: 6a00                   push 0
73520008: e80a000000             call 0x73520017
7352000d: 8b048558fc4473         mov eax, dword ptr [eax*4 + 0x7344fc58]
73520014: c20800                 ret 8

__vbaStrR8 export=0x73504bd6 IAT=0x401188
73504bd6: 55                     push ebp
73504bd7: 8bec                   mov ebp, esp
73504bd9: 51                     push ecx
73504bda: 8d45fc                 lea eax, [ebp - 4]
73504bdd: 50                     push eax
73504bde: 6a00                   push 0
73504be0: e8e4baf2ff             call 0x734306c9
73504be5: dd4508                 fld qword ptr [ebp + 8]
73504be8: 50                     push eax
73504be9: 51                     push ecx
73504bea: 51                     push ecx
73504beb: dd1c24                 fstp qword ptr [esp]
73504bee: ff15b41a4273           call dword ptr [0x73421ab4]
73504bf4: 85c0                   test eax, eax
73504bf6: 7d0c                   jge 0x73504c04
73504bf8: 50                     push eax
73504bf9: e8f9fdf3ff             call 0x734449f7
73504bfe: 50                     push eax
73504bff: e85507f4ff             call 0x73445359
73504c04: 8b45fc                 mov eax, dword ptr [ebp - 4]
73504c07: c9                     leave 
73504c08: c20800                 ret 8

__vbaR8Str export=0x73505687 IAT=0x401214
73505687: 55                     push ebp
73505688: 8bec                   mov ebp, esp
7350568a: 51                     push ecx
7350568b: 51                     push ecx
7350568c: 8d45f8                 lea eax, [ebp - 8]
7350568f: 50                     push eax
73505690: 6a00                   push 0
73505692: e832b0f2ff             call 0x734306c9
73505697: 50                     push eax
73505698: ff7508                 push dword ptr [ebp + 8]
7350569b: ff159c1a4273           call dword ptr [0x73421a9c]
735056a1: 85c0                   test eax, eax
735056a3: 7d0c                   jge 0x735056b1
735056a5: 50                     push eax
735056a6: e84cf3f3ff             call 0x734449f7
735056ab: 50                     push eax
735056ac: e8a8fcf3ff             call 0x73445359
735056b1: dd45f8                 fld qword ptr [ebp - 8]
735056b4: c9                     leave 
735056b5: c20400                 ret 4

__vbaR8ErrVar export=0x7350878d IAT=0x4011c4
7350878d: b9fc875073             mov ecx, 0x735087fc
73508792: ebb0                   jmp 0x73508744

__vbaLenBstr export=0x73444692 IAT=0x401034
73444692: 8b442404               mov eax, dword ptr [esp + 4]
73444696: 85c0                   test eax, eax
73444698: 7405                   je 0x7344469f
7344469a: 8b40fc                 mov eax, dword ptr [eax - 4]
7344469d: d1e8                   shr eax, 1
7344469f: c20400                 ret 4
