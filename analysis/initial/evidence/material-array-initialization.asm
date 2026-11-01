
0xa45597
00a4555a: sbb ebx, ebx
00a4555c: inc ebx
00a4555d: neg ebx
00a4555f: call dword ptr [0x4012ec]
00a45565: lea ecx, [ebp - 0x24]
00a45568: lea edx, [ebp - 0x20]
00a4556b: push ecx
00a4556c: push edx
00a4556d: push 2
00a4556f: call dword ptr [0x401060]
00a45575: add esp, 0xc
00a45578: mov dword ptr [ebp - 0x6c], 0x4522bc
00a4557f: test bx, bx
00a45582: mov dword ptr [ebp - 0x74], 8
00a45589: lea edx, [ebp - 0x74]
00a4558c: lea ecx, [ebp - 0x34]
00a4558f: je 0xa4579a
00a45595: call esi
00a45597: mov ecx, dword ptr [edi + 0xb08]
00a4559d: push 1
00a4559f: lea eax, [ebp - 0x34]
00a455a2: push 1
00a455a4: push eax
00a455a5: lea edx, [ebp - 0x44]
00a455a8: push ecx
00a455a9: push edx
00a455aa: call dword ptr [0x401090]
00a455b0: mov eax, dword ptr [0x11890b4]
00a455b5: test eax, eax
00a455b7: jne 0xa455ce
00a455b9: push 0x11890b4
00a455be: push 0x43047c
00a455c3: call dword ptr [0x401218]
00a455c9: mov eax, dword ptr [0x11890b4]
00a455ce: mov ecx, dword ptr [eax]
00a455d0: push eax
00a455d1: call dword ptr [ecx + 0x334]
00a455d7: lea edx, [ebp - 0x20]

0xa45e9e
00a45e54: call esi
00a45e56: mov ecx, dword ptr [edi + 0x1f8]
00a45e5c: mov eax, dword ptr [0x1188e4c]
00a45e61: mov edx, dword ptr [ecx + 0x18]
00a45e64: mov dword ptr [ebp - 0x74], 8
00a45e6b: mov dword ptr [ebp - 0x6c], edx
00a45e6e: lea edx, [ebp - 0x74]
00a45e71: lea ecx, [eax + 0x50]
00a45e74: call esi
00a45e76: mov edx, dword ptr [edi + 0xad0]
00a45e7c: mov ecx, dword ptr [0x1188e4c]
00a45e82: add edx, 0x10
00a45e85: add ecx, 0xe0
00a45e8b: call esi
00a45e8d: mov edx, dword ptr [0x1188e24]
00a45e93: cmp word ptr [edx], 0
00a45e97: je 0xa45ec6
00a45e99: mov eax, dword ptr [0x1188e4c]
00a45e9e: mov edx, dword ptr [edi + 0xb08]
00a45ea4: add edx, 0x10
00a45ea7: lea ecx, [eax + 0xf0]
00a45ead: call esi
00a45eaf: mov edx, dword ptr [edi + 0xb24]
00a45eb5: mov ecx, dword ptr [0x1188e4c]
00a45ebb: add edx, 0x10
00a45ebe: add ecx, 0x120
00a45ec4: jmp 0xa45f0e
00a45ec6: cmp word ptr [0x1188e32], 0
00a45ece: je 0xa45ee3
00a45ed0: mov eax, dword ptr [0x1188e4c]
00a45ed5: lea edx, [edi + 0x370]
00a45edb: lea ecx, [eax + 0xf0]
00a45ee1: jmp 0xa45ef8
00a45ee3: mov edx, dword ptr [edi + 0xb40]
00a45ee9: mov ecx, dword ptr [0x1188e4c]
00a45eef: add edx, 0x10
00a45ef2: add ecx, 0xf0
00a45ef8: call esi

0xa4612a
00a460df: call esi
00a460e1: mov ecx, dword ptr [edi + 0x1f8]
00a460e7: mov eax, dword ptr [0x1188e70]
00a460ec: mov edx, dword ptr [ecx + 0x1c]
00a460ef: lea ecx, [eax + 0x50]
00a460f2: mov dword ptr [ebp - 0x6c], edx
00a460f5: lea edx, [ebp - 0x74]
00a460f8: mov dword ptr [ebp - 0x74], 8
00a460ff: call esi
00a46101: mov edx, dword ptr [edi + 0xad0]
00a46107: mov ecx, dword ptr [0x1188e70]
00a4610d: add edx, 0x20
00a46110: add ecx, 0xe0
00a46116: call esi
00a46118: mov edx, dword ptr [0x1188e24]
00a4611e: cmp word ptr [edx + 2], 0
00a46123: je 0xa46143
00a46125: mov eax, dword ptr [0x1188e70]
00a4612a: mov edx, dword ptr [edi + 0xb08]
00a46130: add edx, 0x20
00a46133: lea ecx, [eax + 0xf0]
00a46139: call esi
00a4613b: mov edx, dword ptr [edi + 0xb24]
00a46141: jmp 0xa4615f
00a46143: mov eax, dword ptr [0x1188e70]
00a46148: mov edx, dword ptr [edi + 0xb40]
00a4614e: add edx, 0x20
00a46151: lea ecx, [eax + 0xf0]
00a46157: call esi
00a46159: mov edx, dword ptr [edi + 0xb94]
00a4615f: mov ecx, dword ptr [0x1188e70]
00a46165: add edx, 0x20
00a46168: add ecx, 0x120
00a4616e: call esi
00a46170: mov eax, dword ptr [0x1188e70]
00a46175: mov edx, dword ptr [edi + 0xbb0]
00a4617b: add edx, 0x20
00a4617e: lea ecx, [eax + 0x100]
