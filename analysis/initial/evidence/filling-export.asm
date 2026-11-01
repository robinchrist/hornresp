00a18bf1: 50                     push eax
00a18bf2: ff15f8114000           call dword ptr [0x4011f8]
00a18bf8: 50                     push eax
00a18bf9: 6800db4500             push 0x45db00
00a18bfe: ff15ac114000           call dword ptr [0x4011ac]
00a18c04: 83c408                 add esp, 8
00a18c07: c745fc71010000         mov dword ptr [ebp - 4], 0x171
00a18c0e: b904000000             mov ecx, 4
00a18c13: 6bc931                 imul ecx, ecx, 0x31
00a18c16: 8b55cc                 mov edx, dword ptr [ebp - 0x34]
00a18c19: 03d1                   add edx, ecx
00a18c1b: 899530ffffff           mov dword ptr [ebp - 0xd0], edx
00a18c21: c78528ffffff08400000   mov dword ptr [ebp - 0xd8], 0x4008
00a18c2b: 8d8528ffffff           lea eax, [ebp - 0xd8]
00a18c31: 50                     push eax
00a18c32: 8d4d88                 lea ecx, [ebp - 0x78]
00a18c35: 51                     push ecx
00a18c36: ff1504114000           call dword ptr [0x401104]
00a18c3c: c78520ffffffec2f4800   mov dword ptr [ebp - 0xe0], 0x482fec
00a18c46: c78518ffffff08000000   mov dword ptr [ebp - 0xe8], 8
00a18c50: 8d9518ffffff           lea edx, [ebp - 0xe8]
00a18c56: 52                     push edx
00a18c57: 8d4588                 lea eax, [ebp - 0x78]
00a18c5a: 50                     push eax
00a18c5b: 8d8d78ffffff           lea ecx, [ebp - 0x88]
00a18c61: 51                     push ecx
00a18c62: ff15f0114000           call dword ptr [0x4011f0]
00a18c68: 50                     push eax
00a18c69: 8d55ac                 lea edx, [ebp - 0x54]
00a18c6c: 52                     push edx
00a18c6d: ff15f8114000           call dword ptr [0x4011f8]
00a18c73: 50                     push eax
00a18c74: 68f45c4500             push 0x455cf4
00a18c79: ff15ac114000           call dword ptr [0x4011ac]
00a18c7f: 83c40c                 add esp, 0xc
00a18c82: 8d8578ffffff           lea eax, [ebp - 0x88]
00a18c88: 50                     push eax
00a18c89: 8d4d88                 lea ecx, [ebp - 0x78]
00a18c8c: 51                     push ecx
00a18c8d: 6a02                   push 2
00a18c8f: ff1548104000           call dword ptr [0x401048]
00a18c95: 83c40c                 add esp, 0xc
00a18c98: c745fc72010000         mov dword ptr [ebp - 4], 0x172
00a18c9f: ba04000000             mov edx, 4
00a18ca4: 6bd232                 imul edx, edx, 0x32
00a18ca7: 8b45cc                 mov eax, dword ptr [ebp - 0x34]
00a18caa: 03c2                   add eax, edx
00a18cac: 898530ffffff           mov dword ptr [ebp - 0xd0], eax
00a18cb2: c78528ffffff08400000   mov dword ptr [ebp - 0xd8], 0x4008
00a18cbc: 8d8d28ffffff           lea ecx, [ebp - 0xd8]
00a18cc2: 51                     push ecx
00a18cc3: 8d5588                 lea edx, [ebp - 0x78]
00a18cc6: 52                     push edx
00a18cc7: ff1504114000           call dword ptr [0x401104]
00a18ccd: c78520ffffff00304800   mov dword ptr [ebp - 0xe0], 0x483000
00a18cd7: c78518ffffff08000000   mov dword ptr [ebp - 0xe8], 8
00a18ce1: 8d8518ffffff           lea eax, [ebp - 0xe8]
00a18ce7: 50                     push eax
00a18ce8: 8d4d88                 lea ecx, [ebp - 0x78]
00a18ceb: 51                     push ecx
00a18cec: 8d9578ffffff           lea edx, [ebp - 0x88]
00a18cf2: 52                     push edx
00a18cf3: ff15f0114000           call dword ptr [0x4011f0]
00a18cf9: 50                     push eax
00a18cfa: 8d45ac                 lea eax, [ebp - 0x54]
00a18cfd: 50                     push eax
00a18cfe: ff15f8114000           call dword ptr [0x4011f8]
00a18d04: 50                     push eax
00a18d05: 68f45c4500             push 0x455cf4
00a18d0a: ff15ac114000           call dword ptr [0x4011ac]
00a18d10: 83c40c                 add esp, 0xc
00a18d13: 8d8d78ffffff           lea ecx, [ebp - 0x88]
00a18d19: 51                     push ecx
00a18d1a: 8d5588                 lea edx, [ebp - 0x78]
00a18d1d: 52                     push edx
00a18d1e: 6a02                   push 2
00a18d20: ff1548104000           call dword ptr [0x401048]
00a18d26: 83c40c                 add esp, 0xc
00a18d29: c745fc73010000         mov dword ptr [ebp - 4], 0x173
00a18d30: b804000000             mov eax, 4
00a18d35: 6bc033                 imul eax, eax, 0x33
00a18d38: 8b4dcc                 mov ecx, dword ptr [ebp - 0x34]
00a18d3b: 03c8                   add ecx, eax
00a18d3d: 898d30ffffff           mov dword ptr [ebp - 0xd0], ecx
00a18d43: c78528ffffff08400000   mov dword ptr [ebp - 0xd8], 0x4008
00a18d4d: 8d9528ffffff           lea edx, [ebp - 0xd8]
00a18d53: 52                     push edx
00a18d54: 8d4588                 lea eax, [ebp - 0x78]
00a18d57: 50                     push eax
00a18d58: ff1504114000           call dword ptr [0x401104]
00a18d5e: c78520ffffff14304800   mov dword ptr [ebp - 0xe0], 0x483014
