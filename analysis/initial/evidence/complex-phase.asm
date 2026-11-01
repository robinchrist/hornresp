010ee450: 55                       push ebp
010ee451: 8bec                     mov ebp, esp
010ee453: 83ec0c                   sub esp, 0xc
010ee456: 6886714100               push 0x417186
010ee45b: 64a100000000             mov eax, dword ptr fs:[0]
010ee461: 50                       push eax
010ee462: 64892500000000           mov dword ptr fs:[0], esp
010ee469: 81ec90000000             sub esp, 0x90
010ee46f: 53                       push ebx
010ee470: 56                       push esi
010ee471: 57                       push edi
010ee472: 8965f4                   mov dword ptr [ebp - 0xc], esp
010ee475: c745f8b85d4100           mov dword ptr [ebp - 8], 0x415db8
010ee47c: 8b5d0c                   mov ebx, dword ptr [ebp + 0xc]
010ee47f: 8b3520104000             mov esi, dword ptr [0x401020]
010ee485: 33ff                     xor edi, edi
010ee487: b802800000               mov eax, 0x8002
010ee48c: 8bd3                     mov edx, ebx
010ee48e: 8d4d8c                   lea ecx, [ebp - 0x74]
010ee491: 897ddc                   mov dword ptr [ebp - 0x24], edi
010ee494: 897dcc                   mov dword ptr [ebp - 0x34], edi
010ee497: 897dbc                   mov dword ptr [ebp - 0x44], edi
010ee49a: 897dac                   mov dword ptr [ebp - 0x54], edi
010ee49d: 897d8c                   mov dword ptr [ebp - 0x74], edi
010ee4a0: 89bd6cffffff             mov dword ptr [ebp - 0x94], edi
010ee4a6: 897da4                   mov dword ptr [ebp - 0x5c], edi
010ee4a9: 89459c                   mov dword ptr [ebp - 0x64], eax
010ee4ac: 897d84                   mov dword ptr [ebp - 0x7c], edi
010ee4af: 89857cffffff             mov dword ptr [ebp - 0x84], eax
010ee4b5: ffd6                     call esi
010ee4b7: 50                       push eax
010ee4b8: 8d459c                   lea eax, [ebp - 0x64]
010ee4bb: 8d4dcc                   lea ecx, [ebp - 0x34]
010ee4be: 50                       push eax
010ee4bf: 51                       push ecx
010ee4c0: ff153c124000             call dword ptr [0x40123c]
010ee4c6: 8b5510                   mov edx, dword ptr [ebp + 0x10]
010ee4c9: 50                       push eax
010ee4ca: 8d8d6cffffff             lea ecx, [ebp - 0x94]
010ee4d0: ffd6                     call esi
010ee4d2: 50                       push eax
010ee4d3: 8d957cffffff             lea edx, [ebp - 0x84]
010ee4d9: 8d45bc                   lea eax, [ebp - 0x44]
010ee4dc: 52                       push edx
010ee4dd: 50                       push eax
010ee4de: ff1564124000             call dword ptr [0x401264]
010ee4e4: 8d4dac                   lea ecx, [ebp - 0x54]
010ee4e7: 50                       push eax
010ee4e8: 51                       push ecx
010ee4e9: ff1598114000             call dword ptr [0x401198]
010ee4ef: 50                       push eax
010ee4f0: ff1508114000             call dword ptr [0x401108]
010ee4f6: 6685c0                   test ax, ax
010ee4f9: 742f                     je 0x10ee52a
010ee4fb: 8b1560771801             mov edx, dword ptr [0x1187760]
010ee501: a164771801               mov eax, dword ptr [0x1187764]
010ee506: 8955a4                   mov dword ptr [ebp - 0x5c], edx
010ee509: 8d559c                   lea edx, [ebp - 0x64]
010ee50c: 8d4ddc                   lea ecx, [ebp - 0x24]
010ee50f: 8945a8                   mov dword ptr [ebp - 0x58], eax
010ee512: c7459c05000000           mov dword ptr [ebp - 0x64], 5
010ee519: ff1518104000             call dword ptr [0x401018]
010ee51f: 9b                       wait 
010ee520: 68b2e60e01               push 0x10ee6b2
010ee525: e987010000               jmp 0x10ee6b1
010ee52a: 8bd3                     mov edx, ebx
010ee52c: 8d4d8c                   lea ecx, [ebp - 0x74]
010ee52f: 897da4                   mov dword ptr [ebp - 0x5c], edi
010ee532: c7459c02800000           mov dword ptr [ebp - 0x64], 0x8002
010ee539: ffd6                     call esi
010ee53b: 8d4d9c                   lea ecx, [ebp - 0x64]
010ee53e: 50                       push eax
010ee53f: 51                       push ecx
010ee540: ff1550114000             call dword ptr [0x401150]
010ee546: 8b5510                   mov edx, dword ptr [ebp + 0x10]
010ee549: 8d4d9c                   lea ecx, [ebp - 0x64]
010ee54c: 6685c0                   test ax, ax
010ee54f: 746d                     je 0x10ee5be
010ee551: ffd6                     call esi
010ee553: 50                       push eax
010ee554: ff154c124000             call dword ptr [0x40124c]
010ee55a: 83ec08                   sub esp, 8
010ee55d: dd1c24                   fstp qword ptr [esp]
010ee560: ff1564104000             call dword ptr [0x401064]
010ee566: 0fbfd0                   movsx edx, ax
010ee569: 899560ffffff             mov dword ptr [ebp - 0xa0], edx
010ee56f: 8d558c                   lea edx, [ebp - 0x74]
010ee572: db8560ffffff             fild dword ptr [ebp - 0xa0]
010ee578: 8d4ddc                   lea ecx, [ebp - 0x24]
010ee57b: c7458c05000000           mov dword ptr [ebp - 0x74], 5
010ee582: dc0d60771801             fmul qword ptr [0x1187760]
010ee588: 833d0070180100           cmp dword ptr [0x1187000], 0
010ee58f: 7508                     jne 0x10ee599
010ee591: dc3550144000             fdiv qword ptr [0x401450]
010ee597: eb11                     jmp 0x10ee5aa
010ee599: ff3554144000             push dword ptr [0x401454]
010ee59f: ff3550144000             push dword ptr [0x401450]
010ee5a5: e8fa8b32ff               call 0x4171a4
010ee5aa: dd5d94                   fstp qword ptr [ebp - 0x6c]
010ee5ad: ff1518104000             call dword ptr [0x401018]
010ee5b3: 9b                       wait 
010ee5b4: 68b2e60e01               push 0x10ee6b2
010ee5b9: e9f3000000               jmp 0x10ee6b1
010ee5be: ffd6                     call esi
010ee5c0: 50                       push eax
010ee5c1: 8bd3                     mov edx, ebx
010ee5c3: 8d4d8c                   lea ecx, [ebp - 0x74]
010ee5c6: ffd6                     call esi
010ee5c8: 50                       push eax
010ee5c9: 8d45cc                   lea eax, [ebp - 0x34]
010ee5cc: 50                       push eax
010ee5cd: ff15c0114000             call dword ptr [0x4011c0]
010ee5d3: 50                       push eax
010ee5d4: ff154c124000             call dword ptr [0x40124c]
010ee5da: d9e8                     fld1 
010ee5dc: 8d957cffffff             lea edx, [ebp - 0x84]
010ee5e2: 8d4ddc                   lea ecx, [ebp - 0x24]
010ee5e5: 833d0070180100           cmp dword ptr [0x1187000], 0
010ee5ec: 7504                     jne 0x10ee5f2
010ee5ee: d9f3                     fpatan 
010ee5f0: eb05                     jmp 0x10ee5f7
010ee5f2: e8d18b32ff               call 0x4171c8
010ee5f7: c7857cffffff05000000     mov dword ptr [ebp - 0x84], 5
010ee601: dd5d84                   fstp qword ptr [ebp - 0x7c]
010ee604: ff1518104000             call dword ptr [0x401018]
010ee60a: 8bd3                     mov edx, ebx
010ee60c: 8d4d8c                   lea ecx, [ebp - 0x74]
010ee60f: 897da4                   mov dword ptr [ebp - 0x5c], edi
010ee612: c7459c02800000           mov dword ptr [ebp - 0x64], 0x8002
010ee619: ffd6                     call esi
010ee61b: 8d4d9c                   lea ecx, [ebp - 0x64]
010ee61e: 50                       push eax
010ee61f: 51                       push ecx
010ee620: ff150c114000             call dword ptr [0x40110c]
010ee626: 6685c0                   test ax, ax
010ee629: 7457                     je 0x10ee682
010ee62b: 8b5510                   mov edx, dword ptr [ebp + 0x10]
010ee62e: 8d4d9c                   lea ecx, [ebp - 0x64]
010ee631: ffd6                     call esi
010ee633: 50                       push eax
010ee634: ff154c124000             call dword ptr [0x40124c]
010ee63a: 83ec08                   sub esp, 8
010ee63d: dd1c24                   fstp qword ptr [esp]
010ee640: ff1564104000             call dword ptr [0x401064]
010ee646: 0fbfd0                   movsx edx, ax
010ee649: 89955cffffff             mov dword ptr [ebp - 0xa4], edx
010ee64f: 8d45dc                   lea eax, [ebp - 0x24]
010ee652: db855cffffff             fild dword ptr [ebp - 0xa4]
010ee658: 8d4d8c                   lea ecx, [ebp - 0x74]
010ee65b: 50                       push eax
010ee65c: 8d55cc                   lea edx, [ebp - 0x34]
010ee65f: 51                       push ecx
010ee660: dc0d60771801             fmul qword ptr [0x1187760]
010ee666: 52                       push edx
010ee667: c7458c05000000           mov dword ptr [ebp - 0x74], 5
010ee66e: dd5d94                   fstp qword ptr [ebp - 0x6c]
010ee671: ff1570124000             call dword ptr [0x401270]
010ee677: 8bd0                     mov edx, eax
010ee679: 8d4ddc                   lea ecx, [ebp - 0x24]
010ee67c: ff1518104000             call dword ptr [0x401018]
010ee682: 9b                       wait 
010ee683: 68b2e60e01               push 0x10ee6b2
010ee688: eb27                     jmp 0x10ee6b1
010ee68a: f645fc04                 test byte ptr [ebp - 4], 4
010ee68e: 7409                     je 0x10ee699
010ee690: 8d4ddc                   lea ecx, [ebp - 0x24]
010ee693: ff1524104000             call dword ptr [0x401024]
010ee699: 8d45ac                   lea eax, [ebp - 0x54]
010ee69c: 8d4dbc                   lea ecx, [ebp - 0x44]
010ee69f: 50                       push eax
010ee6a0: 8d55cc                   lea edx, [ebp - 0x34]
010ee6a3: 51                       push ecx
010ee6a4: 52                       push edx
010ee6a5: 6a03                     push 3
010ee6a7: ff1548104000             call dword ptr [0x401048]
010ee6ad: 83c410                   add esp, 0x10
010ee6b0: c3                       ret 
010ee6b1: c3                       ret 
010ee6b2: 8b4508                   mov eax, dword ptr [ebp + 8]
010ee6b5: 8b55dc                   mov edx, dword ptr [ebp - 0x24]
010ee6b8: 8bc8                     mov ecx, eax
010ee6ba: 5f                       pop edi
010ee6bb: 5e                       pop esi
010ee6bc: 5b                       pop ebx
010ee6bd: 8911                     mov dword ptr [ecx], edx
010ee6bf: 8b55e0                   mov edx, dword ptr [ebp - 0x20]
010ee6c2: 895104                   mov dword ptr [ecx + 4], edx
010ee6c5: 8b55e4                   mov edx, dword ptr [ebp - 0x1c]
010ee6c8: 895108                   mov dword ptr [ecx + 8], edx
010ee6cb: 8b55e8                   mov edx, dword ptr [ebp - 0x18]
010ee6ce: 89510c                   mov dword ptr [ecx + 0xc], edx
010ee6d1: 8b4dec                   mov ecx, dword ptr [ebp - 0x14]
010ee6d4: 64890d00000000           mov dword ptr fs:[0], ecx
010ee6db: 8be5                     mov esp, ebp
010ee6dd: 5d                       pop ebp
010ee6de: c20c00                   ret 0xc
