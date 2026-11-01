010c9c40: 55                       push ebp
010c9c41: 8bec                     mov ebp, esp
010c9c43: 83ec08                   sub esp, 8
010c9c46: 6886714100               push 0x417186
010c9c4b: 64a100000000             mov eax, dword ptr fs:[0]
010c9c51: 50                       push eax
010c9c52: 64892500000000           mov dword ptr fs:[0], esp
010c9c59: 81ec24010000             sub esp, 0x124
010c9c5f: 53                       push ebx
010c9c60: 56                       push esi
010c9c61: 57                       push edi
010c9c62: 8965f8                   mov dword ptr [ebp - 8], esp
010c9c65: c745fc805c4100           mov dword ptr [ebp - 4], 0x415c80
010c9c6c: 8b0d64771801             mov ecx, dword ptr [0x1187764]
010c9c72: 8b5508                   mov edx, dword ptr [ebp + 8]
010c9c75: 8b3520104000             mov esi, dword ptr [0x401020]
010c9c7b: 33c0                     xor eax, eax
010c9c7d: 8945e0                   mov dword ptr [ebp - 0x20], eax
010c9c80: 8945d0                   mov dword ptr [ebp - 0x30], eax
010c9c83: 8945c0                   mov dword ptr [ebp - 0x40], eax
010c9c86: 8945b0                   mov dword ptr [ebp - 0x50], eax
010c9c89: 8945a0                   mov dword ptr [ebp - 0x60], eax
010c9c8c: 894590                   mov dword ptr [ebp - 0x70], eax
010c9c8f: 894580                   mov dword ptr [ebp - 0x80], eax
010c9c92: 898570ffffff             mov dword ptr [ebp - 0x90], eax
010c9c98: 898560ffffff             mov dword ptr [ebp - 0xa0], eax
010c9c9e: 898550ffffff             mov dword ptr [ebp - 0xb0], eax
010c9ca4: 898540ffffff             mov dword ptr [ebp - 0xc0], eax
010c9caa: 898530ffffff             mov dword ptr [ebp - 0xd0], eax
010c9cb0: 898520ffffff             mov dword ptr [ebp - 0xe0], eax
010c9cb6: 898510ffffff             mov dword ptr [ebp - 0xf0], eax
010c9cbc: 898500ffffff             mov dword ptr [ebp - 0x100], eax
010c9cc2: 8985e0feffff             mov dword ptr [ebp - 0x120], eax
010c9cc8: 8985d0feffff             mov dword ptr [ebp - 0x130], eax
010c9cce: a160771801               mov eax, dword ptr [0x1187760]
010c9cd3: 898dfcfeffff             mov dword ptr [ebp - 0x104], ecx
010c9cd9: bb05000000               mov ebx, 5
010c9cde: 8d8de0feffff             lea ecx, [ebp - 0x120]
010c9ce4: 8985f8feffff             mov dword ptr [ebp - 0x108], eax
010c9cea: 899df0feffff             mov dword ptr [ebp - 0x110], ebx
010c9cf0: ffd6                     call esi
010c9cf2: 8b3dc0114000             mov edi, dword ptr [0x4011c0]
010c9cf8: 50                       push eax
010c9cf9: 8d95f0feffff             lea edx, [ebp - 0x110]
010c9cff: 8d8570ffffff             lea eax, [ebp - 0x90]
010c9d05: 52                       push edx
010c9d06: 50                       push eax
010c9d07: ffd7                     call edi
010c9d09: 50                       push eax
010c9d0a: ff154c124000             call dword ptr [0x40124c]
010c9d10: d9fa                     fsqrt 
010c9d12: 899dd0feffff             mov dword ptr [ebp - 0x130], ebx
010c9d18: 8b1d18104000             mov ebx, dword ptr [0x401018]
010c9d1e: 8d95d0feffff             lea edx, [ebp - 0x130]
010c9d24: 8d4db0                   lea ecx, [ebp - 0x50]
010c9d27: dd9dd8feffff             fstp qword ptr [ebp - 0x128]
010c9d2d: ffd3                     call ebx
010c9d2f: 8b0d60771801             mov ecx, dword ptr [0x1187760]
010c9d35: 8b1564771801             mov edx, dword ptr [0x1187764]
010c9d3b: 898df8feffff             mov dword ptr [ebp - 0x108], ecx
010c9d41: 8995fcfeffff             mov dword ptr [ebp - 0x104], edx
010c9d47: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010c9d4a: 8d8de0feffff             lea ecx, [ebp - 0x120]
010c9d50: c785f0feffff05000000     mov dword ptr [ebp - 0x110], 5
010c9d5a: ffd6                     call esi
010c9d5c: 50                       push eax
010c9d5d: 8d85f0feffff             lea eax, [ebp - 0x110]
010c9d63: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010c9d69: 50                       push eax
010c9d6a: 51                       push ecx
010c9d6b: ffd7                     call edi
010c9d6d: 50                       push eax
010c9d6e: ff154c124000             call dword ptr [0x40124c]
010c9d74: d9fa                     fsqrt 
010c9d76: 8d95d0feffff             lea edx, [ebp - 0x130]
010c9d7c: 8d4d90                   lea ecx, [ebp - 0x70]
010c9d7f: c785d0feffff05000000     mov dword ptr [ebp - 0x130], 5
010c9d89: dd9dd8feffff             fstp qword ptr [ebp - 0x128]
010c9d8f: ffd3                     call ebx
010c9d91: 8d55b0                   lea edx, [ebp - 0x50]
010c9d94: 8d4590                   lea eax, [ebp - 0x70]
010c9d97: 52                       push edx
010c9d98: 50                       push eax
010c9d99: ff1550114000             call dword ptr [0x401150]
010c9d9f: 6685c0                   test ax, ax
010c9da2: 7428                     je 0x10c9dcc
010c9da4: 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010c9da7: 8b551c                   mov edx, dword ptr [ebp + 0x1c]
010c9daa: 8b4518                   mov eax, dword ptr [ebp + 0x18]
010c9dad: 51                       push ecx
010c9dae: 8b4d14                   mov ecx, dword ptr [ebp + 0x14]
010c9db1: 52                       push edx
010c9db2: 8b5510                   mov edx, dword ptr [ebp + 0x10]
010c9db5: 50                       push eax
010c9db6: 8b4508                   mov eax, dword ptr [ebp + 8]
010c9db9: 51                       push ecx
010c9dba: 52                       push edx
010c9dbb: 50                       push eax
010c9dbc: e81f040000               call 0x10ca1e0
010c9dc1: 9b                       wait 
010c9dc2: 68cda10c01               push 0x10ca1cd
010c9dc7: e9d7030000               jmp 0x10ca1a3
010c9dcc: 8b5510                   mov edx, dword ptr [ebp + 0x10]
010c9dcf: 68a8741801               push 0x11874a8
010c9dd4: 8d8df0feffff             lea ecx, [ebp - 0x110]
010c9dda: ffd6                     call esi
010c9ddc: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010c9de2: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010c9de8: 50                       push eax
010c9de9: 51                       push ecx
010c9dea: ffd6                     call esi
010c9dec: 8bd0                     mov edx, eax
010c9dee: 8d4d80                   lea ecx, [ebp - 0x80]
010c9df1: ffd3                     call ebx
010c9df3: 8d5580                   lea edx, [ebp - 0x80]
010c9df6: 52                       push edx
010c9df7: ff154c124000             call dword ptr [0x40124c]
010c9dfd: d9ff                     fcos 
010c9dff: 8d95f0feffff             lea edx, [ebp - 0x110]
010c9e05: 8d4da0                   lea ecx, [ebp - 0x60]
010c9e08: c785f0feffff05000000     mov dword ptr [ebp - 0x110], 5
010c9e12: dd9df8feffff             fstp qword ptr [ebp - 0x108]
010c9e18: ffd3                     call ebx
010c9e1a: 8d4580                   lea eax, [ebp - 0x80]
010c9e1d: 50                       push eax
010c9e1e: ff154c124000             call dword ptr [0x40124c]
010c9e24: d9fe                     fsin 
010c9e26: 8d95f0feffff             lea edx, [ebp - 0x110]
010c9e2c: 8d4de0                   lea ecx, [ebp - 0x20]
010c9e2f: c785f0feffff05000000     mov dword ptr [ebp - 0x110], 5
010c9e39: dd9df8feffff             fstp qword ptr [ebp - 0x108]
010c9e3f: ffd3                     call ebx
010c9e41: 8d4d80                   lea ecx, [ebp - 0x80]
010c9e44: 8d55b0                   lea edx, [ebp - 0x50]
010c9e47: 51                       push ecx
010c9e48: 8d8570ffffff             lea eax, [ebp - 0x90]
010c9e4e: 52                       push edx
010c9e4f: 50                       push eax
010c9e50: ffd6                     call esi
010c9e52: 8d4d90                   lea ecx, [ebp - 0x70]
010c9e55: 50                       push eax
010c9e56: 8d55b0                   lea edx, [ebp - 0x50]
010c9e59: 51                       push ecx
010c9e5a: 8d8560ffffff             lea eax, [ebp - 0xa0]
010c9e60: 52                       push edx
010c9e61: 50                       push eax
010c9e62: ff1504104000             call dword ptr [0x401004]
010c9e68: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010c9e6e: 50                       push eax
010c9e6f: 51                       push ecx
010c9e70: ffd7                     call edi
010c9e72: 8bd0                     mov edx, eax
010c9e74: 8d4dd0                   lea ecx, [ebp - 0x30]
010c9e77: ffd3                     call ebx
010c9e79: 8d5580                   lea edx, [ebp - 0x80]
010c9e7c: 8d4590                   lea eax, [ebp - 0x70]
010c9e7f: 52                       push edx
010c9e80: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010c9e86: 50                       push eax
010c9e87: 51                       push ecx
010c9e88: ffd6                     call esi
010c9e8a: 50                       push eax
010c9e8b: 8d5590                   lea edx, [ebp - 0x70]
010c9e8e: 8d45b0                   lea eax, [ebp - 0x50]
010c9e91: 52                       push edx
010c9e92: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010c9e98: 50                       push eax
010c9e99: 51                       push ecx
010c9e9a: ff1504104000             call dword ptr [0x401004]
010c9ea0: 8d9550ffffff             lea edx, [ebp - 0xb0]
010c9ea6: 50                       push eax
010c9ea7: 52                       push edx
010c9ea8: ffd7                     call edi
010c9eaa: 8bd0                     mov edx, eax
010c9eac: 8d4dc0                   lea ecx, [ebp - 0x40]
010c9eaf: ffd3                     call ebx
010c9eb1: 8d45a0                   lea eax, [ebp - 0x60]
010c9eb4: 8d4de0                   lea ecx, [ebp - 0x20]
010c9eb7: 50                       push eax
010c9eb8: 8d55c0                   lea edx, [ebp - 0x40]
010c9ebb: 51                       push ecx
010c9ebc: 52                       push edx
010c9ebd: 8d8570ffffff             lea eax, [ebp - 0x90]
010c9ec3: 50                       push eax
010c9ec4: ffd7                     call edi
010c9ec6: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010c9ecc: 50                       push eax
010c9ecd: 51                       push ecx
010c9ece: ff1504104000             call dword ptr [0x401004]
010c9ed4: 8b4d14                   mov ecx, dword ptr [ebp + 0x14]
010c9ed7: 8b1d20114000             mov ebx, dword ptr [0x401120]
010c9edd: 8bd0                     mov edx, eax
010c9edf: ffd3                     call ebx
010c9ee1: 8b4d18                   mov ecx, dword ptr [ebp + 0x18]
010c9ee4: 8d55e0                   lea edx, [ebp - 0x20]
010c9ee7: ff15a8104000             call dword ptr [0x4010a8]
010c9eed: b802000000               mov eax, 2
010c9ef2: b901000000               mov ecx, 1
010c9ef7: 8985e0feffff             mov dword ptr [ebp - 0x120], eax
010c9efd: 8985f0feffff             mov dword ptr [ebp - 0x110], eax
010c9f03: 8d55a0                   lea edx, [ebp - 0x60]
010c9f06: 898de8feffff             mov dword ptr [ebp - 0x118], ecx
010c9f0c: 898df8feffff             mov dword ptr [ebp - 0x108], ecx
010c9f12: 8d45c0                   lea eax, [ebp - 0x40]
010c9f15: 52                       push edx
010c9f16: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010c9f1c: 50                       push eax
010c9f1d: 51                       push ecx
010c9f1e: ffd7                     call edi
010c9f20: 50                       push eax
010c9f21: 8d55a0                   lea edx, [ebp - 0x60]
010c9f24: 8d45d0                   lea eax, [ebp - 0x30]
010c9f27: 52                       push edx
010c9f28: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010c9f2e: 50                       push eax
010c9f2f: 51                       push ecx
010c9f30: ffd7                     call edi
010c9f32: 8d9550ffffff             lea edx, [ebp - 0xb0]
010c9f38: 50                       push eax
010c9f39: 52                       push edx
010c9f3a: ff1504104000             call dword ptr [0x401004]
010c9f40: 50                       push eax
010c9f41: 8d45e0                   lea eax, [ebp - 0x20]
010c9f44: 8d8de0feffff             lea ecx, [ebp - 0x120]
010c9f4a: 50                       push eax
010c9f4b: 8d95f0feffff             lea edx, [ebp - 0x110]
010c9f51: 51                       push ecx
010c9f52: 8d45d0                   lea eax, [ebp - 0x30]
010c9f55: 52                       push edx
010c9f56: 8d4dc0                   lea ecx, [ebp - 0x40]
010c9f59: 50                       push eax
010c9f5a: 8d9540ffffff             lea edx, [ebp - 0xc0]
010c9f60: 51                       push ecx
010c9f61: 52                       push edx
010c9f62: ffd6                     call esi
010c9f64: 50                       push eax
010c9f65: 8d8530ffffff             lea eax, [ebp - 0xd0]
010c9f6b: 50                       push eax
010c9f6c: ffd7                     call edi
010c9f6e: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010c9f74: 50                       push eax
010c9f75: 51                       push ecx
010c9f76: ff1570124000             call dword ptr [0x401270]
010c9f7c: 8d9510ffffff             lea edx, [ebp - 0xf0]
010c9f82: 50                       push eax
010c9f83: 52                       push edx
010c9f84: ffd6                     call esi
010c9f86: 50                       push eax
010c9f87: 8d8500ffffff             lea eax, [ebp - 0x100]
010c9f8d: 50                       push eax
010c9f8e: ff1570124000             call dword ptr [0x401270]
010c9f94: 8b4d1c                   mov ecx, dword ptr [ebp + 0x1c]
010c9f97: 8bd0                     mov edx, eax
010c9f99: ffd3                     call ebx
010c9f9b: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010c9fa1: ff1524104000             call dword ptr [0x401024]
010c9fa7: 8d4da0                   lea ecx, [ebp - 0x60]
010c9faa: 8d55e0                   lea edx, [ebp - 0x20]
010c9fad: 51                       push ecx
010c9fae: 8d45d0                   lea eax, [ebp - 0x30]
010c9fb1: 52                       push edx
010c9fb2: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010c9fb8: 50                       push eax
010c9fb9: 51                       push ecx
010c9fba: ffd7                     call edi
010c9fbc: 8d9560ffffff             lea edx, [ebp - 0xa0]
010c9fc2: 50                       push eax
010c9fc3: 52                       push edx
010c9fc4: ff1570124000             call dword ptr [0x401270]
010c9fca: 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010c9fcd: 8bd0                     mov edx, eax
010c9fcf: ffd3                     call ebx
010c9fd1: 8d4590                   lea eax, [ebp - 0x70]
010c9fd4: 8d4db0                   lea ecx, [ebp - 0x50]
010c9fd7: 50                       push eax
010c9fd8: 8d9570ffffff             lea edx, [ebp - 0x90]
010c9fde: 51                       push ecx
010c9fdf: 52                       push edx
010c9fe0: ffd7                     call edi
010c9fe2: 8b5514                   mov edx, dword ptr [ebp + 0x14]
010c9fe5: 50                       push eax
010c9fe6: 8d8df0feffff             lea ecx, [ebp - 0x110]
010c9fec: ff1520104000             call dword ptr [0x401020]
010c9ff2: 50                       push eax
010c9ff3: 8d8560ffffff             lea eax, [ebp - 0xa0]
010c9ff9: 50                       push eax
010c9ffa: ffd6                     call esi
010c9ffc: 8b4d14                   mov ecx, dword ptr [ebp + 0x14]
010c9fff: 8bd0                     mov edx, eax
010ca001: ffd3                     call ebx
010ca003: 8b0d60771801             mov ecx, dword ptr [0x1187760]
010ca009: 8b1564771801             mov edx, dword ptr [0x1187764]
010ca00f: 8d8570ffffff             lea eax, [ebp - 0x90]
010ca015: 6844701801               push 0x1187044
010ca01a: 50                       push eax
010ca01b: 898df8feffff             mov dword ptr [ebp - 0x108], ecx
010ca021: 8995fcfeffff             mov dword ptr [ebp - 0x104], edx
010ca027: c785f0feffff05000000     mov dword ptr [ebp - 0x110], 5
010ca031: ff15c0124000             call dword ptr [0x4012c0]
010ca037: 50                       push eax
010ca038: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010ca03e: 6824701801               push 0x1187024
010ca043: 51                       push ecx
010ca044: ffd6                     call esi
010ca046: 50                       push eax
010ca047: 8d95f0feffff             lea edx, [ebp - 0x110]
010ca04d: 8d45b0                   lea eax, [ebp - 0x50]
010ca050: 52                       push edx
010ca051: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010ca057: 50                       push eax
010ca058: 51                       push ecx
010ca059: ffd6                     call esi
010ca05b: 50                       push eax
010ca05c: 8d5590                   lea edx, [ebp - 0x70]
010ca05f: 8d8540ffffff             lea eax, [ebp - 0xc0]
010ca065: 52                       push edx
010ca066: 50                       push eax
010ca067: ffd6                     call esi
010ca069: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010ca06f: 50                       push eax
010ca070: 51                       push ecx
010ca071: ffd7                     call edi
010ca073: 8b5518                   mov edx, dword ptr [ebp + 0x18]
010ca076: 50                       push eax
010ca077: 8d8de0feffff             lea ecx, [ebp - 0x120]
010ca07d: ff1520104000             call dword ptr [0x401020]
010ca083: 8d9520ffffff             lea edx, [ebp - 0xe0]
010ca089: 50                       push eax
010ca08a: 52                       push edx
010ca08b: ffd6                     call esi
010ca08d: 8b4d18                   mov ecx, dword ptr [ebp + 0x18]
010ca090: 8bd0                     mov edx, eax
010ca092: ffd3                     call ebx
010ca094: a160771801               mov eax, dword ptr [0x1187760]
010ca099: 8b0d64771801             mov ecx, dword ptr [0x1187764]
010ca09f: 8985f8feffff             mov dword ptr [ebp - 0x108], eax
010ca0a5: 8d95f0feffff             lea edx, [ebp - 0x110]
010ca0ab: 898dfcfeffff             mov dword ptr [ebp - 0x104], ecx
010ca0b1: 8d45b0                   lea eax, [ebp - 0x50]
010ca0b4: 52                       push edx
010ca0b5: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010ca0bb: 50                       push eax
010ca0bc: 51                       push ecx
010ca0bd: c785f0feffff05000000     mov dword ptr [ebp - 0x110], 5
010ca0c7: ffd6                     call esi
010ca0c9: 50                       push eax
010ca0ca: 8d5590                   lea edx, [ebp - 0x70]
010ca0cd: 8d8560ffffff             lea eax, [ebp - 0xa0]
010ca0d3: 52                       push edx
010ca0d4: 50                       push eax
010ca0d5: ffd6                     call esi
010ca0d7: 50                       push eax
010ca0d8: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010ca0de: 6844701801               push 0x1187044
010ca0e3: 51                       push ecx
010ca0e4: ff15c0124000             call dword ptr [0x4012c0]
010ca0ea: 50                       push eax
010ca0eb: 8d9540ffffff             lea edx, [ebp - 0xc0]
010ca0f1: 6824701801               push 0x1187024
010ca0f6: 52                       push edx
010ca0f7: ffd6                     call esi
010ca0f9: 50                       push eax
010ca0fa: 8d8530ffffff             lea eax, [ebp - 0xd0]
010ca100: 50                       push eax
010ca101: ffd7                     call edi
010ca103: 8b551c                   mov edx, dword ptr [ebp + 0x1c]
010ca106: 50                       push eax
010ca107: 8d8de0feffff             lea ecx, [ebp - 0x120]
010ca10d: ff1520104000             call dword ptr [0x401020]
010ca113: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010ca119: 50                       push eax
010ca11a: 51                       push ecx
010ca11b: ffd6                     call esi
010ca11d: 8b4d1c                   mov ecx, dword ptr [ebp + 0x1c]
010ca120: 8bd0                     mov edx, eax
010ca122: ffd3                     call ebx
010ca124: 8d55b0                   lea edx, [ebp - 0x50]
010ca127: 8d4590                   lea eax, [ebp - 0x70]
010ca12a: 52                       push edx
010ca12b: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010ca131: 50                       push eax
010ca132: 51                       push ecx
010ca133: ffd7                     call edi
010ca135: 8b7d20                   mov edi, dword ptr [ebp + 0x20]
010ca138: 50                       push eax
010ca139: 8bd7                     mov edx, edi
010ca13b: 8d8df0feffff             lea ecx, [ebp - 0x110]
010ca141: ff1520104000             call dword ptr [0x401020]
010ca147: 8d9560ffffff             lea edx, [ebp - 0xa0]
010ca14d: 50                       push eax
010ca14e: 52                       push edx
010ca14f: ffd6                     call esi
010ca151: 8bd0                     mov edx, eax
010ca153: 8bcf                     mov ecx, edi
010ca155: ffd3                     call ebx
010ca157: 9b                       wait 
010ca158: 68cda10c01               push 0x10ca1cd
010ca15d: eb44                     jmp 0x10ca1a3
010ca15f: 8d8500ffffff             lea eax, [ebp - 0x100]
010ca165: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010ca16b: 50                       push eax
010ca16c: 8d9520ffffff             lea edx, [ebp - 0xe0]
010ca172: 51                       push ecx
010ca173: 8d8530ffffff             lea eax, [ebp - 0xd0]
010ca179: 52                       push edx
010ca17a: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010ca180: 50                       push eax
010ca181: 8d9550ffffff             lea edx, [ebp - 0xb0]
010ca187: 51                       push ecx
010ca188: 8d8560ffffff             lea eax, [ebp - 0xa0]
010ca18e: 52                       push edx
010ca18f: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010ca195: 50                       push eax
010ca196: 51                       push ecx
010ca197: 6a08                     push 8
010ca199: ff1548104000             call dword ptr [0x401048]
010ca19f: 83c424                   add esp, 0x24
010ca1a2: c3                       ret 
010ca1a3: 8b3524104000             mov esi, dword ptr [0x401024]
010ca1a9: 8d4de0                   lea ecx, [ebp - 0x20]
010ca1ac: ffd6                     call esi
010ca1ae: 8d4dd0                   lea ecx, [ebp - 0x30]
010ca1b1: ffd6                     call esi
010ca1b3: 8d4dc0                   lea ecx, [ebp - 0x40]
010ca1b6: ffd6                     call esi
010ca1b8: 8d4db0                   lea ecx, [ebp - 0x50]
010ca1bb: ffd6                     call esi
010ca1bd: 8d4da0                   lea ecx, [ebp - 0x60]
010ca1c0: ffd6                     call esi
010ca1c2: 8d4d90                   lea ecx, [ebp - 0x70]
010ca1c5: ffd6                     call esi
010ca1c7: 8d4d80                   lea ecx, [ebp - 0x80]
010ca1ca: ffd6                     call esi
010ca1cc: c3                       ret 
010ca1cd: 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
010ca1d0: 5f                       pop edi
010ca1d1: 5e                       pop esi
010ca1d2: 64890d00000000           mov dword ptr fs:[0], ecx
010ca1d9: 5b                       pop ebx
010ca1da: 8be5                     mov esp, ebp
010ca1dc: 5d                       pop ebp
010ca1dd: c21c00                   ret 0x1c
010ca1e0: 55                       push ebp
010ca1e1: 8bec                     mov ebp, esp
010ca1e3: 83ec08                   sub esp, 8
010ca1e6: 6886714100               push 0x417186
010ca1eb: 64a100000000             mov eax, dword ptr fs:[0]
010ca1f1: 50                       push eax
010ca1f2: 64892500000000           mov dword ptr fs:[0], esp
010ca1f9: 83ec74                   sub esp, 0x74
010ca1fc: 53                       push ebx
010ca1fd: 56                       push esi
010ca1fe: 57                       push edi
010ca1ff: 8965f8                   mov dword ptr [ebp - 8], esp
010ca202: c745fc905c4100           mov dword ptr [ebp - 4], 0x415c90
010ca209: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010ca20c: 8b3520104000             mov esi, dword ptr [0x401020]
010ca212: 33c0                     xor eax, eax
010ca214: 68a8741801               push 0x11874a8
010ca219: 8d4d90                   lea ecx, [ebp - 0x70]
010ca21c: 8945e0                   mov dword ptr [ebp - 0x20], eax
010ca21f: 8945d0                   mov dword ptr [ebp - 0x30], eax
010ca222: 8945c0                   mov dword ptr [ebp - 0x40], eax
010ca225: 8945b0                   mov dword ptr [ebp - 0x50], eax
010ca228: 8945a0                   mov dword ptr [ebp - 0x60], eax
010ca22b: 894590                   mov dword ptr [ebp - 0x70], eax
010ca22e: 894580                   mov dword ptr [ebp - 0x80], eax
010ca231: ffd6                     call esi
010ca233: 8b3da0114000             mov edi, dword ptr [0x4011a0]
010ca239: 50                       push eax
010ca23a: 8d45d0                   lea eax, [ebp - 0x30]
010ca23d: 50                       push eax
010ca23e: ffd7                     call edi
010ca240: 8bd0                     mov edx, eax
010ca242: 8d4de0                   lea ecx, [ebp - 0x20]
010ca245: ff1518104000             call dword ptr [0x401018]
010ca24b: 8d4de0                   lea ecx, [ebp - 0x20]
010ca24e: 51                       push ecx
010ca24f: ff154c124000             call dword ptr [0x40124c]
010ca255: d9ff                     fcos 
010ca257: 8b5d10                   mov ebx, dword ptr [ebp + 0x10]
010ca25a: 8d5590                   lea edx, [ebp - 0x70]
010ca25d: 8bcb                     mov ecx, ebx
010ca25f: c7459005000000           mov dword ptr [ebp - 0x70], 5
010ca266: dd5d98                   fstp qword ptr [ebp - 0x68]
010ca269: ff1520114000             call dword ptr [0x401120]
010ca26f: 8d55e0                   lea edx, [ebp - 0x20]
010ca272: 52                       push edx
010ca273: ff154c124000             call dword ptr [0x40124c]
010ca279: d9fe                     fsin 
010ca27b: 8b4d14                   mov ecx, dword ptr [ebp + 0x14]
010ca27e: 8d5590                   lea edx, [ebp - 0x70]
010ca281: c7459005000000           mov dword ptr [ebp - 0x70], 5
010ca288: dd5d98                   fstp qword ptr [ebp - 0x68]
010ca28b: ff1520114000             call dword ptr [0x401120]
010ca291: 8b5514                   mov edx, dword ptr [ebp + 0x14]
010ca294: 8d4d90                   lea ecx, [ebp - 0x70]
010ca297: ffd6                     call esi
010ca299: 8b4d18                   mov ecx, dword ptr [ebp + 0x18]
010ca29c: 8bd0                     mov edx, eax
010ca29e: ff15a8104000             call dword ptr [0x4010a8]
010ca2a4: 8bd3                     mov edx, ebx
010ca2a6: 8d4d90                   lea ecx, [ebp - 0x70]
010ca2a9: ffd6                     call esi
010ca2ab: 8b4d1c                   mov ecx, dword ptr [ebp + 0x1c]
010ca2ae: 8bd0                     mov edx, eax
010ca2b0: ff15a8104000             call dword ptr [0x4010a8]
010ca2b6: 8bd3                     mov edx, ebx
010ca2b8: 8d4d90                   lea ecx, [ebp - 0x70]
010ca2bb: ffd6                     call esi
010ca2bd: 8bd0                     mov edx, eax
010ca2bf: 8bcb                     mov ecx, ebx
010ca2c1: ff15a8104000             call dword ptr [0x4010a8]
010ca2c7: 8b1dc0124000             mov ebx, dword ptr [0x4012c0]
010ca2cd: 8d45d0                   lea eax, [ebp - 0x30]
010ca2d0: 6844701801               push 0x1187044
010ca2d5: 50                       push eax
010ca2d6: ffd3                     call ebx
010ca2d8: 50                       push eax
010ca2d9: 8d4dc0                   lea ecx, [ebp - 0x40]
010ca2dc: 6824701801               push 0x1187024
010ca2e1: 51                       push ecx
010ca2e2: ffd7                     call edi
010ca2e4: 8b5508                   mov edx, dword ptr [ebp + 8]
010ca2e7: 50                       push eax
010ca2e8: 8d4d90                   lea ecx, [ebp - 0x70]
010ca2eb: ffd6                     call esi
010ca2ed: 8d55b0                   lea edx, [ebp - 0x50]
010ca2f0: 50                       push eax
010ca2f1: 52                       push edx
010ca2f2: ff15c0114000             call dword ptr [0x4011c0]
010ca2f8: 8b5514                   mov edx, dword ptr [ebp + 0x14]
010ca2fb: 50                       push eax
010ca2fc: 8d4d80                   lea ecx, [ebp - 0x80]
010ca2ff: ffd6                     call esi
010ca301: 50                       push eax
010ca302: 8d45a0                   lea eax, [ebp - 0x60]
010ca305: 50                       push eax
010ca306: ffd7                     call edi
010ca308: 8b4d14                   mov ecx, dword ptr [ebp + 0x14]
010ca30b: 8bd0                     mov edx, eax
010ca30d: ff1520114000             call dword ptr [0x401120]
010ca313: 8b5508                   mov edx, dword ptr [ebp + 8]
010ca316: 8d4d90                   lea ecx, [ebp - 0x70]
010ca319: ffd6                     call esi
010ca31b: 50                       push eax
010ca31c: 8d4dd0                   lea ecx, [ebp - 0x30]
010ca31f: 6844701801               push 0x1187044
010ca324: 51                       push ecx
010ca325: ffd3                     call ebx
010ca327: 50                       push eax
010ca328: 8d55c0                   lea edx, [ebp - 0x40]
010ca32b: 6824701801               push 0x1187024
010ca330: 52                       push edx
010ca331: ffd7                     call edi
010ca333: 50                       push eax
010ca334: 8d45b0                   lea eax, [ebp - 0x50]
010ca337: 50                       push eax
010ca338: ff15c0114000             call dword ptr [0x4011c0]
010ca33e: 8b5d18                   mov ebx, dword ptr [ebp + 0x18]
010ca341: 50                       push eax
010ca342: 8bd3                     mov edx, ebx
010ca344: 8d4d80                   lea ecx, [ebp - 0x80]
010ca347: ffd6                     call esi
010ca349: 8d4da0                   lea ecx, [ebp - 0x60]
010ca34c: 50                       push eax
010ca34d: 51                       push ecx
010ca34e: ffd7                     call edi
010ca350: 8bd0                     mov edx, eax
010ca352: 8bcb                     mov ecx, ebx
010ca354: ff1520114000             call dword ptr [0x401120]
010ca35a: 8b7d1c                   mov edi, dword ptr [ebp + 0x1c]
010ca35d: 8d4d90                   lea ecx, [ebp - 0x70]
010ca360: 8bd7                     mov edx, edi
010ca362: ffd6                     call esi
010ca364: 8bd0                     mov edx, eax
010ca366: 8bcf                     mov ecx, edi
010ca368: ff15a8104000             call dword ptr [0x4010a8]
010ca36e: 9b                       wait 
010ca36f: 689ca30c01               push 0x10ca39c
010ca374: eb1c                     jmp 0x10ca392
010ca376: 8d55a0                   lea edx, [ebp - 0x60]
010ca379: 8d45b0                   lea eax, [ebp - 0x50]
010ca37c: 52                       push edx
010ca37d: 8d4dc0                   lea ecx, [ebp - 0x40]
010ca380: 50                       push eax
010ca381: 8d55d0                   lea edx, [ebp - 0x30]
010ca384: 51                       push ecx
010ca385: 52                       push edx
010ca386: 6a04                     push 4
010ca388: ff1548104000             call dword ptr [0x401048]
010ca38e: 83c414                   add esp, 0x14
010ca391: c3                       ret 
010ca392: 8d4de0                   lea ecx, [ebp - 0x20]
010ca395: ff1524104000             call dword ptr [0x401024]
010ca39b: c3                       ret 
010ca39c: 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
010ca39f: 5f                       pop edi
010ca3a0: 5e                       pop esi
010ca3a1: 64890d00000000           mov dword ptr fs:[0], ecx
010ca3a8: 5b                       pop ebx
010ca3a9: 8be5                     mov esp, ebp
010ca3ab: 5d                       pop ebp
010ca3ac: c21800                   ret 0x18
010ca3b0: 55                       push ebp
010ca3b1: 8bec                     mov ebp, esp
010ca3b3: 83ec08                   sub esp, 8
010ca3b6: 6886714100               push 0x417186
010ca3bb: 64a100000000             mov eax, dword ptr fs:[0]
010ca3c1: 50                       push eax
010ca3c2: 64892500000000           mov dword ptr fs:[0], esp
010ca3c9: 81ec2c010000             sub esp, 0x12c
010ca3cf: 53                       push ebx
010ca3d0: 56                       push esi
010ca3d1: 57                       push edi
010ca3d2: 8965f8                   mov dword ptr [ebp - 8], esp
010ca3d5: c745fca05c4100           mov dword ptr [ebp - 4], 0x415ca0
010ca3dc: 8b7508                   mov esi, dword ptr [ebp + 8]
010ca3df: 8b3d20104000             mov edi, dword ptr [0x401020]
010ca3e5: 33c0                     xor eax, eax
010ca3e7: 8bd6                     mov edx, esi
010ca3e9: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010ca3ef: 8945e0                   mov dword ptr [ebp - 0x20], eax
010ca3f2: 8945d0                   mov dword ptr [ebp - 0x30], eax
010ca3f5: 8945c0                   mov dword ptr [ebp - 0x40], eax
010ca3f8: 8945b0                   mov dword ptr [ebp - 0x50], eax
010ca3fb: 8945a0                   mov dword ptr [ebp - 0x60], eax
010ca3fe: 894590                   mov dword ptr [ebp - 0x70], eax
010ca401: 894580                   mov dword ptr [ebp - 0x80], eax
010ca404: 898570ffffff             mov dword ptr [ebp - 0x90], eax
010ca40a: 898560ffffff             mov dword ptr [ebp - 0xa0], eax
010ca410: 898550ffffff             mov dword ptr [ebp - 0xb0], eax
010ca416: 898540ffffff             mov dword ptr [ebp - 0xc0], eax
010ca41c: 898530ffffff             mov dword ptr [ebp - 0xd0], eax
010ca422: 898520ffffff             mov dword ptr [ebp - 0xe0], eax
010ca428: 898510ffffff             mov dword ptr [ebp - 0xf0], eax
010ca42e: 898500ffffff             mov dword ptr [ebp - 0x100], eax
010ca434: 8985f0feffff             mov dword ptr [ebp - 0x110], eax
010ca43a: 8985e0feffff             mov dword ptr [ebp - 0x120], eax
010ca440: 8985d0feffff             mov dword ptr [ebp - 0x130], eax
010ca446: ffd7                     call edi
010ca448: 8b5d0c                   mov ebx, dword ptr [ebp + 0xc]
010ca44b: 50                       push eax
010ca44c: 8bd3                     mov edx, ebx
010ca44e: 8d8d00ffffff             lea ecx, [ebp - 0x100]
010ca454: ffd7                     call edi
010ca456: 50                       push eax
010ca457: ff1550114000             call dword ptr [0x401150]
010ca45d: 6685c0                   test ax, ax
010ca460: 7425                     je 0x10ca487
010ca462: 8b4520                   mov eax, dword ptr [ebp + 0x20]
010ca465: 8b4d1c                   mov ecx, dword ptr [ebp + 0x1c]
010ca468: 8b5518                   mov edx, dword ptr [ebp + 0x18]
010ca46b: 50                       push eax
010ca46c: 8b4514                   mov eax, dword ptr [ebp + 0x14]
010ca46f: 51                       push ecx
010ca470: 8b4d10                   mov ecx, dword ptr [ebp + 0x10]
010ca473: 52                       push edx
010ca474: 50                       push eax
010ca475: 51                       push ecx
010ca476: 56                       push esi
010ca477: e864fdffff               call 0x10ca1e0
010ca47c: 9b                       wait 
010ca47d: 6879ac0c01               push 0x10cac79
010ca482: e9c8070000               jmp 0x10cac4f
010ca487: 8bd3                     mov edx, ebx
010ca489: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010ca48f: ffd7                     call edi
010ca491: 50                       push eax
010ca492: 8bd6                     mov edx, esi
010ca494: 8d8d00ffffff             lea ecx, [ebp - 0x100]
010ca49a: ffd7                     call edi
010ca49c: 8b1dc0114000             mov ebx, dword ptr [0x4011c0]
010ca4a2: 8d9570ffffff             lea edx, [ebp - 0x90]
010ca4a8: 50                       push eax
010ca4a9: 52                       push edx
010ca4aa: ffd3                     call ebx
010ca4ac: 50                       push eax
010ca4ad: ff154c124000             call dword ptr [0x40124c]
010ca4b3: d9ed                     fldln2 
010ca4b5: 8b5510                   mov edx, dword ptr [ebp + 0x10]
010ca4b8: b802000000               mov eax, 2
010ca4bd: 8985f8feffff             mov dword ptr [ebp - 0x108], eax
010ca4c3: 8985f0feffff             mov dword ptr [ebp - 0x110], eax
010ca4c9: d9c9                     fxch st(1)
010ca4cb: d9f1                     fyl2x 
010ca4cd: 8d85d0feffff             lea eax, [ebp - 0x130]
010ca4d3: 8d8df0feffff             lea ecx, [ebp - 0x110]
010ca4d9: 50                       push eax
010ca4da: 51                       push ecx
010ca4db: 8d8de0feffff             lea ecx, [ebp - 0x120]
010ca4e1: c785d0feffff05000000     mov dword ptr [ebp - 0x130], 5
010ca4eb: dd9dd8feffff             fstp qword ptr [ebp - 0x128]
010ca4f1: ffd7                     call edi
010ca4f3: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010ca4f9: 8d9560ffffff             lea edx, [ebp - 0xa0]
010ca4ff: 50                       push eax
010ca500: 52                       push edx
010ca501: ffd6                     call esi
010ca503: 50                       push eax
010ca504: 8d8550ffffff             lea eax, [ebp - 0xb0]
010ca50a: 50                       push eax
010ca50b: ffd3                     call ebx
010ca50d: 8b1d18104000             mov ebx, dword ptr [0x401018]
010ca513: 8bd0                     mov edx, eax
010ca515: 8d4dc0                   lea ecx, [ebp - 0x40]
010ca518: ffd3                     call ebx
010ca51a: 68a8741801               push 0x11874a8
010ca51f: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010ca525: 68a8741801               push 0x11874a8
010ca52a: 51                       push ecx
010ca52b: ffd6                     call esi
010ca52d: 50                       push eax
010ca52e: 8d55c0                   lea edx, [ebp - 0x40]
010ca531: 8d45c0                   lea eax, [ebp - 0x40]
010ca534: 52                       push edx
010ca535: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010ca53b: 50                       push eax
010ca53c: 51                       push ecx
010ca53d: ffd6                     call esi
010ca53f: 8d9550ffffff             lea edx, [ebp - 0xb0]
010ca545: 50                       push eax
010ca546: 52                       push edx
010ca547: ff1504104000             call dword ptr [0x401004]
010ca54d: 50                       push eax
010ca54e: 8d8540ffffff             lea eax, [ebp - 0xc0]
010ca554: 50                       push eax
010ca555: ff153c114000             call dword ptr [0x40113c]
010ca55b: 50                       push eax
010ca55c: ff154c124000             call dword ptr [0x40124c]
010ca562: d9fa                     fsqrt 
010ca564: 8d9510ffffff             lea edx, [ebp - 0xf0]
010ca56a: 8d4da0                   lea ecx, [ebp - 0x60]
010ca56d: c78510ffffff05000000     mov dword ptr [ebp - 0xf0], 5
010ca577: dd9d18ffffff             fstp qword ptr [ebp - 0xe8]
010ca57d: ffd3                     call ebx
010ca57f: 8b5510                   mov edx, dword ptr [ebp + 0x10]
010ca582: 8d4dc0                   lea ecx, [ebp - 0x40]
010ca585: 51                       push ecx
010ca586: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010ca58c: ffd7                     call edi
010ca58e: 8d9570ffffff             lea edx, [ebp - 0x90]
010ca594: 50                       push eax
010ca595: 52                       push edx
010ca596: ffd6                     call esi
010ca598: 8bd0                     mov edx, eax
010ca59a: 8d4de0                   lea ecx, [ebp - 0x20]
010ca59d: ffd3                     call ebx
010ca59f: 8b5510                   mov edx, dword ptr [ebp + 0x10]
010ca5a2: 8d45a0                   lea eax, [ebp - 0x60]
010ca5a5: 50                       push eax
010ca5a6: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010ca5ac: ffd7                     call edi
010ca5ae: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010ca5b4: 50                       push eax
010ca5b5: 51                       push ecx
010ca5b6: ffd6                     call esi
010ca5b8: 8bd0                     mov edx, eax
010ca5ba: 8d4db0                   lea ecx, [ebp - 0x50]
010ca5bd: ffd3                     call ebx
010ca5bf: 8d55c0                   lea edx, [ebp - 0x40]
010ca5c2: 68a8741801               push 0x11874a8
010ca5c7: 8d8570ffffff             lea eax, [ebp - 0x90]
010ca5cd: 52                       push edx
010ca5ce: 50                       push eax
010ca5cf: ff153c114000             call dword ptr [0x40113c]
010ca5d5: 50                       push eax
010ca5d6: ff1550114000             call dword ptr [0x401150]
010ca5dc: 6685c0                   test ax, ax
010ca5df: 0f8484010000             je 0x10ca769
010ca5e5: 8b1dc0124000             mov ebx, dword ptr [0x4012c0]
010ca5eb: 8d4de0                   lea ecx, [ebp - 0x20]
010ca5ee: 8d9570ffffff             lea edx, [ebp - 0x90]
010ca5f4: 51                       push ecx
010ca5f5: 52                       push edx
010ca5f6: ffd3                     call ebx
010ca5f8: 50                       push eax
010ca5f9: ff154c124000             call dword ptr [0x40124c]
010ca5ff: d9ea                     fldl2e 
010ca601: 8d8500ffffff             lea eax, [ebp - 0x100]
010ca607: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010ca60d: 50                       push eax
010ca60e: 8d55e0                   lea edx, [ebp - 0x20]
010ca611: 51                       push ecx
010ca612: 8d8560ffffff             lea eax, [ebp - 0xa0]
010ca618: 52                       push edx
010ca619: 50                       push eax
010ca61a: dec9                     fmulp st(1)
010ca61c: c78500ffffff05000000     mov dword ptr [ebp - 0x100], 5
010ca626: c78518ffffff01000000     mov dword ptr [ebp - 0xe8], 1
010ca630: c78510ffffff02000000     mov dword ptr [ebp - 0xf0], 2
010ca63a: d9c0                     fld st(0)
010ca63c: d9fc                     frndint 
010ca63e: d9c9                     fxch st(1)
010ca640: d8e1                     fsub st(1)
010ca642: d9f0                     f2xm1 
010ca644: d9e8                     fld1 
010ca646: dec1                     faddp st(1)
010ca648: d9fd                     fscale 
010ca64a: ddd9                     fstp st(1)
010ca64c: dd9d08ffffff             fstp qword ptr [ebp - 0xf8]
010ca652: ff1504104000             call dword ptr [0x401004]
010ca658: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010ca65e: 50                       push eax
010ca65f: 51                       push ecx
010ca660: ffd6                     call esi
010ca662: 8b4d14                   mov ecx, dword ptr [ebp + 0x14]
010ca665: 8bd0                     mov edx, eax
010ca667: ff1520114000             call dword ptr [0x401120]
010ca66d: 8d55e0                   lea edx, [ebp - 0x20]
010ca670: 8d8570ffffff             lea eax, [ebp - 0x90]
010ca676: 52                       push edx
010ca677: 50                       push eax
010ca678: ffd3                     call ebx
010ca67a: 50                       push eax
010ca67b: ff154c124000             call dword ptr [0x40124c]
010ca681: d9ea                     fldl2e 
010ca683: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010ca689: 8d55e0                   lea edx, [ebp - 0x20]
010ca68c: 51                       push ecx
010ca68d: 8d8560ffffff             lea eax, [ebp - 0xa0]
010ca693: 52                       push edx
010ca694: 50                       push eax
010ca695: c78510ffffff05000000     mov dword ptr [ebp - 0xf0], 5
010ca69f: dec9                     fmulp st(1)
010ca6a1: d9c0                     fld st(0)
010ca6a3: d9fc                     frndint 
010ca6a5: d9c9                     fxch st(1)
010ca6a7: d8e1                     fsub st(1)
010ca6a9: d9f0                     f2xm1 
010ca6ab: d9e8                     fld1 
010ca6ad: dec1                     faddp st(1)
010ca6af: d9fd                     fscale 
010ca6b1: ddd9                     fstp st(1)
010ca6b3: dd9d18ffffff             fstp qword ptr [ebp - 0xe8]
010ca6b9: ffd6                     call esi
010ca6bb: 8b4d18                   mov ecx, dword ptr [ebp + 0x18]
010ca6be: 8bd0                     mov edx, eax
010ca6c0: ff1520114000             call dword ptr [0x401120]
010ca6c6: 8b5518                   mov edx, dword ptr [ebp + 0x18]
010ca6c9: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010ca6cf: ffd7                     call edi
010ca6d1: 8b4d1c                   mov ecx, dword ptr [ebp + 0x1c]
010ca6d4: 8bd0                     mov edx, eax
010ca6d6: ff15a8104000             call dword ptr [0x4010a8]
010ca6dc: 8d4de0                   lea ecx, [ebp - 0x20]
010ca6df: 8d9570ffffff             lea edx, [ebp - 0x90]
010ca6e5: 51                       push ecx
010ca6e6: 52                       push edx
010ca6e7: ffd3                     call ebx
010ca6e9: 50                       push eax
010ca6ea: ff154c124000             call dword ptr [0x40124c]
010ca6f0: d9ea                     fldl2e 
010ca6f2: 8d8500ffffff             lea eax, [ebp - 0x100]
010ca6f8: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010ca6fe: 50                       push eax
010ca6ff: 8d55e0                   lea edx, [ebp - 0x20]
010ca702: 51                       push ecx
010ca703: 8d8560ffffff             lea eax, [ebp - 0xa0]
010ca709: 52                       push edx
010ca70a: 50                       push eax
010ca70b: dec9                     fmulp st(1)
010ca70d: c78500ffffff05000000     mov dword ptr [ebp - 0x100], 5
010ca717: c78518ffffff01000000     mov dword ptr [ebp - 0xe8], 1
010ca721: c78510ffffff02000000     mov dword ptr [ebp - 0xf0], 2
010ca72b: d9c0                     fld st(0)
010ca72d: d9fc                     frndint 
010ca72f: d9c9                     fxch st(1)
010ca731: d8e1                     fsub st(1)
010ca733: d9f0                     f2xm1 
010ca735: d9e8                     fld1 
010ca737: dec1                     faddp st(1)
010ca739: d9fd                     fscale 
010ca73b: ddd9                     fstp st(1)
010ca73d: dd9d08ffffff             fstp qword ptr [ebp - 0xf8]
010ca743: ff1570124000             call dword ptr [0x401270]
010ca749: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010ca74f: 50                       push eax
010ca750: 51                       push ecx
010ca751: ffd6                     call esi
010ca753: 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010ca756: 8bd0                     mov edx, eax
010ca758: ff1520114000             call dword ptr [0x401120]
010ca75e: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010ca764: e994030000               jmp 0x10caafd
010ca769: 8d55c0                   lea edx, [ebp - 0x40]
010ca76c: 68a8741801               push 0x11874a8
010ca771: 8d8570ffffff             lea eax, [ebp - 0x90]
010ca777: 52                       push edx
010ca778: 50                       push eax
010ca779: ff153c114000             call dword ptr [0x40113c]
010ca77f: 50                       push eax
010ca780: ff150c114000             call dword ptr [0x40110c]
010ca786: 6685c0                   test ax, ax
010ca789: 0f8436010000             je 0x10ca8c5
010ca78f: 8b1dc0124000             mov ebx, dword ptr [0x4012c0]
010ca795: 8d4db0                   lea ecx, [ebp - 0x50]
010ca798: 8d9570ffffff             lea edx, [ebp - 0x90]
010ca79e: 51                       push ecx
010ca79f: 52                       push edx
010ca7a0: ffd3                     call ebx
010ca7a2: 50                       push eax
010ca7a3: ff154c124000             call dword ptr [0x40124c]
010ca7a9: d9ea                     fldl2e 
010ca7ab: 8d45b0                   lea eax, [ebp - 0x50]
010ca7ae: 50                       push eax
010ca7af: dec9                     fmulp st(1)
010ca7b1: d9c0                     fld st(0)
010ca7b3: d9fc                     frndint 
010ca7b5: d9c9                     fxch st(1)
010ca7b7: d8e1                     fsub st(1)
010ca7b9: d9f0                     f2xm1 
010ca7bb: d9e8                     fld1 
010ca7bd: dec1                     faddp st(1)
010ca7bf: d9fd                     fscale 
010ca7c1: ddd9                     fstp st(1)
010ca7c3: dd9dc8feffff             fstp qword ptr [ebp - 0x138]
010ca7c9: ff154c124000             call dword ptr [0x40124c]
010ca7cf: d9ea                     fldl2e 
010ca7d1: 8d9510ffffff             lea edx, [ebp - 0xf0]
010ca7d7: 8d4dd0                   lea ecx, [ebp - 0x30]
010ca7da: c78510ffffff05000000     mov dword ptr [ebp - 0xf0], 5
010ca7e4: dec9                     fmulp st(1)
010ca7e6: d9c0                     fld st(0)
010ca7e8: d9fc                     frndint 
010ca7ea: d9c9                     fxch st(1)
010ca7ec: d8e1                     fsub st(1)
010ca7ee: d9f0                     f2xm1 
010ca7f0: d9e8                     fld1 
010ca7f2: dec1                     faddp st(1)
010ca7f4: d9fd                     fscale 
010ca7f6: ddd9                     fstp st(1)
010ca7f8: dca5c8feffff             fsub qword ptr [ebp - 0x138]
010ca7fe: 833d0070180100           cmp dword ptr [0x1187000], 0
010ca805: 7508                     jne 0x10ca80f
010ca807: dc3550144000             fdiv qword ptr [0x401450]
010ca80d: eb11                     jmp 0x10ca820
010ca80f: ff3554144000             push dword ptr [0x401454]
010ca815: ff3550144000             push dword ptr [0x401450]
010ca81b: e884c934ff               call 0x4171a4
010ca820: dd9d18ffffff             fstp qword ptr [ebp - 0xe8]
010ca826: ff1518104000             call dword ptr [0x401018]
010ca82c: 8d4db0                   lea ecx, [ebp - 0x50]
010ca82f: 8d9570ffffff             lea edx, [ebp - 0x90]
010ca835: 51                       push ecx
010ca836: 52                       push edx
010ca837: ffd3                     call ebx
010ca839: 50                       push eax
010ca83a: ff154c124000             call dword ptr [0x40124c]
010ca840: d9ea                     fldl2e 
010ca842: 8d45b0                   lea eax, [ebp - 0x50]
010ca845: 50                       push eax
010ca846: dec9                     fmulp st(1)
010ca848: d9c0                     fld st(0)
010ca84a: d9fc                     frndint 
010ca84c: d9c9                     fxch st(1)
010ca84e: d8e1                     fsub st(1)
010ca850: d9f0                     f2xm1 
010ca852: d9e8                     fld1 
010ca854: dec1                     faddp st(1)
010ca856: d9fd                     fscale 
010ca858: ddd9                     fstp st(1)
010ca85a: dd9dc8feffff             fstp qword ptr [ebp - 0x138]
010ca860: ff154c124000             call dword ptr [0x40124c]
010ca866: d9ea                     fldl2e 
010ca868: dec9                     fmulp st(1)
010ca86a: d9c0                     fld st(0)
010ca86c: d9fc                     frndint 
010ca86e: d9c9                     fxch st(1)
010ca870: d8e1                     fsub st(1)
010ca872: d9f0                     f2xm1 
010ca874: d9e8                     fld1 
010ca876: dec1                     faddp st(1)
010ca878: d9fd                     fscale 
010ca87a: ddd9                     fstp st(1)
010ca87c: dc85c8feffff             fadd qword ptr [ebp - 0x138]
010ca882: 833d0070180100           cmp dword ptr [0x1187000], 0
010ca889: 7508                     jne 0x10ca893
010ca88b: dc3550144000             fdiv qword ptr [0x401450]
010ca891: eb11                     jmp 0x10ca8a4
010ca893: ff3554144000             push dword ptr [0x401454]
010ca899: ff3550144000             push dword ptr [0x401450]
010ca89f: e800c934ff               call 0x4171a4
010ca8a4: dd9d18ffffff             fstp qword ptr [ebp - 0xe8]
010ca8aa: 8d9510ffffff             lea edx, [ebp - 0xf0]
010ca8b0: 8d4d80                   lea ecx, [ebp - 0x80]
010ca8b3: c78510ffffff05000000     mov dword ptr [ebp - 0xf0], 5
010ca8bd: ff1518104000             call dword ptr [0x401018]
010ca8c3: eb76                     jmp 0x10ca93b
010ca8c5: 8d4dc0                   lea ecx, [ebp - 0x40]
010ca8c8: 68a8741801               push 0x11874a8
010ca8cd: 8d9570ffffff             lea edx, [ebp - 0x90]
010ca8d3: 51                       push ecx
010ca8d4: 52                       push edx
010ca8d5: ff153c114000             call dword ptr [0x40113c]
010ca8db: 50                       push eax
010ca8dc: ff1500104000             call dword ptr [0x401000]
010ca8e2: 6685c0                   test ax, ax
010ca8e5: 744e                     je 0x10ca935
010ca8e7: 8d45b0                   lea eax, [ebp - 0x50]
010ca8ea: 50                       push eax
010ca8eb: ff154c124000             call dword ptr [0x40124c]
010ca8f1: d9fe                     fsin 
010ca8f3: 8d9510ffffff             lea edx, [ebp - 0xf0]
010ca8f9: 8d4dd0                   lea ecx, [ebp - 0x30]
010ca8fc: c78510ffffff05000000     mov dword ptr [ebp - 0xf0], 5
010ca906: dd9d18ffffff             fstp qword ptr [ebp - 0xe8]
010ca90c: ffd3                     call ebx
010ca90e: 8d4db0                   lea ecx, [ebp - 0x50]
010ca911: 51                       push ecx
010ca912: ff154c124000             call dword ptr [0x40124c]
010ca918: d9ff                     fcos 
010ca91a: 8d9510ffffff             lea edx, [ebp - 0xf0]
010ca920: 8d4d80                   lea ecx, [ebp - 0x80]
010ca923: c78510ffffff05000000     mov dword ptr [ebp - 0xf0], 5
010ca92d: dd9d18ffffff             fstp qword ptr [ebp - 0xe8]
010ca933: ffd3                     call ebx
010ca935: 8b1dc0124000             mov ebx, dword ptr [0x4012c0]
010ca93b: 8d55e0                   lea edx, [ebp - 0x20]
010ca93e: 8d8570ffffff             lea eax, [ebp - 0x90]
010ca944: 52                       push edx
010ca945: 50                       push eax
010ca946: ffd3                     call ebx
010ca948: 50                       push eax
010ca949: ff154c124000             call dword ptr [0x40124c]
010ca94f: d9ea                     fldl2e 
010ca951: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010ca957: 8d55c0                   lea edx, [ebp - 0x40]
010ca95a: 51                       push ecx
010ca95b: 8d8560ffffff             lea eax, [ebp - 0xa0]
010ca961: 52                       push edx
010ca962: 50                       push eax
010ca963: c78510ffffff05000000     mov dword ptr [ebp - 0xf0], 5
010ca96d: dec9                     fmulp st(1)
010ca96f: d9c0                     fld st(0)
010ca971: d9fc                     frndint 
010ca973: d9c9                     fxch st(1)
010ca975: d8e1                     fsub st(1)
010ca977: d9f0                     f2xm1 
010ca979: d9e8                     fld1 
010ca97b: dec1                     faddp st(1)
010ca97d: d9fd                     fscale 
010ca97f: ddd9                     fstp st(1)
010ca981: dd9d18ffffff             fstp qword ptr [ebp - 0xe8]
010ca987: ffd3                     call ebx
010ca989: 8d4da0                   lea ecx, [ebp - 0x60]
010ca98c: 50                       push eax
010ca98d: 8d9550ffffff             lea edx, [ebp - 0xb0]
010ca993: 51                       push ecx
010ca994: 52                       push edx
010ca995: ff15c0114000             call dword ptr [0x4011c0]
010ca99b: 50                       push eax
010ca99c: 8d45d0                   lea eax, [ebp - 0x30]
010ca99f: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010ca9a5: 50                       push eax
010ca9a6: 51                       push ecx
010ca9a7: ffd6                     call esi
010ca9a9: 50                       push eax
010ca9aa: 8d5580                   lea edx, [ebp - 0x80]
010ca9ad: 8d8530ffffff             lea eax, [ebp - 0xd0]
010ca9b3: 52                       push edx
010ca9b4: 50                       push eax
010ca9b5: ff1570124000             call dword ptr [0x401270]
010ca9bb: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010ca9c1: 50                       push eax
010ca9c2: 51                       push ecx
010ca9c3: ffd6                     call esi
010ca9c5: 8b4d14                   mov ecx, dword ptr [ebp + 0x14]
010ca9c8: 8bd0                     mov edx, eax
010ca9ca: ff1520114000             call dword ptr [0x401120]
010ca9d0: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010ca9d6: ff1524104000             call dword ptr [0x401024]
010ca9dc: 8d55e0                   lea edx, [ebp - 0x20]
010ca9df: 8d8570ffffff             lea eax, [ebp - 0x90]
010ca9e5: 52                       push edx
010ca9e6: 50                       push eax
010ca9e7: ffd3                     call ebx
010ca9e9: 50                       push eax
010ca9ea: ff154c124000             call dword ptr [0x40124c]
010ca9f0: d9ea                     fldl2e 
010ca9f2: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010ca9f8: 8d9560ffffff             lea edx, [ebp - 0xa0]
010ca9fe: 51                       push ecx
010ca9ff: 68a8741801               push 0x11874a8
010caa04: 52                       push edx
010caa05: c78510ffffff05000000     mov dword ptr [ebp - 0xf0], 5
010caa0f: dec9                     fmulp st(1)
010caa11: d9c0                     fld st(0)
010caa13: d9fc                     frndint 
010caa15: d9c9                     fxch st(1)
010caa17: d8e1                     fsub st(1)
010caa19: d9f0                     f2xm1 
010caa1b: d9e8                     fld1 
010caa1d: dec1                     faddp st(1)
010caa1f: d9fd                     fscale 
010caa21: ddd9                     fstp st(1)
010caa23: dd9d18ffffff             fstp qword ptr [ebp - 0xe8]
010caa29: ffd6                     call esi
010caa2b: 50                       push eax
010caa2c: 8d45a0                   lea eax, [ebp - 0x60]
010caa2f: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010caa35: 50                       push eax
010caa36: 51                       push ecx
010caa37: ff15c0114000             call dword ptr [0x4011c0]
010caa3d: 50                       push eax
010caa3e: 8d55d0                   lea edx, [ebp - 0x30]
010caa41: 8d8540ffffff             lea eax, [ebp - 0xc0]
010caa47: 52                       push edx
010caa48: 50                       push eax
010caa49: ffd6                     call esi
010caa4b: 8b4d18                   mov ecx, dword ptr [ebp + 0x18]
010caa4e: 8bd0                     mov edx, eax
010caa50: ff1520114000             call dword ptr [0x401120]
010caa56: 8b5518                   mov edx, dword ptr [ebp + 0x18]
010caa59: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010caa5f: ffd7                     call edi
010caa61: 8b4d1c                   mov ecx, dword ptr [ebp + 0x1c]
010caa64: 8bd0                     mov edx, eax
010caa66: ff15a8104000             call dword ptr [0x4010a8]
010caa6c: 8d4de0                   lea ecx, [ebp - 0x20]
010caa6f: 8d9570ffffff             lea edx, [ebp - 0x90]
010caa75: 51                       push ecx
010caa76: 52                       push edx
010caa77: ffd3                     call ebx
010caa79: 50                       push eax
010caa7a: ff154c124000             call dword ptr [0x40124c]
010caa80: d9ea                     fldl2e 
010caa82: 8d8510ffffff             lea eax, [ebp - 0xf0]
010caa88: 8d4dc0                   lea ecx, [ebp - 0x40]
010caa8b: 50                       push eax
010caa8c: 8d55a0                   lea edx, [ebp - 0x60]
010caa8f: 51                       push ecx
010caa90: 8d8560ffffff             lea eax, [ebp - 0xa0]
010caa96: 52                       push edx
010caa97: 50                       push eax
010caa98: dec9                     fmulp st(1)
010caa9a: c78510ffffff05000000     mov dword ptr [ebp - 0xf0], 5
010caaa4: d9c0                     fld st(0)
010caaa6: d9fc                     frndint 
010caaa8: d9c9                     fxch st(1)
010caaaa: d8e1                     fsub st(1)
010caaac: d9f0                     f2xm1 
010caaae: d9e8                     fld1 
010caab0: dec1                     faddp st(1)
010caab2: d9fd                     fscale 
010caab4: ddd9                     fstp st(1)
010caab6: dd9d18ffffff             fstp qword ptr [ebp - 0xe8]
010caabc: ff15c0114000             call dword ptr [0x4011c0]
010caac2: 8d4dd0                   lea ecx, [ebp - 0x30]
010caac5: 50                       push eax
010caac6: 8d9550ffffff             lea edx, [ebp - 0xb0]
010caacc: 51                       push ecx
010caacd: 52                       push edx
010caace: ffd6                     call esi
010caad0: 50                       push eax
010caad1: 8d4580                   lea eax, [ebp - 0x80]
010caad4: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010caada: 50                       push eax
010caadb: 51                       push ecx
010caadc: ff1570124000             call dword ptr [0x401270]
010caae2: 8d9530ffffff             lea edx, [ebp - 0xd0]
010caae8: 50                       push eax
010caae9: 52                       push edx
010caaea: ffd6                     call esi
010caaec: 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010caaef: 8bd0                     mov edx, eax
010caaf1: ff1520114000             call dword ptr [0x401120]
010caaf7: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010caafd: ff1524104000             call dword ptr [0x401024]
010cab03: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010cab06: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010cab0c: ffd7                     call edi
010cab0e: 8b5508                   mov edx, dword ptr [ebp + 8]
010cab11: 50                       push eax
010cab12: 8d8d00ffffff             lea ecx, [ebp - 0x100]
010cab18: ffd7                     call edi
010cab1a: 50                       push eax
010cab1b: 8d8570ffffff             lea eax, [ebp - 0x90]
010cab21: 50                       push eax
010cab22: ff15c0114000             call dword ptr [0x4011c0]
010cab28: 8b5514                   mov edx, dword ptr [ebp + 0x14]
010cab2b: 50                       push eax
010cab2c: 8d8df0feffff             lea ecx, [ebp - 0x110]
010cab32: ffd7                     call edi
010cab34: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010cab3a: 50                       push eax
010cab3b: 51                       push ecx
010cab3c: ffd6                     call esi
010cab3e: 8b4d14                   mov ecx, dword ptr [ebp + 0x14]
010cab41: 8bd0                     mov edx, eax
010cab43: ff1520114000             call dword ptr [0x401120]
010cab49: 8d9570ffffff             lea edx, [ebp - 0x90]
010cab4f: 6844701801               push 0x1187044
010cab54: 52                       push edx
010cab55: ffd3                     call ebx
010cab57: 50                       push eax
010cab58: 8d8560ffffff             lea eax, [ebp - 0xa0]
010cab5e: 6824701801               push 0x1187024
010cab63: 50                       push eax
010cab64: ffd6                     call esi
010cab66: 8b5508                   mov edx, dword ptr [ebp + 8]
010cab69: 50                       push eax
010cab6a: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010cab70: ffd7                     call edi
010cab72: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010cab78: 50                       push eax
010cab79: 51                       push ecx
010cab7a: ff15c0114000             call dword ptr [0x4011c0]
010cab80: 8b5518                   mov edx, dword ptr [ebp + 0x18]
010cab83: 50                       push eax
010cab84: 8d8d00ffffff             lea ecx, [ebp - 0x100]
010cab8a: ffd7                     call edi
010cab8c: 8d9540ffffff             lea edx, [ebp - 0xc0]
010cab92: 50                       push eax
010cab93: 52                       push edx
010cab94: ffd6                     call esi
010cab96: 8b4d18                   mov ecx, dword ptr [ebp + 0x18]
010cab99: 8bd0                     mov edx, eax
010cab9b: ff1520114000             call dword ptr [0x401120]
010caba1: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010caba4: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010cabaa: ffd7                     call edi
010cabac: 50                       push eax
010cabad: 8d8570ffffff             lea eax, [ebp - 0x90]
010cabb3: 6844701801               push 0x1187044
010cabb8: 50                       push eax
010cabb9: ffd3                     call ebx
010cabbb: 50                       push eax
010cabbc: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010cabc2: 6824701801               push 0x1187024
010cabc7: 51                       push ecx
010cabc8: ffd6                     call esi
010cabca: 8d9550ffffff             lea edx, [ebp - 0xb0]
010cabd0: 50                       push eax
010cabd1: 52                       push edx
010cabd2: ff15c0114000             call dword ptr [0x4011c0]
010cabd8: 8b5d1c                   mov ebx, dword ptr [ebp + 0x1c]
010cabdb: 50                       push eax
010cabdc: 8bd3                     mov edx, ebx
010cabde: 8d8d00ffffff             lea ecx, [ebp - 0x100]
010cabe4: ffd7                     call edi
010cabe6: 50                       push eax
010cabe7: 8d8540ffffff             lea eax, [ebp - 0xc0]
010cabed: 50                       push eax
010cabee: ffd6                     call esi
010cabf0: 8bd0                     mov edx, eax
010cabf2: 8bcb                     mov ecx, ebx
010cabf4: ff1520114000             call dword ptr [0x401120]
010cabfa: 8b7520                   mov esi, dword ptr [ebp + 0x20]
010cabfd: 8bd6                     mov edx, esi
010cabff: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010cac05: ffd7                     call edi
010cac07: 8bd0                     mov edx, eax
010cac09: 8bce                     mov ecx, esi
010cac0b: ff15a8104000             call dword ptr [0x4010a8]
010cac11: 9b                       wait 
010cac12: 6879ac0c01               push 0x10cac79
010cac17: eb36                     jmp 0x10cac4f
010cac19: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010cac1f: 8d9530ffffff             lea edx, [ebp - 0xd0]
010cac25: 51                       push ecx
010cac26: 8d8540ffffff             lea eax, [ebp - 0xc0]
010cac2c: 52                       push edx
010cac2d: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010cac33: 50                       push eax
010cac34: 8d9560ffffff             lea edx, [ebp - 0xa0]
010cac3a: 51                       push ecx
010cac3b: 8d8570ffffff             lea eax, [ebp - 0x90]
010cac41: 52                       push edx
010cac42: 50                       push eax
010cac43: 6a06                     push 6
010cac45: ff1548104000             call dword ptr [0x401048]
010cac4b: 83c41c                   add esp, 0x1c
010cac4e: c3                       ret 
010cac4f: 8b3524104000             mov esi, dword ptr [0x401024]
010cac55: 8d4de0                   lea ecx, [ebp - 0x20]
010cac58: ffd6                     call esi
010cac5a: 8d4dd0                   lea ecx, [ebp - 0x30]
010cac5d: ffd6                     call esi
010cac5f: 8d4dc0                   lea ecx, [ebp - 0x40]
010cac62: ffd6                     call esi
010cac64: 8d4db0                   lea ecx, [ebp - 0x50]
010cac67: ffd6                     call esi
010cac69: 8d4da0                   lea ecx, [ebp - 0x60]
010cac6c: ffd6                     call esi
010cac6e: 8d4d90                   lea ecx, [ebp - 0x70]
010cac71: ffd6                     call esi
010cac73: 8d4d80                   lea ecx, [ebp - 0x80]
010cac76: ffd6                     call esi
010cac78: c3                       ret 
010cac79: 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
010cac7c: 5f                       pop edi
010cac7d: 5e                       pop esi
010cac7e: 64890d00000000           mov dword ptr fs:[0], ecx
010cac85: 5b                       pop ebx
010cac86: 8be5                     mov esp, ebp
010cac88: 5d                       pop ebp
010cac89: c21c00                   ret 0x1c
