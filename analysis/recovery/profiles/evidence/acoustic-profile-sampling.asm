008a5e60: 55                       push ebp
008a5e61: 8bec                     mov ebp, esp
008a5e63: 83ec08                   sub esp, 8
008a5e66: 6886714100               push 0x417186
008a5e6b: 64a100000000             mov eax, dword ptr fs:[0]
008a5e71: 50                       push eax
008a5e72: 64892500000000           mov dword ptr fs:[0], esp
008a5e79: 81ecac040000             sub esp, 0x4ac
008a5e7f: 53                       push ebx
008a5e80: 56                       push esi
008a5e81: 57                       push edi
008a5e82: 8965f8                   mov dword ptr [ebp - 8], esp
008a5e85: c745fcd8794000           mov dword ptr [ebp - 4], 0x4079d8
008a5e8c: 8b4508                   mov eax, dword ptr [ebp + 8]
008a5e8f: 33ff                     xor edi, edi
008a5e91: 50                       push eax
008a5e92: 897dec                   mov dword ptr [ebp - 0x14], edi
008a5e95: 8b08                     mov ecx, dword ptr [eax]
008a5e97: 897ddc                   mov dword ptr [ebp - 0x24], edi
008a5e9a: 897dcc                   mov dword ptr [ebp - 0x34], edi
008a5e9d: 897dbc                   mov dword ptr [ebp - 0x44], edi
008a5ea0: 897dac                   mov dword ptr [ebp - 0x54], edi
008a5ea3: 897d9c                   mov dword ptr [ebp - 0x64], edi
008a5ea6: 897d8c                   mov dword ptr [ebp - 0x74], edi
008a5ea9: 89bd7cffffff             mov dword ptr [ebp - 0x84], edi
008a5eaf: 89bd6cffffff             mov dword ptr [ebp - 0x94], edi
008a5eb5: 89bd5cffffff             mov dword ptr [ebp - 0xa4], edi
008a5ebb: 89bd4cffffff             mov dword ptr [ebp - 0xb4], edi
008a5ec1: 89bd3cffffff             mov dword ptr [ebp - 0xc4], edi
008a5ec7: 89bd2cffffff             mov dword ptr [ebp - 0xd4], edi
008a5ecd: 89bd24ffffff             mov dword ptr [ebp - 0xdc], edi
008a5ed3: 89bd14ffffff             mov dword ptr [ebp - 0xec], edi
008a5ed9: 89bd04ffffff             mov dword ptr [ebp - 0xfc], edi
008a5edf: 89bdf4feffff             mov dword ptr [ebp - 0x10c], edi
008a5ee5: 89bde4feffff             mov dword ptr [ebp - 0x11c], edi
008a5eeb: 89bdd4feffff             mov dword ptr [ebp - 0x12c], edi
008a5ef1: 89bdc4feffff             mov dword ptr [ebp - 0x13c], edi
008a5ef7: 89bdb4feffff             mov dword ptr [ebp - 0x14c], edi
008a5efd: 89bda4feffff             mov dword ptr [ebp - 0x15c], edi
008a5f03: 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
008a5f09: 89bd84feffff             mov dword ptr [ebp - 0x17c], edi
008a5f0f: 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
008a5f15: 89bd64feffff             mov dword ptr [ebp - 0x19c], edi
008a5f1b: 89bd54feffff             mov dword ptr [ebp - 0x1ac], edi
008a5f21: 89bd44feffff             mov dword ptr [ebp - 0x1bc], edi
008a5f27: 89bd34feffff             mov dword ptr [ebp - 0x1cc], edi
008a5f2d: 89bd24feffff             mov dword ptr [ebp - 0x1dc], edi
008a5f33: 89bd14feffff             mov dword ptr [ebp - 0x1ec], edi
008a5f39: 89bd00feffff             mov dword ptr [ebp - 0x200], edi
008a5f3f: 89bdf0fdffff             mov dword ptr [ebp - 0x210], edi
008a5f45: 89bde0fdffff             mov dword ptr [ebp - 0x220], edi
008a5f4b: 89bdd0fdffff             mov dword ptr [ebp - 0x230], edi
008a5f51: 89bdc0fdffff             mov dword ptr [ebp - 0x240], edi
008a5f57: 89bdb0fdffff             mov dword ptr [ebp - 0x250], edi
008a5f5d: 89bda0fdffff             mov dword ptr [ebp - 0x260], edi
008a5f63: 89bd90fdffff             mov dword ptr [ebp - 0x270], edi
008a5f69: 89bd80fdffff             mov dword ptr [ebp - 0x280], edi
008a5f6f: 89bd70fdffff             mov dword ptr [ebp - 0x290], edi
008a5f75: 89bd60fdffff             mov dword ptr [ebp - 0x2a0], edi
008a5f7b: 89bd50fdffff             mov dword ptr [ebp - 0x2b0], edi
008a5f81: 89bd4cfdffff             mov dword ptr [ebp - 0x2b4], edi
008a5f87: 89bd48fdffff             mov dword ptr [ebp - 0x2b8], edi
008a5f8d: 89bd44fdffff             mov dword ptr [ebp - 0x2bc], edi
008a5f93: 89bd40fdffff             mov dword ptr [ebp - 0x2c0], edi
008a5f99: 89bd3cfdffff             mov dword ptr [ebp - 0x2c4], edi
008a5f9f: 89bd38fdffff             mov dword ptr [ebp - 0x2c8], edi
008a5fa5: 89bd28fdffff             mov dword ptr [ebp - 0x2d8], edi
008a5fab: 89bd18fdffff             mov dword ptr [ebp - 0x2e8], edi
008a5fb1: 89bd08fdffff             mov dword ptr [ebp - 0x2f8], edi
008a5fb7: 89bdf8fcffff             mov dword ptr [ebp - 0x308], edi
008a5fbd: 89bde8fcffff             mov dword ptr [ebp - 0x318], edi
008a5fc3: 89bdd8fcffff             mov dword ptr [ebp - 0x328], edi
008a5fc9: 89bdc8fcffff             mov dword ptr [ebp - 0x338], edi
008a5fcf: 89bdb8fcffff             mov dword ptr [ebp - 0x348], edi
008a5fd5: 89bda8fcffff             mov dword ptr [ebp - 0x358], edi
008a5fdb: 89bd98fcffff             mov dword ptr [ebp - 0x368], edi
008a5fe1: 89bd88fcffff             mov dword ptr [ebp - 0x378], edi
008a5fe7: 89bd78fcffff             mov dword ptr [ebp - 0x388], edi
008a5fed: 89bd68fcffff             mov dword ptr [ebp - 0x398], edi
008a5ff3: 89bd58fcffff             mov dword ptr [ebp - 0x3a8], edi
008a5ff9: 89bd48fcffff             mov dword ptr [ebp - 0x3b8], edi
008a5fff: 89bd38fcffff             mov dword ptr [ebp - 0x3c8], edi
008a6005: 89bd28fcffff             mov dword ptr [ebp - 0x3d8], edi
008a600b: 89bdf0fbffff             mov dword ptr [ebp - 0x410], edi
008a6011: ff9134030000             call dword ptr [ecx + 0x334]
008a6017: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a601d: 50                       push eax
008a601e: 52                       push edx
008a601f: ff15e4104000             call dword ptr [0x4010e4]
008a6025: 8bf0                     mov esi, eax
008a6027: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a602d: 51                       push ecx
008a602e: 6a04                     push 4
008a6030: 8b06                     mov eax, dword ptr [esi]
008a6032: 56                       push esi
008a6033: ff5040                   call dword ptr [eax + 0x40]
008a6036: 3bc7                     cmp eax, edi
008a6038: dbe2                     fnclex 
008a603a: 7d0f                     jge 0x8a604b
008a603c: 6a40                     push 0x40
008a603e: 6868214500               push 0x452168
008a6043: 56                       push esi
008a6044: 50                       push eax
008a6045: ff15a0104000             call dword ptr [0x4010a0]
008a604b: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a6051: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a6057: 51                       push ecx
008a6058: 50                       push eax
008a6059: 8b10                     mov edx, dword ptr [eax]
008a605b: 8bf0                     mov esi, eax
008a605d: ff92a0000000             call dword ptr [edx + 0xa0]
008a6063: 3bc7                     cmp eax, edi
008a6065: dbe2                     fnclex 
008a6067: 7d12                     jge 0x8a607b
008a6069: 68a0000000               push 0xa0
008a606e: 68dc324500               push 0x4532dc
008a6073: 56                       push esi
008a6074: 50                       push eax
008a6075: ff15a0104000             call dword ptr [0x4010a0]
008a607b: 8b954cfdffff             mov edx, dword ptr [ebp - 0x2b4]
008a6081: 52                       push edx
008a6082: ff1514124000             call dword ptr [0x401214]
008a6088: 8b3518104000             mov esi, dword ptr [0x401018]
008a608e: 8d9588fcffff             lea edx, [ebp - 0x378]
008a6094: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a609a: b9bc791801               mov ecx, 0x11879bc
008a609f: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a60a9: ffd6                     call esi
008a60ab: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a60b1: ff15ec124000             call dword ptr [0x4012ec]
008a60b7: 8d8540fdffff             lea eax, [ebp - 0x2c0]
008a60bd: 8d8d44fdffff             lea ecx, [ebp - 0x2bc]
008a60c3: 50                       push eax
008a60c4: bb02000000               mov ebx, 2
008a60c9: 51                       push ecx
008a60ca: 53                       push ebx
008a60cb: ff1560104000             call dword ptr [0x401060]
008a60d1: 8b4508                   mov eax, dword ptr [ebp + 8]
008a60d4: 83c40c                   add esp, 0xc
008a60d7: 8b10                     mov edx, dword ptr [eax]
008a60d9: 50                       push eax
008a60da: ff9234030000             call dword ptr [edx + 0x334]
008a60e0: 50                       push eax
008a60e1: 8d8544fdffff             lea eax, [ebp - 0x2bc]
008a60e7: 50                       push eax
008a60e8: ff15e4104000             call dword ptr [0x4010e4]
008a60ee: 8b08                     mov ecx, dword ptr [eax]
008a60f0: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a60f6: 52                       push edx
008a60f7: 6a05                     push 5
008a60f9: 50                       push eax
008a60fa: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a6100: ff5140                   call dword ptr [ecx + 0x40]
008a6103: 3bc7                     cmp eax, edi
008a6105: dbe2                     fnclex 
008a6107: 7d15                     jge 0x8a611e
008a6109: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a610f: 6a40                     push 0x40
008a6111: 6868214500               push 0x452168
008a6116: 51                       push ecx
008a6117: 50                       push eax
008a6118: ff15a0104000             call dword ptr [0x4010a0]
008a611e: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a6124: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a612a: 51                       push ecx
008a612b: 50                       push eax
008a612c: 8b10                     mov edx, dword ptr [eax]
008a612e: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a6134: ff92a0000000             call dword ptr [edx + 0xa0]
008a613a: 3bc7                     cmp eax, edi
008a613c: dbe2                     fnclex 
008a613e: 7d18                     jge 0x8a6158
008a6140: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a6146: 68a0000000               push 0xa0
008a614b: 68dc324500               push 0x4532dc
008a6150: 52                       push edx
008a6151: 50                       push eax
008a6152: ff15a0104000             call dword ptr [0x4010a0]
008a6158: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a615e: 50                       push eax
008a615f: ff1514124000             call dword ptr [0x401214]
008a6165: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a616b: 8d9588fcffff             lea edx, [ebp - 0x378]
008a6171: b9cc791801               mov ecx, 0x11879cc
008a6176: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a6180: ffd6                     call esi
008a6182: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a6188: ff15ec124000             call dword ptr [0x4012ec]
008a618e: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a6194: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a619a: 51                       push ecx
008a619b: 52                       push edx
008a619c: 53                       push ebx
008a619d: ff1560104000             call dword ptr [0x401060]
008a61a3: 8b4508                   mov eax, dword ptr [ebp + 8]
008a61a6: 83c40c                   add esp, 0xc
008a61a9: 8b08                     mov ecx, dword ptr [eax]
008a61ab: 50                       push eax
008a61ac: ff9134030000             call dword ptr [ecx + 0x334]
008a61b2: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a61b8: 50                       push eax
008a61b9: 52                       push edx
008a61ba: ff15e4104000             call dword ptr [0x4010e4]
008a61c0: 8b08                     mov ecx, dword ptr [eax]
008a61c2: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a61c8: 52                       push edx
008a61c9: 6a06                     push 6
008a61cb: 50                       push eax
008a61cc: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a61d2: ff5140                   call dword ptr [ecx + 0x40]
008a61d5: 3bc7                     cmp eax, edi
008a61d7: dbe2                     fnclex 
008a61d9: 7d15                     jge 0x8a61f0
008a61db: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a61e1: 6a40                     push 0x40
008a61e3: 6868214500               push 0x452168
008a61e8: 51                       push ecx
008a61e9: 50                       push eax
008a61ea: ff15a0104000             call dword ptr [0x4010a0]
008a61f0: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a61f6: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a61fc: 51                       push ecx
008a61fd: 50                       push eax
008a61fe: 8b10                     mov edx, dword ptr [eax]
008a6200: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a6206: ff92a0000000             call dword ptr [edx + 0xa0]
008a620c: 3bc7                     cmp eax, edi
008a620e: dbe2                     fnclex 
008a6210: 7d18                     jge 0x8a622a
008a6212: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a6218: 68a0000000               push 0xa0
008a621d: 68dc324500               push 0x4532dc
008a6222: 52                       push edx
008a6223: 50                       push eax
008a6224: ff15a0104000             call dword ptr [0x4010a0]
008a622a: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a6230: 50                       push eax
008a6231: ff1514124000             call dword ptr [0x401214]
008a6237: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a623d: 8d9588fcffff             lea edx, [ebp - 0x378]
008a6243: b9f0741801               mov ecx, 0x11874f0
008a6248: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a6252: ffd6                     call esi
008a6254: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a625a: ff15ec124000             call dword ptr [0x4012ec]
008a6260: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a6266: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a626c: 51                       push ecx
008a626d: 52                       push edx
008a626e: 53                       push ebx
008a626f: ff1560104000             call dword ptr [0x401060]
008a6275: 8b4508                   mov eax, dword ptr [ebp + 8]
008a6278: 83c40c                   add esp, 0xc
008a627b: 8b08                     mov ecx, dword ptr [eax]
008a627d: 50                       push eax
008a627e: ff9134030000             call dword ptr [ecx + 0x334]
008a6284: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a628a: 50                       push eax
008a628b: 52                       push edx
008a628c: ff15e4104000             call dword ptr [0x4010e4]
008a6292: 8b08                     mov ecx, dword ptr [eax]
008a6294: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a629a: 52                       push edx
008a629b: 6a0b                     push 0xb
008a629d: 50                       push eax
008a629e: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a62a4: ff5140                   call dword ptr [ecx + 0x40]
008a62a7: 3bc7                     cmp eax, edi
008a62a9: dbe2                     fnclex 
008a62ab: 7d15                     jge 0x8a62c2
008a62ad: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a62b3: 6a40                     push 0x40
008a62b5: 6868214500               push 0x452168
008a62ba: 51                       push ecx
008a62bb: 50                       push eax
008a62bc: ff15a0104000             call dword ptr [0x4010a0]
008a62c2: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a62c8: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a62ce: 51                       push ecx
008a62cf: 50                       push eax
008a62d0: 8b10                     mov edx, dword ptr [eax]
008a62d2: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a62d8: ff92a0000000             call dword ptr [edx + 0xa0]
008a62de: 3bc7                     cmp eax, edi
008a62e0: dbe2                     fnclex 
008a62e2: 7d18                     jge 0x8a62fc
008a62e4: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a62ea: 68a0000000               push 0xa0
008a62ef: 68dc324500               push 0x4532dc
008a62f4: 52                       push edx
008a62f5: 50                       push eax
008a62f6: ff15a0104000             call dword ptr [0x4010a0]
008a62fc: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a6302: 50                       push eax
008a6303: ff1514124000             call dword ptr [0x401214]
008a6309: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a630f: 8d9588fcffff             lea edx, [ebp - 0x378]
008a6315: b930731801               mov ecx, 0x1187330
008a631a: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a6324: ffd6                     call esi
008a6326: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a632c: ff15ec124000             call dword ptr [0x4012ec]
008a6332: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a6338: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a633e: 51                       push ecx
008a633f: 52                       push edx
008a6340: 53                       push ebx
008a6341: ff1560104000             call dword ptr [0x401060]
008a6347: 8b4508                   mov eax, dword ptr [ebp + 8]
008a634a: 83c40c                   add esp, 0xc
008a634d: 8b08                     mov ecx, dword ptr [eax]
008a634f: 50                       push eax
008a6350: ff9134030000             call dword ptr [ecx + 0x334]
008a6356: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a635c: 50                       push eax
008a635d: 52                       push edx
008a635e: ff15e4104000             call dword ptr [0x4010e4]
008a6364: 8b08                     mov ecx, dword ptr [eax]
008a6366: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a636c: 52                       push edx
008a636d: 57                       push edi
008a636e: 50                       push eax
008a636f: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a6375: ff5140                   call dword ptr [ecx + 0x40]
008a6378: 3bc7                     cmp eax, edi
008a637a: dbe2                     fnclex 
008a637c: 7d15                     jge 0x8a6393
008a637e: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a6384: 6a40                     push 0x40
008a6386: 6868214500               push 0x452168
008a638b: 51                       push ecx
008a638c: 50                       push eax
008a638d: ff15a0104000             call dword ptr [0x4010a0]
008a6393: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a6399: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a639f: 898530fdffff             mov dword ptr [ebp - 0x2d0], eax
008a63a5: 6a03                     push 3
008a63a7: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a63ad: 52                       push edx
008a63ae: 50                       push eax
008a63af: 89bd40fdffff             mov dword ptr [ebp - 0x2c0], edi
008a63b5: c78528fdffff09000000     mov dword ptr [ebp - 0x2d8], 9
008a63bf: ff159c124000             call dword ptr [0x40129c]
008a63c5: 8b4508                   mov eax, dword ptr [ebp + 8]
008a63c8: 89bd90fcffff             mov dword ptr [ebp - 0x370], edi
008a63ce: 50                       push eax
008a63cf: c78588fcffff02800000     mov dword ptr [ebp - 0x378], 0x8002
008a63d9: 8b08                     mov ecx, dword ptr [eax]
008a63db: ff9148030000             call dword ptr [ecx + 0x348]
008a63e1: 8d953cfdffff             lea edx, [ebp - 0x2c4]
008a63e7: 50                       push eax
008a63e8: 52                       push edx
008a63e9: ff15e4104000             call dword ptr [0x4010e4]
008a63ef: 8b08                     mov ecx, dword ptr [eax]
008a63f1: 8d9538fdffff             lea edx, [ebp - 0x2c8]
008a63f7: 52                       push edx
008a63f8: 6a06                     push 6
008a63fa: 50                       push eax
008a63fb: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a6401: ff5140                   call dword ptr [ecx + 0x40]
008a6404: 3bc7                     cmp eax, edi
008a6406: dbe2                     fnclex 
008a6408: 7d15                     jge 0x8a641f
008a640a: 8b8d0cfcffff             mov ecx, dword ptr [ebp - 0x3f4]
008a6410: 6a40                     push 0x40
008a6412: 6868214500               push 0x452168
008a6417: 51                       push ecx
008a6418: 50                       push eax
008a6419: ff15a0104000             call dword ptr [0x4010a0]
008a641f: 8b8538fdffff             mov eax, dword ptr [ebp - 0x2c8]
008a6425: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a642b: 51                       push ecx
008a642c: 50                       push eax
008a642d: 8b10                     mov edx, dword ptr [eax]
008a642f: 898504fcffff             mov dword ptr [ebp - 0x3fc], eax
008a6435: ff5250                   call dword ptr [edx + 0x50]
008a6438: 3bc7                     cmp eax, edi
008a643a: dbe2                     fnclex 
008a643c: 7d15                     jge 0x8a6453
008a643e: 8b9504fcffff             mov edx, dword ptr [ebp - 0x3fc]
008a6444: 6a50                     push 0x50
008a6446: 68f0074500               push 0x4507f0
008a644b: 52                       push edx
008a644c: 50                       push eax
008a644d: ff15a0104000             call dword ptr [0x4010a0]
008a6453: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a6459: 50                       push eax
008a645a: 687c854500               push 0x45857c
008a645f: ff1544114000             call dword ptr [0x401144]
008a6465: f7d8                     neg eax
008a6467: 1bc0                     sbb eax, eax
008a6469: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a646f: 40                       inc eax
008a6470: 8d9588fcffff             lea edx, [ebp - 0x378]
008a6476: f7d8                     neg eax
008a6478: 66898580fcffff           mov word ptr [ebp - 0x380], ax
008a647f: 51                       push ecx
008a6480: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a6486: 52                       push edx
008a6487: 50                       push eax
008a6488: c78578fcffff0b000000     mov dword ptr [ebp - 0x388], 0xb
008a6492: ff1564124000             call dword ptr [0x401264]
008a6498: 8d8d78fcffff             lea ecx, [ebp - 0x388]
008a649e: 50                       push eax
008a649f: 8d95f8fcffff             lea edx, [ebp - 0x308]
008a64a5: 51                       push ecx
008a64a6: 52                       push edx
008a64a7: ff1598114000             call dword ptr [0x401198]
008a64ad: 50                       push eax
008a64ae: ff1508114000             call dword ptr [0x401108]
008a64b4: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a64ba: 668985fcfbffff           mov word ptr [ebp - 0x404], ax
008a64c1: ff15ec124000             call dword ptr [0x4012ec]
008a64c7: 8d8538fdffff             lea eax, [ebp - 0x2c8]
008a64cd: 8d8d3cfdffff             lea ecx, [ebp - 0x2c4]
008a64d3: 50                       push eax
008a64d4: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a64da: 51                       push ecx
008a64db: 52                       push edx
008a64dc: 6a03                     push 3
008a64de: ff1560104000             call dword ptr [0x401060]
008a64e4: 8d8578fcffff             lea eax, [ebp - 0x388]
008a64ea: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a64f0: 50                       push eax
008a64f1: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a64f7: 51                       push ecx
008a64f8: 52                       push edx
008a64f9: 6a03                     push 3
008a64fb: ff1548104000             call dword ptr [0x401048]
008a6501: 83c420                   add esp, 0x20
008a6504: 6639bdfcfbffff           cmp word ptr [ebp - 0x404], di
008a650b: 0f8412060000             je 0x8a6b23
008a6511: a1b4901801               mov eax, dword ptr [0x11890b4]
008a6516: c78524ffffffffffffff     mov dword ptr [ebp - 0xdc], 0xffffffff
008a6520: 3bc7                     cmp eax, edi
008a6522: 7515                     jne 0x8a6539
008a6524: 68b4901801               push 0x11890b4
008a6529: 687c044300               push 0x43047c
008a652e: ff1518124000             call dword ptr [0x401218]
008a6534: a1b4901801               mov eax, dword ptr [0x11890b4]
008a6539: 8b08                     mov ecx, dword ptr [eax]
008a653b: 50                       push eax
008a653c: ff9134030000             call dword ptr [ecx + 0x334]
008a6542: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a6548: 50                       push eax
008a6549: 52                       push edx
008a654a: ff15e4104000             call dword ptr [0x4010e4]
008a6550: 8b08                     mov ecx, dword ptr [eax]
008a6552: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a6558: 52                       push edx
008a6559: 6a07                     push 7
008a655b: 50                       push eax
008a655c: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a6562: ff5140                   call dword ptr [ecx + 0x40]
008a6565: 3bc7                     cmp eax, edi
008a6567: dbe2                     fnclex 
008a6569: 7d15                     jge 0x8a6580
008a656b: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a6571: 6a40                     push 0x40
008a6573: 6868214500               push 0x452168
008a6578: 51                       push ecx
008a6579: 50                       push eax
008a657a: ff15a0104000             call dword ptr [0x4010a0]
008a6580: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a6586: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a658c: 51                       push ecx
008a658d: 50                       push eax
008a658e: 8b10                     mov edx, dword ptr [eax]
008a6590: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a6596: ff92a0000000             call dword ptr [edx + 0xa0]
008a659c: 3bc7                     cmp eax, edi
008a659e: dbe2                     fnclex 
008a65a0: 7d18                     jge 0x8a65ba
008a65a2: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a65a8: 68a0000000               push 0xa0
008a65ad: 68dc324500               push 0x4532dc
008a65b2: 52                       push edx
008a65b3: 50                       push eax
008a65b4: ff15a0104000             call dword ptr [0x4010a0]
008a65ba: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a65c0: 50                       push eax
008a65c1: ff1514124000             call dword ptr [0x401214]
008a65c7: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a65cd: 8d9588fcffff             lea edx, [ebp - 0x378]
008a65d3: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
008a65d9: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a65e3: ffd6                     call esi
008a65e5: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a65eb: ff15ec124000             call dword ptr [0x4012ec]
008a65f1: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a65f7: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a65fd: 51                       push ecx
008a65fe: 52                       push edx
008a65ff: 53                       push ebx
008a6600: ff1560104000             call dword ptr [0x401060]
008a6606: a1b4901801               mov eax, dword ptr [0x11890b4]
008a660b: 83c40c                   add esp, 0xc
008a660e: 3bc7                     cmp eax, edi
008a6610: 7515                     jne 0x8a6627
008a6612: 68b4901801               push 0x11890b4
008a6617: 687c044300               push 0x43047c
008a661c: ff1518124000             call dword ptr [0x401218]
008a6622: a1b4901801               mov eax, dword ptr [0x11890b4]
008a6627: 8b08                     mov ecx, dword ptr [eax]
008a6629: 50                       push eax
008a662a: ff9134030000             call dword ptr [ecx + 0x334]
008a6630: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a6636: 50                       push eax
008a6637: 52                       push edx
008a6638: ff15e4104000             call dword ptr [0x4010e4]
008a663e: 8b08                     mov ecx, dword ptr [eax]
008a6640: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a6646: 52                       push edx
008a6647: 6a0b                     push 0xb
008a6649: 50                       push eax
008a664a: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a6650: ff5140                   call dword ptr [ecx + 0x40]
008a6653: 3bc7                     cmp eax, edi
008a6655: dbe2                     fnclex 
008a6657: 7d15                     jge 0x8a666e
008a6659: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a665f: 6a40                     push 0x40
008a6661: 6868214500               push 0x452168
008a6666: 51                       push ecx
008a6667: 50                       push eax
008a6668: ff15a0104000             call dword ptr [0x4010a0]
008a666e: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a6674: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a667a: 51                       push ecx
008a667b: 50                       push eax
008a667c: 8b10                     mov edx, dword ptr [eax]
008a667e: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a6684: ff92a0000000             call dword ptr [edx + 0xa0]
008a668a: 3bc7                     cmp eax, edi
008a668c: dbe2                     fnclex 
008a668e: 7d18                     jge 0x8a66a8
008a6690: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a6696: 68a0000000               push 0xa0
008a669b: 68dc324500               push 0x4532dc
008a66a0: 52                       push edx
008a66a1: 50                       push eax
008a66a2: ff15a0104000             call dword ptr [0x4010a0]
008a66a8: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a66ae: 50                       push eax
008a66af: ff1514124000             call dword ptr [0x401214]
008a66b5: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a66bb: bf05000000               mov edi, 5
008a66c0: 8d9588fcffff             lea edx, [ebp - 0x378]
008a66c6: 8d8d80fdffff             lea ecx, [ebp - 0x280]
008a66cc: 89bd88fcffff             mov dword ptr [ebp - 0x378], edi
008a66d2: ffd6                     call esi
008a66d4: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a66da: ff15ec124000             call dword ptr [0x4012ec]
008a66e0: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a66e6: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a66ec: 51                       push ecx
008a66ed: 52                       push edx
008a66ee: 53                       push ebx
008a66ef: ff1560104000             call dword ptr [0x401060]
008a66f5: 83c40c                   add esp, 0xc
008a66f8: bacc791801               mov edx, 0x11879cc
008a66fd: 8d8db4feffff             lea ecx, [ebp - 0x14c]
008a6703: ff158c124000             call dword ptr [0x40128c]
008a6709: 8d9588fcffff             lea edx, [ebp - 0x378]
008a670f: b9cc791801               mov ecx, 0x11879cc
008a6714: c78590fcffff713d0ad7     mov dword ptr [ebp - 0x370], 0xd70a3d71
008a671e: c78594fcffffff69f840     mov dword ptr [ebp - 0x36c], 0x40f869ff
008a6728: 89bd88fcffff             mov dword ptr [ebp - 0x378], edi
008a672e: ffd6                     call esi
008a6730: a160771801               mov eax, dword ptr [0x1187760]
008a6735: 8b0d64771801             mov ecx, dword ptr [0x1187764]
008a673b: 8d9588fcffff             lea edx, [ebp - 0x378]
008a6741: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008a6747: 52                       push edx
008a6748: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a674e: 89bd88fcffff             mov dword ptr [ebp - 0x378], edi
008a6754: 8b3da0114000             mov edi, dword ptr [0x4011a0]
008a675a: 68bc791801               push 0x11879bc
008a675f: 50                       push eax
008a6760: 898d94fcffff             mov dword ptr [ebp - 0x36c], ecx
008a6766: ffd7                     call edi
008a6768: 50                       push eax
008a6769: ff154c124000             call dword ptr [0x40124c]
008a676f: d9fa                     fsqrt 
008a6771: b805000000               mov eax, 5
008a6776: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
008a677c: 898578fcffff             mov dword ptr [ebp - 0x388], eax
008a6782: 898568fcffff             mov dword ptr [ebp - 0x398], eax
008a6788: 8d9578fcffff             lea edx, [ebp - 0x388]
008a678e: 51                       push ecx
008a678f: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a6795: 52                       push edx
008a6796: 50                       push eax
008a6797: c78570fcffff9a999999     mov dword ptr [ebp - 0x390], 0x9999999a
008a67a1: c78574fcffff9999c93f     mov dword ptr [ebp - 0x38c], 0x3fc99999
008a67ab: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a67b1: ffd7                     call edi
008a67b3: 8d8d68fcffff             lea ecx, [ebp - 0x398]
008a67b9: 50                       push eax
008a67ba: 51                       push ecx
008a67bb: 8d9508fdffff             lea edx, [ebp - 0x2f8]
008a67c1: 6824701801               push 0x1187024
008a67c6: 52                       push edx
008a67c7: ffd7                     call edi
008a67c9: 50                       push eax
008a67ca: 8d85f8fcffff             lea eax, [ebp - 0x308]
008a67d0: 50                       push eax
008a67d1: ff15c0114000             call dword ptr [0x4011c0]
008a67d7: 8bd0                     mov edx, eax
008a67d9: 8d8de8fcffff             lea ecx, [ebp - 0x318]
008a67df: ffd6                     call esi
008a67e1: 8d8de8fcffff             lea ecx, [ebp - 0x318]
008a67e7: 8d95d8fcffff             lea edx, [ebp - 0x328]
008a67ed: 51                       push ecx
008a67ee: 52                       push edx
008a67ef: e80ca48000               call 0x10b0c00
008a67f4: a160771801               mov eax, dword ptr [0x1187760]
008a67f9: 8b0d64771801             mov ecx, dword ptr [0x1187764]
008a67ff: 898560fcffff             mov dword ptr [ebp - 0x3a0], eax
008a6805: 898d64fcffff             mov dword ptr [ebp - 0x39c], ecx
008a680b: c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
008a6815: c78550fcffffb4000000     mov dword ptr [ebp - 0x3b0], 0xb4
008a681f: 899d48fcffff             mov dword ptr [ebp - 0x3b8], ebx
008a6825: 8d95d8fcffff             lea edx, [ebp - 0x328]
008a682b: 8d8558fcffff             lea eax, [ebp - 0x3a8]
008a6831: 52                       push edx
008a6832: 8d8dc8fcffff             lea ecx, [ebp - 0x338]
008a6838: 50                       push eax
008a6839: 51                       push ecx
008a683a: ff15c0114000             call dword ptr [0x4011c0]
008a6840: 50                       push eax
008a6841: 8d9548fcffff             lea edx, [ebp - 0x3b8]
008a6847: 8d85b8fcffff             lea eax, [ebp - 0x348]
008a684d: 52                       push edx
008a684e: 50                       push eax
008a684f: ffd7                     call edi
008a6851: 8bd0                     mov edx, eax
008a6853: 8d4dac                   lea ecx, [ebp - 0x54]
008a6856: ffd6                     call esi
008a6858: 8d8dd8fcffff             lea ecx, [ebp - 0x328]
008a685e: 8d95e8fcffff             lea edx, [ebp - 0x318]
008a6864: 51                       push ecx
008a6865: 52                       push edx
008a6866: 53                       push ebx
008a6867: ff1548104000             call dword ptr [0x401048]
008a686d: a160771801               mov eax, dword ptr [0x1187760]
008a6872: 8b0d64771801             mov ecx, dword ptr [0x1187764]
008a6878: 83c40c                   add esp, 0xc
008a687b: 898580fcffff             mov dword ptr [ebp - 0x380], eax
008a6881: 8d55ac                   lea edx, [ebp - 0x54]
008a6884: 898d84fcffff             mov dword ptr [ebp - 0x37c], ecx
008a688a: 8d8588fcffff             lea eax, [ebp - 0x378]
008a6890: 52                       push edx
008a6891: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a6897: 50                       push eax
008a6898: 51                       push ecx
008a6899: c78590fcffffb4000000     mov dword ptr [ebp - 0x370], 0xb4
008a68a3: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a68a9: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a68b3: ff15c0114000             call dword ptr [0x4011c0]
008a68b9: 50                       push eax
008a68ba: 8d9578fcffff             lea edx, [ebp - 0x388]
008a68c0: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a68c6: 52                       push edx
008a68c7: 50                       push eax
008a68c8: ffd7                     call edi
008a68ca: 50                       push eax
008a68cb: ff154c124000             call dword ptr [0x40124c]
008a68d1: 833d0070180100           cmp dword ptr [0x1187000], 0
008a68d8: 7504                     jne 0x8a68de
008a68da: d9f2                     fptan 
008a68dc: eb05                     jmp 0x8a68e3
008a68de: e8f708b7ff               call 0x4171da
008a68e3: 6800000040               push 0x40000000
008a68e8: 6a00                     push 0
008a68ea: ddd8                     fstp st(0)
008a68ec: dd9d20fcffff             fstp qword ptr [ebp - 0x3e0]
008a68f2: 8b8d24fcffff             mov ecx, dword ptr [ebp - 0x3dc]
008a68f8: 8b9520fcffff             mov edx, dword ptr [ebp - 0x3e0]
008a68fe: 51                       push ecx
008a68ff: 52                       push edx
008a6900: ff1548124000             call dword ptr [0x401248]
008a6906: dc0d60771801             fmul qword ptr [0x1187760]
008a690c: 8d9568fcffff             lea edx, [ebp - 0x398]
008a6912: 8d8d64feffff             lea ecx, [ebp - 0x19c]
008a6918: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008a6922: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008a6928: ffd6                     call esi
008a692a: a160771801               mov eax, dword ptr [0x1187760]
008a692f: 8b0d64771801             mov ecx, dword ptr [0x1187764]
008a6935: 8d9588fcffff             lea edx, [ebp - 0x378]
008a693b: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008a6941: 52                       push edx
008a6942: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a6948: 68bc791801               push 0x11879bc
008a694d: 50                       push eax
008a694e: 898d94fcffff             mov dword ptr [ebp - 0x36c], ecx
008a6954: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a695e: ffd7                     call edi
008a6960: 50                       push eax
008a6961: ff154c124000             call dword ptr [0x40124c]
008a6967: d9fa                     fsqrt 
008a6969: 8b0d60771801             mov ecx, dword ptr [0x1187760]
008a696f: 8b1564771801             mov edx, dword ptr [0x1187764]
008a6975: c78580fcffffb4000000     mov dword ptr [ebp - 0x380], 0xb4
008a697f: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008a6985: dd9d20fcffff             fstp qword ptr [ebp - 0x3e0]
008a698b: 898d70fcffff             mov dword ptr [ebp - 0x390], ecx
008a6991: 8d8580fdffff             lea eax, [ebp - 0x280]
008a6997: 899574fcffff             mov dword ptr [ebp - 0x38c], edx
008a699d: 8d8d78fcffff             lea ecx, [ebp - 0x388]
008a69a3: 50                       push eax
008a69a4: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008a69aa: 51                       push ecx
008a69ab: 52                       push edx
008a69ac: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008a69b6: ff15c0114000             call dword ptr [0x4011c0]
008a69bc: 50                       push eax
008a69bd: 8d8568fcffff             lea eax, [ebp - 0x398]
008a69c3: 8d8d08fdffff             lea ecx, [ebp - 0x2f8]
008a69c9: 50                       push eax
008a69ca: 51                       push ecx
008a69cb: ffd7                     call edi
008a69cd: 50                       push eax
008a69ce: ff154c124000             call dword ptr [0x40124c]
008a69d4: 833d0070180100           cmp dword ptr [0x1187000], 0
008a69db: 7504                     jne 0x8a69e1
008a69dd: d9f2                     fptan 
008a69df: eb05                     jmp 0x8a69e6
008a69e1: e8f407b7ff               call 0x4171da
008a69e6: 8d9558fcffff             lea edx, [ebp - 0x3a8]
008a69ec: 8d4dbc                   lea ecx, [ebp - 0x44]
008a69ef: c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
008a69f9: ddd8                     fstp st(0)
008a69fb: dd8520fcffff             fld qword ptr [ebp - 0x3e0]
008a6a01: dcc0                     fadd st(0), st(0)
008a6a03: d8c9                     fmul st(1)
008a6a05: dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
008a6a0b: ddd8                     fstp st(0)
008a6a0d: ffd6                     call esi
008a6a0f: 68bc791801               push 0x11879bc
008a6a14: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a6a1a: 68cc791801               push 0x11879cc
008a6a1f: 52                       push edx
008a6a20: ff1504104000             call dword ptr [0x401004]
008a6a26: 8bd0                     mov edx, eax
008a6a28: 8d8d14ffffff             lea ecx, [ebp - 0xec]
008a6a2e: ffd6                     call esi
008a6a30: 8d45bc                   lea eax, [ebp - 0x44]
008a6a33: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a6a39: 50                       push eax
008a6a3a: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008a6a40: 51                       push ecx
008a6a41: 52                       push edx
008a6a42: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a6a48: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a6a4e: c78580fcffff04000000     mov dword ptr [ebp - 0x380], 4
008a6a58: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008a6a5e: ff15d0104000             call dword ptr [0x4010d0]
008a6a64: 50                       push eax
008a6a65: 8d8578fcffff             lea eax, [ebp - 0x388]
008a6a6b: 8d8d64feffff             lea ecx, [ebp - 0x19c]
008a6a71: 50                       push eax
008a6a72: 8d9508fdffff             lea edx, [ebp - 0x2f8]
008a6a78: 51                       push ecx
008a6a79: 52                       push edx
008a6a7a: ffd7                     call edi
008a6a7c: 50                       push eax
008a6a7d: 8d8514ffffff             lea eax, [ebp - 0xec]
008a6a83: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008a6a89: 50                       push eax
008a6a8a: 51                       push ecx
008a6a8b: ffd7                     call edi
008a6a8d: 8d95e8fcffff             lea edx, [ebp - 0x318]
008a6a93: 50                       push eax
008a6a94: 52                       push edx
008a6a95: ff1504104000             call dword ptr [0x401004]
008a6a9b: 50                       push eax
008a6a9c: ff154c124000             call dword ptr [0x40124c]
008a6aa2: d9fa                     fsqrt 
008a6aa4: 8d45bc                   lea eax, [ebp - 0x44]
008a6aa7: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a6aad: 50                       push eax
008a6aae: 51                       push ecx
008a6aaf: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008a6ab9: 899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
008a6abf: 899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
008a6ac5: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008a6acb: ff15c0124000             call dword ptr [0x4012c0]
008a6ad1: 50                       push eax
008a6ad2: 8d9568fcffff             lea edx, [ebp - 0x398]
008a6ad8: 8d85d8fcffff             lea eax, [ebp - 0x328]
008a6ade: 52                       push edx
008a6adf: 50                       push eax
008a6ae0: ff1570124000             call dword ptr [0x401270]
008a6ae6: 8d8d58fcffff             lea ecx, [ebp - 0x3a8]
008a6aec: 50                       push eax
008a6aed: 8d9564feffff             lea edx, [ebp - 0x19c]
008a6af3: 51                       push ecx
008a6af4: 8d85c8fcffff             lea eax, [ebp - 0x338]
008a6afa: 52                       push edx
008a6afb: 50                       push eax
008a6afc: ffd7                     call edi
008a6afe: 8d8db8fcffff             lea ecx, [ebp - 0x348]
008a6b04: 50                       push eax
008a6b05: 51                       push ecx
008a6b06: ff15c0114000             call dword ptr [0x4011c0]
008a6b0c: 8bd0                     mov edx, eax
008a6b0e: b9f0741801               mov ecx, 0x11874f0
008a6b13: ffd6                     call esi
008a6b15: 8d8dd8fcffff             lea ecx, [ebp - 0x328]
008a6b1b: ff1524104000             call dword ptr [0x401024]
008a6b21: eb06                     jmp 0x8a6b29
008a6b23: 8b3da0114000             mov edi, dword ptr [0x4011a0]
008a6b29: 8d9588fcffff             lea edx, [ebp - 0x378]
008a6b2f: 6894701801               push 0x1187094
008a6b34: 52                       push edx
008a6b35: c78590fcffff44224500     mov dword ptr [ebp - 0x370], 0x452244
008a6b3f: c78588fcffff08800000     mov dword ptr [ebp - 0x378], 0x8008
008a6b49: ff1550114000             call dword ptr [0x401150]
008a6b4f: 6685c0                   test ax, ax
008a6b52: 0f84d6000000             je 0x8a6c2e
008a6b58: 8b4508                   mov eax, dword ptr [ebp + 8]
008a6b5b: 50                       push eax
008a6b5c: 8b08                     mov ecx, dword ptr [eax]
008a6b5e: ff9134030000             call dword ptr [ecx + 0x334]
008a6b64: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a6b6a: 50                       push eax
008a6b6b: 52                       push edx
008a6b6c: ff15e4104000             call dword ptr [0x4010e4]
008a6b72: 8b08                     mov ecx, dword ptr [eax]
008a6b74: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a6b7a: 52                       push edx
008a6b7b: 6a00                     push 0
008a6b7d: 50                       push eax
008a6b7e: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a6b84: ff5140                   call dword ptr [ecx + 0x40]
008a6b87: 85c0                     test eax, eax
008a6b89: dbe2                     fnclex 
008a6b8b: 7d15                     jge 0x8a6ba2
008a6b8d: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a6b93: 6a40                     push 0x40
008a6b95: 6868214500               push 0x452168
008a6b9a: 51                       push ecx
008a6b9b: 50                       push eax
008a6b9c: ff15a0104000             call dword ptr [0x4010a0]
008a6ba2: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a6ba8: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a6bae: 898530fdffff             mov dword ptr [ebp - 0x2d0], eax
008a6bb4: 6a03                     push 3
008a6bb6: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a6bbc: 52                       push edx
008a6bbd: 50                       push eax
008a6bbe: c78540fdffff00000000     mov dword ptr [ebp - 0x2c0], 0
008a6bc8: c78528fdffff09000000     mov dword ptr [ebp - 0x2d8], 9
008a6bd2: ff159c124000             call dword ptr [0x40129c]
008a6bd8: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a6bde: 51                       push ecx
008a6bdf: ff15c4114000             call dword ptr [0x4011c4]
008a6be5: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a6beb: 8d9588fcffff             lea edx, [ebp - 0x378]
008a6bf1: b994701801               mov ecx, 0x1187094
008a6bf6: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a6c00: ffd6                     call esi
008a6c02: 8d8d44fdffff             lea ecx, [ebp - 0x2bc]
008a6c08: ff15e8124000             call dword ptr [0x4012e8]
008a6c0e: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008a6c14: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a6c1a: 52                       push edx
008a6c1b: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a6c21: 50                       push eax
008a6c22: 51                       push ecx
008a6c23: 6a03                     push 3
008a6c25: ff1548104000             call dword ptr [0x401048]
008a6c2b: 83c410                   add esp, 0x10
008a6c2e: 8d9588fcffff             lea edx, [ebp - 0x378]
008a6c34: 6894701801               push 0x1187094
008a6c39: 52                       push edx
008a6c3a: c78590fcffff00000000     mov dword ptr [ebp - 0x370], 0
008a6c44: c78588fcffff02800000     mov dword ptr [ebp - 0x378], 0x8002
008a6c4e: ff1550114000             call dword ptr [0x401150]
008a6c54: 6685c0                   test ax, ax
008a6c57: 741d                     je 0x8a6c76
008a6c59: 8d9588fcffff             lea edx, [ebp - 0x378]
008a6c5f: b994701801               mov ecx, 0x1187094
008a6c64: c78590fcffff04000000     mov dword ptr [ebp - 0x370], 4
008a6c6e: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a6c74: ffd6                     call esi
008a6c76: ba94701801               mov edx, 0x1187094
008a6c7b: 8d8d44feffff             lea ecx, [ebp - 0x1bc]
008a6c81: ff158c124000             call dword ptr [0x40128c]
008a6c87: 8b4508                   mov eax, dword ptr [ebp + 8]
008a6c8a: 50                       push eax
008a6c8b: 8b08                     mov ecx, dword ptr [eax]
008a6c8d: ff9148030000             call dword ptr [ecx + 0x348]
008a6c93: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a6c99: 50                       push eax
008a6c9a: 52                       push edx
008a6c9b: ff15e4104000             call dword ptr [0x4010e4]
008a6ca1: 8b08                     mov ecx, dword ptr [eax]
008a6ca3: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a6ca9: 52                       push edx
008a6caa: 6a12                     push 0x12
008a6cac: 50                       push eax
008a6cad: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a6cb3: ff5140                   call dword ptr [ecx + 0x40]
008a6cb6: 85c0                     test eax, eax
008a6cb8: dbe2                     fnclex 
008a6cba: 7d15                     jge 0x8a6cd1
008a6cbc: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a6cc2: 6a40                     push 0x40
008a6cc4: 6868214500               push 0x452168
008a6cc9: 51                       push ecx
008a6cca: 50                       push eax
008a6ccb: ff15a0104000             call dword ptr [0x4010a0]
008a6cd1: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a6cd7: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a6cdd: 51                       push ecx
008a6cde: 50                       push eax
008a6cdf: 8b10                     mov edx, dword ptr [eax]
008a6ce1: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a6ce7: ff5250                   call dword ptr [edx + 0x50]
008a6cea: 85c0                     test eax, eax
008a6cec: dbe2                     fnclex 
008a6cee: 7d15                     jge 0x8a6d05
008a6cf0: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a6cf6: 6a50                     push 0x50
008a6cf8: 68f0074500               push 0x4507f0
008a6cfd: 52                       push edx
008a6cfe: 50                       push eax
008a6cff: ff15a0104000             call dword ptr [0x4010a0]
008a6d05: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a6d0b: 50                       push eax
008a6d0c: 68ec864500               push 0x4586ec
008a6d11: ff1544114000             call dword ptr [0x401144]
008a6d17: f7d8                     neg eax
008a6d19: 8b0d10841801             mov ecx, dword ptr [0x1188410]
008a6d1f: 1bc0                     sbb eax, eax
008a6d21: 40                       inc eax
008a6d22: f7d8                     neg eax
008a6d24: 662305a2741801           and ax, word ptr [0x11874a2]
008a6d2b: 23c1                     and eax, ecx
008a6d2d: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a6d33: 898504fcffff             mov dword ptr [ebp - 0x3fc], eax
008a6d39: ff15ec124000             call dword ptr [0x4012ec]
008a6d3f: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a6d45: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a6d4b: 51                       push ecx
008a6d4c: 52                       push edx
008a6d4d: 53                       push ebx
008a6d4e: ff1560104000             call dword ptr [0x401060]
008a6d54: 83c40c                   add esp, 0xc
008a6d57: 6683bd04fcffff00         cmp word ptr [ebp - 0x3fc], 0
008a6d5f: 0f8490070000             je 0x8a74f5
008a6d65: 8b4508                   mov eax, dword ptr [ebp + 8]
008a6d68: 50                       push eax
008a6d69: 8b08                     mov ecx, dword ptr [eax]
008a6d6b: ff9134030000             call dword ptr [ecx + 0x334]
008a6d71: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a6d77: 50                       push eax
008a6d78: 52                       push edx
008a6d79: ff15e4104000             call dword ptr [0x4010e4]
008a6d7f: 8b08                     mov ecx, dword ptr [eax]
008a6d81: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a6d87: 52                       push edx
008a6d88: 6a10                     push 0x10
008a6d8a: 50                       push eax
008a6d8b: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a6d91: ff5140                   call dword ptr [ecx + 0x40]
008a6d94: 85c0                     test eax, eax
008a6d96: dbe2                     fnclex 
008a6d98: 7d15                     jge 0x8a6daf
008a6d9a: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a6da0: 6a40                     push 0x40
008a6da2: 6868214500               push 0x452168
008a6da7: 51                       push ecx
008a6da8: 50                       push eax
008a6da9: ff15a0104000             call dword ptr [0x4010a0]
008a6daf: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a6db5: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a6dbb: 51                       push ecx
008a6dbc: 50                       push eax
008a6dbd: 8b10                     mov edx, dword ptr [eax]
008a6dbf: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a6dc5: ff92a0000000             call dword ptr [edx + 0xa0]
008a6dcb: 85c0                     test eax, eax
008a6dcd: dbe2                     fnclex 
008a6dcf: 7d18                     jge 0x8a6de9
008a6dd1: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a6dd7: 68a0000000               push 0xa0
008a6ddc: 68dc324500               push 0x4532dc
008a6de1: 52                       push edx
008a6de2: 50                       push eax
008a6de3: ff15a0104000             call dword ptr [0x4010a0]
008a6de9: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a6def: 50                       push eax
008a6df0: ff1514124000             call dword ptr [0x401214]
008a6df6: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a6dfc: 8d9588fcffff             lea edx, [ebp - 0x378]
008a6e02: 8d8d24feffff             lea ecx, [ebp - 0x1dc]
008a6e08: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a6e12: ffd6                     call esi
008a6e14: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a6e1a: ff15ec124000             call dword ptr [0x4012ec]
008a6e20: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a6e26: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a6e2c: 51                       push ecx
008a6e2d: 52                       push edx
008a6e2e: 53                       push ebx
008a6e2f: ff1560104000             call dword ptr [0x401060]
008a6e35: 8b4508                   mov eax, dword ptr [ebp + 8]
008a6e38: 83c40c                   add esp, 0xc
008a6e3b: 8b08                     mov ecx, dword ptr [eax]
008a6e3d: 50                       push eax
008a6e3e: ff9134030000             call dword ptr [ecx + 0x334]
008a6e44: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a6e4a: 50                       push eax
008a6e4b: 52                       push edx
008a6e4c: ff15e4104000             call dword ptr [0x4010e4]
008a6e52: 8b08                     mov ecx, dword ptr [eax]
008a6e54: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a6e5a: 52                       push edx
008a6e5b: 6a11                     push 0x11
008a6e5d: 50                       push eax
008a6e5e: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a6e64: ff5140                   call dword ptr [ecx + 0x40]
008a6e67: 85c0                     test eax, eax
008a6e69: dbe2                     fnclex 
008a6e6b: 7d15                     jge 0x8a6e82
008a6e6d: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a6e73: 6a40                     push 0x40
008a6e75: 6868214500               push 0x452168
008a6e7a: 51                       push ecx
008a6e7b: 50                       push eax
008a6e7c: ff15a0104000             call dword ptr [0x4010a0]
008a6e82: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a6e88: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a6e8e: 51                       push ecx
008a6e8f: 50                       push eax
008a6e90: 8b10                     mov edx, dword ptr [eax]
008a6e92: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a6e98: ff92a0000000             call dword ptr [edx + 0xa0]
008a6e9e: 85c0                     test eax, eax
008a6ea0: dbe2                     fnclex 
008a6ea2: 7d18                     jge 0x8a6ebc
008a6ea4: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a6eaa: 68a0000000               push 0xa0
008a6eaf: 68dc324500               push 0x4532dc
008a6eb4: 52                       push edx
008a6eb5: 50                       push eax
008a6eb6: ff15a0104000             call dword ptr [0x4010a0]
008a6ebc: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a6ec2: 50                       push eax
008a6ec3: ff1514124000             call dword ptr [0x401214]
008a6ec9: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a6ecf: 8d9588fcffff             lea edx, [ebp - 0x378]
008a6ed5: 8d8de0fdffff             lea ecx, [ebp - 0x220]
008a6edb: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a6ee5: ffd6                     call esi
008a6ee7: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a6eed: ff15ec124000             call dword ptr [0x4012ec]
008a6ef3: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a6ef9: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a6eff: 51                       push ecx
008a6f00: 52                       push edx
008a6f01: 53                       push ebx
008a6f02: ff1560104000             call dword ptr [0x401060]
008a6f08: 8b4508                   mov eax, dword ptr [ebp + 8]
008a6f0b: 83c40c                   add esp, 0xc
008a6f0e: 8b08                     mov ecx, dword ptr [eax]
008a6f10: 50                       push eax
008a6f11: ff9134030000             call dword ptr [ecx + 0x334]
008a6f17: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a6f1d: 50                       push eax
008a6f1e: 52                       push edx
008a6f1f: ff15e4104000             call dword ptr [0x4010e4]
008a6f25: 8b08                     mov ecx, dword ptr [eax]
008a6f27: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a6f2d: 52                       push edx
008a6f2e: 6a12                     push 0x12
008a6f30: 50                       push eax
008a6f31: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a6f37: ff5140                   call dword ptr [ecx + 0x40]
008a6f3a: 85c0                     test eax, eax
008a6f3c: dbe2                     fnclex 
008a6f3e: 7d15                     jge 0x8a6f55
008a6f40: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a6f46: 6a40                     push 0x40
008a6f48: 6868214500               push 0x452168
008a6f4d: 51                       push ecx
008a6f4e: 50                       push eax
008a6f4f: ff15a0104000             call dword ptr [0x4010a0]
008a6f55: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a6f5b: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a6f61: 51                       push ecx
008a6f62: 50                       push eax
008a6f63: 8b10                     mov edx, dword ptr [eax]
008a6f65: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a6f6b: ff92a0000000             call dword ptr [edx + 0xa0]
008a6f71: 85c0                     test eax, eax
008a6f73: dbe2                     fnclex 
008a6f75: 7d18                     jge 0x8a6f8f
008a6f77: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a6f7d: 68a0000000               push 0xa0
008a6f82: 68dc324500               push 0x4532dc
008a6f87: 52                       push edx
008a6f88: 50                       push eax
008a6f89: ff15a0104000             call dword ptr [0x4010a0]
008a6f8f: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a6f95: 50                       push eax
008a6f96: ff1514124000             call dword ptr [0x401214]
008a6f9c: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a6fa2: 8d9588fcffff             lea edx, [ebp - 0x378]
008a6fa8: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
008a6fae: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a6fb8: ffd6                     call esi
008a6fba: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a6fc0: ff15ec124000             call dword ptr [0x4012ec]
008a6fc6: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a6fcc: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a6fd2: 51                       push ecx
008a6fd3: 52                       push edx
008a6fd4: 53                       push ebx
008a6fd5: ff1560104000             call dword ptr [0x401060]
008a6fdb: 83c40c                   add esp, 0xc
008a6fde: 8d855cffffff             lea eax, [ebp - 0xa4]
008a6fe4: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a6fea: c78590fcffff40060000     mov dword ptr [ebp - 0x370], 0x640
008a6ff4: 50                       push eax
008a6ff5: 51                       push ecx
008a6ff6: c78588fcffff02800000     mov dword ptr [ebp - 0x378], 0x8002
008a7000: ff1500104000             call dword ptr [0x401000]
008a7006: 6685c0                   test ax, ax
008a7009: 7407                     je 0x8a7012
008a700b: b8d0070000               mov eax, 0x7d0
008a7010: eb3c                     jmp 0x8a704e
008a7012: 8d9588fcffff             lea edx, [ebp - 0x378]
008a7018: 8d855cffffff             lea eax, [ebp - 0xa4]
008a701e: 52                       push edx
008a701f: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a7025: 50                       push eax
008a7026: 51                       push ecx
008a7027: c78590fcffff00000000     mov dword ptr [ebp - 0x370], 0
008a7031: c78594fcffff0000f43f     mov dword ptr [ebp - 0x36c], 0x3ff40000
008a703b: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a7045: ffd7                     call edi
008a7047: 50                       push eax
008a7048: ff1560124000             call dword ptr [0x401260]
008a704e: 83f864                   cmp eax, 0x64
008a7051: a3d8721801               mov dword ptr [0x11872d8], eax
008a7056: 7d0a                     jge 0x8a7062
008a7058: b864000000               mov eax, 0x64
008a705d: a3d8721801               mov dword ptr [0x11872d8], eax
008a7062: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008a7068: 8d955cffffff             lea edx, [ebp - 0xa4]
008a706e: 8d8588fcffff             lea eax, [ebp - 0x378]
008a7074: 52                       push edx
008a7075: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a707b: 50                       push eax
008a707c: 51                       push ecx
008a707d: c78588fcffff03000000     mov dword ptr [ebp - 0x378], 3
008a7087: ff15c0114000             call dword ptr [0x4011c0]
008a708d: 8bd0                     mov edx, eax
008a708f: 8d8d00feffff             lea ecx, [ebp - 0x200]
008a7095: ffd6                     call esi
008a7097: 8b15d8721801             mov edx, dword ptr [0x11872d8]
008a709d: 6a00                     push 0
008a709f: 52                       push edx
008a70a0: 6a01                     push 1
008a70a2: 6a0c                     push 0xc
008a70a4: 6868831801               push 0x1188368
008a70a9: 6a10                     push 0x10
008a70ab: 6880080000               push 0x880
008a70b0: ff1584114000             call dword ptr [0x401184]
008a70b6: a1d8721801               mov eax, dword ptr [0x11872d8]
008a70bb: 6a00                     push 0
008a70bd: 50                       push eax
008a70be: 6a01                     push 1
008a70c0: 6a0c                     push 0xc
008a70c2: 686c831801               push 0x118836c
008a70c7: 6a10                     push 0x10
008a70c9: 6880080000               push 0x880
008a70ce: ff1584114000             call dword ptr [0x401184]
008a70d4: 83c438                   add esp, 0x38
008a70d7: 8d8de0fdffff             lea ecx, [ebp - 0x220]
008a70dd: 8d9524feffff             lea edx, [ebp - 0x1dc]
008a70e3: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a70e9: 51                       push ecx
008a70ea: 52                       push edx
008a70eb: 50                       push eax
008a70ec: ff15c0114000             call dword ptr [0x4011c0]
008a70f2: 50                       push eax
008a70f3: ff154c124000             call dword ptr [0x40124c]
008a70f9: d9fa                     fsqrt 
008a70fb: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a7101: 8d955cffffff             lea edx, [ebp - 0xa4]
008a7107: 51                       push ecx
008a7108: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a710e: 52                       push edx
008a710f: 50                       push eax
008a7110: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a711a: d9ed                     fldln2 
008a711c: d9c9                     fxch st(1)
008a711e: d9f1                     fyl2x 
008a7120: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a7126: ff15c0114000             call dword ptr [0x4011c0]
008a712c: 8bd0                     mov edx, eax
008a712e: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
008a7134: ffd6                     call esi
008a7136: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a713c: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a7142: 51                       push ecx
008a7143: 6894701801               push 0x1187094
008a7148: 52                       push edx
008a7149: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a714f: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a7155: ff15c0114000             call dword ptr [0x4011c0]
008a715b: 50                       push eax
008a715c: 8d8524feffff             lea eax, [ebp - 0x1dc]
008a7162: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a7168: 50                       push eax
008a7169: 51                       push ecx
008a716a: ffd7                     call edi
008a716c: 8bd0                     mov edx, eax
008a716e: a168831801               mov eax, dword ptr [0x1188368]
008a7173: 8b4814                   mov ecx, dword ptr [eax + 0x14]
008a7176: c1e104                   shl ecx, 4
008a7179: 898d78fbffff             mov dword ptr [ebp - 0x488], ecx
008a717f: 8b480c                   mov ecx, dword ptr [eax + 0xc]
008a7182: 8b8578fbffff             mov eax, dword ptr [ebp - 0x488]
008a7188: 2bc8                     sub ecx, eax
008a718a: ffd6                     call esi
008a718c: 8b0d60771801             mov ecx, dword ptr [0x1187760]
008a7192: 8b1564771801             mov edx, dword ptr [0x1187764]
008a7198: a168831801               mov eax, dword ptr [0x1188368]
008a719d: 898d90fcffff             mov dword ptr [ebp - 0x370], ecx
008a71a3: 899594fcffff             mov dword ptr [ebp - 0x36c], edx
008a71a9: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a71b3: 8b4814                   mov ecx, dword ptr [eax + 0x14]
008a71b6: 8b500c                   mov edx, dword ptr [eax + 0xc]
008a71b9: c1e104                   shl ecx, 4
008a71bc: 2bd1                     sub edx, ecx
008a71be: 8d8588fcffff             lea eax, [ebp - 0x378]
008a71c4: 52                       push edx
008a71c5: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a71cb: 50                       push eax
008a71cc: 51                       push ecx
008a71cd: ff15c0114000             call dword ptr [0x4011c0]
008a71d3: 50                       push eax
008a71d4: ff154c124000             call dword ptr [0x40124c]
008a71da: d9fa                     fsqrt 
008a71dc: 8d9578fcffff             lea edx, [ebp - 0x388]
008a71e2: 8d8d60fdffff             lea ecx, [ebp - 0x2a0]
008a71e8: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a71f2: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a71f8: ffd6                     call esi
008a71fa: 8d9560fdffff             lea edx, [ebp - 0x2a0]
008a7200: 8d4ddc                   lea ecx, [ebp - 0x24]
008a7203: ff158c124000             call dword ptr [0x40128c]
008a7209: 8d9588fcffff             lea edx, [ebp - 0x378]
008a720f: 8d8d90fdffff             lea ecx, [ebp - 0x270]
008a7215: c78590fcffff00000000     mov dword ptr [ebp - 0x370], 0
008a721f: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a7225: ffd6                     call esi
008a7227: 8b15d8721801             mov edx, dword ptr [0x11872d8]
008a722d: c78528ffffff01000000     mov dword ptr [ebp - 0xd8], 1
008a7237: 8995e8fbffff             mov dword ptr [ebp - 0x418], edx
008a723d: 8b85e8fbffff             mov eax, dword ptr [ebp - 0x418]
008a7243: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a7249: 3bc8                     cmp ecx, eax
008a724b: 0f8fa4020000             jg 0x8a74f5
008a7251: 8d9588fcffff             lea edx, [ebp - 0x378]
008a7257: 898d90fcffff             mov dword ptr [ebp - 0x370], ecx
008a725d: 8d8500feffff             lea eax, [ebp - 0x200]
008a7263: 52                       push edx
008a7264: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a726a: 50                       push eax
008a726b: 51                       push ecx
008a726c: c78588fcffff03000000     mov dword ptr [ebp - 0x378], 3
008a7276: ffd7                     call edi
008a7278: 8bd0                     mov edx, eax
008a727a: 8d8da4feffff             lea ecx, [ebp - 0x15c]
008a7280: ffd6                     call esi
008a7282: 8d953cffffff             lea edx, [ebp - 0xc4]
008a7288: 8d85a4feffff             lea eax, [ebp - 0x15c]
008a728e: 52                       push edx
008a728f: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a7295: 50                       push eax
008a7296: 51                       push ecx
008a7297: ffd7                     call edi
008a7299: 50                       push eax
008a729a: ff154c124000             call dword ptr [0x40124c]
008a72a0: d9ea                     fldl2e 
008a72a2: 8d9560fdffff             lea edx, [ebp - 0x2a0]
008a72a8: 8d8588fcffff             lea eax, [ebp - 0x378]
008a72ae: 52                       push edx
008a72af: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a72b5: 50                       push eax
008a72b6: 51                       push ecx
008a72b7: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a72c1: dec9                     fmulp st(1)
008a72c3: d9c0                     fld st(0)
008a72c5: d9fc                     frndint 
008a72c7: d9c9                     fxch st(1)
008a72c9: d8e1                     fsub st(1)
008a72cb: d9f0                     f2xm1 
008a72cd: d9e8                     fld1 
008a72cf: dec1                     faddp st(1)
008a72d1: d9fd                     fscale 
008a72d3: ddd9                     fstp st(1)
008a72d5: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a72db: ffd7                     call edi
008a72dd: 8bd0                     mov edx, eax
008a72df: 8d4d8c                   lea ecx, [ebp - 0x74]
008a72e2: ffd6                     call esi
008a72e4: 8d9500feffff             lea edx, [ebp - 0x200]
008a72ea: 8d8588fcffff             lea eax, [ebp - 0x378]
008a72f0: 52                       push edx
008a72f1: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a72f7: 50                       push eax
008a72f8: 51                       push ecx
008a72f9: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a72ff: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a7305: 899d80fcffff             mov dword ptr [ebp - 0x380], ebx
008a730b: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008a7311: ff15d0104000             call dword ptr [0x4010d0]
008a7317: 50                       push eax
008a7318: 8d558c                   lea edx, [ebp - 0x74]
008a731b: 8d45dc                   lea eax, [ebp - 0x24]
008a731e: 52                       push edx
008a731f: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a7325: 50                       push eax
008a7326: 51                       push ecx
008a7327: ff1504104000             call dword ptr [0x401004]
008a732d: 50                       push eax
008a732e: 8d9578fcffff             lea edx, [ebp - 0x388]
008a7334: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a733a: 52                       push edx
008a733b: 50                       push eax
008a733c: ff15d0104000             call dword ptr [0x4010d0]
008a7342: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008a7348: 50                       push eax
008a7349: 51                       push ecx
008a734a: ff1570124000             call dword ptr [0x401270]
008a7350: 50                       push eax
008a7351: ff154c124000             call dword ptr [0x40124c]
008a7357: d9fa                     fsqrt 
008a7359: 8d9590fdffff             lea edx, [ebp - 0x270]
008a735f: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008a7369: 52                       push edx
008a736a: 8d8568fcffff             lea eax, [ebp - 0x398]
008a7370: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008a7376: 8d8de8fcffff             lea ecx, [ebp - 0x318]
008a737c: 50                       push eax
008a737d: 51                       push ecx
008a737e: ff1570124000             call dword ptr [0x401270]
008a7384: 50                       push eax
008a7385: 8d9500feffff             lea edx, [ebp - 0x200]
008a738b: 8d85d8fcffff             lea eax, [ebp - 0x328]
008a7391: 52                       push edx
008a7392: 50                       push eax
008a7393: ff1504104000             call dword ptr [0x401004]
008a7399: 8bd0                     mov edx, eax
008a739b: 8d8d50fdffff             lea ecx, [ebp - 0x2b0]
008a73a1: ffd6                     call esi
008a73a3: 8d8de8fcffff             lea ecx, [ebp - 0x318]
008a73a9: 8d95f8fcffff             lea edx, [ebp - 0x308]
008a73af: 51                       push ecx
008a73b0: 52                       push edx
008a73b1: 53                       push ebx
008a73b2: ff1548104000             call dword ptr [0x401048]
008a73b8: a160771801               mov eax, dword ptr [0x1187760]
008a73bd: 8b0d64771801             mov ecx, dword ptr [0x1187764]
008a73c3: 83c40c                   add esp, 0xc
008a73c6: 898570fcffff             mov dword ptr [ebp - 0x390], eax
008a73cc: 8d9568fcffff             lea edx, [ebp - 0x398]
008a73d2: 898d74fcffff             mov dword ptr [ebp - 0x38c], ecx
008a73d8: 8d458c                   lea eax, [ebp - 0x74]
008a73db: 52                       push edx
008a73dc: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a73e2: 50                       push eax
008a73e3: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a73e9: 51                       push ecx
008a73ea: 52                       push edx
008a73eb: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008a73f5: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a73fb: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a7401: 899d80fcffff             mov dword ptr [ebp - 0x380], ebx
008a7407: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008a740d: ff15d0104000             call dword ptr [0x4010d0]
008a7413: 50                       push eax
008a7414: 8d8550fdffff             lea eax, [ebp - 0x2b0]
008a741a: 8d8d78fcffff             lea ecx, [ebp - 0x388]
008a7420: 50                       push eax
008a7421: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008a7427: 51                       push ecx
008a7428: 52                       push edx
008a7429: ff15d0104000             call dword ptr [0x4010d0]
008a742f: 50                       push eax
008a7430: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a7436: 50                       push eax
008a7437: ff1570124000             call dword ptr [0x401270]
008a743d: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008a7443: 50                       push eax
008a7444: 51                       push ecx
008a7445: ffd7                     call edi
008a7447: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a744d: 8bd0                     mov edx, eax
008a744f: a168831801               mov eax, dword ptr [0x1188368]
008a7454: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008a7457: c1e104                   shl ecx, 4
008a745a: 03480c                   add ecx, dword ptr [eax + 0xc]
008a745d: ffd6                     call esi
008a745f: 8d8d08fdffff             lea ecx, [ebp - 0x2f8]
008a7465: ff1524104000             call dword ptr [0x401024]
008a746b: 8d9500feffff             lea edx, [ebp - 0x200]
008a7471: 8d8550fdffff             lea eax, [ebp - 0x2b0]
008a7477: 52                       push edx
008a7478: 8d8d90fdffff             lea ecx, [ebp - 0x270]
008a747e: 50                       push eax
008a747f: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a7485: 51                       push ecx
008a7486: 52                       push edx
008a7487: ff1504104000             call dword ptr [0x401004]
008a748d: 50                       push eax
008a748e: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a7494: 50                       push eax
008a7495: ff1570124000             call dword ptr [0x401270]
008a749b: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a74a1: 8bd0                     mov edx, eax
008a74a3: a16c831801               mov eax, dword ptr [0x118836c]
008a74a8: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008a74ab: c1e104                   shl ecx, 4
008a74ae: 03480c                   add ecx, dword ptr [eax + 0xc]
008a74b1: ffd6                     call esi
008a74b3: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a74b9: ff1524104000             call dword ptr [0x401024]
008a74bf: 8d558c                   lea edx, [ebp - 0x74]
008a74c2: 8d4ddc                   lea ecx, [ebp - 0x24]
008a74c5: ff158c124000             call dword ptr [0x40128c]
008a74cb: 8d9550fdffff             lea edx, [ebp - 0x2b0]
008a74d1: 8d8d90fdffff             lea ecx, [ebp - 0x270]
008a74d7: ff158c124000             call dword ptr [0x40128c]
008a74dd: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a74e3: b801000000               mov eax, 1
008a74e8: 03c8                     add ecx, eax
008a74ea: 898d28ffffff             mov dword ptr [ebp - 0xd8], ecx
008a74f0: e948fdffff               jmp 0x8a723d
008a74f5: 8b4508                   mov eax, dword ptr [ebp + 8]
008a74f8: 50                       push eax
008a74f9: 8b08                     mov ecx, dword ptr [eax]
008a74fb: ff9148030000             call dword ptr [ecx + 0x348]
008a7501: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a7507: 50                       push eax
008a7508: 52                       push edx
008a7509: ff15e4104000             call dword ptr [0x4010e4]
008a750f: 8b08                     mov ecx, dword ptr [eax]
008a7511: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a7517: 52                       push edx
008a7518: 6a06                     push 6
008a751a: 50                       push eax
008a751b: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a7521: ff5140                   call dword ptr [ecx + 0x40]
008a7524: 85c0                     test eax, eax
008a7526: dbe2                     fnclex 
008a7528: 7d15                     jge 0x8a753f
008a752a: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a7530: 6a40                     push 0x40
008a7532: 6868214500               push 0x452168
008a7537: 51                       push ecx
008a7538: 50                       push eax
008a7539: ff15a0104000             call dword ptr [0x4010a0]
008a753f: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a7545: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a754b: 51                       push ecx
008a754c: 50                       push eax
008a754d: 8b10                     mov edx, dword ptr [eax]
008a754f: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a7555: ff5250                   call dword ptr [edx + 0x50]
008a7558: 85c0                     test eax, eax
008a755a: dbe2                     fnclex 
008a755c: 7d15                     jge 0x8a7573
008a755e: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a7564: 6a50                     push 0x50
008a7566: 68f0074500               push 0x4507f0
008a756b: 52                       push edx
008a756c: 50                       push eax
008a756d: ff15a0104000             call dword ptr [0x4010a0]
008a7573: 8b4508                   mov eax, dword ptr [ebp + 8]
008a7576: 50                       push eax
008a7577: 8b08                     mov ecx, dword ptr [eax]
008a7579: ff9148030000             call dword ptr [ecx + 0x348]
008a757f: 8d953cfdffff             lea edx, [ebp - 0x2c4]
008a7585: 50                       push eax
008a7586: 52                       push edx
008a7587: ff15e4104000             call dword ptr [0x4010e4]
008a758d: 8b08                     mov ecx, dword ptr [eax]
008a758f: 8d9538fdffff             lea edx, [ebp - 0x2c8]
008a7595: 52                       push edx
008a7596: 6a06                     push 6
008a7598: 50                       push eax
008a7599: 898504fcffff             mov dword ptr [ebp - 0x3fc], eax
008a759f: ff5140                   call dword ptr [ecx + 0x40]
008a75a2: 85c0                     test eax, eax
008a75a4: dbe2                     fnclex 
008a75a6: 7d15                     jge 0x8a75bd
008a75a8: 8b8d04fcffff             mov ecx, dword ptr [ebp - 0x3fc]
008a75ae: 6a40                     push 0x40
008a75b0: 6868214500               push 0x452168
008a75b5: 51                       push ecx
008a75b6: 50                       push eax
008a75b7: ff15a0104000             call dword ptr [0x4010a0]
008a75bd: 8b8538fdffff             mov eax, dword ptr [ebp - 0x2c8]
008a75c3: 8d8d48fdffff             lea ecx, [ebp - 0x2b8]
008a75c9: 51                       push ecx
008a75ca: 50                       push eax
008a75cb: 8b10                     mov edx, dword ptr [eax]
008a75cd: 8985fcfbffff             mov dword ptr [ebp - 0x404], eax
008a75d3: ff5250                   call dword ptr [edx + 0x50]
008a75d6: 85c0                     test eax, eax
008a75d8: dbe2                     fnclex 
008a75da: 7d15                     jge 0x8a75f1
008a75dc: 8b95fcfbffff             mov edx, dword ptr [ebp - 0x404]
008a75e2: 6a50                     push 0x50
008a75e4: 68f0074500               push 0x4507f0
008a75e9: 52                       push edx
008a75ea: 50                       push eax
008a75eb: ff15a0104000             call dword ptr [0x4010a0]
008a75f1: 8b8548fdffff             mov eax, dword ptr [ebp - 0x2b8]
008a75f7: 50                       push eax
008a75f8: 68f8864500               push 0x4586f8
008a75fd: ff1544114000             call dword ptr [0x401144]
008a7603: 8b8d4cfdffff             mov ecx, dword ptr [ebp - 0x2b4]
008a7609: f7d8                     neg eax
008a760b: 1bc0                     sbb eax, eax
008a760d: 51                       push ecx
008a760e: 40                       inc eax
008a760f: 68ec864500               push 0x4586ec
008a7614: f7d8                     neg eax
008a7616: 66898574fbffff           mov word ptr [ebp - 0x48c], ax
008a761d: ff1544114000             call dword ptr [0x401144]
008a7623: 8bd0                     mov edx, eax
008a7625: 668b8574fbffff           mov ax, word ptr [ebp - 0x48c]
008a762c: 8b0da0741801             mov ecx, dword ptr [0x11874a0]
008a7632: f7da                     neg edx
008a7634: 1bd2                     sbb edx, edx
008a7636: 42                       inc edx
008a7637: f7da                     neg edx
008a7639: 0bc2                     or eax, edx
008a763b: 8d9548fdffff             lea edx, [ebp - 0x2b8]
008a7641: f7d1                     not ecx
008a7643: 23c1                     and eax, ecx
008a7645: 52                       push edx
008a7646: 8985f4fbffff             mov dword ptr [ebp - 0x40c], eax
008a764c: 8d854cfdffff             lea eax, [ebp - 0x2b4]
008a7652: 50                       push eax
008a7653: 53                       push ebx
008a7654: ff1538124000             call dword ptr [0x401238]
008a765a: 8d8d38fdffff             lea ecx, [ebp - 0x2c8]
008a7660: 8d953cfdffff             lea edx, [ebp - 0x2c4]
008a7666: 51                       push ecx
008a7667: 8d8540fdffff             lea eax, [ebp - 0x2c0]
008a766d: 52                       push edx
008a766e: 8d8d44fdffff             lea ecx, [ebp - 0x2bc]
008a7674: 50                       push eax
008a7675: 51                       push ecx
008a7676: 6a04                     push 4
008a7678: ff1560104000             call dword ptr [0x401060]
008a767e: 83c420                   add esp, 0x20
008a7681: 6683bdf4fbffff00         cmp word ptr [ebp - 0x40c], 0
008a7689: 0f854e3e0000             jne 0x8ab4dd
008a768f: 8d9588fcffff             lea edx, [ebp - 0x378]
008a7695: 6850771801               push 0x1187750
008a769a: 52                       push edx
008a769b: c78590fcffff00000000     mov dword ptr [ebp - 0x370], 0
008a76a5: c78594fcffff0000e03f     mov dword ptr [ebp - 0x36c], 0x3fe00000
008a76af: c78588fcffff05800000     mov dword ptr [ebp - 0x378], 0x8005
008a76b9: ff1500104000             call dword ptr [0x401000]
008a76bf: 6685c0                   test ax, ax
008a76c2: 7576                     jne 0x8a773a
008a76c4: 8d8588fcffff             lea eax, [ebp - 0x378]
008a76ca: 68f0741801               push 0x11874f0
008a76cf: 50                       push eax
008a76d0: c78590fcffff40060000     mov dword ptr [ebp - 0x370], 0x640
008a76da: c78588fcffff02800000     mov dword ptr [ebp - 0x378], 0x8002
008a76e4: ff1500104000             call dword ptr [0x401000]
008a76ea: 6685c0                   test ax, ax
008a76ed: 7407                     je 0x8a76f6
008a76ef: b8d0070000               mov eax, 0x7d0
008a76f4: eb3a                     jmp 0x8a7730
008a76f6: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a76fc: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a7702: 51                       push ecx
008a7703: 68f0741801               push 0x11874f0
008a7708: 52                       push edx
008a7709: c78590fcffff00000000     mov dword ptr [ebp - 0x370], 0
008a7713: c78594fcffff0000f43f     mov dword ptr [ebp - 0x36c], 0x3ff40000
008a771d: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a7727: ffd7                     call edi
008a7729: 50                       push eax
008a772a: ff1560124000             call dword ptr [0x401260]
008a7730: 83f864                   cmp eax, 0x64
008a7733: a3d0721801               mov dword ptr [0x11872d0], eax
008a7738: 7d0a                     jge 0x8a7744
008a773a: c705d072180164000000     mov dword ptr [0x11872d0], 0x64
008a7744: 8b4508                   mov eax, dword ptr [ebp + 8]
008a7747: 50                       push eax
008a7748: 8b08                     mov ecx, dword ptr [eax]
008a774a: ff9148030000             call dword ptr [ecx + 0x348]
008a7750: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a7756: 50                       push eax
008a7757: 52                       push edx
008a7758: ff15e4104000             call dword ptr [0x4010e4]
008a775e: 8b08                     mov ecx, dword ptr [eax]
008a7760: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a7766: 52                       push edx
008a7767: 6a06                     push 6
008a7769: 50                       push eax
008a776a: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a7770: ff5140                   call dword ptr [ecx + 0x40]
008a7773: 85c0                     test eax, eax
008a7775: dbe2                     fnclex 
008a7777: 7d15                     jge 0x8a778e
008a7779: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a777f: 6a40                     push 0x40
008a7781: 6868214500               push 0x452168
008a7786: 51                       push ecx
008a7787: 50                       push eax
008a7788: ff15a0104000             call dword ptr [0x4010a0]
008a778e: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a7794: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a779a: 51                       push ecx
008a779b: 50                       push eax
008a779c: 8b10                     mov edx, dword ptr [eax]
008a779e: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a77a4: ff5250                   call dword ptr [edx + 0x50]
008a77a7: 85c0                     test eax, eax
008a77a9: dbe2                     fnclex 
008a77ab: 7d15                     jge 0x8a77c2
008a77ad: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a77b3: 6a50                     push 0x50
008a77b5: 68f0074500               push 0x4507f0
008a77ba: 52                       push edx
008a77bb: 50                       push eax
008a77bc: ff15a0104000             call dword ptr [0x4010a0]
008a77c2: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a77c8: 50                       push eax
008a77c9: 687c854500               push 0x45857c
008a77ce: ff1544114000             call dword ptr [0x401144]
008a77d4: f7d8                     neg eax
008a77d6: 1bc0                     sbb eax, eax
008a77d8: c78568fcffff0b000000     mov dword ptr [ebp - 0x398], 0xb
008a77e2: 40                       inc eax
008a77e3: f7d8                     neg eax
008a77e5: 66898570fcffff           mov word ptr [ebp - 0x390], ax
008a77ec: 8b4508                   mov eax, dword ptr [ebp + 8]
008a77ef: 50                       push eax
008a77f0: 8b08                     mov ecx, dword ptr [eax]
008a77f2: ff9134030000             call dword ptr [ecx + 0x334]
008a77f8: 8d953cfdffff             lea edx, [ebp - 0x2c4]
008a77fe: 50                       push eax
008a77ff: 52                       push edx
008a7800: ff15e4104000             call dword ptr [0x4010e4]
008a7806: 8b08                     mov ecx, dword ptr [eax]
008a7808: 8d9538fdffff             lea edx, [ebp - 0x2c8]
008a780e: 52                       push edx
008a780f: 6a07                     push 7
008a7811: 50                       push eax
008a7812: 898504fcffff             mov dword ptr [ebp - 0x3fc], eax
008a7818: ff5140                   call dword ptr [ecx + 0x40]
008a781b: 85c0                     test eax, eax
008a781d: dbe2                     fnclex 
008a781f: 7d15                     jge 0x8a7836
008a7821: 8b8d04fcffff             mov ecx, dword ptr [ebp - 0x3fc]
008a7827: 6a40                     push 0x40
008a7829: 6868214500               push 0x452168
008a782e: 51                       push ecx
008a782f: 50                       push eax
008a7830: ff15a0104000             call dword ptr [0x4010a0]
008a7836: 8b8538fdffff             mov eax, dword ptr [ebp - 0x2c8]
008a783c: 8d8d48fdffff             lea ecx, [ebp - 0x2b8]
008a7842: 51                       push ecx
008a7843: 50                       push eax
008a7844: 8b10                     mov edx, dword ptr [eax]
008a7846: 8985fcfbffff             mov dword ptr [ebp - 0x404], eax
008a784c: ff92a0000000             call dword ptr [edx + 0xa0]
008a7852: 85c0                     test eax, eax
008a7854: dbe2                     fnclex 
008a7856: 7d18                     jge 0x8a7870
008a7858: 8b95fcfbffff             mov edx, dword ptr [ebp - 0x404]
008a785e: 68a0000000               push 0xa0
008a7863: 68dc324500               push 0x4532dc
008a7868: 52                       push edx
008a7869: 50                       push eax
008a786a: ff15a0104000             call dword ptr [0x4010a0]
008a7870: 8b8548fdffff             mov eax, dword ptr [ebp - 0x2b8]
008a7876: 50                       push eax
008a7877: ff1514124000             call dword ptr [0x401214]
008a787d: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a7883: 8d8d68fcffff             lea ecx, [ebp - 0x398]
008a7889: 8d9588fcffff             lea edx, [ebp - 0x378]
008a788f: 51                       push ecx
008a7890: 68f0741801               push 0x11874f0
008a7895: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a789b: 52                       push edx
008a789c: 50                       push eax
008a789d: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a78a7: c78580fcffff04000000     mov dword ptr [ebp - 0x380], 4
008a78b1: c78578fcffff02800000     mov dword ptr [ebp - 0x388], 0x8002
008a78bb: ffd7                     call edi
008a78bd: 50                       push eax
008a78be: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a78c4: 6824701801               push 0x1187024
008a78c9: 51                       push ecx
008a78ca: ff15c0114000             call dword ptr [0x4011c0]
008a78d0: 50                       push eax
008a78d1: 8d9578fcffff             lea edx, [ebp - 0x388]
008a78d7: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a78dd: 52                       push edx
008a78de: 50                       push eax
008a78df: ff151c114000             call dword ptr [0x40111c]
008a78e5: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008a78eb: 50                       push eax
008a78ec: 51                       push ecx
008a78ed: ff1598114000             call dword ptr [0x401198]
008a78f3: 50                       push eax
008a78f4: ff1508114000             call dword ptr [0x401108]
008a78fa: 8985f4fbffff             mov dword ptr [ebp - 0x40c], eax
008a7900: 8d9548fdffff             lea edx, [ebp - 0x2b8]
008a7906: 8d854cfdffff             lea eax, [ebp - 0x2b4]
008a790c: 52                       push edx
008a790d: 50                       push eax
008a790e: 53                       push ebx
008a790f: ff1538124000             call dword ptr [0x401238]
008a7915: 8d8d38fdffff             lea ecx, [ebp - 0x2c8]
008a791b: 8d953cfdffff             lea edx, [ebp - 0x2c4]
008a7921: 51                       push ecx
008a7922: 8d8540fdffff             lea eax, [ebp - 0x2c0]
008a7928: 52                       push edx
008a7929: 8d8d44fdffff             lea ecx, [ebp - 0x2bc]
008a792f: 50                       push eax
008a7930: 51                       push ecx
008a7931: 6a04                     push 4
008a7933: ff1560104000             call dword ptr [0x401060]
008a7939: 83c420                   add esp, 0x20
008a793c: 8d8d68fcffff             lea ecx, [ebp - 0x398]
008a7942: ff1524104000             call dword ptr [0x401024]
008a7948: 6683bdf4fbffff00         cmp word ptr [ebp - 0x40c], 0
008a7950: 0f8481000000             je 0x8a79d7
008a7956: 8d9588fcffff             lea edx, [ebp - 0x378]
008a795c: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a7962: 52                       push edx
008a7963: 68f0741801               push 0x11874f0
008a7968: 50                       push eax
008a7969: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a796f: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a7975: c78580fcffffd0070000     mov dword ptr [ebp - 0x380], 0x7d0
008a797f: c78578fcffff02800000     mov dword ptr [ebp - 0x388], 0x8002
008a7989: ffd7                     call edi
008a798b: 8d8d78fcffff             lea ecx, [ebp - 0x388]
008a7991: 50                       push eax
008a7992: 51                       push ecx
008a7993: ff1500104000             call dword ptr [0x401000]
008a7999: 6685c0                   test ax, ax
008a799c: 740c                     je 0x8a79aa
008a799e: c705d0721801d0070000     mov dword ptr [0x11872d0], 0x7d0
008a79a8: eb2d                     jmp 0x8a79d7
008a79aa: 8d9588fcffff             lea edx, [ebp - 0x378]
008a79b0: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a79b6: 52                       push edx
008a79b7: 68f0741801               push 0x11874f0
008a79bc: 50                       push eax
008a79bd: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a79c3: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a79c9: ffd7                     call edi
008a79cb: 50                       push eax
008a79cc: ff1560124000             call dword ptr [0x401260]
008a79d2: a3d0721801               mov dword ptr [0x11872d0], eax
008a79d7: 8b0dd0721801             mov ecx, dword ptr [0x11872d0]
008a79dd: 8d9588fcffff             lea edx, [ebp - 0x378]
008a79e3: 68f0741801               push 0x11874f0
008a79e8: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a79ee: 52                       push edx
008a79ef: 50                       push eax
008a79f0: 898d90fcffff             mov dword ptr [ebp - 0x370], ecx
008a79f6: c78588fcffff03000000     mov dword ptr [ebp - 0x378], 3
008a7a00: ff15c0114000             call dword ptr [0x4011c0]
008a7a06: 8bd0                     mov edx, eax
008a7a08: 8d8d00feffff             lea ecx, [ebp - 0x200]
008a7a0e: ffd6                     call esi
008a7a10: 8b0dd0721801             mov ecx, dword ptr [0x11872d0]
008a7a16: 6a00                     push 0
008a7a18: 51                       push ecx
008a7a19: 6a01                     push 1
008a7a1b: 6a0c                     push 0xc
008a7a1d: 6858831801               push 0x1188358
008a7a22: 6a10                     push 0x10
008a7a24: 6880080000               push 0x880
008a7a29: ff1584114000             call dword ptr [0x401184]
008a7a2f: 8b15d0721801             mov edx, dword ptr [0x11872d0]
008a7a35: 6a00                     push 0
008a7a37: 52                       push edx
008a7a38: 6a01                     push 1
008a7a3a: 6a0c                     push 0xc
008a7a3c: 6860831801               push 0x1188360
008a7a41: 6a10                     push 0x10
008a7a43: 6880080000               push 0x880
008a7a48: ff1584114000             call dword ptr [0x401184]
008a7a4e: a1d0721801               mov eax, dword ptr [0x11872d0]
008a7a53: 6a00                     push 0
008a7a55: 50                       push eax
008a7a56: 6a01                     push 1
008a7a58: 6a0c                     push 0xc
008a7a5a: 685c831801               push 0x118835c
008a7a5f: 6a10                     push 0x10
008a7a61: 6880080000               push 0x880
008a7a66: ff1584114000             call dword ptr [0x401184]
008a7a6c: 8b0dd0721801             mov ecx, dword ptr [0x11872d0]
008a7a72: 83c454                   add esp, 0x54
008a7a75: 6a00                     push 0
008a7a77: 51                       push ecx
008a7a78: 6a01                     push 1
008a7a7a: 6a0c                     push 0xc
008a7a7c: 6864831801               push 0x1188364
008a7a81: 6a10                     push 0x10
008a7a83: 6880080000               push 0x880
008a7a88: ff1584114000             call dword ptr [0x401184]
008a7a8e: 8b15d0721801             mov edx, dword ptr [0x11872d0]
008a7a94: 6a00                     push 0
008a7a96: 52                       push edx
008a7a97: 6a01                     push 1
008a7a99: 8d45ec                   lea eax, [ebp - 0x14]
008a7a9c: 6a0c                     push 0xc
008a7a9e: 50                       push eax
008a7a9f: 6a10                     push 0x10
008a7aa1: 6880080000               push 0x880
008a7aa6: ff1584114000             call dword ptr [0x401184]
008a7aac: 8b4508                   mov eax, dword ptr [ebp + 8]
008a7aaf: 83c438                   add esp, 0x38
008a7ab2: 8b08                     mov ecx, dword ptr [eax]
008a7ab4: 50                       push eax
008a7ab5: ff9148030000             call dword ptr [ecx + 0x348]
008a7abb: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a7ac1: 50                       push eax
008a7ac2: 52                       push edx
008a7ac3: ff15e4104000             call dword ptr [0x4010e4]
008a7ac9: 8b08                     mov ecx, dword ptr [eax]
008a7acb: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a7ad1: 52                       push edx
008a7ad2: 6a06                     push 6
008a7ad4: 50                       push eax
008a7ad5: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a7adb: ff5140                   call dword ptr [ecx + 0x40]
008a7ade: 85c0                     test eax, eax
008a7ae0: dbe2                     fnclex 
008a7ae2: 7d15                     jge 0x8a7af9
008a7ae4: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a7aea: 6a40                     push 0x40
008a7aec: 6868214500               push 0x452168
008a7af1: 51                       push ecx
008a7af2: 50                       push eax
008a7af3: ff15a0104000             call dword ptr [0x4010a0]
008a7af9: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a7aff: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a7b05: 51                       push ecx
008a7b06: 50                       push eax
008a7b07: 8b10                     mov edx, dword ptr [eax]
008a7b09: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a7b0f: ff5250                   call dword ptr [edx + 0x50]
008a7b12: 85c0                     test eax, eax
008a7b14: dbe2                     fnclex 
008a7b16: 7d15                     jge 0x8a7b2d
008a7b18: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a7b1e: 6a50                     push 0x50
008a7b20: 68f0074500               push 0x4507f0
008a7b25: 52                       push edx
008a7b26: 50                       push eax
008a7b27: ff15a0104000             call dword ptr [0x4010a0]
008a7b2d: 8b954cfdffff             mov edx, dword ptr [ebp - 0x2b4]
008a7b33: 8d8df0fbffff             lea ecx, [ebp - 0x410]
008a7b39: c7854cfdffff00000000     mov dword ptr [ebp - 0x2b4], 0
008a7b43: ff15a8124000             call dword ptr [0x4012a8]
008a7b49: 8d8540fdffff             lea eax, [ebp - 0x2c0]
008a7b4f: 8d8d44fdffff             lea ecx, [ebp - 0x2bc]
008a7b55: 50                       push eax
008a7b56: 51                       push ecx
008a7b57: 53                       push ebx
008a7b58: ff1560104000             call dword ptr [0x401060]
008a7b5e: 8b95f0fbffff             mov edx, dword ptr [ebp - 0x410]
008a7b64: 83c40c                   add esp, 0xc
008a7b67: 52                       push edx
008a7b68: 68e0864500               push 0x4586e0
008a7b6d: ff1544114000             call dword ptr [0x401144]
008a7b73: 85c0                     test eax, eax
008a7b75: 0f8593040000             jne 0x8a800e
008a7b7b: 8d8588fcffff             lea eax, [ebp - 0x378]
008a7b81: 6830731801               push 0x1187330
008a7b86: 50                       push eax
008a7b87: c78590fcffff9f860100     mov dword ptr [ebp - 0x370], 0x1869f
008a7b91: c78588fcffff03800000     mov dword ptr [ebp - 0x378], 0x8003
008a7b9b: ff1550114000             call dword ptr [0x401150]
008a7ba1: 6685c0                   test ax, ax
008a7ba4: 0f8400020000             je 0x8a7daa
008a7baa: 68cc791801               push 0x11879cc
008a7baf: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a7bb5: 68bc791801               push 0x11879bc
008a7bba: 51                       push ecx
008a7bbb: ff15c0114000             call dword ptr [0x4011c0]
008a7bc1: 50                       push eax
008a7bc2: ff154c124000             call dword ptr [0x40124c]
008a7bc8: d9ed                     fldln2 
008a7bca: 8d9588fcffff             lea edx, [ebp - 0x378]
008a7bd0: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a7bd6: 52                       push edx
008a7bd7: 68f0741801               push 0x11874f0
008a7bdc: d9c9                     fxch st(1)
008a7bde: d9f1                     fyl2x 
008a7be0: 50                       push eax
008a7be1: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a7beb: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a7bf1: ff15c0114000             call dword ptr [0x4011c0]
008a7bf7: 8bd0                     mov edx, eax
008a7bf9: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
008a7bff: ffd6                     call esi
008a7c01: 8b0d60771801             mov ecx, dword ptr [0x1187760]
008a7c07: 8b1564771801             mov edx, dword ptr [0x1187764]
008a7c0d: 898d90fcffff             mov dword ptr [ebp - 0x370], ecx
008a7c13: 8d8588fcffff             lea eax, [ebp - 0x378]
008a7c19: 68bc791801               push 0x11879bc
008a7c1e: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a7c24: 50                       push eax
008a7c25: 51                       push ecx
008a7c26: 899594fcffff             mov dword ptr [ebp - 0x36c], edx
008a7c2c: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a7c36: ff15c0114000             call dword ptr [0x4011c0]
008a7c3c: 50                       push eax
008a7c3d: ff154c124000             call dword ptr [0x40124c]
008a7c43: d9fa                     fsqrt 
008a7c45: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008a7c48: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a7c52: 8d9578fcffff             lea edx, [ebp - 0x388]
008a7c58: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a7c5e: 8b4814                   mov ecx, dword ptr [eax + 0x14]
008a7c61: c1e104                   shl ecx, 4
008a7c64: 898d70fbffff             mov dword ptr [ebp - 0x490], ecx
008a7c6a: 8b480c                   mov ecx, dword ptr [eax + 0xc]
008a7c6d: 8b8570fbffff             mov eax, dword ptr [ebp - 0x490]
008a7c73: 2bc8                     sub ecx, eax
008a7c75: ffd6                     call esi
008a7c77: 8b0dd0721801             mov ecx, dword ptr [0x11872d0]
008a7c7d: c78528ffffff01000000     mov dword ptr [ebp - 0xd8], 1
008a7c87: 898de0fbffff             mov dword ptr [ebp - 0x420], ecx
008a7c8d: 8b95e0fbffff             mov edx, dword ptr [ebp - 0x420]
008a7c93: 8b8528ffffff             mov eax, dword ptr [ebp - 0xd8]
008a7c99: 3bc2                     cmp eax, edx
008a7c9b: 0f8fbf0a0000             jg 0x8a8760
008a7ca1: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a7ca7: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008a7cad: 8d9500feffff             lea edx, [ebp - 0x200]
008a7cb3: 51                       push ecx
008a7cb4: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a7cba: 52                       push edx
008a7cbb: 50                       push eax
008a7cbc: c78588fcffff03000000     mov dword ptr [ebp - 0x378], 3
008a7cc6: ffd7                     call edi
008a7cc8: 8bd0                     mov edx, eax
008a7cca: 8d8da4feffff             lea ecx, [ebp - 0x15c]
008a7cd0: ffd6                     call esi
008a7cd2: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
008a7cd8: 8d95a4feffff             lea edx, [ebp - 0x15c]
008a7cde: 51                       push ecx
008a7cdf: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a7ce5: 52                       push edx
008a7ce6: 50                       push eax
008a7ce7: ffd7                     call edi
008a7ce9: 50                       push eax
008a7cea: ff154c124000             call dword ptr [0x40124c]
008a7cf0: d9ea                     fldl2e 
008a7cf2: 8b0d60771801             mov ecx, dword ptr [0x1187760]
008a7cf8: 8b1564771801             mov edx, dword ptr [0x1187764]
008a7cfe: b805000000               mov eax, 5
008a7d03: 898d80fcffff             mov dword ptr [ebp - 0x380], ecx
008a7d09: 898588fcffff             mov dword ptr [ebp - 0x378], eax
008a7d0f: 898578fcffff             mov dword ptr [ebp - 0x388], eax
008a7d15: 8d8588fcffff             lea eax, [ebp - 0x378]
008a7d1b: 68bc791801               push 0x11879bc
008a7d20: dec9                     fmulp st(1)
008a7d22: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a7d28: 50                       push eax
008a7d29: 51                       push ecx
008a7d2a: 899584fcffff             mov dword ptr [ebp - 0x37c], edx
008a7d30: d9c0                     fld st(0)
008a7d32: d9fc                     frndint 
008a7d34: d9c9                     fxch st(1)
008a7d36: d8e1                     fsub st(1)
008a7d38: d9f0                     f2xm1 
008a7d3a: d9e8                     fld1 
008a7d3c: dec1                     faddp st(1)
008a7d3e: d9fd                     fscale 
008a7d40: ddd9                     fstp st(1)
008a7d42: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a7d48: ffd7                     call edi
008a7d4a: 50                       push eax
008a7d4b: 8d9578fcffff             lea edx, [ebp - 0x388]
008a7d51: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a7d57: 52                       push edx
008a7d58: 50                       push eax
008a7d59: ff15c0114000             call dword ptr [0x4011c0]
008a7d5f: 50                       push eax
008a7d60: ff154c124000             call dword ptr [0x40124c]
008a7d66: d9fa                     fsqrt 
008a7d68: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008a7d6b: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a7d71: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008a7d7b: 8d9568fcffff             lea edx, [ebp - 0x398]
008a7d81: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008a7d87: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008a7d8a: c1e104                   shl ecx, 4
008a7d8d: 03480c                   add ecx, dword ptr [eax + 0xc]
008a7d90: ffd6                     call esi
008a7d92: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a7d98: b801000000               mov eax, 1
008a7d9d: 03c8                     add ecx, eax
008a7d9f: 898d28ffffff             mov dword ptr [ebp - 0xd8], ecx
008a7da5: e9e3feffff               jmp 0x8a7c8d
008a7daa: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a7db0: 6830731801               push 0x1187330
008a7db5: 51                       push ecx
008a7db6: c78590fcffff00000000     mov dword ptr [ebp - 0x370], 0
008a7dc0: c78588fcffff02800000     mov dword ptr [ebp - 0x378], 0x8002
008a7dca: ff155c124000             call dword ptr [0x40125c]
008a7dd0: 6685c0                   test ax, ax
008a7dd3: 0f8487090000             je 0x8a8760
008a7dd9: 8b5508                   mov edx, dword ptr [ebp + 8]
008a7ddc: b801000000               mov eax, 1
008a7de1: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008a7de7: 898580fcffff             mov dword ptr [ebp - 0x380], eax
008a7ded: 68f0741801               push 0x11874f0
008a7df2: 68cc791801               push 0x11879cc
008a7df7: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a7dfd: 81c2c0060000             add edx, 0x6c0
008a7e03: 68bc791801               push 0x11879bc
008a7e08: 50                       push eax
008a7e09: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a7e0f: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008a7e15: 89956cfbffff             mov dword ptr [ebp - 0x494], edx
008a7e1b: ff15c0114000             call dword ptr [0x4011c0]
008a7e21: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a7e27: 50                       push eax
008a7e28: 51                       push ecx
008a7e29: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008a7e2f: 6830731801               push 0x1187330
008a7e34: 52                       push edx
008a7e35: ff15c0114000             call dword ptr [0x4011c0]
008a7e3b: 50                       push eax
008a7e3c: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a7e42: 50                       push eax
008a7e43: ff15d0104000             call dword ptr [0x4010d0]
008a7e49: 8d8d78fcffff             lea ecx, [ebp - 0x388]
008a7e4f: 50                       push eax
008a7e50: 8d95f8fcffff             lea edx, [ebp - 0x308]
008a7e56: 51                       push ecx
008a7e57: 52                       push edx
008a7e58: ff1504104000             call dword ptr [0x401004]
008a7e5e: 50                       push eax
008a7e5f: 8d85e8fcffff             lea eax, [ebp - 0x318]
008a7e65: 50                       push eax
008a7e66: ff15c0114000             call dword ptr [0x4011c0]
008a7e6c: 8b8d6cfbffff             mov ecx, dword ptr [ebp - 0x494]
008a7e72: 8bd0                     mov edx, eax
008a7e74: ffd6                     call esi
008a7e76: 8b0d60771801             mov ecx, dword ptr [0x1187760]
008a7e7c: 8b1564771801             mov edx, dword ptr [0x1187764]
008a7e82: 898d90fcffff             mov dword ptr [ebp - 0x370], ecx
008a7e88: 8d8588fcffff             lea eax, [ebp - 0x378]
008a7e8e: 68bc791801               push 0x11879bc
008a7e93: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a7e99: 50                       push eax
008a7e9a: 51                       push ecx
008a7e9b: 899594fcffff             mov dword ptr [ebp - 0x36c], edx
008a7ea1: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a7eab: ff15c0114000             call dword ptr [0x4011c0]
008a7eb1: 50                       push eax
008a7eb2: ff154c124000             call dword ptr [0x40124c]
008a7eb8: d9fa                     fsqrt 
008a7eba: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008a7ebd: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a7ec7: 8d9578fcffff             lea edx, [ebp - 0x388]
008a7ecd: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a7ed3: 8b4814                   mov ecx, dword ptr [eax + 0x14]
008a7ed6: c1e104                   shl ecx, 4
008a7ed9: 898d68fbffff             mov dword ptr [ebp - 0x498], ecx
008a7edf: 8b480c                   mov ecx, dword ptr [eax + 0xc]
008a7ee2: 8b8568fbffff             mov eax, dword ptr [ebp - 0x498]
008a7ee8: 2bc8                     sub ecx, eax
008a7eea: ffd6                     call esi
008a7eec: 8b0dd0721801             mov ecx, dword ptr [0x11872d0]
008a7ef2: c78528ffffff01000000     mov dword ptr [ebp - 0xd8], 1
008a7efc: 898dd8fbffff             mov dword ptr [ebp - 0x428], ecx
008a7f02: 8b95d8fbffff             mov edx, dword ptr [ebp - 0x428]
008a7f08: 8b8528ffffff             mov eax, dword ptr [ebp - 0xd8]
008a7f0e: 3bc2                     cmp eax, edx
008a7f10: 0f8f4a080000             jg 0x8a8760
008a7f16: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a7f1c: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008a7f22: 8d9500feffff             lea edx, [ebp - 0x200]
008a7f28: 51                       push ecx
008a7f29: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a7f2f: 52                       push edx
008a7f30: 50                       push eax
008a7f31: c78588fcffff03000000     mov dword ptr [ebp - 0x378], 3
008a7f3b: ffd7                     call edi
008a7f3d: 8bd0                     mov edx, eax
008a7f3f: 8d8da4feffff             lea ecx, [ebp - 0x15c]
008a7f45: ffd6                     call esi
008a7f47: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008a7f4a: c78590fcffff01000000     mov dword ptr [ebp - 0x370], 1
008a7f54: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a7f5a: 899d80fcffff             mov dword ptr [ebp - 0x380], ebx
008a7f60: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008a7f66: 8b4814                   mov ecx, dword ptr [eax + 0x14]
008a7f69: 8b500c                   mov edx, dword ptr [eax + 0xc]
008a7f6c: 8d85a4feffff             lea eax, [ebp - 0x15c]
008a7f72: c1e104                   shl ecx, 4
008a7f75: 2bd1                     sub edx, ecx
008a7f77: 8b8d6cfbffff             mov ecx, dword ptr [ebp - 0x494]
008a7f7d: 52                       push edx
008a7f7e: 50                       push eax
008a7f7f: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a7f85: 51                       push ecx
008a7f86: 52                       push edx
008a7f87: ff15c0114000             call dword ptr [0x4011c0]
008a7f8d: 50                       push eax
008a7f8e: 8d8588fcffff             lea eax, [ebp - 0x378]
008a7f94: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a7f9a: 50                       push eax
008a7f9b: 51                       push ecx
008a7f9c: ff1570124000             call dword ptr [0x401270]
008a7fa2: 50                       push eax
008a7fa3: 8d9578fcffff             lea edx, [ebp - 0x388]
008a7fa9: 6830731801               push 0x1187330
008a7fae: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a7fb4: 52                       push edx
008a7fb5: 50                       push eax
008a7fb6: ff15c0114000             call dword ptr [0x4011c0]
008a7fbc: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008a7fc2: 50                       push eax
008a7fc3: 51                       push ecx
008a7fc4: ff15d0104000             call dword ptr [0x4010d0]
008a7fca: 8d95e8fcffff             lea edx, [ebp - 0x318]
008a7fd0: 50                       push eax
008a7fd1: 52                       push edx
008a7fd2: ffd7                     call edi
008a7fd4: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a7fda: 8bd0                     mov edx, eax
008a7fdc: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008a7fdf: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008a7fe2: c1e104                   shl ecx, 4
008a7fe5: 03480c                   add ecx, dword ptr [eax + 0xc]
008a7fe8: ffd6                     call esi
008a7fea: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a7ff0: ff1524104000             call dword ptr [0x401024]
008a7ff6: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a7ffc: b801000000               mov eax, 1
008a8001: 03c8                     add ecx, eax
008a8003: 898d28ffffff             mov dword ptr [ebp - 0xd8], ecx
008a8009: e9f4feffff               jmp 0x8a7f02
008a800e: 8b85f0fbffff             mov eax, dword ptr [ebp - 0x410]
008a8014: 50                       push eax
008a8015: 68ec864500               push 0x4586ec
008a801a: ff1544114000             call dword ptr [0x401144]
008a8020: 85c0                     test eax, eax
008a8022: 0f8470290000             je 0x8aa998
008a8028: 8b8df0fbffff             mov ecx, dword ptr [ebp - 0x410]
008a802e: 51                       push ecx
008a802f: 68f8864500               push 0x4586f8
008a8034: ff1544114000             call dword ptr [0x401144]
008a803a: 85c0                     test eax, eax
008a803c: 0f8456290000             je 0x8aa998
008a8042: 8b95f0fbffff             mov edx, dword ptr [ebp - 0x410]
008a8048: 52                       push edx
008a8049: 6804874500               push 0x458704
008a804e: ff1544114000             call dword ptr [0x401144]
008a8054: 85c0                     test eax, eax
008a8056: 0f852d070000             jne 0x8a8789
008a805c: 8b4508                   mov eax, dword ptr [ebp + 8]
008a805f: 50                       push eax
008a8060: 8b08                     mov ecx, dword ptr [eax]
008a8062: ff9134030000             call dword ptr [ecx + 0x334]
008a8068: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a806e: 50                       push eax
008a806f: 52                       push edx
008a8070: ff15e4104000             call dword ptr [0x4010e4]
008a8076: 8b08                     mov ecx, dword ptr [eax]
008a8078: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a807e: 52                       push edx
008a807f: 6a03                     push 3
008a8081: 50                       push eax
008a8082: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a8088: ff5140                   call dword ptr [ecx + 0x40]
008a808b: 85c0                     test eax, eax
008a808d: dbe2                     fnclex 
008a808f: 7d15                     jge 0x8a80a6
008a8091: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a8097: 6a40                     push 0x40
008a8099: 6868214500               push 0x452168
008a809e: 51                       push ecx
008a809f: 50                       push eax
008a80a0: ff15a0104000             call dword ptr [0x4010a0]
008a80a6: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a80ac: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a80b2: 51                       push ecx
008a80b3: 50                       push eax
008a80b4: 8b10                     mov edx, dword ptr [eax]
008a80b6: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a80bc: ff92a0000000             call dword ptr [edx + 0xa0]
008a80c2: 85c0                     test eax, eax
008a80c4: dbe2                     fnclex 
008a80c6: 7d18                     jge 0x8a80e0
008a80c8: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a80ce: 68a0000000               push 0xa0
008a80d3: 68dc324500               push 0x4532dc
008a80d8: 52                       push edx
008a80d9: 50                       push eax
008a80da: ff15a0104000             call dword ptr [0x4010a0]
008a80e0: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a80e6: 50                       push eax
008a80e7: ff1514124000             call dword ptr [0x401214]
008a80ed: dc1d88134000             fcomp qword ptr [0x401388]
008a80f3: dfe0                     fnstsw ax
008a80f5: f6c441                   test ah, 0x41
008a80f8: 7507                     jne 0x8a8101
008a80fa: b801000000               mov eax, 1
008a80ff: eb02                     jmp 0x8a8103
008a8101: 33c0                     xor eax, eax
008a8103: f7d8                     neg eax
008a8105: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a810b: 898504fcffff             mov dword ptr [ebp - 0x3fc], eax
008a8111: ff15ec124000             call dword ptr [0x4012ec]
008a8117: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a811d: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a8123: 51                       push ecx
008a8124: 52                       push edx
008a8125: 53                       push ebx
008a8126: ff1560104000             call dword ptr [0x401060]
008a812c: 83c40c                   add esp, 0xc
008a812f: 6683bd04fcffff00         cmp word ptr [ebp - 0x3fc], 0
008a8137: 0f84e9020000             je 0x8a8426
008a813d: 8d9588fcffff             lea edx, [ebp - 0x378]
008a8143: 8d4dbc                   lea ecx, [ebp - 0x44]
008a8146: c78590fcffff10000000     mov dword ptr [ebp - 0x370], 0x10
008a8150: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a8156: ffd6                     call esi
008a8158: 8d45bc                   lea eax, [ebp - 0x44]
008a815b: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a8161: 50                       push eax
008a8162: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a8168: 51                       push ecx
008a8169: 52                       push edx
008a816a: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a8170: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a8176: c78580fcffff04000000     mov dword ptr [ebp - 0x380], 4
008a8180: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008a8186: ff15d0104000             call dword ptr [0x4010d0]
008a818c: 50                       push eax
008a818d: 8d8578fcffff             lea eax, [ebp - 0x388]
008a8193: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a8199: 50                       push eax
008a819a: 51                       push ecx
008a819b: ff1504104000             call dword ptr [0x401004]
008a81a1: 50                       push eax
008a81a2: ff154c124000             call dword ptr [0x40124c]
008a81a8: d9fa                     fsqrt 
008a81aa: 8d55bc                   lea edx, [ebp - 0x44]
008a81ad: 8d8568fcffff             lea eax, [ebp - 0x398]
008a81b3: 52                       push edx
008a81b4: 8d8d08fdffff             lea ecx, [ebp - 0x2f8]
008a81ba: 50                       push eax
008a81bb: 51                       push ecx
008a81bc: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008a81c6: 899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
008a81cc: 899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
008a81d2: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008a81d8: ff1570124000             call dword ptr [0x401270]
008a81de: 50                       push eax
008a81df: 8d9558fcffff             lea edx, [ebp - 0x3a8]
008a81e5: 8d85f8fcffff             lea eax, [ebp - 0x308]
008a81eb: 52                       push edx
008a81ec: 50                       push eax
008a81ed: ff15c0114000             call dword ptr [0x4011c0]
008a81f3: 50                       push eax
008a81f4: ff154c124000             call dword ptr [0x40124c]
008a81fa: d9ed                     fldln2 
008a81fc: 8d9548fcffff             lea edx, [ebp - 0x3b8]
008a8202: 8d4dcc                   lea ecx, [ebp - 0x34]
008a8205: c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
008a820f: d9c9                     fxch st(1)
008a8211: d9f1                     fyl2x 
008a8213: dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
008a8219: ffd6                     call esi
008a821b: 8d8d08fdffff             lea ecx, [ebp - 0x2f8]
008a8221: ff1524104000             call dword ptr [0x401024]
008a8227: 8b4508                   mov eax, dword ptr [ebp + 8]
008a822a: 50                       push eax
008a822b: 8b08                     mov ecx, dword ptr [eax]
008a822d: ff9134030000             call dword ptr [ecx + 0x334]
008a8233: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a8239: 50                       push eax
008a823a: 52                       push edx
008a823b: ff15e4104000             call dword ptr [0x4010e4]
008a8241: 8b08                     mov ecx, dword ptr [eax]
008a8243: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a8249: 52                       push edx
008a824a: 6a03                     push 3
008a824c: 50                       push eax
008a824d: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a8253: ff5140                   call dword ptr [ecx + 0x40]
008a8256: 85c0                     test eax, eax
008a8258: dbe2                     fnclex 
008a825a: 7d15                     jge 0x8a8271
008a825c: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a8262: 6a40                     push 0x40
008a8264: 6868214500               push 0x452168
008a8269: 51                       push ecx
008a826a: 50                       push eax
008a826b: ff15a0104000             call dword ptr [0x4010a0]
008a8271: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a8277: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a827d: 51                       push ecx
008a827e: 50                       push eax
008a827f: 8b10                     mov edx, dword ptr [eax]
008a8281: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a8287: ff92a0000000             call dword ptr [edx + 0xa0]
008a828d: 85c0                     test eax, eax
008a828f: dbe2                     fnclex 
008a8291: 7d18                     jge 0x8a82ab
008a8293: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a8299: 68a0000000               push 0xa0
008a829e: 68dc324500               push 0x4532dc
008a82a3: 52                       push edx
008a82a4: 50                       push eax
008a82a5: ff15a0104000             call dword ptr [0x4010a0]
008a82ab: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a82b1: 50                       push eax
008a82b2: ff1514124000             call dword ptr [0x401214]
008a82b8: dc2588134000             fsub qword ptr [0x401388]
008a82be: 8d9588fcffff             lea edx, [ebp - 0x378]
008a82c4: 8d8d70fdffff             lea ecx, [ebp - 0x290]
008a82ca: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a82d4: 833d0070180100           cmp dword ptr [0x1187000], 0
008a82db: 7508                     jne 0x8a82e5
008a82dd: dc3588134000             fdiv qword ptr [0x401388]
008a82e3: eb11                     jmp 0x8a82f6
008a82e5: ff358c134000             push dword ptr [0x40138c]
008a82eb: ff3588134000             push dword ptr [0x401388]
008a82f1: e8aeeeb6ff               call 0x4171a4
008a82f6: dc2dd0144000             fsubr qword ptr [0x4014d0]
008a82fc: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a8302: ffd6                     call esi
008a8304: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a830a: ff15ec124000             call dword ptr [0x4012ec]
008a8310: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a8316: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a831c: 51                       push ecx
008a831d: 52                       push edx
008a831e: 53                       push ebx
008a831f: ff1560104000             call dword ptr [0x401060]
008a8325: 83c40c                   add esp, 0xc
008a8328: 8d9588fcffff             lea edx, [ebp - 0x378]
008a832e: 8d8d34feffff             lea ecx, [ebp - 0x1cc]
008a8334: c78590fcffff8716d9ce     mov dword ptr [ebp - 0x370], 0xced91687
008a833e: c78594fcfffff753fd3f     mov dword ptr [ebp - 0x36c], 0x3ffd53f7
008a8348: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a8352: ffd6                     call esi
008a8354: 8d45cc                   lea eax, [ebp - 0x34]
008a8357: 8d8d08fdffff             lea ecx, [ebp - 0x2f8]
008a835d: 50                       push eax
008a835e: 51                       push ecx
008a835f: ff15c0124000             call dword ptr [0x4012c0]
008a8365: 50                       push eax
008a8366: 8d9570fdffff             lea edx, [ebp - 0x290]
008a836c: 8d8534feffff             lea eax, [ebp - 0x1cc]
008a8372: 52                       push edx
008a8373: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008a8379: 50                       push eax
008a837a: 51                       push ecx
008a837b: ff15d0104000             call dword ptr [0x4010d0]
008a8381: 8d95e8fcffff             lea edx, [ebp - 0x318]
008a8387: 50                       push eax
008a8388: 52                       push edx
008a8389: ffd7                     call edi
008a838b: 50                       push eax
008a838c: ff154c124000             call dword ptr [0x40124c]
008a8392: d9ea                     fldl2e 
008a8394: 8d45cc                   lea eax, [ebp - 0x34]
008a8397: 8d8d70fdffff             lea ecx, [ebp - 0x290]
008a839d: 50                       push eax
008a839e: 8d9534feffff             lea edx, [ebp - 0x1cc]
008a83a4: 51                       push ecx
008a83a5: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a83ab: 52                       push edx
008a83ac: 50                       push eax
008a83ad: dec9                     fmulp st(1)
008a83af: d9c0                     fld st(0)
008a83b1: d9fc                     frndint 
008a83b3: d9c9                     fxch st(1)
008a83b5: d8e1                     fsub st(1)
008a83b7: d9f0                     f2xm1 
008a83b9: d9e8                     fld1 
008a83bb: dec1                     faddp st(1)
008a83bd: d9fd                     fscale 
008a83bf: ddd9                     fstp st(1)
008a83c1: dd9d20fcffff             fstp qword ptr [ebp - 0x3e0]
008a83c7: ff15d0104000             call dword ptr [0x4010d0]
008a83cd: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a83d3: 50                       push eax
008a83d4: 51                       push ecx
008a83d5: ffd7                     call edi
008a83d7: 50                       push eax
008a83d8: ff154c124000             call dword ptr [0x40124c]
008a83de: d9ea                     fldl2e 
008a83e0: dec9                     fmulp st(1)
008a83e2: d9c0                     fld st(0)
008a83e4: d9fc                     frndint 
008a83e6: d9c9                     fxch st(1)
008a83e8: d8e1                     fsub st(1)
008a83ea: d9f0                     f2xm1 
008a83ec: 8d9588fcffff             lea edx, [ebp - 0x378]
008a83f2: 8d45bc                   lea eax, [ebp - 0x44]
008a83f5: 52                       push edx
008a83f6: 8d8dd8fcffff             lea ecx, [ebp - 0x328]
008a83fc: 50                       push eax
008a83fd: 51                       push ecx
008a83fe: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a8408: d9e8                     fld1 
008a840a: dec1                     faddp st(1)
008a840c: d9fd                     fscale 
008a840e: ddd9                     fstp st(1)
008a8410: dc8520fcffff             fadd qword ptr [ebp - 0x3e0]
008a8416: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a841c: ff15c0114000             call dword ptr [0x4011c0]
008a8422: 8bd0                     mov edx, eax
008a8424: eb16                     jmp 0x8a843c
008a8426: c78590fcffff01000000     mov dword ptr [ebp - 0x370], 1
008a8430: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a8436: 8d9588fcffff             lea edx, [ebp - 0x378]
008a843c: 8d8dc0fdffff             lea ecx, [ebp - 0x240]
008a8442: ffd6                     call esi
008a8444: 8d95c0fdffff             lea edx, [ebp - 0x240]
008a844a: 6894701801               push 0x1187094
008a844f: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a8455: 52                       push edx
008a8456: 50                       push eax
008a8457: ffd7                     call edi
008a8459: 8bd0                     mov edx, eax
008a845b: 8d8d44feffff             lea ecx, [ebp - 0x1bc]
008a8461: ffd6                     call esi
008a8463: 8b0d60771801             mov ecx, dword ptr [0x1187760]
008a8469: 8b1564771801             mov edx, dword ptr [0x1187764]
008a846f: 8d8578fcffff             lea eax, [ebp - 0x388]
008a8475: 898d80fcffff             mov dword ptr [ebp - 0x380], ecx
008a847b: 899584fcffff             mov dword ptr [ebp - 0x37c], edx
008a8481: 50                       push eax
008a8482: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a8488: 687c861801               push 0x118867c
008a848d: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a8493: 51                       push ecx
008a8494: 52                       push edx
008a8495: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a849f: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a84a5: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a84ab: ff15d0104000             call dword ptr [0x4010d0]
008a84b1: 50                       push eax
008a84b2: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a84b8: 50                       push eax
008a84b9: ffd7                     call edi
008a84bb: 8bd0                     mov edx, eax
008a84bd: b9cc791801               mov ecx, 0x11879cc
008a84c2: ffd6                     call esi
008a84c4: 8b4d08                   mov ecx, dword ptr [ebp + 8]
008a84c7: 8b15d0721801             mov edx, dword ptr [0x11872d0]
008a84cd: 8995c8fbffff             mov dword ptr [ebp - 0x438], edx
008a84d3: c78528ffffff00000000     mov dword ptr [ebp - 0xd8], 0
008a84dd: c7812804000001000000     mov dword ptr [ecx + 0x428], 1
008a84e7: 8b85c8fbffff             mov eax, dword ptr [ebp - 0x438]
008a84ed: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a84f3: 3bc8                     cmp ecx, eax
008a84f5: 0f8ff7010000             jg 0x8a86f2
008a84fb: 8d9588fcffff             lea edx, [ebp - 0x378]
008a8501: 898d90fcffff             mov dword ptr [ebp - 0x370], ecx
008a8507: 8d8500feffff             lea eax, [ebp - 0x200]
008a850d: 52                       push edx
008a850e: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a8514: 50                       push eax
008a8515: 51                       push ecx
008a8516: c78588fcffff03000000     mov dword ptr [ebp - 0x378], 3
008a8520: ffd7                     call edi
008a8522: 8bd0                     mov edx, eax
008a8524: 8d8d70fdffff             lea ecx, [ebp - 0x290]
008a852a: ffd6                     call esi
008a852c: 8d9588fcffff             lea edx, [ebp - 0x378]
008a8532: 688c861801               push 0x118868c
008a8537: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a853d: 52                       push edx
008a853e: 50                       push eax
008a853f: c78590fcffff01000000     mov dword ptr [ebp - 0x370], 1
008a8549: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a854f: ff1504104000             call dword ptr [0x401004]
008a8555: 50                       push eax
008a8556: ff1560124000             call dword ptr [0x401260]
008a855c: 8b4d08                   mov ecx, dword ptr [ebp + 8]
008a855f: 8985c0fbffff             mov dword ptr [ebp - 0x440], eax
008a8565: 8b9128040000             mov edx, dword ptr [ecx + 0x428]
008a856b: 899510feffff             mov dword ptr [ebp - 0x1f0], edx
008a8571: 8b8510feffff             mov eax, dword ptr [ebp - 0x1f0]
008a8577: 8b8dc0fbffff             mov ecx, dword ptr [ebp - 0x440]
008a857d: 3bc1                     cmp eax, ecx
008a857f: 0f8f55010000             jg 0x8a86da
008a8585: 8bc8                     mov ecx, eax
008a8587: a144861801               mov eax, dword ptr [0x1188644]
008a858c: 8b5014                   mov edx, dword ptr [eax + 0x14]
008a858f: 2bca                     sub ecx, edx
008a8591: 8b500c                   mov edx, dword ptr [eax + 0xc]
008a8594: 41                       inc ecx
008a8595: c1e104                   shl ecx, 4
008a8598: 03ca                     add ecx, edx
008a859a: 8d9570fdffff             lea edx, [ebp - 0x290]
008a85a0: 51                       push ecx
008a85a1: 52                       push edx
008a85a2: ff1590124000             call dword ptr [0x401290]
008a85a8: 6685c0                   test ax, ax
008a85ab: 7515                     jne 0x8a85c2
008a85ad: 8b8d10feffff             mov ecx, dword ptr [ebp - 0x1f0]
008a85b3: b801000000               mov eax, 1
008a85b8: 03c8                     add ecx, eax
008a85ba: 898d10feffff             mov dword ptr [ebp - 0x1f0], ecx
008a85c0: ebaf                     jmp 0x8a8571
008a85c2: 8b9510feffff             mov edx, dword ptr [ebp - 0x1f0]
008a85c8: a148861801               mov eax, dword ptr [0x1188648]
008a85cd: 8bca                     mov ecx, edx
008a85cf: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008a85d2: 898d64fbffff             mov dword ptr [ebp - 0x49c], ecx
008a85d8: 8b480c                   mov ecx, dword ptr [eax + 0xc]
008a85db: 898d60fbffff             mov dword ptr [ebp - 0x4a0], ecx
008a85e1: 8b0d44861801             mov ecx, dword ptr [0x1188644]
008a85e7: 2b5114                   sub edx, dword ptr [ecx + 0x14]
008a85ea: 89955cfbffff             mov dword ptr [ebp - 0x4a4], edx
008a85f0: 8b510c                   mov edx, dword ptr [ecx + 0xc]
008a85f3: 899558fbffff             mov dword ptr [ebp - 0x4a8], edx
008a85f9: 8b9510feffff             mov edx, dword ptr [ebp - 0x1f0]
008a85ff: 2b5014                   sub edx, dword ptr [eax + 0x14]
008a8602: c1e204                   shl edx, 4
008a8605: 03500c                   add edx, dword ptr [eax + 0xc]
008a8608: 8d8570fdffff             lea eax, [ebp - 0x290]
008a860e: 52                       push edx
008a860f: 8b9510feffff             mov edx, dword ptr [ebp - 0x1f0]
008a8615: 50                       push eax
008a8616: 8b4114                   mov eax, dword ptr [ecx + 0x14]
008a8619: 2bd0                     sub edx, eax
008a861b: 8b410c                   mov eax, dword ptr [ecx + 0xc]
008a861e: c1e204                   shl edx, 4
008a8621: 03d0                     add edx, eax
008a8623: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a8629: 52                       push edx
008a862a: 50                       push eax
008a862b: ff1504104000             call dword ptr [0x401004]
008a8631: 8b8d60fbffff             mov ecx, dword ptr [ebp - 0x4a0]
008a8637: 50                       push eax
008a8638: 8b8564fbffff             mov eax, dword ptr [ebp - 0x49c]
008a863e: 8d5001                   lea edx, [eax + 1]
008a8641: c1e204                   shl edx, 4
008a8644: c1e004                   shl eax, 4
008a8647: 03d1                     add edx, ecx
008a8649: 03c1                     add eax, ecx
008a864b: 52                       push edx
008a864c: 50                       push eax
008a864d: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a8653: 50                       push eax
008a8654: ff1504104000             call dword ptr [0x401004]
008a865a: 8d8d08fdffff             lea ecx, [ebp - 0x2f8]
008a8660: 50                       push eax
008a8661: 51                       push ecx
008a8662: ffd7                     call edi
008a8664: 8b8d58fbffff             mov ecx, dword ptr [ebp - 0x4a8]
008a866a: 50                       push eax
008a866b: 8b855cfbffff             mov eax, dword ptr [ebp - 0x4a4]
008a8671: 8d5001                   lea edx, [eax + 1]
008a8674: c1e204                   shl edx, 4
008a8677: c1e004                   shl eax, 4
008a867a: 03d1                     add edx, ecx
008a867c: 03c1                     add eax, ecx
008a867e: 52                       push edx
008a867f: 50                       push eax
008a8680: 8d85f8fcffff             lea eax, [ebp - 0x308]
008a8686: 50                       push eax
008a8687: ff1504104000             call dword ptr [0x401004]
008a868d: 8d8de8fcffff             lea ecx, [ebp - 0x318]
008a8693: 50                       push eax
008a8694: 51                       push ecx
008a8695: ff15c0114000             call dword ptr [0x4011c0]
008a869b: 8d95d8fcffff             lea edx, [ebp - 0x328]
008a86a1: 50                       push eax
008a86a2: 52                       push edx
008a86a3: ff1570124000             call dword ptr [0x401270]
008a86a9: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a86af: 8bd0                     mov edx, eax
008a86b1: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008a86b4: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008a86b7: c1e104                   shl ecx, 4
008a86ba: 03480c                   add ecx, dword ptr [eax + 0xc]
008a86bd: ffd6                     call esi
008a86bf: 8d8dd8fcffff             lea ecx, [ebp - 0x328]
008a86c5: ff1524104000             call dword ptr [0x401024]
008a86cb: 8b4d08                   mov ecx, dword ptr [ebp + 8]
008a86ce: 8b8510feffff             mov eax, dword ptr [ebp - 0x1f0]
008a86d4: 898128040000             mov dword ptr [ecx + 0x428], eax
008a86da: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a86e0: b801000000               mov eax, 1
008a86e5: 03c8                     add ecx, eax
008a86e7: 898d28ffffff             mov dword ptr [ebp - 0xd8], ecx
008a86ed: e9f5fdffff               jmp 0x8a84e7
008a86f2: 8b1560771801             mov edx, dword ptr [0x1187760]
008a86f8: a164771801               mov eax, dword ptr [0x1187764]
008a86fd: 899590fcffff             mov dword ptr [ebp - 0x370], edx
008a8703: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a8709: 68cc791801               push 0x11879cc
008a870e: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a8714: 51                       push ecx
008a8715: 52                       push edx
008a8716: 898594fcffff             mov dword ptr [ebp - 0x36c], eax
008a871c: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a8726: ff15c0114000             call dword ptr [0x4011c0]
008a872c: 50                       push eax
008a872d: ff154c124000             call dword ptr [0x40124c]
008a8733: d9fa                     fsqrt 
008a8735: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008a8738: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a873e: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a8748: 8d9578fcffff             lea edx, [ebp - 0x388]
008a874e: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a8754: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008a8757: 49                       dec ecx
008a8758: c1e104                   shl ecx, 4
008a875b: 03480c                   add ecx, dword ptr [eax + 0xc]
008a875e: ffd6                     call esi
008a8760: 66833da074180100         cmp word ptr [0x11874a0], 0
008a8768: 0f8406130000             je 0x8a9a74
008a876e: c78590fcffff01000000     mov dword ptr [ebp - 0x370], 1
008a8778: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a877e: 8d9588fcffff             lea edx, [ebp - 0x378]
008a8784: e998280000               jmp 0x8ab021
008a8789: 8b85f0fbffff             mov eax, dword ptr [ebp - 0x410]
008a878f: 50                       push eax
008a8790: 687c854500               push 0x45857c
008a8795: ff1544114000             call dword ptr [0x401144]
008a879b: 85c0                     test eax, eax
008a879d: 0f85cc0b0000             jne 0x8a936f
008a87a3: 8b0d60771801             mov ecx, dword ptr [0x1187760]
008a87a9: 8b1564771801             mov edx, dword ptr [0x1187764]
008a87af: 898d90fcffff             mov dword ptr [ebp - 0x370], ecx
008a87b5: 8d8588fcffff             lea eax, [ebp - 0x378]
008a87bb: 68bc791801               push 0x11879bc
008a87c0: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a87c6: 50                       push eax
008a87c7: 51                       push ecx
008a87c8: 899594fcffff             mov dword ptr [ebp - 0x36c], edx
008a87ce: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a87d8: ff15c0114000             call dword ptr [0x4011c0]
008a87de: 50                       push eax
008a87df: ff154c124000             call dword ptr [0x40124c]
008a87e5: d9fa                     fsqrt 
008a87e7: 8d9578fcffff             lea edx, [ebp - 0x388]
008a87ed: 8d4ddc                   lea ecx, [ebp - 0x24]
008a87f0: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a87fa: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a8800: ffd6                     call esi
008a8802: 8b1560771801             mov edx, dword ptr [0x1187760]
008a8808: a164771801               mov eax, dword ptr [0x1187764]
008a880d: 899590fcffff             mov dword ptr [ebp - 0x370], edx
008a8813: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a8819: 68cc791801               push 0x11879cc
008a881e: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a8824: 51                       push ecx
008a8825: 52                       push edx
008a8826: 898594fcffff             mov dword ptr [ebp - 0x36c], eax
008a882c: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a8836: ff15c0114000             call dword ptr [0x4011c0]
008a883c: 50                       push eax
008a883d: ff154c124000             call dword ptr [0x40124c]
008a8843: d9fa                     fsqrt 
008a8845: 8d9578fcffff             lea edx, [ebp - 0x388]
008a884b: 8d4d8c                   lea ecx, [ebp - 0x74]
008a884e: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a8858: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a885e: ffd6                     call esi
008a8860: 8b4508                   mov eax, dword ptr [ebp + 8]
008a8863: 50                       push eax
008a8864: 8b08                     mov ecx, dword ptr [eax]
008a8866: ff9134030000             call dword ptr [ecx + 0x334]
008a886c: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a8872: 50                       push eax
008a8873: 52                       push edx
008a8874: ff15e4104000             call dword ptr [0x4010e4]
008a887a: 8b08                     mov ecx, dword ptr [eax]
008a887c: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a8882: 52                       push edx
008a8883: 6a0b                     push 0xb
008a8885: 50                       push eax
008a8886: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a888c: ff5140                   call dword ptr [ecx + 0x40]
008a888f: 85c0                     test eax, eax
008a8891: dbe2                     fnclex 
008a8893: 7d15                     jge 0x8a88aa
008a8895: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a889b: 6a40                     push 0x40
008a889d: 6868214500               push 0x452168
008a88a2: 51                       push ecx
008a88a3: 50                       push eax
008a88a4: ff15a0104000             call dword ptr [0x4010a0]
008a88aa: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a88b0: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a88b6: 51                       push ecx
008a88b7: 50                       push eax
008a88b8: 8b10                     mov edx, dword ptr [eax]
008a88ba: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a88c0: ff92a0000000             call dword ptr [edx + 0xa0]
008a88c6: 85c0                     test eax, eax
008a88c8: dbe2                     fnclex 
008a88ca: 7d18                     jge 0x8a88e4
008a88cc: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a88d2: 68a0000000               push 0xa0
008a88d7: 68dc324500               push 0x4532dc
008a88dc: 52                       push edx
008a88dd: 50                       push eax
008a88de: ff15a0104000             call dword ptr [0x4010a0]
008a88e4: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a88ea: 50                       push eax
008a88eb: ff1514124000             call dword ptr [0x401214]
008a88f1: 833d0070180100           cmp dword ptr [0x1187000], 0
008a88f8: 7508                     jne 0x8a8902
008a88fa: dc35d0794000             fdiv qword ptr [0x4079d0]
008a8900: eb11                     jmp 0x8a8913
008a8902: ff35d4794000             push dword ptr [0x4079d4]
008a8908: ff35d0794000             push dword ptr [0x4079d0]
008a890e: e891e8b6ff               call 0x4171a4
008a8913: 8d9588fcffff             lea edx, [ebp - 0x378]
008a8919: 8d8d80fdffff             lea ecx, [ebp - 0x280]
008a891f: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a8929: dc0d60771801             fmul qword ptr [0x1187760]
008a892f: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a8935: ffd6                     call esi
008a8937: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a893d: ff15ec124000             call dword ptr [0x4012ec]
008a8943: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a8949: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a894f: 51                       push ecx
008a8950: 52                       push edx
008a8951: 53                       push ebx
008a8952: ff1560104000             call dword ptr [0x401060]
008a8958: a160771801               mov eax, dword ptr [0x1187760]
008a895d: 8b0d64771801             mov ecx, dword ptr [0x1187764]
008a8963: 83c40c                   add esp, 0xc
008a8966: 8d9588fcffff             lea edx, [ebp - 0x378]
008a896c: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008a8972: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a8978: 52                       push edx
008a8979: 68bc791801               push 0x11879bc
008a897e: 50                       push eax
008a897f: 898d94fcffff             mov dword ptr [ebp - 0x36c], ecx
008a8985: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a898f: ffd7                     call edi
008a8991: 50                       push eax
008a8992: ff154c124000             call dword ptr [0x40124c]
008a8998: d9fa                     fsqrt 
008a899a: 8d8d80fdffff             lea ecx, [ebp - 0x280]
008a89a0: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a89aa: 51                       push ecx
008a89ab: dcc0                     fadd st(0), st(0)
008a89ad: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a89b3: ff154c124000             call dword ptr [0x40124c]
008a89b9: 833d0070180100           cmp dword ptr [0x1187000], 0
008a89c0: 7504                     jne 0x8a89c6
008a89c2: d9f2                     fptan 
008a89c4: eb05                     jmp 0x8a89cb
008a89c6: e80fe8b6ff               call 0x4171da
008a89cb: 8b1560771801             mov edx, dword ptr [0x1187760]
008a89d1: 8b0d64771801             mov ecx, dword ptr [0x1187764]
008a89d7: 899550fcffff             mov dword ptr [ebp - 0x3b0], edx
008a89dd: 68cc791801               push 0x11879cc
008a89e2: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a89e8: b805000000               mov eax, 5
008a89ed: 68bc791801               push 0x11879bc
008a89f2: 52                       push edx
008a89f3: 898568fcffff             mov dword ptr [ebp - 0x398], eax
008a89f9: 898d54fcffff             mov dword ptr [ebp - 0x3ac], ecx
008a89ff: 898548fcffff             mov dword ptr [ebp - 0x3b8], eax
008a8a05: 899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
008a8a0b: 899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
008a8a11: ddd8                     fstp st(0)
008a8a13: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008a8a19: ff1504104000             call dword ptr [0x401004]
008a8a1f: 50                       push eax
008a8a20: 8d8578fcffff             lea eax, [ebp - 0x388]
008a8a26: 50                       push eax
008a8a27: 8d8d08fdffff             lea ecx, [ebp - 0x2f8]
008a8a2d: 68f0741801               push 0x11874f0
008a8a32: 51                       push ecx
008a8a33: ffd7                     call edi
008a8a35: 50                       push eax
008a8a36: 8d9568fcffff             lea edx, [ebp - 0x398]
008a8a3c: 8d85f8fcffff             lea eax, [ebp - 0x308]
008a8a42: 52                       push edx
008a8a43: 50                       push eax
008a8a44: ffd7                     call edi
008a8a46: 8d8de8fcffff             lea ecx, [ebp - 0x318]
008a8a4c: 50                       push eax
008a8a4d: 51                       push ecx
008a8a4e: ff1504104000             call dword ptr [0x401004]
008a8a54: 8d9548fcffff             lea edx, [ebp - 0x3b8]
008a8a5a: 50                       push eax
008a8a5b: 52                       push edx
008a8a5c: 68f0741801               push 0x11874f0
008a8a61: 8d8558fcffff             lea eax, [ebp - 0x3a8]
008a8a67: 8d8dd8fcffff             lea ecx, [ebp - 0x328]
008a8a6d: 50                       push eax
008a8a6e: 51                       push ecx
008a8a6f: ff15d0104000             call dword ptr [0x4010d0]
008a8a75: 8d95c8fcffff             lea edx, [ebp - 0x338]
008a8a7b: 50                       push eax
008a8a7c: 52                       push edx
008a8a7d: ffd7                     call edi
008a8a7f: 50                       push eax
008a8a80: 8d85b8fcffff             lea eax, [ebp - 0x348]
008a8a86: 50                       push eax
008a8a87: ff15c0114000             call dword ptr [0x4011c0]
008a8a8d: 50                       push eax
008a8a8e: ff154c124000             call dword ptr [0x40124c]
008a8a94: d9fa                     fsqrt 
008a8a96: 8d9538fcffff             lea edx, [ebp - 0x3c8]
008a8a9c: 8d4dac                   lea ecx, [ebp - 0x54]
008a8a9f: c78538fcffff05000000     mov dword ptr [ebp - 0x3c8], 5
008a8aa9: d9e8                     fld1 
008a8aab: 833d0070180100           cmp dword ptr [0x1187000], 0
008a8ab2: 7504                     jne 0x8a8ab8
008a8ab4: d9f3                     fpatan 
008a8ab6: eb05                     jmp 0x8a8abd
008a8ab8: e80be7b6ff               call 0x4171c8
008a8abd: dd9d40fcffff             fstp qword ptr [ebp - 0x3c0]
008a8ac3: ffd6                     call esi
008a8ac5: 8d8d80fdffff             lea ecx, [ebp - 0x280]
008a8acb: 51                       push ecx
008a8acc: ff154c124000             call dword ptr [0x40124c]
008a8ad2: 833d0070180100           cmp dword ptr [0x1187000], 0
008a8ad9: 7504                     jne 0x8a8adf
008a8adb: d9f2                     fptan 
008a8add: eb05                     jmp 0x8a8ae4
008a8adf: e8f6e6b6ff               call 0x4171da
008a8ae4: 6800000040               push 0x40000000
008a8ae9: 8d55ac                   lea edx, [ebp - 0x54]
008a8aec: 6a00                     push 0
008a8aee: 52                       push edx
008a8aef: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a8af9: ddd8                     fstp st(0)
008a8afb: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a8b01: ff154c124000             call dword ptr [0x40124c]
008a8b07: 833d0070180100           cmp dword ptr [0x1187000], 0
008a8b0e: 7504                     jne 0x8a8b14
008a8b10: d9f2                     fptan 
008a8b12: eb05                     jmp 0x8a8b19
008a8b14: e8c1e6b6ff               call 0x4171da
008a8b19: 83ec08                   sub esp, 8
008a8b1c: ddd8                     fstp st(0)
008a8b1e: dd1c24                   fstp qword ptr [esp]
008a8b21: ff1548124000             call dword ptr [0x401248]
008a8b27: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a8b2d: 8d45dc                   lea eax, [ebp - 0x24]
008a8b30: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a8b36: 50                       push eax
008a8b37: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a8b3d: 51                       push ecx
008a8b3e: 52                       push edx
008a8b3f: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a8b49: ffd7                     call edi
008a8b4b: 50                       push eax
008a8b4c: 8d8578fcffff             lea eax, [ebp - 0x388]
008a8b52: 68f0741801               push 0x11874f0
008a8b57: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a8b5d: 50                       push eax
008a8b5e: 51                       push ecx
008a8b5f: ffd7                     call edi
008a8b61: 8d9508fdffff             lea edx, [ebp - 0x2f8]
008a8b67: 50                       push eax
008a8b68: 52                       push edx
008a8b69: ff1570124000             call dword ptr [0x401270]
008a8b6f: 50                       push eax
008a8b70: 8d458c                   lea eax, [ebp - 0x74]
008a8b73: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008a8b79: 50                       push eax
008a8b7a: 51                       push ecx
008a8b7b: ff15c0114000             call dword ptr [0x4011c0]
008a8b81: 50                       push eax
008a8b82: ff154c124000             call dword ptr [0x40124c]
008a8b88: d9e8                     fld1 
008a8b8a: 8d9568fcffff             lea edx, [ebp - 0x398]
008a8b90: 8d8d7cffffff             lea ecx, [ebp - 0x84]
008a8b96: 833d0070180100           cmp dword ptr [0x1187000], 0
008a8b9d: 7504                     jne 0x8a8ba3
008a8b9f: d9f3                     fpatan 
008a8ba1: eb05                     jmp 0x8a8ba8
008a8ba3: e820e6b6ff               call 0x4171c8
008a8ba8: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008a8bb2: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008a8bb8: ffd6                     call esi
008a8bba: 8d8d08fdffff             lea ecx, [ebp - 0x2f8]
008a8bc0: ff1524104000             call dword ptr [0x401024]
008a8bc6: 8d957cffffff             lea edx, [ebp - 0x84]
008a8bcc: c78590fcffff00000000     mov dword ptr [ebp - 0x370], 0
008a8bd6: c78588fcffff02800000     mov dword ptr [ebp - 0x378], 0x8002
008a8be0: 52                       push edx
008a8be1: 8d8588fcffff             lea eax, [ebp - 0x378]
008a8be7: 50                       push eax
008a8be8: ff155c124000             call dword ptr [0x40125c]
008a8bee: 6685c0                   test ax, ax
008a8bf1: 0f84f6040000             je 0x8a90ed
008a8bf7: 8b4508                   mov eax, dword ptr [ebp + 8]
008a8bfa: 50                       push eax
008a8bfb: 8b08                     mov ecx, dword ptr [eax]
008a8bfd: ff9134030000             call dword ptr [ecx + 0x334]
008a8c03: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a8c09: 50                       push eax
008a8c0a: 52                       push edx
008a8c0b: ff15e4104000             call dword ptr [0x4010e4]
008a8c11: 8b08                     mov ecx, dword ptr [eax]
008a8c13: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a8c19: 52                       push edx
008a8c1a: 6a00                     push 0
008a8c1c: 50                       push eax
008a8c1d: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a8c23: ff5140                   call dword ptr [ecx + 0x40]
008a8c26: 85c0                     test eax, eax
008a8c28: dbe2                     fnclex 
008a8c2a: 7d15                     jge 0x8a8c41
008a8c2c: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a8c32: 6a40                     push 0x40
008a8c34: 6868214500               push 0x452168
008a8c39: 51                       push ecx
008a8c3a: 50                       push eax
008a8c3b: ff15a0104000             call dword ptr [0x4010a0]
008a8c41: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a8c47: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a8c4d: 898530fdffff             mov dword ptr [ebp - 0x2d0], eax
008a8c53: 6a03                     push 3
008a8c55: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a8c5b: 52                       push edx
008a8c5c: 50                       push eax
008a8c5d: c78540fdffff00000000     mov dword ptr [ebp - 0x2c0], 0
008a8c67: c78528fdffff09000000     mov dword ptr [ebp - 0x2d8], 9
008a8c71: ff159c124000             call dword ptr [0x40129c]
008a8c77: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a8c7d: 8d9588fcffff             lea edx, [ebp - 0x378]
008a8c83: 51                       push ecx
008a8c84: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a8c8a: 52                       push edx
008a8c8b: 50                       push eax
008a8c8c: c78590fcffff00000000     mov dword ptr [ebp - 0x370], 0
008a8c96: c78588fcffff02800000     mov dword ptr [ebp - 0x378], 0x8002
008a8ca0: c78580fcffffae47e17a     mov dword ptr [ebp - 0x380], 0x7ae147ae
008a8caa: c78584fcffff14aeef3f     mov dword ptr [ebp - 0x37c], 0x3fefae14
008a8cb4: c78578fcffff05800000     mov dword ptr [ebp - 0x388], 0x8005
008a8cbe: ff1564124000             call dword ptr [0x401264]
008a8cc4: 8d8d7cffffff             lea ecx, [ebp - 0x84]
008a8cca: 50                       push eax
008a8ccb: 8d55ac                   lea edx, [ebp - 0x54]
008a8cce: 51                       push ecx
008a8ccf: 8d85f8fcffff             lea eax, [ebp - 0x308]
008a8cd5: 52                       push edx
008a8cd6: 50                       push eax
008a8cd7: ff15c0114000             call dword ptr [0x4011c0]
008a8cdd: 8d8d78fcffff             lea ecx, [ebp - 0x388]
008a8ce3: 50                       push eax
008a8ce4: 8d95e8fcffff             lea edx, [ebp - 0x318]
008a8cea: 51                       push ecx
008a8ceb: 52                       push edx
008a8cec: ff153c124000             call dword ptr [0x40123c]
008a8cf2: 50                       push eax
008a8cf3: 8d85d8fcffff             lea eax, [ebp - 0x328]
008a8cf9: 50                       push eax
008a8cfa: ff1598114000             call dword ptr [0x401198]
008a8d00: 50                       push eax
008a8d01: ff1508114000             call dword ptr [0x401108]
008a8d07: 8d8d44fdffff             lea ecx, [ebp - 0x2bc]
008a8d0d: 6689850cfcffff           mov word ptr [ebp - 0x3f4], ax
008a8d14: ff15e8124000             call dword ptr [0x4012e8]
008a8d1a: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a8d20: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a8d26: 51                       push ecx
008a8d27: 52                       push edx
008a8d28: 53                       push ebx
008a8d29: ff1548104000             call dword ptr [0x401048]
008a8d2f: 83c40c                   add esp, 0xc
008a8d32: 6683bd0cfcffff00         cmp word ptr [ebp - 0x3f4], 0
008a8d3a: 0f84ad030000             je 0x8a90ed
008a8d40: baf0741801               mov edx, 0x11874f0
008a8d45: 8d8d6cffffff             lea ecx, [ebp - 0x94]
008a8d4b: ff158c124000             call dword ptr [0x40128c]
008a8d51: 8d9588fcffff             lea edx, [ebp - 0x378]
008a8d57: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
008a8d5d: c78590fcffff713d0ad7     mov dword ptr [ebp - 0x370], 0xd70a3d71
008a8d67: c78594fcffffff69f840     mov dword ptr [ebp - 0x36c], 0x40f869ff
008a8d71: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a8d7b: ffd6                     call esi
008a8d7d: 8d8588fcffff             lea eax, [ebp - 0x378]
008a8d83: 8d4dac                   lea ecx, [ebp - 0x54]
008a8d86: 50                       push eax
008a8d87: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a8d8d: 51                       push ecx
008a8d8e: 52                       push edx
008a8d8f: c78590fcffffae47e17a     mov dword ptr [ebp - 0x370], 0x7ae147ae
008a8d99: c78594fcffff14aeef3f     mov dword ptr [ebp - 0x36c], 0x3fefae14
008a8da3: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a8dad: ffd7                     call edi
008a8daf: 8bd0                     mov edx, eax
008a8db1: 8b4508                   mov eax, dword ptr [ebp + 8]
008a8db4: 8d88d0060000             lea ecx, [eax + 0x6d0]
008a8dba: ffd6                     call esi
008a8dbc: 8d8d6cffffff             lea ecx, [ebp - 0x94]
008a8dc2: 8d955cffffff             lea edx, [ebp - 0xa4]
008a8dc8: 51                       push ecx
008a8dc9: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a8dcf: 52                       push edx
008a8dd0: 50                       push eax
008a8dd1: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a8dd7: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a8ddd: ff1570124000             call dword ptr [0x401270]
008a8de3: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a8de9: 50                       push eax
008a8dea: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008a8df0: 51                       push ecx
008a8df1: 52                       push edx
008a8df2: ff15c0114000             call dword ptr [0x4011c0]
008a8df8: 8bd0                     mov edx, eax
008a8dfa: b9f0741801               mov ecx, 0x11874f0
008a8dff: ffd6                     call esi
008a8e01: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a8e07: ff1524104000             call dword ptr [0x401024]
008a8e0d: 6800000040               push 0x40000000
008a8e12: 8d45ac                   lea eax, [ebp - 0x54]
008a8e15: 6a00                     push 0
008a8e17: 50                       push eax
008a8e18: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a8e1e: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a8e24: ff154c124000             call dword ptr [0x40124c]
008a8e2a: 833d0070180100           cmp dword ptr [0x1187000], 0
008a8e31: 7504                     jne 0x8a8e37
008a8e33: d9f2                     fptan 
008a8e35: eb05                     jmp 0x8a8e3c
008a8e37: e89ee3b6ff               call 0x4171da
008a8e3c: 83ec08                   sub esp, 8
008a8e3f: ddd8                     fstp st(0)
008a8e41: dd1c24                   fstp qword ptr [esp]
008a8e44: ff1548124000             call dword ptr [0x401248]
008a8e4a: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a8e50: 8d8d80fdffff             lea ecx, [ebp - 0x280]
008a8e56: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a8e60: 51                       push ecx
008a8e61: 899d70fcffff             mov dword ptr [ebp - 0x390], ebx
008a8e67: 899d68fcffff             mov dword ptr [ebp - 0x398], ebx
008a8e6d: ff154c124000             call dword ptr [0x40124c]
008a8e73: 833d0070180100           cmp dword ptr [0x1187000], 0
008a8e7a: 7504                     jne 0x8a8e80
008a8e7c: d9f2                     fptan 
008a8e7e: eb05                     jmp 0x8a8e85
008a8e80: e855e3b6ff               call 0x4171da
008a8e85: 8d9588fcffff             lea edx, [ebp - 0x378]
008a8e8b: 68f0741801               push 0x11874f0
008a8e90: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a8e96: 52                       push edx
008a8e97: 50                       push eax
008a8e98: c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
008a8ea2: ddd8                     fstp st(0)
008a8ea4: dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
008a8eaa: ff15d0104000             call dword ptr [0x4010d0]
008a8eb0: 8d8d78fcffff             lea ecx, [ebp - 0x388]
008a8eb6: 50                       push eax
008a8eb7: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008a8ebd: 51                       push ecx
008a8ebe: 52                       push edx
008a8ebf: ffd7                     call edi
008a8ec1: 50                       push eax
008a8ec2: 8d45dc                   lea eax, [ebp - 0x24]
008a8ec5: 8d4ddc                   lea ecx, [ebp - 0x24]
008a8ec8: 50                       push eax
008a8ec9: 8d9568fcffff             lea edx, [ebp - 0x398]
008a8ecf: 51                       push ecx
008a8ed0: 52                       push edx
008a8ed1: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a8ed7: 68f0741801               push 0x11874f0
008a8edc: 50                       push eax
008a8edd: ffd7                     call edi
008a8edf: 8d8d58fcffff             lea ecx, [ebp - 0x3a8]
008a8ee5: 50                       push eax
008a8ee6: 8d95f8fcffff             lea edx, [ebp - 0x308]
008a8eec: 51                       push ecx
008a8eed: 52                       push edx
008a8eee: ffd7                     call edi
008a8ef0: 50                       push eax
008a8ef1: 8d85e8fcffff             lea eax, [ebp - 0x318]
008a8ef7: 50                       push eax
008a8ef8: ff1570124000             call dword ptr [0x401270]
008a8efe: 8d8dd8fcffff             lea ecx, [ebp - 0x328]
008a8f04: 50                       push eax
008a8f05: 51                       push ecx
008a8f06: ffd7                     call edi
008a8f08: 50                       push eax
008a8f09: 8d95c8fcffff             lea edx, [ebp - 0x338]
008a8f0f: 52                       push edx
008a8f10: ff1570124000             call dword ptr [0x401270]
008a8f16: 50                       push eax
008a8f17: ff154c124000             call dword ptr [0x40124c]
008a8f1d: d9fa                     fsqrt 
008a8f1f: 8d9548fcffff             lea edx, [ebp - 0x3b8]
008a8f25: 8d4d8c                   lea ecx, [ebp - 0x74]
008a8f28: c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
008a8f32: dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
008a8f38: ffd6                     call esi
008a8f3a: 8d85c8fcffff             lea eax, [ebp - 0x338]
008a8f40: 8d8de8fcffff             lea ecx, [ebp - 0x318]
008a8f46: 50                       push eax
008a8f47: 51                       push ecx
008a8f48: 53                       push ebx
008a8f49: ff1548104000             call dword ptr [0x401048]
008a8f4f: 83c40c                   add esp, 0xc
008a8f52: 8d9580fdffff             lea edx, [ebp - 0x280]
008a8f58: 52                       push edx
008a8f59: ff154c124000             call dword ptr [0x40124c]
008a8f5f: 833d0070180100           cmp dword ptr [0x1187000], 0
008a8f66: 7504                     jne 0x8a8f6c
008a8f68: d9f2                     fptan 
008a8f6a: eb05                     jmp 0x8a8f71
008a8f6c: e869e2b6ff               call 0x4171da
008a8f71: 6800000040               push 0x40000000
008a8f76: 8d45ac                   lea eax, [ebp - 0x54]
008a8f79: 6a00                     push 0
008a8f7b: 50                       push eax
008a8f7c: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a8f86: ddd8                     fstp st(0)
008a8f88: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a8f8e: ff154c124000             call dword ptr [0x40124c]
008a8f94: 833d0070180100           cmp dword ptr [0x1187000], 0
008a8f9b: 7504                     jne 0x8a8fa1
008a8f9d: d9f2                     fptan 
008a8f9f: eb05                     jmp 0x8a8fa6
008a8fa1: e834e2b6ff               call 0x4171da
008a8fa6: 83ec08                   sub esp, 8
008a8fa9: ddd8                     fstp st(0)
008a8fab: dd1c24                   fstp qword ptr [esp]
008a8fae: ff1548124000             call dword ptr [0x401248]
008a8fb4: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a8fba: 8d4ddc                   lea ecx, [ebp - 0x24]
008a8fbd: 8d9588fcffff             lea edx, [ebp - 0x378]
008a8fc3: 51                       push ecx
008a8fc4: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a8fca: 52                       push edx
008a8fcb: 50                       push eax
008a8fcc: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a8fd6: ffd7                     call edi
008a8fd8: 50                       push eax
008a8fd9: 8d8d78fcffff             lea ecx, [ebp - 0x388]
008a8fdf: 68f0741801               push 0x11874f0
008a8fe4: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008a8fea: 51                       push ecx
008a8feb: 52                       push edx
008a8fec: ffd7                     call edi
008a8fee: 50                       push eax
008a8fef: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a8ff5: 50                       push eax
008a8ff6: ff1570124000             call dword ptr [0x401270]
008a8ffc: 8d4d8c                   lea ecx, [ebp - 0x74]
008a8fff: 50                       push eax
008a9000: 8d95f8fcffff             lea edx, [ebp - 0x308]
008a9006: 51                       push ecx
008a9007: 52                       push edx
008a9008: ff15c0114000             call dword ptr [0x4011c0]
008a900e: 50                       push eax
008a900f: ff154c124000             call dword ptr [0x40124c]
008a9015: d9e8                     fld1 
008a9017: 8b4508                   mov eax, dword ptr [ebp + 8]
008a901a: 8d9568fcffff             lea edx, [ebp - 0x398]
008a9020: 833d0070180100           cmp dword ptr [0x1187000], 0
008a9027: 7504                     jne 0x8a902d
008a9029: d9f3                     fpatan 
008a902b: eb05                     jmp 0x8a9032
008a902d: e896e1b6ff               call 0x4171c8
008a9032: 8d88c0060000             lea ecx, [eax + 0x6c0]
008a9038: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008a9042: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008a9048: ffd6                     call esi
008a904a: 8d8d08fdffff             lea ecx, [ebp - 0x2f8]
008a9050: ff1524104000             call dword ptr [0x401024]
008a9056: 8b4d08                   mov ecx, dword ptr [ebp + 8]
008a9059: 8d81c0060000             lea eax, [ecx + 0x6c0]
008a905f: 50                       push eax
008a9060: 8d81d0060000             lea eax, [ecx + 0x6d0]
008a9066: 50                       push eax
008a9067: ff150c114000             call dword ptr [0x40110c]
008a906d: 6685c0                   test ax, ax
008a9070: baf0741801               mov edx, 0x11874f0
008a9075: 8d8d6cffffff             lea ecx, [ebp - 0x94]
008a907b: 7506                     jne 0x8a9083
008a907d: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
008a9083: ff158c124000             call dword ptr [0x40128c]
008a9089: 68000014c0               push 0xc0140000
008a908e: 6a00                     push 0
008a9090: 6800002440               push 0x40240000
008a9095: 6a00                     push 0
008a9097: ff1548124000             call dword ptr [0x401248]
008a909d: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a90a3: 8d8d6cffffff             lea ecx, [ebp - 0x94]
008a90a9: 8d955cffffff             lea edx, [ebp - 0xa4]
008a90af: 51                       push ecx
008a90b0: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a90b6: 52                       push edx
008a90b7: 50                       push eax
008a90b8: c78588fcffff05800000     mov dword ptr [ebp - 0x378], 0x8005
008a90c2: ff1504104000             call dword ptr [0x401004]
008a90c8: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a90ce: 50                       push eax
008a90cf: 51                       push ecx
008a90d0: ff153c114000             call dword ptr [0x40113c]
008a90d6: 8d9588fcffff             lea edx, [ebp - 0x378]
008a90dc: 50                       push eax
008a90dd: 52                       push edx
008a90de: ff150c114000             call dword ptr [0x40110c]
008a90e4: 6685c0                   test ax, ax
008a90e7: 0f84cffcffff             je 0x8a8dbc
008a90ed: a160771801               mov eax, dword ptr [0x1187760]
008a90f2: 8b0d64771801             mov ecx, dword ptr [0x1187764]
008a90f8: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008a90fe: 8d9588fcffff             lea edx, [ebp - 0x378]
008a9104: 68bc791801               push 0x11879bc
008a9109: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a910f: 52                       push edx
008a9110: 50                       push eax
008a9111: 898d94fcffff             mov dword ptr [ebp - 0x36c], ecx
008a9117: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a9121: ff15c0114000             call dword ptr [0x4011c0]
008a9127: 50                       push eax
008a9128: ff154c124000             call dword ptr [0x40124c]
008a912e: d9fa                     fsqrt 
008a9130: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008a9133: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a913d: 8d9578fcffff             lea edx, [ebp - 0x388]
008a9143: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a9149: 8b4814                   mov ecx, dword ptr [eax + 0x14]
008a914c: c1e104                   shl ecx, 4
008a914f: 898d54fbffff             mov dword ptr [ebp - 0x4ac], ecx
008a9155: 8b480c                   mov ecx, dword ptr [eax + 0xc]
008a9158: 8b8554fbffff             mov eax, dword ptr [ebp - 0x4ac]
008a915e: 2bc8                     sub ecx, eax
008a9160: ffd6                     call esi
008a9162: 8b0dd0721801             mov ecx, dword ptr [0x11872d0]
008a9168: c78528ffffff01000000     mov dword ptr [ebp - 0xd8], 1
008a9172: 898db8fbffff             mov dword ptr [ebp - 0x448], ecx
008a9178: 8b95b8fbffff             mov edx, dword ptr [ebp - 0x448]
008a917e: 8b8528ffffff             mov eax, dword ptr [ebp - 0xd8]
008a9184: 3bc2                     cmp eax, edx
008a9186: 0f8fa1010000             jg 0x8a932d
008a918c: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a9192: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008a9198: 8d9500feffff             lea edx, [ebp - 0x200]
008a919e: 51                       push ecx
008a919f: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a91a5: 52                       push edx
008a91a6: 50                       push eax
008a91a7: c78588fcffff03000000     mov dword ptr [ebp - 0x378], 3
008a91b1: ffd7                     call edi
008a91b3: 8bd0                     mov edx, eax
008a91b5: 8d8da4feffff             lea ecx, [ebp - 0x15c]
008a91bb: ffd6                     call esi
008a91bd: 6800000040               push 0x40000000
008a91c2: 8d4dac                   lea ecx, [ebp - 0x54]
008a91c5: 6a00                     push 0
008a91c7: 51                       push ecx
008a91c8: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a91ce: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a91d4: ff154c124000             call dword ptr [0x40124c]
008a91da: 833d0070180100           cmp dword ptr [0x1187000], 0
008a91e1: 7504                     jne 0x8a91e7
008a91e3: d9f2                     fptan 
008a91e5: eb05                     jmp 0x8a91ec
008a91e7: e8eedfb6ff               call 0x4171da
008a91ec: 83ec08                   sub esp, 8
008a91ef: ddd8                     fstp st(0)
008a91f1: dd1c24                   fstp qword ptr [esp]
008a91f4: ff1548124000             call dword ptr [0x401248]
008a91fa: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a9200: 8d9580fdffff             lea edx, [ebp - 0x280]
008a9206: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a9210: 52                       push edx
008a9211: 899d70fcffff             mov dword ptr [ebp - 0x390], ebx
008a9217: 899d68fcffff             mov dword ptr [ebp - 0x398], ebx
008a921d: ff154c124000             call dword ptr [0x40124c]
008a9223: 833d0070180100           cmp dword ptr [0x1187000], 0
008a922a: 7504                     jne 0x8a9230
008a922c: d9f2                     fptan 
008a922e: eb05                     jmp 0x8a9235
008a9230: e8a5dfb6ff               call 0x4171da
008a9235: 8d85a4feffff             lea eax, [ebp - 0x15c]
008a923b: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a9241: 50                       push eax
008a9242: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a9248: 51                       push ecx
008a9249: 52                       push edx
008a924a: c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
008a9254: ddd8                     fstp st(0)
008a9256: dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
008a925c: ff15d0104000             call dword ptr [0x4010d0]
008a9262: 50                       push eax
008a9263: 8d8578fcffff             lea eax, [ebp - 0x388]
008a9269: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a926f: 50                       push eax
008a9270: 51                       push ecx
008a9271: ffd7                     call edi
008a9273: 50                       push eax
008a9274: 8d55dc                   lea edx, [ebp - 0x24]
008a9277: 8d45dc                   lea eax, [ebp - 0x24]
008a927a: 52                       push edx
008a927b: 8d8d68fcffff             lea ecx, [ebp - 0x398]
008a9281: 50                       push eax
008a9282: 8d95a4feffff             lea edx, [ebp - 0x15c]
008a9288: 51                       push ecx
008a9289: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a928f: 52                       push edx
008a9290: 50                       push eax
008a9291: ffd7                     call edi
008a9293: 8d8d58fcffff             lea ecx, [ebp - 0x3a8]
008a9299: 50                       push eax
008a929a: 8d95f8fcffff             lea edx, [ebp - 0x308]
008a92a0: 51                       push ecx
008a92a1: 52                       push edx
008a92a2: ffd7                     call edi
008a92a4: 50                       push eax
008a92a5: 8d85e8fcffff             lea eax, [ebp - 0x318]
008a92ab: 50                       push eax
008a92ac: ff1570124000             call dword ptr [0x401270]
008a92b2: 8d8dd8fcffff             lea ecx, [ebp - 0x328]
008a92b8: 50                       push eax
008a92b9: 51                       push ecx
008a92ba: ffd7                     call edi
008a92bc: 8d95c8fcffff             lea edx, [ebp - 0x338]
008a92c2: 50                       push eax
008a92c3: 52                       push edx
008a92c4: ff1570124000             call dword ptr [0x401270]
008a92ca: 50                       push eax
008a92cb: ff154c124000             call dword ptr [0x40124c]
008a92d1: d9fa                     fsqrt 
008a92d3: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008a92d6: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a92dc: dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
008a92e2: c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
008a92ec: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008a92ef: 8d9548fcffff             lea edx, [ebp - 0x3b8]
008a92f5: c1e104                   shl ecx, 4
008a92f8: 03480c                   add ecx, dword ptr [eax + 0xc]
008a92fb: ffd6                     call esi
008a92fd: 8d85c8fcffff             lea eax, [ebp - 0x338]
008a9303: 8d8de8fcffff             lea ecx, [ebp - 0x318]
008a9309: 50                       push eax
008a930a: 51                       push ecx
008a930b: 53                       push ebx
008a930c: ff1548104000             call dword ptr [0x401048]
008a9312: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a9318: b801000000               mov eax, 1
008a931d: 83c40c                   add esp, 0xc
008a9320: 03c8                     add ecx, eax
008a9322: 898d28ffffff             mov dword ptr [ebp - 0xd8], ecx
008a9328: e94bfeffff               jmp 0x8a9178
008a932d: 8d9588fcffff             lea edx, [ebp - 0x378]
008a9333: 8d8dc0fdffff             lea ecx, [ebp - 0x240]
008a9339: c78590fcffff00000000     mov dword ptr [ebp - 0x370], 0
008a9343: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a9349: ffd6                     call esi
008a934b: 6683bd24ffffff00         cmp word ptr [ebp - 0xdc], 0
008a9353: 0f84d01c0000             je 0x8ab029
008a9359: 8d95b4feffff             lea edx, [ebp - 0x14c]
008a935f: b9cc791801               mov ecx, 0x11879cc
008a9364: ff158c124000             call dword ptr [0x40128c]
008a936a: e9ba1c0000               jmp 0x8ab029
008a936f: 8b95f0fbffff             mov edx, dword ptr [ebp - 0x410]
008a9375: 52                       push edx
008a9376: 6894834500               push 0x458394
008a937b: ff1544114000             call dword ptr [0x401144]
008a9381: 85c0                     test eax, eax
008a9383: 0f8564070000             jne 0x8a9aed
008a9389: 8b4508                   mov eax, dword ptr [ebp + 8]
008a938c: 50                       push eax
008a938d: 8b08                     mov ecx, dword ptr [eax]
008a938f: ff9134030000             call dword ptr [ecx + 0x334]
008a9395: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a939b: 50                       push eax
008a939c: 52                       push edx
008a939d: ff15e4104000             call dword ptr [0x4010e4]
008a93a3: 8b08                     mov ecx, dword ptr [eax]
008a93a5: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a93ab: 52                       push edx
008a93ac: 6a0b                     push 0xb
008a93ae: 50                       push eax
008a93af: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a93b5: ff5140                   call dword ptr [ecx + 0x40]
008a93b8: 85c0                     test eax, eax
008a93ba: dbe2                     fnclex 
008a93bc: 7d15                     jge 0x8a93d3
008a93be: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a93c4: 6a40                     push 0x40
008a93c6: 6868214500               push 0x452168
008a93cb: 51                       push ecx
008a93cc: 50                       push eax
008a93cd: ff15a0104000             call dword ptr [0x4010a0]
008a93d3: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a93d9: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a93df: 51                       push ecx
008a93e0: 50                       push eax
008a93e1: 8b10                     mov edx, dword ptr [eax]
008a93e3: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a93e9: ff92a0000000             call dword ptr [edx + 0xa0]
008a93ef: 85c0                     test eax, eax
008a93f1: dbe2                     fnclex 
008a93f3: 7d18                     jge 0x8a940d
008a93f5: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a93fb: 68a0000000               push 0xa0
008a9400: 68dc324500               push 0x4532dc
008a9405: 52                       push edx
008a9406: 50                       push eax
008a9407: ff15a0104000             call dword ptr [0x4010a0]
008a940d: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a9413: 50                       push eax
008a9414: ff1514124000             call dword ptr [0x401214]
008a941a: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a9420: 8d9588fcffff             lea edx, [ebp - 0x378]
008a9426: 8d8dc4feffff             lea ecx, [ebp - 0x13c]
008a942c: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a9436: ffd6                     call esi
008a9438: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a943e: ff15ec124000             call dword ptr [0x4012ec]
008a9444: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a944a: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a9450: 51                       push ecx
008a9451: 52                       push edx
008a9452: 53                       push ebx
008a9453: ff1560104000             call dword ptr [0x401060]
008a9459: a160771801               mov eax, dword ptr [0x1187760]
008a945e: 8b0d64771801             mov ecx, dword ptr [0x1187764]
008a9464: 83c40c                   add esp, 0xc
008a9467: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008a946d: 8d9588fcffff             lea edx, [ebp - 0x378]
008a9473: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a9479: 68bc791801               push 0x11879bc
008a947e: 52                       push edx
008a947f: 50                       push eax
008a9480: 898d94fcffff             mov dword ptr [ebp - 0x36c], ecx
008a9486: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a9490: ff15c0114000             call dword ptr [0x4011c0]
008a9496: 50                       push eax
008a9497: ff154c124000             call dword ptr [0x40124c]
008a949d: d9fa                     fsqrt 
008a949f: 8d9578fcffff             lea edx, [ebp - 0x388]
008a94a5: 8d4ddc                   lea ecx, [ebp - 0x24]
008a94a8: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a94b2: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a94b8: ffd6                     call esi
008a94ba: 8b0d60771801             mov ecx, dword ptr [0x1187760]
008a94c0: 8b1564771801             mov edx, dword ptr [0x1187764]
008a94c6: 898d90fcffff             mov dword ptr [ebp - 0x370], ecx
008a94cc: 8d8588fcffff             lea eax, [ebp - 0x378]
008a94d2: 68cc791801               push 0x11879cc
008a94d7: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a94dd: 50                       push eax
008a94de: 51                       push ecx
008a94df: 899594fcffff             mov dword ptr [ebp - 0x36c], edx
008a94e5: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a94ef: ff15c0114000             call dword ptr [0x4011c0]
008a94f5: 50                       push eax
008a94f6: ff154c124000             call dword ptr [0x40124c]
008a94fc: d9fa                     fsqrt 
008a94fe: 8d9578fcffff             lea edx, [ebp - 0x388]
008a9504: 8d4d8c                   lea ecx, [ebp - 0x74]
008a9507: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a9511: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a9517: ffd6                     call esi
008a9519: 8d558c                   lea edx, [ebp - 0x74]
008a951c: 8d45dc                   lea eax, [ebp - 0x24]
008a951f: 52                       push edx
008a9520: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a9526: 50                       push eax
008a9527: 51                       push ecx
008a9528: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a952e: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a9534: 899d80fcffff             mov dword ptr [ebp - 0x380], ebx
008a953a: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008a9540: ff1504104000             call dword ptr [0x401004]
008a9546: 50                       push eax
008a9547: 8d9588fcffff             lea edx, [ebp - 0x378]
008a954d: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a9553: 52                       push edx
008a9554: 50                       push eax
008a9555: ff15d0104000             call dword ptr [0x4010d0]
008a955b: 50                       push eax
008a955c: 8d8d78fcffff             lea ecx, [ebp - 0x388]
008a9562: 68f0741801               push 0x11874f0
008a9567: 8d9508fdffff             lea edx, [ebp - 0x2f8]
008a956d: 51                       push ecx
008a956e: 52                       push edx
008a956f: ff15d0104000             call dword ptr [0x4010d0]
008a9575: 50                       push eax
008a9576: 8d85f8fcffff             lea eax, [ebp - 0x308]
008a957c: 50                       push eax
008a957d: ff1570124000             call dword ptr [0x401270]
008a9583: 50                       push eax
008a9584: ff154c124000             call dword ptr [0x40124c]
008a958a: d9fa                     fsqrt 
008a958c: 8d9568fcffff             lea edx, [ebp - 0x398]
008a9592: 8d8da4feffff             lea ecx, [ebp - 0x15c]
008a9598: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008a95a2: 833d0070180100           cmp dword ptr [0x1187000], 0
008a95a9: 7508                     jne 0x8a95b3
008a95ab: dc3550144000             fdiv qword ptr [0x401450]
008a95b1: eb11                     jmp 0x8a95c4
008a95b3: ff3554144000             push dword ptr [0x401454]
008a95b9: ff3550144000             push dword ptr [0x401450]
008a95bf: e8e0dbb6ff               call 0x4171a4
008a95c4: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008a95ca: ffd6                     call esi
008a95cc: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008a95d2: ff1524104000             call dword ptr [0x401024]
008a95d8: 8d8dc4feffff             lea ecx, [ebp - 0x13c]
008a95de: 8d9588fcffff             lea edx, [ebp - 0x378]
008a95e4: 51                       push ecx
008a95e5: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a95eb: 52                       push edx
008a95ec: 50                       push eax
008a95ed: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a95f3: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a95f9: 899d80fcffff             mov dword ptr [ebp - 0x380], ebx
008a95ff: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008a9605: ff15d0104000             call dword ptr [0x4010d0]
008a960b: 8d8da4feffff             lea ecx, [ebp - 0x15c]
008a9611: 50                       push eax
008a9612: 8d9578fcffff             lea edx, [ebp - 0x388]
008a9618: 51                       push ecx
008a9619: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a961f: 52                       push edx
008a9620: 50                       push eax
008a9621: ff15d0104000             call dword ptr [0x4010d0]
008a9627: 8d8d08fdffff             lea ecx, [ebp - 0x2f8]
008a962d: 50                       push eax
008a962e: 51                       push ecx
008a962f: ff1504104000             call dword ptr [0x401004]
008a9635: 50                       push eax
008a9636: ff154c124000             call dword ptr [0x40124c]
008a963c: d9fa                     fsqrt 
008a963e: 8d9568fcffff             lea edx, [ebp - 0x398]
008a9644: 8d8d74feffff             lea ecx, [ebp - 0x18c]
008a964a: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008a9654: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008a965a: ffd6                     call esi
008a965c: 8d558c                   lea edx, [ebp - 0x74]
008a965f: 8d45dc                   lea eax, [ebp - 0x24]
008a9662: 52                       push edx
008a9663: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a9669: 50                       push eax
008a966a: 51                       push ecx
008a966b: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a9671: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a9677: ff1504104000             call dword ptr [0x401004]
008a967d: 50                       push eax
008a967e: 8d9588fcffff             lea edx, [ebp - 0x378]
008a9684: 8d85a4feffff             lea eax, [ebp - 0x15c]
008a968a: 52                       push edx
008a968b: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a9691: 50                       push eax
008a9692: 51                       push ecx
008a9693: ffd7                     call edi
008a9695: 8d9508fdffff             lea edx, [ebp - 0x2f8]
008a969b: 50                       push eax
008a969c: 52                       push edx
008a969d: ff15c0114000             call dword ptr [0x4011c0]
008a96a3: 50                       push eax
008a96a4: 8d8574feffff             lea eax, [ebp - 0x18c]
008a96aa: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008a96b0: 50                       push eax
008a96b1: 51                       push ecx
008a96b2: ffd7                     call edi
008a96b4: 8bd0                     mov edx, eax
008a96b6: 8d8df0fdffff             lea ecx, [ebp - 0x210]
008a96bc: ffd6                     call esi
008a96be: 8d9588fcffff             lea edx, [ebp - 0x378]
008a96c4: 68f0741801               push 0x11874f0
008a96c9: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a96cf: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a96d5: 52                       push edx
008a96d6: 8d85a4feffff             lea eax, [ebp - 0x15c]
008a96dc: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a96e2: 50                       push eax
008a96e3: 51                       push ecx
008a96e4: ffd7                     call edi
008a96e6: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008a96ec: 50                       push eax
008a96ed: 52                       push edx
008a96ee: ff15c0114000             call dword ptr [0x4011c0]
008a96f4: 50                       push eax
008a96f5: 8d8574feffff             lea eax, [ebp - 0x18c]
008a96fb: 8d8d08fdffff             lea ecx, [ebp - 0x2f8]
008a9701: 50                       push eax
008a9702: 51                       push ecx
008a9703: ffd7                     call edi
008a9705: 8bd0                     mov edx, eax
008a9707: 8d8db0fdffff             lea ecx, [ebp - 0x250]
008a970d: ffd6                     call esi
008a970f: 8b5508                   mov edx, dword ptr [ebp + 8]
008a9712: 8d8588fcffff             lea eax, [ebp - 0x378]
008a9718: 68f0741801               push 0x11874f0
008a971d: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a9723: 81c2c0060000             add edx, 0x6c0
008a9729: 50                       push eax
008a972a: 51                       push ecx
008a972b: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a9731: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a9737: 89956cfbffff             mov dword ptr [ebp - 0x494], edx
008a973d: ff15c0114000             call dword ptr [0x4011c0]
008a9743: 50                       push eax
008a9744: 8d95f0fdffff             lea edx, [ebp - 0x210]
008a974a: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a9750: 52                       push edx
008a9751: 50                       push eax
008a9752: ff1504104000             call dword ptr [0x401004]
008a9758: 8b8d6cfbffff             mov ecx, dword ptr [ebp - 0x494]
008a975e: 8bd0                     mov edx, eax
008a9760: ffd6                     call esi
008a9762: 8b4d08                   mov ecx, dword ptr [ebp + 8]
008a9765: 8d55dc                   lea edx, [ebp - 0x24]
008a9768: 81c190070000             add ecx, 0x790
008a976e: 8d458c                   lea eax, [ebp - 0x74]
008a9771: 898d50fbffff             mov dword ptr [ebp - 0x4b0], ecx
008a9777: 52                       push edx
008a9778: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a977e: 50                       push eax
008a977f: 51                       push ecx
008a9780: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a9786: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a978c: ff1570124000             call dword ptr [0x401270]
008a9792: 50                       push eax
008a9793: 8d9588fcffff             lea edx, [ebp - 0x378]
008a9799: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a979f: 52                       push edx
008a97a0: 50                       push eax
008a97a1: ff15c0114000             call dword ptr [0x4011c0]
008a97a7: 8d8db0fdffff             lea ecx, [ebp - 0x250]
008a97ad: 50                       push eax
008a97ae: 8d9508fdffff             lea edx, [ebp - 0x2f8]
008a97b4: 51                       push ecx
008a97b5: 52                       push edx
008a97b6: ff1570124000             call dword ptr [0x401270]
008a97bc: 8b8d50fbffff             mov ecx, dword ptr [ebp - 0x4b0]
008a97c2: 8bd0                     mov edx, eax
008a97c4: ffd6                     call esi
008a97c6: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a97cc: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a97d2: 50                       push eax
008a97d3: 51                       push ecx
008a97d4: 53                       push ebx
008a97d5: ff1548104000             call dword ptr [0x401048]
008a97db: 83c40c                   add esp, 0xc
008a97de: 8d558c                   lea edx, [ebp - 0x74]
008a97e1: 8d45dc                   lea eax, [ebp - 0x24]
008a97e4: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a97ea: 68f0741801               push 0x11874f0
008a97ef: 52                       push edx
008a97f0: 50                       push eax
008a97f1: 51                       push ecx
008a97f2: ff1504104000             call dword ptr [0x401004]
008a97f8: 50                       push eax
008a97f9: ff1500104000             call dword ptr [0x401000]
008a97ff: 6685c0                   test ax, ax
008a9802: 8d9578fcffff             lea edx, [ebp - 0x388]
008a9808: 8d85a4feffff             lea eax, [ebp - 0x15c]
008a980e: 52                       push edx
008a980f: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a9815: 50                       push eax
008a9816: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a981c: 51                       push ecx
008a981d: 899d80fcffff             mov dword ptr [ebp - 0x380], ebx
008a9823: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008a9829: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a982f: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a9835: 52                       push edx
008a9836: 742f                     je 0x8a9867
008a9838: ff15d0104000             call dword ptr [0x4010d0]
008a983e: 50                       push eax
008a983f: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a9845: 50                       push eax
008a9846: ffd7                     call edi
008a9848: 8d4d8c                   lea ecx, [ebp - 0x74]
008a984b: 50                       push eax
008a984c: 8d55dc                   lea edx, [ebp - 0x24]
008a984f: 51                       push ecx
008a9850: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a9856: 52                       push edx
008a9857: 50                       push eax
008a9858: ff1504104000             call dword ptr [0x401004]
008a985e: 50                       push eax
008a985f: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008a9865: eb1c                     jmp 0x8a9883
008a9867: ff15d0104000             call dword ptr [0x4010d0]
008a986d: 50                       push eax
008a986e: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a9874: 50                       push eax
008a9875: ffd7                     call edi
008a9877: 50                       push eax
008a9878: 68f0741801               push 0x11874f0
008a987d: 8d8d08fdffff             lea ecx, [ebp - 0x2f8]
008a9883: 51                       push ecx
008a9884: ff15c0114000             call dword ptr [0x4011c0]
008a988a: 8bd0                     mov edx, eax
008a988c: 8d8dd4feffff             lea ecx, [ebp - 0x12c]
008a9892: ffd6                     call esi
008a9894: 8d95c4feffff             lea edx, [ebp - 0x13c]
008a989a: 8d8588fcffff             lea eax, [ebp - 0x378]
008a98a0: 52                       push edx
008a98a1: 8d8dd4feffff             lea ecx, [ebp - 0x12c]
008a98a7: 50                       push eax
008a98a8: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a98ae: 51                       push ecx
008a98af: 52                       push edx
008a98b0: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a98b6: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a98bc: ffd7                     call edi
008a98be: 50                       push eax
008a98bf: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a98c5: 50                       push eax
008a98c6: ff15c0114000             call dword ptr [0x4011c0]
008a98cc: 8bd0                     mov edx, eax
008a98ce: b94c781801               mov ecx, 0x118784c
008a98d3: ffd6                     call esi
008a98d5: 8b0dd0721801             mov ecx, dword ptr [0x11872d0]
008a98db: c78528ffffff01000000     mov dword ptr [ebp - 0xd8], 1
008a98e5: 898db0fbffff             mov dword ptr [ebp - 0x450], ecx
008a98eb: 8b9528ffffff             mov edx, dword ptr [ebp - 0xd8]
008a98f1: 8b85b0fbffff             mov eax, dword ptr [ebp - 0x450]
008a98f7: 3bd0                     cmp edx, eax
008a98f9: 0f8f6b010000             jg 0x8a9a6a
008a98ff: 8bc2                     mov eax, edx
008a9901: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a9907: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008a990d: 8d9500feffff             lea edx, [ebp - 0x200]
008a9913: 51                       push ecx
008a9914: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a991a: 52                       push edx
008a991b: 50                       push eax
008a991c: c78588fcffff03000000     mov dword ptr [ebp - 0x378], 3
008a9926: ffd7                     call edi
008a9928: 8bd0                     mov edx, eax
008a992a: 8d8da4feffff             lea ecx, [ebp - 0x15c]
008a9930: ffd6                     call esi
008a9932: 8b956cfbffff             mov edx, dword ptr [ebp - 0x494]
008a9938: 8d8da4feffff             lea ecx, [ebp - 0x15c]
008a993e: 51                       push ecx
008a993f: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a9945: 52                       push edx
008a9946: 50                       push eax
008a9947: ff1504104000             call dword ptr [0x401004]
008a994d: 8d8dc4feffff             lea ecx, [ebp - 0x13c]
008a9953: 50                       push eax
008a9954: 51                       push ecx
008a9955: ff1500104000             call dword ptr [0x401000]
008a995b: 6685c0                   test ax, ax
008a995e: 7436                     je 0x8a9996
008a9960: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008a9963: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a9969: 8b9550fbffff             mov edx, dword ptr [ebp - 0x4b0]
008a996f: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008a9972: c1e104                   shl ecx, 4
008a9975: 03480c                   add ecx, dword ptr [eax + 0xc]
008a9978: ff158c124000             call dword ptr [0x40128c]
008a997e: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a9984: b801000000               mov eax, 1
008a9989: 03c8                     add ecx, eax
008a998b: 898d28ffffff             mov dword ptr [ebp - 0xd8], ecx
008a9991: e955ffffff               jmp 0x8a98eb
008a9996: 8d95c4feffff             lea edx, [ebp - 0x13c]
008a999c: 8d8588fcffff             lea eax, [ebp - 0x378]
008a99a2: 52                       push edx
008a99a3: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a99a9: 50                       push eax
008a99aa: 51                       push ecx
008a99ab: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a99b1: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a99b7: 899d80fcffff             mov dword ptr [ebp - 0x380], ebx
008a99bd: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008a99c3: ff15d0104000             call dword ptr [0x4010d0]
008a99c9: 50                       push eax
008a99ca: 8b856cfbffff             mov eax, dword ptr [ebp - 0x494]
008a99d0: 8d95a4feffff             lea edx, [ebp - 0x15c]
008a99d6: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a99dc: 52                       push edx
008a99dd: 50                       push eax
008a99de: 51                       push ecx
008a99df: ff1504104000             call dword ptr [0x401004]
008a99e5: 50                       push eax
008a99e6: 8d9578fcffff             lea edx, [ebp - 0x388]
008a99ec: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a99f2: 52                       push edx
008a99f3: 50                       push eax
008a99f4: ff15d0104000             call dword ptr [0x4010d0]
008a99fa: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008a9a00: 50                       push eax
008a9a01: 51                       push ecx
008a9a02: ff1504104000             call dword ptr [0x401004]
008a9a08: 50                       push eax
008a9a09: ff154c124000             call dword ptr [0x40124c]
008a9a0f: d9fa                     fsqrt 
008a9a11: 8b9550fbffff             mov edx, dword ptr [ebp - 0x4b0]
008a9a17: 8d8568fcffff             lea eax, [ebp - 0x398]
008a9a1d: 52                       push edx
008a9a1e: 8d8de8fcffff             lea ecx, [ebp - 0x318]
008a9a24: 50                       push eax
008a9a25: 51                       push ecx
008a9a26: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008a9a30: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008a9a36: ff1504104000             call dword ptr [0x401004]
008a9a3c: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a9a42: 8bd0                     mov edx, eax
008a9a44: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008a9a47: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008a9a4a: c1e104                   shl ecx, 4
008a9a4d: 03480c                   add ecx, dword ptr [eax + 0xc]
008a9a50: ffd6                     call esi
008a9a52: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008a9a58: b801000000               mov eax, 1
008a9a5d: 03c8                     add ecx, eax
008a9a5f: 898d28ffffff             mov dword ptr [ebp - 0xd8], ecx
008a9a65: e981feffff               jmp 0x8a98eb
008a9a6a: 66833da074180100         cmp word ptr [0x11874a0], 0
008a9a72: 751b                     jne 0x8a9a8f
008a9a74: c78590fcffff00000000     mov dword ptr [ebp - 0x370], 0
008a9a7e: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a9a84: 8d9588fcffff             lea edx, [ebp - 0x378]
008a9a8a: e992150000               jmp 0x8ab021
008a9a8f: 8d9588fcffff             lea edx, [ebp - 0x378]
008a9a95: 684c781801               push 0x118784c
008a9a9a: 52                       push edx
008a9a9b: c78590fcffff01000000     mov dword ptr [ebp - 0x370], 1
008a9aa5: c78588fcffff02800000     mov dword ptr [ebp - 0x378], 0x8002
008a9aaf: ff150c114000             call dword ptr [0x40110c]
008a9ab5: 6685c0                   test ax, ax
008a9ab8: c78590fcffff01000000     mov dword ptr [ebp - 0x370], 1
008a9ac2: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a9ac8: 740b                     je 0x8a9ad5
008a9aca: 8d9588fcffff             lea edx, [ebp - 0x378]
008a9ad0: e94c150000               jmp 0x8ab021
008a9ad5: 8d8588fcffff             lea eax, [ebp - 0x378]
008a9adb: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a9ae1: 50                       push eax
008a9ae2: 684c781801               push 0x118784c
008a9ae7: 51                       push ecx
008a9ae8: e92c150000               jmp 0x8ab019
008a9aed: 8b95f0fbffff             mov edx, dword ptr [ebp - 0x410]
008a9af3: 52                       push edx
008a9af4: 68a0834500               push 0x4583a0
008a9af9: ff1544114000             call dword ptr [0x401144]
008a9aff: 85c0                     test eax, eax
008a9b01: 0f8534070000             jne 0x8aa23b
008a9b07: 8b4508                   mov eax, dword ptr [ebp + 8]
008a9b0a: 50                       push eax
008a9b0b: 8b08                     mov ecx, dword ptr [eax]
008a9b0d: ff9134030000             call dword ptr [ecx + 0x334]
008a9b13: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a9b19: 50                       push eax
008a9b1a: 52                       push edx
008a9b1b: ff15e4104000             call dword ptr [0x4010e4]
008a9b21: 8b08                     mov ecx, dword ptr [eax]
008a9b23: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a9b29: 52                       push edx
008a9b2a: 6a07                     push 7
008a9b2c: 50                       push eax
008a9b2d: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a9b33: ff5140                   call dword ptr [ecx + 0x40]
008a9b36: 85c0                     test eax, eax
008a9b38: dbe2                     fnclex 
008a9b3a: 7d15                     jge 0x8a9b51
008a9b3c: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a9b42: 6a40                     push 0x40
008a9b44: 6868214500               push 0x452168
008a9b49: 51                       push ecx
008a9b4a: 50                       push eax
008a9b4b: ff15a0104000             call dword ptr [0x4010a0]
008a9b51: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a9b57: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a9b5d: 51                       push ecx
008a9b5e: 50                       push eax
008a9b5f: 8b10                     mov edx, dword ptr [eax]
008a9b61: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a9b67: ff92a0000000             call dword ptr [edx + 0xa0]
008a9b6d: 85c0                     test eax, eax
008a9b6f: dbe2                     fnclex 
008a9b71: 7d18                     jge 0x8a9b8b
008a9b73: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a9b79: 68a0000000               push 0xa0
008a9b7e: 68dc324500               push 0x4532dc
008a9b83: 52                       push edx
008a9b84: 50                       push eax
008a9b85: ff15a0104000             call dword ptr [0x4010a0]
008a9b8b: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a9b91: 50                       push eax
008a9b92: ff1514124000             call dword ptr [0x401214]
008a9b98: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a9b9e: 8d9588fcffff             lea edx, [ebp - 0x378]
008a9ba4: 8d8df4feffff             lea ecx, [ebp - 0x10c]
008a9baa: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a9bb4: ffd6                     call esi
008a9bb6: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a9bbc: ff15ec124000             call dword ptr [0x4012ec]
008a9bc2: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a9bc8: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a9bce: 51                       push ecx
008a9bcf: 52                       push edx
008a9bd0: 53                       push ebx
008a9bd1: ff1560104000             call dword ptr [0x401060]
008a9bd7: 8b4508                   mov eax, dword ptr [ebp + 8]
008a9bda: 83c40c                   add esp, 0xc
008a9bdd: 8b08                     mov ecx, dword ptr [eax]
008a9bdf: 50                       push eax
008a9be0: ff9134030000             call dword ptr [ecx + 0x334]
008a9be6: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a9bec: 50                       push eax
008a9bed: 52                       push edx
008a9bee: ff15e4104000             call dword ptr [0x4010e4]
008a9bf4: 8b08                     mov ecx, dword ptr [eax]
008a9bf6: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008a9bfc: 52                       push edx
008a9bfd: 6a0b                     push 0xb
008a9bff: 50                       push eax
008a9c00: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008a9c06: ff5140                   call dword ptr [ecx + 0x40]
008a9c09: 85c0                     test eax, eax
008a9c0b: dbe2                     fnclex 
008a9c0d: 7d15                     jge 0x8a9c24
008a9c0f: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008a9c15: 6a40                     push 0x40
008a9c17: 6868214500               push 0x452168
008a9c1c: 51                       push ecx
008a9c1d: 50                       push eax
008a9c1e: ff15a0104000             call dword ptr [0x4010a0]
008a9c24: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008a9c2a: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a9c30: 51                       push ecx
008a9c31: 50                       push eax
008a9c32: 8b10                     mov edx, dword ptr [eax]
008a9c34: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008a9c3a: ff92a0000000             call dword ptr [edx + 0xa0]
008a9c40: 85c0                     test eax, eax
008a9c42: dbe2                     fnclex 
008a9c44: 7d18                     jge 0x8a9c5e
008a9c46: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008a9c4c: 68a0000000               push 0xa0
008a9c51: 68dc324500               push 0x4532dc
008a9c56: 52                       push edx
008a9c57: 50                       push eax
008a9c58: ff15a0104000             call dword ptr [0x4010a0]
008a9c5e: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008a9c64: 50                       push eax
008a9c65: ff1514124000             call dword ptr [0x401214]
008a9c6b: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a9c71: 8d9588fcffff             lea edx, [ebp - 0x378]
008a9c77: 8d8d84feffff             lea ecx, [ebp - 0x17c]
008a9c7d: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a9c87: ffd6                     call esi
008a9c89: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008a9c8f: ff15ec124000             call dword ptr [0x4012ec]
008a9c95: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008a9c9b: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008a9ca1: 51                       push ecx
008a9ca2: 52                       push edx
008a9ca3: 53                       push ebx
008a9ca4: ff1560104000             call dword ptr [0x401060]
008a9caa: dd0560771801             fld qword ptr [0x1187760]
008a9cb0: dc0da8154000             fmul qword ptr [0x4015a8]
008a9cb6: 83c40c                   add esp, 0xc
008a9cb9: 8d8588fcffff             lea eax, [ebp - 0x378]
008a9cbf: 8d8df4feffff             lea ecx, [ebp - 0x10c]
008a9cc5: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a9ccb: 50                       push eax
008a9ccc: 51                       push ecx
008a9ccd: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a9cd3: 52                       push edx
008a9cd4: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a9cde: ffd7                     call edi
008a9ce0: 50                       push eax
008a9ce1: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008a9ce7: 6824701801               push 0x1187024
008a9cec: 50                       push eax
008a9ced: ff15c0114000             call dword ptr [0x4011c0]
008a9cf3: 8bd0                     mov edx, eax
008a9cf5: b9a8741801               mov ecx, 0x11874a8
008a9cfa: ffd6                     call esi
008a9cfc: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a9d02: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a9d08: 51                       push ecx
008a9d09: 68a8741801               push 0x11874a8
008a9d0e: 52                       push edx
008a9d0f: c78590fcffff04000000     mov dword ptr [ebp - 0x370], 4
008a9d19: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a9d1f: ff15c0114000             call dword ptr [0x4011c0]
008a9d25: 50                       push eax
008a9d26: 8d8584feffff             lea eax, [ebp - 0x17c]
008a9d2c: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a9d32: 50                       push eax
008a9d33: 51                       push ecx
008a9d34: ffd7                     call edi
008a9d36: 8bd0                     mov edx, eax
008a9d38: 8d8d60fdffff             lea ecx, [ebp - 0x2a0]
008a9d3e: ffd6                     call esi
008a9d40: 8b1560771801             mov edx, dword ptr [0x1187760]
008a9d46: a164771801               mov eax, dword ptr [0x1187764]
008a9d4b: 899590fcffff             mov dword ptr [ebp - 0x370], edx
008a9d51: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a9d57: 68bc791801               push 0x11879bc
008a9d5c: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a9d62: 51                       push ecx
008a9d63: 52                       push edx
008a9d64: 898594fcffff             mov dword ptr [ebp - 0x36c], eax
008a9d6a: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a9d74: ff15c0114000             call dword ptr [0x4011c0]
008a9d7a: 50                       push eax
008a9d7b: ff154c124000             call dword ptr [0x40124c]
008a9d81: d9fa                     fsqrt 
008a9d83: 8d9578fcffff             lea edx, [ebp - 0x388]
008a9d89: 8d4ddc                   lea ecx, [ebp - 0x24]
008a9d8c: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a9d96: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a9d9c: ffd6                     call esi
008a9d9e: 8d8560fdffff             lea eax, [ebp - 0x2a0]
008a9da4: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a9daa: 50                       push eax
008a9dab: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a9db1: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a9db7: 899d80fcffff             mov dword ptr [ebp - 0x380], ebx
008a9dbd: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008a9dc3: 51                       push ecx
008a9dc4: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008a9dca: 52                       push edx
008a9dcb: ff15d0104000             call dword ptr [0x4010d0]
008a9dd1: 50                       push eax
008a9dd2: 8d45dc                   lea eax, [ebp - 0x24]
008a9dd5: 8d8d78fcffff             lea ecx, [ebp - 0x388]
008a9ddb: 50                       push eax
008a9ddc: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008a9de2: 51                       push ecx
008a9de3: 52                       push edx
008a9de4: ff15d0104000             call dword ptr [0x4010d0]
008a9dea: 50                       push eax
008a9deb: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a9df1: 50                       push eax
008a9df2: ff1504104000             call dword ptr [0x401004]
008a9df8: 50                       push eax
008a9df9: ff154c124000             call dword ptr [0x40124c]
008a9dff: d9fa                     fsqrt 
008a9e01: 8d8d60fdffff             lea ecx, [ebp - 0x2a0]
008a9e07: 8d9568fcffff             lea edx, [ebp - 0x398]
008a9e0d: 51                       push ecx
008a9e0e: 8d85f8fcffff             lea eax, [ebp - 0x308]
008a9e14: 52                       push edx
008a9e15: 50                       push eax
008a9e16: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008a9e20: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008a9e26: ff1504104000             call dword ptr [0x401004]
008a9e2c: 8bd0                     mov edx, eax
008a9e2e: 8d8dd0fdffff             lea ecx, [ebp - 0x230]
008a9e34: ffd6                     call esi
008a9e36: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a9e3c: 8d95d0fdffff             lea edx, [ebp - 0x230]
008a9e42: 51                       push ecx
008a9e43: 52                       push edx
008a9e44: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a9e4a: 68a8741801               push 0x11874a8
008a9e4f: 50                       push eax
008a9e50: c78590fcffff01000000     mov dword ptr [ebp - 0x370], 1
008a9e5a: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a9e60: ffd7                     call edi
008a9e62: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a9e68: 50                       push eax
008a9e69: 51                       push ecx
008a9e6a: ff15c0114000             call dword ptr [0x4011c0]
008a9e70: 50                       push eax
008a9e71: ff154c124000             call dword ptr [0x40124c]
008a9e77: d9ed                     fldln2 
008a9e79: 8d9578fcffff             lea edx, [ebp - 0x388]
008a9e7f: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008a9e85: 52                       push edx
008a9e86: 68a8741801               push 0x11874a8
008a9e8b: d9c9                     fxch st(1)
008a9e8d: d9f1                     fyl2x 
008a9e8f: 50                       push eax
008a9e90: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008a9e9a: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008a9ea0: ff15c0114000             call dword ptr [0x4011c0]
008a9ea6: 8bd0                     mov edx, eax
008a9ea8: 8d8de4feffff             lea ecx, [ebp - 0x11c]
008a9eae: ffd6                     call esi
008a9eb0: 8b0dd0721801             mov ecx, dword ptr [0x11872d0]
008a9eb6: c78528ffffff01000000     mov dword ptr [ebp - 0xd8], 1
008a9ec0: 898da8fbffff             mov dword ptr [ebp - 0x458], ecx
008a9ec6: 8b95a8fbffff             mov edx, dword ptr [ebp - 0x458]
008a9ecc: 8b8528ffffff             mov eax, dword ptr [ebp - 0xd8]
008a9ed2: 3bc2                     cmp eax, edx
008a9ed4: 0f8f86e8ffff             jg 0x8a8760
008a9eda: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a9ee0: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008a9ee6: 8d9500feffff             lea edx, [ebp - 0x200]
008a9eec: 51                       push ecx
008a9eed: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a9ef3: 52                       push edx
008a9ef4: 50                       push eax
008a9ef5: c78588fcffff03000000     mov dword ptr [ebp - 0x378], 3
008a9eff: ffd7                     call edi
008a9f01: 8bd0                     mov edx, eax
008a9f03: 8d8da4feffff             lea ecx, [ebp - 0x15c]
008a9f09: ffd6                     call esi
008a9f0b: 8d95a4feffff             lea edx, [ebp - 0x15c]
008a9f11: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
008a9f17: ff158c124000             call dword ptr [0x40128c]
008a9f1d: 8d95e4feffff             lea edx, [ebp - 0x11c]
008a9f23: 8d8d04ffffff             lea ecx, [ebp - 0xfc]
008a9f29: ff158c124000             call dword ptr [0x40128c]
008a9f2f: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
008a9f35: 8d9504ffffff             lea edx, [ebp - 0xfc]
008a9f3b: 51                       push ecx
008a9f3c: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008a9f42: 52                       push edx
008a9f43: 50                       push eax
008a9f44: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008a9f4a: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008a9f50: ff1570124000             call dword ptr [0x401270]
008a9f56: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008a9f5c: 50                       push eax
008a9f5d: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008a9f63: 51                       push ecx
008a9f64: 52                       push edx
008a9f65: ff15c0114000             call dword ptr [0x4011c0]
008a9f6b: 8bd0                     mov edx, eax
008a9f6d: 8d8d94feffff             lea ecx, [ebp - 0x16c]
008a9f73: ffd6                     call esi
008a9f75: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a9f7b: ff1524104000             call dword ptr [0x401024]
008a9f81: 8d8594feffff             lea eax, [ebp - 0x16c]
008a9f87: 68a8741801               push 0x11874a8
008a9f8c: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008a9f92: 50                       push eax
008a9f93: 51                       push ecx
008a9f94: ffd7                     call edi
008a9f96: 50                       push eax
008a9f97: ff154c124000             call dword ptr [0x40124c]
008a9f9d: d9ea                     fldl2e 
008a9f9f: 8d95d0fdffff             lea edx, [ebp - 0x230]
008a9fa5: 8d8594feffff             lea eax, [ebp - 0x16c]
008a9fab: 52                       push edx
008a9fac: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008a9fb2: 50                       push eax
008a9fb3: 51                       push ecx
008a9fb4: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008a9fbe: dec9                     fmulp st(1)
008a9fc0: d9c0                     fld st(0)
008a9fc2: d9fc                     frndint 
008a9fc4: d9c9                     fxch st(1)
008a9fc6: d8e1                     fsub st(1)
008a9fc8: d9f0                     f2xm1 
008a9fca: d9e8                     fld1 
008a9fcc: dec1                     faddp st(1)
008a9fce: d9fd                     fscale 
008a9fd0: ddd9                     fstp st(1)
008a9fd2: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008a9fd8: ff1570124000             call dword ptr [0x401270]
008a9fde: 50                       push eax
008a9fdf: 8d95d0fdffff             lea edx, [ebp - 0x230]
008a9fe5: 8d8588fcffff             lea eax, [ebp - 0x378]
008a9feb: 52                       push edx
008a9fec: 8d8d08fdffff             lea ecx, [ebp - 0x2f8]
008a9ff2: 50                       push eax
008a9ff3: 51                       push ecx
008a9ff4: ffd7                     call edi
008a9ff6: 8d95f8fcffff             lea edx, [ebp - 0x308]
008a9ffc: 50                       push eax
008a9ffd: 52                       push edx
008a9ffe: ff1504104000             call dword ptr [0x401004]
008aa004: 50                       push eax
008aa005: 8d85a4feffff             lea eax, [ebp - 0x15c]
008aa00b: 8d8de8fcffff             lea ecx, [ebp - 0x318]
008aa011: 50                       push eax
008aa012: 51                       push ecx
008aa013: ff1504104000             call dword ptr [0x401004]
008aa019: 8bd0                     mov edx, eax
008aa01b: 8d8da0fdffff             lea ecx, [ebp - 0x260]
008aa021: ffd6                     call esi
008aa023: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008aa029: ff1524104000             call dword ptr [0x401024]
008aa02f: 8d95a0fdffff             lea edx, [ebp - 0x260]
008aa035: 8d8588fcffff             lea eax, [ebp - 0x378]
008aa03b: 52                       push edx
008aa03c: 50                       push eax
008aa03d: c78590fcffff00000000     mov dword ptr [ebp - 0x370], 0
008aa047: c78588fcffff02800000     mov dword ptr [ebp - 0x378], 0x8002
008aa051: ff150c114000             call dword ptr [0x40110c]
008aa057: 6685c0                   test ax, ax
008aa05a: 8d9594feffff             lea edx, [ebp - 0x16c]
008aa060: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
008aa066: 7506                     jne 0x8aa06e
008aa068: 8d8d04ffffff             lea ecx, [ebp - 0xfc]
008aa06e: ff158c124000             call dword ptr [0x40128c]
008aa074: 68000018c0               push 0xc0180000
008aa079: 6a00                     push 0
008aa07b: 6800002440               push 0x40240000
008aa080: 6a00                     push 0
008aa082: ff1548124000             call dword ptr [0x401248]
008aa088: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008aa08e: 8d8da0fdffff             lea ecx, [ebp - 0x260]
008aa094: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008aa09a: 51                       push ecx
008aa09b: 52                       push edx
008aa09c: c78588fcffff05800000     mov dword ptr [ebp - 0x378], 0x8005
008aa0a6: ff153c114000             call dword ptr [0x40113c]
008aa0ac: 50                       push eax
008aa0ad: 8d8588fcffff             lea eax, [ebp - 0x378]
008aa0b3: 50                       push eax
008aa0b4: ff150c114000             call dword ptr [0x40110c]
008aa0ba: 6685c0                   test ax, ax
008aa0bd: 0f846cfeffff             je 0x8a9f2f
008aa0c3: 8d8d94feffff             lea ecx, [ebp - 0x16c]
008aa0c9: 68a8741801               push 0x11874a8
008aa0ce: 8d9508fdffff             lea edx, [ebp - 0x2f8]
008aa0d4: 51                       push ecx
008aa0d5: 52                       push edx
008aa0d6: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008aa0dc: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008aa0e2: ffd7                     call edi
008aa0e4: 50                       push eax
008aa0e5: ff154c124000             call dword ptr [0x40124c]
008aa0eb: d9ea                     fldl2e 
008aa0ed: 8d8558fcffff             lea eax, [ebp - 0x3a8]
008aa0f3: 8d8dd8fcffff             lea ecx, [ebp - 0x328]
008aa0f9: 50                       push eax
008aa0fa: 68a8741801               push 0x11874a8
008aa0ff: 51                       push ecx
008aa100: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008aa10a: 899d70fcffff             mov dword ptr [ebp - 0x390], ebx
008aa110: 899d68fcffff             mov dword ptr [ebp - 0x398], ebx
008aa116: dec9                     fmulp st(1)
008aa118: 899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
008aa11e: 899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
008aa124: d9c0                     fld st(0)
008aa126: d9fc                     frndint 
008aa128: d9c9                     fxch st(1)
008aa12a: d8e1                     fsub st(1)
008aa12c: d9f0                     f2xm1 
008aa12e: d9e8                     fld1 
008aa130: dec1                     faddp st(1)
008aa132: d9fd                     fscale 
008aa134: ddd9                     fstp st(1)
008aa136: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008aa13c: ffd7                     call edi
008aa13e: 50                       push eax
008aa13f: 8d9594feffff             lea edx, [ebp - 0x16c]
008aa145: 8d85c8fcffff             lea eax, [ebp - 0x338]
008aa14b: 52                       push edx
008aa14c: 50                       push eax
008aa14d: ffd7                     call edi
008aa14f: 50                       push eax
008aa150: ff154c124000             call dword ptr [0x40124c]
008aa156: d9ea                     fldl2e 
008aa158: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008aa15e: 8d9560fdffff             lea edx, [ebp - 0x2a0]
008aa164: 51                       push ecx
008aa165: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008aa16b: 52                       push edx
008aa16c: 50                       push eax
008aa16d: c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
008aa177: dec9                     fmulp st(1)
008aa179: d9c0                     fld st(0)
008aa17b: d9fc                     frndint 
008aa17d: d9c9                     fxch st(1)
008aa17f: d8e1                     fsub st(1)
008aa181: d9f0                     f2xm1 
008aa183: d9e8                     fld1 
008aa185: dec1                     faddp st(1)
008aa187: d9fd                     fscale 
008aa189: ddd9                     fstp st(1)
008aa18b: dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
008aa191: ffd7                     call edi
008aa193: 8d8dd0fdffff             lea ecx, [ebp - 0x230]
008aa199: 50                       push eax
008aa19a: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008aa1a0: 51                       push ecx
008aa1a1: 52                       push edx
008aa1a2: ffd7                     call edi
008aa1a4: 50                       push eax
008aa1a5: 8d8578fcffff             lea eax, [ebp - 0x388]
008aa1ab: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008aa1b1: 50                       push eax
008aa1b2: 51                       push ecx
008aa1b3: ffd7                     call edi
008aa1b5: 50                       push eax
008aa1b6: 8d95d0fdffff             lea edx, [ebp - 0x230]
008aa1bc: 8d8568fcffff             lea eax, [ebp - 0x398]
008aa1c2: 52                       push edx
008aa1c3: 8d8de8fcffff             lea ecx, [ebp - 0x318]
008aa1c9: 50                       push eax
008aa1ca: 51                       push ecx
008aa1cb: ff15d0104000             call dword ptr [0x4010d0]
008aa1d1: 50                       push eax
008aa1d2: 8d9548fcffff             lea edx, [ebp - 0x3b8]
008aa1d8: 8d85b8fcffff             lea eax, [ebp - 0x348]
008aa1de: 52                       push edx
008aa1df: 50                       push eax
008aa1e0: ffd7                     call edi
008aa1e2: 8d8da8fcffff             lea ecx, [ebp - 0x358]
008aa1e8: 50                       push eax
008aa1e9: 51                       push ecx
008aa1ea: ff1504104000             call dword ptr [0x401004]
008aa1f0: 50                       push eax
008aa1f1: ff154c124000             call dword ptr [0x40124c]
008aa1f7: d9fa                     fsqrt 
008aa1f9: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008aa1fc: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008aa202: c78538fcffff05000000     mov dword ptr [ebp - 0x3c8], 5
008aa20c: 8d9538fcffff             lea edx, [ebp - 0x3c8]
008aa212: dd9d40fcffff             fstp qword ptr [ebp - 0x3c0]
008aa218: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008aa21b: c1e104                   shl ecx, 4
008aa21e: 03480c                   add ecx, dword ptr [eax + 0xc]
008aa221: ffd6                     call esi
008aa223: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008aa229: b801000000               mov eax, 1
008aa22e: 03c8                     add ecx, eax
008aa230: 898d28ffffff             mov dword ptr [ebp - 0xd8], ecx
008aa236: e98bfcffff               jmp 0x8a9ec6
008aa23b: 8b95f0fbffff             mov edx, dword ptr [ebp - 0x410]
008aa241: 52                       push edx
008aa242: 68ac834500               push 0x4583ac
008aa247: ff1544114000             call dword ptr [0x401144]
008aa24d: 85c0                     test eax, eax
008aa24f: 0f85d40d0000             jne 0x8ab029
008aa255: 8b4508                   mov eax, dword ptr [ebp + 8]
008aa258: 50                       push eax
008aa259: 8b08                     mov ecx, dword ptr [eax]
008aa25b: ff9134030000             call dword ptr [ecx + 0x334]
008aa261: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008aa267: 50                       push eax
008aa268: 52                       push edx
008aa269: ff15e4104000             call dword ptr [0x4010e4]
008aa26f: 8b08                     mov ecx, dword ptr [eax]
008aa271: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008aa277: 52                       push edx
008aa278: 6a07                     push 7
008aa27a: 50                       push eax
008aa27b: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008aa281: ff5140                   call dword ptr [ecx + 0x40]
008aa284: 85c0                     test eax, eax
008aa286: dbe2                     fnclex 
008aa288: 7d15                     jge 0x8aa29f
008aa28a: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008aa290: 6a40                     push 0x40
008aa292: 6868214500               push 0x452168
008aa297: 51                       push ecx
008aa298: 50                       push eax
008aa299: ff15a0104000             call dword ptr [0x4010a0]
008aa29f: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008aa2a5: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008aa2ab: 51                       push ecx
008aa2ac: 50                       push eax
008aa2ad: 8b10                     mov edx, dword ptr [eax]
008aa2af: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008aa2b5: ff92a0000000             call dword ptr [edx + 0xa0]
008aa2bb: 85c0                     test eax, eax
008aa2bd: dbe2                     fnclex 
008aa2bf: 7d18                     jge 0x8aa2d9
008aa2c1: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008aa2c7: 68a0000000               push 0xa0
008aa2cc: 68dc324500               push 0x4532dc
008aa2d1: 52                       push edx
008aa2d2: 50                       push eax
008aa2d3: ff15a0104000             call dword ptr [0x4010a0]
008aa2d9: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008aa2df: 50                       push eax
008aa2e0: ff1514124000             call dword ptr [0x401214]
008aa2e6: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008aa2ec: 8d9588fcffff             lea edx, [ebp - 0x378]
008aa2f2: b920731801               mov ecx, 0x1187320
008aa2f7: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008aa301: ffd6                     call esi
008aa303: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008aa309: ff15ec124000             call dword ptr [0x4012ec]
008aa30f: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008aa315: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008aa31b: 51                       push ecx
008aa31c: 52                       push edx
008aa31d: 53                       push ebx
008aa31e: ff1560104000             call dword ptr [0x401060]
008aa324: a160771801               mov eax, dword ptr [0x1187760]
008aa329: 8b0d64771801             mov ecx, dword ptr [0x1187764]
008aa32f: 83c40c                   add esp, 0xc
008aa332: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008aa338: 8d9588fcffff             lea edx, [ebp - 0x378]
008aa33e: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008aa344: 68bc791801               push 0x11879bc
008aa349: 52                       push edx
008aa34a: 50                       push eax
008aa34b: 898d94fcffff             mov dword ptr [ebp - 0x36c], ecx
008aa351: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008aa35b: ff15c0114000             call dword ptr [0x4011c0]
008aa361: 50                       push eax
008aa362: ff154c124000             call dword ptr [0x40124c]
008aa368: d9fa                     fsqrt 
008aa36a: 8d9578fcffff             lea edx, [ebp - 0x388]
008aa370: 8d4ddc                   lea ecx, [ebp - 0x24]
008aa373: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008aa37d: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008aa383: ffd6                     call esi
008aa385: dd0560771801             fld qword ptr [0x1187760]
008aa38b: dcc0                     fadd st(0), st(0)
008aa38d: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008aa393: 6824701801               push 0x1187024
008aa398: 51                       push ecx
008aa399: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008aa39f: 6820731801               push 0x1187320
008aa3a4: 52                       push edx
008aa3a5: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008aa3ab: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008aa3b5: ffd7                     call edi
008aa3b7: 50                       push eax
008aa3b8: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008aa3be: 50                       push eax
008aa3bf: ff15c0114000             call dword ptr [0x4011c0]
008aa3c5: 8bd0                     mov edx, eax
008aa3c7: 8d8d14feffff             lea ecx, [ebp - 0x1ec]
008aa3cd: ffd6                     call esi
008aa3cf: 8b0d60771801             mov ecx, dword ptr [0x1187760]
008aa3d5: 8b1564771801             mov edx, dword ptr [0x1187764]
008aa3db: 898d80fcffff             mov dword ptr [ebp - 0x380], ecx
008aa3e1: 8d8578fcffff             lea eax, [ebp - 0x388]
008aa3e7: 899584fcffff             mov dword ptr [ebp - 0x37c], edx
008aa3ed: 8d8d14feffff             lea ecx, [ebp - 0x1ec]
008aa3f3: 50                       push eax
008aa3f4: 8d9588fcffff             lea edx, [ebp - 0x378]
008aa3fa: 51                       push ecx
008aa3fb: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008aa401: 52                       push edx
008aa402: 50                       push eax
008aa403: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008aa40d: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008aa413: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008aa419: ff15d0104000             call dword ptr [0x4010d0]
008aa41f: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008aa425: 50                       push eax
008aa426: 51                       push ecx
008aa427: ffd7                     call edi
008aa429: 8bd0                     mov edx, eax
008aa42b: 8d4d9c                   lea ecx, [ebp - 0x64]
008aa42e: ffd6                     call esi
008aa430: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008aa436: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008aa43c: 899d80fcffff             mov dword ptr [ebp - 0x380], ebx
008aa442: 8d9514feffff             lea edx, [ebp - 0x1ec]
008aa448: 8d8588fcffff             lea eax, [ebp - 0x378]
008aa44e: 52                       push edx
008aa44f: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008aa455: 50                       push eax
008aa456: 51                       push ecx
008aa457: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008aa45d: ff15d0104000             call dword ptr [0x4010d0]
008aa463: 50                       push eax
008aa464: 8d55dc                   lea edx, [ebp - 0x24]
008aa467: 8d8578fcffff             lea eax, [ebp - 0x388]
008aa46d: 52                       push edx
008aa46e: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008aa474: 50                       push eax
008aa475: 51                       push ecx
008aa476: ff15d0104000             call dword ptr [0x4010d0]
008aa47c: 8d9508fdffff             lea edx, [ebp - 0x2f8]
008aa482: 50                       push eax
008aa483: 52                       push edx
008aa484: ff1504104000             call dword ptr [0x401004]
008aa48a: 50                       push eax
008aa48b: ff154c124000             call dword ptr [0x40124c]
008aa491: d9fa                     fsqrt 
008aa493: 8d8514feffff             lea eax, [ebp - 0x1ec]
008aa499: 8d8d68fcffff             lea ecx, [ebp - 0x398]
008aa49f: 50                       push eax
008aa4a0: 8d95f8fcffff             lea edx, [ebp - 0x308]
008aa4a6: 51                       push ecx
008aa4a7: 52                       push edx
008aa4a8: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008aa4b2: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008aa4b8: ff1570124000             call dword ptr [0x401270]
008aa4be: 50                       push eax
008aa4bf: 8d45dc                   lea eax, [ebp - 0x24]
008aa4c2: 8d8de8fcffff             lea ecx, [ebp - 0x318]
008aa4c8: 50                       push eax
008aa4c9: 51                       push ecx
008aa4ca: ff15c0114000             call dword ptr [0x4011c0]
008aa4d0: 50                       push eax
008aa4d1: ff154c124000             call dword ptr [0x40124c]
008aa4d7: d9ed                     fldln2 
008aa4d9: 8d9514feffff             lea edx, [ebp - 0x1ec]
008aa4df: 8d8548fcffff             lea eax, [ebp - 0x3b8]
008aa4e5: 52                       push edx
008aa4e6: 8d8dc8fcffff             lea ecx, [ebp - 0x338]
008aa4ec: d9c9                     fxch st(1)
008aa4ee: d9f1                     fyl2x 
008aa4f0: 50                       push eax
008aa4f1: 51                       push ecx
008aa4f2: c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
008aa4fc: 899d50fcffff             mov dword ptr [ebp - 0x3b0], ebx
008aa502: 899d48fcffff             mov dword ptr [ebp - 0x3b8], ebx
008aa508: 899d40fcffff             mov dword ptr [ebp - 0x3c0], ebx
008aa50e: 899d38fcffff             mov dword ptr [ebp - 0x3c8], ebx
008aa514: dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
008aa51a: ff15d0104000             call dword ptr [0x4010d0]
008aa520: 50                       push eax
008aa521: 8d55dc                   lea edx, [ebp - 0x24]
008aa524: 8d8538fcffff             lea eax, [ebp - 0x3c8]
008aa52a: 52                       push edx
008aa52b: 8d8db8fcffff             lea ecx, [ebp - 0x348]
008aa531: 50                       push eax
008aa532: 51                       push ecx
008aa533: ff15d0104000             call dword ptr [0x4010d0]
008aa539: 8d95a8fcffff             lea edx, [ebp - 0x358]
008aa53f: 50                       push eax
008aa540: 52                       push edx
008aa541: ff1504104000             call dword ptr [0x401004]
008aa547: 50                       push eax
008aa548: ff154c124000             call dword ptr [0x40124c]
008aa54e: d9fa                     fsqrt 
008aa550: 8d8514feffff             lea eax, [ebp - 0x1ec]
008aa556: 8d8d58fcffff             lea ecx, [ebp - 0x3a8]
008aa55c: 50                       push eax
008aa55d: 8d95d8fcffff             lea edx, [ebp - 0x328]
008aa563: 51                       push ecx
008aa564: 52                       push edx
008aa565: c78528fcffff05000000     mov dword ptr [ebp - 0x3d8], 5
008aa56f: dd9d30fcffff             fstp qword ptr [ebp - 0x3d0]
008aa575: ffd7                     call edi
008aa577: 50                       push eax
008aa578: 8d8528fcffff             lea eax, [ebp - 0x3d8]
008aa57e: 8d8d98fcffff             lea ecx, [ebp - 0x368]
008aa584: 50                       push eax
008aa585: 51                       push ecx
008aa586: ff1504104000             call dword ptr [0x401004]
008aa58c: 8bd0                     mov edx, eax
008aa58e: 8b4508                   mov eax, dword ptr [ebp + 8]
008aa591: 8d88c0060000             lea ecx, [eax + 0x6c0]
008aa597: ffd6                     call esi
008aa599: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008aa59f: ff1524104000             call dword ptr [0x401024]
008aa5a5: 8b0dd0721801             mov ecx, dword ptr [0x11872d0]
008aa5ab: c78528ffffff01000000     mov dword ptr [ebp - 0xd8], 1
008aa5b5: 898da0fbffff             mov dword ptr [ebp - 0x460], ecx
008aa5bb: 8b95a0fbffff             mov edx, dword ptr [ebp - 0x460]
008aa5c1: 8b8528ffffff             mov eax, dword ptr [ebp - 0xd8]
008aa5c7: 3bc2                     cmp eax, edx
008aa5c9: 0f8f91e1ffff             jg 0x8a8760
008aa5cf: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008aa5d5: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008aa5db: 8d9500feffff             lea edx, [ebp - 0x200]
008aa5e1: 51                       push ecx
008aa5e2: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008aa5e8: 52                       push edx
008aa5e9: 50                       push eax
008aa5ea: c78588fcffff03000000     mov dword ptr [ebp - 0x378], 3
008aa5f4: ffd7                     call edi
008aa5f6: 8bd0                     mov edx, eax
008aa5f8: 8d8da4feffff             lea ecx, [ebp - 0x15c]
008aa5fe: ffd6                     call esi
008aa600: babc791801               mov edx, 0x11879bc
008aa605: 8d8d24feffff             lea ecx, [ebp - 0x1dc]
008aa60b: ff158c124000             call dword ptr [0x40128c]
008aa611: 8d559c                   lea edx, [ebp - 0x64]
008aa614: 8d8de0fdffff             lea ecx, [ebp - 0x220]
008aa61a: ff158c124000             call dword ptr [0x40128c]
008aa620: 8d8d24feffff             lea ecx, [ebp - 0x1dc]
008aa626: 8d95e0fdffff             lea edx, [ebp - 0x220]
008aa62c: 51                       push ecx
008aa62d: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008aa633: 52                       push edx
008aa634: 50                       push eax
008aa635: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008aa63b: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008aa641: ff1570124000             call dword ptr [0x401270]
008aa647: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008aa64d: 50                       push eax
008aa64e: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008aa654: 51                       push ecx
008aa655: 52                       push edx
008aa656: ff15c0114000             call dword ptr [0x4011c0]
008aa65c: 8bd0                     mov edx, eax
008aa65e: 8d8d54feffff             lea ecx, [ebp - 0x1ac]
008aa664: ffd6                     call esi
008aa666: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008aa66c: ff1524104000             call dword ptr [0x401024]
008aa672: a160771801               mov eax, dword ptr [0x1187760]
008aa677: 8b0d64771801             mov ecx, dword ptr [0x1187764]
008aa67d: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008aa683: 8d9554feffff             lea edx, [ebp - 0x1ac]
008aa689: 898d94fcffff             mov dword ptr [ebp - 0x36c], ecx
008aa68f: 8d8588fcffff             lea eax, [ebp - 0x378]
008aa695: 52                       push edx
008aa696: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008aa69c: 50                       push eax
008aa69d: 51                       push ecx
008aa69e: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008aa6a8: ff15c0114000             call dword ptr [0x4011c0]
008aa6ae: 50                       push eax
008aa6af: ff154c124000             call dword ptr [0x40124c]
008aa6b5: d9fa                     fsqrt 
008aa6b7: 8d9578fcffff             lea edx, [ebp - 0x388]
008aa6bd: 8d4d8c                   lea ecx, [ebp - 0x74]
008aa6c0: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008aa6ca: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008aa6d0: ffd6                     call esi
008aa6d2: 8d9514feffff             lea edx, [ebp - 0x1ec]
008aa6d8: 8d8588fcffff             lea eax, [ebp - 0x378]
008aa6de: 52                       push edx
008aa6df: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008aa6e5: 50                       push eax
008aa6e6: 51                       push ecx
008aa6e7: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008aa6ed: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008aa6f3: 899d80fcffff             mov dword ptr [ebp - 0x380], ebx
008aa6f9: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008aa6ff: ff15d0104000             call dword ptr [0x4010d0]
008aa705: 50                       push eax
008aa706: 8d558c                   lea edx, [ebp - 0x74]
008aa709: 8d8578fcffff             lea eax, [ebp - 0x388]
008aa70f: 52                       push edx
008aa710: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008aa716: 50                       push eax
008aa717: 51                       push ecx
008aa718: ff15d0104000             call dword ptr [0x4010d0]
008aa71e: 8d9508fdffff             lea edx, [ebp - 0x2f8]
008aa724: 50                       push eax
008aa725: 52                       push edx
008aa726: ff1504104000             call dword ptr [0x401004]
008aa72c: 50                       push eax
008aa72d: ff154c124000             call dword ptr [0x40124c]
008aa733: d9fa                     fsqrt 
008aa735: 8d8514feffff             lea eax, [ebp - 0x1ec]
008aa73b: 8d8d68fcffff             lea ecx, [ebp - 0x398]
008aa741: 50                       push eax
008aa742: 8d95f8fcffff             lea edx, [ebp - 0x308]
008aa748: 51                       push ecx
008aa749: 52                       push edx
008aa74a: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008aa754: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008aa75a: ff1570124000             call dword ptr [0x401270]
008aa760: 50                       push eax
008aa761: 8d458c                   lea eax, [ebp - 0x74]
008aa764: 8d8de8fcffff             lea ecx, [ebp - 0x318]
008aa76a: 50                       push eax
008aa76b: 51                       push ecx
008aa76c: ff15c0114000             call dword ptr [0x4011c0]
008aa772: 50                       push eax
008aa773: ff154c124000             call dword ptr [0x40124c]
008aa779: d9ed                     fldln2 
008aa77b: 8d9514feffff             lea edx, [ebp - 0x1ec]
008aa781: 8d8548fcffff             lea eax, [ebp - 0x3b8]
008aa787: 52                       push edx
008aa788: 8d8dc8fcffff             lea ecx, [ebp - 0x338]
008aa78e: d9c9                     fxch st(1)
008aa790: d9f1                     fyl2x 
008aa792: 50                       push eax
008aa793: 51                       push ecx
008aa794: c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
008aa79e: 899d50fcffff             mov dword ptr [ebp - 0x3b0], ebx
008aa7a4: 899d48fcffff             mov dword ptr [ebp - 0x3b8], ebx
008aa7aa: 899d40fcffff             mov dword ptr [ebp - 0x3c0], ebx
008aa7b0: 899d38fcffff             mov dword ptr [ebp - 0x3c8], ebx
008aa7b6: dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
008aa7bc: ff15d0104000             call dword ptr [0x4010d0]
008aa7c2: 50                       push eax
008aa7c3: 8d558c                   lea edx, [ebp - 0x74]
008aa7c6: 8d8538fcffff             lea eax, [ebp - 0x3c8]
008aa7cc: 52                       push edx
008aa7cd: 8d8db8fcffff             lea ecx, [ebp - 0x348]
008aa7d3: 50                       push eax
008aa7d4: 51                       push ecx
008aa7d5: ff15d0104000             call dword ptr [0x4010d0]
008aa7db: 8d95a8fcffff             lea edx, [ebp - 0x358]
008aa7e1: 50                       push eax
008aa7e2: 52                       push edx
008aa7e3: ff1504104000             call dword ptr [0x401004]
008aa7e9: 50                       push eax
008aa7ea: ff154c124000             call dword ptr [0x40124c]
008aa7f0: d9fa                     fsqrt 
008aa7f2: 8d8514feffff             lea eax, [ebp - 0x1ec]
008aa7f8: 8d8d58fcffff             lea ecx, [ebp - 0x3a8]
008aa7fe: 50                       push eax
008aa7ff: 8d95d8fcffff             lea edx, [ebp - 0x328]
008aa805: 51                       push ecx
008aa806: 52                       push edx
008aa807: c78528fcffff05000000     mov dword ptr [ebp - 0x3d8], 5
008aa811: dd9d30fcffff             fstp qword ptr [ebp - 0x3d0]
008aa817: ffd7                     call edi
008aa819: 50                       push eax
008aa81a: 8d8528fcffff             lea eax, [ebp - 0x3d8]
008aa820: 8d8d98fcffff             lea ecx, [ebp - 0x368]
008aa826: 50                       push eax
008aa827: 51                       push ecx
008aa828: ff1504104000             call dword ptr [0x401004]
008aa82e: 8bd0                     mov edx, eax
008aa830: 8b4508                   mov eax, dword ptr [ebp + 8]
008aa833: 8d88d0060000             lea ecx, [eax + 0x6d0]
008aa839: ffd6                     call esi
008aa83b: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008aa841: ff1524104000             call dword ptr [0x401024]
008aa847: 8b4d08                   mov ecx, dword ptr [ebp + 8]
008aa84a: 8d81c0060000             lea eax, [ecx + 0x6c0]
008aa850: 50                       push eax
008aa851: 8d81d0060000             lea eax, [ecx + 0x6d0]
008aa857: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008aa85d: 50                       push eax
008aa85e: 51                       push ecx
008aa85f: ff1504104000             call dword ptr [0x401004]
008aa865: 50                       push eax
008aa866: ff15c4114000             call dword ptr [0x4011c4]
008aa86c: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008aa872: 8d9588fcffff             lea edx, [ebp - 0x378]
008aa878: 8d85a4feffff             lea eax, [ebp - 0x15c]
008aa87e: 52                       push edx
008aa87f: 50                       push eax
008aa880: c78588fcffff05800000     mov dword ptr [ebp - 0x378], 0x8005
008aa88a: ff150c114000             call dword ptr [0x40110c]
008aa890: 6685c0                   test ax, ax
008aa893: 8d9554feffff             lea edx, [ebp - 0x1ac]
008aa899: 8d8d24feffff             lea ecx, [ebp - 0x1dc]
008aa89f: 7506                     jne 0x8aa8a7
008aa8a1: 8d8de0fdffff             lea ecx, [ebp - 0x220]
008aa8a7: ff158c124000             call dword ptr [0x40128c]
008aa8ad: 68000014c0               push 0xc0140000
008aa8b2: 6a00                     push 0
008aa8b4: 6800002440               push 0x40240000
008aa8b9: 6a00                     push 0
008aa8bb: ff1548124000             call dword ptr [0x401248]
008aa8c1: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008aa8c7: 8d8d24feffff             lea ecx, [ebp - 0x1dc]
008aa8cd: 8d95e0fdffff             lea edx, [ebp - 0x220]
008aa8d3: 51                       push ecx
008aa8d4: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008aa8da: 52                       push edx
008aa8db: 50                       push eax
008aa8dc: c78588fcffff05800000     mov dword ptr [ebp - 0x378], 0x8005
008aa8e6: ff1504104000             call dword ptr [0x401004]
008aa8ec: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008aa8f2: 50                       push eax
008aa8f3: 51                       push ecx
008aa8f4: ff153c114000             call dword ptr [0x40113c]
008aa8fa: 8d9588fcffff             lea edx, [ebp - 0x378]
008aa900: 50                       push eax
008aa901: 52                       push edx
008aa902: ff150c114000             call dword ptr [0x40110c]
008aa908: 6685c0                   test ax, ax
008aa90b: 0f840ffdffff             je 0x8aa620
008aa911: a160771801               mov eax, dword ptr [0x1187760]
008aa916: 8b0d64771801             mov ecx, dword ptr [0x1187764]
008aa91c: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008aa922: 8d9554feffff             lea edx, [ebp - 0x1ac]
008aa928: 898d94fcffff             mov dword ptr [ebp - 0x36c], ecx
008aa92e: 8d8588fcffff             lea eax, [ebp - 0x378]
008aa934: 52                       push edx
008aa935: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008aa93b: 50                       push eax
008aa93c: 51                       push ecx
008aa93d: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008aa947: ff15c0114000             call dword ptr [0x4011c0]
008aa94d: 50                       push eax
008aa94e: ff154c124000             call dword ptr [0x40124c]
008aa954: d9fa                     fsqrt 
008aa956: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008aa959: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008aa95f: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008aa969: 8d9578fcffff             lea edx, [ebp - 0x388]
008aa96f: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008aa975: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008aa978: c1e104                   shl ecx, 4
008aa97b: 03480c                   add ecx, dword ptr [eax + 0xc]
008aa97e: ffd6                     call esi
008aa980: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008aa986: b801000000               mov eax, 1
008aa98b: 03c8                     add ecx, eax
008aa98d: 898d28ffffff             mov dword ptr [ebp - 0xd8], ecx
008aa993: e923fcffff               jmp 0x8aa5bb
008aa998: 8b4508                   mov eax, dword ptr [ebp + 8]
008aa99b: 50                       push eax
008aa99c: 8b10                     mov edx, dword ptr [eax]
008aa99e: ff9248030000             call dword ptr [edx + 0x348]
008aa9a4: 50                       push eax
008aa9a5: 8d8544fdffff             lea eax, [ebp - 0x2bc]
008aa9ab: 50                       push eax
008aa9ac: ff15e4104000             call dword ptr [0x4010e4]
008aa9b2: 8b08                     mov ecx, dword ptr [eax]
008aa9b4: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008aa9ba: 52                       push edx
008aa9bb: 6a06                     push 6
008aa9bd: 50                       push eax
008aa9be: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008aa9c4: ff5140                   call dword ptr [ecx + 0x40]
008aa9c7: 85c0                     test eax, eax
008aa9c9: dbe2                     fnclex 
008aa9cb: 7d15                     jge 0x8aa9e2
008aa9cd: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008aa9d3: 6a40                     push 0x40
008aa9d5: 6868214500               push 0x452168
008aa9da: 51                       push ecx
008aa9db: 50                       push eax
008aa9dc: ff15a0104000             call dword ptr [0x4010a0]
008aa9e2: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008aa9e8: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008aa9ee: 51                       push ecx
008aa9ef: 50                       push eax
008aa9f0: 8b10                     mov edx, dword ptr [eax]
008aa9f2: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008aa9f8: ff5250                   call dword ptr [edx + 0x50]
008aa9fb: 85c0                     test eax, eax
008aa9fd: dbe2                     fnclex 
008aa9ff: 7d15                     jge 0x8aaa16
008aaa01: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008aaa07: 6a50                     push 0x50
008aaa09: 68f0074500               push 0x4507f0
008aaa0e: 52                       push edx
008aaa0f: 50                       push eax
008aaa10: ff15a0104000             call dword ptr [0x4010a0]
008aaa16: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008aaa1c: 50                       push eax
008aaa1d: 68ec864500               push 0x4586ec
008aaa22: ff1544114000             call dword ptr [0x401144]
008aaa28: f7d8                     neg eax
008aaa2a: 1bc0                     sbb eax, eax
008aaa2c: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008aaa32: 40                       inc eax
008aaa33: f7d8                     neg eax
008aaa35: 898504fcffff             mov dword ptr [ebp - 0x3fc], eax
008aaa3b: ff15ec124000             call dword ptr [0x4012ec]
008aaa41: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008aaa47: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008aaa4d: 51                       push ecx
008aaa4e: 52                       push edx
008aaa4f: 53                       push ebx
008aaa50: ff1560104000             call dword ptr [0x401060]
008aaa56: 83c40c                   add esp, 0xc
008aaa59: 6683bd04fcffff00         cmp word ptr [ebp - 0x3fc], 0
008aaa61: 7423                     je 0x8aaa86
008aaa63: 8d9588fcffff             lea edx, [ebp - 0x378]
008aaa69: 8d8d84feffff             lea ecx, [ebp - 0x17c]
008aaa6f: c78590fcffff01000000     mov dword ptr [ebp - 0x370], 1
008aaa79: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008aaa7f: ffd6                     call esi
008aaa81: e9d3000000               jmp 0x8aab59
008aaa86: 8b4508                   mov eax, dword ptr [ebp + 8]
008aaa89: 50                       push eax
008aaa8a: 8b08                     mov ecx, dword ptr [eax]
008aaa8c: ff9134030000             call dword ptr [ecx + 0x334]
008aaa92: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008aaa98: 50                       push eax
008aaa99: 52                       push edx
008aaa9a: ff15e4104000             call dword ptr [0x4010e4]
008aaaa0: 8b08                     mov ecx, dword ptr [eax]
008aaaa2: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008aaaa8: 52                       push edx
008aaaa9: 6a0b                     push 0xb
008aaaab: 50                       push eax
008aaaac: 898514fcffff             mov dword ptr [ebp - 0x3ec], eax
008aaab2: ff5140                   call dword ptr [ecx + 0x40]
008aaab5: 85c0                     test eax, eax
008aaab7: dbe2                     fnclex 
008aaab9: 7d15                     jge 0x8aaad0
008aaabb: 8b8d14fcffff             mov ecx, dword ptr [ebp - 0x3ec]
008aaac1: 6a40                     push 0x40
008aaac3: 6868214500               push 0x452168
008aaac8: 51                       push ecx
008aaac9: 50                       push eax
008aaaca: ff15a0104000             call dword ptr [0x4010a0]
008aaad0: 8b8540fdffff             mov eax, dword ptr [ebp - 0x2c0]
008aaad6: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008aaadc: 51                       push ecx
008aaadd: 50                       push eax
008aaade: 8b10                     mov edx, dword ptr [eax]
008aaae0: 89850cfcffff             mov dword ptr [ebp - 0x3f4], eax
008aaae6: ff92a0000000             call dword ptr [edx + 0xa0]
008aaaec: 85c0                     test eax, eax
008aaaee: dbe2                     fnclex 
008aaaf0: 7d18                     jge 0x8aab0a
008aaaf2: 8b950cfcffff             mov edx, dword ptr [ebp - 0x3f4]
008aaaf8: 68a0000000               push 0xa0
008aaafd: 68dc324500               push 0x4532dc
008aab02: 52                       push edx
008aab03: 50                       push eax
008aab04: ff15a0104000             call dword ptr [0x4010a0]
008aab0a: 8b854cfdffff             mov eax, dword ptr [ebp - 0x2b4]
008aab10: 50                       push eax
008aab11: ff1514124000             call dword ptr [0x401214]
008aab17: dd9d90fcffff             fstp qword ptr [ebp - 0x370]
008aab1d: 8d9588fcffff             lea edx, [ebp - 0x378]
008aab23: 8d8d84feffff             lea ecx, [ebp - 0x17c]
008aab29: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008aab33: ffd6                     call esi
008aab35: 8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
008aab3b: ff15ec124000             call dword ptr [0x4012ec]
008aab41: 8d8d40fdffff             lea ecx, [ebp - 0x2c0]
008aab47: 8d9544fdffff             lea edx, [ebp - 0x2bc]
008aab4d: 51                       push ecx
008aab4e: 52                       push edx
008aab4f: 53                       push ebx
008aab50: ff1560104000             call dword ptr [0x401060]
008aab56: 83c40c                   add esp, 0xc
008aab59: 8d8588fcffff             lea eax, [ebp - 0x378]
008aab5f: 8d8d84feffff             lea ecx, [ebp - 0x17c]
008aab65: 50                       push eax
008aab66: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008aab6c: 51                       push ecx
008aab6d: 52                       push edx
008aab6e: c78590fcffff01000000     mov dword ptr [ebp - 0x370], 1
008aab78: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008aab7e: ff1570124000             call dword ptr [0x401270]
008aab84: 8bd0                     mov edx, eax
008aab86: 8d8d64feffff             lea ecx, [ebp - 0x19c]
008aab8c: ffd6                     call esi
008aab8e: 8d8588fcffff             lea eax, [ebp - 0x378]
008aab94: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008aab9a: 50                       push eax
008aab9b: 68cc791801               push 0x11879cc
008aaba0: 51                       push ecx
008aaba1: c78590fcffff04000000     mov dword ptr [ebp - 0x370], 4
008aabab: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008aabb1: ffd7                     call edi
008aabb3: 50                       push eax
008aabb4: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008aabba: 68bc791801               push 0x11879bc
008aabbf: 52                       push edx
008aabc0: ff15c0114000             call dword ptr [0x4011c0]
008aabc6: 50                       push eax
008aabc7: ff154c124000             call dword ptr [0x40124c]
008aabcd: d9fa                     fsqrt 
008aabcf: 8d9578fcffff             lea edx, [ebp - 0x388]
008aabd5: 8d4dbc                   lea ecx, [ebp - 0x44]
008aabd8: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008aabe2: d9e0                     fchs 
008aabe4: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008aabea: ffd6                     call esi
008aabec: 8d8588fcffff             lea eax, [ebp - 0x378]
008aabf2: 8d8d84feffff             lea ecx, [ebp - 0x17c]
008aabf8: 50                       push eax
008aabf9: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008aabff: 51                       push ecx
008aac00: 52                       push edx
008aac01: c78590fcffff01000000     mov dword ptr [ebp - 0x370], 1
008aac0b: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008aac11: ff1504104000             call dword ptr [0x401004]
008aac17: 8bd0                     mov edx, eax
008aac19: 8d8d14ffffff             lea ecx, [ebp - 0xec]
008aac1f: ffd6                     call esi
008aac21: 8d45bc                   lea eax, [ebp - 0x44]
008aac24: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008aac2a: 50                       push eax
008aac2b: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008aac31: 51                       push ecx
008aac32: 52                       push edx
008aac33: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008aac39: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008aac3f: c78580fcffff04000000     mov dword ptr [ebp - 0x380], 4
008aac49: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008aac4f: ff15d0104000             call dword ptr [0x4010d0]
008aac55: 50                       push eax
008aac56: 8d8578fcffff             lea eax, [ebp - 0x388]
008aac5c: 8d8d64feffff             lea ecx, [ebp - 0x19c]
008aac62: 50                       push eax
008aac63: 8d9508fdffff             lea edx, [ebp - 0x2f8]
008aac69: 51                       push ecx
008aac6a: 52                       push edx
008aac6b: ffd7                     call edi
008aac6d: 50                       push eax
008aac6e: 8d8514ffffff             lea eax, [ebp - 0xec]
008aac74: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008aac7a: 50                       push eax
008aac7b: 51                       push ecx
008aac7c: ffd7                     call edi
008aac7e: 8d95e8fcffff             lea edx, [ebp - 0x318]
008aac84: 50                       push eax
008aac85: 52                       push edx
008aac86: ff1504104000             call dword ptr [0x401004]
008aac8c: 50                       push eax
008aac8d: ff154c124000             call dword ptr [0x40124c]
008aac93: d9fa                     fsqrt 
008aac95: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008aac9f: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008aaca5: 8d45bc                   lea eax, [ebp - 0x44]
008aaca8: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008aacae: 50                       push eax
008aacaf: 51                       push ecx
008aacb0: 899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
008aacb6: 899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
008aacbc: ff15c0124000             call dword ptr [0x4012c0]
008aacc2: 50                       push eax
008aacc3: 8d9568fcffff             lea edx, [ebp - 0x398]
008aacc9: 8d85d8fcffff             lea eax, [ebp - 0x328]
008aaccf: 52                       push edx
008aacd0: 50                       push eax
008aacd1: ff1570124000             call dword ptr [0x401270]
008aacd7: 8d8d58fcffff             lea ecx, [ebp - 0x3a8]
008aacdd: 50                       push eax
008aacde: 8d9564feffff             lea edx, [ebp - 0x19c]
008aace4: 51                       push ecx
008aace5: 8d85c8fcffff             lea eax, [ebp - 0x338]
008aaceb: 52                       push edx
008aacec: 50                       push eax
008aaced: ffd7                     call edi
008aacef: 8d8db8fcffff             lea ecx, [ebp - 0x348]
008aacf5: 50                       push eax
008aacf6: 51                       push ecx
008aacf7: ff15c0114000             call dword ptr [0x4011c0]
008aacfd: 50                       push eax
008aacfe: ff154c124000             call dword ptr [0x40124c]
008aad04: d9ed                     fldln2 
008aad06: 8d9548fcffff             lea edx, [ebp - 0x3b8]
008aad0c: 8d4dcc                   lea ecx, [ebp - 0x34]
008aad0f: c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
008aad19: d9c9                     fxch st(1)
008aad1b: d9f1                     fyl2x 
008aad1d: dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
008aad23: ffd6                     call esi
008aad25: 8d8dd8fcffff             lea ecx, [ebp - 0x328]
008aad2b: ff1524104000             call dword ptr [0x401024]
008aad31: 8d55cc                   lea edx, [ebp - 0x34]
008aad34: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008aad3a: 52                       push edx
008aad3b: 68f0741801               push 0x11874f0
008aad40: 50                       push eax
008aad41: ff15c0114000             call dword ptr [0x4011c0]
008aad47: 8bd0                     mov edx, eax
008aad49: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
008aad4f: ffd6                     call esi
008aad51: 8b0d60771801             mov ecx, dword ptr [0x1187760]
008aad57: 8b1564771801             mov edx, dword ptr [0x1187764]
008aad5d: 898d90fcffff             mov dword ptr [ebp - 0x370], ecx
008aad63: 8d8588fcffff             lea eax, [ebp - 0x378]
008aad69: 68bc791801               push 0x11879bc
008aad6e: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008aad74: 50                       push eax
008aad75: 51                       push ecx
008aad76: 899594fcffff             mov dword ptr [ebp - 0x36c], edx
008aad7c: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008aad86: ff15c0114000             call dword ptr [0x4011c0]
008aad8c: 50                       push eax
008aad8d: ff154c124000             call dword ptr [0x40124c]
008aad93: d9fa                     fsqrt 
008aad95: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008aad98: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008aada2: 8d9578fcffff             lea edx, [ebp - 0x388]
008aada8: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008aadae: 8b4814                   mov ecx, dword ptr [eax + 0x14]
008aadb1: c1e104                   shl ecx, 4
008aadb4: 898d4cfbffff             mov dword ptr [ebp - 0x4b4], ecx
008aadba: 8b480c                   mov ecx, dword ptr [eax + 0xc]
008aadbd: 8b854cfbffff             mov eax, dword ptr [ebp - 0x4b4]
008aadc3: 2bc8                     sub ecx, eax
008aadc5: ffd6                     call esi
008aadc7: 8b0dd0721801             mov ecx, dword ptr [0x11872d0]
008aadcd: c78528ffffff01000000     mov dword ptr [ebp - 0xd8], 1
008aadd7: 898dd0fbffff             mov dword ptr [ebp - 0x430], ecx
008aaddd: 8b95d0fbffff             mov edx, dword ptr [ebp - 0x430]
008aade3: 8b8528ffffff             mov eax, dword ptr [ebp - 0xd8]
008aade9: 3bc2                     cmp eax, edx
008aadeb: 0f8fce010000             jg 0x8aafbf
008aadf1: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008aadf7: 898590fcffff             mov dword ptr [ebp - 0x370], eax
008aadfd: 8d9500feffff             lea edx, [ebp - 0x200]
008aae03: 51                       push ecx
008aae04: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008aae0a: 52                       push edx
008aae0b: 50                       push eax
008aae0c: c78588fcffff03000000     mov dword ptr [ebp - 0x378], 3
008aae16: ffd7                     call edi
008aae18: 8bd0                     mov edx, eax
008aae1a: 8d8da4feffff             lea ecx, [ebp - 0x15c]
008aae20: ffd6                     call esi
008aae22: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
008aae28: 8d95a4feffff             lea edx, [ebp - 0x15c]
008aae2e: 51                       push ecx
008aae2f: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008aae35: 52                       push edx
008aae36: 50                       push eax
008aae37: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008aae3d: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008aae43: c78580fcffff01000000     mov dword ptr [ebp - 0x380], 1
008aae4d: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008aae53: ffd7                     call edi
008aae55: 50                       push eax
008aae56: ff154c124000             call dword ptr [0x40124c]
008aae5c: d9ea                     fldl2e 
008aae5e: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
008aae64: 8d95d8fcffff             lea edx, [ebp - 0x328]
008aae6a: 51                       push ecx
008aae6b: 52                       push edx
008aae6c: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008aae76: c78560fcffff01000000     mov dword ptr [ebp - 0x3a0], 1
008aae80: 899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
008aae86: dec9                     fmulp st(1)
008aae88: d9c0                     fld st(0)
008aae8a: d9fc                     frndint 
008aae8c: d9c9                     fxch st(1)
008aae8e: d8e1                     fsub st(1)
008aae90: d9f0                     f2xm1 
008aae92: d9e8                     fld1 
008aae94: dec1                     faddp st(1)
008aae96: d9fd                     fscale 
008aae98: ddd9                     fstp st(1)
008aae9a: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008aaea0: ff15c0124000             call dword ptr [0x4012c0]
008aaea6: 50                       push eax
008aaea7: 8d85a4feffff             lea eax, [ebp - 0x15c]
008aaead: 8d8dc8fcffff             lea ecx, [ebp - 0x338]
008aaeb3: 50                       push eax
008aaeb4: 51                       push ecx
008aaeb5: ffd7                     call edi
008aaeb7: 50                       push eax
008aaeb8: ff154c124000             call dword ptr [0x40124c]
008aaebe: d9ea                     fldl2e 
008aaec0: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008aaec3: c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
008aaecd: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008aaed3: dec9                     fmulp st(1)
008aaed5: d9c0                     fld st(0)
008aaed7: d9fc                     frndint 
008aaed9: d9c9                     fxch st(1)
008aaedb: d8e1                     fsub st(1)
008aaedd: d9f0                     f2xm1 
008aaedf: d9e8                     fld1 
008aaee1: dec1                     faddp st(1)
008aaee3: d9fd                     fscale 
008aaee5: ddd9                     fstp st(1)
008aaee7: dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
008aaeed: 8b5014                   mov edx, dword ptr [eax + 0x14]
008aaef0: 8b400c                   mov eax, dword ptr [eax + 0xc]
008aaef3: c1e204                   shl edx, 4
008aaef6: 2bc2                     sub eax, edx
008aaef8: 8d9528fdffff             lea edx, [ebp - 0x2d8]
008aaefe: 50                       push eax
008aaeff: 51                       push ecx
008aaf00: 52                       push edx
008aaf01: ff15c0114000             call dword ptr [0x4011c0]
008aaf07: 50                       push eax
008aaf08: 8d8578fcffff             lea eax, [ebp - 0x388]
008aaf0e: 50                       push eax
008aaf0f: 8d8d84feffff             lea ecx, [ebp - 0x17c]
008aaf15: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008aaf1b: 51                       push ecx
008aaf1c: 52                       push edx
008aaf1d: ff1570124000             call dword ptr [0x401270]
008aaf23: 50                       push eax
008aaf24: 8d8568fcffff             lea eax, [ebp - 0x398]
008aaf2a: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008aaf30: 50                       push eax
008aaf31: 51                       push ecx
008aaf32: ffd7                     call edi
008aaf34: 50                       push eax
008aaf35: 8d9558fcffff             lea edx, [ebp - 0x3a8]
008aaf3b: 8d8584feffff             lea eax, [ebp - 0x17c]
008aaf41: 52                       push edx
008aaf42: 8d8de8fcffff             lea ecx, [ebp - 0x318]
008aaf48: 50                       push eax
008aaf49: 51                       push ecx
008aaf4a: ff1504104000             call dword ptr [0x401004]
008aaf50: 50                       push eax
008aaf51: 8d9548fcffff             lea edx, [ebp - 0x3b8]
008aaf57: 8d85b8fcffff             lea eax, [ebp - 0x348]
008aaf5d: 52                       push edx
008aaf5e: 50                       push eax
008aaf5f: ffd7                     call edi
008aaf61: 8d8da8fcffff             lea ecx, [ebp - 0x358]
008aaf67: 50                       push eax
008aaf68: 51                       push ecx
008aaf69: ff1570124000             call dword ptr [0x401270]
008aaf6f: 8d9598fcffff             lea edx, [ebp - 0x368]
008aaf75: 50                       push eax
008aaf76: 52                       push edx
008aaf77: ffd7                     call edi
008aaf79: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008aaf7f: 8bd0                     mov edx, eax
008aaf81: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008aaf84: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008aaf87: c1e104                   shl ecx, 4
008aaf8a: 03480c                   add ecx, dword ptr [eax + 0xc]
008aaf8d: ffd6                     call esi
008aaf8f: 8d85a8fcffff             lea eax, [ebp - 0x358]
008aaf95: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008aaf9b: 50                       push eax
008aaf9c: 51                       push ecx
008aaf9d: 53                       push ebx
008aaf9e: ff1548104000             call dword ptr [0x401048]
008aafa4: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008aafaa: b801000000               mov eax, 1
008aafaf: 83c40c                   add esp, 0xc
008aafb2: 03c8                     add ecx, eax
008aafb4: 898d28ffffff             mov dword ptr [ebp - 0xd8], ecx
008aafba: e91efeffff               jmp 0x8aaddd
008aafbf: 8d9584feffff             lea edx, [ebp - 0x17c]
008aafc5: 8d8588fcffff             lea eax, [ebp - 0x378]
008aafcb: 52                       push edx
008aafcc: 50                       push eax
008aafcd: c78590fcffff01000000     mov dword ptr [ebp - 0x370], 1
008aafd7: c78588fcffff02800000     mov dword ptr [ebp - 0x378], 0x8002
008aafe1: ff150c114000             call dword ptr [0x40110c]
008aafe7: 6685c0                   test ax, ax
008aafea: c78590fcffff01000000     mov dword ptr [ebp - 0x370], 1
008aaff4: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008aaffa: 7408                     je 0x8ab004
008aaffc: 8d9588fcffff             lea edx, [ebp - 0x378]
008ab002: eb1d                     jmp 0x8ab021
008ab004: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008ab00a: 8d9584feffff             lea edx, [ebp - 0x17c]
008ab010: 51                       push ecx
008ab011: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008ab017: 52                       push edx
008ab018: 50                       push eax
008ab019: ff15c0114000             call dword ptr [0x4011c0]
008ab01f: 8bd0                     mov edx, eax
008ab021: 8d8dc0fdffff             lea ecx, [ebp - 0x240]
008ab027: ffd6                     call esi
008ab029: a158831801               mov eax, dword ptr [0x1188358]
008ab02e: babc791801               mov edx, 0x11879bc
008ab033: 8b4814                   mov ecx, dword ptr [eax + 0x14]
008ab036: c1e104                   shl ecx, 4
008ab039: 898d48fbffff             mov dword ptr [ebp - 0x4b8], ecx
008ab03f: 8b480c                   mov ecx, dword ptr [eax + 0xc]
008ab042: 8b8548fbffff             mov eax, dword ptr [ebp - 0x4b8]
008ab048: 2bc8                     sub ecx, eax
008ab04a: ff158c124000             call dword ptr [0x40128c]
008ab050: 8b0dd0721801             mov ecx, dword ptr [0x11872d0]
008ab056: c78528ffffff01000000     mov dword ptr [ebp - 0xd8], 1
008ab060: 898d98fbffff             mov dword ptr [ebp - 0x468], ecx
008ab066: 8b9598fbffff             mov edx, dword ptr [ebp - 0x468]
008ab06c: 8b8528ffffff             mov eax, dword ptr [ebp - 0xd8]
008ab072: 3bc2                     cmp eax, edx
008ab074: 0f8fb9000000             jg 0x8ab133
008ab07a: a160771801               mov eax, dword ptr [0x1187760]
008ab07f: 8b0d64771801             mov ecx, dword ptr [0x1187764]
008ab085: 898580fcffff             mov dword ptr [ebp - 0x380], eax
008ab08b: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008ab08e: 8d9578fcffff             lea edx, [ebp - 0x388]
008ab094: 898d84fcffff             mov dword ptr [ebp - 0x37c], ecx
008ab09a: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008ab0a0: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008ab0aa: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008ab0b0: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008ab0b6: 52                       push edx
008ab0b7: 8b5014                   mov edx, dword ptr [eax + 0x14]
008ab0ba: 2bca                     sub ecx, edx
008ab0bc: 8b500c                   mov edx, dword ptr [eax + 0xc]
008ab0bf: c1e104                   shl ecx, 4
008ab0c2: 03ca                     add ecx, edx
008ab0c4: 8d9588fcffff             lea edx, [ebp - 0x378]
008ab0ca: 51                       push ecx
008ab0cb: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008ab0d1: 52                       push edx
008ab0d2: 50                       push eax
008ab0d3: ff15d0104000             call dword ptr [0x4010d0]
008ab0d9: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008ab0df: 50                       push eax
008ab0e0: 51                       push ecx
008ab0e1: ffd7                     call edi
008ab0e3: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008ab0e9: 8bd0                     mov edx, eax
008ab0eb: a158831801               mov eax, dword ptr [0x1188358]
008ab0f0: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008ab0f3: c1e104                   shl ecx, 4
008ab0f6: 03480c                   add ecx, dword ptr [eax + 0xc]
008ab0f9: ffd6                     call esi
008ab0fb: a15c831801               mov eax, dword ptr [0x118835c]
008ab100: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008ab106: 8d9500feffff             lea edx, [ebp - 0x200]
008ab10c: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008ab10f: c1e104                   shl ecx, 4
008ab112: 03480c                   add ecx, dword ptr [eax + 0xc]
008ab115: ff158c124000             call dword ptr [0x40128c]
008ab11b: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008ab121: b801000000               mov eax, 1
008ab126: 03c8                     add ecx, eax
008ab128: 898d28ffffff             mov dword ptr [ebp - 0xd8], ecx
008ab12e: e933ffffff               jmp 0x8ab066
008ab133: 8d9588fcffff             lea edx, [ebp - 0x378]
008ab139: 8d8544feffff             lea eax, [ebp - 0x1bc]
008ab13f: 52                       push edx
008ab140: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008ab146: 50                       push eax
008ab147: 51                       push ecx
008ab148: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008ab14e: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008ab154: ff15c0114000             call dword ptr [0x4011c0]
008ab15a: 50                       push eax
008ab15b: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008ab161: 68bc791801               push 0x11879bc
008ab166: 52                       push edx
008ab167: ffd7                     call edi
008ab169: 8bd0                     mov edx, eax
008ab16b: a160831801               mov eax, dword ptr [0x1188360]
008ab170: 8b4814                   mov ecx, dword ptr [eax + 0x14]
008ab173: c1e104                   shl ecx, 4
008ab176: 898d44fbffff             mov dword ptr [ebp - 0x4bc], ecx
008ab17c: 8b480c                   mov ecx, dword ptr [eax + 0xc]
008ab17f: 8b8544fbffff             mov eax, dword ptr [ebp - 0x4bc]
008ab185: 2bc8                     sub ecx, eax
008ab187: ffd6                     call esi
008ab189: 8b0d60771801             mov ecx, dword ptr [0x1187760]
008ab18f: 8b1564771801             mov edx, dword ptr [0x1187764]
008ab195: a160831801               mov eax, dword ptr [0x1188360]
008ab19a: 898d90fcffff             mov dword ptr [ebp - 0x370], ecx
008ab1a0: 899594fcffff             mov dword ptr [ebp - 0x36c], edx
008ab1a6: c78588fcffff05000000     mov dword ptr [ebp - 0x378], 5
008ab1b0: 8b4814                   mov ecx, dword ptr [eax + 0x14]
008ab1b3: 8b500c                   mov edx, dword ptr [eax + 0xc]
008ab1b6: c1e104                   shl ecx, 4
008ab1b9: 2bd1                     sub edx, ecx
008ab1bb: 8d8588fcffff             lea eax, [ebp - 0x378]
008ab1c1: 52                       push edx
008ab1c2: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008ab1c8: 50                       push eax
008ab1c9: 51                       push ecx
008ab1ca: ff15c0114000             call dword ptr [0x4011c0]
008ab1d0: 50                       push eax
008ab1d1: ff154c124000             call dword ptr [0x40124c]
008ab1d7: d9fa                     fsqrt 
008ab1d9: 8d9578fcffff             lea edx, [ebp - 0x388]
008ab1df: 8d4ddc                   lea ecx, [ebp - 0x24]
008ab1e2: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008ab1ec: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008ab1f2: ffd6                     call esi
008ab1f4: 8d9588fcffff             lea edx, [ebp - 0x378]
008ab1fa: 8d8d90fdffff             lea ecx, [ebp - 0x270]
008ab200: c78590fcffff00000000     mov dword ptr [ebp - 0x370], 0
008ab20a: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008ab210: ffd6                     call esi
008ab212: 8b15d0721801             mov edx, dword ptr [0x11872d0]
008ab218: c78528ffffff01000000     mov dword ptr [ebp - 0xd8], 1
008ab222: 899590fbffff             mov dword ptr [ebp - 0x470], edx
008ab228: 8b8590fbffff             mov eax, dword ptr [ebp - 0x470]
008ab22e: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008ab234: 3bc8                     cmp ecx, eax
008ab236: 0f8fa1020000             jg 0x8ab4dd
008ab23c: 8d8d88fcffff             lea ecx, [ebp - 0x378]
008ab242: 8d9544feffff             lea edx, [ebp - 0x1bc]
008ab248: 51                       push ecx
008ab249: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008ab24f: 52                       push edx
008ab250: 50                       push eax
008ab251: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008ab257: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008ab25d: ff15c0114000             call dword ptr [0x4011c0]
008ab263: 50                       push eax
008ab264: ff154c124000             call dword ptr [0x40124c]
008ab26a: d9fa                     fsqrt 
008ab26c: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
008ab26f: 8b9528ffffff             mov edx, dword ptr [ebp - 0xd8]
008ab275: 8d8d78fcffff             lea ecx, [ebp - 0x388]
008ab27b: c78578fcffff05000000     mov dword ptr [ebp - 0x388], 5
008ab285: 51                       push ecx
008ab286: dd9d80fcffff             fstp qword ptr [ebp - 0x380]
008ab28c: 8b4814                   mov ecx, dword ptr [eax + 0x14]
008ab28f: 2bd1                     sub edx, ecx
008ab291: 8b480c                   mov ecx, dword ptr [eax + 0xc]
008ab294: c1e204                   shl edx, 4
008ab297: 03d1                     add edx, ecx
008ab299: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008ab29f: 52                       push edx
008ab2a0: 50                       push eax
008ab2a1: ffd7                     call edi
008ab2a3: 8bd0                     mov edx, eax
008ab2a5: 8d4d8c                   lea ecx, [ebp - 0x74]
008ab2a8: ffd6                     call esi
008ab2aa: 8d8d00feffff             lea ecx, [ebp - 0x200]
008ab2b0: 8d9588fcffff             lea edx, [ebp - 0x378]
008ab2b6: 51                       push ecx
008ab2b7: 8d8528fdffff             lea eax, [ebp - 0x2d8]
008ab2bd: 52                       push edx
008ab2be: 50                       push eax
008ab2bf: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008ab2c5: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008ab2cb: 899d80fcffff             mov dword ptr [ebp - 0x380], ebx
008ab2d1: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008ab2d7: ff15d0104000             call dword ptr [0x4010d0]
008ab2dd: 8d4d8c                   lea ecx, [ebp - 0x74]
008ab2e0: 50                       push eax
008ab2e1: 8d55dc                   lea edx, [ebp - 0x24]
008ab2e4: 51                       push ecx
008ab2e5: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008ab2eb: 52                       push edx
008ab2ec: 50                       push eax
008ab2ed: ff1504104000             call dword ptr [0x401004]
008ab2f3: 8d8d78fcffff             lea ecx, [ebp - 0x388]
008ab2f9: 50                       push eax
008ab2fa: 8d9508fdffff             lea edx, [ebp - 0x2f8]
008ab300: 51                       push ecx
008ab301: 52                       push edx
008ab302: ff15d0104000             call dword ptr [0x4010d0]
008ab308: 50                       push eax
008ab309: 8d85f8fcffff             lea eax, [ebp - 0x308]
008ab30f: 50                       push eax
008ab310: ff1570124000             call dword ptr [0x401270]
008ab316: 50                       push eax
008ab317: ff154c124000             call dword ptr [0x40124c]
008ab31d: d9fa                     fsqrt 
008ab31f: 8d8d90fdffff             lea ecx, [ebp - 0x270]
008ab325: 8d9568fcffff             lea edx, [ebp - 0x398]
008ab32b: 51                       push ecx
008ab32c: 8d85e8fcffff             lea eax, [ebp - 0x318]
008ab332: 52                       push edx
008ab333: 50                       push eax
008ab334: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008ab33e: dd9d70fcffff             fstp qword ptr [ebp - 0x390]
008ab344: ff1570124000             call dword ptr [0x401270]
008ab34a: 8d8d00feffff             lea ecx, [ebp - 0x200]
008ab350: 50                       push eax
008ab351: 8d95d8fcffff             lea edx, [ebp - 0x328]
008ab357: 51                       push ecx
008ab358: 52                       push edx
008ab359: ff1504104000             call dword ptr [0x401004]
008ab35f: 8bd0                     mov edx, eax
008ab361: 8d8d50fdffff             lea ecx, [ebp - 0x2b0]
008ab367: ffd6                     call esi
008ab369: 8d85e8fcffff             lea eax, [ebp - 0x318]
008ab36f: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008ab375: 50                       push eax
008ab376: 51                       push ecx
008ab377: 53                       push ebx
008ab378: ff1548104000             call dword ptr [0x401048]
008ab37e: 8b1560771801             mov edx, dword ptr [0x1187760]
008ab384: a164771801               mov eax, dword ptr [0x1187764]
008ab389: 83c40c                   add esp, 0xc
008ab38c: 899570fcffff             mov dword ptr [ebp - 0x390], edx
008ab392: 8d8d68fcffff             lea ecx, [ebp - 0x398]
008ab398: 898574fcffff             mov dword ptr [ebp - 0x38c], eax
008ab39e: 8d558c                   lea edx, [ebp - 0x74]
008ab3a1: 51                       push ecx
008ab3a2: 8d8588fcffff             lea eax, [ebp - 0x378]
008ab3a8: 52                       push edx
008ab3a9: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008ab3af: 50                       push eax
008ab3b0: 51                       push ecx
008ab3b1: c78568fcffff05000000     mov dword ptr [ebp - 0x398], 5
008ab3bb: 899d90fcffff             mov dword ptr [ebp - 0x370], ebx
008ab3c1: 899d88fcffff             mov dword ptr [ebp - 0x378], ebx
008ab3c7: 899d80fcffff             mov dword ptr [ebp - 0x380], ebx
008ab3cd: 899d78fcffff             mov dword ptr [ebp - 0x388], ebx
008ab3d3: ff15d0104000             call dword ptr [0x4010d0]
008ab3d9: 50                       push eax
008ab3da: 8d95c0fdffff             lea edx, [ebp - 0x240]
008ab3e0: 8d8550fdffff             lea eax, [ebp - 0x2b0]
008ab3e6: 52                       push edx
008ab3e7: 8d8d18fdffff             lea ecx, [ebp - 0x2e8]
008ab3ed: 50                       push eax
008ab3ee: 51                       push ecx
008ab3ef: ffd7                     call edi
008ab3f1: 50                       push eax
008ab3f2: 8d9578fcffff             lea edx, [ebp - 0x388]
008ab3f8: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008ab3fe: 52                       push edx
008ab3ff: 50                       push eax
008ab400: ff15d0104000             call dword ptr [0x4010d0]
008ab406: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008ab40c: 50                       push eax
008ab40d: 51                       push ecx
008ab40e: ff1570124000             call dword ptr [0x401270]
008ab414: 8d95e8fcffff             lea edx, [ebp - 0x318]
008ab41a: 50                       push eax
008ab41b: 52                       push edx
008ab41c: ffd7                     call edi
008ab41e: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008ab424: 8bd0                     mov edx, eax
008ab426: a160831801               mov eax, dword ptr [0x1188360]
008ab42b: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008ab42e: c1e104                   shl ecx, 4
008ab431: 03480c                   add ecx, dword ptr [eax + 0xc]
008ab434: ffd6                     call esi
008ab436: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008ab43c: ff1524104000             call dword ptr [0x401024]
008ab442: 8d8500feffff             lea eax, [ebp - 0x200]
008ab448: 8d8dc0fdffff             lea ecx, [ebp - 0x240]
008ab44e: 50                       push eax
008ab44f: 8d9550fdffff             lea edx, [ebp - 0x2b0]
008ab455: 51                       push ecx
008ab456: 8d8590fdffff             lea eax, [ebp - 0x270]
008ab45c: 52                       push edx
008ab45d: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008ab463: 50                       push eax
008ab464: 51                       push ecx
008ab465: ff1504104000             call dword ptr [0x401004]
008ab46b: 8d9518fdffff             lea edx, [ebp - 0x2e8]
008ab471: 50                       push eax
008ab472: 52                       push edx
008ab473: ffd7                     call edi
008ab475: 50                       push eax
008ab476: 8d8508fdffff             lea eax, [ebp - 0x2f8]
008ab47c: 50                       push eax
008ab47d: ff1570124000             call dword ptr [0x401270]
008ab483: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008ab489: 8bd0                     mov edx, eax
008ab48b: a164831801               mov eax, dword ptr [0x1188364]
008ab490: 2b4814                   sub ecx, dword ptr [eax + 0x14]
008ab493: c1e104                   shl ecx, 4
008ab496: 03480c                   add ecx, dword ptr [eax + 0xc]
008ab499: ffd6                     call esi
008ab49b: 8d8d08fdffff             lea ecx, [ebp - 0x2f8]
008ab4a1: ff1524104000             call dword ptr [0x401024]
008ab4a7: 8d558c                   lea edx, [ebp - 0x74]
008ab4aa: 8d4ddc                   lea ecx, [ebp - 0x24]
008ab4ad: ff158c124000             call dword ptr [0x40128c]
008ab4b3: 8d9550fdffff             lea edx, [ebp - 0x2b0]
008ab4b9: 8d8d90fdffff             lea ecx, [ebp - 0x270]
008ab4bf: ff158c124000             call dword ptr [0x40128c]
008ab4c5: 8b8d28ffffff             mov ecx, dword ptr [ebp - 0xd8]
008ab4cb: b801000000               mov eax, 1
008ab4d0: 03c8                     add ecx, eax
008ab4d2: 898d28ffffff             mov dword ptr [ebp - 0xd8], ecx
008ab4d8: e94bfdffff               jmp 0x8ab228
008ab4dd: 9b                       wait 
008ab4de: 68c9b68a00               push 0x8ab6c9
008ab4e3: e98c000000               jmp 0x8ab574
008ab4e8: 8d8d48fdffff             lea ecx, [ebp - 0x2b8]
008ab4ee: 8d954cfdffff             lea edx, [ebp - 0x2b4]
008ab4f4: 51                       push ecx
008ab4f5: 52                       push edx
008ab4f6: 6a02                     push 2
008ab4f8: ff1538124000             call dword ptr [0x401238]
008ab4fe: 8d8538fdffff             lea eax, [ebp - 0x2c8]
008ab504: 8d8d3cfdffff             lea ecx, [ebp - 0x2c4]
008ab50a: 50                       push eax
008ab50b: 8d9540fdffff             lea edx, [ebp - 0x2c0]
008ab511: 51                       push ecx
008ab512: 8d8544fdffff             lea eax, [ebp - 0x2bc]
008ab518: 52                       push edx
008ab519: 50                       push eax
008ab51a: 6a04                     push 4
008ab51c: ff1560104000             call dword ptr [0x401060]
008ab522: 8d8d98fcffff             lea ecx, [ebp - 0x368]
008ab528: 8d95a8fcffff             lea edx, [ebp - 0x358]
008ab52e: 51                       push ecx
008ab52f: 8d85b8fcffff             lea eax, [ebp - 0x348]
008ab535: 52                       push edx
008ab536: 8d8dc8fcffff             lea ecx, [ebp - 0x338]
008ab53c: 50                       push eax
008ab53d: 8d95d8fcffff             lea edx, [ebp - 0x328]
008ab543: 51                       push ecx
008ab544: 8d85e8fcffff             lea eax, [ebp - 0x318]
008ab54a: 52                       push edx
008ab54b: 8d8df8fcffff             lea ecx, [ebp - 0x308]
008ab551: 50                       push eax
008ab552: 8d9508fdffff             lea edx, [ebp - 0x2f8]
008ab558: 51                       push ecx
008ab559: 8d8518fdffff             lea eax, [ebp - 0x2e8]
008ab55f: 52                       push edx
008ab560: 8d8d28fdffff             lea ecx, [ebp - 0x2d8]
008ab566: 50                       push eax
008ab567: 51                       push ecx
008ab568: 6a0a                     push 0xa
008ab56a: ff1548104000             call dword ptr [0x401048]
008ab570: 83c44c                   add esp, 0x4c
008ab573: c3                       ret 
008ab574: 8d8df0fbffff             lea ecx, [ebp - 0x410]
008ab57a: ff15ec124000             call dword ptr [0x4012ec]
008ab580: 8d55ec                   lea edx, [ebp - 0x14]
008ab583: 52                       push edx
008ab584: 6a00                     push 0
008ab586: ff15bc104000             call dword ptr [0x4010bc]
008ab58c: 8b3524104000             mov esi, dword ptr [0x401024]
008ab592: 8d4ddc                   lea ecx, [ebp - 0x24]
008ab595: ffd6                     call esi
008ab597: 8d4dcc                   lea ecx, [ebp - 0x34]
008ab59a: ffd6                     call esi
008ab59c: 8d4dbc                   lea ecx, [ebp - 0x44]
008ab59f: ffd6                     call esi
008ab5a1: 8d4dac                   lea ecx, [ebp - 0x54]
008ab5a4: ffd6                     call esi
008ab5a6: 8d4d9c                   lea ecx, [ebp - 0x64]
008ab5a9: ffd6                     call esi
008ab5ab: 8d4d8c                   lea ecx, [ebp - 0x74]
008ab5ae: ffd6                     call esi
008ab5b0: 8d8d7cffffff             lea ecx, [ebp - 0x84]
008ab5b6: ffd6                     call esi
008ab5b8: 8d8d6cffffff             lea ecx, [ebp - 0x94]
008ab5be: ffd6                     call esi
008ab5c0: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
008ab5c6: ffd6                     call esi
008ab5c8: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
008ab5ce: ffd6                     call esi
008ab5d0: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
008ab5d6: ffd6                     call esi
008ab5d8: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
008ab5de: ffd6                     call esi
008ab5e0: 8d8d14ffffff             lea ecx, [ebp - 0xec]
008ab5e6: ffd6                     call esi
008ab5e8: 8d8d04ffffff             lea ecx, [ebp - 0xfc]
008ab5ee: ffd6                     call esi
008ab5f0: 8d8df4feffff             lea ecx, [ebp - 0x10c]
008ab5f6: ffd6                     call esi
008ab5f8: 8d8de4feffff             lea ecx, [ebp - 0x11c]
008ab5fe: ffd6                     call esi
008ab600: 8d8dd4feffff             lea ecx, [ebp - 0x12c]
008ab606: ffd6                     call esi
008ab608: 8d8dc4feffff             lea ecx, [ebp - 0x13c]
008ab60e: ffd6                     call esi
008ab610: 8d8db4feffff             lea ecx, [ebp - 0x14c]
008ab616: ffd6                     call esi
008ab618: 8d8da4feffff             lea ecx, [ebp - 0x15c]
008ab61e: ffd6                     call esi
008ab620: 8d8d94feffff             lea ecx, [ebp - 0x16c]
008ab626: ffd6                     call esi
008ab628: 8d8d84feffff             lea ecx, [ebp - 0x17c]
008ab62e: ffd6                     call esi
008ab630: 8d8d74feffff             lea ecx, [ebp - 0x18c]
008ab636: ffd6                     call esi
008ab638: 8d8d64feffff             lea ecx, [ebp - 0x19c]
008ab63e: ffd6                     call esi
008ab640: 8d8d54feffff             lea ecx, [ebp - 0x1ac]
008ab646: ffd6                     call esi
008ab648: 8d8d44feffff             lea ecx, [ebp - 0x1bc]
008ab64e: ffd6                     call esi
008ab650: 8d8d34feffff             lea ecx, [ebp - 0x1cc]
008ab656: ffd6                     call esi
008ab658: 8d8d24feffff             lea ecx, [ebp - 0x1dc]
008ab65e: ffd6                     call esi
008ab660: 8d8d14feffff             lea ecx, [ebp - 0x1ec]
008ab666: ffd6                     call esi
008ab668: 8d8d00feffff             lea ecx, [ebp - 0x200]
008ab66e: ffd6                     call esi
008ab670: 8d8df0fdffff             lea ecx, [ebp - 0x210]
008ab676: ffd6                     call esi
008ab678: 8d8de0fdffff             lea ecx, [ebp - 0x220]
008ab67e: ffd6                     call esi
008ab680: 8d8dd0fdffff             lea ecx, [ebp - 0x230]
008ab686: ffd6                     call esi
008ab688: 8d8dc0fdffff             lea ecx, [ebp - 0x240]
008ab68e: ffd6                     call esi
008ab690: 8d8db0fdffff             lea ecx, [ebp - 0x250]
008ab696: ffd6                     call esi
008ab698: 8d8da0fdffff             lea ecx, [ebp - 0x260]
008ab69e: ffd6                     call esi
008ab6a0: 8d8d90fdffff             lea ecx, [ebp - 0x270]
008ab6a6: ffd6                     call esi
008ab6a8: 8d8d80fdffff             lea ecx, [ebp - 0x280]
008ab6ae: ffd6                     call esi
008ab6b0: 8d8d70fdffff             lea ecx, [ebp - 0x290]
008ab6b6: ffd6                     call esi
008ab6b8: 8d8d60fdffff             lea ecx, [ebp - 0x2a0]
008ab6be: ffd6                     call esi
008ab6c0: 8d8d50fdffff             lea ecx, [ebp - 0x2b0]
008ab6c6: ffd6                     call esi
008ab6c8: c3                       ret 
008ab6c9: 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
008ab6cc: 5f                       pop edi
008ab6cd: 5e                       pop esi
008ab6ce: 33c0                     xor eax, eax
008ab6d0: 64890d00000000           mov dword ptr fs:[0], ecx
008ab6d7: 5b                       pop ebx
008ab6d8: 8be5                     mov esp, ebp
008ab6da: 5d                       pop ebp
008ab6db: c20400                   ret 4
008ab6de: 90                       nop 
008ab6df: 90                       nop 
