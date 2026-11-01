
Procedure 0x10b0c00..0x10b0dc3
010b0c00: 55                       push ebp
010b0c01: 8bec                     mov ebp, esp
010b0c03: 83ec0c                   sub esp, 0xc
010b0c06: 6886714100               push 0x417186
010b0c0b: 64a100000000             mov eax, dword ptr fs:[0]
010b0c11: 50                       push eax
010b0c12: 64892500000000           mov dword ptr fs:[0], esp
010b0c19: 81eca8000000             sub esp, 0xa8
010b0c1f: 53                       push ebx
010b0c20: 56                       push esi
010b0c21: 57                       push edi
010b0c22: 8965f4                   mov dword ptr [ebp - 0xc], esp
010b0c25: c745f8385b4100           mov dword ptr [ebp - 8], 0x415b38
010b0c2c: 8b750c                   mov esi, dword ptr [ebp + 0xc]
010b0c2f: 8b3d20104000             mov edi, dword ptr [0x401020]
010b0c35: 33c0                     xor eax, eax
010b0c37: bb01000000               mov ebx, 1
010b0c3c: 8bd6                     mov edx, esi
010b0c3e: 8d4d8c                   lea ecx, [ebp - 0x74]
010b0c41: 8945dc                   mov dword ptr [ebp - 0x24], eax
010b0c44: 8945cc                   mov dword ptr [ebp - 0x34], eax
010b0c47: 8945bc                   mov dword ptr [ebp - 0x44], eax
010b0c4a: 8945ac                   mov dword ptr [ebp - 0x54], eax
010b0c4d: 89458c                   mov dword ptr [ebp - 0x74], eax
010b0c50: 89857cffffff             mov dword ptr [ebp - 0x84], eax
010b0c56: 89856cffffff             mov dword ptr [ebp - 0x94], eax
010b0c5c: 89855cffffff             mov dword ptr [ebp - 0xa4], eax
010b0c62: 89854cffffff             mov dword ptr [ebp - 0xb4], eax
010b0c68: 895da4                   mov dword ptr [ebp - 0x5c], ebx
010b0c6b: c7459c02800000           mov dword ptr [ebp - 0x64], 0x8002
010b0c72: ffd7                     call edi
010b0c74: 50                       push eax
010b0c75: 8d459c                   lea eax, [ebp - 0x64]
010b0c78: 50                       push eax
010b0c79: ff150c114000             call dword ptr [0x40110c]
010b0c7f: 6685c0                   test ax, ax
010b0c82: 0f849e000000             je 0x10b0d26
010b0c88: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010b0c8e: 8bd6                     mov edx, esi
010b0c90: 51                       push ecx
010b0c91: 8d4d9c                   lea ecx, [ebp - 0x64]
010b0c94: 895d84                   mov dword ptr [ebp - 0x7c], ebx
010b0c97: c7857cffffff02000000     mov dword ptr [ebp - 0x84], 2
010b0ca1: ffd7                     call edi
010b0ca3: 50                       push eax
010b0ca4: 8bd6                     mov edx, esi
010b0ca6: 8d4d8c                   lea ecx, [ebp - 0x74]
010b0ca9: ffd7                     call edi
010b0cab: 8d55cc                   lea edx, [ebp - 0x34]
010b0cae: 50                       push eax
010b0caf: 52                       push edx
010b0cb0: ff15a0114000             call dword ptr [0x4011a0]
010b0cb6: 50                       push eax
010b0cb7: 8d45bc                   lea eax, [ebp - 0x44]
010b0cba: 50                       push eax
010b0cbb: ff1504104000             call dword ptr [0x401004]
010b0cc1: 50                       push eax
010b0cc2: ff154c124000             call dword ptr [0x40124c]
010b0cc8: d9fa                     fsqrt 
010b0cca: bb05000000               mov ebx, 5
010b0ccf: 8bd6                     mov edx, esi
010b0cd1: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
010b0cd7: 899d6cffffff             mov dword ptr [ebp - 0x94], ebx
010b0cdd: dd9d74ffffff             fstp qword ptr [ebp - 0x8c]
010b0ce3: ffd7                     call edi
010b0ce5: 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b0ceb: 50                       push eax
010b0cec: 8d55ac                   lea edx, [ebp - 0x54]
010b0cef: 51                       push ecx
010b0cf0: 52                       push edx
010b0cf1: ff15c0114000             call dword ptr [0x4011c0]
010b0cf7: 50                       push eax
010b0cf8: ff154c124000             call dword ptr [0x40124c]
010b0cfe: d9e8                     fld1 
010b0d00: 899d4cffffff             mov dword ptr [ebp - 0xb4], ebx
010b0d06: 8d954cffffff             lea edx, [ebp - 0xb4]
010b0d0c: 833d0070180100           cmp dword ptr [0x1187000], 0
010b0d13: 7504                     jne 0x10b0d19
010b0d15: d9f3                     fpatan 
010b0d17: eb05                     jmp 0x10b0d1e
010b0d19: e8aa6436ff               call 0x4171c8
010b0d1e: dd9d54ffffff             fstp qword ptr [ebp - 0xac]
010b0d24: eb35                     jmp 0x10b0d5b
010b0d26: dd0560771801             fld qword ptr [0x1187760]
010b0d2c: 833d0070180100           cmp dword ptr [0x1187000], 0
010b0d33: 7508                     jne 0x10b0d3d
010b0d35: dc3550144000             fdiv qword ptr [0x401450]
010b0d3b: eb11                     jmp 0x10b0d4e
010b0d3d: ff3554144000             push dword ptr [0x401454]
010b0d43: ff3550144000             push dword ptr [0x401450]
010b0d49: e8566436ff               call 0x4171a4
010b0d4e: c7459c05000000           mov dword ptr [ebp - 0x64], 5
010b0d55: 8d559c                   lea edx, [ebp - 0x64]
010b0d58: dd5da4                   fstp qword ptr [ebp - 0x5c]
010b0d5b: 8d4ddc                   lea ecx, [ebp - 0x24]
010b0d5e: ff1518104000             call dword ptr [0x401018]
010b0d64: 9b                       wait 
010b0d65: 68940d0b01               push 0x10b0d94
010b0d6a: eb27                     jmp 0x10b0d93
010b0d6c: f645fc04                 test byte ptr [ebp - 4], 4
010b0d70: 7409                     je 0x10b0d7b
010b0d72: 8d4ddc                   lea ecx, [ebp - 0x24]
010b0d75: ff1524104000             call dword ptr [0x401024]
010b0d7b: 8d45ac                   lea eax, [ebp - 0x54]
010b0d7e: 8d4dbc                   lea ecx, [ebp - 0x44]
010b0d81: 50                       push eax
010b0d82: 8d55cc                   lea edx, [ebp - 0x34]
010b0d85: 51                       push ecx
010b0d86: 52                       push edx
010b0d87: 6a03                     push 3
010b0d89: ff1548104000             call dword ptr [0x401048]
010b0d8f: 83c410                   add esp, 0x10
010b0d92: c3                       ret 
010b0d93: c3                       ret 
010b0d94: 8b4508                   mov eax, dword ptr [ebp + 8]
010b0d97: 8b55dc                   mov edx, dword ptr [ebp - 0x24]
010b0d9a: 8bc8                     mov ecx, eax
010b0d9c: 5f                       pop edi
010b0d9d: 5e                       pop esi
010b0d9e: 5b                       pop ebx
010b0d9f: 8911                     mov dword ptr [ecx], edx
010b0da1: 8b55e0                   mov edx, dword ptr [ebp - 0x20]
010b0da4: 895104                   mov dword ptr [ecx + 4], edx
010b0da7: 8b55e4                   mov edx, dword ptr [ebp - 0x1c]
010b0daa: 895108                   mov dword ptr [ecx + 8], edx
010b0dad: 8b55e8                   mov edx, dword ptr [ebp - 0x18]
010b0db0: 89510c                   mov dword ptr [ecx + 0xc], edx
010b0db3: 8b4dec                   mov ecx, dword ptr [ebp - 0x14]
010b0db6: 64890d00000000           mov dword ptr fs:[0], ecx
010b0dbd: 8be5                     mov esp, ebp
010b0dbf: 5d                       pop ebp
010b0dc0: c20800                   ret 8

Procedure 0x10b0dd0..0x10b0fa0
010b0dd0: 55                       push ebp
010b0dd1: 8bec                     mov ebp, esp
010b0dd3: 83ec0c                   sub esp, 0xc
010b0dd6: 6886714100               push 0x417186
010b0ddb: 64a100000000             mov eax, dword ptr fs:[0]
010b0de1: 50                       push eax
010b0de2: 64892500000000           mov dword ptr fs:[0], esp
010b0de9: 81eca8000000             sub esp, 0xa8
010b0def: 53                       push ebx
010b0df0: 56                       push esi
010b0df1: 57                       push edi
010b0df2: 8965f4                   mov dword ptr [ebp - 0xc], esp
010b0df5: c745f8485b4100           mov dword ptr [ebp - 8], 0x415b48
010b0dfc: 8b750c                   mov esi, dword ptr [ebp + 0xc]
010b0dff: 8b3d20104000             mov edi, dword ptr [0x401020]
010b0e05: 33c0                     xor eax, eax
010b0e07: 8bd6                     mov edx, esi
010b0e09: 8d4d8c                   lea ecx, [ebp - 0x74]
010b0e0c: 8945dc                   mov dword ptr [ebp - 0x24], eax
010b0e0f: 8945cc                   mov dword ptr [ebp - 0x34], eax
010b0e12: 8945bc                   mov dword ptr [ebp - 0x44], eax
010b0e15: 8945ac                   mov dword ptr [ebp - 0x54], eax
010b0e18: 89458c                   mov dword ptr [ebp - 0x74], eax
010b0e1b: 89857cffffff             mov dword ptr [ebp - 0x84], eax
010b0e21: 89856cffffff             mov dword ptr [ebp - 0x94], eax
010b0e27: 89855cffffff             mov dword ptr [ebp - 0xa4], eax
010b0e2d: 89854cffffff             mov dword ptr [ebp - 0xb4], eax
010b0e33: 8945a4                   mov dword ptr [ebp - 0x5c], eax
010b0e36: c7459c02800000           mov dword ptr [ebp - 0x64], 0x8002
010b0e3d: ffd7                     call edi
010b0e3f: 50                       push eax
010b0e40: 8d459c                   lea eax, [ebp - 0x64]
010b0e43: 50                       push eax
010b0e44: ff1550114000             call dword ptr [0x401150]
010b0e4a: 6685c0                   test ax, ax
010b0e4d: 7449                     je 0x10b0e98
010b0e4f: dd0560771801             fld qword ptr [0x1187760]
010b0e55: 833d0070180100           cmp dword ptr [0x1187000], 0
010b0e5c: 7508                     jne 0x10b0e66
010b0e5e: dc3550144000             fdiv qword ptr [0x401450]
010b0e64: eb11                     jmp 0x10b0e77
010b0e66: ff3554144000             push dword ptr [0x401454]
010b0e6c: ff3550144000             push dword ptr [0x401450]
010b0e72: e82d6336ff               call 0x4171a4
010b0e77: 8d559c                   lea edx, [ebp - 0x64]
010b0e7a: 8d4ddc                   lea ecx, [ebp - 0x24]
010b0e7d: c7459c05000000           mov dword ptr [ebp - 0x64], 5
010b0e84: dd5da4                   fstp qword ptr [ebp - 0x5c]
010b0e87: ff1518104000             call dword ptr [0x401018]
010b0e8d: 9b                       wait 
010b0e8e: 68710f0b01               push 0x10b0f71
010b0e93: e9d8000000               jmp 0x10b0f70
010b0e98: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010b0e9e: 8bd6                     mov edx, esi
010b0ea0: 51                       push ecx
010b0ea1: 8d4d9c                   lea ecx, [ebp - 0x64]
010b0ea4: c7458401000000           mov dword ptr [ebp - 0x7c], 1
010b0eab: c7857cffffff02000000     mov dword ptr [ebp - 0x84], 2
010b0eb5: ffd7                     call edi
010b0eb7: 50                       push eax
010b0eb8: 8bd6                     mov edx, esi
010b0eba: 8d4d8c                   lea ecx, [ebp - 0x74]
010b0ebd: ffd7                     call edi
010b0ebf: 8d55cc                   lea edx, [ebp - 0x34]
010b0ec2: 50                       push eax
010b0ec3: 52                       push edx
010b0ec4: ff15a0114000             call dword ptr [0x4011a0]
010b0eca: 50                       push eax
010b0ecb: 8d45bc                   lea eax, [ebp - 0x44]
010b0ece: 50                       push eax
010b0ecf: ff1504104000             call dword ptr [0x401004]
010b0ed5: 50                       push eax
010b0ed6: ff154c124000             call dword ptr [0x40124c]
010b0edc: d9fa                     fsqrt 
010b0ede: 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b0ee4: bb05000000               mov ebx, 5
010b0ee9: 51                       push ecx
010b0eea: 8bd6                     mov edx, esi
010b0eec: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
010b0ef2: 899d6cffffff             mov dword ptr [ebp - 0x94], ebx
010b0ef8: dd9d74ffffff             fstp qword ptr [ebp - 0x8c]
010b0efe: ffd7                     call edi
010b0f00: 8d55ac                   lea edx, [ebp - 0x54]
010b0f03: 50                       push eax
010b0f04: 52                       push edx
010b0f05: ff15c0114000             call dword ptr [0x4011c0]
010b0f0b: 50                       push eax
010b0f0c: ff154c124000             call dword ptr [0x40124c]
010b0f12: d9e8                     fld1 
010b0f14: 8d954cffffff             lea edx, [ebp - 0xb4]
010b0f1a: 8d4ddc                   lea ecx, [ebp - 0x24]
010b0f1d: 833d0070180100           cmp dword ptr [0x1187000], 0
010b0f24: 7504                     jne 0x10b0f2a
010b0f26: d9f3                     fpatan 
010b0f28: eb05                     jmp 0x10b0f2f
010b0f2a: e8996236ff               call 0x4171c8
010b0f2f: 899d4cffffff             mov dword ptr [ebp - 0xb4], ebx
010b0f35: dd9d54ffffff             fstp qword ptr [ebp - 0xac]
010b0f3b: ff1518104000             call dword ptr [0x401018]
010b0f41: 9b                       wait 
010b0f42: 68710f0b01               push 0x10b0f71
010b0f47: eb27                     jmp 0x10b0f70
010b0f49: f645fc04                 test byte ptr [ebp - 4], 4
010b0f4d: 7409                     je 0x10b0f58
010b0f4f: 8d4ddc                   lea ecx, [ebp - 0x24]
010b0f52: ff1524104000             call dword ptr [0x401024]
010b0f58: 8d45ac                   lea eax, [ebp - 0x54]
010b0f5b: 8d4dbc                   lea ecx, [ebp - 0x44]
010b0f5e: 50                       push eax
010b0f5f: 8d55cc                   lea edx, [ebp - 0x34]
010b0f62: 51                       push ecx
010b0f63: 52                       push edx
010b0f64: 6a03                     push 3
010b0f66: ff1548104000             call dword ptr [0x401048]
010b0f6c: 83c410                   add esp, 0x10
010b0f6f: c3                       ret 
010b0f70: c3                       ret 
010b0f71: 8b4508                   mov eax, dword ptr [ebp + 8]
010b0f74: 8b55dc                   mov edx, dword ptr [ebp - 0x24]
010b0f77: 8bc8                     mov ecx, eax
010b0f79: 5f                       pop edi
010b0f7a: 5e                       pop esi
010b0f7b: 5b                       pop ebx
010b0f7c: 8911                     mov dword ptr [ecx], edx
010b0f7e: 8b55e0                   mov edx, dword ptr [ebp - 0x20]
010b0f81: 895104                   mov dword ptr [ecx + 4], edx
010b0f84: 8b55e4                   mov edx, dword ptr [ebp - 0x1c]
010b0f87: 895108                   mov dword ptr [ecx + 8], edx
010b0f8a: 8b55e8                   mov edx, dword ptr [ebp - 0x18]
010b0f8d: 89510c                   mov dword ptr [ecx + 0xc], edx
010b0f90: 8b4dec                   mov ecx, dword ptr [ebp - 0x14]
010b0f93: 64890d00000000           mov dword ptr fs:[0], ecx
010b0f9a: 8be5                     mov esp, ebp
010b0f9c: 5d                       pop ebp
010b0f9d: c20800                   ret 8
