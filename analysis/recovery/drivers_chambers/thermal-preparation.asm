0083c4cc bf05000000               mov edi, 5
0083c4d1 8d9530ffffff             lea edx, [ebp - 0xd0]
0083c4d7 8d4dc8                   lea ecx, [ebp - 0x38]
0083c4da 66c705508418010000       mov word ptr [0x1188450], 0
0083c4e3 c78538ffffff0d8e9257     mov dword ptr [ebp - 0xc8], 0x57928e0d
0083c4ed c7853cffffffe718703f     mov dword ptr [ebp - 0xc4], 0x3f7018e7
0083c4f7 89bd30ffffff             mov dword ptr [ebp - 0xd0], edi
0083c4fd ffd3                     call ebx
0083c4ff 8d9530ffffff             lea edx, [ebp - 0xd0]
0083c505 8d4db8                   lea ecx, [ebp - 0x48]
0083c508 c78538ffffff76830df4     mov dword ptr [ebp - 0xc8], 0xf40d8376
0083c512 c7853cfffffff521a43e     mov dword ptr [ebp - 0xc4], 0x3ea421f5
0083c51c 89bd30ffffff             mov dword ptr [ebp - 0xd0], edi
0083c522 ffd3                     call ebx
0083c524 8b15b4701801             mov edx, dword ptr [0x11870b4]
0083c52a 8d8530ffffff             lea eax, [ebp - 0xd0]
0083c530 52                       push edx
0083c531 50                       push eax
0083c532 c78538ffffff44224500     mov dword ptr [ebp - 0xc8], 0x452244
0083c53c c78530ffffff08800000     mov dword ptr [ebp - 0xd0], 0x8008
0083c546 ff1550114000             call dword ptr [0x401150]
0083c54c 6685c0                   test ax, ax
0083c54f 742f                     je 0x83c580
0083c551 8d9530ffffff             lea edx, [ebp - 0xd0]
0083c557 b9347a1801               mov ecx, 0x1187a34
0083c55c 66c7056c7a18010000       mov word ptr [0x1187a6c], 0
0083c565 c78538ffffff01000000     mov dword ptr [ebp - 0xc8], 1
0083c56f c78530ffffff02000000     mov dword ptr [ebp - 0xd0], 2
0083c579 ffd3                     call ebx
0083c57b e9e5000000               jmp 0x83c665
0083c580 b914000000               mov ecx, 0x14
0083c585 8b3d04104000             mov edi, dword ptr [0x401004]
0083c58b 898d38ffffff             mov dword ptr [ebp - 0xc8], ecx
0083c591 898d18ffffff             mov dword ptr [ebp - 0xe8], ecx
0083c597 b802000000               mov eax, 2
0083c59c 8d8d20ffffff             lea ecx, [ebp - 0xe0]
0083c5a2 8d55c8                   lea edx, [ebp - 0x38]
0083c5a5 898520ffffff             mov dword ptr [ebp - 0xe0], eax
0083c5ab 898530ffffff             mov dword ptr [ebp - 0xd0], eax
0083c5b1 898510ffffff             mov dword ptr [ebp - 0xf0], eax
0083c5b7 898508ffffff             mov dword ptr [ebp - 0xf8], eax
0083c5bd 898500ffffff             mov dword ptr [ebp - 0x100], eax
0083c5c3 51                       push ecx
0083c5c4 52                       push edx
0083c5c5 8d8530ffffff             lea eax, [ebp - 0xd0]
0083c5cb 685c7a1801               push 0x1187a5c
0083c5d0 8d4da0                   lea ecx, [ebp - 0x60]
0083c5d3 50                       push eax
0083c5d4 51                       push ecx
0083c5d5 66c7056c7a1801ffff       mov word ptr [0x1187a6c], 0xffff
0083c5de c78528ffffff01000000     mov dword ptr [ebp - 0xd8], 1
0083c5e8 ffd7                     call edi
0083c5ea 8b1da0114000             mov ebx, dword ptr [0x4011a0]
0083c5f0 8d5590                   lea edx, [ebp - 0x70]
0083c5f3 50                       push eax
0083c5f4 52                       push edx
0083c5f5 ffd3                     call ebx
0083c5f7 50                       push eax
0083c5f8 8d4580                   lea eax, [ebp - 0x80]
0083c5fb 50                       push eax
0083c5fc ff1570124000             call dword ptr [0x401270]
0083c602 8d4db8                   lea ecx, [ebp - 0x48]
0083c605 50                       push eax
0083c606 51                       push ecx
0083c607 8d9510ffffff             lea edx, [ebp - 0xf0]
0083c60d 685c7a1801               push 0x1187a5c
0083c612 8d8570ffffff             lea eax, [ebp - 0x90]
0083c618 52                       push edx
0083c619 50                       push eax
0083c61a ffd7                     call edi
0083c61c 8d8d00ffffff             lea ecx, [ebp - 0x100]
0083c622 50                       push eax
0083c623 8d9560ffffff             lea edx, [ebp - 0xa0]
0083c629 51                       push ecx
0083c62a 52                       push edx
0083c62b ff15d0104000             call dword ptr [0x4010d0]
0083c631 50                       push eax
0083c632 8d8550ffffff             lea eax, [ebp - 0xb0]
0083c638 50                       push eax
0083c639 ffd3                     call ebx
0083c63b 8d8d40ffffff             lea ecx, [ebp - 0xc0]
0083c641 50                       push eax
0083c642 51                       push ecx
0083c643 ff1570124000             call dword ptr [0x401270]
0083c649 8bd0                     mov edx, eax
0083c64b b9347a1801               mov ecx, 0x1187a34
0083c650 ff1518104000             call dword ptr [0x401018]
0083c656 8d4d80                   lea ecx, [ebp - 0x80]
0083c659 ff1524104000             call dword ptr [0x401024]
