00ff51b0  55                       push ebp
00ff51b1  8bec                     mov ebp, esp
00ff51b3  83ec08                   sub esp, 8
00ff51b6  6886714100               push 0x417186
00ff51bb  64a100000000             mov eax, dword ptr fs:[0]
00ff51c1  50                       push eax
00ff51c2  64892500000000           mov dword ptr fs:[0], esp
00ff51c9  81ec34040000             sub esp, 0x434
00ff51cf  53                       push ebx
00ff51d0  56                       push esi
00ff51d1  57                       push edi
00ff51d2  8965f8                   mov dword ptr [ebp - 8], esp
00ff51d5  c745fc20544100           mov dword ptr [ebp - 4], 0x415420
00ff51dc  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff51e1  33ff                     xor edi, edi
00ff51e3  3bc7                     cmp eax, edi
00ff51e5  897de0                   mov dword ptr [ebp - 0x20], edi
00ff51e8  897dd0                   mov dword ptr [ebp - 0x30], edi
00ff51eb  897dc0                   mov dword ptr [ebp - 0x40], edi
00ff51ee  897db0                   mov dword ptr [ebp - 0x50], edi
00ff51f1  897da0                   mov dword ptr [ebp - 0x60], edi
00ff51f4  897d90                   mov dword ptr [ebp - 0x70], edi
00ff51f7  897d80                   mov dword ptr [ebp - 0x80], edi
00ff51fa  89bd70ffffff             mov dword ptr [ebp - 0x90], edi
00ff5200  89bd60ffffff             mov dword ptr [ebp - 0xa0], edi
00ff5206  89bd50ffffff             mov dword ptr [ebp - 0xb0], edi
00ff520c  89bd40ffffff             mov dword ptr [ebp - 0xc0], edi
00ff5212  89bd30ffffff             mov dword ptr [ebp - 0xd0], edi
00ff5218  89bd20ffffff             mov dword ptr [ebp - 0xe0], edi
00ff521e  89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
00ff5224  89bdfcfeffff             mov dword ptr [ebp - 0x104], edi
00ff522a  89bdecfeffff             mov dword ptr [ebp - 0x114], edi
00ff5230  89bddcfeffff             mov dword ptr [ebp - 0x124], edi
00ff5236  89bdccfeffff             mov dword ptr [ebp - 0x134], edi
00ff523c  89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
00ff5242  89bdacfeffff             mov dword ptr [ebp - 0x154], edi
00ff5248  89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
00ff524e  89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
00ff5254  89bd7cfeffff             mov dword ptr [ebp - 0x184], edi
00ff525a  89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
00ff5260  89bd5cfeffff             mov dword ptr [ebp - 0x1a4], edi
00ff5266  89bd4cfeffff             mov dword ptr [ebp - 0x1b4], edi
00ff526c  89bd3cfeffff             mov dword ptr [ebp - 0x1c4], edi
00ff5272  89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
00ff5278  89bd1cfeffff             mov dword ptr [ebp - 0x1e4], edi
00ff527e  89bd0cfeffff             mov dword ptr [ebp - 0x1f4], edi
00ff5284  89bd08feffff             mov dword ptr [ebp - 0x1f8], edi
00ff528a  89bdf8fdffff             mov dword ptr [ebp - 0x208], edi
00ff5290  89bde8fdffff             mov dword ptr [ebp - 0x218], edi
00ff5296  89bdd8fdffff             mov dword ptr [ebp - 0x228], edi
00ff529c  89bdc8fdffff             mov dword ptr [ebp - 0x238], edi
00ff52a2  89bdb8fdffff             mov dword ptr [ebp - 0x248], edi
00ff52a8  89bda4fdffff             mov dword ptr [ebp - 0x25c], edi
00ff52ae  89bd94fdffff             mov dword ptr [ebp - 0x26c], edi
00ff52b4  89bd84fdffff             mov dword ptr [ebp - 0x27c], edi
00ff52ba  89bd74fdffff             mov dword ptr [ebp - 0x28c], edi
00ff52c0  89bd64fdffff             mov dword ptr [ebp - 0x29c], edi
00ff52c6  89bd54fdffff             mov dword ptr [ebp - 0x2ac], edi
00ff52cc  89bd44fdffff             mov dword ptr [ebp - 0x2bc], edi
00ff52d2  89bd34fdffff             mov dword ptr [ebp - 0x2cc], edi
00ff52d8  89bd24fdffff             mov dword ptr [ebp - 0x2dc], edi
00ff52de  89bd20fdffff             mov dword ptr [ebp - 0x2e0], edi
00ff52e4  89bd1cfdffff             mov dword ptr [ebp - 0x2e4], edi
00ff52ea  89bd18fdffff             mov dword ptr [ebp - 0x2e8], edi
00ff52f0  89bd08fdffff             mov dword ptr [ebp - 0x2f8], edi
00ff52f6  89bdf8fcffff             mov dword ptr [ebp - 0x308], edi
00ff52fc  89bde8fcffff             mov dword ptr [ebp - 0x318], edi
00ff5302  89bdd8fcffff             mov dword ptr [ebp - 0x328], edi
00ff5308  89bdc8fcffff             mov dword ptr [ebp - 0x338], edi
00ff530e  89bdb8fcffff             mov dword ptr [ebp - 0x348], edi
00ff5314  89bda8fcffff             mov dword ptr [ebp - 0x358], edi
00ff531a  89bd98fcffff             mov dword ptr [ebp - 0x368], edi
00ff5320  89bd88fcffff             mov dword ptr [ebp - 0x378], edi
00ff5326  89bd78fcffff             mov dword ptr [ebp - 0x388], edi
00ff532c  89bd68fcffff             mov dword ptr [ebp - 0x398], edi
00ff5332  89bd58fcffff             mov dword ptr [ebp - 0x3a8], edi
00ff5338  89bd48fcffff             mov dword ptr [ebp - 0x3b8], edi
00ff533e  89bd38fcffff             mov dword ptr [ebp - 0x3c8], edi
00ff5344  89bd28fcffff             mov dword ptr [ebp - 0x3d8], edi
00ff534a  89bd18fcffff             mov dword ptr [ebp - 0x3e8], edi
00ff5350  89bd08fcffff             mov dword ptr [ebp - 0x3f8], edi
00ff5356  89bdf8fbffff             mov dword ptr [ebp - 0x408], edi
00ff535c  89bde4fbffff             mov dword ptr [ebp - 0x41c], edi
00ff5362  7515                     jne 0xff5379
00ff5364  68b4901801               push 0x11890b4
00ff5369  687c044300               push 0x43047c
00ff536e  ff1518124000             call dword ptr [0x401218]
00ff5374  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff5379  8b08                     mov ecx, dword ptr [eax]
00ff537b  50                       push eax
00ff537c  ff9134030000             call dword ptr [ecx + 0x334]
00ff5382  8d951cfdffff             lea edx, [ebp - 0x2e4]
00ff5388  50                       push eax
00ff5389  52                       push edx
00ff538a  ff15e4104000             call dword ptr [0x4010e4]
00ff5390  8bf0                     mov esi, eax
00ff5392  8d8d18fdffff             lea ecx, [ebp - 0x2e8]
00ff5398  51                       push ecx
00ff5399  6a06                     push 6
00ff539b  8b06                     mov eax, dword ptr [esi]
00ff539d  56                       push esi
00ff539e  ff5040                   call dword ptr [eax + 0x40]
00ff53a1  3bc7                     cmp eax, edi
00ff53a3  dbe2                     fnclex 
00ff53a5  7d0f                     jge 0xff53b6
00ff53a7  6a40                     push 0x40
00ff53a9  6868214500               push 0x452168
00ff53ae  56                       push esi
00ff53af  50                       push eax
00ff53b0  ff15a0104000             call dword ptr [0x4010a0]
00ff53b6  8b8518fdffff             mov eax, dword ptr [ebp - 0x2e8]
00ff53bc  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff53c2  51                       push ecx
00ff53c3  50                       push eax
00ff53c4  8b10                     mov edx, dword ptr [eax]
00ff53c6  8bf0                     mov esi, eax
00ff53c8  ff92a0000000             call dword ptr [edx + 0xa0]
00ff53ce  3bc7                     cmp eax, edi
00ff53d0  dbe2                     fnclex 
00ff53d2  7d12                     jge 0xff53e6
00ff53d4  68a0000000               push 0xa0
00ff53d9  68dc324500               push 0x4532dc
00ff53de  56                       push esi
00ff53df  50                       push eax
00ff53e0  ff15a0104000             call dword ptr [0x4010a0]
00ff53e6  8b9520fdffff             mov edx, dword ptr [ebp - 0x2e0]
00ff53ec  52                       push edx
00ff53ed  ff1514124000             call dword ptr [0x401214]
00ff53f3  8b3518104000             mov esi, dword ptr [0x401018]
00ff53f9  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff53ff  dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
00ff5405  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff540b  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff5415  ffd6                     call esi
00ff5417  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff541d  ff15ec124000             call dword ptr [0x4012ec]
00ff5423  8d8518fdffff             lea eax, [ebp - 0x2e8]
00ff5429  8d8d1cfdffff             lea ecx, [ebp - 0x2e4]
00ff542f  50                       push eax
00ff5430  bb02000000               mov ebx, 2
00ff5435  51                       push ecx
00ff5436  53                       push ebx
00ff5437  ff1560104000             call dword ptr [0x401060]
00ff543d  83c40c                   add esp, 0xc
00ff5440  8d959cfeffff             lea edx, [ebp - 0x164]
00ff5446  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff544c  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff5452  52                       push edx
00ff5453  50                       push eax
00ff5454  51                       push ecx
00ff5455  c78560fcffff28000000     mov dword ptr [ebp - 0x3a0], 0x28
00ff545f  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff5465  ff15c0114000             call dword ptr [0x4011c0]
00ff546b  8bd0                     mov edx, eax
00ff546d  8d8df8fdffff             lea ecx, [ebp - 0x208]
00ff5473  ffd6                     call esi
00ff5475  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff547a  85c0                     test eax, eax
00ff547c  7515                     jne 0xff5493
00ff547e  68b4901801               push 0x11890b4
00ff5483  687c044300               push 0x43047c
00ff5488  ff1518124000             call dword ptr [0x401218]
00ff548e  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff5493  8b10                     mov edx, dword ptr [eax]
00ff5495  50                       push eax
00ff5496  ff9248030000             call dword ptr [edx + 0x348]
00ff549c  50                       push eax
00ff549d  8d851cfdffff             lea eax, [ebp - 0x2e4]
00ff54a3  50                       push eax
00ff54a4  ff15e4104000             call dword ptr [0x4010e4]
00ff54aa  8b08                     mov ecx, dword ptr [eax]
00ff54ac  8d9518fdffff             lea edx, [ebp - 0x2e8]
00ff54b2  52                       push edx
00ff54b3  6a06                     push 6
00ff54b5  50                       push eax
00ff54b6  8985f4fbffff             mov dword ptr [ebp - 0x40c], eax
00ff54bc  ff5140                   call dword ptr [ecx + 0x40]
00ff54bf  85c0                     test eax, eax
00ff54c1  dbe2                     fnclex 
00ff54c3  7d15                     jge 0xff54da
00ff54c5  8b8df4fbffff             mov ecx, dword ptr [ebp - 0x40c]
00ff54cb  6a40                     push 0x40
00ff54cd  6868214500               push 0x452168
00ff54d2  51                       push ecx
00ff54d3  50                       push eax
00ff54d4  ff15a0104000             call dword ptr [0x4010a0]
00ff54da  8b8518fdffff             mov eax, dword ptr [ebp - 0x2e8]
00ff54e0  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff54e6  51                       push ecx
00ff54e7  50                       push eax
00ff54e8  8b10                     mov edx, dword ptr [eax]
00ff54ea  8985ecfbffff             mov dword ptr [ebp - 0x414], eax
00ff54f0  ff5250                   call dword ptr [edx + 0x50]
00ff54f3  85c0                     test eax, eax
00ff54f5  dbe2                     fnclex 
00ff54f7  7d15                     jge 0xff550e
00ff54f9  8b95ecfbffff             mov edx, dword ptr [ebp - 0x414]
00ff54ff  6a50                     push 0x50
00ff5501  68f0074500               push 0x4507f0
00ff5506  52                       push edx
00ff5507  50                       push eax
00ff5508  ff15a0104000             call dword ptr [0x4010a0]
00ff550e  8b9520fdffff             mov edx, dword ptr [ebp - 0x2e0]
00ff5514  8d8de4fbffff             lea ecx, [ebp - 0x41c]
00ff551a  c78520fdffff00000000     mov dword ptr [ebp - 0x2e0], 0
00ff5524  ff15a8124000             call dword ptr [0x4012a8]
00ff552a  8d8518fdffff             lea eax, [ebp - 0x2e8]
00ff5530  8d8d1cfdffff             lea ecx, [ebp - 0x2e4]
00ff5536  50                       push eax
00ff5537  51                       push ecx
00ff5538  53                       push ebx
00ff5539  ff1560104000             call dword ptr [0x401060]
00ff553f  8b95e4fbffff             mov edx, dword ptr [ebp - 0x41c]
00ff5545  83c40c                   add esp, 0xc
00ff5548  52                       push edx
00ff5549  68e0864500               push 0x4586e0
00ff554e  ff1544114000             call dword ptr [0x401144]
00ff5554  85c0                     test eax, eax
00ff5556  0f8572020000             jne 0xff57ce
00ff555c  a160771801               mov eax, dword ptr [0x1187760]
00ff5561  8b0d64771801             mov ecx, dword ptr [0x1187764]
00ff5567  898560fcffff             mov dword ptr [ebp - 0x3a0], eax
00ff556d  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff5573  68bc791801               push 0x11879bc
00ff5578  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff557e  52                       push edx
00ff557f  50                       push eax
00ff5580  898d64fcffff             mov dword ptr [ebp - 0x39c], ecx
00ff5586  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff5590  ff15c0114000             call dword ptr [0x4011c0]
00ff5596  50                       push eax
00ff5597  ff154c124000             call dword ptr [0x40124c]
00ff559d  d9fa                     fsqrt 
00ff559f  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff55a5  8d4de0                   lea ecx, [ebp - 0x20]
00ff55a8  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff55b2  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff55b8  ffd6                     call esi
00ff55ba  68f0741801               push 0x11874f0
00ff55bf  68cc791801               push 0x11879cc
00ff55c4  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff55ca  b801000000               mov eax, 1
00ff55cf  68bc791801               push 0x11879bc
00ff55d4  51                       push ecx
00ff55d5  898560fcffff             mov dword ptr [ebp - 0x3a0], eax
00ff55db  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff55e1  898550fcffff             mov dword ptr [ebp - 0x3b0], eax
00ff55e7  899d48fcffff             mov dword ptr [ebp - 0x3b8], ebx
00ff55ed  ff15c0114000             call dword ptr [0x4011c0]
00ff55f3  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff55f9  50                       push eax
00ff55fa  52                       push edx
00ff55fb  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff5601  6830731801               push 0x1187330
00ff5606  50                       push eax
00ff5607  ff15c0114000             call dword ptr [0x4011c0]
00ff560d  8d8de8fcffff             lea ecx, [ebp - 0x318]
00ff5613  50                       push eax
00ff5614  51                       push ecx
00ff5615  ff15d0104000             call dword ptr [0x4010d0]
00ff561b  50                       push eax
00ff561c  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff5622  8d85d8fcffff             lea eax, [ebp - 0x328]
00ff5628  52                       push edx
00ff5629  50                       push eax
00ff562a  ff1504104000             call dword ptr [0x401004]
00ff5630  8d8dc8fcffff             lea ecx, [ebp - 0x338]
00ff5636  50                       push eax
00ff5637  51                       push ecx
00ff5638  ff15c0114000             call dword ptr [0x4011c0]
00ff563e  8bd0                     mov edx, eax
00ff5640  8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
00ff5646  ffd6                     call esi
00ff5648  6a00                     push 0
00ff564a  57                       push edi
00ff564b  6a01                     push 1
00ff564d  6a0c                     push 0xc
00ff564f  6838861801               push 0x1188638
00ff5654  6a10                     push 0x10
00ff5656  6880080000               push 0x880
00ff565b  ff1570114000             call dword ptr [0x401170]
00ff5661  6a00                     push 0
00ff5663  57                       push edi
00ff5664  6a01                     push 1
00ff5666  6a0c                     push 0xc
00ff5668  683c861801               push 0x118863c
00ff566d  6a10                     push 0x10
00ff566f  6880080000               push 0x880
00ff5674  ff1570114000             call dword ptr [0x401170]
00ff567a  83c438                   add esp, 0x38
00ff567d  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff5683  8d85f8fdffff             lea eax, [ebp - 0x208]
00ff5689  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff568f  52                       push edx
00ff5690  50                       push eax
00ff5691  51                       push ecx
00ff5692  89bd60fcffff             mov dword ptr [ebp - 0x3a0], edi
00ff5698  c78558fcffff03000000     mov dword ptr [ebp - 0x3a8], 3
00ff56a2  ff15a0114000             call dword ptr [0x4011a0]
00ff56a8  8bd0                     mov edx, eax
00ff56aa  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff56b0  ffd6                     call esi
00ff56b2  8d958cfeffff             lea edx, [ebp - 0x174]
00ff56b8  8d859cfeffff             lea eax, [ebp - 0x164]
00ff56be  52                       push edx
00ff56bf  50                       push eax
00ff56c0  ff1500104000             call dword ptr [0x401000]
00ff56c6  6685c0                   test ax, ax
00ff56c9  7412                     je 0xff56dd
00ff56cb  8d959cfeffff             lea edx, [ebp - 0x164]
00ff56d1  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff56d7  ff158c124000             call dword ptr [0x40128c]
00ff56dd  8d4de0                   lea ecx, [ebp - 0x20]
00ff56e0  8d958cfeffff             lea edx, [ebp - 0x174]
00ff56e6  51                       push ecx
00ff56e7  8d853cfeffff             lea eax, [ebp - 0x1c4]
00ff56ed  52                       push edx
00ff56ee  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff56f4  50                       push eax
00ff56f5  51                       push ecx
00ff56f6  c78560fcffff01000000     mov dword ptr [ebp - 0x3a0], 1
00ff5700  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff5706  899d50fcffff             mov dword ptr [ebp - 0x3b0], ebx
00ff570c  899d48fcffff             mov dword ptr [ebp - 0x3b8], ebx
00ff5712  ff15c0114000             call dword ptr [0x4011c0]
00ff5718  50                       push eax
00ff5719  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff571f  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff5725  52                       push edx
00ff5726  50                       push eax
00ff5727  ff1570124000             call dword ptr [0x401270]
00ff572d  50                       push eax
00ff572e  8d8d48fcffff             lea ecx, [ebp - 0x3b8]
00ff5734  6830731801               push 0x1187330
00ff5739  8d95e8fcffff             lea edx, [ebp - 0x318]
00ff573f  51                       push ecx
00ff5740  52                       push edx
00ff5741  ff15c0114000             call dword ptr [0x4011c0]
00ff5747  50                       push eax
00ff5748  8d85d8fcffff             lea eax, [ebp - 0x328]
00ff574e  50                       push eax
00ff574f  ff15d0104000             call dword ptr [0x4010d0]
00ff5755  8d8dc8fcffff             lea ecx, [ebp - 0x338]
00ff575b  50                       push eax
00ff575c  51                       push ecx
00ff575d  ff15a0114000             call dword ptr [0x4011a0]
00ff5763  8bd0                     mov edx, eax
00ff5765  8d4dd0                   lea ecx, [ebp - 0x30]
00ff5768  ffd6                     call esi
00ff576a  8d8df8fcffff             lea ecx, [ebp - 0x308]
00ff5770  ff1524104000             call dword ptr [0x401024]
00ff5776  a138861801               mov eax, dword ptr [0x1188638]
00ff577b  8bcf                     mov ecx, edi
00ff577d  8d958cfeffff             lea edx, [ebp - 0x174]
00ff5783  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff5786  c1e104                   shl ecx, 4
00ff5789  03480c                   add ecx, dword ptr [eax + 0xc]
00ff578c  ff158c124000             call dword ptr [0x40128c]
00ff5792  a13c861801               mov eax, dword ptr [0x118863c]
00ff5797  8bcf                     mov ecx, edi
00ff5799  8d55d0                   lea edx, [ebp - 0x30]
00ff579c  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff579f  c1e104                   shl ecx, 4
00ff57a2  03480c                   add ecx, dword ptr [eax + 0xc]
00ff57a5  ff158c124000             call dword ptr [0x40128c]
00ff57ab  8d958cfeffff             lea edx, [ebp - 0x174]
00ff57b1  8d859cfeffff             lea eax, [ebp - 0x164]
00ff57b7  52                       push edx
00ff57b8  50                       push eax
00ff57b9  ff1550114000             call dword ptr [0x401150]
00ff57bf  6685c0                   test ax, ax
00ff57c2  0f8598140000             jne 0xff6c60
00ff57c8  47                       inc edi
00ff57c9  e97afeffff               jmp 0xff5648
00ff57ce  8b8de4fbffff             mov ecx, dword ptr [ebp - 0x41c]
00ff57d4  51                       push ecx
00ff57d5  68a0224500               push 0x4522a0
00ff57da  ff1544114000             call dword ptr [0x401144]
00ff57e0  85c0                     test eax, eax
00ff57e2  0f85fd010000             jne 0xff59e5
00ff57e8  8b1560771801             mov edx, dword ptr [0x1187760]
00ff57ee  a164771801               mov eax, dword ptr [0x1187764]
00ff57f3  8b1dc0114000             mov ebx, dword ptr [0x4011c0]
00ff57f9  899560fcffff             mov dword ptr [ebp - 0x3a0], edx
00ff57ff  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff5805  68bc791801               push 0x11879bc
00ff580a  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff5810  51                       push ecx
00ff5811  52                       push edx
00ff5812  898564fcffff             mov dword ptr [ebp - 0x39c], eax
00ff5818  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff5822  ffd3                     call ebx
00ff5824  50                       push eax
00ff5825  ff154c124000             call dword ptr [0x40124c]
00ff582b  d9fa                     fsqrt 
00ff582d  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff5833  8d4de0                   lea ecx, [ebp - 0x20]
00ff5836  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff5840  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff5846  ffd6                     call esi
00ff5848  a160771801               mov eax, dword ptr [0x1187760]
00ff584d  8b0d64771801             mov ecx, dword ptr [0x1187764]
00ff5853  898560fcffff             mov dword ptr [ebp - 0x3a0], eax
00ff5859  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff585f  68cc791801               push 0x11879cc
00ff5864  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff586a  52                       push edx
00ff586b  50                       push eax
00ff586c  898d64fcffff             mov dword ptr [ebp - 0x39c], ecx
00ff5872  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff587c  ffd3                     call ebx
00ff587e  50                       push eax
00ff587f  ff154c124000             call dword ptr [0x40124c]
00ff5885  d9fa                     fsqrt 
00ff5887  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff588d  8d4d90                   lea ecx, [ebp - 0x70]
00ff5890  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff589a  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff58a0  ffd6                     call esi
00ff58a2  8b1da0114000             mov ebx, dword ptr [0x4011a0]
00ff58a8  6a00                     push 0
00ff58aa  57                       push edi
00ff58ab  6a01                     push 1
00ff58ad  6a0c                     push 0xc
00ff58af  6838861801               push 0x1188638
00ff58b4  6a10                     push 0x10
00ff58b6  6880080000               push 0x880
00ff58bb  ff1570114000             call dword ptr [0x401170]
00ff58c1  6a00                     push 0
00ff58c3  57                       push edi
00ff58c4  6a01                     push 1
00ff58c6  6a0c                     push 0xc
00ff58c8  683c861801               push 0x118863c
00ff58cd  6a10                     push 0x10
00ff58cf  6880080000               push 0x880
00ff58d4  ff1570114000             call dword ptr [0x401170]
00ff58da  83c438                   add esp, 0x38
00ff58dd  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff58e3  8d95f8fdffff             lea edx, [ebp - 0x208]
00ff58e9  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff58ef  51                       push ecx
00ff58f0  52                       push edx
00ff58f1  50                       push eax
00ff58f2  89bd60fcffff             mov dword ptr [ebp - 0x3a0], edi
00ff58f8  c78558fcffff03000000     mov dword ptr [ebp - 0x3a8], 3
00ff5902  ffd3                     call ebx
00ff5904  8bd0                     mov edx, eax
00ff5906  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff590c  ffd6                     call esi
00ff590e  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff5914  8d959cfeffff             lea edx, [ebp - 0x164]
00ff591a  51                       push ecx
00ff591b  52                       push edx
00ff591c  ff1500104000             call dword ptr [0x401000]
00ff5922  6685c0                   test ax, ax
00ff5925  7412                     je 0xff5939
00ff5927  8d959cfeffff             lea edx, [ebp - 0x164]
00ff592d  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff5933  ff158c124000             call dword ptr [0x40128c]
00ff5939  8d45e0                   lea eax, [ebp - 0x20]
00ff593c  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff5942  50                       push eax
00ff5943  8d5590                   lea edx, [ebp - 0x70]
00ff5946  51                       push ecx
00ff5947  8d45e0                   lea eax, [ebp - 0x20]
00ff594a  52                       push edx
00ff594b  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff5951  50                       push eax
00ff5952  51                       push ecx
00ff5953  ff1504104000             call dword ptr [0x401004]
00ff5959  8d95f8fcffff             lea edx, [ebp - 0x308]
00ff595f  50                       push eax
00ff5960  52                       push edx
00ff5961  ffd3                     call ebx
00ff5963  50                       push eax
00ff5964  8d859cfeffff             lea eax, [ebp - 0x164]
00ff596a  8d8de8fcffff             lea ecx, [ebp - 0x318]
00ff5970  50                       push eax
00ff5971  51                       push ecx
00ff5972  ff15c0114000             call dword ptr [0x4011c0]
00ff5978  8d95d8fcffff             lea edx, [ebp - 0x328]
00ff597e  50                       push eax
00ff597f  52                       push edx
00ff5980  ff1570124000             call dword ptr [0x401270]
00ff5986  8bd0                     mov edx, eax
00ff5988  8d4dd0                   lea ecx, [ebp - 0x30]
00ff598b  ffd6                     call esi
00ff598d  a138861801               mov eax, dword ptr [0x1188638]
00ff5992  8bcf                     mov ecx, edi
00ff5994  8d958cfeffff             lea edx, [ebp - 0x174]
00ff599a  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff599d  c1e104                   shl ecx, 4
00ff59a0  03480c                   add ecx, dword ptr [eax + 0xc]
00ff59a3  ff158c124000             call dword ptr [0x40128c]
00ff59a9  a13c861801               mov eax, dword ptr [0x118863c]
00ff59ae  8bcf                     mov ecx, edi
00ff59b0  8d55d0                   lea edx, [ebp - 0x30]
00ff59b3  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff59b6  c1e104                   shl ecx, 4
00ff59b9  03480c                   add ecx, dword ptr [eax + 0xc]
00ff59bc  ff158c124000             call dword ptr [0x40128c]
00ff59c2  8d858cfeffff             lea eax, [ebp - 0x174]
00ff59c8  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff59ce  50                       push eax
00ff59cf  51                       push ecx
00ff59d0  ff1550114000             call dword ptr [0x401150]
00ff59d6  6685c0                   test ax, ax
00ff59d9  0f8581120000             jne 0xff6c60
00ff59df  47                       inc edi
00ff59e0  e9c3feffff               jmp 0xff58a8
00ff59e5  8b95e4fbffff             mov edx, dword ptr [ebp - 0x41c]
00ff59eb  52                       push edx
00ff59ec  68ec864500               push 0x4586ec
00ff59f1  ff1544114000             call dword ptr [0x401144]
00ff59f7  85c0                     test eax, eax
00ff59f9  0f85bf020000             jne 0xff5cbe
00ff59ff  a160771801               mov eax, dword ptr [0x1187760]
00ff5a04  8b0d64771801             mov ecx, dword ptr [0x1187764]
00ff5a0a  8b1dc0114000             mov ebx, dword ptr [0x4011c0]
00ff5a10  898560fcffff             mov dword ptr [ebp - 0x3a0], eax
00ff5a16  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff5a1c  68bc791801               push 0x11879bc
00ff5a21  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff5a27  52                       push edx
00ff5a28  50                       push eax
00ff5a29  898d64fcffff             mov dword ptr [ebp - 0x39c], ecx
00ff5a2f  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff5a39  ffd3                     call ebx
00ff5a3b  50                       push eax
00ff5a3c  ff154c124000             call dword ptr [0x40124c]
00ff5a42  d9fa                     fsqrt 
00ff5a44  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff5a4a  8d4de0                   lea ecx, [ebp - 0x20]
00ff5a4d  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff5a57  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff5a5d  ffd6                     call esi
00ff5a5f  8b0d60771801             mov ecx, dword ptr [0x1187760]
00ff5a65  8b1564771801             mov edx, dword ptr [0x1187764]
00ff5a6b  898d60fcffff             mov dword ptr [ebp - 0x3a0], ecx
00ff5a71  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff5a77  68cc791801               push 0x11879cc
00ff5a7c  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff5a82  50                       push eax
00ff5a83  51                       push ecx
00ff5a84  899564fcffff             mov dword ptr [ebp - 0x39c], edx
00ff5a8a  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff5a94  ffd3                     call ebx
00ff5a96  50                       push eax
00ff5a97  ff154c124000             call dword ptr [0x40124c]
00ff5a9d  d9fa                     fsqrt 
00ff5a9f  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff5aa5  8d4d90                   lea ecx, [ebp - 0x70]
00ff5aa8  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff5ab2  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff5ab8  ffd6                     call esi
00ff5aba  68cc791801               push 0x11879cc
00ff5abf  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff5ac5  68bc791801               push 0x11879bc
00ff5aca  52                       push edx
00ff5acb  ffd3                     call ebx
00ff5acd  50                       push eax
00ff5ace  ff154c124000             call dword ptr [0x40124c]
00ff5ad4  d9ed                     fldln2 
00ff5ad6  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff5adc  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff5ae2  50                       push eax
00ff5ae3  8d95f8fcffff             lea edx, [ebp - 0x308]
00ff5ae9  d9c9                     fxch st(1)
00ff5aeb  d9f1                     fyl2x 
00ff5aed  51                       push ecx
00ff5aee  52                       push edx
00ff5aef  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff5af9  dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
00ff5aff  ffd3                     call ebx
00ff5b01  8bd0                     mov edx, eax
00ff5b03  8d8d30ffffff             lea ecx, [ebp - 0xd0]
00ff5b09  ffd6                     call esi
00ff5b0b  8b1da0114000             mov ebx, dword ptr [0x4011a0]
00ff5b11  6a00                     push 0
00ff5b13  57                       push edi
00ff5b14  6a01                     push 1
00ff5b16  6a0c                     push 0xc
00ff5b18  6838861801               push 0x1188638
00ff5b1d  6a10                     push 0x10
00ff5b1f  6880080000               push 0x880
00ff5b24  ff1570114000             call dword ptr [0x401170]
00ff5b2a  6a00                     push 0
00ff5b2c  57                       push edi
00ff5b2d  6a01                     push 1
00ff5b2f  6a0c                     push 0xc
00ff5b31  683c861801               push 0x118863c
00ff5b36  6a10                     push 0x10
00ff5b38  6880080000               push 0x880
00ff5b3d  ff1570114000             call dword ptr [0x401170]
00ff5b43  83c438                   add esp, 0x38
00ff5b46  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff5b4c  8d8df8fdffff             lea ecx, [ebp - 0x208]
00ff5b52  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff5b58  50                       push eax
00ff5b59  51                       push ecx
00ff5b5a  52                       push edx
00ff5b5b  89bd60fcffff             mov dword ptr [ebp - 0x3a0], edi
00ff5b61  c78558fcffff03000000     mov dword ptr [ebp - 0x3a8], 3
00ff5b6b  ffd3                     call ebx
00ff5b6d  8bd0                     mov edx, eax
00ff5b6f  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff5b75  ffd6                     call esi
00ff5b77  8d858cfeffff             lea eax, [ebp - 0x174]
00ff5b7d  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff5b83  50                       push eax
00ff5b84  51                       push ecx
00ff5b85  ff1500104000             call dword ptr [0x401000]
00ff5b8b  6685c0                   test ax, ax
00ff5b8e  7412                     je 0xff5ba2
00ff5b90  8d959cfeffff             lea edx, [ebp - 0x164]
00ff5b96  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff5b9c  ff158c124000             call dword ptr [0x40128c]
00ff5ba2  8d9530ffffff             lea edx, [ebp - 0xd0]
00ff5ba8  8d858cfeffff             lea eax, [ebp - 0x174]
00ff5bae  52                       push edx
00ff5baf  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff5bb5  50                       push eax
00ff5bb6  51                       push ecx
00ff5bb7  ffd3                     call ebx
00ff5bb9  50                       push eax
00ff5bba  ff154c124000             call dword ptr [0x40124c]
00ff5bc0  d9ea                     fldl2e 
00ff5bc2  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff5bc8  68bc791801               push 0x11879bc
00ff5bcd  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff5bd3  52                       push edx
00ff5bd4  50                       push eax
00ff5bd5  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff5bdf  dec9                     fmulp st(1)
00ff5be1  d9c0                     fld st(0)
00ff5be3  d9fc                     frndint 
00ff5be5  d9c9                     fxch st(1)
00ff5be7  d8e1                     fsub st(1)
00ff5be9  d9f0                     f2xm1 
00ff5beb  d9e8                     fld1 
00ff5bed  dec1                     faddp st(1)
00ff5bef  d9fd                     fscale 
00ff5bf1  ddd9                     fstp st(1)
00ff5bf3  dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
00ff5bf9  ffd3                     call ebx
00ff5bfb  8bd0                     mov edx, eax
00ff5bfd  8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
00ff5c03  ffd6                     call esi
00ff5c05  8b0d60771801             mov ecx, dword ptr [0x1187760]
00ff5c0b  8b1564771801             mov edx, dword ptr [0x1187764]
00ff5c11  898d60fcffff             mov dword ptr [ebp - 0x3a0], ecx
00ff5c17  8d852cfeffff             lea eax, [ebp - 0x1d4]
00ff5c1d  899564fcffff             mov dword ptr [ebp - 0x39c], edx
00ff5c23  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff5c29  50                       push eax
00ff5c2a  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff5c30  51                       push ecx
00ff5c31  52                       push edx
00ff5c32  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff5c3c  ff15c0114000             call dword ptr [0x4011c0]
00ff5c42  50                       push eax
00ff5c43  ff154c124000             call dword ptr [0x40124c]
00ff5c49  d9fa                     fsqrt 
00ff5c4b  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff5c51  8d4dd0                   lea ecx, [ebp - 0x30]
00ff5c54  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff5c5e  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff5c64  ffd6                     call esi
00ff5c66  a138861801               mov eax, dword ptr [0x1188638]
00ff5c6b  8bcf                     mov ecx, edi
00ff5c6d  8d958cfeffff             lea edx, [ebp - 0x174]
00ff5c73  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff5c76  c1e104                   shl ecx, 4
00ff5c79  03480c                   add ecx, dword ptr [eax + 0xc]
00ff5c7c  ff158c124000             call dword ptr [0x40128c]
00ff5c82  a13c861801               mov eax, dword ptr [0x118863c]
00ff5c87  8bcf                     mov ecx, edi
00ff5c89  8d55d0                   lea edx, [ebp - 0x30]
00ff5c8c  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff5c8f  c1e104                   shl ecx, 4
00ff5c92  03480c                   add ecx, dword ptr [eax + 0xc]
00ff5c95  ff158c124000             call dword ptr [0x40128c]
00ff5c9b  8d858cfeffff             lea eax, [ebp - 0x174]
00ff5ca1  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff5ca7  50                       push eax
00ff5ca8  51                       push ecx
00ff5ca9  ff1550114000             call dword ptr [0x401150]
00ff5caf  6685c0                   test ax, ax
00ff5cb2  0f85a80f0000             jne 0xff6c60
00ff5cb8  47                       inc edi
00ff5cb9  e953feffff               jmp 0xff5b11
00ff5cbe  8b95e4fbffff             mov edx, dword ptr [ebp - 0x41c]
00ff5cc4  52                       push edx
00ff5cc5  68f8864500               push 0x4586f8
00ff5cca  ff1544114000             call dword ptr [0x401144]
00ff5cd0  85c0                     test eax, eax
00ff5cd2  0f8521080000             jne 0xff64f9
00ff5cd8  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff5cdd  85c0                     test eax, eax
00ff5cdf  7515                     jne 0xff5cf6
00ff5ce1  68b4901801               push 0x11890b4
00ff5ce6  687c044300               push 0x43047c
00ff5ceb  ff1518124000             call dword ptr [0x401218]
00ff5cf1  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff5cf6  8b08                     mov ecx, dword ptr [eax]
00ff5cf8  50                       push eax
00ff5cf9  ff9134030000             call dword ptr [ecx + 0x334]
00ff5cff  8d951cfdffff             lea edx, [ebp - 0x2e4]
00ff5d05  50                       push eax
00ff5d06  52                       push edx
00ff5d07  ff15e4104000             call dword ptr [0x4010e4]
00ff5d0d  8b08                     mov ecx, dword ptr [eax]
00ff5d0f  8d9518fdffff             lea edx, [ebp - 0x2e8]
00ff5d15  52                       push edx
00ff5d16  6a0b                     push 0xb
00ff5d18  50                       push eax
00ff5d19  8985f4fbffff             mov dword ptr [ebp - 0x40c], eax
00ff5d1f  ff5140                   call dword ptr [ecx + 0x40]
00ff5d22  85c0                     test eax, eax
00ff5d24  dbe2                     fnclex 
00ff5d26  7d15                     jge 0xff5d3d
00ff5d28  8b8df4fbffff             mov ecx, dword ptr [ebp - 0x40c]
00ff5d2e  6a40                     push 0x40
00ff5d30  6868214500               push 0x452168
00ff5d35  51                       push ecx
00ff5d36  50                       push eax
00ff5d37  ff15a0104000             call dword ptr [0x4010a0]
00ff5d3d  8b8518fdffff             mov eax, dword ptr [ebp - 0x2e8]
00ff5d43  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff5d49  51                       push ecx
00ff5d4a  50                       push eax
00ff5d4b  8b10                     mov edx, dword ptr [eax]
00ff5d4d  8985ecfbffff             mov dword ptr [ebp - 0x414], eax
00ff5d53  ff92a0000000             call dword ptr [edx + 0xa0]
00ff5d59  85c0                     test eax, eax
00ff5d5b  dbe2                     fnclex 
00ff5d5d  7d18                     jge 0xff5d77
00ff5d5f  8b95ecfbffff             mov edx, dword ptr [ebp - 0x414]
00ff5d65  68a0000000               push 0xa0
00ff5d6a  68dc324500               push 0x4532dc
00ff5d6f  52                       push edx
00ff5d70  50                       push eax
00ff5d71  ff15a0104000             call dword ptr [0x4010a0]
00ff5d77  8b8520fdffff             mov eax, dword ptr [ebp - 0x2e0]
00ff5d7d  50                       push eax
00ff5d7e  ff1514124000             call dword ptr [0x401214]
00ff5d84  dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
00ff5d8a  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff5d90  8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
00ff5d96  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff5da0  ffd6                     call esi
00ff5da2  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff5da8  ff15ec124000             call dword ptr [0x4012ec]
00ff5dae  8d8d18fdffff             lea ecx, [ebp - 0x2e8]
00ff5db4  8d951cfdffff             lea edx, [ebp - 0x2e4]
00ff5dba  51                       push ecx
00ff5dbb  52                       push edx
00ff5dbc  53                       push ebx
00ff5dbd  ff1560104000             call dword ptr [0x401060]
00ff5dc3  a160771801               mov eax, dword ptr [0x1187760]
00ff5dc8  8b0d64771801             mov ecx, dword ptr [0x1187764]
00ff5dce  83c40c                   add esp, 0xc
00ff5dd1  898560fcffff             mov dword ptr [ebp - 0x3a0], eax
00ff5dd7  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff5ddd  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff5de3  68bc791801               push 0x11879bc
00ff5de8  52                       push edx
00ff5de9  50                       push eax
00ff5dea  898d64fcffff             mov dword ptr [ebp - 0x39c], ecx
00ff5df0  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff5dfa  ff15c0114000             call dword ptr [0x4011c0]
00ff5e00  50                       push eax
00ff5e01  ff154c124000             call dword ptr [0x40124c]
00ff5e07  d9fa                     fsqrt 
00ff5e09  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff5e0f  8d4de0                   lea ecx, [ebp - 0x20]
00ff5e12  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff5e1c  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff5e22  ffd6                     call esi
00ff5e24  8b0d60771801             mov ecx, dword ptr [0x1187760]
00ff5e2a  8b1564771801             mov edx, dword ptr [0x1187764]
00ff5e30  898d60fcffff             mov dword ptr [ebp - 0x3a0], ecx
00ff5e36  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff5e3c  68cc791801               push 0x11879cc
00ff5e41  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff5e47  50                       push eax
00ff5e48  51                       push ecx
00ff5e49  899564fcffff             mov dword ptr [ebp - 0x39c], edx
00ff5e4f  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff5e59  ff15c0114000             call dword ptr [0x4011c0]
00ff5e5f  50                       push eax
00ff5e60  ff154c124000             call dword ptr [0x40124c]
00ff5e66  d9fa                     fsqrt 
00ff5e68  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff5e6e  8d4d90                   lea ecx, [ebp - 0x70]
00ff5e71  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff5e7b  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff5e81  ffd6                     call esi
00ff5e83  8d955cfeffff             lea edx, [ebp - 0x1a4]
00ff5e89  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff5e8f  52                       push edx
00ff5e90  50                       push eax
00ff5e91  c78560fcffff713d0ad7     mov dword ptr [ebp - 0x3a0], 0xd70a3d71
00ff5e9b  c78564fcffffff69f840     mov dword ptr [ebp - 0x39c], 0x40f869ff
00ff5ea5  c78558fcffff05800000     mov dword ptr [ebp - 0x3a8], 0x8005
00ff5eaf  ff1550114000             call dword ptr [0x401150]
00ff5eb5  6685c0                   test ax, ax
00ff5eb8  0f8443010000             je 0xff6001
00ff5ebe  8b1da0114000             mov ebx, dword ptr [0x4011a0]
00ff5ec4  6a00                     push 0
00ff5ec6  57                       push edi
00ff5ec7  6a01                     push 1
00ff5ec9  6a0c                     push 0xc
00ff5ecb  6838861801               push 0x1188638
00ff5ed0  6a10                     push 0x10
00ff5ed2  6880080000               push 0x880
00ff5ed7  ff1570114000             call dword ptr [0x401170]
00ff5edd  6a00                     push 0
00ff5edf  57                       push edi
00ff5ee0  6a01                     push 1
00ff5ee2  6a0c                     push 0xc
00ff5ee4  683c861801               push 0x118863c
00ff5ee9  6a10                     push 0x10
00ff5eeb  6880080000               push 0x880
00ff5ef0  ff1570114000             call dword ptr [0x401170]
00ff5ef6  83c438                   add esp, 0x38
00ff5ef9  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff5eff  8d95f8fdffff             lea edx, [ebp - 0x208]
00ff5f05  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff5f0b  51                       push ecx
00ff5f0c  52                       push edx
00ff5f0d  50                       push eax
00ff5f0e  89bd60fcffff             mov dword ptr [ebp - 0x3a0], edi
00ff5f14  c78558fcffff03000000     mov dword ptr [ebp - 0x3a8], 3
00ff5f1e  ffd3                     call ebx
00ff5f20  8bd0                     mov edx, eax
00ff5f22  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff5f28  ffd6                     call esi
00ff5f2a  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff5f30  8d959cfeffff             lea edx, [ebp - 0x164]
00ff5f36  51                       push ecx
00ff5f37  52                       push edx
00ff5f38  ff1500104000             call dword ptr [0x401000]
00ff5f3e  6685c0                   test ax, ax
00ff5f41  7412                     je 0xff5f55
00ff5f43  8d959cfeffff             lea edx, [ebp - 0x164]
00ff5f49  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff5f4f  ff158c124000             call dword ptr [0x40128c]
00ff5f55  8d45e0                   lea eax, [ebp - 0x20]
00ff5f58  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff5f5e  50                       push eax
00ff5f5f  8d5590                   lea edx, [ebp - 0x70]
00ff5f62  51                       push ecx
00ff5f63  8d45e0                   lea eax, [ebp - 0x20]
00ff5f66  52                       push edx
00ff5f67  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff5f6d  50                       push eax
00ff5f6e  51                       push ecx
00ff5f6f  ff1504104000             call dword ptr [0x401004]
00ff5f75  8d95f8fcffff             lea edx, [ebp - 0x308]
00ff5f7b  50                       push eax
00ff5f7c  52                       push edx
00ff5f7d  ffd3                     call ebx
00ff5f7f  50                       push eax
00ff5f80  8d859cfeffff             lea eax, [ebp - 0x164]
00ff5f86  8d8de8fcffff             lea ecx, [ebp - 0x318]
00ff5f8c  50                       push eax
00ff5f8d  51                       push ecx
00ff5f8e  ff15c0114000             call dword ptr [0x4011c0]
00ff5f94  8d95d8fcffff             lea edx, [ebp - 0x328]
00ff5f9a  50                       push eax
00ff5f9b  52                       push edx
00ff5f9c  ff1570124000             call dword ptr [0x401270]
00ff5fa2  8bd0                     mov edx, eax
00ff5fa4  8d4dd0                   lea ecx, [ebp - 0x30]
00ff5fa7  ffd6                     call esi
00ff5fa9  a138861801               mov eax, dword ptr [0x1188638]
00ff5fae  8bcf                     mov ecx, edi
00ff5fb0  8d958cfeffff             lea edx, [ebp - 0x174]
00ff5fb6  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff5fb9  c1e104                   shl ecx, 4
00ff5fbc  03480c                   add ecx, dword ptr [eax + 0xc]
00ff5fbf  ff158c124000             call dword ptr [0x40128c]
00ff5fc5  a13c861801               mov eax, dword ptr [0x118863c]
00ff5fca  8bcf                     mov ecx, edi
00ff5fcc  8d55d0                   lea edx, [ebp - 0x30]
00ff5fcf  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff5fd2  c1e104                   shl ecx, 4
00ff5fd5  03480c                   add ecx, dword ptr [eax + 0xc]
00ff5fd8  ff158c124000             call dword ptr [0x40128c]
00ff5fde  8d858cfeffff             lea eax, [ebp - 0x174]
00ff5fe4  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff5fea  50                       push eax
00ff5feb  51                       push ecx
00ff5fec  ff1550114000             call dword ptr [0x401150]
00ff5ff2  6685c0                   test ax, ax
00ff5ff5  0f85650c0000             jne 0xff6c60
00ff5ffb  47                       inc edi
00ff5ffc  e9c3feffff               jmp 0xff5ec4
00ff6001  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff6007  8d855cfeffff             lea eax, [ebp - 0x1a4]
00ff600d  52                       push edx
00ff600e  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff6014  50                       push eax
00ff6015  51                       push ecx
00ff6016  c78560fcffff01000000     mov dword ptr [ebp - 0x3a0], 1
00ff6020  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff6026  ff1570124000             call dword ptr [0x401270]
00ff602c  8bd0                     mov edx, eax
00ff602e  8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
00ff6034  ffd6                     call esi
00ff6036  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff603c  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff6042  52                       push edx
00ff6043  68cc791801               push 0x11879cc
00ff6048  50                       push eax
00ff6049  c78560fcffff04000000     mov dword ptr [ebp - 0x3a0], 4
00ff6053  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff6059  ff15a0114000             call dword ptr [0x4011a0]
00ff605f  50                       push eax
00ff6060  8d8df8fcffff             lea ecx, [ebp - 0x308]
00ff6066  68bc791801               push 0x11879bc
00ff606b  51                       push ecx
00ff606c  ff15c0114000             call dword ptr [0x4011c0]
00ff6072  50                       push eax
00ff6073  ff154c124000             call dword ptr [0x40124c]
00ff6079  d9fa                     fsqrt 
00ff607b  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff6081  8d4dc0                   lea ecx, [ebp - 0x40]
00ff6084  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff608e  d9e0                     fchs 
00ff6090  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff6096  ffd6                     call esi
00ff6098  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff609e  8d855cfeffff             lea eax, [ebp - 0x1a4]
00ff60a4  52                       push edx
00ff60a5  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff60ab  50                       push eax
00ff60ac  51                       push ecx
00ff60ad  c78560fcffff01000000     mov dword ptr [ebp - 0x3a0], 1
00ff60b7  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff60bd  ff1504104000             call dword ptr [0x401004]
00ff60c3  8bd0                     mov edx, eax
00ff60c5  8d8d0cffffff             lea ecx, [ebp - 0xf4]
00ff60cb  ffd6                     call esi
00ff60cd  8d55c0                   lea edx, [ebp - 0x40]
00ff60d0  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff60d6  52                       push edx
00ff60d7  8d8df8fcffff             lea ecx, [ebp - 0x308]
00ff60dd  50                       push eax
00ff60de  51                       push ecx
00ff60df  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff60e5  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff60eb  c78550fcffff04000000     mov dword ptr [ebp - 0x3b0], 4
00ff60f5  899d48fcffff             mov dword ptr [ebp - 0x3b8], ebx
00ff60fb  ff15d0104000             call dword ptr [0x4010d0]
00ff6101  50                       push eax
00ff6102  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff6108  8d853cfeffff             lea eax, [ebp - 0x1c4]
00ff610e  52                       push edx
00ff610f  8d8de8fcffff             lea ecx, [ebp - 0x318]
00ff6115  50                       push eax
00ff6116  51                       push ecx
00ff6117  ff15a0114000             call dword ptr [0x4011a0]
00ff611d  50                       push eax
00ff611e  8d950cffffff             lea edx, [ebp - 0xf4]
00ff6124  8d85d8fcffff             lea eax, [ebp - 0x328]
00ff612a  52                       push edx
00ff612b  50                       push eax
00ff612c  ff15a0114000             call dword ptr [0x4011a0]
00ff6132  8d8dc8fcffff             lea ecx, [ebp - 0x338]
00ff6138  50                       push eax
00ff6139  51                       push ecx
00ff613a  ff1504104000             call dword ptr [0x401004]
00ff6140  50                       push eax
00ff6141  ff154c124000             call dword ptr [0x40124c]
00ff6147  d9fa                     fsqrt 
00ff6149  c78538fcffff05000000     mov dword ptr [ebp - 0x3c8], 5
00ff6153  dd9d40fcffff             fstp qword ptr [ebp - 0x3c0]
00ff6159  8d55c0                   lea edx, [ebp - 0x40]
00ff615c  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff6162  52                       push edx
00ff6163  50                       push eax
00ff6164  899d30fcffff             mov dword ptr [ebp - 0x3d0], ebx
00ff616a  899d28fcffff             mov dword ptr [ebp - 0x3d8], ebx
00ff6170  ff15c0124000             call dword ptr [0x4012c0]
00ff6176  8d8d38fcffff             lea ecx, [ebp - 0x3c8]
00ff617c  50                       push eax
00ff617d  8d95b8fcffff             lea edx, [ebp - 0x348]
00ff6183  51                       push ecx
00ff6184  52                       push edx
00ff6185  ff1570124000             call dword ptr [0x401270]
00ff618b  50                       push eax
00ff618c  8d8528fcffff             lea eax, [ebp - 0x3d8]
00ff6192  8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
00ff6198  50                       push eax
00ff6199  8d95a8fcffff             lea edx, [ebp - 0x358]
00ff619f  51                       push ecx
00ff61a0  52                       push edx
00ff61a1  ff15a0114000             call dword ptr [0x4011a0]
00ff61a7  50                       push eax
00ff61a8  8d8598fcffff             lea eax, [ebp - 0x368]
00ff61ae  50                       push eax
00ff61af  ff15c0114000             call dword ptr [0x4011c0]
00ff61b5  50                       push eax
00ff61b6  ff154c124000             call dword ptr [0x40124c]
00ff61bc  d9ed                     fldln2 
00ff61be  8d8d18fcffff             lea ecx, [ebp - 0x3e8]
00ff61c4  8d959cfeffff             lea edx, [ebp - 0x164]
00ff61ca  51                       push ecx
00ff61cb  8d8588fcffff             lea eax, [ebp - 0x378]
00ff61d1  d9c9                     fxch st(1)
00ff61d3  d9f1                     fyl2x 
00ff61d5  52                       push edx
00ff61d6  50                       push eax
00ff61d7  c78518fcffff05000000     mov dword ptr [ebp - 0x3e8], 5
00ff61e1  dd9d20fcffff             fstp qword ptr [ebp - 0x3e0]
00ff61e7  ff15c0114000             call dword ptr [0x4011c0]
00ff61ed  8bd0                     mov edx, eax
00ff61ef  8d8d30ffffff             lea ecx, [ebp - 0xd0]
00ff61f5  ffd6                     call esi
00ff61f7  8d8db8fcffff             lea ecx, [ebp - 0x348]
00ff61fd  ff1524104000             call dword ptr [0x401024]
00ff6203  6a00                     push 0
00ff6205  57                       push edi
00ff6206  6a01                     push 1
00ff6208  6a0c                     push 0xc
00ff620a  6838861801               push 0x1188638
00ff620f  6a10                     push 0x10
00ff6211  6880080000               push 0x880
00ff6216  ff1570114000             call dword ptr [0x401170]
00ff621c  6a00                     push 0
00ff621e  57                       push edi
00ff621f  6a01                     push 1
00ff6221  6a0c                     push 0xc
00ff6223  683c861801               push 0x118863c
00ff6228  6a10                     push 0x10
00ff622a  6880080000               push 0x880
00ff622f  ff1570114000             call dword ptr [0x401170]
00ff6235  83c438                   add esp, 0x38
00ff6238  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff623e  8d95f8fdffff             lea edx, [ebp - 0x208]
00ff6244  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff624a  51                       push ecx
00ff624b  52                       push edx
00ff624c  50                       push eax
00ff624d  89bd60fcffff             mov dword ptr [ebp - 0x3a0], edi
00ff6253  c78558fcffff03000000     mov dword ptr [ebp - 0x3a8], 3
00ff625d  ff15a0114000             call dword ptr [0x4011a0]
00ff6263  8bd0                     mov edx, eax
00ff6265  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff626b  ffd6                     call esi
00ff626d  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff6273  8d959cfeffff             lea edx, [ebp - 0x164]
00ff6279  51                       push ecx
00ff627a  52                       push edx
00ff627b  ff1500104000             call dword ptr [0x401000]
00ff6281  6685c0                   test ax, ax
00ff6284  7412                     je 0xff6298
00ff6286  8d959cfeffff             lea edx, [ebp - 0x164]
00ff628c  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff6292  ff158c124000             call dword ptr [0x40128c]
00ff6298  8d8530ffffff             lea eax, [ebp - 0xd0]
00ff629e  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff62a4  50                       push eax
00ff62a5  8d95e8fcffff             lea edx, [ebp - 0x318]
00ff62ab  51                       push ecx
00ff62ac  52                       push edx
00ff62ad  c78560fcffff04000000     mov dword ptr [ebp - 0x3a0], 4
00ff62b7  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff62bd  c78550fcffff01000000     mov dword ptr [ebp - 0x3b0], 1
00ff62c7  899d48fcffff             mov dword ptr [ebp - 0x3b8], ebx
00ff62cd  ff15a0114000             call dword ptr [0x4011a0]
00ff62d3  50                       push eax
00ff62d4  ff154c124000             call dword ptr [0x40124c]
00ff62da  d9ea                     fldl2e 
00ff62dc  8d8530ffffff             lea eax, [ebp - 0xd0]
00ff62e2  8d8db8fcffff             lea ecx, [ebp - 0x348]
00ff62e8  50                       push eax
00ff62e9  51                       push ecx
00ff62ea  c78538fcffff05000000     mov dword ptr [ebp - 0x3c8], 5
00ff62f4  c78530fcffff01000000     mov dword ptr [ebp - 0x3d0], 1
00ff62fe  899d28fcffff             mov dword ptr [ebp - 0x3d8], ebx
00ff6304  dec9                     fmulp st(1)
00ff6306  d9c0                     fld st(0)
00ff6308  d9fc                     frndint 
00ff630a  d9c9                     fxch st(1)
00ff630c  d8e1                     fsub st(1)
00ff630e  d9f0                     f2xm1 
00ff6310  d9e8                     fld1 
00ff6312  dec1                     faddp st(1)
00ff6314  d9fd                     fscale 
00ff6316  ddd9                     fstp st(1)
00ff6318  dd9d40fcffff             fstp qword ptr [ebp - 0x3c0]
00ff631e  ff15c0124000             call dword ptr [0x4012c0]
00ff6324  50                       push eax
00ff6325  8d958cfeffff             lea edx, [ebp - 0x174]
00ff632b  8d85a8fcffff             lea eax, [ebp - 0x358]
00ff6331  52                       push edx
00ff6332  50                       push eax
00ff6333  ff15a0114000             call dword ptr [0x4011a0]
00ff6339  50                       push eax
00ff633a  ff154c124000             call dword ptr [0x40124c]
00ff6340  d9ea                     fldl2e 
00ff6342  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff6348  68bc791801               push 0x11879bc
00ff634d  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff6353  51                       push ecx
00ff6354  52                       push edx
00ff6355  c78518fcffff05000000     mov dword ptr [ebp - 0x3e8], 5
00ff635f  899d10fcffff             mov dword ptr [ebp - 0x3f0], ebx
00ff6365  899d08fcffff             mov dword ptr [ebp - 0x3f8], ebx
00ff636b  dec9                     fmulp st(1)
00ff636d  d9c0                     fld st(0)
00ff636f  d9fc                     frndint 
00ff6371  d9c9                     fxch st(1)
00ff6373  d8e1                     fsub st(1)
00ff6375  d9f0                     f2xm1 
00ff6377  d9e8                     fld1 
00ff6379  dec1                     faddp st(1)
00ff637b  d9fd                     fscale 
00ff637d  ddd9                     fstp st(1)
00ff637f  dd9d20fcffff             fstp qword ptr [ebp - 0x3e0]
00ff6385  ff15c0114000             call dword ptr [0x4011c0]
00ff638b  50                       push eax
00ff638c  8d8548fcffff             lea eax, [ebp - 0x3b8]
00ff6392  8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
00ff6398  50                       push eax
00ff6399  8d95f8fcffff             lea edx, [ebp - 0x308]
00ff639f  51                       push ecx
00ff63a0  52                       push edx
00ff63a1  ff1570124000             call dword ptr [0x401270]
00ff63a7  50                       push eax
00ff63a8  8d8538fcffff             lea eax, [ebp - 0x3c8]
00ff63ae  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff63b4  50                       push eax
00ff63b5  51                       push ecx
00ff63b6  ff15a0114000             call dword ptr [0x4011a0]
00ff63bc  50                       push eax
00ff63bd  8d9528fcffff             lea edx, [ebp - 0x3d8]
00ff63c3  8d855cfeffff             lea eax, [ebp - 0x1a4]
00ff63c9  52                       push edx
00ff63ca  50                       push eax
00ff63cb  8d8dc8fcffff             lea ecx, [ebp - 0x338]
00ff63d1  51                       push ecx
00ff63d2  ff1504104000             call dword ptr [0x401004]
00ff63d8  50                       push eax
00ff63d9  8d9518fcffff             lea edx, [ebp - 0x3e8]
00ff63df  8d8598fcffff             lea eax, [ebp - 0x368]
00ff63e5  52                       push edx
00ff63e6  50                       push eax
00ff63e7  ff15a0114000             call dword ptr [0x4011a0]
00ff63ed  8d8d88fcffff             lea ecx, [ebp - 0x378]
00ff63f3  50                       push eax
00ff63f4  51                       push ecx
00ff63f5  ff1570124000             call dword ptr [0x401270]
00ff63fb  50                       push eax
00ff63fc  8d9508fcffff             lea edx, [ebp - 0x3f8]
00ff6402  8d8578fcffff             lea eax, [ebp - 0x388]
00ff6408  52                       push edx
00ff6409  50                       push eax
00ff640a  ff15d0104000             call dword ptr [0x4010d0]
00ff6410  8d8d68fcffff             lea ecx, [ebp - 0x398]
00ff6416  50                       push eax
00ff6417  51                       push ecx
00ff6418  ff15a0114000             call dword ptr [0x4011a0]
00ff641e  8bd0                     mov edx, eax
00ff6420  8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
00ff6426  ffd6                     call esi
00ff6428  8d9588fcffff             lea edx, [ebp - 0x378]
00ff642e  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff6434  52                       push edx
00ff6435  50                       push eax
00ff6436  53                       push ebx
00ff6437  ff1548104000             call dword ptr [0x401048]
00ff643d  8b0d60771801             mov ecx, dword ptr [0x1187760]
00ff6443  8b1564771801             mov edx, dword ptr [0x1187764]
00ff6449  83c40c                   add esp, 0xc
00ff644c  898d60fcffff             mov dword ptr [ebp - 0x3a0], ecx
00ff6452  8d852cfeffff             lea eax, [ebp - 0x1d4]
00ff6458  899564fcffff             mov dword ptr [ebp - 0x39c], edx
00ff645e  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff6464  50                       push eax
00ff6465  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff646b  51                       push ecx
00ff646c  52                       push edx
00ff646d  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff6477  ff15c0114000             call dword ptr [0x4011c0]
00ff647d  50                       push eax
00ff647e  ff154c124000             call dword ptr [0x40124c]
00ff6484  d9fa                     fsqrt 
00ff6486  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff648c  8d4dd0                   lea ecx, [ebp - 0x30]
00ff648f  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff6499  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff649f  ffd6                     call esi
00ff64a1  a138861801               mov eax, dword ptr [0x1188638]
00ff64a6  8bcf                     mov ecx, edi
00ff64a8  8d958cfeffff             lea edx, [ebp - 0x174]
00ff64ae  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff64b1  c1e104                   shl ecx, 4
00ff64b4  03480c                   add ecx, dword ptr [eax + 0xc]
00ff64b7  ff158c124000             call dword ptr [0x40128c]
00ff64bd  a13c861801               mov eax, dword ptr [0x118863c]
00ff64c2  8bcf                     mov ecx, edi
00ff64c4  8d55d0                   lea edx, [ebp - 0x30]
00ff64c7  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff64ca  c1e104                   shl ecx, 4
00ff64cd  03480c                   add ecx, dword ptr [eax + 0xc]
00ff64d0  ff158c124000             call dword ptr [0x40128c]
00ff64d6  8d858cfeffff             lea eax, [ebp - 0x174]
00ff64dc  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff64e2  50                       push eax
00ff64e3  51                       push ecx
00ff64e4  ff1550114000             call dword ptr [0x401150]
00ff64ea  6685c0                   test ax, ax
00ff64ed  0f856d070000             jne 0xff6c60
00ff64f3  47                       inc edi
00ff64f4  e90afdffff               jmp 0xff6203
00ff64f9  8b95e4fbffff             mov edx, dword ptr [ebp - 0x41c]
00ff64ff  52                       push edx
00ff6500  6804874500               push 0x458704
00ff6505  ff1544114000             call dword ptr [0x401144]
00ff650b  85c0                     test eax, eax
00ff650d  0f8562070000             jne 0xff6c75
00ff6513  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff6519  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff651f  898560fcffff             mov dword ptr [ebp - 0x3a0], eax
00ff6525  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff652b  ffd6                     call esi
00ff652d  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff6533  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff6539  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff653f  8d8d70ffffff             lea ecx, [ebp - 0x90]
00ff6545  ffd6                     call esi
00ff6547  8bbd08feffff             mov edi, dword ptr [ebp - 0x1f8]
00ff654d  6a00                     push 0
00ff654f  57                       push edi
00ff6550  6a01                     push 1
00ff6552  6a0c                     push 0xc
00ff6554  6838861801               push 0x1188638
00ff6559  6a10                     push 0x10
00ff655b  6880080000               push 0x880
00ff6560  ff1570114000             call dword ptr [0x401170]
00ff6566  6a00                     push 0
00ff6568  57                       push edi
00ff6569  6a01                     push 1
00ff656b  6a0c                     push 0xc
00ff656d  683c861801               push 0x118863c
00ff6572  6a10                     push 0x10
00ff6574  6880080000               push 0x880
00ff6579  ff1570114000             call dword ptr [0x401170]
00ff657f  83c438                   add esp, 0x38
00ff6582  8d858cfeffff             lea eax, [ebp - 0x174]
00ff6588  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff658e  50                       push eax
00ff658f  51                       push ecx
00ff6590  ff1500104000             call dword ptr [0x401000]
00ff6596  6685c0                   test ax, ax
00ff6599  744a                     je 0xff65e5
00ff659b  8b3d04104000             mov edi, dword ptr [0x401004]
00ff65a1  8d959cfeffff             lea edx, [ebp - 0x164]
00ff65a7  8d858cfeffff             lea eax, [ebp - 0x174]
00ff65ad  52                       push edx
00ff65ae  8d8df8fdffff             lea ecx, [ebp - 0x208]
00ff65b4  50                       push eax
00ff65b5  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff65bb  51                       push ecx
00ff65bc  52                       push edx
00ff65bd  ffd7                     call edi
00ff65bf  50                       push eax
00ff65c0  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff65c6  50                       push eax
00ff65c7  ffd7                     call edi
00ff65c9  8bd0                     mov edx, eax
00ff65cb  8d8d74fdffff             lea ecx, [ebp - 0x28c]
00ff65d1  ffd6                     call esi
00ff65d3  8d959cfeffff             lea edx, [ebp - 0x164]
00ff65d9  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff65df  ff158c124000             call dword ptr [0x40128c]
00ff65e5  8b3d60124000             mov edi, dword ptr [0x401260]
00ff65eb  688c861801               push 0x118868c
00ff65f0  ffd7                     call edi
00ff65f2  8d8d70ffffff             lea ecx, [ebp - 0x90]
00ff65f8  8985dcfbffff             mov dword ptr [ebp - 0x424], eax
00ff65fe  51                       push ecx
00ff65ff  ffd7                     call edi
00ff6601  8bf8                     mov edi, eax
00ff6603  3bbddcfbffff             cmp edi, dword ptr [ebp - 0x424]
00ff6609  0f8f35010000             jg 0xff6744
00ff660f  a144861801               mov eax, dword ptr [0x1188644]
00ff6614  8bd7                     mov edx, edi
00ff6616  8b4814                   mov ecx, dword ptr [eax + 0x14]
00ff6619  2bd1                     sub edx, ecx
00ff661b  8b480c                   mov ecx, dword ptr [eax + 0xc]
00ff661e  c1e204                   shl edx, 4
00ff6621  03d1                     add edx, ecx
00ff6623  8d858cfeffff             lea eax, [ebp - 0x174]
00ff6629  52                       push edx
00ff662a  50                       push eax
00ff662b  ff1500104000             call dword ptr [0x401000]
00ff6631  6685c0                   test ax, ax
00ff6634  7509                     jne 0xff663f
00ff6636  b801000000               mov eax, 1
00ff663b  03f8                     add edi, eax
00ff663d  ebc4                     jmp 0xff6603
00ff663f  8d4fff                   lea ecx, [edi - 1]
00ff6642  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff6648  898d60fcffff             mov dword ptr [ebp - 0x3a0], ecx
00ff664e  8d8d70ffffff             lea ecx, [ebp - 0x90]
00ff6654  c78558fcffff03000000     mov dword ptr [ebp - 0x3a8], 3
00ff665e  ffd6                     call esi
00ff6660  a148861801               mov eax, dword ptr [0x1188648]
00ff6665  8bcf                     mov ecx, edi
00ff6667  8b5014                   mov edx, dword ptr [eax + 0x14]
00ff666a  2bca                     sub ecx, edx
00ff666c  8b500c                   mov edx, dword ptr [eax + 0xc]
00ff666f  898dc8fbffff             mov dword ptr [ebp - 0x438], ecx
00ff6675  8b0d44861801             mov ecx, dword ptr [0x1188644]
00ff667b  8995c4fbffff             mov dword ptr [ebp - 0x43c], edx
00ff6681  8bd7                     mov edx, edi
00ff6683  2b5114                   sub edx, dword ptr [ecx + 0x14]
00ff6686  8995c0fbffff             mov dword ptr [ebp - 0x440], edx
00ff668c  8b510c                   mov edx, dword ptr [ecx + 0xc]
00ff668f  8995bcfbffff             mov dword ptr [ebp - 0x444], edx
00ff6695  8bd7                     mov edx, edi
00ff6697  2b5014                   sub edx, dword ptr [eax + 0x14]
00ff669a  4a                       dec edx
00ff669b  c1e204                   shl edx, 4
00ff669e  03500c                   add edx, dword ptr [eax + 0xc]
00ff66a1  8d858cfeffff             lea eax, [ebp - 0x174]
00ff66a7  52                       push edx
00ff66a8  8b510c                   mov edx, dword ptr [ecx + 0xc]
00ff66ab  50                       push eax
00ff66ac  8b4114                   mov eax, dword ptr [ecx + 0x14]
00ff66af  2bf8                     sub edi, eax
00ff66b1  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff66b7  4f                       dec edi
00ff66b8  c1e704                   shl edi, 4
00ff66bb  03fa                     add edi, edx
00ff66bd  57                       push edi
00ff66be  8b3d04104000             mov edi, dword ptr [0x401004]
00ff66c4  51                       push ecx
00ff66c5  ffd7                     call edi
00ff66c7  8b8dc4fbffff             mov ecx, dword ptr [ebp - 0x43c]
00ff66cd  50                       push eax
00ff66ce  8b85c8fbffff             mov eax, dword ptr [ebp - 0x438]
00ff66d4  8bd0                     mov edx, eax
00ff66d6  c1e204                   shl edx, 4
00ff66d9  c1e004                   shl eax, 4
00ff66dc  03d1                     add edx, ecx
00ff66de  8d4408f0                 lea eax, [eax + ecx - 0x10]
00ff66e2  52                       push edx
00ff66e3  8d8df8fcffff             lea ecx, [ebp - 0x308]
00ff66e9  50                       push eax
00ff66ea  51                       push ecx
00ff66eb  ffd7                     call edi
00ff66ed  8d95e8fcffff             lea edx, [ebp - 0x318]
00ff66f3  50                       push eax
00ff66f4  52                       push edx
00ff66f5  ff15a0114000             call dword ptr [0x4011a0]
00ff66fb  8b8dbcfbffff             mov ecx, dword ptr [ebp - 0x444]
00ff6701  50                       push eax
00ff6702  8b85c0fbffff             mov eax, dword ptr [ebp - 0x440]
00ff6708  8bd0                     mov edx, eax
00ff670a  c1e204                   shl edx, 4
00ff670d  c1e004                   shl eax, 4
00ff6710  03d1                     add edx, ecx
00ff6712  8d4408f0                 lea eax, [eax + ecx - 0x10]
00ff6716  52                       push edx
00ff6717  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff671d  50                       push eax
00ff671e  51                       push ecx
00ff671f  ffd7                     call edi
00ff6721  8d95c8fcffff             lea edx, [ebp - 0x338]
00ff6727  50                       push eax
00ff6728  52                       push edx
00ff6729  ff15c0114000             call dword ptr [0x4011c0]
00ff672f  50                       push eax
00ff6730  8d85b8fcffff             lea eax, [ebp - 0x348]
00ff6736  50                       push eax
00ff6737  ff1570124000             call dword ptr [0x401270]
00ff673d  8bd0                     mov edx, eax
00ff673f  8d4dd0                   lea ecx, [ebp - 0x30]
00ff6742  ffd6                     call esi
00ff6744  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff674a  8d959cfeffff             lea edx, [ebp - 0x164]
00ff6750  51                       push ecx
00ff6751  52                       push edx
00ff6752  ff1550114000             call dword ptr [0x401150]
00ff6758  6685c0                   test ax, ax
00ff675b  0f849a000000             je 0xff67fb
00ff6761  688c861801               push 0x118868c
00ff6766  68a8861801               push 0x11886a8
00ff676b  ff15b4104000             call dword ptr [0x4010b4]
00ff6771  6685c0                   test ax, ax
00ff6774  745d                     je 0xff67d3
00ff6776  a160771801               mov eax, dword ptr [0x1187760]
00ff677b  8b0d64771801             mov ecx, dword ptr [0x1187764]
00ff6781  898560fcffff             mov dword ptr [ebp - 0x3a0], eax
00ff6787  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff678d  68cc791801               push 0x11879cc
00ff6792  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff6798  bf05000000               mov edi, 5
00ff679d  52                       push edx
00ff679e  50                       push eax
00ff679f  898d64fcffff             mov dword ptr [ebp - 0x39c], ecx
00ff67a5  89bd58fcffff             mov dword ptr [ebp - 0x3a8], edi
00ff67ab  ff15c0114000             call dword ptr [0x4011c0]
00ff67b1  50                       push eax
00ff67b2  ff154c124000             call dword ptr [0x40124c]
00ff67b8  d9fa                     fsqrt 
00ff67ba  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff67c0  8d4dd0                   lea ecx, [ebp - 0x30]
00ff67c3  89bd48fcffff             mov dword ptr [ebp - 0x3b8], edi
00ff67c9  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff67cf  ffd6                     call esi
00ff67d1  eb28                     jmp 0xff67fb
00ff67d3  68a8861801               push 0x11886a8
00ff67d8  ff1560124000             call dword ptr [0x401260]
00ff67de  8bd0                     mov edx, eax
00ff67e0  a148861801               mov eax, dword ptr [0x1188648]
00ff67e5  8b4814                   mov ecx, dword ptr [eax + 0x14]
00ff67e8  2bd1                     sub edx, ecx
00ff67ea  8b480c                   mov ecx, dword ptr [eax + 0xc]
00ff67ed  c1e204                   shl edx, 4
00ff67f0  03d1                     add edx, ecx
00ff67f2  8d4dd0                   lea ecx, [ebp - 0x30]
00ff67f5  ff158c124000             call dword ptr [0x40128c]
00ff67fb  8bbd08feffff             mov edi, dword ptr [ebp - 0x1f8]
00ff6801  a138861801               mov eax, dword ptr [0x1188638]
00ff6806  8bcf                     mov ecx, edi
00ff6808  8d958cfeffff             lea edx, [ebp - 0x174]
00ff680e  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff6811  c1e104                   shl ecx, 4
00ff6814  03480c                   add ecx, dword ptr [eax + 0xc]
00ff6817  ff158c124000             call dword ptr [0x40128c]
00ff681d  a13c861801               mov eax, dword ptr [0x118863c]
00ff6822  8bcf                     mov ecx, edi
00ff6824  8d55d0                   lea edx, [ebp - 0x30]
00ff6827  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff682a  c1e104                   shl ecx, 4
00ff682d  03480c                   add ecx, dword ptr [eax + 0xc]
00ff6830  ff158c124000             call dword ptr [0x40128c]
00ff6836  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff683c  8d959cfeffff             lea edx, [ebp - 0x164]
00ff6842  51                       push ecx
00ff6843  52                       push edx
00ff6844  ff1550114000             call dword ptr [0x401150]
00ff684a  6685c0                   test ax, ax
00ff684d  753f                     jne 0xff688e
00ff684f  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff6855  8d8df8fdffff             lea ecx, [ebp - 0x208]
00ff685b  50                       push eax
00ff685c  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff6862  47                       inc edi
00ff6863  51                       push ecx
00ff6864  52                       push edx
00ff6865  89bd08feffff             mov dword ptr [ebp - 0x1f8], edi
00ff686b  89bd60fcffff             mov dword ptr [ebp - 0x3a0], edi
00ff6871  c78558fcffff03000000     mov dword ptr [ebp - 0x3a8], 3
00ff687b  ff15a0114000             call dword ptr [0x4011a0]
00ff6881  8bd0                     mov edx, eax
00ff6883  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff6889  e9b7fcffff               jmp 0xff6545
00ff688e  688c861801               push 0x118868c
00ff6893  68a8861801               push 0x11886a8
00ff6898  ff1500104000             call dword ptr [0x401000]
00ff689e  6685c0                   test ax, ax
00ff68a1  0f84b3030000             je 0xff6c5a
00ff68a7  47                       inc edi
00ff68a8  baa8861801               mov edx, 0x11886a8
00ff68ad  8d8d70ffffff             lea ecx, [ebp - 0x90]
00ff68b3  89bd08feffff             mov dword ptr [ebp - 0x1f8], edi
00ff68b9  ff158c124000             call dword ptr [0x40128c]
00ff68bf  8d858cfeffff             lea eax, [ebp - 0x174]
00ff68c5  8d8d74fdffff             lea ecx, [ebp - 0x28c]
00ff68cb  50                       push eax
00ff68cc  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff68d2  51                       push ecx
00ff68d3  52                       push edx
00ff68d4  ff1504104000             call dword ptr [0x401004]
00ff68da  8bd0                     mov edx, eax
00ff68dc  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff68e2  ffd6                     call esi
00ff68e4  6a00                     push 0
00ff68e6  57                       push edi
00ff68e7  6a01                     push 1
00ff68e9  6a0c                     push 0xc
00ff68eb  6838861801               push 0x1188638
00ff68f0  6a10                     push 0x10
00ff68f2  6880080000               push 0x880
00ff68f7  ff1570114000             call dword ptr [0x401170]
00ff68fd  6a00                     push 0
00ff68ff  57                       push edi
00ff6900  6a01                     push 1
00ff6902  6a0c                     push 0xc
00ff6904  683c861801               push 0x118863c
00ff6909  6a10                     push 0x10
00ff690b  6880080000               push 0x880
00ff6910  ff1570114000             call dword ptr [0x401170]
00ff6916  83c438                   add esp, 0x38
00ff6919  8d858cfeffff             lea eax, [ebp - 0x174]
00ff691f  50                       push eax
00ff6920  688c861801               push 0x118868c
00ff6925  ff1560124000             call dword ptr [0x401260]
00ff692b  8bc8                     mov ecx, eax
00ff692d  a144861801               mov eax, dword ptr [0x1188644]
00ff6932  8b7814                   mov edi, dword ptr [eax + 0x14]
00ff6935  2bcf                     sub ecx, edi
00ff6937  8b780c                   mov edi, dword ptr [eax + 0xc]
00ff693a  c1e104                   shl ecx, 4
00ff693d  03cf                     add ecx, edi
00ff693f  51                       push ecx
00ff6940  ff150c114000             call dword ptr [0x40110c]
00ff6946  6685c0                   test ax, ax
00ff6949  7460                     je 0xff69ab
00ff694b  8d9570ffffff             lea edx, [ebp - 0x90]
00ff6951  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff6957  52                       push edx
00ff6958  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff695e  50                       push eax
00ff695f  51                       push ecx
00ff6960  c78560fcffff01000000     mov dword ptr [ebp - 0x3a0], 1
00ff696a  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff6970  ff1504104000             call dword ptr [0x401004]
00ff6976  8bd0                     mov edx, eax
00ff6978  8d8d70ffffff             lea ecx, [ebp - 0x90]
00ff697e  ffd6                     call esi
00ff6980  688c861801               push 0x118868c
00ff6985  ff1560124000             call dword ptr [0x401260]
00ff698b  8bd0                     mov edx, eax
00ff698d  a144861801               mov eax, dword ptr [0x1188644]
00ff6992  8b4814                   mov ecx, dword ptr [eax + 0x14]
00ff6995  2bd1                     sub edx, ecx
00ff6997  8b480c                   mov ecx, dword ptr [eax + 0xc]
00ff699a  c1e204                   shl edx, 4
00ff699d  03d1                     add edx, ecx
00ff699f  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff69a5  ff158c124000             call dword ptr [0x40128c]
00ff69ab  8b3d60124000             mov edi, dword ptr [0x401260]
00ff69b1  688c861801               push 0x118868c
00ff69b6  ffd7                     call edi
00ff69b8  8985d4fbffff             mov dword ptr [ebp - 0x42c], eax
00ff69be  8d9570ffffff             lea edx, [ebp - 0x90]
00ff69c4  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff69ca  52                       push edx
00ff69cb  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff69d1  50                       push eax
00ff69d2  51                       push ecx
00ff69d3  c78560fcffff01000000     mov dword ptr [ebp - 0x3a0], 1
00ff69dd  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff69e3  ff1504104000             call dword ptr [0x401004]
00ff69e9  50                       push eax
00ff69ea  ffd7                     call edi
00ff69ec  8bf8                     mov edi, eax
00ff69ee  3bbdd4fbffff             cmp edi, dword ptr [ebp - 0x42c]
00ff69f4  0f8f35010000             jg 0xff6b2f
00ff69fa  a144861801               mov eax, dword ptr [0x1188644]
00ff69ff  8bd7                     mov edx, edi
00ff6a01  8b4814                   mov ecx, dword ptr [eax + 0x14]
00ff6a04  2bd1                     sub edx, ecx
00ff6a06  8b480c                   mov ecx, dword ptr [eax + 0xc]
00ff6a09  c1e204                   shl edx, 4
00ff6a0c  03d1                     add edx, ecx
00ff6a0e  8d858cfeffff             lea eax, [ebp - 0x174]
00ff6a14  52                       push edx
00ff6a15  50                       push eax
00ff6a16  ff150c114000             call dword ptr [0x40110c]
00ff6a1c  6685c0                   test ax, ax
00ff6a1f  7509                     jne 0xff6a2a
00ff6a21  b801000000               mov eax, 1
00ff6a26  03f8                     add edi, eax
00ff6a28  ebc4                     jmp 0xff69ee
00ff6a2a  8d4fff                   lea ecx, [edi - 1]
00ff6a2d  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff6a33  898d60fcffff             mov dword ptr [ebp - 0x3a0], ecx
00ff6a39  8d8d70ffffff             lea ecx, [ebp - 0x90]
00ff6a3f  c78558fcffff03000000     mov dword ptr [ebp - 0x3a8], 3
00ff6a49  ffd6                     call esi
00ff6a4b  a148861801               mov eax, dword ptr [0x1188648]
00ff6a50  8bcf                     mov ecx, edi
00ff6a52  8b5014                   mov edx, dword ptr [eax + 0x14]
00ff6a55  2bca                     sub ecx, edx
00ff6a57  8b500c                   mov edx, dword ptr [eax + 0xc]
00ff6a5a  898dc8fbffff             mov dword ptr [ebp - 0x438], ecx
00ff6a60  8b0d44861801             mov ecx, dword ptr [0x1188644]
00ff6a66  8995c4fbffff             mov dword ptr [ebp - 0x43c], edx
00ff6a6c  8bd7                     mov edx, edi
00ff6a6e  2b5114                   sub edx, dword ptr [ecx + 0x14]
00ff6a71  8995c0fbffff             mov dword ptr [ebp - 0x440], edx
00ff6a77  8b510c                   mov edx, dword ptr [ecx + 0xc]
00ff6a7a  8995bcfbffff             mov dword ptr [ebp - 0x444], edx
00ff6a80  8bd7                     mov edx, edi
00ff6a82  2b5014                   sub edx, dword ptr [eax + 0x14]
00ff6a85  4a                       dec edx
00ff6a86  c1e204                   shl edx, 4
00ff6a89  03500c                   add edx, dword ptr [eax + 0xc]
00ff6a8c  8d858cfeffff             lea eax, [ebp - 0x174]
00ff6a92  52                       push edx
00ff6a93  8b510c                   mov edx, dword ptr [ecx + 0xc]
00ff6a96  50                       push eax
00ff6a97  8b4114                   mov eax, dword ptr [ecx + 0x14]
00ff6a9a  2bf8                     sub edi, eax
00ff6a9c  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff6aa2  4f                       dec edi
00ff6aa3  c1e704                   shl edi, 4
00ff6aa6  03fa                     add edi, edx
00ff6aa8  57                       push edi
00ff6aa9  8b3d04104000             mov edi, dword ptr [0x401004]
00ff6aaf  51                       push ecx
00ff6ab0  ffd7                     call edi
00ff6ab2  8b8dc4fbffff             mov ecx, dword ptr [ebp - 0x43c]
00ff6ab8  50                       push eax
00ff6ab9  8b85c8fbffff             mov eax, dword ptr [ebp - 0x438]
00ff6abf  8bd0                     mov edx, eax
00ff6ac1  c1e204                   shl edx, 4
00ff6ac4  c1e004                   shl eax, 4
00ff6ac7  03d1                     add edx, ecx
00ff6ac9  8d4408f0                 lea eax, [eax + ecx - 0x10]
00ff6acd  52                       push edx
00ff6ace  8d8df8fcffff             lea ecx, [ebp - 0x308]
00ff6ad4  50                       push eax
00ff6ad5  51                       push ecx
00ff6ad6  ffd7                     call edi
00ff6ad8  8d95e8fcffff             lea edx, [ebp - 0x318]
00ff6ade  50                       push eax
00ff6adf  52                       push edx
00ff6ae0  ff15a0114000             call dword ptr [0x4011a0]
00ff6ae6  8b8dbcfbffff             mov ecx, dword ptr [ebp - 0x444]
00ff6aec  50                       push eax
00ff6aed  8b85c0fbffff             mov eax, dword ptr [ebp - 0x440]
00ff6af3  8bd0                     mov edx, eax
00ff6af5  c1e204                   shl edx, 4
00ff6af8  c1e004                   shl eax, 4
00ff6afb  03d1                     add edx, ecx
00ff6afd  8d4408f0                 lea eax, [eax + ecx - 0x10]
00ff6b01  52                       push edx
00ff6b02  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff6b08  50                       push eax
00ff6b09  51                       push ecx
00ff6b0a  ffd7                     call edi
00ff6b0c  8d95c8fcffff             lea edx, [ebp - 0x338]
00ff6b12  50                       push eax
00ff6b13  52                       push edx
00ff6b14  ff15c0114000             call dword ptr [0x4011c0]
00ff6b1a  50                       push eax
00ff6b1b  8d85b8fcffff             lea eax, [ebp - 0x348]
00ff6b21  50                       push eax
00ff6b22  ff1570124000             call dword ptr [0x401270]
00ff6b28  8bd0                     mov edx, eax
00ff6b2a  8d4dd0                   lea ecx, [ebp - 0x30]
00ff6b2d  ffd6                     call esi
00ff6b2f  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff6b35  51                       push ecx
00ff6b36  688c861801               push 0x118868c
00ff6b3b  ff1560124000             call dword ptr [0x401260]
00ff6b41  8bd0                     mov edx, eax
00ff6b43  a144861801               mov eax, dword ptr [0x1188644]
00ff6b48  8b4814                   mov ecx, dword ptr [eax + 0x14]
00ff6b4b  2bd1                     sub edx, ecx
00ff6b4d  8b480c                   mov ecx, dword ptr [eax + 0xc]
00ff6b50  c1e204                   shl edx, 4
00ff6b53  03d1                     add edx, ecx
00ff6b55  52                       push edx
00ff6b56  ff1550114000             call dword ptr [0x401150]
00ff6b5c  6685c0                   test ax, ax
00ff6b5f  745b                     je 0xff6bbc
00ff6b61  a160771801               mov eax, dword ptr [0x1187760]
00ff6b66  8b0d64771801             mov ecx, dword ptr [0x1187764]
00ff6b6c  898560fcffff             mov dword ptr [ebp - 0x3a0], eax
00ff6b72  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff6b78  68cc791801               push 0x11879cc
00ff6b7d  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff6b83  bf05000000               mov edi, 5
00ff6b88  52                       push edx
00ff6b89  50                       push eax
00ff6b8a  898d64fcffff             mov dword ptr [ebp - 0x39c], ecx
00ff6b90  89bd58fcffff             mov dword ptr [ebp - 0x3a8], edi
00ff6b96  ff15c0114000             call dword ptr [0x4011c0]
00ff6b9c  50                       push eax
00ff6b9d  ff154c124000             call dword ptr [0x40124c]
00ff6ba3  d9fa                     fsqrt 
00ff6ba5  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff6bab  8d4dd0                   lea ecx, [ebp - 0x30]
00ff6bae  89bd48fcffff             mov dword ptr [ebp - 0x3b8], edi
00ff6bb4  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff6bba  ffd6                     call esi
00ff6bbc  8bbd08feffff             mov edi, dword ptr [ebp - 0x1f8]
00ff6bc2  a138861801               mov eax, dword ptr [0x1188638]
00ff6bc7  8bcf                     mov ecx, edi
00ff6bc9  8d958cfeffff             lea edx, [ebp - 0x174]
00ff6bcf  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff6bd2  c1e104                   shl ecx, 4
00ff6bd5  03480c                   add ecx, dword ptr [eax + 0xc]
00ff6bd8  ff158c124000             call dword ptr [0x40128c]
00ff6bde  a13c861801               mov eax, dword ptr [0x118863c]
00ff6be3  8bcf                     mov ecx, edi
00ff6be5  8d55d0                   lea edx, [ebp - 0x30]
00ff6be8  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff6beb  c1e104                   shl ecx, 4
00ff6bee  03480c                   add ecx, dword ptr [eax + 0xc]
00ff6bf1  ff158c124000             call dword ptr [0x40128c]
00ff6bf7  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff6bfd  51                       push ecx
00ff6bfe  688c861801               push 0x118868c
00ff6c03  ff1560124000             call dword ptr [0x401260]
00ff6c09  8bd0                     mov edx, eax
00ff6c0b  a144861801               mov eax, dword ptr [0x1188644]
00ff6c10  8b4814                   mov ecx, dword ptr [eax + 0x14]
00ff6c13  2bd1                     sub edx, ecx
00ff6c15  8b480c                   mov ecx, dword ptr [eax + 0xc]
00ff6c18  c1e204                   shl edx, 4
00ff6c1b  03d1                     add edx, ecx
00ff6c1d  52                       push edx
00ff6c1e  ff1550114000             call dword ptr [0x401150]
00ff6c24  6685c0                   test ax, ax
00ff6c27  7531                     jne 0xff6c5a
00ff6c29  8d858cfeffff             lea eax, [ebp - 0x174]
00ff6c2f  8d8df8fdffff             lea ecx, [ebp - 0x208]
00ff6c35  50                       push eax
00ff6c36  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff6c3c  47                       inc edi
00ff6c3d  51                       push ecx
00ff6c3e  52                       push edx
00ff6c3f  89bd08feffff             mov dword ptr [ebp - 0x1f8], edi
00ff6c45  ff1504104000             call dword ptr [0x401004]
00ff6c4b  8bd0                     mov edx, eax
00ff6c4d  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff6c53  ffd6                     call esi
00ff6c55  e98afcffff               jmp 0xff68e4
00ff6c5a  8bbd08feffff             mov edi, dword ptr [ebp - 0x1f8]
00ff6c60  8b4508                   mov eax, dword ptr [ebp + 8]
00ff6c63  68498eff00               push 0xff8e49
00ff6c68  9b                       wait 
00ff6c69  6689b804020000           mov word ptr [eax + 0x204], di
00ff6c70  e976200000               jmp 0xff8ceb
00ff6c75  8b85e4fbffff             mov eax, dword ptr [ebp - 0x41c]
00ff6c7b  50                       push eax
00ff6c7c  687c854500               push 0x45857c
00ff6c81  ff1544114000             call dword ptr [0x401144]
00ff6c87  85c0                     test eax, eax
00ff6c89  0f8538050000             jne 0xff71c7
00ff6c8f  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff6c94  85c0                     test eax, eax
00ff6c96  7515                     jne 0xff6cad
00ff6c98  68b4901801               push 0x11890b4
00ff6c9d  687c044300               push 0x43047c
00ff6ca2  ff1518124000             call dword ptr [0x401218]
00ff6ca8  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff6cad  8b08                     mov ecx, dword ptr [eax]
00ff6caf  50                       push eax
00ff6cb0  ff9134030000             call dword ptr [ecx + 0x334]
00ff6cb6  8d951cfdffff             lea edx, [ebp - 0x2e4]
00ff6cbc  50                       push eax
00ff6cbd  52                       push edx
00ff6cbe  ff15e4104000             call dword ptr [0x4010e4]
00ff6cc4  8b08                     mov ecx, dword ptr [eax]
00ff6cc6  8d9518fdffff             lea edx, [ebp - 0x2e8]
00ff6ccc  52                       push edx
00ff6ccd  6a0b                     push 0xb
00ff6ccf  50                       push eax
00ff6cd0  8985f4fbffff             mov dword ptr [ebp - 0x40c], eax
00ff6cd6  ff5140                   call dword ptr [ecx + 0x40]
00ff6cd9  85c0                     test eax, eax
00ff6cdb  dbe2                     fnclex 
00ff6cdd  7d15                     jge 0xff6cf4
00ff6cdf  8b8df4fbffff             mov ecx, dword ptr [ebp - 0x40c]
00ff6ce5  6a40                     push 0x40
00ff6ce7  6868214500               push 0x452168
00ff6cec  51                       push ecx
00ff6ced  50                       push eax
00ff6cee  ff15a0104000             call dword ptr [0x4010a0]
00ff6cf4  8b8518fdffff             mov eax, dword ptr [ebp - 0x2e8]
00ff6cfa  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff6d00  51                       push ecx
00ff6d01  50                       push eax
00ff6d02  8b10                     mov edx, dword ptr [eax]
00ff6d04  8985ecfbffff             mov dword ptr [ebp - 0x414], eax
00ff6d0a  ff92a0000000             call dword ptr [edx + 0xa0]
00ff6d10  85c0                     test eax, eax
00ff6d12  dbe2                     fnclex 
00ff6d14  7d18                     jge 0xff6d2e
00ff6d16  8b95ecfbffff             mov edx, dword ptr [ebp - 0x414]
00ff6d1c  68a0000000               push 0xa0
00ff6d21  68dc324500               push 0x4532dc
00ff6d26  52                       push edx
00ff6d27  50                       push eax
00ff6d28  ff15a0104000             call dword ptr [0x4010a0]
00ff6d2e  8b8520fdffff             mov eax, dword ptr [ebp - 0x2e0]
00ff6d34  50                       push eax
00ff6d35  ff1514124000             call dword ptr [0x401214]
00ff6d3b  833d0070180100           cmp dword ptr [0x1187000], 0
00ff6d42  7508                     jne 0xff6d4c
00ff6d44  dc35d0794000             fdiv qword ptr [0x4079d0]
00ff6d4a  eb11                     jmp 0xff6d5d
00ff6d4c  ff35d4794000             push dword ptr [0x4079d4]
00ff6d52  ff35d0794000             push dword ptr [0x4079d0]
00ff6d58  e8470442ff               call 0x4171a4
00ff6d5d  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff6d63  8d8d54fdffff             lea ecx, [ebp - 0x2ac]
00ff6d69  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff6d73  dc0d60771801             fmul qword ptr [0x1187760]
00ff6d79  dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
00ff6d7f  ffd6                     call esi
00ff6d81  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff6d87  ff15ec124000             call dword ptr [0x4012ec]
00ff6d8d  8d8d18fdffff             lea ecx, [ebp - 0x2e8]
00ff6d93  8d951cfdffff             lea edx, [ebp - 0x2e4]
00ff6d99  51                       push ecx
00ff6d9a  52                       push edx
00ff6d9b  53                       push ebx
00ff6d9c  ff1560104000             call dword ptr [0x401060]
00ff6da2  a160771801               mov eax, dword ptr [0x1187760]
00ff6da7  8b0d64771801             mov ecx, dword ptr [0x1187764]
00ff6dad  83c40c                   add esp, 0xc
00ff6db0  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff6db6  898560fcffff             mov dword ptr [ebp - 0x3a0], eax
00ff6dbc  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff6dc2  52                       push edx
00ff6dc3  68bc791801               push 0x11879bc
00ff6dc8  50                       push eax
00ff6dc9  898d64fcffff             mov dword ptr [ebp - 0x39c], ecx
00ff6dcf  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff6dd9  ff15a0114000             call dword ptr [0x4011a0]
00ff6ddf  50                       push eax
00ff6de0  ff154c124000             call dword ptr [0x40124c]
00ff6de6  d9fa                     fsqrt 
00ff6de8  8d8d54fdffff             lea ecx, [ebp - 0x2ac]
00ff6dee  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff6df8  51                       push ecx
00ff6df9  dcc0                     fadd st(0), st(0)
00ff6dfb  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff6e01  ff154c124000             call dword ptr [0x40124c]
00ff6e07  833d0070180100           cmp dword ptr [0x1187000], 0
00ff6e0e  7504                     jne 0xff6e14
00ff6e10  d9f2                     fptan 
00ff6e12  eb05                     jmp 0xff6e19
00ff6e14  e8c10342ff               call 0x4171da
00ff6e19  8b1560771801             mov edx, dword ptr [0x1187760]
00ff6e1f  8b0d64771801             mov ecx, dword ptr [0x1187764]
00ff6e25  899520fcffff             mov dword ptr [ebp - 0x3e0], edx
00ff6e2b  68cc791801               push 0x11879cc
00ff6e30  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff6e36  b805000000               mov eax, 5
00ff6e3b  68bc791801               push 0x11879bc
00ff6e40  52                       push edx
00ff6e41  898538fcffff             mov dword ptr [ebp - 0x3c8], eax
00ff6e47  898d24fcffff             mov dword ptr [ebp - 0x3dc], ecx
00ff6e4d  898518fcffff             mov dword ptr [ebp - 0x3e8], eax
00ff6e53  899d30fcffff             mov dword ptr [ebp - 0x3d0], ebx
00ff6e59  899d28fcffff             mov dword ptr [ebp - 0x3d8], ebx
00ff6e5f  ddd8                     fstp st(0)
00ff6e61  dd9d40fcffff             fstp qword ptr [ebp - 0x3c0]
00ff6e67  ff1504104000             call dword ptr [0x401004]
00ff6e6d  50                       push eax
00ff6e6e  8d8548fcffff             lea eax, [ebp - 0x3b8]
00ff6e74  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff6e7a  50                       push eax
00ff6e7b  8d95e8fcffff             lea edx, [ebp - 0x318]
00ff6e81  51                       push ecx
00ff6e82  52                       push edx
00ff6e83  ff15a0114000             call dword ptr [0x4011a0]
00ff6e89  50                       push eax
00ff6e8a  8d8538fcffff             lea eax, [ebp - 0x3c8]
00ff6e90  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff6e96  50                       push eax
00ff6e97  51                       push ecx
00ff6e98  ff15a0114000             call dword ptr [0x4011a0]
00ff6e9e  8d95c8fcffff             lea edx, [ebp - 0x338]
00ff6ea4  50                       push eax
00ff6ea5  52                       push edx
00ff6ea6  ff1504104000             call dword ptr [0x401004]
00ff6eac  50                       push eax
00ff6ead  8d8518fcffff             lea eax, [ebp - 0x3e8]
00ff6eb3  50                       push eax
00ff6eb4  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff6eba  8d9528fcffff             lea edx, [ebp - 0x3d8]
00ff6ec0  51                       push ecx
00ff6ec1  8d85b8fcffff             lea eax, [ebp - 0x348]
00ff6ec7  52                       push edx
00ff6ec8  50                       push eax
00ff6ec9  ff15d0104000             call dword ptr [0x4010d0]
00ff6ecf  8d8da8fcffff             lea ecx, [ebp - 0x358]
00ff6ed5  50                       push eax
00ff6ed6  51                       push ecx
00ff6ed7  ff15a0114000             call dword ptr [0x4011a0]
00ff6edd  8d9598fcffff             lea edx, [ebp - 0x368]
00ff6ee3  50                       push eax
00ff6ee4  52                       push edx
00ff6ee5  ff15c0114000             call dword ptr [0x4011c0]
00ff6eeb  50                       push eax
00ff6eec  ff154c124000             call dword ptr [0x40124c]
00ff6ef2  d9fa                     fsqrt 
00ff6ef4  8d9508fcffff             lea edx, [ebp - 0x3f8]
00ff6efa  8d4db0                   lea ecx, [ebp - 0x50]
00ff6efd  c78508fcffff05000000     mov dword ptr [ebp - 0x3f8], 5
00ff6f07  d9e8                     fld1 
00ff6f09  833d0070180100           cmp dword ptr [0x1187000], 0
00ff6f10  7504                     jne 0xff6f16
00ff6f12  d9f3                     fpatan 
00ff6f14  eb05                     jmp 0xff6f1b
00ff6f16  e8ad0242ff               call 0x4171c8
00ff6f1b  dd9d10fcffff             fstp qword ptr [ebp - 0x3f0]
00ff6f21  ffd6                     call esi
00ff6f23  a160771801               mov eax, dword ptr [0x1187760]
00ff6f28  8b0d64771801             mov ecx, dword ptr [0x1187764]
00ff6f2e  898560fcffff             mov dword ptr [ebp - 0x3a0], eax
00ff6f34  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff6f3a  68bc791801               push 0x11879bc
00ff6f3f  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff6f45  52                       push edx
00ff6f46  50                       push eax
00ff6f47  898d64fcffff             mov dword ptr [ebp - 0x39c], ecx
00ff6f4d  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff6f57  ff15c0114000             call dword ptr [0x4011c0]
00ff6f5d  50                       push eax
00ff6f5e  ff154c124000             call dword ptr [0x40124c]
00ff6f64  d9fa                     fsqrt 
00ff6f66  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff6f6c  8d4de0                   lea ecx, [ebp - 0x20]
00ff6f6f  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff6f79  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff6f7f  ffd6                     call esi
00ff6f81  6a00                     push 0
00ff6f83  57                       push edi
00ff6f84  6a01                     push 1
00ff6f86  6a0c                     push 0xc
00ff6f88  6838861801               push 0x1188638
00ff6f8d  6a10                     push 0x10
00ff6f8f  6880080000               push 0x880
00ff6f94  ff1570114000             call dword ptr [0x401170]
00ff6f9a  6a00                     push 0
00ff6f9c  57                       push edi
00ff6f9d  6a01                     push 1
00ff6f9f  6a0c                     push 0xc
00ff6fa1  683c861801               push 0x118863c
00ff6fa6  6a10                     push 0x10
00ff6fa8  6880080000               push 0x880
00ff6fad  ff1570114000             call dword ptr [0x401170]
00ff6fb3  83c438                   add esp, 0x38
00ff6fb6  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff6fbc  8d95f8fdffff             lea edx, [ebp - 0x208]
00ff6fc2  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff6fc8  51                       push ecx
00ff6fc9  52                       push edx
00ff6fca  50                       push eax
00ff6fcb  89bd60fcffff             mov dword ptr [ebp - 0x3a0], edi
00ff6fd1  c78558fcffff03000000     mov dword ptr [ebp - 0x3a8], 3
00ff6fdb  ff15a0114000             call dword ptr [0x4011a0]
00ff6fe1  8bd0                     mov edx, eax
00ff6fe3  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff6fe9  ffd6                     call esi
00ff6feb  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff6ff1  8d959cfeffff             lea edx, [ebp - 0x164]
00ff6ff7  51                       push ecx
00ff6ff8  52                       push edx
00ff6ff9  ff1500104000             call dword ptr [0x401000]
00ff6fff  6685c0                   test ax, ax
00ff7002  7412                     je 0xff7016
00ff7004  8d959cfeffff             lea edx, [ebp - 0x164]
00ff700a  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff7010  ff158c124000             call dword ptr [0x40128c]
00ff7016  6800000040               push 0x40000000
00ff701b  8d45b0                   lea eax, [ebp - 0x50]
00ff701e  6a00                     push 0
00ff7020  50                       push eax
00ff7021  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff7027  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff702d  ff154c124000             call dword ptr [0x40124c]
00ff7033  833d0070180100           cmp dword ptr [0x1187000], 0
00ff703a  7504                     jne 0xff7040
00ff703c  d9f2                     fptan 
00ff703e  eb05                     jmp 0xff7045
00ff7040  e8950142ff               call 0x4171da
00ff7045  83ec08                   sub esp, 8
00ff7048  ddd8                     fstp st(0)
00ff704a  dd1c24                   fstp qword ptr [esp]
00ff704d  ff1548124000             call dword ptr [0x401248]
00ff7053  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff7059  8d8d54fdffff             lea ecx, [ebp - 0x2ac]
00ff705f  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff7069  51                       push ecx
00ff706a  899d40fcffff             mov dword ptr [ebp - 0x3c0], ebx
00ff7070  899d38fcffff             mov dword ptr [ebp - 0x3c8], ebx
00ff7076  ff154c124000             call dword ptr [0x40124c]
00ff707c  833d0070180100           cmp dword ptr [0x1187000], 0
00ff7083  7504                     jne 0xff7089
00ff7085  d9f2                     fptan 
00ff7087  eb05                     jmp 0xff708e
00ff7089  e84c0142ff               call 0x4171da
00ff708e  8d958cfeffff             lea edx, [ebp - 0x174]
00ff7094  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff709a  52                       push edx
00ff709b  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff70a1  50                       push eax
00ff70a2  51                       push ecx
00ff70a3  c78528fcffff05000000     mov dword ptr [ebp - 0x3d8], 5
00ff70ad  ddd8                     fstp st(0)
00ff70af  dd9d30fcffff             fstp qword ptr [ebp - 0x3d0]
00ff70b5  ff15d0104000             call dword ptr [0x4010d0]
00ff70bb  50                       push eax
00ff70bc  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff70c2  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff70c8  52                       push edx
00ff70c9  50                       push eax
00ff70ca  ff15a0114000             call dword ptr [0x4011a0]
00ff70d0  8d4de0                   lea ecx, [ebp - 0x20]
00ff70d3  50                       push eax
00ff70d4  8d55e0                   lea edx, [ebp - 0x20]
00ff70d7  51                       push ecx
00ff70d8  8d8538fcffff             lea eax, [ebp - 0x3c8]
00ff70de  52                       push edx
00ff70df  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff70e5  50                       push eax
00ff70e6  8d95e8fcffff             lea edx, [ebp - 0x318]
00ff70ec  51                       push ecx
00ff70ed  52                       push edx
00ff70ee  ff15a0114000             call dword ptr [0x4011a0]
00ff70f4  50                       push eax
00ff70f5  8d8528fcffff             lea eax, [ebp - 0x3d8]
00ff70fb  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff7101  50                       push eax
00ff7102  51                       push ecx
00ff7103  ff15a0114000             call dword ptr [0x4011a0]
00ff7109  8d95c8fcffff             lea edx, [ebp - 0x338]
00ff710f  50                       push eax
00ff7110  52                       push edx
00ff7111  ff1570124000             call dword ptr [0x401270]
00ff7117  50                       push eax
00ff7118  8d85b8fcffff             lea eax, [ebp - 0x348]
00ff711e  50                       push eax
00ff711f  ff15a0114000             call dword ptr [0x4011a0]
00ff7125  8d8da8fcffff             lea ecx, [ebp - 0x358]
00ff712b  50                       push eax
00ff712c  51                       push ecx
00ff712d  ff1570124000             call dword ptr [0x401270]
00ff7133  50                       push eax
00ff7134  ff154c124000             call dword ptr [0x40124c]
00ff713a  d9fa                     fsqrt 
00ff713c  8d9518fcffff             lea edx, [ebp - 0x3e8]
00ff7142  8d4dd0                   lea ecx, [ebp - 0x30]
00ff7145  c78518fcffff05000000     mov dword ptr [ebp - 0x3e8], 5
00ff714f  dd9d20fcffff             fstp qword ptr [ebp - 0x3e0]
00ff7155  ffd6                     call esi
00ff7157  8d95a8fcffff             lea edx, [ebp - 0x358]
00ff715d  8d85c8fcffff             lea eax, [ebp - 0x338]
00ff7163  52                       push edx
00ff7164  50                       push eax
00ff7165  53                       push ebx
00ff7166  ff1548104000             call dword ptr [0x401048]
00ff716c  83c40c                   add esp, 0xc
00ff716f  a138861801               mov eax, dword ptr [0x1188638]
00ff7174  8bcf                     mov ecx, edi
00ff7176  8d958cfeffff             lea edx, [ebp - 0x174]
00ff717c  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff717f  c1e104                   shl ecx, 4
00ff7182  03480c                   add ecx, dword ptr [eax + 0xc]
00ff7185  ff158c124000             call dword ptr [0x40128c]
00ff718b  a13c861801               mov eax, dword ptr [0x118863c]
00ff7190  8bcf                     mov ecx, edi
00ff7192  8d55d0                   lea edx, [ebp - 0x30]
00ff7195  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff7198  c1e104                   shl ecx, 4
00ff719b  03480c                   add ecx, dword ptr [eax + 0xc]
00ff719e  ff158c124000             call dword ptr [0x40128c]
00ff71a4  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff71aa  8d959cfeffff             lea edx, [ebp - 0x164]
00ff71b0  51                       push ecx
00ff71b1  52                       push edx
00ff71b2  ff1550114000             call dword ptr [0x401150]
00ff71b8  6685c0                   test ax, ax
00ff71bb  0f859ffaffff             jne 0xff6c60
00ff71c1  47                       inc edi
00ff71c2  e9bafdffff               jmp 0xff6f81
00ff71c7  8b85e4fbffff             mov eax, dword ptr [ebp - 0x41c]
00ff71cd  50                       push eax
00ff71ce  6888854500               push 0x458588
00ff71d3  ff1544114000             call dword ptr [0x401144]
00ff71d9  85c0                     test eax, eax
00ff71db  0f85a9010000             jne 0xff738a
00ff71e1  8b1da0114000             mov ebx, dword ptr [0x4011a0]
00ff71e7  6a00                     push 0
00ff71e9  57                       push edi
00ff71ea  6a01                     push 1
00ff71ec  6a0c                     push 0xc
00ff71ee  6838861801               push 0x1188638
00ff71f3  6a10                     push 0x10
00ff71f5  6880080000               push 0x880
00ff71fa  ff1570114000             call dword ptr [0x401170]
00ff7200  6a00                     push 0
00ff7202  57                       push edi
00ff7203  6a01                     push 1
00ff7205  6a0c                     push 0xc
00ff7207  683c861801               push 0x118863c
00ff720c  6a10                     push 0x10
00ff720e  6880080000               push 0x880
00ff7213  ff1570114000             call dword ptr [0x401170]
00ff7219  83c438                   add esp, 0x38
00ff721c  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff7222  8d95f8fdffff             lea edx, [ebp - 0x208]
00ff7228  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff722e  51                       push ecx
00ff722f  52                       push edx
00ff7230  50                       push eax
00ff7231  89bd60fcffff             mov dword ptr [ebp - 0x3a0], edi
00ff7237  c78558fcffff03000000     mov dword ptr [ebp - 0x3a8], 3
00ff7241  ffd3                     call ebx
00ff7243  8bd0                     mov edx, eax
00ff7245  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff724b  ffd6                     call esi
00ff724d  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff7253  8d959cfeffff             lea edx, [ebp - 0x164]
00ff7259  51                       push ecx
00ff725a  52                       push edx
00ff725b  ff1500104000             call dword ptr [0x401000]
00ff7261  6685c0                   test ax, ax
00ff7264  7412                     je 0xff7278
00ff7266  8d959cfeffff             lea edx, [ebp - 0x164]
00ff726c  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff7272  ff158c124000             call dword ptr [0x40128c]
00ff7278  68bc791801               push 0x11879bc
00ff727d  68cc791801               push 0x11879cc
00ff7282  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff7288  68bc791801               push 0x11879bc
00ff728d  50                       push eax
00ff728e  ff1504104000             call dword ptr [0x401004]
00ff7294  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff729a  50                       push eax
00ff729b  8d95f8fcffff             lea edx, [ebp - 0x308]
00ff72a1  51                       push ecx
00ff72a2  52                       push edx
00ff72a3  ffd3                     call ebx
00ff72a5  50                       push eax
00ff72a6  8d859cfeffff             lea eax, [ebp - 0x164]
00ff72ac  8d8de8fcffff             lea ecx, [ebp - 0x318]
00ff72b2  50                       push eax
00ff72b3  51                       push ecx
00ff72b4  ff15c0114000             call dword ptr [0x4011c0]
00ff72ba  8d95d8fcffff             lea edx, [ebp - 0x328]
00ff72c0  50                       push eax
00ff72c1  52                       push edx
00ff72c2  ff1570124000             call dword ptr [0x401270]
00ff72c8  8bd0                     mov edx, eax
00ff72ca  8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
00ff72d0  ffd6                     call esi
00ff72d2  a160771801               mov eax, dword ptr [0x1187760]
00ff72d7  8b0d64771801             mov ecx, dword ptr [0x1187764]
00ff72dd  898560fcffff             mov dword ptr [ebp - 0x3a0], eax
00ff72e3  8d952cfeffff             lea edx, [ebp - 0x1d4]
00ff72e9  898d64fcffff             mov dword ptr [ebp - 0x39c], ecx
00ff72ef  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff72f5  52                       push edx
00ff72f6  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff72fc  50                       push eax
00ff72fd  51                       push ecx
00ff72fe  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff7308  ff15c0114000             call dword ptr [0x4011c0]
00ff730e  50                       push eax
00ff730f  ff154c124000             call dword ptr [0x40124c]
00ff7315  d9fa                     fsqrt 
00ff7317  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff731d  8d4dd0                   lea ecx, [ebp - 0x30]
00ff7320  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff732a  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff7330  ffd6                     call esi
00ff7332  a138861801               mov eax, dword ptr [0x1188638]
00ff7337  8bcf                     mov ecx, edi
00ff7339  8d958cfeffff             lea edx, [ebp - 0x174]
00ff733f  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff7342  c1e104                   shl ecx, 4
00ff7345  03480c                   add ecx, dword ptr [eax + 0xc]
00ff7348  ff158c124000             call dword ptr [0x40128c]
00ff734e  a13c861801               mov eax, dword ptr [0x118863c]
00ff7353  8bcf                     mov ecx, edi
00ff7355  8d55d0                   lea edx, [ebp - 0x30]
00ff7358  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff735b  c1e104                   shl ecx, 4
00ff735e  03480c                   add ecx, dword ptr [eax + 0xc]
00ff7361  ff158c124000             call dword ptr [0x40128c]
00ff7367  8d958cfeffff             lea edx, [ebp - 0x174]
00ff736d  8d859cfeffff             lea eax, [ebp - 0x164]
00ff7373  52                       push edx
00ff7374  50                       push eax
00ff7375  ff1550114000             call dword ptr [0x401150]
00ff737b  6685c0                   test ax, ax
00ff737e  0f85dcf8ffff             jne 0xff6c60
00ff7384  47                       inc edi
00ff7385  e95dfeffff               jmp 0xff71e7
00ff738a  8b8de4fbffff             mov ecx, dword ptr [ebp - 0x41c]
00ff7390  51                       push ecx
00ff7391  6894834500               push 0x458394
00ff7396  ff1544114000             call dword ptr [0x401144]
00ff739c  85c0                     test eax, eax
00ff739e  0f85b1060000             jne 0xff7a55
00ff73a4  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff73a9  85c0                     test eax, eax
00ff73ab  7515                     jne 0xff73c2
00ff73ad  68b4901801               push 0x11890b4
00ff73b2  687c044300               push 0x43047c
00ff73b7  ff1518124000             call dword ptr [0x401218]
00ff73bd  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff73c2  8b10                     mov edx, dword ptr [eax]
00ff73c4  50                       push eax
00ff73c5  ff9234030000             call dword ptr [edx + 0x334]
00ff73cb  50                       push eax
00ff73cc  8d851cfdffff             lea eax, [ebp - 0x2e4]
00ff73d2  50                       push eax
00ff73d3  ff15e4104000             call dword ptr [0x4010e4]
00ff73d9  8b08                     mov ecx, dword ptr [eax]
00ff73db  8d9518fdffff             lea edx, [ebp - 0x2e8]
00ff73e1  52                       push edx
00ff73e2  6a0b                     push 0xb
00ff73e4  50                       push eax
00ff73e5  8985f4fbffff             mov dword ptr [ebp - 0x40c], eax
00ff73eb  ff5140                   call dword ptr [ecx + 0x40]
00ff73ee  85c0                     test eax, eax
00ff73f0  dbe2                     fnclex 
00ff73f2  7d15                     jge 0xff7409
00ff73f4  8b8df4fbffff             mov ecx, dword ptr [ebp - 0x40c]
00ff73fa  6a40                     push 0x40
00ff73fc  6868214500               push 0x452168
00ff7401  51                       push ecx
00ff7402  50                       push eax
00ff7403  ff15a0104000             call dword ptr [0x4010a0]
00ff7409  8b8518fdffff             mov eax, dword ptr [ebp - 0x2e8]
00ff740f  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff7415  51                       push ecx
00ff7416  50                       push eax
00ff7417  8b10                     mov edx, dword ptr [eax]
00ff7419  8985ecfbffff             mov dword ptr [ebp - 0x414], eax
00ff741f  ff92a0000000             call dword ptr [edx + 0xa0]
00ff7425  85c0                     test eax, eax
00ff7427  dbe2                     fnclex 
00ff7429  7d18                     jge 0xff7443
00ff742b  8b95ecfbffff             mov edx, dword ptr [ebp - 0x414]
00ff7431  68a0000000               push 0xa0
00ff7436  68dc324500               push 0x4532dc
00ff743b  52                       push edx
00ff743c  50                       push eax
00ff743d  ff15a0104000             call dword ptr [0x4010a0]
00ff7443  8b8520fdffff             mov eax, dword ptr [ebp - 0x2e0]
00ff7449  50                       push eax
00ff744a  ff1514124000             call dword ptr [0x401214]
00ff7450  dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
00ff7456  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff745c  8d8dacfeffff             lea ecx, [ebp - 0x154]
00ff7462  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff746c  ffd6                     call esi
00ff746e  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff7474  ff15ec124000             call dword ptr [0x4012ec]
00ff747a  8d8d18fdffff             lea ecx, [ebp - 0x2e8]
00ff7480  8d951cfdffff             lea edx, [ebp - 0x2e4]
00ff7486  51                       push ecx
00ff7487  52                       push edx
00ff7488  53                       push ebx
00ff7489  ff1560104000             call dword ptr [0x401060]
00ff748f  a160771801               mov eax, dword ptr [0x1187760]
00ff7494  8b0d64771801             mov ecx, dword ptr [0x1187764]
00ff749a  83c40c                   add esp, 0xc
00ff749d  898560fcffff             mov dword ptr [ebp - 0x3a0], eax
00ff74a3  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff74a9  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff74af  68bc791801               push 0x11879bc
00ff74b4  52                       push edx
00ff74b5  50                       push eax
00ff74b6  898d64fcffff             mov dword ptr [ebp - 0x39c], ecx
00ff74bc  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff74c6  ff15c0114000             call dword ptr [0x4011c0]
00ff74cc  50                       push eax
00ff74cd  ff154c124000             call dword ptr [0x40124c]
00ff74d3  d9fa                     fsqrt 
00ff74d5  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff74db  8d4de0                   lea ecx, [ebp - 0x20]
00ff74de  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff74e8  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff74ee  ffd6                     call esi
00ff74f0  8b0d60771801             mov ecx, dword ptr [0x1187760]
00ff74f6  8b1564771801             mov edx, dword ptr [0x1187764]
00ff74fc  898d60fcffff             mov dword ptr [ebp - 0x3a0], ecx
00ff7502  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff7508  68cc791801               push 0x11879cc
00ff750d  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff7513  50                       push eax
00ff7514  51                       push ecx
00ff7515  899564fcffff             mov dword ptr [ebp - 0x39c], edx
00ff751b  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff7525  ff15c0114000             call dword ptr [0x4011c0]
00ff752b  50                       push eax
00ff752c  ff154c124000             call dword ptr [0x40124c]
00ff7532  d9fa                     fsqrt 
00ff7534  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff753a  8d4d90                   lea ecx, [ebp - 0x70]
00ff753d  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff7547  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff754d  ffd6                     call esi
00ff754f  8d5590                   lea edx, [ebp - 0x70]
00ff7552  8d45e0                   lea eax, [ebp - 0x20]
00ff7555  52                       push edx
00ff7556  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff755c  50                       push eax
00ff755d  51                       push ecx
00ff755e  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff7564  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff756a  899d50fcffff             mov dword ptr [ebp - 0x3b0], ebx
00ff7570  899d48fcffff             mov dword ptr [ebp - 0x3b8], ebx
00ff7576  ff1504104000             call dword ptr [0x401004]
00ff757c  50                       push eax
00ff757d  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff7583  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff7589  52                       push edx
00ff758a  50                       push eax
00ff758b  ff15d0104000             call dword ptr [0x4010d0]
00ff7591  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff7597  50                       push eax
00ff7598  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff759e  51                       push ecx
00ff759f  8d85e8fcffff             lea eax, [ebp - 0x318]
00ff75a5  52                       push edx
00ff75a6  50                       push eax
00ff75a7  ff15d0104000             call dword ptr [0x4010d0]
00ff75ad  50                       push eax
00ff75ae  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff75b4  51                       push ecx
00ff75b5  ff1570124000             call dword ptr [0x401270]
00ff75bb  50                       push eax
00ff75bc  ff154c124000             call dword ptr [0x40124c]
00ff75c2  d9fa                     fsqrt 
00ff75c4  8d9538fcffff             lea edx, [ebp - 0x3c8]
00ff75ca  8d8d7cfeffff             lea ecx, [ebp - 0x184]
00ff75d0  c78538fcffff05000000     mov dword ptr [ebp - 0x3c8], 5
00ff75da  833d0070180100           cmp dword ptr [0x1187000], 0
00ff75e1  7508                     jne 0xff75eb
00ff75e3  dc3550144000             fdiv qword ptr [0x401450]
00ff75e9  eb11                     jmp 0xff75fc
00ff75eb  ff3554144000             push dword ptr [0x401454]
00ff75f1  ff3550144000             push dword ptr [0x401450]
00ff75f7  e8a8fb41ff               call 0x4171a4
00ff75fc  dd9d40fcffff             fstp qword ptr [ebp - 0x3c0]
00ff7602  ffd6                     call esi
00ff7604  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff760a  ff1524104000             call dword ptr [0x401024]
00ff7610  8d95acfeffff             lea edx, [ebp - 0x154]
00ff7616  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff761c  52                       push edx
00ff761d  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff7623  50                       push eax
00ff7624  51                       push ecx
00ff7625  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff762b  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff7631  899d50fcffff             mov dword ptr [ebp - 0x3b0], ebx
00ff7637  899d48fcffff             mov dword ptr [ebp - 0x3b8], ebx
00ff763d  ff15d0104000             call dword ptr [0x4010d0]
00ff7643  50                       push eax
00ff7644  8d957cfeffff             lea edx, [ebp - 0x184]
00ff764a  8d8548fcffff             lea eax, [ebp - 0x3b8]
00ff7650  52                       push edx
00ff7651  8d8df8fcffff             lea ecx, [ebp - 0x308]
00ff7657  50                       push eax
00ff7658  51                       push ecx
00ff7659  ff15d0104000             call dword ptr [0x4010d0]
00ff765f  8d95e8fcffff             lea edx, [ebp - 0x318]
00ff7665  50                       push eax
00ff7666  52                       push edx
00ff7667  ff1504104000             call dword ptr [0x401004]
00ff766d  50                       push eax
00ff766e  ff154c124000             call dword ptr [0x40124c]
00ff7674  d9fa                     fsqrt 
00ff7676  8d9538fcffff             lea edx, [ebp - 0x3c8]
00ff767c  8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
00ff7682  c78538fcffff05000000     mov dword ptr [ebp - 0x3c8], 5
00ff768c  dd9d40fcffff             fstp qword ptr [ebp - 0x3c0]
00ff7692  ffd6                     call esi
00ff7694  8d4590                   lea eax, [ebp - 0x70]
00ff7697  8d4de0                   lea ecx, [ebp - 0x20]
00ff769a  50                       push eax
00ff769b  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff76a1  51                       push ecx
00ff76a2  52                       push edx
00ff76a3  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff76a9  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff76af  ff1504104000             call dword ptr [0x401004]
00ff76b5  50                       push eax
00ff76b6  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff76bc  8d8d7cfeffff             lea ecx, [ebp - 0x184]
00ff76c2  50                       push eax
00ff76c3  8d95f8fcffff             lea edx, [ebp - 0x308]
00ff76c9  51                       push ecx
00ff76ca  52                       push edx
00ff76cb  ff15a0114000             call dword ptr [0x4011a0]
00ff76d1  50                       push eax
00ff76d2  8d85e8fcffff             lea eax, [ebp - 0x318]
00ff76d8  50                       push eax
00ff76d9  ff15c0114000             call dword ptr [0x4011c0]
00ff76df  8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
00ff76e5  50                       push eax
00ff76e6  8d95d8fcffff             lea edx, [ebp - 0x328]
00ff76ec  51                       push ecx
00ff76ed  52                       push edx
00ff76ee  ff15a0114000             call dword ptr [0x4011a0]
00ff76f4  8bd0                     mov edx, eax
00ff76f6  8d8dd8fdffff             lea ecx, [ebp - 0x228]
00ff76fc  ffd6                     call esi
00ff76fe  8d859cfeffff             lea eax, [ebp - 0x164]
00ff7704  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff770a  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff7710  50                       push eax
00ff7711  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff7717  8d957cfeffff             lea edx, [ebp - 0x184]
00ff771d  51                       push ecx
00ff771e  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff7724  52                       push edx
00ff7725  50                       push eax
00ff7726  ff15a0114000             call dword ptr [0x4011a0]
00ff772c  8d8df8fcffff             lea ecx, [ebp - 0x308]
00ff7732  50                       push eax
00ff7733  51                       push ecx
00ff7734  ff15c0114000             call dword ptr [0x4011c0]
00ff773a  50                       push eax
00ff773b  8d954cfeffff             lea edx, [ebp - 0x1b4]
00ff7741  8d85e8fcffff             lea eax, [ebp - 0x318]
00ff7747  52                       push edx
00ff7748  50                       push eax
00ff7749  ff15a0114000             call dword ptr [0x4011a0]
00ff774f  8bd0                     mov edx, eax
00ff7751  8d8d84fdffff             lea ecx, [ebp - 0x27c]
00ff7757  ffd6                     call esi
00ff7759  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff775f  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff7765  51                       push ecx
00ff7766  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff776c  52                       push edx
00ff776d  50                       push eax
00ff776e  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff7774  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff777a  ff15c0114000             call dword ptr [0x4011c0]
00ff7780  8d8dd8fdffff             lea ecx, [ebp - 0x228]
00ff7786  50                       push eax
00ff7787  8d95f8fcffff             lea edx, [ebp - 0x308]
00ff778d  51                       push ecx
00ff778e  52                       push edx
00ff778f  ff1504104000             call dword ptr [0x401004]
00ff7795  8bd0                     mov edx, eax
00ff7797  8d8d64fdffff             lea ecx, [ebp - 0x29c]
00ff779d  ffd6                     call esi
00ff779f  8d45e0                   lea eax, [ebp - 0x20]
00ff77a2  8d4d90                   lea ecx, [ebp - 0x70]
00ff77a5  50                       push eax
00ff77a6  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff77ac  51                       push ecx
00ff77ad  52                       push edx
00ff77ae  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff77b4  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff77ba  ff1570124000             call dword ptr [0x401270]
00ff77c0  50                       push eax
00ff77c1  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff77c7  8d8df8fcffff             lea ecx, [ebp - 0x308]
00ff77cd  50                       push eax
00ff77ce  51                       push ecx
00ff77cf  ff15c0114000             call dword ptr [0x4011c0]
00ff77d5  50                       push eax
00ff77d6  8d9584fdffff             lea edx, [ebp - 0x27c]
00ff77dc  8d85e8fcffff             lea eax, [ebp - 0x318]
00ff77e2  52                       push edx
00ff77e3  50                       push eax
00ff77e4  ff1570124000             call dword ptr [0x401270]
00ff77ea  8bd0                     mov edx, eax
00ff77ec  8d8d44fdffff             lea ecx, [ebp - 0x2bc]
00ff77f2  ffd6                     call esi
00ff77f4  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff77fa  ff1524104000             call dword ptr [0x401024]
00ff7800  6a00                     push 0
00ff7802  57                       push edi
00ff7803  6a01                     push 1
00ff7805  6a0c                     push 0xc
00ff7807  6838861801               push 0x1188638
00ff780c  6a10                     push 0x10
00ff780e  6880080000               push 0x880
00ff7813  ff1570114000             call dword ptr [0x401170]
00ff7819  6a00                     push 0
00ff781b  57                       push edi
00ff781c  6a01                     push 1
00ff781e  6a0c                     push 0xc
00ff7820  683c861801               push 0x118863c
00ff7825  6a10                     push 0x10
00ff7827  6880080000               push 0x880
00ff782c  ff1570114000             call dword ptr [0x401170]
00ff7832  83c438                   add esp, 0x38
00ff7835  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff783b  8d95f8fdffff             lea edx, [ebp - 0x208]
00ff7841  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff7847  51                       push ecx
00ff7848  52                       push edx
00ff7849  50                       push eax
00ff784a  89bd60fcffff             mov dword ptr [ebp - 0x3a0], edi
00ff7850  c78558fcffff03000000     mov dword ptr [ebp - 0x3a8], 3
00ff785a  ff15a0114000             call dword ptr [0x4011a0]
00ff7860  8bd0                     mov edx, eax
00ff7862  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff7868  ffd6                     call esi
00ff786a  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff7870  8d959cfeffff             lea edx, [ebp - 0x164]
00ff7876  51                       push ecx
00ff7877  52                       push edx
00ff7878  ff1500104000             call dword ptr [0x401000]
00ff787e  6685c0                   test ax, ax
00ff7881  7412                     je 0xff7895
00ff7883  8d959cfeffff             lea edx, [ebp - 0x164]
00ff7889  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff788f  ff158c124000             call dword ptr [0x40128c]
00ff7895  8d85acfeffff             lea eax, [ebp - 0x154]
00ff789b  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff78a1  50                       push eax
00ff78a2  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff78a8  51                       push ecx
00ff78a9  52                       push edx
00ff78aa  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff78b0  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff78b6  899d50fcffff             mov dword ptr [ebp - 0x3b0], ebx
00ff78bc  899d48fcffff             mov dword ptr [ebp - 0x3b8], ebx
00ff78c2  ff15d0104000             call dword ptr [0x4010d0]
00ff78c8  50                       push eax
00ff78c9  8d858cfeffff             lea eax, [ebp - 0x174]
00ff78cf  8d8d64fdffff             lea ecx, [ebp - 0x29c]
00ff78d5  50                       push eax
00ff78d6  8d95f8fcffff             lea edx, [ebp - 0x308]
00ff78dc  51                       push ecx
00ff78dd  52                       push edx
00ff78de  ff1504104000             call dword ptr [0x401004]
00ff78e4  50                       push eax
00ff78e5  8d8548fcffff             lea eax, [ebp - 0x3b8]
00ff78eb  8d8de8fcffff             lea ecx, [ebp - 0x318]
00ff78f1  50                       push eax
00ff78f2  51                       push ecx
00ff78f3  ff15d0104000             call dword ptr [0x4010d0]
00ff78f9  8d95d8fcffff             lea edx, [ebp - 0x328]
00ff78ff  50                       push eax
00ff7900  52                       push edx
00ff7901  ff1504104000             call dword ptr [0x401004]
00ff7907  50                       push eax
00ff7908  ff154c124000             call dword ptr [0x40124c]
00ff790e  d9fa                     fsqrt 
00ff7910  8d8544fdffff             lea eax, [ebp - 0x2bc]
00ff7916  8d8d38fcffff             lea ecx, [ebp - 0x3c8]
00ff791c  50                       push eax
00ff791d  8d95c8fcffff             lea edx, [ebp - 0x338]
00ff7923  51                       push ecx
00ff7924  52                       push edx
00ff7925  c78538fcffff05000000     mov dword ptr [ebp - 0x3c8], 5
00ff792f  dd9d40fcffff             fstp qword ptr [ebp - 0x3c0]
00ff7935  ff1504104000             call dword ptr [0x401004]
00ff793b  8bd0                     mov edx, eax
00ff793d  8d4dd0                   lea ecx, [ebp - 0x30]
00ff7940  ffd6                     call esi
00ff7942  a160771801               mov eax, dword ptr [0x1187760]
00ff7947  8b0d64771801             mov ecx, dword ptr [0x1187764]
00ff794d  898550fcffff             mov dword ptr [ebp - 0x3b0], eax
00ff7953  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff7959  898d54fcffff             mov dword ptr [ebp - 0x3ac], ecx
00ff795f  8d45d0                   lea eax, [ebp - 0x30]
00ff7962  52                       push edx
00ff7963  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff7969  50                       push eax
00ff796a  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff7970  51                       push ecx
00ff7971  52                       push edx
00ff7972  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff797c  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff7982  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff7988  ff15d0104000             call dword ptr [0x4010d0]
00ff798e  50                       push eax
00ff798f  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff7995  50                       push eax
00ff7996  ff15a0114000             call dword ptr [0x4011a0]
00ff799c  8bd0                     mov edx, eax
00ff799e  8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
00ff79a4  ffd6                     call esi
00ff79a6  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff79ac  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff79b2  51                       push ecx
00ff79b3  52                       push edx
00ff79b4  c78560fcffff00000000     mov dword ptr [ebp - 0x3a0], 0
00ff79be  c78558fcffff02800000     mov dword ptr [ebp - 0x3a8], 0x8002
00ff79c8  ff1550114000             call dword ptr [0x401150]
00ff79ce  6685c0                   test ax, ax
00ff79d1  7405                     je 0xff79d8
00ff79d3  8d55e0                   lea edx, [ebp - 0x20]
00ff79d6  eb1c                     jmp 0xff79f4
00ff79d8  8d858cfeffff             lea eax, [ebp - 0x174]
00ff79de  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff79e4  50                       push eax
00ff79e5  51                       push ecx
00ff79e6  ff1550114000             call dword ptr [0x401150]
00ff79ec  6685c0                   test ax, ax
00ff79ef  740c                     je 0xff79fd
00ff79f1  8d5590                   lea edx, [ebp - 0x70]
00ff79f4  8d4dd0                   lea ecx, [ebp - 0x30]
00ff79f7  ff158c124000             call dword ptr [0x40128c]
00ff79fd  a138861801               mov eax, dword ptr [0x1188638]
00ff7a02  8bcf                     mov ecx, edi
00ff7a04  8d958cfeffff             lea edx, [ebp - 0x174]
00ff7a0a  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff7a0d  c1e104                   shl ecx, 4
00ff7a10  03480c                   add ecx, dword ptr [eax + 0xc]
00ff7a13  ff158c124000             call dword ptr [0x40128c]
00ff7a19  a13c861801               mov eax, dword ptr [0x118863c]
00ff7a1e  8bcf                     mov ecx, edi
00ff7a20  8d55d0                   lea edx, [ebp - 0x30]
00ff7a23  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff7a26  c1e104                   shl ecx, 4
00ff7a29  03480c                   add ecx, dword ptr [eax + 0xc]
00ff7a2c  ff158c124000             call dword ptr [0x40128c]
00ff7a32  8d958cfeffff             lea edx, [ebp - 0x174]
00ff7a38  8d859cfeffff             lea eax, [ebp - 0x164]
00ff7a3e  52                       push edx
00ff7a3f  50                       push eax
00ff7a40  ff1550114000             call dword ptr [0x401150]
00ff7a46  6685c0                   test ax, ax
00ff7a49  0f8511f2ffff             jne 0xff6c60
00ff7a4f  47                       inc edi
00ff7a50  e9abfdffff               jmp 0xff7800
00ff7a55  8b8de4fbffff             mov ecx, dword ptr [ebp - 0x41c]
00ff7a5b  51                       push ecx
00ff7a5c  68a0834500               push 0x4583a0
00ff7a61  ff1544114000             call dword ptr [0x401144]
00ff7a67  85c0                     test eax, eax
00ff7a69  0f8511080000             jne 0xff8280
00ff7a6f  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff7a74  85c0                     test eax, eax
00ff7a76  7515                     jne 0xff7a8d
00ff7a78  68b4901801               push 0x11890b4
00ff7a7d  687c044300               push 0x43047c
00ff7a82  ff1518124000             call dword ptr [0x401218]
00ff7a88  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff7a8d  8b10                     mov edx, dword ptr [eax]
00ff7a8f  50                       push eax
00ff7a90  ff9234030000             call dword ptr [edx + 0x334]
00ff7a96  50                       push eax
00ff7a97  8d851cfdffff             lea eax, [ebp - 0x2e4]
00ff7a9d  50                       push eax
00ff7a9e  ff15e4104000             call dword ptr [0x4010e4]
00ff7aa4  8b08                     mov ecx, dword ptr [eax]
00ff7aa6  8d9518fdffff             lea edx, [ebp - 0x2e8]
00ff7aac  52                       push edx
00ff7aad  6a07                     push 7
00ff7aaf  50                       push eax
00ff7ab0  8985f4fbffff             mov dword ptr [ebp - 0x40c], eax
00ff7ab6  ff5140                   call dword ptr [ecx + 0x40]
00ff7ab9  85c0                     test eax, eax
00ff7abb  dbe2                     fnclex 
00ff7abd  7d15                     jge 0xff7ad4
00ff7abf  8b8df4fbffff             mov ecx, dword ptr [ebp - 0x40c]
00ff7ac5  6a40                     push 0x40
00ff7ac7  6868214500               push 0x452168
00ff7acc  51                       push ecx
00ff7acd  50                       push eax
00ff7ace  ff15a0104000             call dword ptr [0x4010a0]
00ff7ad4  8b8518fdffff             mov eax, dword ptr [ebp - 0x2e8]
00ff7ada  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff7ae0  51                       push ecx
00ff7ae1  50                       push eax
00ff7ae2  8b10                     mov edx, dword ptr [eax]
00ff7ae4  8985ecfbffff             mov dword ptr [ebp - 0x414], eax
00ff7aea  ff92a0000000             call dword ptr [edx + 0xa0]
00ff7af0  85c0                     test eax, eax
00ff7af2  dbe2                     fnclex 
00ff7af4  7d18                     jge 0xff7b0e
00ff7af6  8b95ecfbffff             mov edx, dword ptr [ebp - 0x414]
00ff7afc  68a0000000               push 0xa0
00ff7b01  68dc324500               push 0x4532dc
00ff7b06  52                       push edx
00ff7b07  50                       push eax
00ff7b08  ff15a0104000             call dword ptr [0x4010a0]
00ff7b0e  8b8520fdffff             mov eax, dword ptr [ebp - 0x2e0]
00ff7b14  50                       push eax
00ff7b15  ff1514124000             call dword ptr [0x401214]
00ff7b1b  dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
00ff7b21  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff7b27  8d8decfeffff             lea ecx, [ebp - 0x114]
00ff7b2d  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff7b37  ffd6                     call esi
00ff7b39  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff7b3f  ff15ec124000             call dword ptr [0x4012ec]
00ff7b45  8d8d18fdffff             lea ecx, [ebp - 0x2e8]
00ff7b4b  8d951cfdffff             lea edx, [ebp - 0x2e4]
00ff7b51  51                       push ecx
00ff7b52  52                       push edx
00ff7b53  53                       push ebx
00ff7b54  ff1560104000             call dword ptr [0x401060]
00ff7b5a  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff7b5f  83c40c                   add esp, 0xc
00ff7b62  85c0                     test eax, eax
00ff7b64  7515                     jne 0xff7b7b
00ff7b66  68b4901801               push 0x11890b4
00ff7b6b  687c044300               push 0x43047c
00ff7b70  ff1518124000             call dword ptr [0x401218]
00ff7b76  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff7b7b  8b08                     mov ecx, dword ptr [eax]
00ff7b7d  50                       push eax
00ff7b7e  ff9134030000             call dword ptr [ecx + 0x334]
00ff7b84  8d951cfdffff             lea edx, [ebp - 0x2e4]
00ff7b8a  50                       push eax
00ff7b8b  52                       push edx
00ff7b8c  ff15e4104000             call dword ptr [0x4010e4]
00ff7b92  8b08                     mov ecx, dword ptr [eax]
00ff7b94  8d9518fdffff             lea edx, [ebp - 0x2e8]
00ff7b9a  52                       push edx
00ff7b9b  6a0b                     push 0xb
00ff7b9d  50                       push eax
00ff7b9e  8985f4fbffff             mov dword ptr [ebp - 0x40c], eax
00ff7ba4  ff5140                   call dword ptr [ecx + 0x40]
00ff7ba7  85c0                     test eax, eax
00ff7ba9  dbe2                     fnclex 
00ff7bab  7d15                     jge 0xff7bc2
00ff7bad  8b8df4fbffff             mov ecx, dword ptr [ebp - 0x40c]
00ff7bb3  6a40                     push 0x40
00ff7bb5  6868214500               push 0x452168
00ff7bba  51                       push ecx
00ff7bbb  50                       push eax
00ff7bbc  ff15a0104000             call dword ptr [0x4010a0]
00ff7bc2  8b8518fdffff             mov eax, dword ptr [ebp - 0x2e8]
00ff7bc8  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff7bce  51                       push ecx
00ff7bcf  50                       push eax
00ff7bd0  8b10                     mov edx, dword ptr [eax]
00ff7bd2  8985ecfbffff             mov dword ptr [ebp - 0x414], eax
00ff7bd8  ff92a0000000             call dword ptr [edx + 0xa0]
00ff7bde  85c0                     test eax, eax
00ff7be0  dbe2                     fnclex 
00ff7be2  7d18                     jge 0xff7bfc
00ff7be4  8b95ecfbffff             mov edx, dword ptr [ebp - 0x414]
00ff7bea  68a0000000               push 0xa0
00ff7bef  68dc324500               push 0x4532dc
00ff7bf4  52                       push edx
00ff7bf5  50                       push eax
00ff7bf6  ff15a0104000             call dword ptr [0x4010a0]
00ff7bfc  8b8520fdffff             mov eax, dword ptr [ebp - 0x2e0]
00ff7c02  50                       push eax
00ff7c03  ff1514124000             call dword ptr [0x401214]
00ff7c09  dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
00ff7c0f  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff7c15  8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
00ff7c1b  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff7c25  ffd6                     call esi
00ff7c27  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff7c2d  ff15ec124000             call dword ptr [0x4012ec]
00ff7c33  8d8d18fdffff             lea ecx, [ebp - 0x2e8]
00ff7c39  8d951cfdffff             lea edx, [ebp - 0x2e4]
00ff7c3f  51                       push ecx
00ff7c40  52                       push edx
00ff7c41  53                       push ebx
00ff7c42  ff1560104000             call dword ptr [0x401060]
00ff7c48  dd0560771801             fld qword ptr [0x1187760]
00ff7c4e  dc0da8154000             fmul qword ptr [0x4015a8]
00ff7c54  83c40c                   add esp, 0xc
00ff7c57  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff7c5d  8d8decfeffff             lea ecx, [ebp - 0x114]
00ff7c63  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff7c69  50                       push eax
00ff7c6a  51                       push ecx
00ff7c6b  dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
00ff7c71  52                       push edx
00ff7c72  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff7c7c  ff15a0114000             call dword ptr [0x4011a0]
00ff7c82  50                       push eax
00ff7c83  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff7c89  6824701801               push 0x1187024
00ff7c8e  50                       push eax
00ff7c8f  ff15c0114000             call dword ptr [0x4011c0]
00ff7c95  8bd0                     mov edx, eax
00ff7c97  b9a8741801               mov ecx, 0x11874a8
00ff7c9c  ffd6                     call esi
00ff7c9e  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff7ca4  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff7caa  51                       push ecx
00ff7cab  68a8741801               push 0x11874a8
00ff7cb0  52                       push edx
00ff7cb1  c78560fcffff04000000     mov dword ptr [ebp - 0x3a0], 4
00ff7cbb  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff7cc1  ff15c0114000             call dword ptr [0x4011c0]
00ff7cc7  50                       push eax
00ff7cc8  8d855cfeffff             lea eax, [ebp - 0x1a4]
00ff7cce  8d8df8fcffff             lea ecx, [ebp - 0x308]
00ff7cd4  50                       push eax
00ff7cd5  51                       push ecx
00ff7cd6  ff15a0114000             call dword ptr [0x4011a0]
00ff7cdc  8bd0                     mov edx, eax
00ff7cde  8d8d24fdffff             lea ecx, [ebp - 0x2dc]
00ff7ce4  ffd6                     call esi
00ff7ce6  8b1560771801             mov edx, dword ptr [0x1187760]
00ff7cec  a164771801               mov eax, dword ptr [0x1187764]
00ff7cf1  899560fcffff             mov dword ptr [ebp - 0x3a0], edx
00ff7cf7  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff7cfd  68bc791801               push 0x11879bc
00ff7d02  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff7d08  51                       push ecx
00ff7d09  52                       push edx
00ff7d0a  898564fcffff             mov dword ptr [ebp - 0x39c], eax
00ff7d10  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff7d1a  ff15c0114000             call dword ptr [0x4011c0]
00ff7d20  50                       push eax
00ff7d21  ff154c124000             call dword ptr [0x40124c]
00ff7d27  d9fa                     fsqrt 
00ff7d29  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff7d2f  8d4de0                   lea ecx, [ebp - 0x20]
00ff7d32  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff7d3c  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff7d42  ffd6                     call esi
00ff7d44  8d8524fdffff             lea eax, [ebp - 0x2dc]
00ff7d4a  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff7d50  50                       push eax
00ff7d51  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff7d57  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff7d5d  899d50fcffff             mov dword ptr [ebp - 0x3b0], ebx
00ff7d63  899d48fcffff             mov dword ptr [ebp - 0x3b8], ebx
00ff7d69  51                       push ecx
00ff7d6a  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff7d70  52                       push edx
00ff7d71  ff15d0104000             call dword ptr [0x4010d0]
00ff7d77  50                       push eax
00ff7d78  8d45e0                   lea eax, [ebp - 0x20]
00ff7d7b  8d8d48fcffff             lea ecx, [ebp - 0x3b8]
00ff7d81  50                       push eax
00ff7d82  8d95f8fcffff             lea edx, [ebp - 0x308]
00ff7d88  51                       push ecx
00ff7d89  52                       push edx
00ff7d8a  ff15d0104000             call dword ptr [0x4010d0]
00ff7d90  50                       push eax
00ff7d91  8d85e8fcffff             lea eax, [ebp - 0x318]
00ff7d97  50                       push eax
00ff7d98  ff1504104000             call dword ptr [0x401004]
00ff7d9e  50                       push eax
00ff7d9f  ff154c124000             call dword ptr [0x40124c]
00ff7da5  d9fa                     fsqrt 
00ff7da7  8d8d24fdffff             lea ecx, [ebp - 0x2dc]
00ff7dad  8d9538fcffff             lea edx, [ebp - 0x3c8]
00ff7db3  51                       push ecx
00ff7db4  8d85d8fcffff             lea eax, [ebp - 0x328]
00ff7dba  52                       push edx
00ff7dbb  50                       push eax
00ff7dbc  c78538fcffff05000000     mov dword ptr [ebp - 0x3c8], 5
00ff7dc6  dd9d40fcffff             fstp qword ptr [ebp - 0x3c0]
00ff7dcc  ff1504104000             call dword ptr [0x401004]
00ff7dd2  8bd0                     mov edx, eax
00ff7dd4  8d8da4fdffff             lea ecx, [ebp - 0x25c]
00ff7dda  ffd6                     call esi
00ff7ddc  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff7de2  8d95a4fdffff             lea edx, [ebp - 0x25c]
00ff7de8  51                       push ecx
00ff7de9  52                       push edx
00ff7dea  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff7df0  68a8741801               push 0x11874a8
00ff7df5  50                       push eax
00ff7df6  c78560fcffff01000000     mov dword ptr [ebp - 0x3a0], 1
00ff7e00  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff7e06  ff15a0114000             call dword ptr [0x4011a0]
00ff7e0c  8d8df8fcffff             lea ecx, [ebp - 0x308]
00ff7e12  50                       push eax
00ff7e13  51                       push ecx
00ff7e14  ff15c0114000             call dword ptr [0x4011c0]
00ff7e1a  50                       push eax
00ff7e1b  ff154c124000             call dword ptr [0x40124c]
00ff7e21  d9ed                     fldln2 
00ff7e23  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff7e29  8d85e8fcffff             lea eax, [ebp - 0x318]
00ff7e2f  52                       push edx
00ff7e30  68a8741801               push 0x11874a8
00ff7e35  d9c9                     fxch st(1)
00ff7e37  d9f1                     fyl2x 
00ff7e39  50                       push eax
00ff7e3a  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff7e44  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff7e4a  ff15c0114000             call dword ptr [0x4011c0]
00ff7e50  8bd0                     mov edx, eax
00ff7e52  8d8dbcfeffff             lea ecx, [ebp - 0x144]
00ff7e58  ffd6                     call esi
00ff7e5a  6a00                     push 0
00ff7e5c  57                       push edi
00ff7e5d  6a01                     push 1
00ff7e5f  6a0c                     push 0xc
00ff7e61  6838861801               push 0x1188638
00ff7e66  6a10                     push 0x10
00ff7e68  6880080000               push 0x880
00ff7e6d  ff1570114000             call dword ptr [0x401170]
00ff7e73  6a00                     push 0
00ff7e75  57                       push edi
00ff7e76  6a01                     push 1
00ff7e78  6a0c                     push 0xc
00ff7e7a  683c861801               push 0x118863c
00ff7e7f  6a10                     push 0x10
00ff7e81  6880080000               push 0x880
00ff7e86  ff1570114000             call dword ptr [0x401170]
00ff7e8c  83c438                   add esp, 0x38
00ff7e8f  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff7e95  8d95f8fdffff             lea edx, [ebp - 0x208]
00ff7e9b  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff7ea1  51                       push ecx
00ff7ea2  52                       push edx
00ff7ea3  50                       push eax
00ff7ea4  89bd60fcffff             mov dword ptr [ebp - 0x3a0], edi
00ff7eaa  c78558fcffff03000000     mov dword ptr [ebp - 0x3a8], 3
00ff7eb4  ff15a0114000             call dword ptr [0x4011a0]
00ff7eba  8bd0                     mov edx, eax
00ff7ebc  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff7ec2  ffd6                     call esi
00ff7ec4  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff7eca  8d959cfeffff             lea edx, [ebp - 0x164]
00ff7ed0  51                       push ecx
00ff7ed1  52                       push edx
00ff7ed2  ff1500104000             call dword ptr [0x401000]
00ff7ed8  6685c0                   test ax, ax
00ff7edb  7412                     je 0xff7eef
00ff7edd  8d959cfeffff             lea edx, [ebp - 0x164]
00ff7ee3  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff7ee9  ff158c124000             call dword ptr [0x40128c]
00ff7eef  8d958cfeffff             lea edx, [ebp - 0x174]
00ff7ef5  8d8d20ffffff             lea ecx, [ebp - 0xe0]
00ff7efb  ff158c124000             call dword ptr [0x40128c]
00ff7f01  8d95bcfeffff             lea edx, [ebp - 0x144]
00ff7f07  8d8dfcfeffff             lea ecx, [ebp - 0x104]
00ff7f0d  ff158c124000             call dword ptr [0x40128c]
00ff7f13  8d8520ffffff             lea eax, [ebp - 0xe0]
00ff7f19  8d8dfcfeffff             lea ecx, [ebp - 0x104]
00ff7f1f  50                       push eax
00ff7f20  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff7f26  51                       push ecx
00ff7f27  52                       push edx
00ff7f28  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff7f2e  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff7f34  ff1570124000             call dword ptr [0x401270]
00ff7f3a  50                       push eax
00ff7f3b  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff7f41  8d8df8fcffff             lea ecx, [ebp - 0x308]
00ff7f47  50                       push eax
00ff7f48  51                       push ecx
00ff7f49  ff15c0114000             call dword ptr [0x4011c0]
00ff7f4f  8bd0                     mov edx, eax
00ff7f51  8d8d6cfeffff             lea ecx, [ebp - 0x194]
00ff7f57  ffd6                     call esi
00ff7f59  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff7f5f  ff1524104000             call dword ptr [0x401024]
00ff7f65  8d956cfeffff             lea edx, [ebp - 0x194]
00ff7f6b  68a8741801               push 0x11874a8
00ff7f70  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff7f76  52                       push edx
00ff7f77  50                       push eax
00ff7f78  ff15a0114000             call dword ptr [0x4011a0]
00ff7f7e  50                       push eax
00ff7f7f  ff154c124000             call dword ptr [0x40124c]
00ff7f85  d9ea                     fldl2e 
00ff7f87  8d8da4fdffff             lea ecx, [ebp - 0x25c]
00ff7f8d  8d956cfeffff             lea edx, [ebp - 0x194]
00ff7f93  51                       push ecx
00ff7f94  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff7f9a  52                       push edx
00ff7f9b  50                       push eax
00ff7f9c  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff7fa6  dec9                     fmulp st(1)
00ff7fa8  d9c0                     fld st(0)
00ff7faa  d9fc                     frndint 
00ff7fac  d9c9                     fxch st(1)
00ff7fae  d8e1                     fsub st(1)
00ff7fb0  d9f0                     f2xm1 
00ff7fb2  d9e8                     fld1 
00ff7fb4  dec1                     faddp st(1)
00ff7fb6  d9fd                     fscale 
00ff7fb8  ddd9                     fstp st(1)
00ff7fba  dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
00ff7fc0  ff1570124000             call dword ptr [0x401270]
00ff7fc6  8d8da4fdffff             lea ecx, [ebp - 0x25c]
00ff7fcc  50                       push eax
00ff7fcd  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff7fd3  51                       push ecx
00ff7fd4  8d85e8fcffff             lea eax, [ebp - 0x318]
00ff7fda  52                       push edx
00ff7fdb  50                       push eax
00ff7fdc  ff15a0114000             call dword ptr [0x4011a0]
00ff7fe2  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff7fe8  50                       push eax
00ff7fe9  51                       push ecx
00ff7fea  ff1504104000             call dword ptr [0x401004]
00ff7ff0  50                       push eax
00ff7ff1  8d958cfeffff             lea edx, [ebp - 0x174]
00ff7ff7  8d85c8fcffff             lea eax, [ebp - 0x338]
00ff7ffd  52                       push edx
00ff7ffe  50                       push eax
00ff7fff  ff1504104000             call dword ptr [0x401004]
00ff8005  8bd0                     mov edx, eax
00ff8007  8d8d74fdffff             lea ecx, [ebp - 0x28c]
00ff800d  ffd6                     call esi
00ff800f  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff8015  ff1524104000             call dword ptr [0x401024]
00ff801b  8d8d74fdffff             lea ecx, [ebp - 0x28c]
00ff8021  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff8027  51                       push ecx
00ff8028  52                       push edx
00ff8029  c78560fcffff00000000     mov dword ptr [ebp - 0x3a0], 0
00ff8033  c78558fcffff02800000     mov dword ptr [ebp - 0x3a8], 0x8002
00ff803d  ff150c114000             call dword ptr [0x40110c]
00ff8043  6685c0                   test ax, ax
00ff8046  8d956cfeffff             lea edx, [ebp - 0x194]
00ff804c  8d8d20ffffff             lea ecx, [ebp - 0xe0]
00ff8052  7506                     jne 0xff805a
00ff8054  8d8dfcfeffff             lea ecx, [ebp - 0x104]
00ff805a  ff158c124000             call dword ptr [0x40128c]
00ff8060  68000018c0               push 0xc0180000
00ff8065  6a00                     push 0
00ff8067  6800002440               push 0x40240000
00ff806c  6a00                     push 0
00ff806e  ff1548124000             call dword ptr [0x401248]
00ff8074  dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
00ff807a  8d8574fdffff             lea eax, [ebp - 0x28c]
00ff8080  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff8086  50                       push eax
00ff8087  51                       push ecx
00ff8088  c78558fcffff05800000     mov dword ptr [ebp - 0x3a8], 0x8005
00ff8092  ff153c114000             call dword ptr [0x40113c]
00ff8098  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff809e  50                       push eax
00ff809f  52                       push edx
00ff80a0  ff150c114000             call dword ptr [0x40110c]
00ff80a6  6685c0                   test ax, ax
00ff80a9  0f8464feffff             je 0xff7f13
00ff80af  8d856cfeffff             lea eax, [ebp - 0x194]
00ff80b5  68a8741801               push 0x11874a8
00ff80ba  8d8de8fcffff             lea ecx, [ebp - 0x318]
00ff80c0  50                       push eax
00ff80c1  51                       push ecx
00ff80c2  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff80c8  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff80ce  ff15a0114000             call dword ptr [0x4011a0]
00ff80d4  50                       push eax
00ff80d5  ff154c124000             call dword ptr [0x40124c]
00ff80db  d9ea                     fldl2e 
00ff80dd  8d9528fcffff             lea edx, [ebp - 0x3d8]
00ff80e3  8d85b8fcffff             lea eax, [ebp - 0x348]
00ff80e9  52                       push edx
00ff80ea  68a8741801               push 0x11874a8
00ff80ef  50                       push eax
00ff80f0  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff80fa  899d40fcffff             mov dword ptr [ebp - 0x3c0], ebx
00ff8100  899d38fcffff             mov dword ptr [ebp - 0x3c8], ebx
00ff8106  dec9                     fmulp st(1)
00ff8108  899d30fcffff             mov dword ptr [ebp - 0x3d0], ebx
00ff810e  899d28fcffff             mov dword ptr [ebp - 0x3d8], ebx
00ff8114  d9c0                     fld st(0)
00ff8116  d9fc                     frndint 
00ff8118  d9c9                     fxch st(1)
00ff811a  d8e1                     fsub st(1)
00ff811c  d9f0                     f2xm1 
00ff811e  d9e8                     fld1 
00ff8120  dec1                     faddp st(1)
00ff8122  d9fd                     fscale 
00ff8124  ddd9                     fstp st(1)
00ff8126  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff812c  ff15a0114000             call dword ptr [0x4011a0]
00ff8132  8d8d6cfeffff             lea ecx, [ebp - 0x194]
00ff8138  50                       push eax
00ff8139  8d95a8fcffff             lea edx, [ebp - 0x358]
00ff813f  51                       push ecx
00ff8140  52                       push edx
00ff8141  ff15a0114000             call dword ptr [0x4011a0]
00ff8147  50                       push eax
00ff8148  ff154c124000             call dword ptr [0x40124c]
00ff814e  d9ea                     fldl2e 
00ff8150  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff8156  8d8d24fdffff             lea ecx, [ebp - 0x2dc]
00ff815c  50                       push eax
00ff815d  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff8163  51                       push ecx
00ff8164  52                       push edx
00ff8165  c78518fcffff05000000     mov dword ptr [ebp - 0x3e8], 5
00ff816f  dec9                     fmulp st(1)
00ff8171  d9c0                     fld st(0)
00ff8173  d9fc                     frndint 
00ff8175  d9c9                     fxch st(1)
00ff8177  d8e1                     fsub st(1)
00ff8179  d9f0                     f2xm1 
00ff817b  d9e8                     fld1 
00ff817d  dec1                     faddp st(1)
00ff817f  d9fd                     fscale 
00ff8181  ddd9                     fstp st(1)
00ff8183  dd9d20fcffff             fstp qword ptr [ebp - 0x3e0]
00ff8189  ff15a0114000             call dword ptr [0x4011a0]
00ff818f  50                       push eax
00ff8190  8d85a4fdffff             lea eax, [ebp - 0x25c]
00ff8196  8d8df8fcffff             lea ecx, [ebp - 0x308]
00ff819c  50                       push eax
00ff819d  51                       push ecx
00ff819e  ff15a0114000             call dword ptr [0x4011a0]
00ff81a4  50                       push eax
00ff81a5  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff81ab  8d85d8fcffff             lea eax, [ebp - 0x328]
00ff81b1  52                       push edx
00ff81b2  50                       push eax
00ff81b3  ff15a0114000             call dword ptr [0x4011a0]
00ff81b9  8d8da4fdffff             lea ecx, [ebp - 0x25c]
00ff81bf  50                       push eax
00ff81c0  8d9538fcffff             lea edx, [ebp - 0x3c8]
00ff81c6  51                       push ecx
00ff81c7  8d85c8fcffff             lea eax, [ebp - 0x338]
00ff81cd  52                       push edx
00ff81ce  50                       push eax
00ff81cf  ff15d0104000             call dword ptr [0x4010d0]
00ff81d5  8d8d18fcffff             lea ecx, [ebp - 0x3e8]
00ff81db  50                       push eax
00ff81dc  8d9598fcffff             lea edx, [ebp - 0x368]
00ff81e2  51                       push ecx
00ff81e3  52                       push edx
00ff81e4  ff15a0114000             call dword ptr [0x4011a0]
00ff81ea  50                       push eax
00ff81eb  8d8588fcffff             lea eax, [ebp - 0x378]
00ff81f1  50                       push eax
00ff81f2  ff1504104000             call dword ptr [0x401004]
00ff81f8  50                       push eax
00ff81f9  ff154c124000             call dword ptr [0x40124c]
00ff81ff  d9fa                     fsqrt 
00ff8201  8d9508fcffff             lea edx, [ebp - 0x3f8]
00ff8207  8d4d90                   lea ecx, [ebp - 0x70]
00ff820a  c78508fcffff05000000     mov dword ptr [ebp - 0x3f8], 5
00ff8214  dd9d10fcffff             fstp qword ptr [ebp - 0x3f0]
00ff821a  ffd6                     call esi
00ff821c  8d5590                   lea edx, [ebp - 0x70]
00ff821f  8d4dd0                   lea ecx, [ebp - 0x30]
00ff8222  ff158c124000             call dword ptr [0x40128c]
00ff8228  a138861801               mov eax, dword ptr [0x1188638]
00ff822d  8bcf                     mov ecx, edi
00ff822f  8d958cfeffff             lea edx, [ebp - 0x174]
00ff8235  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff8238  c1e104                   shl ecx, 4
00ff823b  03480c                   add ecx, dword ptr [eax + 0xc]
00ff823e  ff158c124000             call dword ptr [0x40128c]
00ff8244  a13c861801               mov eax, dword ptr [0x118863c]
00ff8249  8bcf                     mov ecx, edi
00ff824b  8d55d0                   lea edx, [ebp - 0x30]
00ff824e  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff8251  c1e104                   shl ecx, 4
00ff8254  03480c                   add ecx, dword ptr [eax + 0xc]
00ff8257  ff158c124000             call dword ptr [0x40128c]
00ff825d  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff8263  8d959cfeffff             lea edx, [ebp - 0x164]
00ff8269  51                       push ecx
00ff826a  52                       push edx
00ff826b  ff1550114000             call dword ptr [0x401150]
00ff8271  6685c0                   test ax, ax
00ff8274  0f85e6e9ffff             jne 0xff6c60
00ff827a  47                       inc edi
00ff827b  e9dafbffff               jmp 0xff7e5a
00ff8280  8b85e4fbffff             mov eax, dword ptr [ebp - 0x41c]
00ff8286  50                       push eax
00ff8287  68ac834500               push 0x4583ac
00ff828c  ff1544114000             call dword ptr [0x401144]
00ff8292  85c0                     test eax, eax
00ff8294  0f85c6e9ffff             jne 0xff6c60
00ff829a  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff829f  85c0                     test eax, eax
00ff82a1  7515                     jne 0xff82b8
00ff82a3  68b4901801               push 0x11890b4
00ff82a8  687c044300               push 0x43047c
00ff82ad  ff1518124000             call dword ptr [0x401218]
00ff82b3  a1b4901801               mov eax, dword ptr [0x11890b4]
00ff82b8  8b08                     mov ecx, dword ptr [eax]
00ff82ba  50                       push eax
00ff82bb  ff9134030000             call dword ptr [ecx + 0x334]
00ff82c1  8d951cfdffff             lea edx, [ebp - 0x2e4]
00ff82c7  50                       push eax
00ff82c8  52                       push edx
00ff82c9  ff15e4104000             call dword ptr [0x4010e4]
00ff82cf  8b08                     mov ecx, dword ptr [eax]
00ff82d1  8d9518fdffff             lea edx, [ebp - 0x2e8]
00ff82d7  52                       push edx
00ff82d8  6a07                     push 7
00ff82da  50                       push eax
00ff82db  8985f4fbffff             mov dword ptr [ebp - 0x40c], eax
00ff82e1  ff5140                   call dword ptr [ecx + 0x40]
00ff82e4  85c0                     test eax, eax
00ff82e6  dbe2                     fnclex 
00ff82e8  7d15                     jge 0xff82ff
00ff82ea  8b8df4fbffff             mov ecx, dword ptr [ebp - 0x40c]
00ff82f0  6a40                     push 0x40
00ff82f2  6868214500               push 0x452168
00ff82f7  51                       push ecx
00ff82f8  50                       push eax
00ff82f9  ff15a0104000             call dword ptr [0x4010a0]
00ff82ff  8b8518fdffff             mov eax, dword ptr [ebp - 0x2e8]
00ff8305  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff830b  51                       push ecx
00ff830c  50                       push eax
00ff830d  8b10                     mov edx, dword ptr [eax]
00ff830f  8985ecfbffff             mov dword ptr [ebp - 0x414], eax
00ff8315  ff92a0000000             call dword ptr [edx + 0xa0]
00ff831b  85c0                     test eax, eax
00ff831d  dbe2                     fnclex 
00ff831f  7d18                     jge 0xff8339
00ff8321  8b95ecfbffff             mov edx, dword ptr [ebp - 0x414]
00ff8327  68a0000000               push 0xa0
00ff832c  68dc324500               push 0x4532dc
00ff8331  52                       push edx
00ff8332  50                       push eax
00ff8333  ff15a0104000             call dword ptr [0x4010a0]
00ff8339  8b8520fdffff             mov eax, dword ptr [ebp - 0x2e0]
00ff833f  50                       push eax
00ff8340  ff1514124000             call dword ptr [0x401214]
00ff8346  dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
00ff834c  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff8352  8d8decfeffff             lea ecx, [ebp - 0x114]
00ff8358  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff8362  ffd6                     call esi
00ff8364  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff836a  ff15ec124000             call dword ptr [0x4012ec]
00ff8370  8d8d18fdffff             lea ecx, [ebp - 0x2e8]
00ff8376  8d951cfdffff             lea edx, [ebp - 0x2e4]
00ff837c  51                       push ecx
00ff837d  52                       push edx
00ff837e  53                       push ebx
00ff837f  ff1560104000             call dword ptr [0x401060]
00ff8385  a160771801               mov eax, dword ptr [0x1187760]
00ff838a  8b0d64771801             mov ecx, dword ptr [0x1187764]
00ff8390  83c40c                   add esp, 0xc
00ff8393  898560fcffff             mov dword ptr [ebp - 0x3a0], eax
00ff8399  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff839f  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff83a5  68bc791801               push 0x11879bc
00ff83aa  52                       push edx
00ff83ab  50                       push eax
00ff83ac  898d64fcffff             mov dword ptr [ebp - 0x39c], ecx
00ff83b2  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff83bc  ff15c0114000             call dword ptr [0x4011c0]
00ff83c2  50                       push eax
00ff83c3  ff154c124000             call dword ptr [0x40124c]
00ff83c9  d9fa                     fsqrt 
00ff83cb  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff83d1  8d4de0                   lea ecx, [ebp - 0x20]
00ff83d4  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff83de  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff83e4  ffd6                     call esi
00ff83e6  dd0560771801             fld qword ptr [0x1187760]
00ff83ec  dcc0                     fadd st(0), st(0)
00ff83ee  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff83f4  6824701801               push 0x1187024
00ff83f9  8d95ecfeffff             lea edx, [ebp - 0x114]
00ff83ff  51                       push ecx
00ff8400  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff8406  52                       push edx
00ff8407  dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
00ff840d  50                       push eax
00ff840e  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff8418  ff15a0114000             call dword ptr [0x4011a0]
00ff841e  8d8df8fcffff             lea ecx, [ebp - 0x308]
00ff8424  50                       push eax
00ff8425  51                       push ecx
00ff8426  ff15c0114000             call dword ptr [0x4011c0]
00ff842c  8bd0                     mov edx, eax
00ff842e  8d8d0cfeffff             lea ecx, [ebp - 0x1f4]
00ff8434  ffd6                     call esi
00ff8436  8b1560771801             mov edx, dword ptr [0x1187760]
00ff843c  a164771801               mov eax, dword ptr [0x1187764]
00ff8441  899550fcffff             mov dword ptr [ebp - 0x3b0], edx
00ff8447  8d8d48fcffff             lea ecx, [ebp - 0x3b8]
00ff844d  898554fcffff             mov dword ptr [ebp - 0x3ac], eax
00ff8453  8d950cfeffff             lea edx, [ebp - 0x1f4]
00ff8459  51                       push ecx
00ff845a  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff8460  52                       push edx
00ff8461  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff8467  50                       push eax
00ff8468  51                       push ecx
00ff8469  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff8473  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff8479  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff847f  ff15d0104000             call dword ptr [0x4010d0]
00ff8485  8d95f8fcffff             lea edx, [ebp - 0x308]
00ff848b  50                       push eax
00ff848c  52                       push edx
00ff848d  ff15a0114000             call dword ptr [0x4011a0]
00ff8493  8bd0                     mov edx, eax
00ff8495  8d4da0                   lea ecx, [ebp - 0x60]
00ff8498  ffd6                     call esi
00ff849a  c78540fcffffbc224500     mov dword ptr [ebp - 0x3c0], 0x4522bc
00ff84a4  c78538fcffff08000000     mov dword ptr [ebp - 0x3c8], 8
00ff84ae  8d9538fcffff             lea edx, [ebp - 0x3c8]
00ff84b4  8d8dc8fcffff             lea ecx, [ebp - 0x338]
00ff84ba  ff1578124000             call dword ptr [0x401278]
00ff84c0  b864000000               mov eax, 0x64
00ff84c5  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff84cb  898560fcffff             mov dword ptr [ebp - 0x3a0], eax
00ff84d1  898550fcffff             mov dword ptr [ebp - 0x3b0], eax
00ff84d7  8d45a0                   lea eax, [ebp - 0x60]
00ff84da  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff84e0  50                       push eax
00ff84e1  51                       push ecx
00ff84e2  52                       push edx
00ff84e3  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff84e9  899d48fcffff             mov dword ptr [ebp - 0x3b8], ebx
00ff84ef  ff15a0114000             call dword ptr [0x4011a0]
00ff84f5  50                       push eax
00ff84f6  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff84fc  50                       push eax
00ff84fd  ff1520124000             call dword ptr [0x401220]
00ff8503  8d8d48fcffff             lea ecx, [ebp - 0x3b8]
00ff8509  50                       push eax
00ff850a  8d95e8fcffff             lea edx, [ebp - 0x318]
00ff8510  51                       push ecx
00ff8511  52                       push edx
00ff8512  ff15c0114000             call dword ptr [0x4011c0]
00ff8518  8bd0                     mov edx, eax
00ff851a  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff8520  ffd6                     call esi
00ff8522  6a01                     push 1
00ff8524  8d85c8fcffff             lea eax, [ebp - 0x338]
00ff852a  6a01                     push 1
00ff852c  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff8532  50                       push eax
00ff8533  8d95b8fcffff             lea edx, [ebp - 0x348]
00ff8539  51                       push ecx
00ff853a  52                       push edx
00ff853b  ff1590104000             call dword ptr [0x401090]
00ff8541  8d85b8fcffff             lea eax, [ebp - 0x348]
00ff8547  50                       push eax
00ff8548  ff15c4114000             call dword ptr [0x4011c4]
00ff854e  dd9d30fcffff             fstp qword ptr [ebp - 0x3d0]
00ff8554  8d9528fcffff             lea edx, [ebp - 0x3d8]
00ff855a  8d4da0                   lea ecx, [ebp - 0x60]
00ff855d  c78528fcffff05000000     mov dword ptr [ebp - 0x3d8], 5
00ff8567  ffd6                     call esi
00ff8569  8d8db8fcffff             lea ecx, [ebp - 0x348]
00ff856f  8d95b8fcffff             lea edx, [ebp - 0x348]
00ff8575  51                       push ecx
00ff8576  8d85c8fcffff             lea eax, [ebp - 0x338]
00ff857c  52                       push edx
00ff857d  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff8583  50                       push eax
00ff8584  51                       push ecx
00ff8585  6a04                     push 4
00ff8587  ff1548104000             call dword ptr [0x401048]
00ff858d  8b1560771801             mov edx, dword ptr [0x1187760]
00ff8593  a164771801               mov eax, dword ptr [0x1187764]
00ff8598  83c414                   add esp, 0x14
00ff859b  899560fcffff             mov dword ptr [ebp - 0x3a0], edx
00ff85a1  8d4da0                   lea ecx, [ebp - 0x60]
00ff85a4  898564fcffff             mov dword ptr [ebp - 0x39c], eax
00ff85aa  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff85b0  51                       push ecx
00ff85b1  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff85b7  52                       push edx
00ff85b8  50                       push eax
00ff85b9  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff85c3  ff15c0114000             call dword ptr [0x4011c0]
00ff85c9  50                       push eax
00ff85ca  ff154c124000             call dword ptr [0x40124c]
00ff85d0  d9fa                     fsqrt 
00ff85d2  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff85d8  8d8d0cfeffff             lea ecx, [ebp - 0x1f4]
00ff85de  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff85e8  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff85ee  ffd6                     call esi
00ff85f0  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff85f6  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff85fc  899d50fcffff             mov dword ptr [ebp - 0x3b0], ebx
00ff8602  899d48fcffff             mov dword ptr [ebp - 0x3b8], ebx
00ff8608  8d8d0cfeffff             lea ecx, [ebp - 0x1f4]
00ff860e  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff8614  51                       push ecx
00ff8615  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff861b  52                       push edx
00ff861c  50                       push eax
00ff861d  ff15d0104000             call dword ptr [0x4010d0]
00ff8623  8d4de0                   lea ecx, [ebp - 0x20]
00ff8626  50                       push eax
00ff8627  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff862d  51                       push ecx
00ff862e  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff8634  52                       push edx
00ff8635  50                       push eax
00ff8636  ff15d0104000             call dword ptr [0x4010d0]
00ff863c  8d8de8fcffff             lea ecx, [ebp - 0x318]
00ff8642  50                       push eax
00ff8643  51                       push ecx
00ff8644  ff1504104000             call dword ptr [0x401004]
00ff864a  50                       push eax
00ff864b  ff154c124000             call dword ptr [0x40124c]
00ff8651  d9fa                     fsqrt 
00ff8653  8d950cfeffff             lea edx, [ebp - 0x1f4]
00ff8659  8d8538fcffff             lea eax, [ebp - 0x3c8]
00ff865f  52                       push edx
00ff8660  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff8666  50                       push eax
00ff8667  51                       push ecx
00ff8668  c78538fcffff05000000     mov dword ptr [ebp - 0x3c8], 5
00ff8672  dd9d40fcffff             fstp qword ptr [ebp - 0x3c0]
00ff8678  ff1570124000             call dword ptr [0x401270]
00ff867e  50                       push eax
00ff867f  8d55e0                   lea edx, [ebp - 0x20]
00ff8682  8d85c8fcffff             lea eax, [ebp - 0x338]
00ff8688  52                       push edx
00ff8689  50                       push eax
00ff868a  ff15c0114000             call dword ptr [0x4011c0]
00ff8690  50                       push eax
00ff8691  ff154c124000             call dword ptr [0x40124c]
00ff8697  d9ed                     fldln2 
00ff8699  8d8d0cfeffff             lea ecx, [ebp - 0x1f4]
00ff869f  8d9518fcffff             lea edx, [ebp - 0x3e8]
00ff86a5  51                       push ecx
00ff86a6  8d85a8fcffff             lea eax, [ebp - 0x358]
00ff86ac  d9c9                     fxch st(1)
00ff86ae  d9f1                     fyl2x 
00ff86b0  52                       push edx
00ff86b1  50                       push eax
00ff86b2  c78528fcffff05000000     mov dword ptr [ebp - 0x3d8], 5
00ff86bc  899d20fcffff             mov dword ptr [ebp - 0x3e0], ebx
00ff86c2  899d18fcffff             mov dword ptr [ebp - 0x3e8], ebx
00ff86c8  899d10fcffff             mov dword ptr [ebp - 0x3f0], ebx
00ff86ce  899d08fcffff             mov dword ptr [ebp - 0x3f8], ebx
00ff86d4  dd9d30fcffff             fstp qword ptr [ebp - 0x3d0]
00ff86da  ff15d0104000             call dword ptr [0x4010d0]
00ff86e0  8d4de0                   lea ecx, [ebp - 0x20]
00ff86e3  50                       push eax
00ff86e4  8d9508fcffff             lea edx, [ebp - 0x3f8]
00ff86ea  51                       push ecx
00ff86eb  8d8598fcffff             lea eax, [ebp - 0x368]
00ff86f1  52                       push edx
00ff86f2  50                       push eax
00ff86f3  ff15d0104000             call dword ptr [0x4010d0]
00ff86f9  8d8d88fcffff             lea ecx, [ebp - 0x378]
00ff86ff  50                       push eax
00ff8700  51                       push ecx
00ff8701  ff1504104000             call dword ptr [0x401004]
00ff8707  50                       push eax
00ff8708  ff154c124000             call dword ptr [0x40124c]
00ff870e  d9fa                     fsqrt 
00ff8710  8d950cfeffff             lea edx, [ebp - 0x1f4]
00ff8716  8d8528fcffff             lea eax, [ebp - 0x3d8]
00ff871c  52                       push edx
00ff871d  8d8db8fcffff             lea ecx, [ebp - 0x348]
00ff8723  50                       push eax
00ff8724  51                       push ecx
00ff8725  c785f8fbffff05000000     mov dword ptr [ebp - 0x408], 5
00ff872f  dd9d00fcffff             fstp qword ptr [ebp - 0x400]
00ff8735  ff15a0114000             call dword ptr [0x4011a0]
00ff873b  8d95f8fbffff             lea edx, [ebp - 0x408]
00ff8741  50                       push eax
00ff8742  52                       push edx
00ff8743  8d8578fcffff             lea eax, [ebp - 0x388]
00ff8749  50                       push eax
00ff874a  ff1504104000             call dword ptr [0x401004]
00ff8750  8bd0                     mov edx, eax
00ff8752  8d8d64fdffff             lea ecx, [ebp - 0x29c]
00ff8758  ffd6                     call esi
00ff875a  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff8760  ff1524104000             call dword ptr [0x401024]
00ff8766  6a00                     push 0
00ff8768  57                       push edi
00ff8769  6a01                     push 1
00ff876b  6a0c                     push 0xc
00ff876d  6838861801               push 0x1188638
00ff8772  6a10                     push 0x10
00ff8774  6880080000               push 0x880
00ff8779  ff1570114000             call dword ptr [0x401170]
00ff877f  6a00                     push 0
00ff8781  57                       push edi
00ff8782  6a01                     push 1
00ff8784  6a0c                     push 0xc
00ff8786  683c861801               push 0x118863c
00ff878b  6a10                     push 0x10
00ff878d  6880080000               push 0x880
00ff8792  ff1570114000             call dword ptr [0x401170]
00ff8798  83c438                   add esp, 0x38
00ff879b  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff87a1  8d95f8fdffff             lea edx, [ebp - 0x208]
00ff87a7  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff87ad  51                       push ecx
00ff87ae  52                       push edx
00ff87af  50                       push eax
00ff87b0  89bd60fcffff             mov dword ptr [ebp - 0x3a0], edi
00ff87b6  c78558fcffff03000000     mov dword ptr [ebp - 0x3a8], 3
00ff87c0  ff15a0114000             call dword ptr [0x4011a0]
00ff87c6  8bd0                     mov edx, eax
00ff87c8  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff87ce  ffd6                     call esi
00ff87d0  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff87d6  8d959cfeffff             lea edx, [ebp - 0x164]
00ff87dc  51                       push ecx
00ff87dd  52                       push edx
00ff87de  ff1500104000             call dword ptr [0x401000]
00ff87e4  6685c0                   test ax, ax
00ff87e7  7412                     je 0xff87fb
00ff87e9  8d959cfeffff             lea edx, [ebp - 0x164]
00ff87ef  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff87f5  ff158c124000             call dword ptr [0x40128c]
00ff87fb  babc791801               mov edx, 0x11879bc
00ff8800  8d8d1cfeffff             lea ecx, [ebp - 0x1e4]
00ff8806  ff158c124000             call dword ptr [0x40128c]
00ff880c  8d55a0                   lea edx, [ebp - 0x60]
00ff880f  8d8db8fdffff             lea ecx, [ebp - 0x248]
00ff8815  ff158c124000             call dword ptr [0x40128c]
00ff881b  8d851cfeffff             lea eax, [ebp - 0x1e4]
00ff8821  8d8db8fdffff             lea ecx, [ebp - 0x248]
00ff8827  50                       push eax
00ff8828  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff882e  51                       push ecx
00ff882f  52                       push edx
00ff8830  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff8836  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff883c  ff1570124000             call dword ptr [0x401270]
00ff8842  50                       push eax
00ff8843  8d8558fcffff             lea eax, [ebp - 0x3a8]
00ff8849  8d8df8fcffff             lea ecx, [ebp - 0x308]
00ff884f  50                       push eax
00ff8850  51                       push ecx
00ff8851  ff15c0114000             call dword ptr [0x4011c0]
00ff8857  8bd0                     mov edx, eax
00ff8859  8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
00ff885f  ffd6                     call esi
00ff8861  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff8867  ff1524104000             call dword ptr [0x401024]
00ff886d  8b1560771801             mov edx, dword ptr [0x1187760]
00ff8873  a164771801               mov eax, dword ptr [0x1187764]
00ff8878  899560fcffff             mov dword ptr [ebp - 0x3a0], edx
00ff887e  8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
00ff8884  898564fcffff             mov dword ptr [ebp - 0x39c], eax
00ff888a  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff8890  51                       push ecx
00ff8891  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff8897  52                       push edx
00ff8898  50                       push eax
00ff8899  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff88a3  ff15c0114000             call dword ptr [0x4011c0]
00ff88a9  50                       push eax
00ff88aa  ff154c124000             call dword ptr [0x40124c]
00ff88b0  d9fa                     fsqrt 
00ff88b2  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff88b8  8d4d90                   lea ecx, [ebp - 0x70]
00ff88bb  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff88c5  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff88cb  ffd6                     call esi
00ff88cd  8d8d0cfeffff             lea ecx, [ebp - 0x1f4]
00ff88d3  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff88d9  51                       push ecx
00ff88da  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff88e0  52                       push edx
00ff88e1  50                       push eax
00ff88e2  899d60fcffff             mov dword ptr [ebp - 0x3a0], ebx
00ff88e8  899d58fcffff             mov dword ptr [ebp - 0x3a8], ebx
00ff88ee  899d50fcffff             mov dword ptr [ebp - 0x3b0], ebx
00ff88f4  899d48fcffff             mov dword ptr [ebp - 0x3b8], ebx
00ff88fa  ff15d0104000             call dword ptr [0x4010d0]
00ff8900  8d4d90                   lea ecx, [ebp - 0x70]
00ff8903  50                       push eax
00ff8904  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff890a  51                       push ecx
00ff890b  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff8911  52                       push edx
00ff8912  50                       push eax
00ff8913  ff15d0104000             call dword ptr [0x4010d0]
00ff8919  8d8de8fcffff             lea ecx, [ebp - 0x318]
00ff891f  50                       push eax
00ff8920  51                       push ecx
00ff8921  ff1504104000             call dword ptr [0x401004]
00ff8927  50                       push eax
00ff8928  ff154c124000             call dword ptr [0x40124c]
00ff892e  d9fa                     fsqrt 
00ff8930  8d950cfeffff             lea edx, [ebp - 0x1f4]
00ff8936  8d8538fcffff             lea eax, [ebp - 0x3c8]
00ff893c  52                       push edx
00ff893d  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff8943  50                       push eax
00ff8944  51                       push ecx
00ff8945  c78538fcffff05000000     mov dword ptr [ebp - 0x3c8], 5
00ff894f  dd9d40fcffff             fstp qword ptr [ebp - 0x3c0]
00ff8955  ff1570124000             call dword ptr [0x401270]
00ff895b  50                       push eax
00ff895c  8d5590                   lea edx, [ebp - 0x70]
00ff895f  8d85c8fcffff             lea eax, [ebp - 0x338]
00ff8965  52                       push edx
00ff8966  50                       push eax
00ff8967  ff15c0114000             call dword ptr [0x4011c0]
00ff896d  50                       push eax
00ff896e  ff154c124000             call dword ptr [0x40124c]
00ff8974  d9ed                     fldln2 
00ff8976  8d8d0cfeffff             lea ecx, [ebp - 0x1f4]
00ff897c  8d9518fcffff             lea edx, [ebp - 0x3e8]
00ff8982  51                       push ecx
00ff8983  8d85a8fcffff             lea eax, [ebp - 0x358]
00ff8989  d9c9                     fxch st(1)
00ff898b  d9f1                     fyl2x 
00ff898d  52                       push edx
00ff898e  50                       push eax
00ff898f  c78528fcffff05000000     mov dword ptr [ebp - 0x3d8], 5
00ff8999  899d20fcffff             mov dword ptr [ebp - 0x3e0], ebx
00ff899f  899d18fcffff             mov dword ptr [ebp - 0x3e8], ebx
00ff89a5  899d10fcffff             mov dword ptr [ebp - 0x3f0], ebx
00ff89ab  899d08fcffff             mov dword ptr [ebp - 0x3f8], ebx
00ff89b1  dd9d30fcffff             fstp qword ptr [ebp - 0x3d0]
00ff89b7  ff15d0104000             call dword ptr [0x4010d0]
00ff89bd  8d4d90                   lea ecx, [ebp - 0x70]
00ff89c0  50                       push eax
00ff89c1  8d9508fcffff             lea edx, [ebp - 0x3f8]
00ff89c7  51                       push ecx
00ff89c8  8d8598fcffff             lea eax, [ebp - 0x368]
00ff89ce  52                       push edx
00ff89cf  50                       push eax
00ff89d0  ff15d0104000             call dword ptr [0x4010d0]
00ff89d6  8d8d88fcffff             lea ecx, [ebp - 0x378]
00ff89dc  50                       push eax
00ff89dd  51                       push ecx
00ff89de  ff1504104000             call dword ptr [0x401004]
00ff89e4  50                       push eax
00ff89e5  ff154c124000             call dword ptr [0x40124c]
00ff89eb  d9fa                     fsqrt 
00ff89ed  8d950cfeffff             lea edx, [ebp - 0x1f4]
00ff89f3  8d8528fcffff             lea eax, [ebp - 0x3d8]
00ff89f9  52                       push edx
00ff89fa  8d8db8fcffff             lea ecx, [ebp - 0x348]
00ff8a00  50                       push eax
00ff8a01  51                       push ecx
00ff8a02  c785f8fbffff05000000     mov dword ptr [ebp - 0x408], 5
00ff8a0c  dd9d00fcffff             fstp qword ptr [ebp - 0x400]
00ff8a12  ff15a0114000             call dword ptr [0x4011a0]
00ff8a18  50                       push eax
00ff8a19  8d95f8fbffff             lea edx, [ebp - 0x408]
00ff8a1f  8d8578fcffff             lea eax, [ebp - 0x388]
00ff8a25  52                       push edx
00ff8a26  50                       push eax
00ff8a27  ff1504104000             call dword ptr [0x401004]
00ff8a2d  8bd0                     mov edx, eax
00ff8a2f  8d8d34fdffff             lea ecx, [ebp - 0x2cc]
00ff8a35  ffd6                     call esi
00ff8a37  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff8a3d  ff1524104000             call dword ptr [0x401024]
00ff8a43  8d8d64fdffff             lea ecx, [ebp - 0x29c]
00ff8a49  8d9534fdffff             lea edx, [ebp - 0x2cc]
00ff8a4f  51                       push ecx
00ff8a50  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff8a56  52                       push edx
00ff8a57  50                       push eax
00ff8a58  ff1504104000             call dword ptr [0x401004]
00ff8a5e  50                       push eax
00ff8a5f  ff15c4114000             call dword ptr [0x4011c4]
00ff8a65  dd9d60fcffff             fstp qword ptr [ebp - 0x3a0]
00ff8a6b  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff8a71  8d958cfeffff             lea edx, [ebp - 0x174]
00ff8a77  51                       push ecx
00ff8a78  52                       push edx
00ff8a79  c78558fcffff05800000     mov dword ptr [ebp - 0x3a8], 0x8005
00ff8a83  ff150c114000             call dword ptr [0x40110c]
00ff8a89  6685c0                   test ax, ax
00ff8a8c  8d952cfeffff             lea edx, [ebp - 0x1d4]
00ff8a92  8d8d1cfeffff             lea ecx, [ebp - 0x1e4]
00ff8a98  7506                     jne 0xff8aa0
00ff8a9a  8d8db8fdffff             lea ecx, [ebp - 0x248]
00ff8aa0  ff158c124000             call dword ptr [0x40128c]
00ff8aa6  8d851cfeffff             lea eax, [ebp - 0x1e4]
00ff8aac  8d8db8fdffff             lea ecx, [ebp - 0x248]
00ff8ab2  50                       push eax
00ff8ab3  8d9508fdffff             lea edx, [ebp - 0x2f8]
00ff8ab9  51                       push ecx
00ff8aba  52                       push edx
00ff8abb  c78560fcfffff168e388     mov dword ptr [ebp - 0x3a0], 0x88e368f1
00ff8ac5  c78564fcffffb5f8e43e     mov dword ptr [ebp - 0x39c], 0x3ee4f8b5
00ff8acf  c78558fcffff05800000     mov dword ptr [ebp - 0x3a8], 0x8005
00ff8ad9  ff1504104000             call dword ptr [0x401004]
00ff8adf  50                       push eax
00ff8ae0  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff8ae6  50                       push eax
00ff8ae7  ff153c114000             call dword ptr [0x40113c]
00ff8aed  8d8d58fcffff             lea ecx, [ebp - 0x3a8]
00ff8af3  50                       push eax
00ff8af4  51                       push ecx
00ff8af5  ff150c114000             call dword ptr [0x40110c]
00ff8afb  6685c0                   test ax, ax
00ff8afe  0f8417fdffff             je 0xff881b
00ff8b04  8b1560771801             mov edx, dword ptr [0x1187760]
00ff8b0a  a164771801               mov eax, dword ptr [0x1187764]
00ff8b0f  899560fcffff             mov dword ptr [ebp - 0x3a0], edx
00ff8b15  8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
00ff8b1b  898564fcffff             mov dword ptr [ebp - 0x39c], eax
00ff8b21  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff8b27  51                       push ecx
00ff8b28  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff8b2e  52                       push edx
00ff8b2f  50                       push eax
00ff8b30  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff8b3a  ff15c0114000             call dword ptr [0x4011c0]
00ff8b40  50                       push eax
00ff8b41  ff154c124000             call dword ptr [0x40124c]
00ff8b47  d9fa                     fsqrt 
00ff8b49  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff8b4f  8d4dd0                   lea ecx, [ebp - 0x30]
00ff8b52  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff8b5c  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff8b62  ffd6                     call esi
00ff8b64  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff8b6a  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff8b70  51                       push ecx
00ff8b71  52                       push edx
00ff8b72  c78560fcffff00000000     mov dword ptr [ebp - 0x3a0], 0
00ff8b7c  c78558fcffff02800000     mov dword ptr [ebp - 0x3a8], 0x8002
00ff8b86  ff1550114000             call dword ptr [0x401150]
00ff8b8c  6685c0                   test ax, ax
00ff8b8f  740e                     je 0xff8b9f
00ff8b91  8d55e0                   lea edx, [ebp - 0x20]
00ff8b94  8d4dd0                   lea ecx, [ebp - 0x30]
00ff8b97  ff158c124000             call dword ptr [0x40128c]
00ff8b9d  eb79                     jmp 0xff8c18
00ff8b9f  8d858cfeffff             lea eax, [ebp - 0x174]
00ff8ba5  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff8bab  50                       push eax
00ff8bac  51                       push ecx
00ff8bad  ff1550114000             call dword ptr [0x401150]
00ff8bb3  6685c0                   test ax, ax
00ff8bb6  7460                     je 0xff8c18
00ff8bb8  8b1560771801             mov edx, dword ptr [0x1187760]
00ff8bbe  a164771801               mov eax, dword ptr [0x1187764]
00ff8bc3  899560fcffff             mov dword ptr [ebp - 0x3a0], edx
00ff8bc9  8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
00ff8bcf  898564fcffff             mov dword ptr [ebp - 0x39c], eax
00ff8bd5  8d9558fcffff             lea edx, [ebp - 0x3a8]
00ff8bdb  51                       push ecx
00ff8bdc  8d8508fdffff             lea eax, [ebp - 0x2f8]
00ff8be2  52                       push edx
00ff8be3  50                       push eax
00ff8be4  c78558fcffff05000000     mov dword ptr [ebp - 0x3a8], 5
00ff8bee  ff15c0114000             call dword ptr [0x4011c0]
00ff8bf4  50                       push eax
00ff8bf5  ff154c124000             call dword ptr [0x40124c]
00ff8bfb  d9fa                     fsqrt 
00ff8bfd  8d9548fcffff             lea edx, [ebp - 0x3b8]
00ff8c03  8d4dd0                   lea ecx, [ebp - 0x30]
00ff8c06  c78548fcffff05000000     mov dword ptr [ebp - 0x3b8], 5
00ff8c10  dd9d50fcffff             fstp qword ptr [ebp - 0x3b0]
00ff8c16  ffd6                     call esi
00ff8c18  a138861801               mov eax, dword ptr [0x1188638]
00ff8c1d  8bcf                     mov ecx, edi
00ff8c1f  8d958cfeffff             lea edx, [ebp - 0x174]
00ff8c25  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff8c28  c1e104                   shl ecx, 4
00ff8c2b  03480c                   add ecx, dword ptr [eax + 0xc]
00ff8c2e  ff158c124000             call dword ptr [0x40128c]
00ff8c34  a13c861801               mov eax, dword ptr [0x118863c]
00ff8c39  8bcf                     mov ecx, edi
00ff8c3b  8d55d0                   lea edx, [ebp - 0x30]
00ff8c3e  2b4814                   sub ecx, dword ptr [eax + 0x14]
00ff8c41  c1e104                   shl ecx, 4
00ff8c44  03480c                   add ecx, dword ptr [eax + 0xc]
00ff8c47  ff158c124000             call dword ptr [0x40128c]
00ff8c4d  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff8c53  8d959cfeffff             lea edx, [ebp - 0x164]
00ff8c59  51                       push ecx
00ff8c5a  52                       push edx
00ff8c5b  ff1550114000             call dword ptr [0x401150]
00ff8c61  6685c0                   test ax, ax
00ff8c64  0f85f6dfffff             jne 0xff6c60
00ff8c6a  47                       inc edi
00ff8c6b  e9f6faffff               jmp 0xff8766
00ff8c70  8d8d20fdffff             lea ecx, [ebp - 0x2e0]
00ff8c76  ff15ec124000             call dword ptr [0x4012ec]
00ff8c7c  8d8d18fdffff             lea ecx, [ebp - 0x2e8]
00ff8c82  8d951cfdffff             lea edx, [ebp - 0x2e4]
00ff8c88  51                       push ecx
00ff8c89  52                       push edx
00ff8c8a  6a02                     push 2
00ff8c8c  ff1560104000             call dword ptr [0x401060]
00ff8c92  8d8568fcffff             lea eax, [ebp - 0x398]
00ff8c98  8d8d78fcffff             lea ecx, [ebp - 0x388]
00ff8c9e  50                       push eax
00ff8c9f  8d9588fcffff             lea edx, [ebp - 0x378]
00ff8ca5  51                       push ecx
00ff8ca6  8d8598fcffff             lea eax, [ebp - 0x368]
00ff8cac  52                       push edx
00ff8cad  8d8da8fcffff             lea ecx, [ebp - 0x358]
00ff8cb3  50                       push eax
00ff8cb4  8d95b8fcffff             lea edx, [ebp - 0x348]
00ff8cba  51                       push ecx
00ff8cbb  8d85c8fcffff             lea eax, [ebp - 0x338]
00ff8cc1  52                       push edx
00ff8cc2  8d8dd8fcffff             lea ecx, [ebp - 0x328]
00ff8cc8  50                       push eax
00ff8cc9  8d95e8fcffff             lea edx, [ebp - 0x318]
00ff8ccf  51                       push ecx
00ff8cd0  8d85f8fcffff             lea eax, [ebp - 0x308]
00ff8cd6  52                       push edx
00ff8cd7  8d8d08fdffff             lea ecx, [ebp - 0x2f8]
00ff8cdd  50                       push eax
00ff8cde  51                       push ecx
00ff8cdf  6a0b                     push 0xb
00ff8ce1  ff1548104000             call dword ptr [0x401048]
00ff8ce7  83c43c                   add esp, 0x3c
00ff8cea  c3                       ret 
00ff8ceb  8d8de4fbffff             lea ecx, [ebp - 0x41c]
00ff8cf1  ff15ec124000             call dword ptr [0x4012ec]
00ff8cf7  8b3524104000             mov esi, dword ptr [0x401024]
00ff8cfd  8d4de0                   lea ecx, [ebp - 0x20]
00ff8d00  ffd6                     call esi
00ff8d02  8d4dd0                   lea ecx, [ebp - 0x30]
00ff8d05  ffd6                     call esi
00ff8d07  8d4dc0                   lea ecx, [ebp - 0x40]
00ff8d0a  ffd6                     call esi
00ff8d0c  8d4db0                   lea ecx, [ebp - 0x50]
00ff8d0f  ffd6                     call esi
00ff8d11  8d4da0                   lea ecx, [ebp - 0x60]
00ff8d14  ffd6                     call esi
00ff8d16  8d4d90                   lea ecx, [ebp - 0x70]
00ff8d19  ffd6                     call esi
00ff8d1b  8d4d80                   lea ecx, [ebp - 0x80]
00ff8d1e  ffd6                     call esi
00ff8d20  8d8d70ffffff             lea ecx, [ebp - 0x90]
00ff8d26  ffd6                     call esi
00ff8d28  8d8d60ffffff             lea ecx, [ebp - 0xa0]
00ff8d2e  ffd6                     call esi
00ff8d30  8d8d50ffffff             lea ecx, [ebp - 0xb0]
00ff8d36  ffd6                     call esi
00ff8d38  8d8d40ffffff             lea ecx, [ebp - 0xc0]
00ff8d3e  ffd6                     call esi
00ff8d40  8d8d30ffffff             lea ecx, [ebp - 0xd0]
00ff8d46  ffd6                     call esi
00ff8d48  8d8d20ffffff             lea ecx, [ebp - 0xe0]
00ff8d4e  ffd6                     call esi
00ff8d50  8d8d0cffffff             lea ecx, [ebp - 0xf4]
00ff8d56  ffd6                     call esi
00ff8d58  8d8dfcfeffff             lea ecx, [ebp - 0x104]
00ff8d5e  ffd6                     call esi
00ff8d60  8d8decfeffff             lea ecx, [ebp - 0x114]
00ff8d66  ffd6                     call esi
00ff8d68  8d8ddcfeffff             lea ecx, [ebp - 0x124]
00ff8d6e  ffd6                     call esi
00ff8d70  8d8dccfeffff             lea ecx, [ebp - 0x134]
00ff8d76  ffd6                     call esi
00ff8d78  8d8dbcfeffff             lea ecx, [ebp - 0x144]
00ff8d7e  ffd6                     call esi
00ff8d80  8d8dacfeffff             lea ecx, [ebp - 0x154]
00ff8d86  ffd6                     call esi
00ff8d88  8d8d9cfeffff             lea ecx, [ebp - 0x164]
00ff8d8e  ffd6                     call esi
00ff8d90  8d8d8cfeffff             lea ecx, [ebp - 0x174]
00ff8d96  ffd6                     call esi
00ff8d98  8d8d7cfeffff             lea ecx, [ebp - 0x184]
00ff8d9e  ffd6                     call esi
00ff8da0  8d8d6cfeffff             lea ecx, [ebp - 0x194]
00ff8da6  ffd6                     call esi
00ff8da8  8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
00ff8dae  ffd6                     call esi
00ff8db0  8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
00ff8db6  ffd6                     call esi
00ff8db8  8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
00ff8dbe  ffd6                     call esi
00ff8dc0  8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
00ff8dc6  ffd6                     call esi
00ff8dc8  8d8d1cfeffff             lea ecx, [ebp - 0x1e4]
00ff8dce  ffd6                     call esi
00ff8dd0  8d8d0cfeffff             lea ecx, [ebp - 0x1f4]
00ff8dd6  ffd6                     call esi
00ff8dd8  8d8df8fdffff             lea ecx, [ebp - 0x208]
00ff8dde  ffd6                     call esi
00ff8de0  8d8de8fdffff             lea ecx, [ebp - 0x218]
00ff8de6  ffd6                     call esi
00ff8de8  8d8dd8fdffff             lea ecx, [ebp - 0x228]
00ff8dee  ffd6                     call esi
00ff8df0  8d8dc8fdffff             lea ecx, [ebp - 0x238]
00ff8df6  ffd6                     call esi
00ff8df8  8d8db8fdffff             lea ecx, [ebp - 0x248]
00ff8dfe  ffd6                     call esi
00ff8e00  8d8da4fdffff             lea ecx, [ebp - 0x25c]
00ff8e06  ffd6                     call esi
00ff8e08  8d8d94fdffff             lea ecx, [ebp - 0x26c]
00ff8e0e  ffd6                     call esi
00ff8e10  8d8d84fdffff             lea ecx, [ebp - 0x27c]
00ff8e16  ffd6                     call esi
00ff8e18  8d8d74fdffff             lea ecx, [ebp - 0x28c]
00ff8e1e  ffd6                     call esi
00ff8e20  8d8d64fdffff             lea ecx, [ebp - 0x29c]
00ff8e26  ffd6                     call esi
00ff8e28  8d8d54fdffff             lea ecx, [ebp - 0x2ac]
00ff8e2e  ffd6                     call esi
00ff8e30  8d8d44fdffff             lea ecx, [ebp - 0x2bc]
00ff8e36  ffd6                     call esi
00ff8e38  8d8d34fdffff             lea ecx, [ebp - 0x2cc]
00ff8e3e  ffd6                     call esi
00ff8e40  8d8d24fdffff             lea ecx, [ebp - 0x2dc]
00ff8e46  ffd6                     call esi
00ff8e48  c3                       ret 
00ff8e49  8b4df0                   mov ecx, dword ptr [ebp - 0x10]
00ff8e4c  5f                       pop edi
00ff8e4d  5e                       pop esi
00ff8e4e  33c0                     xor eax, eax
00ff8e50  64890d00000000           mov dword ptr fs:[0], ecx
00ff8e57  5b                       pop ebx
00ff8e58  8be5                     mov esp, ebp
00ff8e5a  5d                       pop ebp
00ff8e5b  c20400                   ret 4
00ff8e5e  90                       nop 
00ff8e5f  90                       nop 
