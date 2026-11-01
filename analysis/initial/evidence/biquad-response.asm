01121850: 55                       push ebp
01121851: 8bec                     mov ebp, esp
01121853: 83ec08                   sub esp, 8
01121856: 6886714100               push 0x417186
0112185b: 64a100000000             mov eax, dword ptr fs:[0]
01121861: 50                       push eax
01121862: 64892500000000           mov dword ptr fs:[0], esp
01121869: 81ec34010000             sub esp, 0x134
0112186f: 53                       push ebx
01121870: 56                       push esi
01121871: 57                       push edi
01121872: 8965f8                   mov dword ptr [ebp - 8], esp
01121875: c745fc006e4100           mov dword ptr [ebp - 4], 0x416e00
0112187c: 8b1d18104000             mov ebx, dword ptr [0x401018]
01121882: 33c0                     xor eax, eax
01121884: 8d9510ffffff             lea edx, [ebp - 0xf0]
0112188a: 8d4dd0                   lea ecx, [ebp - 0x30]
0112188d: 8945e0                   mov dword ptr [ebp - 0x20], eax
01121890: 8945d0                   mov dword ptr [ebp - 0x30], eax
01121893: 8945c0                   mov dword ptr [ebp - 0x40], eax
01121896: 8945b0                   mov dword ptr [ebp - 0x50], eax
01121899: 8945a0                   mov dword ptr [ebp - 0x60], eax
0112189c: 894590                   mov dword ptr [ebp - 0x70], eax
0112189f: 894580                   mov dword ptr [ebp - 0x80], eax
011218a2: 898570ffffff             mov dword ptr [ebp - 0x90], eax
011218a8: 898560ffffff             mov dword ptr [ebp - 0xa0], eax
011218ae: 898550ffffff             mov dword ptr [ebp - 0xb0], eax
011218b4: 898540ffffff             mov dword ptr [ebp - 0xc0], eax
011218ba: 898530ffffff             mov dword ptr [ebp - 0xd0], eax
011218c0: 898520ffffff             mov dword ptr [ebp - 0xe0], eax
011218c6: 898500ffffff             mov dword ptr [ebp - 0x100], eax
011218cc: 8985f0feffff             mov dword ptr [ebp - 0x110], eax
011218d2: 8985e0feffff             mov dword ptr [ebp - 0x120], eax
011218d8: 8985d0feffff             mov dword ptr [ebp - 0x130], eax
011218de: 8985c0feffff             mov dword ptr [ebp - 0x140], eax
011218e4: c78518ffffff00530700     mov dword ptr [ebp - 0xe8], 0x75300
011218ee: c78510ffffff03000000     mov dword ptr [ebp - 0xf0], 3
011218f8: ffd3                     call ebx
011218fa: dd0560771801             fld qword ptr [0x1187760]
01121900: 8b550c                   mov edx, dword ptr [ebp + 0xc]
01121903: 8b3d20104000             mov edi, dword ptr [0x401020]
01121909: dcc0                     fadd st(0), st(0)
0112190b: 8d8510ffffff             lea eax, [ebp - 0xf0]
01121911: 8d8d00ffffff             lea ecx, [ebp - 0x100]
01121917: 50                       push eax
01121918: c78510ffffff05000000     mov dword ptr [ebp - 0xf0], 5
01121922: dd9d18ffffff             fstp qword ptr [ebp - 0xe8]
01121928: ffd7                     call edi
0112192a: 8b35a0114000             mov esi, dword ptr [0x4011a0]
01121930: 8d4d80                   lea ecx, [ebp - 0x80]
01121933: 50                       push eax
01121934: 51                       push ecx
01121935: ffd6                     call esi
01121937: 50                       push eax
01121938: 8d55d0                   lea edx, [ebp - 0x30]
0112193b: 8d8570ffffff             lea eax, [ebp - 0x90]
01121941: 52                       push edx
01121942: 50                       push eax
01121943: ff15c0114000             call dword ptr [0x4011c0]
01121949: 8bd0                     mov edx, eax
0112194b: 8d4da0                   lea ecx, [ebp - 0x60]
0112194e: ffd3                     call ebx
01121950: 8d4da0                   lea ecx, [ebp - 0x60]
01121953: 8d5580                   lea edx, [ebp - 0x80]
01121956: 51                       push ecx
01121957: 52                       push edx
01121958: ff15c0124000             call dword ptr [0x4012c0]
0112195e: 50                       push eax
0112195f: ff154c124000             call dword ptr [0x40124c]
01121965: d9ff                     fcos 
01121967: 8d85d0feffff             lea eax, [ebp - 0x130]
0112196d: 8d4da0                   lea ecx, [ebp - 0x60]
01121970: 50                       push eax
01121971: 8d9550ffffff             lea edx, [ebp - 0xb0]
01121977: bb05000000               mov ebx, 5
0112197c: 51                       push ecx
0112197d: 52                       push edx
0112197e: 899df0feffff             mov dword ptr [ebp - 0x110], ebx
01121984: c785d8fefffffeffffff     mov dword ptr [ebp - 0x128], 0xfffffffe
0112198e: c785d0feffff02000000     mov dword ptr [ebp - 0x130], 2
01121998: dd9df8feffff             fstp qword ptr [ebp - 0x108]
0112199e: ffd6                     call esi
011219a0: 50                       push eax
011219a1: ff154c124000             call dword ptr [0x40124c]
011219a7: d9ff                     fcos 
011219a9: 899dc0feffff             mov dword ptr [ebp - 0x140], ebx
011219af: 8b5d08                   mov ebx, dword ptr [ebp + 8]
011219b2: dd9dc8feffff             fstp qword ptr [ebp - 0x138]
011219b8: 8bd3                     mov edx, ebx
011219ba: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
011219c0: ffd7                     call edi
011219c2: 50                       push eax
011219c3: ff1560124000             call dword ptr [0x401260]
011219c9: 8b0dd08d1801             mov ecx, dword ptr [0x1188dd0]
011219cf: 8bd3                     mov edx, ebx
011219d1: c1e004                   shl eax, 4
011219d4: 03c1                     add eax, ecx
011219d6: 8d8d00ffffff             lea ecx, [ebp - 0x100]
011219dc: 50                       push eax
011219dd: ffd7                     call edi
011219df: 50                       push eax
011219e0: ff1560124000             call dword ptr [0x401260]
011219e6: 8b0dec8d1801             mov ecx, dword ptr [0x1188dec]
011219ec: c1e004                   shl eax, 4
011219ef: 03c1                     add eax, ecx
011219f1: 8d8d70ffffff             lea ecx, [ebp - 0x90]
011219f7: 50                       push eax
011219f8: 8d85f0feffff             lea eax, [ebp - 0x110]
011219fe: 50                       push eax
011219ff: 51                       push ecx
01121a00: ffd6                     call esi
01121a02: 8d9560ffffff             lea edx, [ebp - 0xa0]
01121a08: 50                       push eax
01121a09: 52                       push edx
01121a0a: ff1570124000             call dword ptr [0x401270]
01121a10: 50                       push eax
01121a11: 8bd3                     mov edx, ebx
01121a13: 8d8de0feffff             lea ecx, [ebp - 0x120]
01121a19: ffd7                     call edi
01121a1b: 50                       push eax
01121a1c: ff1560124000             call dword ptr [0x401260]
01121a22: 8b0d088e1801             mov ecx, dword ptr [0x1188e08]
01121a28: c1e004                   shl eax, 4
01121a2b: 03c1                     add eax, ecx
01121a2d: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
01121a33: 50                       push eax
01121a34: 8d85c0feffff             lea eax, [ebp - 0x140]
01121a3a: 50                       push eax
01121a3b: 51                       push ecx
01121a3c: ffd6                     call esi
01121a3e: 8d9530ffffff             lea edx, [ebp - 0xd0]
01121a44: 50                       push eax
01121a45: 52                       push edx
01121a46: ff1570124000             call dword ptr [0x401270]
01121a4c: 8bd0                     mov edx, eax
01121a4e: 8d4dc0                   lea ecx, [ebp - 0x40]
01121a51: ff1518104000             call dword ptr [0x401018]
01121a57: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
01121a5d: ff1524104000             call dword ptr [0x401024]
01121a63: 8d45a0                   lea eax, [ebp - 0x60]
01121a66: 8d4d80                   lea ecx, [ebp - 0x80]
01121a69: 50                       push eax
01121a6a: 51                       push ecx
01121a6b: ff15c0124000             call dword ptr [0x4012c0]
01121a71: 50                       push eax
01121a72: ff154c124000             call dword ptr [0x40124c]
01121a78: d9fe                     fsin 
01121a7a: 8d95e0feffff             lea edx, [ebp - 0x120]
01121a80: 8d45a0                   lea eax, [ebp - 0x60]
01121a83: 52                       push edx
01121a84: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
01121a8a: 50                       push eax
01121a8b: 51                       push ecx
01121a8c: c78500ffffff05000000     mov dword ptr [ebp - 0x100], 5
01121a96: c785e8fefffffeffffff     mov dword ptr [ebp - 0x118], 0xfffffffe
01121aa0: c785e0feffff02000000     mov dword ptr [ebp - 0x120], 2
01121aaa: dd9d08ffffff             fstp qword ptr [ebp - 0xf8]
01121ab0: ffd6                     call esi
01121ab2: 50                       push eax
01121ab3: ff154c124000             call dword ptr [0x40124c]
01121ab9: d9fe                     fsin 
01121abb: 8bd3                     mov edx, ebx
01121abd: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
01121ac3: c785d0feffff05000000     mov dword ptr [ebp - 0x130], 5
01121acd: dd9dd8feffff             fstp qword ptr [ebp - 0x128]
01121ad3: ffd7                     call edi
01121ad5: 50                       push eax
01121ad6: ff1560124000             call dword ptr [0x401260]
01121adc: c1e004                   shl eax, 4
01121adf: 8b15ec8d1801             mov edx, dword ptr [0x1188dec]
01121ae5: 03c2                     add eax, edx
01121ae7: 8d9500ffffff             lea edx, [ebp - 0x100]
01121aed: 50                       push eax
01121aee: 8d8570ffffff             lea eax, [ebp - 0x90]
01121af4: 52                       push edx
01121af5: 50                       push eax
01121af6: ffd6                     call esi
01121af8: 50                       push eax
01121af9: 8bd3                     mov edx, ebx
01121afb: 8d8df0feffff             lea ecx, [ebp - 0x110]
01121b01: ffd7                     call edi
01121b03: 50                       push eax
01121b04: ff1560124000             call dword ptr [0x401260]
01121b0a: 8b15088e1801             mov edx, dword ptr [0x1188e08]
01121b10: 8d8dd0feffff             lea ecx, [ebp - 0x130]
01121b16: c1e004                   shl eax, 4
01121b19: 03c2                     add eax, edx
01121b1b: 8d9550ffffff             lea edx, [ebp - 0xb0]
01121b21: 50                       push eax
01121b22: 51                       push ecx
01121b23: 52                       push edx
01121b24: ffd6                     call esi
01121b26: 50                       push eax
01121b27: 8d8540ffffff             lea eax, [ebp - 0xc0]
01121b2d: 50                       push eax
01121b2e: ff1570124000             call dword ptr [0x401270]
01121b34: 8bd0                     mov edx, eax
01121b36: 8d4d90                   lea ecx, [ebp - 0x70]
01121b39: ff1518104000             call dword ptr [0x401018]
01121b3f: 8d4da0                   lea ecx, [ebp - 0x60]
01121b42: 8d5580                   lea edx, [ebp - 0x80]
01121b45: 51                       push ecx
01121b46: 52                       push edx
01121b47: ff15c0124000             call dword ptr [0x4012c0]
01121b4d: 50                       push eax
01121b4e: ff154c124000             call dword ptr [0x40124c]
01121b54: d9ff                     fcos 
01121b56: 8d85d0feffff             lea eax, [ebp - 0x130]
01121b5c: 8d4da0                   lea ecx, [ebp - 0x60]
01121b5f: 50                       push eax
01121b60: 8d9550ffffff             lea edx, [ebp - 0xb0]
01121b66: 51                       push ecx
01121b67: 52                       push edx
01121b68: c785f0feffff05000000     mov dword ptr [ebp - 0x110], 5
01121b72: c785d8fefffffeffffff     mov dword ptr [ebp - 0x128], 0xfffffffe
01121b7c: c785d0feffff02000000     mov dword ptr [ebp - 0x130], 2
01121b86: dd9df8feffff             fstp qword ptr [ebp - 0x108]
01121b8c: ffd6                     call esi
01121b8e: 50                       push eax
01121b8f: ff154c124000             call dword ptr [0x40124c]
01121b95: d9ff                     fcos 
01121b97: 8bd3                     mov edx, ebx
01121b99: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
01121b9f: c785c0feffff05000000     mov dword ptr [ebp - 0x140], 5
01121ba9: dd9dc8feffff             fstp qword ptr [ebp - 0x138]
01121baf: ffd7                     call edi
01121bb1: 50                       push eax
01121bb2: ff1560124000             call dword ptr [0x401260]
01121bb8: 8b0d7c8d1801             mov ecx, dword ptr [0x1188d7c]
01121bbe: 8bd3                     mov edx, ebx
01121bc0: c1e004                   shl eax, 4
01121bc3: 03c1                     add eax, ecx
01121bc5: 8d8d00ffffff             lea ecx, [ebp - 0x100]
01121bcb: 50                       push eax
01121bcc: ffd7                     call edi
01121bce: 50                       push eax
01121bcf: ff1560124000             call dword ptr [0x401260]
01121bd5: 8b0d988d1801             mov ecx, dword ptr [0x1188d98]
01121bdb: c1e004                   shl eax, 4
01121bde: 03c1                     add eax, ecx
01121be0: 8d8d70ffffff             lea ecx, [ebp - 0x90]
01121be6: 50                       push eax
01121be7: 8d85f0feffff             lea eax, [ebp - 0x110]
01121bed: 50                       push eax
01121bee: 51                       push ecx
01121bef: ffd6                     call esi
01121bf1: 8d9560ffffff             lea edx, [ebp - 0xa0]
01121bf7: 50                       push eax
01121bf8: 52                       push edx
01121bf9: ff1570124000             call dword ptr [0x401270]
01121bff: 50                       push eax
01121c00: 8bd3                     mov edx, ebx
01121c02: 8d8de0feffff             lea ecx, [ebp - 0x120]
01121c08: ffd7                     call edi
01121c0a: 50                       push eax
01121c0b: ff1560124000             call dword ptr [0x401260]
01121c11: 8b0db48d1801             mov ecx, dword ptr [0x1188db4]
01121c17: c1e004                   shl eax, 4
01121c1a: 03c1                     add eax, ecx
01121c1c: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
01121c22: 50                       push eax
01121c23: 8d85c0feffff             lea eax, [ebp - 0x140]
01121c29: 50                       push eax
01121c2a: 51                       push ecx
01121c2b: ffd6                     call esi
01121c2d: 8d9530ffffff             lea edx, [ebp - 0xd0]
01121c33: 50                       push eax
01121c34: 52                       push edx
01121c35: ff1570124000             call dword ptr [0x401270]
01121c3b: 8bd0                     mov edx, eax
01121c3d: 8d4db0                   lea ecx, [ebp - 0x50]
01121c40: ff1518104000             call dword ptr [0x401018]
01121c46: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
01121c4c: ff1524104000             call dword ptr [0x401024]
01121c52: 8d45a0                   lea eax, [ebp - 0x60]
01121c55: 8d4d80                   lea ecx, [ebp - 0x80]
01121c58: 50                       push eax
01121c59: 51                       push ecx
01121c5a: ff15c0124000             call dword ptr [0x4012c0]
01121c60: 50                       push eax
01121c61: ff154c124000             call dword ptr [0x40124c]
01121c67: d9fe                     fsin 
01121c69: 8d95e0feffff             lea edx, [ebp - 0x120]
01121c6f: 8d45a0                   lea eax, [ebp - 0x60]
01121c72: 52                       push edx
01121c73: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
01121c79: 50                       push eax
01121c7a: 51                       push ecx
01121c7b: c78500ffffff05000000     mov dword ptr [ebp - 0x100], 5
01121c85: c785e8fefffffeffffff     mov dword ptr [ebp - 0x118], 0xfffffffe
01121c8f: c785e0feffff02000000     mov dword ptr [ebp - 0x120], 2
01121c99: dd9d08ffffff             fstp qword ptr [ebp - 0xf8]
01121c9f: ffd6                     call esi
01121ca1: 50                       push eax
01121ca2: ff154c124000             call dword ptr [0x40124c]
01121ca8: d9fe                     fsin 
01121caa: 8bd3                     mov edx, ebx
01121cac: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
01121cb2: c785d0feffff05000000     mov dword ptr [ebp - 0x130], 5
01121cbc: dd9dd8feffff             fstp qword ptr [ebp - 0x128]
01121cc2: ffd7                     call edi
01121cc4: 50                       push eax
01121cc5: ff1560124000             call dword ptr [0x401260]
01121ccb: 8b15988d1801             mov edx, dword ptr [0x1188d98]
01121cd1: c1e004                   shl eax, 4
01121cd4: 03c2                     add eax, edx
01121cd6: 8d9500ffffff             lea edx, [ebp - 0x100]
01121cdc: 50                       push eax
01121cdd: 8d8570ffffff             lea eax, [ebp - 0x90]
01121ce3: 52                       push edx
01121ce4: 50                       push eax
01121ce5: ffd6                     call esi
01121ce7: 50                       push eax
01121ce8: 8bd3                     mov edx, ebx
01121cea: 8d8df0feffff             lea ecx, [ebp - 0x110]
01121cf0: ffd7                     call edi
01121cf2: 50                       push eax
01121cf3: ff1560124000             call dword ptr [0x401260]
01121cf9: 8b15b48d1801             mov edx, dword ptr [0x1188db4]
01121cff: 8d8dd0feffff             lea ecx, [ebp - 0x130]
01121d05: c1e004                   shl eax, 4
01121d08: 03c2                     add eax, edx
01121d0a: 8d9550ffffff             lea edx, [ebp - 0xb0]
01121d10: 50                       push eax
01121d11: 51                       push ecx
01121d12: 52                       push edx
01121d13: ffd6                     call esi
01121d15: 8b1d70124000             mov ebx, dword ptr [0x401270]
01121d1b: 50                       push eax
01121d1c: 8d8540ffffff             lea eax, [ebp - 0xc0]
01121d22: 50                       push eax
01121d23: ffd3                     call ebx
01121d25: 8bd0                     mov edx, eax
01121d27: 8d4de0                   lea ecx, [ebp - 0x20]
01121d2a: ff1518104000             call dword ptr [0x401018]
01121d30: b802000000               mov eax, 2
01121d35: 8d4dc0                   lea ecx, [ebp - 0x40]
01121d38: 898518ffffff             mov dword ptr [ebp - 0xe8], eax
01121d3e: 898510ffffff             mov dword ptr [ebp - 0xf0], eax
01121d44: 898508ffffff             mov dword ptr [ebp - 0xf8], eax
01121d4a: 898500ffffff             mov dword ptr [ebp - 0x100], eax
01121d50: 8d55b0                   lea edx, [ebp - 0x50]
01121d53: 51                       push ecx
01121d54: 8d4580                   lea eax, [ebp - 0x80]
01121d57: 52                       push edx
01121d58: 50                       push eax
01121d59: ffd6                     call esi
01121d5b: 8d4d90                   lea ecx, [ebp - 0x70]
01121d5e: 50                       push eax
01121d5f: 8d55e0                   lea edx, [ebp - 0x20]
01121d62: 51                       push ecx
01121d63: 8d8570ffffff             lea eax, [ebp - 0x90]
01121d69: 52                       push edx
01121d6a: 50                       push eax
01121d6b: ffd6                     call esi
01121d6d: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
01121d73: 50                       push eax
01121d74: 51                       push ecx
01121d75: ffd3                     call ebx
01121d77: 8b3dd0104000             mov edi, dword ptr [0x4010d0]
01121d7d: 50                       push eax
01121d7e: 8d55b0                   lea edx, [ebp - 0x50]
01121d81: 8d8510ffffff             lea eax, [ebp - 0xf0]
01121d87: 52                       push edx
01121d88: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
01121d8e: 50                       push eax
01121d8f: 51                       push ecx
01121d90: ffd7                     call edi
01121d92: 50                       push eax
01121d93: 8d55e0                   lea edx, [ebp - 0x20]
01121d96: 8d8500ffffff             lea eax, [ebp - 0x100]
01121d9c: 52                       push edx
01121d9d: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
01121da3: 50                       push eax
01121da4: 51                       push ecx
01121da5: ffd7                     call edi
01121da7: 8d9530ffffff             lea edx, [ebp - 0xd0]
01121dad: 50                       push eax
01121dae: 52                       push edx
01121daf: ffd3                     call ebx
01121db1: 50                       push eax
01121db2: 8d8520ffffff             lea eax, [ebp - 0xe0]
01121db8: 50                       push eax
01121db9: ff15c0114000             call dword ptr [0x4011c0]
01121dbf: 8b4d10                   mov ecx, dword ptr [ebp + 0x10]
01121dc2: 8bd0                     mov edx, eax
01121dc4: ff1520114000             call dword ptr [0x401120]
01121dca: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
01121dd0: 8d9560ffffff             lea edx, [ebp - 0xa0]
01121dd6: 51                       push ecx
01121dd7: 52                       push edx
01121dd8: 6a02                     push 2
01121dda: ff1548104000             call dword ptr [0x401048]
01121de0: b802000000               mov eax, 2
01121de5: 83c40c                   add esp, 0xc
01121de8: 898518ffffff             mov dword ptr [ebp - 0xe8], eax
01121dee: 898510ffffff             mov dword ptr [ebp - 0xf0], eax
01121df4: 898508ffffff             mov dword ptr [ebp - 0xf8], eax
01121dfa: 898500ffffff             mov dword ptr [ebp - 0x100], eax
01121e00: 8d4590                   lea eax, [ebp - 0x70]
01121e03: 8d4db0                   lea ecx, [ebp - 0x50]
01121e06: 50                       push eax
01121e07: 8d5580                   lea edx, [ebp - 0x80]
01121e0a: 51                       push ecx
01121e0b: 52                       push edx
01121e0c: ffd6                     call esi
01121e0e: 50                       push eax
01121e0f: 8d45c0                   lea eax, [ebp - 0x40]
01121e12: 8d4de0                   lea ecx, [ebp - 0x20]
01121e15: 50                       push eax
01121e16: 51                       push ecx
01121e17: 8d9570ffffff             lea edx, [ebp - 0x90]
01121e1d: 52                       push edx
01121e1e: ffd6                     call esi
01121e20: 50                       push eax
01121e21: 8d8560ffffff             lea eax, [ebp - 0xa0]
01121e27: 50                       push eax
01121e28: ff1504104000             call dword ptr [0x401004]
01121e2e: 8d4db0                   lea ecx, [ebp - 0x50]
01121e31: 50                       push eax
01121e32: 8d9510ffffff             lea edx, [ebp - 0xf0]
01121e38: 51                       push ecx
01121e39: 8d8550ffffff             lea eax, [ebp - 0xb0]
01121e3f: 52                       push edx
01121e40: 50                       push eax
01121e41: ffd7                     call edi
01121e43: 8d4de0                   lea ecx, [ebp - 0x20]
01121e46: 50                       push eax
01121e47: 8d9500ffffff             lea edx, [ebp - 0x100]
01121e4d: 51                       push ecx
01121e4e: 8d8540ffffff             lea eax, [ebp - 0xc0]
01121e54: 52                       push edx
01121e55: 50                       push eax
01121e56: ffd7                     call edi
01121e58: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
01121e5e: 50                       push eax
01121e5f: 51                       push ecx
01121e60: ffd3                     call ebx
01121e62: 8d9520ffffff             lea edx, [ebp - 0xe0]
01121e68: 50                       push eax
01121e69: 52                       push edx
01121e6a: ff15c0114000             call dword ptr [0x4011c0]
01121e70: 8b4d14                   mov ecx, dword ptr [ebp + 0x14]
01121e73: 8bd0                     mov edx, eax
01121e75: ff1520114000             call dword ptr [0x401120]
01121e7b: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
01121e81: ff1524104000             call dword ptr [0x401024]
01121e87: 9b                       wait 
01121e88: 68ee1e1201               push 0x1121eee
01121e8d: eb3a                     jmp 0x1121ec9
01121e8f: 8d8520ffffff             lea eax, [ebp - 0xe0]
01121e95: 8d8d30ffffff             lea ecx, [ebp - 0xd0]
01121e9b: 50                       push eax
01121e9c: 8d9540ffffff             lea edx, [ebp - 0xc0]
01121ea2: 51                       push ecx
01121ea3: 8d8550ffffff             lea eax, [ebp - 0xb0]
01121ea9: 52                       push edx
01121eaa: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
01121eb0: 50                       push eax
01121eb1: 8d9570ffffff             lea edx, [ebp - 0x90]
01121eb7: 51                       push ecx
01121eb8: 8d4580                   lea eax, [ebp - 0x80]
01121ebb: 52                       push edx
01121ebc: 50                       push eax
01121ebd: 6a07                     push 7
01121ebf: ff1548104000             call dword ptr [0x401048]
01121ec5: 83c420                   add esp, 0x20
01121ec8: c3                       ret 
01121ec9: 8b3524104000             mov esi, dword ptr [0x401024]
01121ecf: 8d4de0                   lea ecx, [ebp - 0x20]
01121ed2: ffd6                     call esi
01121ed4: 8d4dd0                   lea ecx, [ebp - 0x30]
01121ed7: ffd6                     call esi
01121ed9: 8d4dc0                   lea ecx, [ebp - 0x40]
01121edc: ffd6                     call esi
01121ede: 8d4db0                   lea ecx, [ebp - 0x50]
01121ee1: ffd6                     call esi
01121ee3: 8d4da0                   lea ecx, [ebp - 0x60]
01121ee6: ffd6                     call esi
01121ee8: 8d4d90                   lea ecx, [ebp - 0x70]
01121eeb: ffd6                     call esi
01121eed: c3                       ret 
01121eee: 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
01121ef1: 5f                       pop edi
01121ef2: 5e                       pop esi
01121ef3: 64890d00000000           mov dword ptr fs:[0], ecx
01121efa: 5b                       pop ebx
01121efb: 8be5                     mov esp, ebp
01121efd: 5d                       pop ebp
01121efe: c21000                   ret 0x10
