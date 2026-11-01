__vbaChkstk
73444173: 51                     push ecx
73444174: 57                     push edi
73444175: 50                     push eax
73444176: 3d00100000             cmp eax, 0x1000
7344417b: 8d4c2410               lea ecx, [esp + 0x10]
7344417f: 0f83be5e0200           jae 0x7346a043
73444185: 2bc8                   sub ecx, eax
73444187: 8bc4                   mov eax, esp
73444189: 8501                   test dword ptr [ecx], eax
7344418b: 8d61f0                 lea esp, [ecx - 0x10]
7344418e: 8b08                   mov ecx, dword ptr [eax]
73444190: 890c24                 mov dword ptr [esp], ecx
73444193: 8b4804                 mov ecx, dword ptr [eax + 4]
73444196: 894c2404               mov dword ptr [esp + 4], ecx
7344419a: 8b4808                 mov ecx, dword ptr [eax + 8]
7344419d: 894c2408               mov dword ptr [esp + 8], ecx
734441a1: 8b480c                 mov ecx, dword ptr [eax + 0xc]
734441a4: 894c240c               mov dword ptr [esp + 0xc], ecx
734441a8: 59                     pop ecx
734441a9: 8d7c240c               lea edi, [esp + 0xc]
734441ad: c1e902                 shr ecx, 2
734441b0: b800000000             mov eax, 0
734441b5: f3ab                   rep stosd dword ptr es:[edi], eax
734441b7: 5f                     pop edi
734441b8: 59                     pop ecx
734441b9: c3                     ret 
734441ba: 56                     push esi
734441bb: 57                     push edi
734441bc: 85d2                   test edx, edx
734441be: 8bf9                   mov edi, ecx
734441c0: 0f849e360200           je 0x73467864
734441c6: ff72fc                 push dword ptr [edx - 4]
734441c9: 52                     push edx
734441ca: ff15ec194273           call dword ptr [0x734219ec]
734441d0: 8bf0                   mov esi, eax
734441d2: 85f6                   test esi, esi
734441d4: 0f8483360200           je 0x7346785d
734441da: 8b07                   mov eax, dword ptr [edi]
734441dc: 85c0                   test eax, eax
734441de: 7507                   jne 0x734441e7

7346a043: 81e900100000           sub ecx, 0x1000
7346a049: 2d00100000             sub eax, 0x1000
7346a04e: 8501                   test dword ptr [ecx], eax
7346a050: 3d00100000             cmp eax, 0x1000
7346a055: 0f822aa1fdff           jb 0x73444185
7346a05b: ebe6                   jmp 0x7346a043
