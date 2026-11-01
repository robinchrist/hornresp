
0x73529e6b export=0x73529e6b IAT=0x0
73529e6b: 55                     push ebp
73529e6c: 8bec                   mov ebp, esp
73529e6e: 51                     push ecx
73529e6f: 53                     push ebx
73529e70: 56                     push esi
73529e71: 57                     push edi
73529e72: 8b7d10                 mov edi, dword ptr [ebp + 0x10]
73529e75: 85ff                   test edi, edi
73529e77: 7507                   jne 0x73529e80
73529e79: 6a09                   push 9
73529e7b: e8d9b4f1ff             call 0x73445359
73529e80: 8b5d08                 mov ebx, dword ptr [ebp + 8]
73529e83: 668b03                 mov ax, word ptr [ebx]
73529e86: f6c420                 test ah, 0x20
73529e89: 0f84f9010000           je 0x7352a088
73529e8f: f6c440                 test ah, 0x40
73529e92: 8b4308                 mov eax, dword ptr [ebx + 8]
73529e95: 7402                   je 0x73529e99
73529e97: 8b00                   mov eax, dword ptr [eax]
73529e99: 85c0                   test eax, eax
73529e9b: 894510                 mov dword ptr [ebp + 0x10], eax
73529e9e: 7507                   jne 0x73529ea7
73529ea0: 6a09                   push 9
73529ea2: e8b2b4f1ff             call 0x73445359
73529ea7: ff7518                 push dword ptr [ebp + 0x18]
73529eaa: 57                     push edi
73529eab: 8b7d0c                 mov edi, dword ptr [ebp + 0xc]
73529eae: 8d4710                 lea eax, [edi + 0x10]
73529eb1: 50                     push eax
73529eb2: ff7510                 push dword ptr [ebp + 0x10]
73529eb5: e88d100000             call 0x7352af47
73529eba: f6451404               test byte ptr [ebp + 0x14], 4
73529ebe: 8bf0                   mov esi, eax
73529ec0: 0f843a010000           je 0x7352a000
73529ec6: 668b1b                 mov bx, word ptr [ebx]
73529ec9: 81e3ff0f0000           and ebx, 0xfff
73529ecf: 83fb09                 cmp ebx, 9
73529ed2: 0f8f8a000000           jg 0x73529f62
73529ed8: 7471                   je 0x73529f4b
73529eda: 4b                     dec ebx
73529edb: 4b                     dec ebx
73529edc: 7462                   je 0x73529f40
73529ede: 4b                     dec ebx
73529edf: 7455                   je 0x73529f36
73529ee1: 4b                     dec ebx
73529ee2: 7448                   je 0x73529f2c
73529ee4: 4b                     dec ebx
73529ee5: 743d                   je 0x73529f24
73529ee7: 4b                     dec ebx
73529ee8: 742d                   je 0x73529f17
73529eea: 4b                     dec ebx
73529eeb: 7420                   je 0x73529f0d
73529eed: 4b                     dec ebx
73529eee: 0f8502010000           jne 0x73529ff6
73529ef4: 57                     push edi
73529ef5: e870eff1ff             call 0x73448e6a
73529efa: ff36                   push dword ptr [esi]
73529efc: 8bf8                   mov edi, eax
73529efe: ff15e0194273           call dword ptr [0x734219e0]
73529f04: 893e                   mov dword ptr [esi], edi
73529f06: 5f                     pop edi
73529f07: 5e                     pop esi
73529f08: 5b                     pop ebx
73529f09: c9                     leave 
73529f0a: c21400                 ret 0x14

0x73529b0a export=0x73529b0a IAT=0x0
73529b0a: 55                     push ebp
73529b0b: 8bec                   mov ebp, esp
73529b0d: 83ec14                 sub esp, 0x14
73529b10: 53                     push ebx
73529b11: 56                     push esi
73529b12: 33f6                   xor esi, esi
73529b14: 57                     push edi
73529b15: 397510                 cmp dword ptr [ebp + 0x10], esi
73529b18: 8975fc                 mov dword ptr [ebp - 4], esi
73529b1b: 7507                   jne 0x73529b24
73529b1d: 6a09                   push 9
73529b1f: e835b8f1ff             call 0x73445359
73529b24: 8b5d08                 mov ebx, dword ptr [ebp + 8]
73529b27: 668b03                 mov ax, word ptr [ebx]
73529b2a: f6c420                 test ah, 0x20
73529b2d: 0f8467010000           je 0x73529c9a
73529b33: f6c440                 test ah, 0x40
73529b36: 8b4308                 mov eax, dword ptr [ebx + 8]
73529b39: 7402                   je 0x73529b3d
73529b3b: 8b00                   mov eax, dword ptr [eax]
73529b3d: 3bc6                   cmp eax, esi
73529b3f: 894508                 mov dword ptr [ebp + 8], eax
73529b42: 7507                   jne 0x73529b4b
73529b44: 6a09                   push 9
73529b46: e80eb8f1ff             call 0x73445359
73529b4b: ff7518                 push dword ptr [ebp + 0x18]
73529b4e: ff7510                 push dword ptr [ebp + 0x10]
73529b51: ff750c                 push dword ptr [ebp + 0xc]
73529b54: ff7508                 push dword ptr [ebp + 8]
73529b57: e8eb130000             call 0x7352af47
73529b5c: 668b3b                 mov di, word ptr [ebx]
73529b5f: 8b5d14                 mov ebx, dword ptr [ebp + 0x14]
73529b62: 81e7ff0f0000           and edi, 0xfff
73529b68: 8bf0                   mov esi, eax
73529b6a: 897d10                 mov dword ptr [ebp + 0x10], edi
73529b6d: 83ff09                 cmp edi, 9
73529b70: 766d                   jbe 0x73529bdf
73529b72: 8bc7                   mov eax, edi
73529b74: 83e80a                 sub eax, 0xa
73529b77: 0f8407010000           je 0x73529c84
73529b7d: 48                     dec eax
73529b7e: 0f84c2010000           je 0x73529d46
73529b84: 48                     dec eax
73529b85: 7532                   jne 0x73529bb9
73529b87: 0fb73e                 movzx edi, word ptr [esi]
73529b8a: f7c700200000           test edi, 0x2000
73529b90: 897d10                 mov dword ptr [ebp + 0x10], edi
73529b93: 0f8578010000           jne 0x73529d11
73529b99: 83ff24                 cmp edi, 0x24
73529b9c: 0f848b010000           je 0x73529d2d
73529ba2: 83ff0e                 cmp edi, 0xe
73529ba5: 7403                   je 0x73529baa
73529ba7: 83c608                 add esi, 8
73529baa: 83ff09                 cmp edi, 9
73529bad: 8b7d10                 mov edi, dword ptr [ebp + 0x10]
73529bb0: c745fc01000000         mov dword ptr [ebp - 4], 1
73529bb7: ebb7                   jmp 0x73529b70
