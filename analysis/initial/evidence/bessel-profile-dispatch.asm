010c0d20: 55                       push ebp
010c0d21: 8bec                     mov ebp, esp
010c0d23: 83ec08                   sub esp, 8
010c0d26: 6886714100               push 0x417186
010c0d2b: 64a100000000             mov eax, dword ptr fs:[0]
010c0d31: 50                       push eax
010c0d32: 64892500000000           mov dword ptr fs:[0], esp
010c0d39: 81ecf8010000             sub esp, 0x1f8
010c0d3f: 53                       push ebx
010c0d40: 56                       push esi
010c0d41: 57                       push edi
010c0d42: 8965f8                   mov dword ptr [ebp - 8], esp
010c0d45: c745fc205c4100           mov dword ptr [ebp - 4], 0x415c20
010c0d4c: dd0560771801             fld qword ptr [0x1187760]
010c0d52: dcc0                     fadd st(0), st(0)
010c0d54: 8d85b8feffff             lea eax, [ebp - 0x148]
010c0d5a: 8d8d28ffffff             lea ecx, [ebp - 0xd8]
010c0d60: 50                       push eax
010c0d61: 33ff                     xor edi, edi
010c0d63: 6820731801               push 0x1187320
010c0d68: 51                       push ecx
010c0d69: dd9dc0feffff             fstp qword ptr [ebp - 0x140]
010c0d6f: 897de0                   mov dword ptr [ebp - 0x20], edi
010c0d72: 897dd0                   mov dword ptr [ebp - 0x30], edi
010c0d75: 897dc0                   mov dword ptr [ebp - 0x40], edi
010c0d78: 897db0                   mov dword ptr [ebp - 0x50], edi
010c0d7b: 897d98                   mov dword ptr [ebp - 0x68], edi
010c0d7e: 897d88                   mov dword ptr [ebp - 0x78], edi
010c0d81: 897d84                   mov dword ptr [ebp - 0x7c], edi
010c0d84: 89bd74ffffff             mov dword ptr [ebp - 0x8c], edi
010c0d8a: 89bd64ffffff             mov dword ptr [ebp - 0x9c], edi
010c0d90: 89bd54ffffff             mov dword ptr [ebp - 0xac], edi
010c0d96: 89bd44ffffff             mov dword ptr [ebp - 0xbc], edi
010c0d9c: 89bd40ffffff             mov dword ptr [ebp - 0xc0], edi
010c0da2: 89bd3cffffff             mov dword ptr [ebp - 0xc4], edi
010c0da8: 89bd38ffffff             mov dword ptr [ebp - 0xc8], edi
010c0dae: 89bd28ffffff             mov dword ptr [ebp - 0xd8], edi
010c0db4: 89bd18ffffff             mov dword ptr [ebp - 0xe8], edi
010c0dba: 89bd08ffffff             mov dword ptr [ebp - 0xf8], edi
010c0dc0: 89bdf8feffff             mov dword ptr [ebp - 0x108], edi
010c0dc6: 89bde8feffff             mov dword ptr [ebp - 0x118], edi
010c0dcc: 89bdd8feffff             mov dword ptr [ebp - 0x128], edi
010c0dd2: 89bdc8feffff             mov dword ptr [ebp - 0x138], edi
010c0dd8: 89bda8feffff             mov dword ptr [ebp - 0x158], edi
010c0dde: 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010c0de4: 89bd88feffff             mov dword ptr [ebp - 0x178], edi
010c0dea: 89bd84feffff             mov dword ptr [ebp - 0x17c], edi
010c0df0: 89bd80feffff             mov dword ptr [ebp - 0x180], edi
010c0df6: 89bd7cfeffff             mov dword ptr [ebp - 0x184], edi
010c0dfc: 89bd78feffff             mov dword ptr [ebp - 0x188], edi
010c0e02: c785b8feffff05000000     mov dword ptr [ebp - 0x148], 5
010c0e0c: ff15a0114000             call dword ptr [0x4011a0]
010c0e12: 8b1d18104000             mov ebx, dword ptr [0x401018]
010c0e18: 8bd0                     mov edx, eax
010c0e1a: b9dc7a1801               mov ecx, 0x1187adc
010c0e1f: ffd3                     call ebx
010c0e21: 68dc7a1801               push 0x1187adc
010c0e26: 8d9528ffffff             lea edx, [ebp - 0xd8]
010c0e2c: 6824701801               push 0x1187024
010c0e31: 52                       push edx
010c0e32: ff15c0114000             call dword ptr [0x4011c0]
010c0e38: 8bd0                     mov edx, eax
010c0e3a: b9a8741801               mov ecx, 0x11874a8
010c0e3f: ffd3                     call ebx
010c0e41: 393d24841801             cmp dword ptr [0x1188424], edi
010c0e47: 7e10                     jle 0x10c0e59
010c0e49: e842db0600               call 0x112e990
010c0e4e: 9b                       wait 
010c0e4f: 683f6a0c01               push 0x10c6a3f
010c0e54: e96c5b0000               jmp 0x10c69c5
010c0e59: 66393d8a721801           cmp word ptr [0x118728a], di
010c0e60: 0f85e4040000             jne 0x10c134a
010c0e66: 66393da4761801           cmp word ptr [0x11876a4], di
010c0e6d: 0f85d7040000             jne 0x10c134a
010c0e73: 66393de2731801           cmp word ptr [0x11873e2], di
010c0e7a: 0f85ca040000             jne 0x10c134a
010c0e80: a1b4901801               mov eax, dword ptr [0x11890b4]
010c0e85: 3bc7                     cmp eax, edi
010c0e87: 7515                     jne 0x10c0e9e
010c0e89: 68b4901801               push 0x11890b4
010c0e8e: 687c044300               push 0x43047c
010c0e93: ff1518124000             call dword ptr [0x401218]
010c0e99: a1b4901801               mov eax, dword ptr [0x11890b4]
010c0e9e: 8b08                     mov ecx, dword ptr [eax]
010c0ea0: 50                       push eax
010c0ea1: ff9134030000             call dword ptr [ecx + 0x334]
010c0ea7: 8d953cffffff             lea edx, [ebp - 0xc4]
010c0ead: 50                       push eax
010c0eae: 52                       push edx
010c0eaf: ff15e4104000             call dword ptr [0x4010e4]
010c0eb5: 8bf0                     mov esi, eax
010c0eb7: 8d8d38ffffff             lea ecx, [ebp - 0xc8]
010c0ebd: 51                       push ecx
010c0ebe: 6a04                     push 4
010c0ec0: 8b06                     mov eax, dword ptr [esi]
010c0ec2: 56                       push esi
010c0ec3: ff5040                   call dword ptr [eax + 0x40]
010c0ec6: 3bc7                     cmp eax, edi
010c0ec8: dbe2                     fnclex 
010c0eca: 7d0f                     jge 0x10c0edb
010c0ecc: 6a40                     push 0x40
010c0ece: 6868214500               push 0x452168
010c0ed3: 56                       push esi
010c0ed4: 50                       push eax
010c0ed5: ff15a0104000             call dword ptr [0x4010a0]
010c0edb: 8b8538ffffff             mov eax, dword ptr [ebp - 0xc8]
010c0ee1: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c0ee7: 51                       push ecx
010c0ee8: 50                       push eax
010c0ee9: 8b10                     mov edx, dword ptr [eax]
010c0eeb: 8bf0                     mov esi, eax
010c0eed: ff92a0000000             call dword ptr [edx + 0xa0]
010c0ef3: 3bc7                     cmp eax, edi
010c0ef5: dbe2                     fnclex 
010c0ef7: 7d12                     jge 0x10c0f0b
010c0ef9: 68a0000000               push 0xa0
010c0efe: 68dc324500               push 0x4532dc
010c0f03: 56                       push esi
010c0f04: 50                       push eax
010c0f05: ff15a0104000             call dword ptr [0x4010a0]
010c0f0b: 8b9540ffffff             mov edx, dword ptr [ebp - 0xc0]
010c0f11: 52                       push edx
010c0f12: ff1514124000             call dword ptr [0x401214]
010c0f18: dd9dc0feffff             fstp qword ptr [ebp - 0x140]
010c0f1e: 8d95b8feffff             lea edx, [ebp - 0x148]
010c0f24: b9487a1801               mov ecx, 0x1187a48
010c0f29: c785b8feffff05000000     mov dword ptr [ebp - 0x148], 5
010c0f33: ffd3                     call ebx
010c0f35: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c0f3b: ff15ec124000             call dword ptr [0x4012ec]
010c0f41: 8d8538ffffff             lea eax, [ebp - 0xc8]
010c0f47: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
010c0f4d: 50                       push eax
010c0f4e: 51                       push ecx
010c0f4f: 6a02                     push 2
010c0f51: ff1560104000             call dword ptr [0x401060]
010c0f57: 83c40c                   add esp, 0xc
010c0f5a: 66393d14841801           cmp word ptr [0x1188414], di
010c0f61: 7529                     jne 0x10c0f8c
010c0f63: 66393d16841801           cmp word ptr [0x1188416], di
010c0f6a: 7520                     jne 0x10c0f8c
010c0f6c: 66393d10841801           cmp word ptr [0x1188410], di
010c0f73: 7510                     jne 0x10c0f85
010c0f75: 66393d12841801           cmp word ptr [0x1188412], di
010c0f7c: 7507                     jne 0x10c0f85
010c0f7e: bb10000000               mov ebx, 0x10
010c0f83: eb0c                     jmp 0x10c0f91
010c0f85: bb0c000000               mov ebx, 0xc
010c0f8a: eb05                     jmp 0x10c0f91
010c0f8c: bb08000000               mov ebx, 8
010c0f91: bf04000000               mov edi, 4
010c0f96: a1b4901801               mov eax, dword ptr [0x11890b4]
010c0f9b: 3bfb                     cmp edi, ebx
010c0f9d: 0f8fe3000000             jg 0x10c1086
010c0fa3: 85c0                     test eax, eax
010c0fa5: 7515                     jne 0x10c0fbc
010c0fa7: 68b4901801               push 0x11890b4
010c0fac: 687c044300               push 0x43047c
010c0fb1: ff1518124000             call dword ptr [0x401218]
010c0fb7: a1b4901801               mov eax, dword ptr [0x11890b4]
010c0fbc: 8b10                     mov edx, dword ptr [eax]
010c0fbe: 50                       push eax
010c0fbf: ff9234030000             call dword ptr [edx + 0x334]
010c0fc5: 50                       push eax
010c0fc6: 8d853cffffff             lea eax, [ebp - 0xc4]
010c0fcc: 50                       push eax
010c0fcd: ff15e4104000             call dword ptr [0x4010e4]
010c0fd3: 8bf0                     mov esi, eax
010c0fd5: 8d9538ffffff             lea edx, [ebp - 0xc8]
010c0fdb: 52                       push edx
010c0fdc: 57                       push edi
010c0fdd: 8b0e                     mov ecx, dword ptr [esi]
010c0fdf: 56                       push esi
010c0fe0: ff5140                   call dword ptr [ecx + 0x40]
010c0fe3: 85c0                     test eax, eax
010c0fe5: dbe2                     fnclex 
010c0fe7: 7d0f                     jge 0x10c0ff8
010c0fe9: 6a40                     push 0x40
010c0feb: 6868214500               push 0x452168
010c0ff0: 56                       push esi
010c0ff1: 50                       push eax
010c0ff2: ff15a0104000             call dword ptr [0x4010a0]
010c0ff8: 8b8538ffffff             mov eax, dword ptr [ebp - 0xc8]
010c0ffe: 8d9540ffffff             lea edx, [ebp - 0xc0]
010c1004: 52                       push edx
010c1005: 50                       push eax
010c1006: 8b08                     mov ecx, dword ptr [eax]
010c1008: 8bf0                     mov esi, eax
010c100a: ff91a0000000             call dword ptr [ecx + 0xa0]
010c1010: 85c0                     test eax, eax
010c1012: dbe2                     fnclex 
010c1014: 7d12                     jge 0x10c1028
010c1016: 68a0000000               push 0xa0
010c101b: 68dc324500               push 0x4532dc
010c1020: 56                       push esi
010c1021: 50                       push eax
010c1022: ff15a0104000             call dword ptr [0x4010a0]
010c1028: 8b8540ffffff             mov eax, dword ptr [ebp - 0xc0]
010c102e: 50                       push eax
010c102f: ff1514124000             call dword ptr [0x401214]
010c1035: dc1d78144000             fcomp qword ptr [0x401478]
010c103b: dfe0                     fnstsw ax
010c103d: f6c440                   test ah, 0x40
010c1040: 7507                     jne 0x10c1049
010c1042: be01000000               mov esi, 1
010c1047: eb02                     jmp 0x10c104b
010c1049: 33f6                     xor esi, esi
010c104b: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c1051: ff15ec124000             call dword ptr [0x4012ec]
010c1057: 8d8d38ffffff             lea ecx, [ebp - 0xc8]
010c105d: 8d953cffffff             lea edx, [ebp - 0xc4]
010c1063: 51                       push ecx
010c1064: 52                       push edx
010c1065: 6a02                     push 2
010c1067: ff1560104000             call dword ptr [0x401060]
010c106d: f7de                     neg esi
010c106f: 83c40c                   add esp, 0xc
010c1072: 6685f6                   test si, si
010c1075: 7403                     je 0x10c107a
010c1077: 897d84                   mov dword ptr [ebp - 0x7c], edi
010c107a: b804000000               mov eax, 4
010c107f: 03f8                     add edi, eax
010c1081: e910ffffff               jmp 0x10c0f96
010c1086: 85c0                     test eax, eax
010c1088: 7515                     jne 0x10c109f
010c108a: 68b4901801               push 0x11890b4
010c108f: 687c044300               push 0x43047c
010c1094: ff1518124000             call dword ptr [0x401218]
010c109a: a1b4901801               mov eax, dword ptr [0x11890b4]
010c109f: 8b08                     mov ecx, dword ptr [eax]
010c10a1: 50                       push eax
010c10a2: ff9134030000             call dword ptr [ecx + 0x334]
010c10a8: 8d953cffffff             lea edx, [ebp - 0xc4]
010c10ae: 50                       push eax
010c10af: 52                       push edx
010c10b0: ff15e4104000             call dword ptr [0x4010e4]
010c10b6: 8b5d84                   mov ebx, dword ptr [ebp - 0x7c]
010c10b9: 8bf0                     mov esi, eax
010c10bb: 8d8d38ffffff             lea ecx, [ebp - 0xc8]
010c10c1: 8b06                     mov eax, dword ptr [esi]
010c10c3: 8d7b01                   lea edi, [ebx + 1]
010c10c6: 51                       push ecx
010c10c7: 57                       push edi
010c10c8: 56                       push esi
010c10c9: ff5040                   call dword ptr [eax + 0x40]
010c10cc: 85c0                     test eax, eax
010c10ce: dbe2                     fnclex 
010c10d0: 7d0f                     jge 0x10c10e1
010c10d2: 6a40                     push 0x40
010c10d4: 6868214500               push 0x452168
010c10d9: 56                       push esi
010c10da: 50                       push eax
010c10db: ff15a0104000             call dword ptr [0x4010a0]
010c10e1: 8b8538ffffff             mov eax, dword ptr [ebp - 0xc8]
010c10e7: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c10ed: 51                       push ecx
010c10ee: 50                       push eax
010c10ef: 8b10                     mov edx, dword ptr [eax]
010c10f1: 8bf0                     mov esi, eax
010c10f3: ff92a0000000             call dword ptr [edx + 0xa0]
010c10f9: 85c0                     test eax, eax
010c10fb: dbe2                     fnclex 
010c10fd: 7d12                     jge 0x10c1111
010c10ff: 68a0000000               push 0xa0
010c1104: 68dc324500               push 0x4532dc
010c1109: 56                       push esi
010c110a: 50                       push eax
010c110b: ff15a0104000             call dword ptr [0x4010a0]
010c1111: 8b9540ffffff             mov edx, dword ptr [ebp - 0xc0]
010c1117: 8b35a8124000             mov esi, dword ptr [0x4012a8]
010c111d: 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010c1123: c78540ffffff00000000     mov dword ptr [ebp - 0xc0], 0
010c112d: ffd6                     call esi
010c112f: 8d9538ffffff             lea edx, [ebp - 0xc8]
010c1135: 8d853cffffff             lea eax, [ebp - 0xc4]
010c113b: 52                       push edx
010c113c: 50                       push eax
010c113d: 6a02                     push 2
010c113f: ff1560104000             call dword ptr [0x401060]
010c1145: 8b8d8cfeffff             mov ecx, dword ptr [ebp - 0x174]
010c114b: 83c40c                   add esp, 0xc
010c114e: 51                       push ecx
010c114f: 6a00                     push 0
010c1151: ff1508104000             call dword ptr [0x401008]
010c1157: 8bd0                     mov edx, eax
010c1159: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c115f: ffd6                     call esi
010c1161: 50                       push eax
010c1162: ff1544114000             call dword ptr [0x401144]
010c1168: 8bf0                     mov esi, eax
010c116a: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c1170: f7de                     neg esi
010c1172: 1bf6                     sbb esi, esi
010c1174: 46                       inc esi
010c1175: f7de                     neg esi
010c1177: ff15ec124000             call dword ptr [0x4012ec]
010c117d: a1b4901801               mov eax, dword ptr [0x11890b4]
010c1182: 6685f6                   test si, si
010c1185: 0f84e5000000             je 0x10c1270
010c118b: 85c0                     test eax, eax
010c118d: 7515                     jne 0x10c11a4
010c118f: 68b4901801               push 0x11890b4
010c1194: 687c044300               push 0x43047c
010c1199: ff1518124000             call dword ptr [0x401218]
010c119f: a1b4901801               mov eax, dword ptr [0x11890b4]
010c11a4: 8b10                     mov edx, dword ptr [eax]
010c11a6: 50                       push eax
010c11a7: ff9234030000             call dword ptr [edx + 0x334]
010c11ad: 50                       push eax
010c11ae: 8d853cffffff             lea eax, [ebp - 0xc4]
010c11b4: 50                       push eax
010c11b5: ff15e4104000             call dword ptr [0x4010e4]
010c11bb: 8bf0                     mov esi, eax
010c11bd: 8d9538ffffff             lea edx, [ebp - 0xc8]
010c11c3: 52                       push edx
010c11c4: 53                       push ebx
010c11c5: 8b0e                     mov ecx, dword ptr [esi]
010c11c7: 56                       push esi
010c11c8: ff5140                   call dword ptr [ecx + 0x40]
010c11cb: 85c0                     test eax, eax
010c11cd: dbe2                     fnclex 
010c11cf: 7d13                     jge 0x10c11e4
010c11d1: 8b1da0104000             mov ebx, dword ptr [0x4010a0]
010c11d7: 6a40                     push 0x40
010c11d9: 6868214500               push 0x452168
010c11de: 56                       push esi
010c11df: 50                       push eax
010c11e0: ffd3                     call ebx
010c11e2: eb06                     jmp 0x10c11ea
010c11e4: 8b1da0104000             mov ebx, dword ptr [0x4010a0]
010c11ea: 8b8538ffffff             mov eax, dword ptr [ebp - 0xc8]
010c11f0: 8d9540ffffff             lea edx, [ebp - 0xc0]
010c11f6: 52                       push edx
010c11f7: 50                       push eax
010c11f8: 8b08                     mov ecx, dword ptr [eax]
010c11fa: 8bf0                     mov esi, eax
010c11fc: ff91a0000000             call dword ptr [ecx + 0xa0]
010c1202: 85c0                     test eax, eax
010c1204: dbe2                     fnclex 
010c1206: 7d0e                     jge 0x10c1216
010c1208: 68a0000000               push 0xa0
010c120d: 68dc324500               push 0x4532dc
010c1212: 56                       push esi
010c1213: 50                       push eax
010c1214: ffd3                     call ebx
010c1216: 8b8540ffffff             mov eax, dword ptr [ebp - 0xc0]
010c121c: 50                       push eax
010c121d: ff1514124000             call dword ptr [0x401214]
010c1223: 8b3d18104000             mov edi, dword ptr [0x401018]
010c1229: 8d95b8feffff             lea edx, [ebp - 0x148]
010c122f: dd9dc0feffff             fstp qword ptr [ebp - 0x140]
010c1235: b984701801               mov ecx, 0x1187084
010c123a: c785b8feffff05000000     mov dword ptr [ebp - 0x148], 5
010c1244: ffd7                     call edi
010c1246: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c124c: ff15ec124000             call dword ptr [0x4012ec]
010c1252: 8d8d38ffffff             lea ecx, [ebp - 0xc8]
010c1258: 8d953cffffff             lea edx, [ebp - 0xc4]
010c125e: 51                       push ecx
010c125f: 52                       push edx
010c1260: 6a02                     push 2
010c1262: ff1560104000             call dword ptr [0x401060]
010c1268: 83c40c                   add esp, 0xc
010c126b: e904010000               jmp 0x10c1374
010c1270: 85c0                     test eax, eax
010c1272: 7515                     jne 0x10c1289
010c1274: 68b4901801               push 0x11890b4
010c1279: 687c044300               push 0x43047c
010c127e: ff1518124000             call dword ptr [0x401218]
010c1284: a1b4901801               mov eax, dword ptr [0x11890b4]
010c1289: 8b08                     mov ecx, dword ptr [eax]
010c128b: 50                       push eax
010c128c: ff9134030000             call dword ptr [ecx + 0x334]
010c1292: 8d953cffffff             lea edx, [ebp - 0xc4]
010c1298: 50                       push eax
010c1299: 52                       push edx
010c129a: ff15e4104000             call dword ptr [0x4010e4]
010c12a0: 8bf0                     mov esi, eax
010c12a2: 8d8d38ffffff             lea ecx, [ebp - 0xc8]
010c12a8: 51                       push ecx
010c12a9: 57                       push edi
010c12aa: 8b06                     mov eax, dword ptr [esi]
010c12ac: 56                       push esi
010c12ad: ff5040                   call dword ptr [eax + 0x40]
010c12b0: 85c0                     test eax, eax
010c12b2: dbe2                     fnclex 
010c12b4: 7d0f                     jge 0x10c12c5
010c12b6: 6a40                     push 0x40
010c12b8: 6868214500               push 0x452168
010c12bd: 56                       push esi
010c12be: 50                       push eax
010c12bf: ff15a0104000             call dword ptr [0x4010a0]
010c12c5: 8b8538ffffff             mov eax, dword ptr [ebp - 0xc8]
010c12cb: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c12d1: 51                       push ecx
010c12d2: 50                       push eax
010c12d3: 8b10                     mov edx, dword ptr [eax]
010c12d5: 8bf0                     mov esi, eax
010c12d7: ff92a0000000             call dword ptr [edx + 0xa0]
010c12dd: 85c0                     test eax, eax
010c12df: dbe2                     fnclex 
010c12e1: 7d12                     jge 0x10c12f5
010c12e3: 68a0000000               push 0xa0
010c12e8: 68dc324500               push 0x4532dc
010c12ed: 56                       push esi
010c12ee: 50                       push eax
010c12ef: ff15a0104000             call dword ptr [0x4010a0]
010c12f5: 8b9540ffffff             mov edx, dword ptr [ebp - 0xc0]
010c12fb: 52                       push edx
010c12fc: ff1514124000             call dword ptr [0x401214]
010c1302: dd9dc0feffff             fstp qword ptr [ebp - 0x140]
010c1308: 8d95b8feffff             lea edx, [ebp - 0x148]
010c130e: b984701801               mov ecx, 0x1187084
010c1313: c785b8feffff05000000     mov dword ptr [ebp - 0x148], 5
010c131d: ff1518104000             call dword ptr [0x401018]
010c1323: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c1329: ff15ec124000             call dword ptr [0x4012ec]
010c132f: 8d8538ffffff             lea eax, [ebp - 0xc8]
010c1335: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
010c133b: 50                       push eax
010c133c: 51                       push ecx
010c133d: 6a02                     push 2
010c133f: ff1560104000             call dword ptr [0x401060]
010c1345: 83c40c                   add esp, 0xc
010c1348: eb1e                     jmp 0x10c1368
010c134a: 8b358c124000             mov esi, dword ptr [0x40128c]
010c1350: ba50791801               mov edx, 0x1187950
010c1355: b9487a1801               mov ecx, 0x1187a48
010c135a: ffd6                     call esi
010c135c: ba50791801               mov edx, 0x1187950
010c1361: b984701801               mov ecx, 0x1187084
010c1366: ffd6                     call esi
010c1368: 8b1da0104000             mov ebx, dword ptr [0x4010a0]
010c136e: 8b3d18104000             mov edi, dword ptr [0x401018]
010c1374: a1b4901801               mov eax, dword ptr [0x11890b4]
010c1379: 85c0                     test eax, eax
010c137b: 7515                     jne 0x10c1392
010c137d: 68b4901801               push 0x11890b4
010c1382: 687c044300               push 0x43047c
010c1387: ff1518124000             call dword ptr [0x401218]
010c138d: a1b4901801               mov eax, dword ptr [0x11890b4]
010c1392: 8b10                     mov edx, dword ptr [eax]
010c1394: 50                       push eax
010c1395: ff9248030000             call dword ptr [edx + 0x348]
010c139b: 50                       push eax
010c139c: 8d853cffffff             lea eax, [ebp - 0xc4]
010c13a2: 50                       push eax
010c13a3: ff15e4104000             call dword ptr [0x4010e4]
010c13a9: 8bf0                     mov esi, eax
010c13ab: 8d9538ffffff             lea edx, [ebp - 0xc8]
010c13b1: 52                       push edx
010c13b2: 6a06                     push 6
010c13b4: 8b0e                     mov ecx, dword ptr [esi]
010c13b6: 56                       push esi
010c13b7: ff5140                   call dword ptr [ecx + 0x40]
010c13ba: 85c0                     test eax, eax
010c13bc: dbe2                     fnclex 
010c13be: 7d0b                     jge 0x10c13cb
010c13c0: 6a40                     push 0x40
010c13c2: 6868214500               push 0x452168
010c13c7: 56                       push esi
010c13c8: 50                       push eax
010c13c9: ffd3                     call ebx
010c13cb: 8b8538ffffff             mov eax, dword ptr [ebp - 0xc8]
010c13d1: 8d9540ffffff             lea edx, [ebp - 0xc0]
010c13d7: 52                       push edx
010c13d8: 50                       push eax
010c13d9: 8b08                     mov ecx, dword ptr [eax]
010c13db: 8bf0                     mov esi, eax
010c13dd: ff5150                   call dword ptr [ecx + 0x50]
010c13e0: 85c0                     test eax, eax
010c13e2: dbe2                     fnclex 
010c13e4: 7d0b                     jge 0x10c13f1
010c13e6: 6a50                     push 0x50
010c13e8: 68f0074500               push 0x4507f0
010c13ed: 56                       push esi
010c13ee: 50                       push eax
010c13ef: ffd3                     call ebx
010c13f1: 8b9540ffffff             mov edx, dword ptr [ebp - 0xc0]
010c13f7: 8d8d88feffff             lea ecx, [ebp - 0x178]
010c13fd: c78540ffffff00000000     mov dword ptr [ebp - 0xc0], 0
010c1407: ff15a8124000             call dword ptr [0x4012a8]
010c140d: 8d8538ffffff             lea eax, [ebp - 0xc8]
010c1413: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
010c1419: 50                       push eax
010c141a: 51                       push ecx
010c141b: 6a02                     push 2
010c141d: ff1560104000             call dword ptr [0x401060]
010c1423: 8b9588feffff             mov edx, dword ptr [ebp - 0x178]
010c1429: 8b3544114000             mov esi, dword ptr [0x401144]
010c142f: 83c40c                   add esp, 0xc
010c1432: 52                       push edx
010c1433: 68e0864500               push 0x4586e0
010c1438: ffd6                     call esi
010c143a: 85c0                     test eax, eax
010c143c: 0f8526050000             jne 0x10c1968
010c1442: 6894701801               push 0x1187094
010c1447: 6884701801               push 0x1187084
010c144c: e86f640100               call 0x10d78c0
010c1451: a1b4901801               mov eax, dword ptr [0x11890b4]
010c1456: 85c0                     test eax, eax
010c1458: 7515                     jne 0x10c146f
010c145a: 68b4901801               push 0x11890b4
010c145f: 687c044300               push 0x43047c
010c1464: ff1518124000             call dword ptr [0x401218]
010c146a: a1b4901801               mov eax, dword ptr [0x11890b4]
010c146f: 8b08                     mov ecx, dword ptr [eax]
010c1471: 50                       push eax
010c1472: ff9134030000             call dword ptr [ecx + 0x334]
010c1478: 8d953cffffff             lea edx, [ebp - 0xc4]
010c147e: 50                       push eax
010c147f: 52                       push edx
010c1480: ff15e4104000             call dword ptr [0x4010e4]
010c1486: 8bf0                     mov esi, eax
010c1488: 8d8d38ffffff             lea ecx, [ebp - 0xc8]
010c148e: 51                       push ecx
010c148f: 6a0b                     push 0xb
010c1491: 8b06                     mov eax, dword ptr [esi]
010c1493: 56                       push esi
010c1494: ff5040                   call dword ptr [eax + 0x40]
010c1497: 85c0                     test eax, eax
010c1499: dbe2                     fnclex 
010c149b: 7d0b                     jge 0x10c14a8
010c149d: 6a40                     push 0x40
010c149f: 6868214500               push 0x452168
010c14a4: 56                       push esi
010c14a5: 50                       push eax
010c14a6: ffd3                     call ebx
010c14a8: 8b8538ffffff             mov eax, dword ptr [ebp - 0xc8]
010c14ae: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c14b4: 51                       push ecx
010c14b5: 50                       push eax
010c14b6: 8b10                     mov edx, dword ptr [eax]
010c14b8: 8bf0                     mov esi, eax
010c14ba: ff92a0000000             call dword ptr [edx + 0xa0]
010c14c0: 85c0                     test eax, eax
010c14c2: dbe2                     fnclex 
010c14c4: 7d0e                     jge 0x10c14d4
010c14c6: 68a0000000               push 0xa0
010c14cb: 68dc324500               push 0x4532dc
010c14d0: 56                       push esi
010c14d1: 50                       push eax
010c14d2: ffd3                     call ebx
010c14d4: 8b9540ffffff             mov edx, dword ptr [ebp - 0xc0]
010c14da: 52                       push edx
010c14db: ff1514124000             call dword ptr [0x401214]
010c14e1: dd9dc0feffff             fstp qword ptr [ebp - 0x140]
010c14e7: 8d95b8feffff             lea edx, [ebp - 0x148]
010c14ed: b930731801               mov ecx, 0x1187330
010c14f2: c785b8feffff05000000     mov dword ptr [ebp - 0x148], 5
010c14fc: ffd7                     call edi
010c14fe: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c1504: ff15ec124000             call dword ptr [0x4012ec]
010c150a: 8d8538ffffff             lea eax, [ebp - 0xc8]
010c1510: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
010c1516: 50                       push eax
010c1517: 51                       push ecx
010c1518: 6a02                     push 2
010c151a: ff1560104000             call dword ptr [0x401060]
010c1520: a1b4901801               mov eax, dword ptr [0x11890b4]
010c1525: 83c40c                   add esp, 0xc
010c1528: 85c0                     test eax, eax
010c152a: 7515                     jne 0x10c1541
010c152c: 68b4901801               push 0x11890b4
010c1531: 687c044300               push 0x43047c
010c1536: ff1518124000             call dword ptr [0x401218]
010c153c: a1b4901801               mov eax, dword ptr [0x11890b4]
010c1541: 8b10                     mov edx, dword ptr [eax]
010c1543: 50                       push eax
010c1544: ff9234030000             call dword ptr [edx + 0x334]
010c154a: 50                       push eax
010c154b: 8d853cffffff             lea eax, [ebp - 0xc4]
010c1551: 50                       push eax
010c1552: ff15e4104000             call dword ptr [0x4010e4]
010c1558: 8bf0                     mov esi, eax
010c155a: 8d9538ffffff             lea edx, [ebp - 0xc8]
010c1560: 52                       push edx
010c1561: 6a00                     push 0
010c1563: 8b0e                     mov ecx, dword ptr [esi]
010c1565: 56                       push esi
010c1566: ff5140                   call dword ptr [ecx + 0x40]
010c1569: 85c0                     test eax, eax
010c156b: dbe2                     fnclex 
010c156d: 7d0b                     jge 0x10c157a
010c156f: 6a40                     push 0x40
010c1571: 6868214500               push 0x452168
010c1576: 56                       push esi
010c1577: 50                       push eax
010c1578: ffd3                     call ebx
010c157a: 8b8538ffffff             mov eax, dword ptr [ebp - 0xc8]
010c1580: 6a03                     push 3
010c1582: 898530ffffff             mov dword ptr [ebp - 0xd0], eax
010c1588: 8d8528ffffff             lea eax, [ebp - 0xd8]
010c158e: 8d8d18ffffff             lea ecx, [ebp - 0xe8]
010c1594: 33f6                     xor esi, esi
010c1596: 50                       push eax
010c1597: 51                       push ecx
010c1598: 89b538ffffff             mov dword ptr [ebp - 0xc8], esi
010c159e: c78528ffffff09000000     mov dword ptr [ebp - 0xd8], 9
010c15a8: ff159c124000             call dword ptr [0x40129c]
010c15ae: 8d9518ffffff             lea edx, [ebp - 0xe8]
010c15b4: 8d85b8feffff             lea eax, [ebp - 0x148]
010c15ba: 89b5c0feffff             mov dword ptr [ebp - 0x140], esi
010c15c0: 8b3550114000             mov esi, dword ptr [0x401150]
010c15c6: bb02800000               mov ebx, 0x8002
010c15cb: 52                       push edx
010c15cc: 50                       push eax
010c15cd: 899db8feffff             mov dword ptr [ebp - 0x148], ebx
010c15d3: ffd6                     call esi
010c15d5: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
010c15db: 8bf8                     mov edi, eax
010c15dd: ff15e8124000             call dword ptr [0x4012e8]
010c15e3: 8d8d18ffffff             lea ecx, [ebp - 0xe8]
010c15e9: 8d9528ffffff             lea edx, [ebp - 0xd8]
010c15ef: 51                       push ecx
010c15f0: 52                       push edx
010c15f1: 6a02                     push 2
010c15f3: ff1548104000             call dword ptr [0x401048]
010c15f9: 83c40c                   add esp, 0xc
010c15fc: c785c0feffff00000000     mov dword ptr [ebp - 0x140], 0
010c1606: 6685ff                   test di, di
010c1609: 899db8feffff             mov dword ptr [ebp - 0x148], ebx
010c160f: 6830731801               push 0x1187330
010c1614: 0f84fd000000             je 0x10c1717
010c161a: 8d85b8feffff             lea eax, [ebp - 0x148]
010c1620: 50                       push eax
010c1621: ffd6                     call esi
010c1623: 6685c0                   test ax, ax
010c1626: 7419                     je 0x10c1641
010c1628: 68f0741801               push 0x11874f0
010c162d: 68cc791801               push 0x11879cc
010c1632: 68bc791801               push 0x11879bc
010c1637: e814540000               call 0x10c6a50
010c163c: e997520000               jmp 0x10c68d8
010c1641: 8d8db8feffff             lea ecx, [ebp - 0x148]
010c1647: 6830731801               push 0x1187330
010c164c: 51                       push ecx
010c164d: c785c0feffff01000000     mov dword ptr [ebp - 0x140], 1
010c1657: 899db8feffff             mov dword ptr [ebp - 0x148], ebx
010c165d: ffd6                     call esi
010c165f: 6685c0                   test ax, ax
010c1662: 7419                     je 0x10c167d
010c1664: 68f0741801               push 0x11874f0
010c1669: 68cc791801               push 0x11879cc
010c166e: 68bc791801               push 0x11879bc
010c1673: e858420300               call 0x10f58d0
010c1678: e95b520000               jmp 0x10c68d8
010c167d: 8d95b8feffff             lea edx, [ebp - 0x148]
010c1683: 6830731801               push 0x1187330
010c1688: 52                       push edx
010c1689: c785c0feffff02000000     mov dword ptr [ebp - 0x140], 2
010c1693: 899db8feffff             mov dword ptr [ebp - 0x148], ebx
010c1699: ffd6                     call esi
010c169b: 6685c0                   test ax, ax
010c169e: 7419                     je 0x10c16b9
010c16a0: 68f0741801               push 0x11874f0
010c16a5: 68cc791801               push 0x11879cc
010c16aa: 68bc791801               push 0x11879bc
010c16af: e89c530000               call 0x10c6a50
010c16b4: e91f520000               jmp 0x10c68d8
010c16b9: 8d85b8feffff             lea eax, [ebp - 0x148]
010c16bf: 6830731801               push 0x1187330
010c16c4: 50                       push eax
010c16c5: c785c0feffff9f860100     mov dword ptr [ebp - 0x140], 0x1869f
010c16cf: c785b8feffff03800000     mov dword ptr [ebp - 0x148], 0x8003
010c16d9: ffd6                     call esi
010c16db: 6685c0                   test ax, ax
010c16de: 7419                     je 0x10c16f9
010c16e0: 68f0741801               push 0x11874f0
010c16e5: 68cc791801               push 0x11879cc
010c16ea: 68bc791801               push 0x11879bc
010c16ef: e81c570000               call 0x10c6e10
010c16f4: e9df510000               jmp 0x10c68d8
010c16f9: 6830731801               push 0x1187330
010c16fe: 68f0741801               push 0x11874f0
010c1703: 68cc791801               push 0x11879cc
010c1708: 68bc791801               push 0x11879bc
010c170d: e82eb00600               call 0x112c740
010c1712: e9c1510000               jmp 0x10c68d8
010c1717: 8d8db8feffff             lea ecx, [ebp - 0x148]
010c171d: 51                       push ecx
010c171e: ffd6                     call esi
010c1720: 6685c0                   test ax, ax
010c1723: 7414                     je 0x10c1739
010c1725: 68f0741801               push 0x11874f0
010c172a: 68bc791801               push 0x11879bc
010c172f: e8bceaffff               call 0x10c01f0
010c1734: e99f510000               jmp 0x10c68d8
010c1739: 8d95b8feffff             lea edx, [ebp - 0x148]
010c173f: 6830731801               push 0x1187330
010c1744: 52                       push edx
010c1745: c785c0feffff01000000     mov dword ptr [ebp - 0x140], 1
010c174f: 899db8feffff             mov dword ptr [ebp - 0x148], ebx
010c1755: ffd6                     call esi
010c1757: 6685c0                   test ax, ax
010c175a: 7419                     je 0x10c1775
010c175c: 68f0741801               push 0x11874f0
010c1761: 68cc791801               push 0x11879cc
010c1766: 68bc791801               push 0x11879bc
010c176b: e8703e0300               call 0x10f55e0
010c1770: e963510000               jmp 0x10c68d8
010c1775: 8d85b8feffff             lea eax, [ebp - 0x148]
010c177b: 6830731801               push 0x1187330
010c1780: 50                       push eax
010c1781: c785c0feffff02000000     mov dword ptr [ebp - 0x140], 2
010c178b: 899db8feffff             mov dword ptr [ebp - 0x148], ebx
010c1791: ffd6                     call esi
010c1793: 6685c0                   test ax, ax
010c1796: 7419                     je 0x10c17b1
010c1798: 68f0741801               push 0x11874f0
010c179d: 68cc791801               push 0x11879cc
010c17a2: 68bc791801               push 0x11879bc
010c17a7: e824e5ffff               call 0x10bfcd0
010c17ac: e927510000               jmp 0x10c68d8
010c17b1: 8d8db8feffff             lea ecx, [ebp - 0x148]
010c17b7: 6830731801               push 0x1187330
010c17bc: 51                       push ecx
010c17bd: c785c0feffff9f860100     mov dword ptr [ebp - 0x140], 0x1869f
010c17c7: c785b8feffff03800000     mov dword ptr [ebp - 0x148], 0x8003
010c17d1: ffd6                     call esi
010c17d3: 6685c0                   test ax, ax
010c17d6: 7427                     je 0x10c17ff
010c17d8: 66833da074180100         cmp word ptr [0x11874a0], 0
010c17e0: 0f85ed500000             jne 0x10c68d3
010c17e6: 68f0741801               push 0x11874f0
010c17eb: 68cc791801               push 0x11879cc
010c17f0: 68bc791801               push 0x11879bc
010c17f5: e856edffff               call 0x10c0550
010c17fa: e9d9500000               jmp 0x10c68d8
010c17ff: a1b4901801               mov eax, dword ptr [0x11890b4]
010c1804: 85c0                     test eax, eax
010c1806: 7515                     jne 0x10c181d
010c1808: 68b4901801               push 0x11890b4
010c180d: 687c044300               push 0x43047c
010c1812: ff1518124000             call dword ptr [0x401218]
010c1818: a1b4901801               mov eax, dword ptr [0x11890b4]
010c181d: 8b10                     mov edx, dword ptr [eax]
010c181f: 50                       push eax
010c1820: ff9234030000             call dword ptr [edx + 0x334]
010c1826: 50                       push eax
010c1827: 8d853cffffff             lea eax, [ebp - 0xc4]
010c182d: 50                       push eax
010c182e: ff15e4104000             call dword ptr [0x4010e4]
010c1834: 8bf0                     mov esi, eax
010c1836: 8d9538ffffff             lea edx, [ebp - 0xc8]
010c183c: 52                       push edx
010c183d: 6a03                     push 3
010c183f: 8b0e                     mov ecx, dword ptr [esi]
010c1841: 56                       push esi
010c1842: ff5140                   call dword ptr [ecx + 0x40]
010c1845: 85c0                     test eax, eax
010c1847: dbe2                     fnclex 
010c1849: 7d0f                     jge 0x10c185a
010c184b: 6a40                     push 0x40
010c184d: 6868214500               push 0x452168
010c1852: 56                       push esi
010c1853: 50                       push eax
010c1854: ff15a0104000             call dword ptr [0x4010a0]
010c185a: 8b8538ffffff             mov eax, dword ptr [ebp - 0xc8]
010c1860: 8d9540ffffff             lea edx, [ebp - 0xc0]
010c1866: 52                       push edx
010c1867: 50                       push eax
010c1868: 8b08                     mov ecx, dword ptr [eax]
010c186a: 8bf0                     mov esi, eax
010c186c: ff91a0000000             call dword ptr [ecx + 0xa0]
010c1872: 85c0                     test eax, eax
010c1874: dbe2                     fnclex 
010c1876: 7d12                     jge 0x10c188a
010c1878: 68a0000000               push 0xa0
010c187d: 68dc324500               push 0x4532dc
010c1882: 56                       push esi
010c1883: 50                       push eax
010c1884: ff15a0104000             call dword ptr [0x4010a0]
010c188a: 8b8540ffffff             mov eax, dword ptr [ebp - 0xc0]
010c1890: 50                       push eax
010c1891: ff1514124000             call dword ptr [0x401214]
010c1897: dc1d985d4000             fcomp qword ptr [0x405d98]
010c189d: dfe0                     fnstsw ax
010c189f: f6c401                   test ah, 1
010c18a2: 7407                     je 0x10c18ab
010c18a4: b801000000               mov eax, 1
010c18a9: eb02                     jmp 0x10c18ad
010c18ab: 33c0                     xor eax, eax
010c18ad: 8d8da8feffff             lea ecx, [ebp - 0x158]
010c18b3: 8d9528ffffff             lea edx, [ebp - 0xd8]
010c18b9: 51                       push ecx
010c18ba: 6830731801               push 0x1187330
010c18bf: f7d8                     neg eax
010c18c1: 52                       push edx
010c18c2: 668985b0feffff           mov word ptr [ebp - 0x150], ax
010c18c9: c785a8feffff0b000000     mov dword ptr [ebp - 0x158], 0xb
010c18d3: c785c0feffff32000000     mov dword ptr [ebp - 0x140], 0x32
010c18dd: 899db8feffff             mov dword ptr [ebp - 0x148], ebx
010c18e3: ff153c114000             call dword ptr [0x40113c]
010c18e9: 50                       push eax
010c18ea: 8d85b8feffff             lea eax, [ebp - 0x148]
010c18f0: 8d8d18ffffff             lea ecx, [ebp - 0xe8]
010c18f6: 50                       push eax
010c18f7: 51                       push ecx
010c18f8: ff153c124000             call dword ptr [0x40123c]
010c18fe: 8d9508ffffff             lea edx, [ebp - 0xf8]
010c1904: 50                       push eax
010c1905: 52                       push edx
010c1906: ff1598114000             call dword ptr [0x401198]
010c190c: 50                       push eax
010c190d: ff1508114000             call dword ptr [0x401108]
010c1913: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c1919: 8bf0                     mov esi, eax
010c191b: ff15ec124000             call dword ptr [0x4012ec]
010c1921: 8d8538ffffff             lea eax, [ebp - 0xc8]
010c1927: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
010c192d: 50                       push eax
010c192e: 51                       push ecx
010c192f: 6a02                     push 2
010c1931: ff1560104000             call dword ptr [0x401060]
010c1937: 83c40c                   add esp, 0xc
010c193a: 8d8da8feffff             lea ecx, [ebp - 0x158]
010c1940: ff1524104000             call dword ptr [0x401024]
010c1946: 6685f6                   test si, si
010c1949: 0f84844f0000             je 0x10c68d3
010c194f: 68f0741801               push 0x11874f0
010c1954: 68cc791801               push 0x11879cc
010c1959: 68bc791801               push 0x11879bc
010c195e: e86db70600               call 0x112d0d0
010c1963: e9704f0000               jmp 0x10c68d8
010c1968: 8b9588feffff             mov edx, dword ptr [ebp - 0x178]
010c196e: 52                       push edx
