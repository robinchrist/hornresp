
0x7344639c export=0x7344639c IAT=0x0
7344639c: 43                     inc ebx
7344639d: 3b5c2410               cmp ebx, dword ptr [esp + 0x10]
734463a1: 7316                   jae 0x734463b9
734463a3: 8b37                   mov esi, dword ptr [edi]
734463a5: 83c704                 add edi, 4
734463a8: 8b06                   mov eax, dword ptr [esi]
734463aa: 85c0                   test eax, eax
734463ac: 74ee                   je 0x7344639c
734463ae: 8b08                   mov ecx, dword ptr [eax]
734463b0: 50                     push eax
734463b1: ff5108                 call dword ptr [ecx + 8]
734463b4: 832600                 and dword ptr [esi], 0
734463b7: ebe3                   jmp 0x7344639c
