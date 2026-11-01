010f67f0: 55                       push ebp
010f67f1: 8bec                     mov ebp, esp
010f67f3: 83ec08                   sub esp, 8
010f67f6: 6886714100               push 0x417186
010f67fb: 64a100000000             mov eax, dword ptr fs:[0]
010f6801: 50                       push eax
010f6802: 64892500000000           mov dword ptr fs:[0], esp
010f6809: 81ec34010000             sub esp, 0x134
010f680f: 53                       push ebx
010f6810: 56                       push esi
010f6811: 57                       push edi
010f6812: 8965f8                   mov dword ptr [ebp - 8], esp
010f6815: c745fc385e4100           mov dword ptr [ebp - 4], 0x415e38
010f681c: 8b5d08                   mov ebx, dword ptr [ebp + 8]
010f681f: 8b3d20104000             mov edi, dword ptr [0x401020]
010f6825: 33c0                     xor eax, eax
010f6827: 8bd3                     mov edx, ebx
010f6829: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f682f: 8945e0                   mov dword ptr [ebp - 0x20], eax
010f6832: 8945d0                   mov dword ptr [ebp - 0x30], eax
010f6835: 8945c0                   mov dword ptr [ebp - 0x40], eax
010f6838: 8945b0                   mov dword ptr [ebp - 0x50], eax
010f683b: 8945a0                   mov dword ptr [ebp - 0x60], eax
010f683e: 894590                   mov dword ptr [ebp - 0x70], eax
010f6841: 894580                   mov dword ptr [ebp - 0x80], eax
010f6844: 898570ffffff             mov dword ptr [ebp - 0x90], eax
010f684a: 898560ffffff             mov dword ptr [ebp - 0xa0], eax
010f6850: 898550ffffff             mov dword ptr [ebp - 0xb0], eax
010f6856: 898540ffffff             mov dword ptr [ebp - 0xc0], eax
010f685c: 898530ffffff             mov dword ptr [ebp - 0xd0], eax
010f6862: 898520ffffff             mov dword ptr [ebp - 0xe0], eax
010f6868: 898510ffffff             mov dword ptr [ebp - 0xf0], eax
010f686e: 898500ffffff             mov dword ptr [ebp - 0x100], eax
010f6874: 8985f0feffff             mov dword ptr [ebp - 0x110], eax
010f687a: 8985e0feffff             mov dword ptr [ebp - 0x120], eax
010f6880: 8985d0feffff             mov dword ptr [ebp - 0x130], eax
010f6886: 8985c0feffff             mov dword ptr [ebp - 0x140], eax
010f688c: ffd7                     call edi
010f688e: 8b750c                   mov esi, dword ptr [ebp + 0xc]
010f6891: 50                       push eax
010f6892: 8bd6                     mov edx, esi
010f6894: 8d8de0feffff             lea ecx, [ebp - 0x120]
010f689a: ffd7                     call edi
010f689c: 50                       push eax
010f689d: ff1550114000             call dword ptr [0x401150]
010f68a3: 6685c0                   test ax, ax
010f68a6: 7425                     je 0x10f68cd
010f68a8: 8b4520                   mov eax, dword ptr [ebp + 0x20]
010f68ab: 8b4d1c                   mov ecx, dword ptr [ebp + 0x1c]
010f68ae: 8b5518                   mov edx, dword ptr [ebp + 0x18]
010f68b1: 50                       push eax
010f68b2: 8b4514                   mov eax, dword ptr [ebp + 0x14]
010f68b5: 51                       push ecx
010f68b6: 8b4d10                   mov ecx, dword ptr [ebp + 0x10]
010f68b9: 52                       push edx
010f68ba: 50                       push eax
010f68bb: 51                       push ecx
010f68bc: 53                       push ebx
010f68bd: e81e39fdff               call 0x10ca1e0
010f68c2: 9b                       wait 
010f68c3: 686f720f01               push 0x10f726f
010f68c8: e970090000               jmp 0x10f723d
010f68cd: 8bd3                     mov edx, ebx
010f68cf: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f68d5: ffd7                     call edi
010f68d7: 50                       push eax
010f68d8: 8bd6                     mov edx, esi
010f68da: 8d8de0feffff             lea ecx, [ebp - 0x120]
010f68e0: ffd7                     call edi
010f68e2: 50                       push eax
010f68e3: ff150c114000             call dword ptr [0x40110c]
010f68e9: 8b7510                   mov esi, dword ptr [ebp + 0x10]
010f68ec: c785d8feffff01000000     mov dword ptr [ebp - 0x128], 1
010f68f6: 6685c0                   test ax, ax
010f68f9: c785d0feffff02000000     mov dword ptr [ebp - 0x130], 2
010f6903: 8bd6                     mov edx, esi
010f6905: 8d8dc0feffff             lea ecx, [ebp - 0x140]
010f690b: 7448                     je 0x10f6955
010f690d: ffd7                     call edi
010f690f: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f6912: 50                       push eax
010f6913: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f6919: ffd7                     call edi
010f691b: 50                       push eax
010f691c: 8bd3                     mov edx, ebx
010f691e: 8d8de0feffff             lea ecx, [ebp - 0x120]
010f6924: ffd7                     call edi
010f6926: 8b1dc0114000             mov ebx, dword ptr [0x4011c0]
010f692c: 8d9560ffffff             lea edx, [ebp - 0xa0]
010f6932: 50                       push eax
010f6933: 52                       push edx
010f6934: ffd3                     call ebx
010f6936: 50                       push eax
010f6937: 8d85d0feffff             lea eax, [ebp - 0x130]
010f693d: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f6943: 50                       push eax
010f6944: 51                       push ecx
010f6945: ff1504104000             call dword ptr [0x401004]
010f694b: 8d9540ffffff             lea edx, [ebp - 0xc0]
010f6951: 50                       push eax
010f6952: 52                       push edx
010f6953: eb46                     jmp 0x10f699b
010f6955: ffd7                     call edi
010f6957: 50                       push eax
010f6958: 8bd3                     mov edx, ebx
010f695a: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f6960: ffd7                     call edi
010f6962: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f6965: 50                       push eax
010f6966: 8d8de0feffff             lea ecx, [ebp - 0x120]
010f696c: ffd7                     call edi
010f696e: 8b1dc0114000             mov ebx, dword ptr [0x4011c0]
010f6974: 50                       push eax
010f6975: 8d8560ffffff             lea eax, [ebp - 0xa0]
010f697b: 50                       push eax
010f697c: ffd3                     call ebx
010f697e: 8d8dd0feffff             lea ecx, [ebp - 0x130]
010f6984: 50                       push eax
010f6985: 8d9550ffffff             lea edx, [ebp - 0xb0]
010f698b: 51                       push ecx
010f698c: 52                       push edx
010f698d: ff1504104000             call dword ptr [0x401004]
010f6993: 50                       push eax
010f6994: 8d8540ffffff             lea eax, [ebp - 0xc0]
010f699a: 50                       push eax
010f699b: ffd3                     call ebx
010f699d: 8bd0                     mov edx, eax
010f699f: 8d4d80                   lea ecx, [ebp - 0x80]
010f69a2: ff1518104000             call dword ptr [0x401018]
010f69a8: 8d4d80                   lea ecx, [ebp - 0x80]
010f69ab: 8bd6                     mov edx, esi
010f69ad: 51                       push ecx
010f69ae: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f69b4: ffd7                     call edi
010f69b6: 8d9560ffffff             lea edx, [ebp - 0xa0]
010f69bc: 50                       push eax
010f69bd: 52                       push edx
010f69be: ff1570124000             call dword ptr [0x401270]
010f69c4: 8bd0                     mov edx, eax
010f69c6: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010f69cc: ff1518104000             call dword ptr [0x401018]
010f69d2: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010f69d8: 8d4580                   lea eax, [ebp - 0x80]
010f69db: 68a8741801               push 0x11874a8
010f69e0: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010f69e6: 50                       push eax
010f69e7: 51                       push ecx
010f69e8: ffd6                     call esi
010f69ea: 8bd0                     mov edx, eax
010f69ec: 8d4dc0                   lea ecx, [ebp - 0x40]
010f69ef: ff1518104000             call dword ptr [0x401018]
010f69f5: 8d9570ffffff             lea edx, [ebp - 0x90]
010f69fb: 68a8741801               push 0x11874a8
010f6a00: 8d8560ffffff             lea eax, [ebp - 0xa0]
010f6a06: 52                       push edx
010f6a07: 50                       push eax
010f6a08: ffd6                     call esi
010f6a0a: 8bd0                     mov edx, eax
010f6a0c: 8d4da0                   lea ecx, [ebp - 0x60]
010f6a0f: ff1518104000             call dword ptr [0x401018]
010f6a15: 8d4dc0                   lea ecx, [ebp - 0x40]
010f6a18: 8d9560ffffff             lea edx, [ebp - 0xa0]
010f6a1e: 51                       push ecx
010f6a1f: 52                       push edx
010f6a20: e84b0b0000               call 0x10f7570
010f6a25: 8d45a0                   lea eax, [ebp - 0x60]
010f6a28: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f6a2e: 50                       push eax
010f6a2f: 51                       push ecx
010f6a30: e82b1d0000               call 0x10f8760
010f6a35: 8d55c0                   lea edx, [ebp - 0x40]
010f6a38: 8d8530ffffff             lea eax, [ebp - 0xd0]
010f6a3e: 52                       push edx
010f6a3f: 50                       push eax
010f6a40: e8eb130000               call 0x10f7e30
010f6a45: 8d4da0                   lea ecx, [ebp - 0x60]
010f6a48: 8d9520ffffff             lea edx, [ebp - 0xe0]
010f6a4e: 51                       push ecx
010f6a4f: 52                       push edx
010f6a50: e84ba5fbff               call 0x10b0fa0
010f6a55: 8d8560ffffff             lea eax, [ebp - 0xa0]
010f6a5b: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f6a61: 50                       push eax
010f6a62: 8d9540ffffff             lea edx, [ebp - 0xc0]
010f6a68: 51                       push ecx
010f6a69: 52                       push edx
010f6a6a: ffd6                     call esi
010f6a6c: 50                       push eax
010f6a6d: 8d8530ffffff             lea eax, [ebp - 0xd0]
010f6a73: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010f6a79: 50                       push eax
010f6a7a: 8d9510ffffff             lea edx, [ebp - 0xf0]
010f6a80: 51                       push ecx
010f6a81: 52                       push edx
010f6a82: ffd6                     call esi
010f6a84: 50                       push eax
010f6a85: 8d8500ffffff             lea eax, [ebp - 0x100]
010f6a8b: 50                       push eax
010f6a8c: ff1504104000             call dword ptr [0x401004]
010f6a92: 8bd0                     mov edx, eax
010f6a94: 8d4de0                   lea ecx, [ebp - 0x20]
010f6a97: ff1518104000             call dword ptr [0x401018]
010f6a9d: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010f6aa3: 8d9530ffffff             lea edx, [ebp - 0xd0]
010f6aa9: 51                       push ecx
010f6aaa: 52                       push edx
010f6aab: 8d8550ffffff             lea eax, [ebp - 0xb0]
010f6ab1: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010f6ab7: 50                       push eax
010f6ab8: 51                       push ecx
010f6ab9: 6a04                     push 4
010f6abb: ff1548104000             call dword ptr [0x401048]
010f6ac1: 83c414                   add esp, 0x14
010f6ac4: 8d55c0                   lea edx, [ebp - 0x40]
010f6ac7: 8d8560ffffff             lea eax, [ebp - 0xa0]
010f6acd: 52                       push edx
010f6ace: 50                       push eax
010f6acf: e89c0a0000               call 0x10f7570
010f6ad4: 8d4da0                   lea ecx, [ebp - 0x60]
010f6ad7: 8d9550ffffff             lea edx, [ebp - 0xb0]
010f6add: 51                       push ecx
010f6ade: 52                       push edx
010f6adf: e84c130000               call 0x10f7e30
010f6ae4: 8d45c0                   lea eax, [ebp - 0x40]
010f6ae7: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010f6aed: 50                       push eax
010f6aee: 51                       push ecx
010f6aef: e83c130000               call 0x10f7e30
010f6af4: 8d55a0                   lea edx, [ebp - 0x60]
010f6af7: 8d8520ffffff             lea eax, [ebp - 0xe0]
010f6afd: 52                       push edx
010f6afe: 50                       push eax
010f6aff: e86c0a0000               call 0x10f7570
010f6b04: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010f6b0a: 8d9550ffffff             lea edx, [ebp - 0xb0]
010f6b10: 51                       push ecx
010f6b11: 8d8540ffffff             lea eax, [ebp - 0xc0]
010f6b17: 52                       push edx
010f6b18: 50                       push eax
010f6b19: ffd6                     call esi
010f6b1b: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010f6b21: 50                       push eax
010f6b22: 8d9520ffffff             lea edx, [ebp - 0xe0]
010f6b28: 51                       push ecx
010f6b29: 8d8510ffffff             lea eax, [ebp - 0xf0]
010f6b2f: 52                       push edx
010f6b30: 50                       push eax
010f6b31: ffd6                     call esi
010f6b33: 8d8d00ffffff             lea ecx, [ebp - 0x100]
010f6b39: 50                       push eax
010f6b3a: 51                       push ecx
010f6b3b: ff1504104000             call dword ptr [0x401004]
010f6b41: 8bd0                     mov edx, eax
010f6b43: 8d4dd0                   lea ecx, [ebp - 0x30]
010f6b46: ff1518104000             call dword ptr [0x401018]
010f6b4c: 8d9520ffffff             lea edx, [ebp - 0xe0]
010f6b52: 8d8530ffffff             lea eax, [ebp - 0xd0]
010f6b58: 52                       push edx
010f6b59: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f6b5f: 50                       push eax
010f6b60: 8d9560ffffff             lea edx, [ebp - 0xa0]
010f6b66: 51                       push ecx
010f6b67: 52                       push edx
010f6b68: 6a04                     push 4
010f6b6a: ff1548104000             call dword ptr [0x401048]
010f6b70: 83c414                   add esp, 0x14
010f6b73: 8d45c0                   lea eax, [ebp - 0x40]
010f6b76: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010f6b7c: 50                       push eax
010f6b7d: 51                       push ecx
010f6b7e: e81da4fbff               call 0x10b0fa0
010f6b83: 8d55a0                   lea edx, [ebp - 0x60]
010f6b86: 8d8550ffffff             lea eax, [ebp - 0xb0]
010f6b8c: 52                       push edx
010f6b8d: 50                       push eax
010f6b8e: e8cd1b0000               call 0x10f8760
010f6b93: 8d4dc0                   lea ecx, [ebp - 0x40]
010f6b96: 8d9530ffffff             lea edx, [ebp - 0xd0]
010f6b9c: 51                       push ecx
010f6b9d: 52                       push edx
010f6b9e: e8bd1b0000               call 0x10f8760
010f6ba3: 8d45a0                   lea eax, [ebp - 0x60]
010f6ba6: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010f6bac: 50                       push eax
010f6bad: 51                       push ecx
010f6bae: e8eda3fbff               call 0x10b0fa0
010f6bb3: 8d9560ffffff             lea edx, [ebp - 0xa0]
010f6bb9: 8d8550ffffff             lea eax, [ebp - 0xb0]
010f6bbf: 52                       push edx
010f6bc0: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010f6bc6: 50                       push eax
010f6bc7: 51                       push ecx
010f6bc8: ffd6                     call esi
010f6bca: 50                       push eax
010f6bcb: 8d9530ffffff             lea edx, [ebp - 0xd0]
010f6bd1: 8d8520ffffff             lea eax, [ebp - 0xe0]
010f6bd7: 52                       push edx
010f6bd8: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010f6bde: 50                       push eax
010f6bdf: 51                       push ecx
010f6be0: ffd6                     call esi
010f6be2: 8d9500ffffff             lea edx, [ebp - 0x100]
010f6be8: 50                       push eax
010f6be9: 52                       push edx
010f6bea: ff1504104000             call dword ptr [0x401004]
010f6bf0: 8bd0                     mov edx, eax
010f6bf2: 8d4db0                   lea ecx, [ebp - 0x50]
010f6bf5: ff1518104000             call dword ptr [0x401018]
010f6bfb: 8d8520ffffff             lea eax, [ebp - 0xe0]
010f6c01: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010f6c07: 50                       push eax
010f6c08: 8d9550ffffff             lea edx, [ebp - 0xb0]
010f6c0e: 51                       push ecx
010f6c0f: 8d8560ffffff             lea eax, [ebp - 0xa0]
010f6c15: 52                       push edx
010f6c16: 50                       push eax
010f6c17: 6a04                     push 4
010f6c19: ff1548104000             call dword ptr [0x401048]
010f6c1f: 83c414                   add esp, 0x14
010f6c22: 8d4dc0                   lea ecx, [ebp - 0x40]
010f6c25: 8d9560ffffff             lea edx, [ebp - 0xa0]
010f6c2b: 51                       push ecx
010f6c2c: 52                       push edx
010f6c2d: e86ea3fbff               call 0x10b0fa0
010f6c32: 8d45a0                   lea eax, [ebp - 0x60]
010f6c35: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f6c3b: 50                       push eax
010f6c3c: 51                       push ecx
010f6c3d: e8ee110000               call 0x10f7e30
010f6c42: 8d55c0                   lea edx, [ebp - 0x40]
010f6c45: 8d8530ffffff             lea eax, [ebp - 0xd0]
010f6c4b: 52                       push edx
010f6c4c: 50                       push eax
010f6c4d: e80e1b0000               call 0x10f8760
010f6c52: 8d4da0                   lea ecx, [ebp - 0x60]
010f6c55: 8d9520ffffff             lea edx, [ebp - 0xe0]
010f6c5b: 51                       push ecx
010f6c5c: 52                       push edx
010f6c5d: e80e090000               call 0x10f7570
010f6c62: 8d8560ffffff             lea eax, [ebp - 0xa0]
010f6c68: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f6c6e: 50                       push eax
010f6c6f: 8d9540ffffff             lea edx, [ebp - 0xc0]
010f6c75: 51                       push ecx
010f6c76: 52                       push edx
010f6c77: ffd6                     call esi
010f6c79: 50                       push eax
010f6c7a: 8d8530ffffff             lea eax, [ebp - 0xd0]
010f6c80: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010f6c86: 50                       push eax
010f6c87: 8d9510ffffff             lea edx, [ebp - 0xf0]
010f6c8d: 51                       push ecx
010f6c8e: 52                       push edx
010f6c8f: ffd6                     call esi
010f6c91: 50                       push eax
010f6c92: 8d8500ffffff             lea eax, [ebp - 0x100]
010f6c98: 50                       push eax
010f6c99: ff1504104000             call dword ptr [0x401004]
010f6c9f: 8bd0                     mov edx, eax
010f6ca1: 8d4d90                   lea ecx, [ebp - 0x70]
010f6ca4: ff1518104000             call dword ptr [0x401018]
010f6caa: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010f6cb0: 8d9530ffffff             lea edx, [ebp - 0xd0]
010f6cb6: 51                       push ecx
010f6cb7: 8d8550ffffff             lea eax, [ebp - 0xb0]
010f6cbd: 52                       push edx
010f6cbe: 50                       push eax
010f6cbf: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010f6cc5: 51                       push ecx
010f6cc6: 6a04                     push 4
010f6cc8: ff1548104000             call dword ptr [0x401048]
010f6cce: 8b5508                   mov edx, dword ptr [ebp + 8]
010f6cd1: 83c414                   add esp, 0x14
010f6cd4: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f6cda: ffd7                     call edi
010f6cdc: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f6cdf: 50                       push eax
010f6ce0: 8d8de0feffff             lea ecx, [ebp - 0x120]
010f6ce6: ffd7                     call edi
010f6ce8: 50                       push eax
010f6ce9: ff150c114000             call dword ptr [0x40110c]
010f6cef: 6685c0                   test ax, ax
010f6cf2: 0f8473020000             je 0x10f6f6b
010f6cf8: dd0560771801             fld qword ptr [0x1187760]
010f6cfe: d9e0                     fchs 
010f6d00: 833d0070180100           cmp dword ptr [0x1187000], 0
010f6d07: 7508                     jne 0x10f6d11
010f6d09: dc3550144000             fdiv qword ptr [0x401450]
010f6d0f: eb11                     jmp 0x10f6d22
010f6d11: ff3554144000             push dword ptr [0x401454]
010f6d17: ff3550144000             push dword ptr [0x401450]
010f6d1d: e8820432ff               call 0x4171a4
010f6d22: 8d95f0feffff             lea edx, [ebp - 0x110]
010f6d28: 8d45a0                   lea eax, [ebp - 0x60]
010f6d2b: 52                       push edx
010f6d2c: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010f6d32: 50                       push eax
010f6d33: 51                       push ecx
010f6d34: c785f0feffff05000000     mov dword ptr [ebp - 0x110], 5
010f6d3e: dd9df8feffff             fstp qword ptr [ebp - 0x108]
010f6d44: ffd6                     call esi
010f6d46: 50                       push eax
010f6d47: 8d55e0                   lea edx, [ebp - 0x20]
010f6d4a: 8d8550ffffff             lea eax, [ebp - 0xb0]
010f6d50: 52                       push edx
010f6d51: 50                       push eax
010f6d52: ffd6                     call esi
010f6d54: 8b4d14                   mov ecx, dword ptr [ebp + 0x14]
010f6d57: 8bd0                     mov edx, eax
010f6d59: ff1520114000             call dword ptr [0x401120]
010f6d5f: 8b0d60771801             mov ecx, dword ptr [0x1187760]
010f6d65: 8b1564771801             mov edx, dword ptr [0x1187764]
010f6d6b: b802000000               mov eax, 2
010f6d70: 6844701801               push 0x1187044
010f6d75: 8985d8feffff             mov dword ptr [ebp - 0x128], eax
010f6d7b: 8985d0feffff             mov dword ptr [ebp - 0x130], eax
010f6d81: 8d8560ffffff             lea eax, [ebp - 0xa0]
010f6d87: 898de8feffff             mov dword ptr [ebp - 0x118], ecx
010f6d8d: 50                       push eax
010f6d8e: 8995ecfeffff             mov dword ptr [ebp - 0x114], edx
010f6d94: c785e0feffff05000000     mov dword ptr [ebp - 0x120], 5
010f6d9e: ff15c0124000             call dword ptr [0x4012c0]
010f6da4: 50                       push eax
010f6da5: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f6dab: 6824701801               push 0x1187024
010f6db0: 51                       push ecx
010f6db1: ffd6                     call esi
010f6db3: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f6db6: 50                       push eax
010f6db7: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f6dbd: ffd7                     call edi
010f6dbf: 8d9540ffffff             lea edx, [ebp - 0xc0]
010f6dc5: 50                       push eax
010f6dc6: 52                       push edx
010f6dc7: ffd3                     call ebx
010f6dc9: 50                       push eax
010f6dca: 8d85e0feffff             lea eax, [ebp - 0x120]
010f6dd0: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010f6dd6: 50                       push eax
010f6dd7: 51                       push ecx
010f6dd8: ffd6                     call esi
010f6dda: 50                       push eax
010f6ddb: 8d95d0feffff             lea edx, [ebp - 0x130]
010f6de1: 8d8520ffffff             lea eax, [ebp - 0xe0]
010f6de7: 52                       push edx
010f6de8: 50                       push eax
010f6de9: ffd3                     call ebx
010f6deb: 8d4da0                   lea ecx, [ebp - 0x60]
010f6dee: 50                       push eax
010f6def: 8d9510ffffff             lea edx, [ebp - 0xf0]
010f6df5: 51                       push ecx
010f6df6: 52                       push edx
010f6df7: ffd6                     call esi
010f6df9: 50                       push eax
010f6dfa: 8d45d0                   lea eax, [ebp - 0x30]
010f6dfd: 8d8d00ffffff             lea ecx, [ebp - 0x100]
010f6e03: 50                       push eax
010f6e04: 51                       push ecx
010f6e05: ffd6                     call esi
010f6e07: 8b4d18                   mov ecx, dword ptr [ebp + 0x18]
010f6e0a: 8bd0                     mov edx, eax
010f6e0c: ff1520114000             call dword ptr [0x401120]
010f6e12: a164771801               mov eax, dword ptr [0x1187764]
010f6e17: 8b1560771801             mov edx, dword ptr [0x1187760]
010f6e1d: 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
010f6e23: 8995e8feffff             mov dword ptr [ebp - 0x118], edx
010f6e29: c785e0feffff05000000     mov dword ptr [ebp - 0x120], 5
010f6e33: b802000000               mov eax, 2
010f6e38: 8b5508                   mov edx, dword ptr [ebp + 8]
010f6e3b: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f6e41: 8985d8feffff             mov dword ptr [ebp - 0x128], eax
010f6e47: 8985d0feffff             mov dword ptr [ebp - 0x130], eax
010f6e4d: ffd7                     call edi
010f6e4f: 50                       push eax
010f6e50: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010f6e56: 6844701801               push 0x1187044
010f6e5b: 51                       push ecx
010f6e5c: ff15c0124000             call dword ptr [0x4012c0]
010f6e62: 50                       push eax
010f6e63: 8d9550ffffff             lea edx, [ebp - 0xb0]
010f6e69: 6824701801               push 0x1187024
010f6e6e: 52                       push edx
010f6e6f: ffd6                     call esi
010f6e71: 50                       push eax
010f6e72: 8d8540ffffff             lea eax, [ebp - 0xc0]
010f6e78: 50                       push eax
010f6e79: ffd3                     call ebx
010f6e7b: 8d8de0feffff             lea ecx, [ebp - 0x120]
010f6e81: 50                       push eax
010f6e82: 8d9530ffffff             lea edx, [ebp - 0xd0]
010f6e88: 51                       push ecx
010f6e89: 52                       push edx
010f6e8a: ffd6                     call esi
010f6e8c: 50                       push eax
010f6e8d: 8d85d0feffff             lea eax, [ebp - 0x130]
010f6e93: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010f6e99: 50                       push eax
010f6e9a: 51                       push ecx
010f6e9b: ffd3                     call ebx
010f6e9d: 50                       push eax
010f6e9e: 8d55a0                   lea edx, [ebp - 0x60]
010f6ea1: 8d8510ffffff             lea eax, [ebp - 0xf0]
010f6ea7: 52                       push edx
010f6ea8: 50                       push eax
010f6ea9: ffd6                     call esi
010f6eab: 8d4db0                   lea ecx, [ebp - 0x50]
010f6eae: 50                       push eax
010f6eaf: 8d9500ffffff             lea edx, [ebp - 0x100]
010f6eb5: 51                       push ecx
010f6eb6: 52                       push edx
010f6eb7: ffd6                     call esi
010f6eb9: 8b4d1c                   mov ecx, dword ptr [ebp + 0x1c]
010f6ebc: 8bd0                     mov edx, eax
010f6ebe: ff1520114000             call dword ptr [0x401120]
010f6ec4: a160771801               mov eax, dword ptr [0x1187760]
010f6ec9: 8b0d64771801             mov ecx, dword ptr [0x1187764]
010f6ecf: 8b5508                   mov edx, dword ptr [ebp + 8]
010f6ed2: 8985d8feffff             mov dword ptr [ebp - 0x128], eax
010f6ed8: 898ddcfeffff             mov dword ptr [ebp - 0x124], ecx
010f6ede: b802000000               mov eax, 2
010f6ee3: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f6ee9: c785d0feffff05000000     mov dword ptr [ebp - 0x130], 5
010f6ef3: 8985c8feffff             mov dword ptr [ebp - 0x138], eax
010f6ef9: 8985c0feffff             mov dword ptr [ebp - 0x140], eax
010f6eff: ffd7                     call edi
010f6f01: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f6f04: 50                       push eax
010f6f05: 8d8de0feffff             lea ecx, [ebp - 0x120]
010f6f0b: ffd7                     call edi
010f6f0d: 8d9560ffffff             lea edx, [ebp - 0xa0]
010f6f13: 50                       push eax
010f6f14: 52                       push edx
010f6f15: ffd3                     call ebx
010f6f17: 50                       push eax
010f6f18: 8d85d0feffff             lea eax, [ebp - 0x130]
010f6f1e: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f6f24: 50                       push eax
010f6f25: 51                       push ecx
010f6f26: ffd6                     call esi
010f6f28: 50                       push eax
010f6f29: 8d95c0feffff             lea edx, [ebp - 0x140]
010f6f2f: 8d8540ffffff             lea eax, [ebp - 0xc0]
010f6f35: 52                       push edx
010f6f36: 50                       push eax
010f6f37: ffd3                     call ebx
010f6f39: 8d4da0                   lea ecx, [ebp - 0x60]
010f6f3c: 50                       push eax
010f6f3d: 51                       push ecx
010f6f3e: 8d9530ffffff             lea edx, [ebp - 0xd0]
010f6f44: 52                       push edx
010f6f45: ffd6                     call esi
010f6f47: 50                       push eax
010f6f48: 8d4590                   lea eax, [ebp - 0x70]
010f6f4b: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010f6f51: 50                       push eax
010f6f52: 51                       push ecx
010f6f53: ffd6                     call esi
010f6f55: 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010f6f58: 8bd0                     mov edx, eax
010f6f5a: ff1520114000             call dword ptr [0x401120]
010f6f60: 9b                       wait 
010f6f61: 686f720f01               push 0x10f726f
010f6f66: e9d2020000               jmp 0x10f723d
010f6f6b: 8b5508                   mov edx, dword ptr [ebp + 8]
010f6f6e: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f6f74: ffd7                     call edi
010f6f76: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f6f79: 50                       push eax
010f6f7a: 8d8de0feffff             lea ecx, [ebp - 0x120]
010f6f80: ffd7                     call edi
010f6f82: 50                       push eax
010f6f83: ff1500104000             call dword ptr [0x401000]
010f6f89: 6685c0                   test ax, ax
010f6f8c: 0f8466020000             je 0x10f71f8
010f6f92: a164771801               mov eax, dword ptr [0x1187764]
010f6f97: 8b1560771801             mov edx, dword ptr [0x1187760]
010f6f9d: 8985dcfeffff             mov dword ptr [ebp - 0x124], eax
010f6fa3: 8995d8feffff             mov dword ptr [ebp - 0x128], edx
010f6fa9: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f6fac: b802000000               mov eax, 2
010f6fb1: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f6fb7: c785d0feffff05000000     mov dword ptr [ebp - 0x130], 5
010f6fc1: 8985c8feffff             mov dword ptr [ebp - 0x138], eax
010f6fc7: 8985c0feffff             mov dword ptr [ebp - 0x140], eax
010f6fcd: ffd7                     call edi
010f6fcf: 8b5508                   mov edx, dword ptr [ebp + 8]
010f6fd2: 50                       push eax
010f6fd3: 8d8de0feffff             lea ecx, [ebp - 0x120]
010f6fd9: ffd7                     call edi
010f6fdb: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010f6fe1: 50                       push eax
010f6fe2: 51                       push ecx
010f6fe3: ffd3                     call ebx
010f6fe5: 50                       push eax
010f6fe6: 8d95d0feffff             lea edx, [ebp - 0x130]
010f6fec: 8d8550ffffff             lea eax, [ebp - 0xb0]
010f6ff2: 52                       push edx
010f6ff3: 50                       push eax
010f6ff4: ffd6                     call esi
010f6ff6: 8d8dc0feffff             lea ecx, [ebp - 0x140]
010f6ffc: 50                       push eax
010f6ffd: 8d9540ffffff             lea edx, [ebp - 0xc0]
010f7003: 51                       push ecx
010f7004: 52                       push edx
010f7005: ffd3                     call ebx
010f7007: 50                       push eax
010f7008: 8d45a0                   lea eax, [ebp - 0x60]
010f700b: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010f7011: 50                       push eax
010f7012: 51                       push ecx
010f7013: ffd6                     call esi
010f7015: 50                       push eax
010f7016: 8d5590                   lea edx, [ebp - 0x70]
010f7019: 8d8520ffffff             lea eax, [ebp - 0xe0]
010f701f: 52                       push edx
010f7020: 50                       push eax
010f7021: ffd6                     call esi
010f7023: 8b4d14                   mov ecx, dword ptr [ebp + 0x14]
010f7026: 8bd0                     mov edx, eax
010f7028: ff1520114000             call dword ptr [0x401120]
010f702e: 8b0d60771801             mov ecx, dword ptr [0x1187760]
010f7034: 8b1564771801             mov edx, dword ptr [0x1187764]
010f703a: b802000000               mov eax, 2
010f703f: 6844701801               push 0x1187044
010f7044: 8985d8feffff             mov dword ptr [ebp - 0x128], eax
010f704a: 8985d0feffff             mov dword ptr [ebp - 0x130], eax
010f7050: 8d8560ffffff             lea eax, [ebp - 0xa0]
010f7056: 898de8feffff             mov dword ptr [ebp - 0x118], ecx
010f705c: 50                       push eax
010f705d: 8995ecfeffff             mov dword ptr [ebp - 0x114], edx
010f7063: c785e0feffff05000000     mov dword ptr [ebp - 0x120], 5
010f706d: ff15c0124000             call dword ptr [0x4012c0]
010f7073: 50                       push eax
010f7074: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f707a: 6824701801               push 0x1187024
010f707f: 51                       push ecx
010f7080: ffd6                     call esi
010f7082: 8b5508                   mov edx, dword ptr [ebp + 8]
010f7085: 50                       push eax
010f7086: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f708c: ffd7                     call edi
010f708e: 8d9540ffffff             lea edx, [ebp - 0xc0]
010f7094: 50                       push eax
010f7095: 52                       push edx
010f7096: ffd3                     call ebx
010f7098: 50                       push eax
010f7099: 8d85e0feffff             lea eax, [ebp - 0x120]
010f709f: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010f70a5: 50                       push eax
010f70a6: 51                       push ecx
010f70a7: ffd6                     call esi
010f70a9: 8d95d0feffff             lea edx, [ebp - 0x130]
010f70af: 50                       push eax
010f70b0: 52                       push edx
010f70b1: 8d8520ffffff             lea eax, [ebp - 0xe0]
010f70b7: 50                       push eax
010f70b8: ffd3                     call ebx
010f70ba: 8d4da0                   lea ecx, [ebp - 0x60]
010f70bd: 50                       push eax
010f70be: 8d9510ffffff             lea edx, [ebp - 0xf0]
010f70c4: 51                       push ecx
010f70c5: 52                       push edx
010f70c6: ffd6                     call esi
010f70c8: 50                       push eax
010f70c9: 8d45d0                   lea eax, [ebp - 0x30]
010f70cc: 8d8d00ffffff             lea ecx, [ebp - 0x100]
010f70d2: 50                       push eax
010f70d3: 51                       push ecx
010f70d4: ffd6                     call esi
010f70d6: 8b4d18                   mov ecx, dword ptr [ebp + 0x18]
010f70d9: 8bd0                     mov edx, eax
010f70db: ff1520114000             call dword ptr [0x401120]
010f70e1: a164771801               mov eax, dword ptr [0x1187764]
010f70e6: 8b1560771801             mov edx, dword ptr [0x1187760]
010f70ec: 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
010f70f2: 8995e8feffff             mov dword ptr [ebp - 0x118], edx
010f70f8: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f70fb: b802000000               mov eax, 2
010f7100: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f7106: c785e0feffff05000000     mov dword ptr [ebp - 0x120], 5
010f7110: 8985d8feffff             mov dword ptr [ebp - 0x128], eax
010f7116: 8985d0feffff             mov dword ptr [ebp - 0x130], eax
010f711c: ffd7                     call edi
010f711e: 50                       push eax
010f711f: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010f7125: 6844701801               push 0x1187044
010f712a: 51                       push ecx
010f712b: ff15c0124000             call dword ptr [0x4012c0]
010f7131: 50                       push eax
010f7132: 8d9550ffffff             lea edx, [ebp - 0xb0]
010f7138: 6824701801               push 0x1187024
010f713d: 52                       push edx
010f713e: ffd6                     call esi
010f7140: 50                       push eax
010f7141: 8d8540ffffff             lea eax, [ebp - 0xc0]
010f7147: 50                       push eax
010f7148: ffd3                     call ebx
010f714a: 8d8de0feffff             lea ecx, [ebp - 0x120]
010f7150: 50                       push eax
010f7151: 8d9530ffffff             lea edx, [ebp - 0xd0]
010f7157: 51                       push ecx
010f7158: 52                       push edx
010f7159: ffd6                     call esi
010f715b: 50                       push eax
010f715c: 8d85d0feffff             lea eax, [ebp - 0x130]
010f7162: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010f7168: 50                       push eax
010f7169: 51                       push ecx
010f716a: ffd3                     call ebx
010f716c: 50                       push eax
010f716d: 8d55a0                   lea edx, [ebp - 0x60]
010f7170: 8d8510ffffff             lea eax, [ebp - 0xf0]
010f7176: 52                       push edx
010f7177: 50                       push eax
010f7178: ffd6                     call esi
010f717a: 8d4db0                   lea ecx, [ebp - 0x50]
010f717d: 50                       push eax
010f717e: 8d9500ffffff             lea edx, [ebp - 0x100]
010f7184: 51                       push ecx
010f7185: 52                       push edx
010f7186: ffd6                     call esi
010f7188: 8b4d1c                   mov ecx, dword ptr [ebp + 0x1c]
010f718b: 8b3d20114000             mov edi, dword ptr [0x401120]
010f7191: 8bd0                     mov edx, eax
010f7193: ffd7                     call edi
010f7195: dd0560771801             fld qword ptr [0x1187760]
010f719b: d9e0                     fchs 
010f719d: 833d0070180100           cmp dword ptr [0x1187000], 0
010f71a4: 7508                     jne 0x10f71ae
010f71a6: dc3550144000             fdiv qword ptr [0x401450]
010f71ac: eb11                     jmp 0x10f71bf
010f71ae: ff3554144000             push dword ptr [0x401454]
010f71b4: ff3550144000             push dword ptr [0x401450]
010f71ba: e8e5ff31ff               call 0x4171a4
010f71bf: 8d85f0feffff             lea eax, [ebp - 0x110]
010f71c5: 8d4da0                   lea ecx, [ebp - 0x60]
010f71c8: 50                       push eax
010f71c9: c785f0feffff05000000     mov dword ptr [ebp - 0x110], 5
010f71d3: 51                       push ecx
010f71d4: dd9df8feffff             fstp qword ptr [ebp - 0x108]
010f71da: 8d9560ffffff             lea edx, [ebp - 0xa0]
010f71e0: 52                       push edx
010f71e1: ffd6                     call esi
010f71e3: 50                       push eax
010f71e4: 8d45e0                   lea eax, [ebp - 0x20]
010f71e7: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f71ed: 50                       push eax
010f71ee: 51                       push ecx
010f71ef: ffd6                     call esi
010f71f1: 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010f71f4: 8bd0                     mov edx, eax
010f71f6: ffd7                     call edi
010f71f8: 9b                       wait 
010f71f9: 686f720f01               push 0x10f726f
010f71fe: eb3d                     jmp 0x10f723d
010f7200: 8d9500ffffff             lea edx, [ebp - 0x100]
010f7206: 8d8510ffffff             lea eax, [ebp - 0xf0]
010f720c: 52                       push edx
010f720d: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010f7213: 50                       push eax
010f7214: 8d9530ffffff             lea edx, [ebp - 0xd0]
010f721a: 51                       push ecx
010f721b: 8d8540ffffff             lea eax, [ebp - 0xc0]
010f7221: 52                       push edx
010f7222: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f7228: 50                       push eax
010f7229: 8d9560ffffff             lea edx, [ebp - 0xa0]
010f722f: 51                       push ecx
010f7230: 52                       push edx
010f7231: 6a07                     push 7
010f7233: ff1548104000             call dword ptr [0x401048]
010f7239: 83c420                   add esp, 0x20
010f723c: c3                       ret 
010f723d: 8b3524104000             mov esi, dword ptr [0x401024]
010f7243: 8d4de0                   lea ecx, [ebp - 0x20]
010f7246: ffd6                     call esi
010f7248: 8d4dd0                   lea ecx, [ebp - 0x30]
010f724b: ffd6                     call esi
010f724d: 8d4dc0                   lea ecx, [ebp - 0x40]
010f7250: ffd6                     call esi
010f7252: 8d4db0                   lea ecx, [ebp - 0x50]
010f7255: ffd6                     call esi
010f7257: 8d4da0                   lea ecx, [ebp - 0x60]
010f725a: ffd6                     call esi
010f725c: 8d4d90                   lea ecx, [ebp - 0x70]
010f725f: ffd6                     call esi
010f7261: 8d4d80                   lea ecx, [ebp - 0x80]
010f7264: ffd6                     call esi
010f7266: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010f726c: ffd6                     call esi
010f726e: c3                       ret 
010f726f: 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
010f7272: 5f                       pop edi
010f7273: 5e                       pop esi
010f7274: 64890d00000000           mov dword ptr fs:[0], ecx
010f727b: 5b                       pop ebx
010f727c: 8be5                     mov esp, ebp
010f727e: 5d                       pop ebp
010f727f: c21c00                   ret 0x1c
010bfcd0: 55                       push ebp
010bfcd1: 8bec                     mov ebp, esp
010bfcd3: 83ec08                   sub esp, 8
010bfcd6: 6886714100               push 0x417186
010bfcdb: 64a100000000             mov eax, dword ptr fs:[0]
010bfce1: 50                       push eax
010bfce2: 64892500000000           mov dword ptr fs:[0], esp
010bfce9: 81ecf4000000             sub esp, 0xf4
010bfcef: 53                       push ebx
010bfcf0: 56                       push esi
010bfcf1: 57                       push edi
010bfcf2: 8965f8                   mov dword ptr [ebp - 8], esp
010bfcf5: c745fcc05b4100           mov dword ptr [ebp - 4], 0x415bc0
010bfcfc: 33c0                     xor eax, eax
010bfcfe: 8d4da0                   lea ecx, [ebp - 0x60]
010bfd01: 8945e0                   mov dword ptr [ebp - 0x20], eax
010bfd04: 8945d0                   mov dword ptr [ebp - 0x30], eax
010bfd07: 8945c0                   mov dword ptr [ebp - 0x40], eax
010bfd0a: 8945b0                   mov dword ptr [ebp - 0x50], eax
010bfd0d: 8945a0                   mov dword ptr [ebp - 0x60], eax
010bfd10: 894590                   mov dword ptr [ebp - 0x70], eax
010bfd13: 894580                   mov dword ptr [ebp - 0x80], eax
010bfd16: 898570ffffff             mov dword ptr [ebp - 0x90], eax
010bfd1c: 898560ffffff             mov dword ptr [ebp - 0xa0], eax
010bfd22: 898550ffffff             mov dword ptr [ebp - 0xb0], eax
010bfd28: 898540ffffff             mov dword ptr [ebp - 0xc0], eax
010bfd2e: 898530ffffff             mov dword ptr [ebp - 0xd0], eax
010bfd34: 898520ffffff             mov dword ptr [ebp - 0xe0], eax
010bfd3a: 898510ffffff             mov dword ptr [ebp - 0xf0], eax
010bfd40: 898500ffffff             mov dword ptr [ebp - 0x100], eax
010bfd46: 8d45b0                   lea eax, [ebp - 0x50]
010bfd49: 50                       push eax
010bfd4a: 8d55c0                   lea edx, [ebp - 0x40]
010bfd4d: 51                       push ecx
010bfd4e: 8b4d10                   mov ecx, dword ptr [ebp + 0x10]
010bfd51: 8d4580                   lea eax, [ebp - 0x80]
010bfd54: 52                       push edx
010bfd55: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010bfd58: 50                       push eax
010bfd59: 8b4508                   mov eax, dword ptr [ebp + 8]
010bfd5c: 51                       push ecx
010bfd5d: 52                       push edx
010bfd5e: 50                       push eax
010bfd5f: e8dc9e0000               call 0x10c9c40
010bfd64: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010bfd6a: 8d4d80                   lea ecx, [ebp - 0x80]
010bfd6d: 51                       push ecx
010bfd6e: 8d9560ffffff             lea edx, [ebp - 0xa0]
010bfd74: 683c781801               push 0x118783c
010bfd79: 52                       push edx
010bfd7a: ffd6                     call esi
010bfd7c: 8b3d18104000             mov edi, dword ptr [0x401018]
010bfd82: 8bd0                     mov edx, eax
010bfd84: 8d4de0                   lea ecx, [ebp - 0x20]
010bfd87: ffd7                     call edi
010bfd89: 8d4580                   lea eax, [ebp - 0x80]
010bfd8c: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010bfd92: 50                       push eax
010bfd93: 68c07b1801               push 0x1187bc0
010bfd98: 51                       push ecx
010bfd99: ffd6                     call esi
010bfd9b: 50                       push eax
010bfd9c: 8d55c0                   lea edx, [ebp - 0x40]
010bfd9f: 8d8550ffffff             lea eax, [ebp - 0xb0]
010bfda5: 52                       push edx
010bfda6: 50                       push eax
010bfda7: ff1504104000             call dword ptr [0x401004]
010bfdad: 8bd0                     mov edx, eax
010bfdaf: 8d4d90                   lea ecx, [ebp - 0x70]
010bfdb2: ffd7                     call edi
010bfdb4: 8d4db0                   lea ecx, [ebp - 0x50]
010bfdb7: 8d55a0                   lea edx, [ebp - 0x60]
010bfdba: 51                       push ecx
010bfdbb: 52                       push edx
010bfdbc: 8d8560ffffff             lea eax, [ebp - 0xa0]
010bfdc2: 68c07b1801               push 0x1187bc0
010bfdc7: 50                       push eax
010bfdc8: ffd6                     call esi
010bfdca: 8b1d70124000             mov ebx, dword ptr [0x401270]
010bfdd0: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010bfdd6: 50                       push eax
010bfdd7: 51                       push ecx
010bfdd8: ffd3                     call ebx
010bfdda: 8bd0                     mov edx, eax
010bfddc: 8d4dd0                   lea ecx, [ebp - 0x30]
010bfddf: ffd7                     call edi
010bfde1: 8d55a0                   lea edx, [ebp - 0x60]
010bfde4: 8d8560ffffff             lea eax, [ebp - 0xa0]
010bfdea: 52                       push edx
010bfdeb: 50                       push eax
010bfdec: ff15c0124000             call dword ptr [0x4012c0]
010bfdf2: 50                       push eax
010bfdf3: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010bfdf9: 683c781801               push 0x118783c
010bfdfe: 51                       push ecx
010bfdff: ffd6                     call esi
010bfe01: 8bd0                     mov edx, eax
010bfe03: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010bfe09: ffd7                     call edi
010bfe0b: 8d55e0                   lea edx, [ebp - 0x20]
010bfe0e: 8d45d0                   lea eax, [ebp - 0x30]
010bfe11: 52                       push edx
010bfe12: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010bfe18: 50                       push eax
010bfe19: 51                       push ecx
010bfe1a: ffd6                     call esi
010bfe1c: 50                       push eax
010bfe1d: 8d5590                   lea edx, [ebp - 0x70]
010bfe20: 8d8570ffffff             lea eax, [ebp - 0x90]
010bfe26: 52                       push edx
010bfe27: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010bfe2d: 50                       push eax
010bfe2e: 51                       push ecx
010bfe2f: ffd6                     call esi
010bfe31: 8d9540ffffff             lea edx, [ebp - 0xc0]
010bfe37: 50                       push eax
010bfe38: 52                       push edx
010bfe39: ffd3                     call ebx
010bfe3b: 50                       push eax
010bfe3c: 8d45d0                   lea eax, [ebp - 0x30]
010bfe3f: 8d4dd0                   lea ecx, [ebp - 0x30]
010bfe42: 50                       push eax
010bfe43: 8d9530ffffff             lea edx, [ebp - 0xd0]
010bfe49: 51                       push ecx
010bfe4a: 52                       push edx
010bfe4b: ffd6                     call esi
010bfe4d: 50                       push eax
010bfe4e: 8d8570ffffff             lea eax, [ebp - 0x90]
010bfe54: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010bfe5a: 50                       push eax
010bfe5b: 8d9520ffffff             lea edx, [ebp - 0xe0]
010bfe61: 51                       push ecx
010bfe62: 52                       push edx
010bfe63: ffd6                     call esi
010bfe65: 50                       push eax
010bfe66: 8d8510ffffff             lea eax, [ebp - 0xf0]
010bfe6c: 50                       push eax
010bfe6d: ffd3                     call ebx
010bfe6f: 8d8d00ffffff             lea ecx, [ebp - 0x100]
010bfe75: 50                       push eax
010bfe76: 51                       push ecx
010bfe77: ff15c0114000             call dword ptr [0x4011c0]
010bfe7d: 8bd0                     mov edx, eax
010bfe7f: b93c781801               mov ecx, 0x118783c
010bfe84: ffd7                     call edi
010bfe86: 8d9510ffffff             lea edx, [ebp - 0xf0]
010bfe8c: 8d8540ffffff             lea eax, [ebp - 0xc0]
010bfe92: 52                       push edx
010bfe93: 50                       push eax
010bfe94: 6a02                     push 2
010bfe96: ff1548104000             call dword ptr [0x401048]
010bfe9c: 83c40c                   add esp, 0xc
010bfe9f: 8d4d90                   lea ecx, [ebp - 0x70]
010bfea2: 8d55d0                   lea edx, [ebp - 0x30]
010bfea5: 8d8560ffffff             lea eax, [ebp - 0xa0]
010bfeab: 51                       push ecx
010bfeac: 52                       push edx
010bfead: 50                       push eax
010bfeae: ffd6                     call esi
010bfeb0: 8d4de0                   lea ecx, [ebp - 0x20]
010bfeb3: 50                       push eax
010bfeb4: 8d9570ffffff             lea edx, [ebp - 0x90]
010bfeba: 51                       push ecx
010bfebb: 8d8550ffffff             lea eax, [ebp - 0xb0]
010bfec1: 52                       push edx
010bfec2: 50                       push eax
010bfec3: ffd6                     call esi
010bfec5: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010bfecb: 50                       push eax
010bfecc: 51                       push ecx
010bfecd: ff1504104000             call dword ptr [0x401004]
010bfed3: 50                       push eax
010bfed4: 8d55d0                   lea edx, [ebp - 0x30]
010bfed7: 8d45d0                   lea eax, [ebp - 0x30]
010bfeda: 52                       push edx
010bfedb: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010bfee1: 50                       push eax
010bfee2: 51                       push ecx
010bfee3: ffd6                     call esi
010bfee5: 50                       push eax
010bfee6: 8d9570ffffff             lea edx, [ebp - 0x90]
010bfeec: 8d8570ffffff             lea eax, [ebp - 0x90]
010bfef2: 52                       push edx
010bfef3: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010bfef9: 50                       push eax
010bfefa: 51                       push ecx
010bfefb: ffd6                     call esi
010bfefd: 8d9510ffffff             lea edx, [ebp - 0xf0]
010bff03: 50                       push eax
010bff04: 52                       push edx
010bff05: ffd3                     call ebx
010bff07: 50                       push eax
010bff08: 8d8500ffffff             lea eax, [ebp - 0x100]
010bff0e: 50                       push eax
010bff0f: ff15c0114000             call dword ptr [0x4011c0]
010bff15: 8bd0                     mov edx, eax
010bff17: b9c07b1801               mov ecx, 0x1187bc0
010bff1c: ffd7                     call edi
010bff1e: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010bff24: ff1524104000             call dword ptr [0x401024]
010bff2a: 68a0ff0b01               push 0x10bffa0
010bff2f: eb3d                     jmp 0x10bff6e
010bff31: 8d8d00ffffff             lea ecx, [ebp - 0x100]
010bff37: 8d9510ffffff             lea edx, [ebp - 0xf0]
010bff3d: 51                       push ecx
010bff3e: 8d8520ffffff             lea eax, [ebp - 0xe0]
010bff44: 52                       push edx
010bff45: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010bff4b: 50                       push eax
010bff4c: 8d9540ffffff             lea edx, [ebp - 0xc0]
010bff52: 51                       push ecx
010bff53: 8d8550ffffff             lea eax, [ebp - 0xb0]
010bff59: 52                       push edx
010bff5a: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010bff60: 50                       push eax
010bff61: 51                       push ecx
010bff62: 6a07                     push 7
010bff64: ff1548104000             call dword ptr [0x401048]
010bff6a: 83c420                   add esp, 0x20
010bff6d: c3                       ret 
010bff6e: 8b3524104000             mov esi, dword ptr [0x401024]
010bff74: 8d4de0                   lea ecx, [ebp - 0x20]
010bff77: ffd6                     call esi
010bff79: 8d4dd0                   lea ecx, [ebp - 0x30]
010bff7c: ffd6                     call esi
010bff7e: 8d4dc0                   lea ecx, [ebp - 0x40]
010bff81: ffd6                     call esi
010bff83: 8d4db0                   lea ecx, [ebp - 0x50]
010bff86: ffd6                     call esi
010bff88: 8d4da0                   lea ecx, [ebp - 0x60]
010bff8b: ffd6                     call esi
010bff8d: 8d4d90                   lea ecx, [ebp - 0x70]
010bff90: ffd6                     call esi
010bff92: 8d4d80                   lea ecx, [ebp - 0x80]
010bff95: ffd6                     call esi
010bff97: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010bff9d: ffd6                     call esi
010bff9f: c3                       ret 
010bffa0: 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
010bffa3: 5f                       pop edi
010bffa4: 5e                       pop esi
010bffa5: 64890d00000000           mov dword ptr fs:[0], ecx
010bffac: 5b                       pop ebx
010bffad: 8be5                     mov esp, ebp
010bffaf: 5d                       pop ebp
010bffb0: c20c00                   ret 0xc
010c0550: 55                       push ebp
010c0551: 8bec                     mov ebp, esp
010c0553: 83ec08                   sub esp, 8
010c0556: 6886714100               push 0x417186
010c055b: 64a100000000             mov eax, dword ptr fs:[0]
010c0561: 50                       push eax
010c0562: 64892500000000           mov dword ptr fs:[0], esp
010c0569: 81ecf4000000             sub esp, 0xf4
010c056f: 53                       push ebx
010c0570: 56                       push esi
010c0571: 57                       push edi
010c0572: 8965f8                   mov dword ptr [ebp - 8], esp
010c0575: c745fcf05b4100           mov dword ptr [ebp - 4], 0x415bf0
010c057c: 33c0                     xor eax, eax
010c057e: 8d4da0                   lea ecx, [ebp - 0x60]
010c0581: 8945e0                   mov dword ptr [ebp - 0x20], eax
010c0584: 8945d0                   mov dword ptr [ebp - 0x30], eax
010c0587: 8945c0                   mov dword ptr [ebp - 0x40], eax
010c058a: 8945b0                   mov dword ptr [ebp - 0x50], eax
010c058d: 8945a0                   mov dword ptr [ebp - 0x60], eax
010c0590: 894590                   mov dword ptr [ebp - 0x70], eax
010c0593: 894580                   mov dword ptr [ebp - 0x80], eax
010c0596: 898570ffffff             mov dword ptr [ebp - 0x90], eax
010c059c: 898560ffffff             mov dword ptr [ebp - 0xa0], eax
010c05a2: 898550ffffff             mov dword ptr [ebp - 0xb0], eax
010c05a8: 898540ffffff             mov dword ptr [ebp - 0xc0], eax
010c05ae: 898530ffffff             mov dword ptr [ebp - 0xd0], eax
010c05b4: 898520ffffff             mov dword ptr [ebp - 0xe0], eax
010c05ba: 898510ffffff             mov dword ptr [ebp - 0xf0], eax
010c05c0: 898500ffffff             mov dword ptr [ebp - 0x100], eax
010c05c6: 8d45b0                   lea eax, [ebp - 0x50]
010c05c9: 50                       push eax
010c05ca: 8d55c0                   lea edx, [ebp - 0x40]
010c05cd: 51                       push ecx
010c05ce: 8b4d10                   mov ecx, dword ptr [ebp + 0x10]
010c05d1: 8d4580                   lea eax, [ebp - 0x80]
010c05d4: 52                       push edx
010c05d5: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010c05d8: 50                       push eax
010c05d9: 8b4508                   mov eax, dword ptr [ebp + 8]
010c05dc: 51                       push ecx
010c05dd: 52                       push edx
010c05de: 50                       push eax
010c05df: e8cc9d0000               call 0x10ca3b0
010c05e4: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010c05ea: 8d4d80                   lea ecx, [ebp - 0x80]
010c05ed: 51                       push ecx
010c05ee: 8d9560ffffff             lea edx, [ebp - 0xa0]
010c05f4: 683c781801               push 0x118783c
010c05f9: 52                       push edx
010c05fa: ffd6                     call esi
010c05fc: 8b3d18104000             mov edi, dword ptr [0x401018]
010c0602: 8bd0                     mov edx, eax
010c0604: 8d4de0                   lea ecx, [ebp - 0x20]
010c0607: ffd7                     call edi
010c0609: 8d4580                   lea eax, [ebp - 0x80]
010c060c: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010c0612: 50                       push eax
010c0613: 68c07b1801               push 0x1187bc0
010c0618: 51                       push ecx
010c0619: ffd6                     call esi
010c061b: 50                       push eax
010c061c: 8d55c0                   lea edx, [ebp - 0x40]
010c061f: 8d8550ffffff             lea eax, [ebp - 0xb0]
010c0625: 52                       push edx
010c0626: 50                       push eax
010c0627: ff1504104000             call dword ptr [0x401004]
010c062d: 8bd0                     mov edx, eax
010c062f: 8d4d90                   lea ecx, [ebp - 0x70]
010c0632: ffd7                     call edi
010c0634: 8d4db0                   lea ecx, [ebp - 0x50]
010c0637: 8d55a0                   lea edx, [ebp - 0x60]
010c063a: 51                       push ecx
010c063b: 52                       push edx
010c063c: 8d8560ffffff             lea eax, [ebp - 0xa0]
010c0642: 68c07b1801               push 0x1187bc0
010c0647: 50                       push eax
010c0648: ffd6                     call esi
010c064a: 8b1d70124000             mov ebx, dword ptr [0x401270]
010c0650: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010c0656: 50                       push eax
010c0657: 51                       push ecx
010c0658: ffd3                     call ebx
010c065a: 8bd0                     mov edx, eax
010c065c: 8d4dd0                   lea ecx, [ebp - 0x30]
010c065f: ffd7                     call edi
010c0661: 8d55a0                   lea edx, [ebp - 0x60]
010c0664: 8d8560ffffff             lea eax, [ebp - 0xa0]
010c066a: 52                       push edx
010c066b: 50                       push eax
010c066c: ff15c0124000             call dword ptr [0x4012c0]
010c0672: 50                       push eax
010c0673: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010c0679: 683c781801               push 0x118783c
010c067e: 51                       push ecx
010c067f: ffd6                     call esi
010c0681: 8bd0                     mov edx, eax
010c0683: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010c0689: ffd7                     call edi
010c068b: 8d55e0                   lea edx, [ebp - 0x20]
010c068e: 8d45d0                   lea eax, [ebp - 0x30]
010c0691: 52                       push edx
010c0692: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010c0698: 50                       push eax
010c0699: 51                       push ecx
010c069a: ffd6                     call esi
010c069c: 50                       push eax
010c069d: 8d5590                   lea edx, [ebp - 0x70]
010c06a0: 8d8570ffffff             lea eax, [ebp - 0x90]
010c06a6: 52                       push edx
010c06a7: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010c06ad: 50                       push eax
010c06ae: 51                       push ecx
010c06af: ffd6                     call esi
010c06b1: 8d9540ffffff             lea edx, [ebp - 0xc0]
010c06b7: 50                       push eax
010c06b8: 52                       push edx
010c06b9: ffd3                     call ebx
010c06bb: 50                       push eax
010c06bc: 8d45d0                   lea eax, [ebp - 0x30]
010c06bf: 8d4dd0                   lea ecx, [ebp - 0x30]
010c06c2: 50                       push eax
010c06c3: 8d9530ffffff             lea edx, [ebp - 0xd0]
010c06c9: 51                       push ecx
010c06ca: 52                       push edx
010c06cb: ffd6                     call esi
010c06cd: 50                       push eax
010c06ce: 8d8570ffffff             lea eax, [ebp - 0x90]
010c06d4: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010c06da: 50                       push eax
010c06db: 8d9520ffffff             lea edx, [ebp - 0xe0]
010c06e1: 51                       push ecx
010c06e2: 52                       push edx
010c06e3: ffd6                     call esi
010c06e5: 50                       push eax
010c06e6: 8d8510ffffff             lea eax, [ebp - 0xf0]
010c06ec: 50                       push eax
010c06ed: ffd3                     call ebx
010c06ef: 8d8d00ffffff             lea ecx, [ebp - 0x100]
010c06f5: 50                       push eax
010c06f6: 51                       push ecx
010c06f7: ff15c0114000             call dword ptr [0x4011c0]
010c06fd: 8bd0                     mov edx, eax
010c06ff: b93c781801               mov ecx, 0x118783c
010c0704: ffd7                     call edi
010c0706: 8d9510ffffff             lea edx, [ebp - 0xf0]
010c070c: 8d8540ffffff             lea eax, [ebp - 0xc0]
010c0712: 52                       push edx
010c0713: 50                       push eax
010c0714: 6a02                     push 2
010c0716: ff1548104000             call dword ptr [0x401048]
010c071c: 83c40c                   add esp, 0xc
010c071f: 8d4d90                   lea ecx, [ebp - 0x70]
010c0722: 8d55d0                   lea edx, [ebp - 0x30]
010c0725: 8d8560ffffff             lea eax, [ebp - 0xa0]
010c072b: 51                       push ecx
010c072c: 52                       push edx
010c072d: 50                       push eax
010c072e: ffd6                     call esi
010c0730: 8d4de0                   lea ecx, [ebp - 0x20]
010c0733: 50                       push eax
010c0734: 8d9570ffffff             lea edx, [ebp - 0x90]
010c073a: 51                       push ecx
010c073b: 8d8550ffffff             lea eax, [ebp - 0xb0]
010c0741: 52                       push edx
010c0742: 50                       push eax
010c0743: ffd6                     call esi
010c0745: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c074b: 50                       push eax
010c074c: 51                       push ecx
010c074d: ff1504104000             call dword ptr [0x401004]
010c0753: 50                       push eax
010c0754: 8d55d0                   lea edx, [ebp - 0x30]
010c0757: 8d45d0                   lea eax, [ebp - 0x30]
010c075a: 52                       push edx
010c075b: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010c0761: 50                       push eax
010c0762: 51                       push ecx
010c0763: ffd6                     call esi
010c0765: 50                       push eax
010c0766: 8d9570ffffff             lea edx, [ebp - 0x90]
010c076c: 8d8570ffffff             lea eax, [ebp - 0x90]
010c0772: 52                       push edx
010c0773: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010c0779: 50                       push eax
010c077a: 51                       push ecx
010c077b: ffd6                     call esi
010c077d: 8d9510ffffff             lea edx, [ebp - 0xf0]
010c0783: 50                       push eax
010c0784: 52                       push edx
010c0785: ffd3                     call ebx
010c0787: 50                       push eax
010c0788: 8d8500ffffff             lea eax, [ebp - 0x100]
010c078e: 50                       push eax
010c078f: ff15c0114000             call dword ptr [0x4011c0]
010c0795: 8bd0                     mov edx, eax
010c0797: b9c07b1801               mov ecx, 0x1187bc0
010c079c: ffd7                     call edi
010c079e: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010c07a4: ff1524104000             call dword ptr [0x401024]
010c07aa: 6820080c01               push 0x10c0820
010c07af: eb3d                     jmp 0x10c07ee
010c07b1: 8d8d00ffffff             lea ecx, [ebp - 0x100]
010c07b7: 8d9510ffffff             lea edx, [ebp - 0xf0]
010c07bd: 51                       push ecx
010c07be: 8d8520ffffff             lea eax, [ebp - 0xe0]
010c07c4: 52                       push edx
010c07c5: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010c07cb: 50                       push eax
010c07cc: 8d9540ffffff             lea edx, [ebp - 0xc0]
010c07d2: 51                       push ecx
010c07d3: 8d8550ffffff             lea eax, [ebp - 0xb0]
010c07d9: 52                       push edx
010c07da: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010c07e0: 50                       push eax
010c07e1: 51                       push ecx
010c07e2: 6a07                     push 7
010c07e4: ff1548104000             call dword ptr [0x401048]
010c07ea: 83c420                   add esp, 0x20
010c07ed: c3                       ret 
010c07ee: 8b3524104000             mov esi, dword ptr [0x401024]
010c07f4: 8d4de0                   lea ecx, [ebp - 0x20]
010c07f7: ffd6                     call esi
010c07f9: 8d4dd0                   lea ecx, [ebp - 0x30]
010c07fc: ffd6                     call esi
010c07fe: 8d4dc0                   lea ecx, [ebp - 0x40]
010c0801: ffd6                     call esi
010c0803: 8d4db0                   lea ecx, [ebp - 0x50]
010c0806: ffd6                     call esi
010c0808: 8d4da0                   lea ecx, [ebp - 0x60]
010c080b: ffd6                     call esi
010c080d: 8d4d90                   lea ecx, [ebp - 0x70]
010c0810: ffd6                     call esi
010c0812: 8d4d80                   lea ecx, [ebp - 0x80]
010c0815: ffd6                     call esi
010c0817: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010c081d: ffd6                     call esi
010c081f: c3                       ret 
010c0820: 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
010c0823: 5f                       pop edi
010c0824: 5e                       pop esi
010c0825: 64890d00000000           mov dword ptr fs:[0], ecx
010c082c: 5b                       pop ebx
010c082d: 8be5                     mov esp, ebp
010c082f: 5d                       pop ebp
010c0830: c20c00                   ret 0xc
010f55e0: 55                       push ebp
010f55e1: 8bec                     mov ebp, esp
010f55e3: 83ec08                   sub esp, 8
010f55e6: 6886714100               push 0x417186
010f55eb: 64a100000000             mov eax, dword ptr fs:[0]
010f55f1: 50                       push eax
010f55f2: 64892500000000           mov dword ptr fs:[0], esp
010f55f9: 81ecf4000000             sub esp, 0xf4
010f55ff: 53                       push ebx
010f5600: 56                       push esi
010f5601: 57                       push edi
010f5602: 8965f8                   mov dword ptr [ebp - 8], esp
010f5605: c745fc085e4100           mov dword ptr [ebp - 4], 0x415e08
010f560c: 33c0                     xor eax, eax
010f560e: 8d4da0                   lea ecx, [ebp - 0x60]
010f5611: 8945e0                   mov dword ptr [ebp - 0x20], eax
010f5614: 8945d0                   mov dword ptr [ebp - 0x30], eax
010f5617: 8945c0                   mov dword ptr [ebp - 0x40], eax
010f561a: 8945b0                   mov dword ptr [ebp - 0x50], eax
010f561d: 8945a0                   mov dword ptr [ebp - 0x60], eax
010f5620: 894590                   mov dword ptr [ebp - 0x70], eax
010f5623: 894580                   mov dword ptr [ebp - 0x80], eax
010f5626: 898570ffffff             mov dword ptr [ebp - 0x90], eax
010f562c: 898560ffffff             mov dword ptr [ebp - 0xa0], eax
010f5632: 898550ffffff             mov dword ptr [ebp - 0xb0], eax
010f5638: 898540ffffff             mov dword ptr [ebp - 0xc0], eax
010f563e: 898530ffffff             mov dword ptr [ebp - 0xd0], eax
010f5644: 898520ffffff             mov dword ptr [ebp - 0xe0], eax
010f564a: 898510ffffff             mov dword ptr [ebp - 0xf0], eax
010f5650: 898500ffffff             mov dword ptr [ebp - 0x100], eax
010f5656: 8d45b0                   lea eax, [ebp - 0x50]
010f5659: 50                       push eax
010f565a: 8d55c0                   lea edx, [ebp - 0x40]
010f565d: 51                       push ecx
010f565e: 8b4d10                   mov ecx, dword ptr [ebp + 0x10]
010f5661: 8d4580                   lea eax, [ebp - 0x80]
010f5664: 52                       push edx
010f5665: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f5668: 50                       push eax
010f5669: 8b4508                   mov eax, dword ptr [ebp + 8]
010f566c: 51                       push ecx
010f566d: 52                       push edx
010f566e: 50                       push eax
010f566f: e87c110000               call 0x10f67f0
010f5674: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010f567a: 8d4d80                   lea ecx, [ebp - 0x80]
010f567d: 51                       push ecx
010f567e: 8d9560ffffff             lea edx, [ebp - 0xa0]
010f5684: 683c781801               push 0x118783c
010f5689: 52                       push edx
010f568a: ffd6                     call esi
010f568c: 8b3d18104000             mov edi, dword ptr [0x401018]
010f5692: 8bd0                     mov edx, eax
010f5694: 8d4de0                   lea ecx, [ebp - 0x20]
010f5697: ffd7                     call edi
010f5699: 8d4580                   lea eax, [ebp - 0x80]
010f569c: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010f56a2: 50                       push eax
010f56a3: 68c07b1801               push 0x1187bc0
010f56a8: 51                       push ecx
010f56a9: ffd6                     call esi
010f56ab: 50                       push eax
010f56ac: 8d55c0                   lea edx, [ebp - 0x40]
010f56af: 8d8550ffffff             lea eax, [ebp - 0xb0]
010f56b5: 52                       push edx
010f56b6: 50                       push eax
010f56b7: ff1504104000             call dword ptr [0x401004]
010f56bd: 8bd0                     mov edx, eax
010f56bf: 8d4d90                   lea ecx, [ebp - 0x70]
010f56c2: ffd7                     call edi
010f56c4: 8d4db0                   lea ecx, [ebp - 0x50]
010f56c7: 8d55a0                   lea edx, [ebp - 0x60]
010f56ca: 51                       push ecx
010f56cb: 52                       push edx
010f56cc: 8d8560ffffff             lea eax, [ebp - 0xa0]
010f56d2: 68c07b1801               push 0x1187bc0
010f56d7: 50                       push eax
010f56d8: ffd6                     call esi
010f56da: 8b1d70124000             mov ebx, dword ptr [0x401270]
010f56e0: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f56e6: 50                       push eax
010f56e7: 51                       push ecx
010f56e8: ffd3                     call ebx
010f56ea: 8bd0                     mov edx, eax
010f56ec: 8d4dd0                   lea ecx, [ebp - 0x30]
010f56ef: ffd7                     call edi
010f56f1: 8d55a0                   lea edx, [ebp - 0x60]
010f56f4: 8d8560ffffff             lea eax, [ebp - 0xa0]
010f56fa: 52                       push edx
010f56fb: 50                       push eax
010f56fc: ff15c0124000             call dword ptr [0x4012c0]
010f5702: 50                       push eax
010f5703: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f5709: 683c781801               push 0x118783c
010f570e: 51                       push ecx
010f570f: ffd6                     call esi
010f5711: 8bd0                     mov edx, eax
010f5713: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010f5719: ffd7                     call edi
010f571b: 8d55e0                   lea edx, [ebp - 0x20]
010f571e: 8d45d0                   lea eax, [ebp - 0x30]
010f5721: 52                       push edx
010f5722: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010f5728: 50                       push eax
010f5729: 51                       push ecx
010f572a: ffd6                     call esi
010f572c: 50                       push eax
010f572d: 8d5590                   lea edx, [ebp - 0x70]
010f5730: 8d8570ffffff             lea eax, [ebp - 0x90]
010f5736: 52                       push edx
010f5737: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f573d: 50                       push eax
010f573e: 51                       push ecx
010f573f: ffd6                     call esi
010f5741: 8d9540ffffff             lea edx, [ebp - 0xc0]
010f5747: 50                       push eax
010f5748: 52                       push edx
010f5749: ffd3                     call ebx
010f574b: 50                       push eax
010f574c: 8d45d0                   lea eax, [ebp - 0x30]
010f574f: 8d4dd0                   lea ecx, [ebp - 0x30]
010f5752: 50                       push eax
010f5753: 8d9530ffffff             lea edx, [ebp - 0xd0]
010f5759: 51                       push ecx
010f575a: 52                       push edx
010f575b: ffd6                     call esi
010f575d: 50                       push eax
010f575e: 8d8570ffffff             lea eax, [ebp - 0x90]
010f5764: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010f576a: 50                       push eax
010f576b: 8d9520ffffff             lea edx, [ebp - 0xe0]
010f5771: 51                       push ecx
010f5772: 52                       push edx
010f5773: ffd6                     call esi
010f5775: 50                       push eax
010f5776: 8d8510ffffff             lea eax, [ebp - 0xf0]
010f577c: 50                       push eax
010f577d: ffd3                     call ebx
010f577f: 8d8d00ffffff             lea ecx, [ebp - 0x100]
010f5785: 50                       push eax
010f5786: 51                       push ecx
010f5787: ff15c0114000             call dword ptr [0x4011c0]
010f578d: 8bd0                     mov edx, eax
010f578f: b93c781801               mov ecx, 0x118783c
010f5794: ffd7                     call edi
010f5796: 8d9510ffffff             lea edx, [ebp - 0xf0]
010f579c: 8d8540ffffff             lea eax, [ebp - 0xc0]
010f57a2: 52                       push edx
010f57a3: 50                       push eax
010f57a4: 6a02                     push 2
010f57a6: ff1548104000             call dword ptr [0x401048]
010f57ac: 83c40c                   add esp, 0xc
010f57af: 8d4d90                   lea ecx, [ebp - 0x70]
010f57b2: 8d55d0                   lea edx, [ebp - 0x30]
010f57b5: 8d8560ffffff             lea eax, [ebp - 0xa0]
010f57bb: 51                       push ecx
010f57bc: 52                       push edx
010f57bd: 50                       push eax
010f57be: ffd6                     call esi
010f57c0: 8d4de0                   lea ecx, [ebp - 0x20]
010f57c3: 50                       push eax
010f57c4: 8d9570ffffff             lea edx, [ebp - 0x90]
010f57ca: 51                       push ecx
010f57cb: 8d8550ffffff             lea eax, [ebp - 0xb0]
010f57d1: 52                       push edx
010f57d2: 50                       push eax
010f57d3: ffd6                     call esi
010f57d5: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010f57db: 50                       push eax
010f57dc: 51                       push ecx
010f57dd: ff1504104000             call dword ptr [0x401004]
010f57e3: 50                       push eax
010f57e4: 8d55d0                   lea edx, [ebp - 0x30]
010f57e7: 8d45d0                   lea eax, [ebp - 0x30]
010f57ea: 52                       push edx
010f57eb: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010f57f1: 50                       push eax
010f57f2: 51                       push ecx
010f57f3: ffd6                     call esi
010f57f5: 50                       push eax
010f57f6: 8d9570ffffff             lea edx, [ebp - 0x90]
010f57fc: 8d8570ffffff             lea eax, [ebp - 0x90]
010f5802: 52                       push edx
010f5803: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010f5809: 50                       push eax
010f580a: 51                       push ecx
010f580b: ffd6                     call esi
010f580d: 8d9510ffffff             lea edx, [ebp - 0xf0]
010f5813: 50                       push eax
010f5814: 52                       push edx
010f5815: ffd3                     call ebx
010f5817: 50                       push eax
010f5818: 8d8500ffffff             lea eax, [ebp - 0x100]
010f581e: 50                       push eax
010f581f: ff15c0114000             call dword ptr [0x4011c0]
010f5825: 8bd0                     mov edx, eax
010f5827: b9c07b1801               mov ecx, 0x1187bc0
010f582c: ffd7                     call edi
010f582e: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010f5834: ff1524104000             call dword ptr [0x401024]
010f583a: 68b0580f01               push 0x10f58b0
010f583f: eb3d                     jmp 0x10f587e
010f5841: 8d8d00ffffff             lea ecx, [ebp - 0x100]
010f5847: 8d9510ffffff             lea edx, [ebp - 0xf0]
010f584d: 51                       push ecx
010f584e: 8d8520ffffff             lea eax, [ebp - 0xe0]
010f5854: 52                       push edx
010f5855: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010f585b: 50                       push eax
010f585c: 8d9540ffffff             lea edx, [ebp - 0xc0]
010f5862: 51                       push ecx
010f5863: 8d8550ffffff             lea eax, [ebp - 0xb0]
010f5869: 52                       push edx
010f586a: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010f5870: 50                       push eax
010f5871: 51                       push ecx
010f5872: 6a07                     push 7
010f5874: ff1548104000             call dword ptr [0x401048]
010f587a: 83c420                   add esp, 0x20
010f587d: c3                       ret 
010f587e: 8b3524104000             mov esi, dword ptr [0x401024]
010f5884: 8d4de0                   lea ecx, [ebp - 0x20]
010f5887: ffd6                     call esi
010f5889: 8d4dd0                   lea ecx, [ebp - 0x30]
010f588c: ffd6                     call esi
010f588e: 8d4dc0                   lea ecx, [ebp - 0x40]
010f5891: ffd6                     call esi
010f5893: 8d4db0                   lea ecx, [ebp - 0x50]
010f5896: ffd6                     call esi
010f5898: 8d4da0                   lea ecx, [ebp - 0x60]
010f589b: ffd6                     call esi
010f589d: 8d4d90                   lea ecx, [ebp - 0x70]
010f58a0: ffd6                     call esi
010f58a2: 8d4d80                   lea ecx, [ebp - 0x80]
010f58a5: ffd6                     call esi
010f58a7: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010f58ad: ffd6                     call esi
010f58af: c3                       ret 
010f58b0: 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
010f58b3: 5f                       pop edi
010f58b4: 5e                       pop esi
010f58b5: 64890d00000000           mov dword ptr fs:[0], ecx
010f58bc: 5b                       pop ebx
010f58bd: 8be5                     mov esp, ebp
010f58bf: 5d                       pop ebp
010f58c0: c20c00                   ret 0xc
