010c6a50: 55                       push ebp
010c6a51: 8bec                     mov ebp, esp
010c6a53: 83ec08                   sub esp, 8
010c6a56: 6886714100               push 0x417186
010c6a5b: 64a100000000             mov eax, dword ptr fs:[0]
010c6a61: 50                       push eax
010c6a62: 64892500000000           mov dword ptr fs:[0], esp
010c6a69: 81ecc4000000             sub esp, 0xc4
010c6a6f: 53                       push ebx
010c6a70: 56                       push esi
010c6a71: 57                       push edi
010c6a72: 8965f8                   mov dword ptr [ebp - 8], esp
010c6a75: c745fc305c4100           mov dword ptr [ebp - 4], 0x415c30
010c6a7c: 8b0d64771801             mov ecx, dword ptr [0x1187764]
010c6a82: a160771801               mov eax, dword ptr [0x1187760]
010c6a87: 8b5508                   mov edx, dword ptr [ebp + 8]
010c6a8a: 33f6                     xor esi, esi
010c6a8c: 898d5cffffff             mov dword ptr [ebp - 0xa4], ecx
010c6a92: bf05000000               mov edi, 5
010c6a97: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c6a9d: 8975e0                   mov dword ptr [ebp - 0x20], esi
010c6aa0: 8975d0                   mov dword ptr [ebp - 0x30], esi
010c6aa3: 8975c0                   mov dword ptr [ebp - 0x40], esi
010c6aa6: 8975b0                   mov dword ptr [ebp - 0x50], esi
010c6aa9: 8975a0                   mov dword ptr [ebp - 0x60], esi
010c6aac: 897590                   mov dword ptr [ebp - 0x70], esi
010c6aaf: 897580                   mov dword ptr [ebp - 0x80], esi
010c6ab2: 89b570ffffff             mov dword ptr [ebp - 0x90], esi
010c6ab8: 89b560ffffff             mov dword ptr [ebp - 0xa0], esi
010c6abe: 89b540ffffff             mov dword ptr [ebp - 0xc0], esi
010c6ac4: 89b530ffffff             mov dword ptr [ebp - 0xd0], esi
010c6aca: 898558ffffff             mov dword ptr [ebp - 0xa8], eax
010c6ad0: 89bd50ffffff             mov dword ptr [ebp - 0xb0], edi
010c6ad6: ff1520104000             call dword ptr [0x401020]
010c6adc: 8b1dc0114000             mov ebx, dword ptr [0x4011c0]
010c6ae2: 50                       push eax
010c6ae3: 8d9550ffffff             lea edx, [ebp - 0xb0]
010c6ae9: 8d45b0                   lea eax, [ebp - 0x50]
010c6aec: 52                       push edx
010c6aed: 50                       push eax
010c6aee: ffd3                     call ebx
010c6af0: 50                       push eax
010c6af1: ff154c124000             call dword ptr [0x40124c]
010c6af7: d9fa                     fsqrt 
010c6af9: 89bd30ffffff             mov dword ptr [ebp - 0xd0], edi
010c6aff: 8b3d18104000             mov edi, dword ptr [0x401018]
010c6b05: 8d9530ffffff             lea edx, [ebp - 0xd0]
010c6b0b: 8d4de0                   lea ecx, [ebp - 0x20]
010c6b0e: dd9d38ffffff             fstp qword ptr [ebp - 0xc8]
010c6b14: ffd7                     call edi
010c6b16: 8b0d60771801             mov ecx, dword ptr [0x1187760]
010c6b1c: 8b1564771801             mov edx, dword ptr [0x1187764]
010c6b22: 898d58ffffff             mov dword ptr [ebp - 0xa8], ecx
010c6b28: 89955cffffff             mov dword ptr [ebp - 0xa4], edx
010c6b2e: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010c6b31: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c6b37: c78550ffffff05000000     mov dword ptr [ebp - 0xb0], 5
010c6b41: ff1520104000             call dword ptr [0x401020]
010c6b47: 50                       push eax
010c6b48: 8d8550ffffff             lea eax, [ebp - 0xb0]
010c6b4e: 8d4db0                   lea ecx, [ebp - 0x50]
010c6b51: 50                       push eax
010c6b52: 51                       push ecx
010c6b53: ffd3                     call ebx
010c6b55: 50                       push eax
010c6b56: ff154c124000             call dword ptr [0x40124c]
010c6b5c: d9fa                     fsqrt 
010c6b5e: 8d9530ffffff             lea edx, [ebp - 0xd0]
010c6b64: 8d4dd0                   lea ecx, [ebp - 0x30]
010c6b67: c78530ffffff05000000     mov dword ptr [ebp - 0xd0], 5
010c6b71: dd9d38ffffff             fstp qword ptr [ebp - 0xc8]
010c6b77: ffd7                     call edi
010c6b79: 8d55e0                   lea edx, [ebp - 0x20]
010c6b7c: 8d45d0                   lea eax, [ebp - 0x30]
010c6b7f: 52                       push edx
010c6b80: 50                       push eax
010c6b81: ff1550114000             call dword ptr [0x401150]
010c6b87: 6685c0                   test ax, ax
010c6b8a: 7449                     je 0x10c6bd5
010c6b8c: 8d9550ffffff             lea edx, [ebp - 0xb0]
010c6b92: b93c781801               mov ecx, 0x118783c
010c6b97: c78558ffffff01000000     mov dword ptr [ebp - 0xa8], 1
010c6ba1: c78550ffffff02000000     mov dword ptr [ebp - 0xb0], 2
010c6bab: ffd7                     call edi
010c6bad: 8d9550ffffff             lea edx, [ebp - 0xb0]
010c6bb3: b9c07b1801               mov ecx, 0x1187bc0
010c6bb8: 89b558ffffff             mov dword ptr [ebp - 0xa8], esi
010c6bbe: c78550ffffff02000000     mov dword ptr [ebp - 0xb0], 2
010c6bc8: ffd7                     call edi
010c6bca: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010c6bd0: e965010000               jmp 0x10c6d3a
010c6bd5: 8b5510                   mov edx, dword ptr [ebp + 0x10]
010c6bd8: 8d4de0                   lea ecx, [ebp - 0x20]
010c6bdb: 51                       push ecx
010c6bdc: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010c6be2: ff1520104000             call dword ptr [0x401020]
010c6be8: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010c6bee: 8d55b0                   lea edx, [ebp - 0x50]
010c6bf1: 50                       push eax
010c6bf2: 52                       push edx
010c6bf3: ffd6                     call esi
010c6bf5: 50                       push eax
010c6bf6: 8d45d0                   lea eax, [ebp - 0x30]
010c6bf9: 8d4de0                   lea ecx, [ebp - 0x20]
010c6bfc: 50                       push eax
010c6bfd: 8d55a0                   lea edx, [ebp - 0x60]
010c6c00: 51                       push ecx
010c6c01: 52                       push edx
010c6c02: ff1504104000             call dword ptr [0x401004]
010c6c08: 50                       push eax
010c6c09: 8d4590                   lea eax, [ebp - 0x70]
010c6c0c: 50                       push eax
010c6c0d: ffd3                     call ebx
010c6c0f: 8bd0                     mov edx, eax
010c6c11: 8d4dc0                   lea ecx, [ebp - 0x40]
010c6c14: ffd7                     call edi
010c6c16: 8d4dc0                   lea ecx, [ebp - 0x40]
010c6c19: 68a8741801               push 0x11874a8
010c6c1e: 8d55b0                   lea edx, [ebp - 0x50]
010c6c21: b802000000               mov eax, 2
010c6c26: 51                       push ecx
010c6c27: 52                       push edx
010c6c28: 898558ffffff             mov dword ptr [ebp - 0xa8], eax
010c6c2e: 898550ffffff             mov dword ptr [ebp - 0xb0], eax
010c6c34: c78538ffffff01000000     mov dword ptr [ebp - 0xc8], 1
010c6c3e: 898530ffffff             mov dword ptr [ebp - 0xd0], eax
010c6c44: 898548ffffff             mov dword ptr [ebp - 0xb8], eax
010c6c4a: 898540ffffff             mov dword ptr [ebp - 0xc0], eax
010c6c50: ffd6                     call esi
010c6c52: 50                       push eax
010c6c53: 8d8550ffffff             lea eax, [ebp - 0xb0]
010c6c59: 8d4da0                   lea ecx, [ebp - 0x60]
010c6c5c: 50                       push eax
010c6c5d: 51                       push ecx
010c6c5e: ff15d0104000             call dword ptr [0x4010d0]
010c6c64: 8d9530ffffff             lea edx, [ebp - 0xd0]
010c6c6a: 50                       push eax
010c6c6b: 52                       push edx
010c6c6c: 8d45c0                   lea eax, [ebp - 0x40]
010c6c6f: 68a8741801               push 0x11874a8
010c6c74: 8d4d90                   lea ecx, [ebp - 0x70]
010c6c77: 50                       push eax
010c6c78: 51                       push ecx
010c6c79: ffd6                     call esi
010c6c7b: 50                       push eax
010c6c7c: 8d9540ffffff             lea edx, [ebp - 0xc0]
010c6c82: 8d4580                   lea eax, [ebp - 0x80]
010c6c85: 52                       push edx
010c6c86: 50                       push eax
010c6c87: ff15d0104000             call dword ptr [0x4010d0]
010c6c8d: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010c6c93: 50                       push eax
010c6c94: 51                       push ecx
010c6c95: ff1570124000             call dword ptr [0x401270]
010c6c9b: 8d9560ffffff             lea edx, [ebp - 0xa0]
010c6ca1: 50                       push eax
010c6ca2: 52                       push edx
010c6ca3: ffd3                     call ebx
010c6ca5: 8bd0                     mov edx, eax
010c6ca7: b93c781801               mov ecx, 0x118783c
010c6cac: ffd7                     call edi
010c6cae: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010c6cb4: ff1524104000             call dword ptr [0x401024]
010c6cba: b802000000               mov eax, 2
010c6cbf: 68a8741801               push 0x11874a8
010c6cc4: 898540ffffff             mov dword ptr [ebp - 0xc0], eax
010c6cca: 898558ffffff             mov dword ptr [ebp - 0xa8], eax
010c6cd0: 898550ffffff             mov dword ptr [ebp - 0xb0], eax
010c6cd6: 8d45c0                   lea eax, [ebp - 0x40]
010c6cd9: c78548ffffff01000000     mov dword ptr [ebp - 0xb8], 1
010c6ce3: 50                       push eax
010c6ce4: 8d4db0                   lea ecx, [ebp - 0x50]
010c6ce7: 51                       push ecx
010c6ce8: ffd6                     call esi
010c6cea: 8d9540ffffff             lea edx, [ebp - 0xc0]
010c6cf0: 50                       push eax
010c6cf1: 52                       push edx
010c6cf2: 8d45c0                   lea eax, [ebp - 0x40]
010c6cf5: 68a8741801               push 0x11874a8
010c6cfa: 8d4da0                   lea ecx, [ebp - 0x60]
010c6cfd: 50                       push eax
010c6cfe: 51                       push ecx
010c6cff: ffd6                     call esi
010c6d01: 50                       push eax
010c6d02: 8d9550ffffff             lea edx, [ebp - 0xb0]
010c6d08: 8d4590                   lea eax, [ebp - 0x70]
010c6d0b: 52                       push edx
010c6d0c: 50                       push eax
010c6d0d: ff15d0104000             call dword ptr [0x4010d0]
010c6d13: 8d4d80                   lea ecx, [ebp - 0x80]
010c6d16: 50                       push eax
010c6d17: 51                       push ecx
010c6d18: ff1570124000             call dword ptr [0x401270]
010c6d1e: 8d9570ffffff             lea edx, [ebp - 0x90]
010c6d24: 50                       push eax
010c6d25: 52                       push edx
010c6d26: ffd3                     call ebx
010c6d28: 8bd0                     mov edx, eax
010c6d2a: b9c07b1801               mov ecx, 0x1187bc0
010c6d2f: ffd7                     call edi
010c6d31: 8d4d80                   lea ecx, [ebp - 0x80]
010c6d34: ff1524104000             call dword ptr [0x401024]
010c6d3a: 6844701801               push 0x1187044
010c6d3f: 8d45b0                   lea eax, [ebp - 0x50]
010c6d42: 6824701801               push 0x1187024
010c6d47: 50                       push eax
010c6d48: ffd6                     call esi
010c6d4a: 8b5508                   mov edx, dword ptr [ebp + 8]
010c6d4d: 50                       push eax
010c6d4e: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010c6d54: ff1520104000             call dword ptr [0x401020]
010c6d5a: 8d4da0                   lea ecx, [ebp - 0x60]
010c6d5d: 50                       push eax
010c6d5e: 51                       push ecx
010c6d5f: ffd3                     call ebx
010c6d61: 50                       push eax
010c6d62: 8d5590                   lea edx, [ebp - 0x70]
010c6d65: 683c781801               push 0x118783c
010c6d6a: 52                       push edx
010c6d6b: ffd6                     call esi
010c6d6d: 8bd0                     mov edx, eax
010c6d6f: b93c781801               mov ecx, 0x118783c
010c6d74: ffd7                     call edi
010c6d76: 6844701801               push 0x1187044
010c6d7b: 8d45b0                   lea eax, [ebp - 0x50]
010c6d7e: 6824701801               push 0x1187024
010c6d83: 50                       push eax
010c6d84: ffd6                     call esi
010c6d86: 8b5508                   mov edx, dword ptr [ebp + 8]
010c6d89: 50                       push eax
010c6d8a: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010c6d90: ff1520104000             call dword ptr [0x401020]
010c6d96: 8d4da0                   lea ecx, [ebp - 0x60]
010c6d99: 50                       push eax
010c6d9a: 51                       push ecx
010c6d9b: ffd3                     call ebx
010c6d9d: 50                       push eax
010c6d9e: 8d5590                   lea edx, [ebp - 0x70]
010c6da1: 68c07b1801               push 0x1187bc0
010c6da6: 52                       push edx
010c6da7: ffd6                     call esi
010c6da9: 8bd0                     mov edx, eax
010c6dab: b9c07b1801               mov ecx, 0x1187bc0
010c6db0: ffd7                     call edi
010c6db2: 9b                       wait 
010c6db3: 68fa6d0c01               push 0x10c6dfa
010c6db8: eb2a                     jmp 0x10c6de4
010c6dba: 8d8560ffffff             lea eax, [ebp - 0xa0]
010c6dc0: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010c6dc6: 50                       push eax
010c6dc7: 8d5580                   lea edx, [ebp - 0x80]
010c6dca: 51                       push ecx
010c6dcb: 8d4590                   lea eax, [ebp - 0x70]
010c6dce: 52                       push edx
010c6dcf: 8d4da0                   lea ecx, [ebp - 0x60]
010c6dd2: 50                       push eax
010c6dd3: 8d55b0                   lea edx, [ebp - 0x50]
010c6dd6: 51                       push ecx
010c6dd7: 52                       push edx
010c6dd8: 6a06                     push 6
010c6dda: ff1548104000             call dword ptr [0x401048]
010c6de0: 83c41c                   add esp, 0x1c
010c6de3: c3                       ret 
010c6de4: 8b3524104000             mov esi, dword ptr [0x401024]
010c6dea: 8d4de0                   lea ecx, [ebp - 0x20]
010c6ded: ffd6                     call esi
010c6def: 8d4dd0                   lea ecx, [ebp - 0x30]
010c6df2: ffd6                     call esi
010c6df4: 8d4dc0                   lea ecx, [ebp - 0x40]
010c6df7: ffd6                     call esi
010c6df9: c3                       ret 
010c6dfa: 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
010c6dfd: 5f                       pop edi
010c6dfe: 5e                       pop esi
010c6dff: 64890d00000000           mov dword ptr fs:[0], ecx
010c6e06: 5b                       pop ebx
010c6e07: 8be5                     mov esp, ebp
010c6e09: 5d                       pop ebp
010c6e0a: c20c00                   ret 0xc
010c6e10: 55                       push ebp
010c6e11: 8bec                     mov ebp, esp
010c6e13: 83ec08                   sub esp, 8
010c6e16: 6886714100               push 0x417186
010c6e1b: 64a100000000             mov eax, dword ptr fs:[0]
010c6e21: 50                       push eax
010c6e22: 64892500000000           mov dword ptr fs:[0], esp
010c6e29: 81ecb4000000             sub esp, 0xb4
010c6e2f: 53                       push ebx
010c6e30: 56                       push esi
010c6e31: 57                       push edi
010c6e32: 8965f8                   mov dword ptr [ebp - 8], esp
010c6e35: c745fc405c4100           mov dword ptr [ebp - 4], 0x415c40
010c6e3c: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010c6e3f: 8b3520104000             mov esi, dword ptr [0x401020]
010c6e45: 33ff                     xor edi, edi
010c6e47: 8d4d80                   lea ecx, [ebp - 0x80]
010c6e4a: 897de0                   mov dword ptr [ebp - 0x20], edi
010c6e4d: 897dd0                   mov dword ptr [ebp - 0x30], edi
010c6e50: 897dc0                   mov dword ptr [ebp - 0x40], edi
010c6e53: 897db0                   mov dword ptr [ebp - 0x50], edi
010c6e56: 897da0                   mov dword ptr [ebp - 0x60], edi
010c6e59: 897d90                   mov dword ptr [ebp - 0x70], edi
010c6e5c: 897d80                   mov dword ptr [ebp - 0x80], edi
010c6e5f: 89bd70ffffff             mov dword ptr [ebp - 0x90], edi
010c6e65: 89bd60ffffff             mov dword ptr [ebp - 0xa0], edi
010c6e6b: 89bd50ffffff             mov dword ptr [ebp - 0xb0], edi
010c6e71: 89bd40ffffff             mov dword ptr [ebp - 0xc0], edi
010c6e77: ffd6                     call esi
010c6e79: 8b5508                   mov edx, dword ptr [ebp + 8]
010c6e7c: 50                       push eax
010c6e7d: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010c6e83: ffd6                     call esi
010c6e85: 8b1dc0114000             mov ebx, dword ptr [0x4011c0]
010c6e8b: 50                       push eax
010c6e8c: 8d45b0                   lea eax, [ebp - 0x50]
010c6e8f: 50                       push eax
010c6e90: ffd3                     call ebx
010c6e92: 50                       push eax
010c6e93: ff154c124000             call dword ptr [0x40124c]
010c6e99: d9ed                     fldln2 
010c6e9b: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010c6ea1: 8d9560ffffff             lea edx, [ebp - 0xa0]
010c6ea7: 51                       push ecx
010c6ea8: b802000000               mov eax, 2
010c6ead: d9c9                     fxch st(1)
010c6eaf: d9f1                     fyl2x 
010c6eb1: 52                       push edx
010c6eb2: 8b5510                   mov edx, dword ptr [ebp + 0x10]
010c6eb5: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010c6ebb: c78540ffffff05000000     mov dword ptr [ebp - 0xc0], 5
010c6ec5: 898568ffffff             mov dword ptr [ebp - 0x98], eax
010c6ecb: 898560ffffff             mov dword ptr [ebp - 0xa0], eax
010c6ed1: dd9d48ffffff             fstp qword ptr [ebp - 0xb8]
010c6ed7: ffd6                     call esi
010c6ed9: 50                       push eax
010c6eda: 8d45a0                   lea eax, [ebp - 0x60]
010c6edd: 50                       push eax
010c6ede: ff15a0114000             call dword ptr [0x4011a0]
010c6ee4: 8d4d90                   lea ecx, [ebp - 0x70]
010c6ee7: 50                       push eax
010c6ee8: 51                       push ecx
010c6ee9: ffd3                     call ebx
010c6eeb: 8b3518104000             mov esi, dword ptr [0x401018]
010c6ef1: 8bd0                     mov edx, eax
010c6ef3: 8d4de0                   lea ecx, [ebp - 0x20]
010c6ef6: ffd6                     call esi
010c6ef8: 68a8741801               push 0x11874a8
010c6efd: 8d55b0                   lea edx, [ebp - 0x50]
010c6f00: 68a8741801               push 0x11874a8
010c6f05: 52                       push edx
010c6f06: ff15a0114000             call dword ptr [0x4011a0]
010c6f0c: 50                       push eax
010c6f0d: 8d45e0                   lea eax, [ebp - 0x20]
010c6f10: 8d4de0                   lea ecx, [ebp - 0x20]
010c6f13: 50                       push eax
010c6f14: 8d55a0                   lea edx, [ebp - 0x60]
010c6f17: 51                       push ecx
010c6f18: 52                       push edx
010c6f19: ff15a0114000             call dword ptr [0x4011a0]
010c6f1f: 50                       push eax
010c6f20: 8d4590                   lea eax, [ebp - 0x70]
010c6f23: 50                       push eax
010c6f24: ff1504104000             call dword ptr [0x401004]
010c6f2a: 8bd0                     mov edx, eax
010c6f2c: 8d4dc0                   lea ecx, [ebp - 0x40]
010c6f2f: ffd6                     call esi
010c6f31: 897d88                   mov dword ptr [ebp - 0x78], edi
010c6f34: c7458002800000           mov dword ptr [ebp - 0x80], 0x8002
010c6f3b: 8d4dc0                   lea ecx, [ebp - 0x40]
010c6f3e: 8d5580                   lea edx, [ebp - 0x80]
010c6f41: 51                       push ecx
010c6f42: 52                       push edx
010c6f43: ff150c114000             call dword ptr [0x40110c]
010c6f49: 6685c0                   test ax, ax
010c6f4c: 8d45c0                   lea eax, [ebp - 0x40]
010c6f4f: 50                       push eax
010c6f50: 7457                     je 0x10c6fa9
010c6f52: 8d4db0                   lea ecx, [ebp - 0x50]
010c6f55: 51                       push ecx
010c6f56: ff15c0124000             call dword ptr [0x4012c0]
010c6f5c: 50                       push eax
010c6f5d: ff154c124000             call dword ptr [0x40124c]
010c6f63: d9fa                     fsqrt 
010c6f65: 8d5580                   lea edx, [ebp - 0x80]
010c6f68: 8d4dd0                   lea ecx, [ebp - 0x30]
010c6f6b: c7458005000000           mov dword ptr [ebp - 0x80], 5
010c6f72: dd5d88                   fstp qword ptr [ebp - 0x78]
010c6f75: ffd6                     call esi
010c6f77: 8d5580                   lea edx, [ebp - 0x80]
010c6f7a: b93c781801               mov ecx, 0x118783c
010c6f7f: 897d88                   mov dword ptr [ebp - 0x78], edi
010c6f82: c7458002000000           mov dword ptr [ebp - 0x80], 2
010c6f89: ffd6                     call esi
010c6f8b: 8d55e0                   lea edx, [ebp - 0x20]
010c6f8e: 8d45d0                   lea eax, [ebp - 0x30]
010c6f91: 52                       push edx
010c6f92: 8d4db0                   lea ecx, [ebp - 0x50]
010c6f95: 50                       push eax
010c6f96: 51                       push ecx
010c6f97: ff1504104000             call dword ptr [0x401004]
010c6f9d: 50                       push eax
010c6f9e: 8d55a0                   lea edx, [ebp - 0x60]
010c6fa1: 68a8741801               push 0x11874a8
010c6fa6: 52                       push edx
010c6fa7: eb3f                     jmp 0x10c6fe8
010c6fa9: ff154c124000             call dword ptr [0x40124c]
010c6faf: d9fa                     fsqrt 
010c6fb1: 8d5580                   lea edx, [ebp - 0x80]
010c6fb4: 8d4dd0                   lea ecx, [ebp - 0x30]
010c6fb7: c7458005000000           mov dword ptr [ebp - 0x80], 5
010c6fbe: dd5d88                   fstp qword ptr [ebp - 0x78]
010c6fc1: ffd6                     call esi
010c6fc3: 8d4dd0                   lea ecx, [ebp - 0x30]
010c6fc6: 8d55b0                   lea edx, [ebp - 0x50]
010c6fc9: 51                       push ecx
010c6fca: 68a8741801               push 0x11874a8
010c6fcf: 52                       push edx
010c6fd0: ffd3                     call ebx
010c6fd2: 8bd0                     mov edx, eax
010c6fd4: b93c781801               mov ecx, 0x118783c
010c6fd9: ffd6                     call esi
010c6fdb: 8d45e0                   lea eax, [ebp - 0x20]
010c6fde: 8d4db0                   lea ecx, [ebp - 0x50]
010c6fe1: 50                       push eax
010c6fe2: 68a8741801               push 0x11874a8
010c6fe7: 51                       push ecx
010c6fe8: ffd3                     call ebx
010c6fea: 8bd0                     mov edx, eax
010c6fec: b9c07b1801               mov ecx, 0x1187bc0
010c6ff1: ffd6                     call esi
010c6ff3: 8b3da0114000             mov edi, dword ptr [0x4011a0]
010c6ff9: 6844701801               push 0x1187044
010c6ffe: 8d55b0                   lea edx, [ebp - 0x50]
010c7001: 6824701801               push 0x1187024
010c7006: 52                       push edx
010c7007: ffd7                     call edi
010c7009: 8b5508                   mov edx, dword ptr [ebp + 8]
010c700c: 50                       push eax
010c700d: 8d4d80                   lea ecx, [ebp - 0x80]
010c7010: ff1520104000             call dword ptr [0x401020]
010c7016: 50                       push eax
010c7017: 8d45a0                   lea eax, [ebp - 0x60]
010c701a: 50                       push eax
010c701b: ffd3                     call ebx
010c701d: 50                       push eax
010c701e: 8d4d90                   lea ecx, [ebp - 0x70]
010c7021: 683c781801               push 0x118783c
010c7026: 51                       push ecx
010c7027: ffd7                     call edi
010c7029: 8bd0                     mov edx, eax
010c702b: b93c781801               mov ecx, 0x118783c
010c7030: ffd6                     call esi
010c7032: 6844701801               push 0x1187044
010c7037: 8d55b0                   lea edx, [ebp - 0x50]
010c703a: 6824701801               push 0x1187024
010c703f: 52                       push edx
010c7040: ffd7                     call edi
010c7042: 8b5508                   mov edx, dword ptr [ebp + 8]
010c7045: 50                       push eax
010c7046: 8d4d80                   lea ecx, [ebp - 0x80]
010c7049: ff1520104000             call dword ptr [0x401020]
010c704f: 50                       push eax
010c7050: 8d45a0                   lea eax, [ebp - 0x60]
010c7053: 50                       push eax
010c7054: ffd3                     call ebx
010c7056: 50                       push eax
010c7057: 8d4d90                   lea ecx, [ebp - 0x70]
010c705a: 68c07b1801               push 0x1187bc0
010c705f: 51                       push ecx
010c7060: ffd7                     call edi
010c7062: 8bd0                     mov edx, eax
010c7064: b9c07b1801               mov ecx, 0x1187bc0
010c7069: ffd6                     call esi
010c706b: 9b                       wait 
010c706c: 68a1700c01               push 0x10c70a1
010c7071: eb18                     jmp 0x10c708b
010c7073: 8d5590                   lea edx, [ebp - 0x70]
010c7076: 8d45a0                   lea eax, [ebp - 0x60]
010c7079: 52                       push edx
010c707a: 8d4db0                   lea ecx, [ebp - 0x50]
010c707d: 50                       push eax
010c707e: 51                       push ecx
010c707f: 6a03                     push 3
010c7081: ff1548104000             call dword ptr [0x401048]
010c7087: 83c410                   add esp, 0x10
010c708a: c3                       ret 
010c708b: 8b3524104000             mov esi, dword ptr [0x401024]
010c7091: 8d4de0                   lea ecx, [ebp - 0x20]
010c7094: ffd6                     call esi
010c7096: 8d4dd0                   lea ecx, [ebp - 0x30]
010c7099: ffd6                     call esi
010c709b: 8d4dc0                   lea ecx, [ebp - 0x40]
010c709e: ffd6                     call esi
010c70a0: c3                       ret 
010c70a1: 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
010c70a4: 5f                       pop edi
010c70a5: 5e                       pop esi
010c70a6: 64890d00000000           mov dword ptr fs:[0], ecx
010c70ad: 5b                       pop ebx
010c70ae: 8be5                     mov esp, ebp
010c70b0: 5d                       pop ebp
010c70b1: c20c00                   ret 0xc
