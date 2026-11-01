00a1dac0 55                       push ebp
00a1dac1 8bec                     mov ebp, esp
00a1dac3 83ec14                   sub esp, 0x14
00a1dac6 6886714100               push 0x417186
00a1dacb 64a100000000             mov eax, dword ptr fs:[0]
00a1dad1 50                       push eax
00a1dad2 64892500000000           mov dword ptr fs:[0], esp
00a1dad9 81ec2c020000             sub esp, 0x22c
00a1dadf 53                       push ebx
00a1dae0 56                       push esi
00a1dae1 57                       push edi
00a1dae2 8965ec                   mov dword ptr [ebp - 0x14], esp
00a1dae5 c745f0f88e4000           mov dword ptr [ebp - 0x10], 0x408ef8
00a1daec 33db                     xor ebx, ebx
00a1daee 895df4                   mov dword ptr [ebp - 0xc], ebx
00a1daf1 895df8                   mov dword ptr [ebp - 8], ebx
00a1daf4 895dd4                   mov dword ptr [ebp - 0x2c], ebx
00a1daf7 895dc4                   mov dword ptr [ebp - 0x3c], ebx
00a1dafa 895db4                   mov dword ptr [ebp - 0x4c], ebx
00a1dafd 895da4                   mov dword ptr [ebp - 0x5c], ebx
00a1db00 895d94                   mov dword ptr [ebp - 0x6c], ebx
00a1db03 895d84                   mov dword ptr [ebp - 0x7c], ebx
00a1db06 899d70ffffff             mov dword ptr [ebp - 0x90], ebx
00a1db0c 899d60ffffff             mov dword ptr [ebp - 0xa0], ebx
00a1db12 899d50ffffff             mov dword ptr [ebp - 0xb0], ebx
00a1db18 899d4cffffff             mov dword ptr [ebp - 0xb4], ebx
00a1db1e 899d3cffffff             mov dword ptr [ebp - 0xc4], ebx
00a1db24 899d2cffffff             mov dword ptr [ebp - 0xd4], ebx
00a1db2a 899d1cffffff             mov dword ptr [ebp - 0xe4], ebx
00a1db30 899d0cffffff             mov dword ptr [ebp - 0xf4], ebx
00a1db36 899dfcfeffff             mov dword ptr [ebp - 0x104], ebx
00a1db3c 899df8feffff             mov dword ptr [ebp - 0x108], ebx
00a1db42 899df4feffff             mov dword ptr [ebp - 0x10c], ebx
00a1db48 899df0feffff             mov dword ptr [ebp - 0x110], ebx
00a1db4e 899de0feffff             mov dword ptr [ebp - 0x120], ebx
00a1db54 899dd0feffff             mov dword ptr [ebp - 0x130], ebx
00a1db5a 899dc0feffff             mov dword ptr [ebp - 0x140], ebx
00a1db60 899db0feffff             mov dword ptr [ebp - 0x150], ebx
00a1db66 899da0feffff             mov dword ptr [ebp - 0x160], ebx
00a1db6c 899d90feffff             mov dword ptr [ebp - 0x170], ebx
00a1db72 899d80feffff             mov dword ptr [ebp - 0x180], ebx
00a1db78 899d70feffff             mov dword ptr [ebp - 0x190], ebx
00a1db7e 899d60feffff             mov dword ptr [ebp - 0x1a0], ebx
00a1db84 899d50feffff             mov dword ptr [ebp - 0x1b0], ebx
00a1db8a 899d40feffff             mov dword ptr [ebp - 0x1c0], ebx
00a1db90 899d30feffff             mov dword ptr [ebp - 0x1d0], ebx
00a1db96 899d20feffff             mov dword ptr [ebp - 0x1e0], ebx
00a1db9c 899d10feffff             mov dword ptr [ebp - 0x1f0], ebx
00a1dba2 899d68feffff             mov dword ptr [ebp - 0x198], ebx
00a1dba8 c78560feffff02000000     mov dword ptr [ebp - 0x1a0], 2
00a1dbb2 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1dbb8 8b7d08                   mov edi, dword ptr [ebp + 8]
00a1dbbb 8d8fd8040000             lea ecx, [edi + 0x4d8]
00a1dbc1 8b3518104000             mov esi, dword ptr [0x401018]
00a1dbc7 ffd6                     call esi
00a1dbc9 899d68feffff             mov dword ptr [ebp - 0x198], ebx
00a1dbcf c78560feffff02000000     mov dword ptr [ebp - 0x1a0], 2
00a1dbd9 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1dbdf b9dc721801               mov ecx, 0x11872dc
00a1dbe4 ffd6                     call esi
00a1dbe6 8b07                     mov eax, dword ptr [edi]
00a1dbe8 57                       push edi
00a1dbe9 ff9048030000             call dword ptr [eax + 0x348]
00a1dbef 50                       push eax
00a1dbf0 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1dbf6 51                       push ecx
00a1dbf7 ff15e4104000             call dword ptr [0x4010e4]
00a1dbfd 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1dc03 8b10                     mov edx, dword ptr [eax]
00a1dc05 8d8df0feffff             lea ecx, [ebp - 0x110]
00a1dc0b 51                       push ecx
00a1dc0c 6a1d                     push 0x1d
00a1dc0e 50                       push eax
00a1dc0f ff5240                   call dword ptr [edx + 0x40]
00a1dc12 dbe2                     fnclex 
00a1dc14 3bc3                     cmp eax, ebx
00a1dc16 7d15                     jge 0xa1dc2d
00a1dc18 6a40                     push 0x40
00a1dc1a 6868214500               push 0x452168
00a1dc1f 8b9504feffff             mov edx, dword ptr [ebp - 0x1fc]
00a1dc25 52                       push edx
00a1dc26 50                       push eax
00a1dc27 ff15a0104000             call dword ptr [0x4010a0]
00a1dc2d 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1dc33 8985fcfdffff             mov dword ptr [ebp - 0x204], eax
00a1dc39 8b08                     mov ecx, dword ptr [eax]
00a1dc3b 8d95f8feffff             lea edx, [ebp - 0x108]
00a1dc41 52                       push edx
00a1dc42 50                       push eax
00a1dc43 ff5150                   call dword ptr [ecx + 0x50]
00a1dc46 dbe2                     fnclex 
00a1dc48 3bc3                     cmp eax, ebx
00a1dc4a 7d15                     jge 0xa1dc61
00a1dc4c 6a50                     push 0x50
00a1dc4e 68f0074500               push 0x4507f0
00a1dc53 8b8dfcfdffff             mov ecx, dword ptr [ebp - 0x204]
00a1dc59 51                       push ecx
00a1dc5a 50                       push eax
00a1dc5b ff15a0104000             call dword ptr [0x4010a0]
00a1dc61 8b95f8feffff             mov edx, dword ptr [ebp - 0x108]
00a1dc67 52                       push edx
00a1dc68 6894574500               push 0x455794
00a1dc6d ff1544114000             call dword ptr [0x401144]
00a1dc73 f7d8                     neg eax
00a1dc75 1bc0                     sbb eax, eax
00a1dc77 f7d8                     neg eax
00a1dc79 f7d8                     neg eax
00a1dc7b 660b052a841801           or ax, word ptr [0x118842a]
00a1dc82 0b0528841801             or eax, dword ptr [0x1188428]
00a1dc88 8985f4fdffff             mov dword ptr [ebp - 0x20c], eax
00a1dc8e 8d8df8feffff             lea ecx, [ebp - 0x108]
00a1dc94 ff15ec124000             call dword ptr [0x4012ec]
00a1dc9a 8d85f0feffff             lea eax, [ebp - 0x110]
00a1dca0 50                       push eax
00a1dca1 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1dca7 51                       push ecx
00a1dca8 6a02                     push 2
00a1dcaa ff1560104000             call dword ptr [0x401060]
00a1dcb0 83c40c                   add esp, 0xc
00a1dcb3 66399df4fdffff           cmp word ptr [ebp - 0x20c], bx
00a1dcba 0f85f4200000             jne 0xa1fdb4
00a1dcc0 c78568feffff01000000     mov dword ptr [ebp - 0x198], 1
00a1dcca c78560feffff02800000     mov dword ptr [ebp - 0x1a0], 0x8002
00a1dcd4 668b97bc050000           mov dx, word ptr [edi + 0x5bc]
00a1dcdb 66899548feffff           mov word ptr [ebp - 0x1b8], dx
00a1dce2 c78540feffff0b000000     mov dword ptr [ebp - 0x1c0], 0xb
00a1dcec 8b550c                   mov edx, dword ptr [ebp + 0xc]
00a1dcef 8d8d50feffff             lea ecx, [ebp - 0x1b0]
00a1dcf5 ff1520104000             call dword ptr [0x401020]
00a1dcfb 50                       push eax
00a1dcfc 8d8560feffff             lea eax, [ebp - 0x1a0]
00a1dd02 50                       push eax
00a1dd03 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1dd09 51                       push ecx
00a1dd0a ff1564124000             call dword ptr [0x401264]
00a1dd10 50                       push eax
00a1dd11 8d9540feffff             lea edx, [ebp - 0x1c0]
00a1dd17 52                       push edx
00a1dd18 8d85d0feffff             lea eax, [ebp - 0x130]
00a1dd1e 50                       push eax
00a1dd1f ff1598114000             call dword ptr [0x401198]
00a1dd25 50                       push eax
00a1dd26 ff1508114000             call dword ptr [0x401108]
00a1dd2c 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1dd32 8d8d40feffff             lea ecx, [ebp - 0x1c0]
00a1dd38 ff1524104000             call dword ptr [0x401024]
00a1dd3e 66399d04feffff           cmp word ptr [ebp - 0x1fc], bx
00a1dd45 0f8569200000             jne 0xa1fdb4
00a1dd4b 8b0f                     mov ecx, dword ptr [edi]
00a1dd4d 57                       push edi
00a1dd4e ff9134030000             call dword ptr [ecx + 0x334]
00a1dd54 50                       push eax
00a1dd55 8d95f4feffff             lea edx, [ebp - 0x10c]
00a1dd5b 52                       push edx
00a1dd5c ff15e4104000             call dword ptr [0x4010e4]
00a1dd62 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1dd68 8b08                     mov ecx, dword ptr [eax]
00a1dd6a 8d95f0feffff             lea edx, [ebp - 0x110]
00a1dd70 52                       push edx
00a1dd71 6a01                     push 1
00a1dd73 50                       push eax
00a1dd74 ff5140                   call dword ptr [ecx + 0x40]
00a1dd77 dbe2                     fnclex 
00a1dd79 3bc3                     cmp eax, ebx
00a1dd7b 7d15                     jge 0xa1dd92
00a1dd7d 6a40                     push 0x40
00a1dd7f 6868214500               push 0x452168
00a1dd84 8b8d04feffff             mov ecx, dword ptr [ebp - 0x1fc]
00a1dd8a 51                       push ecx
00a1dd8b 50                       push eax
00a1dd8c ff15a0104000             call dword ptr [0x4010a0]
00a1dd92 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1dd98 899df0feffff             mov dword ptr [ebp - 0x110], ebx
00a1dd9e 8985e8feffff             mov dword ptr [ebp - 0x118], eax
00a1dda4 c785e0feffff09000000     mov dword ptr [ebp - 0x120], 9
00a1ddae 8d95e0feffff             lea edx, [ebp - 0x120]
00a1ddb4 b9b0721801               mov ecx, 0x11872b0
00a1ddb9 ffd6                     call esi
00a1ddbb 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1ddc1 ff15e8124000             call dword ptr [0x4012e8]
00a1ddc7 8b17                     mov edx, dword ptr [edi]
00a1ddc9 57                       push edi
00a1ddca ff9234030000             call dword ptr [edx + 0x334]
00a1ddd0 50                       push eax
00a1ddd1 8d85f4feffff             lea eax, [ebp - 0x10c]
00a1ddd7 50                       push eax
00a1ddd8 ff15e4104000             call dword ptr [0x4010e4]
00a1ddde 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1dde4 8b08                     mov ecx, dword ptr [eax]
00a1dde6 8d95f0feffff             lea edx, [ebp - 0x110]
00a1ddec 52                       push edx
00a1dded 6a02                     push 2
00a1ddef 50                       push eax
00a1ddf0 ff5140                   call dword ptr [ecx + 0x40]
00a1ddf3 dbe2                     fnclex 
00a1ddf5 3bc3                     cmp eax, ebx
00a1ddf7 7d15                     jge 0xa1de0e
00a1ddf9 6a40                     push 0x40
00a1ddfb 6868214500               push 0x452168
00a1de00 8b8d04feffff             mov ecx, dword ptr [ebp - 0x1fc]
00a1de06 51                       push ecx
00a1de07 50                       push eax
00a1de08 ff15a0104000             call dword ptr [0x4010a0]
00a1de0e 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1de14 899df0feffff             mov dword ptr [ebp - 0x110], ebx
00a1de1a 8985e8feffff             mov dword ptr [ebp - 0x118], eax
00a1de20 c785e0feffff09000000     mov dword ptr [ebp - 0x120], 9
00a1de2a 8d95e0feffff             lea edx, [ebp - 0x120]
00a1de30 b9e8781801               mov ecx, 0x11878e8
00a1de35 ffd6                     call esi
00a1de37 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1de3d ff15e8124000             call dword ptr [0x4012e8]
00a1de43 8b17                     mov edx, dword ptr [edi]
00a1de45 57                       push edi
00a1de46 ff9234030000             call dword ptr [edx + 0x334]
00a1de4c 50                       push eax
00a1de4d 8d85f4feffff             lea eax, [ebp - 0x10c]
00a1de53 50                       push eax
00a1de54 ff15e4104000             call dword ptr [0x4010e4]
00a1de5a 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1de60 8b08                     mov ecx, dword ptr [eax]
00a1de62 8d95f0feffff             lea edx, [ebp - 0x110]
00a1de68 52                       push edx
00a1de69 6a14                     push 0x14
00a1de6b 50                       push eax
00a1de6c ff5140                   call dword ptr [ecx + 0x40]
00a1de6f dbe2                     fnclex 
00a1de71 3bc3                     cmp eax, ebx
00a1de73 7d15                     jge 0xa1de8a
00a1de75 6a40                     push 0x40
00a1de77 6868214500               push 0x452168
00a1de7c 8b8d04feffff             mov ecx, dword ptr [ebp - 0x1fc]
00a1de82 51                       push ecx
00a1de83 50                       push eax
00a1de84 ff15a0104000             call dword ptr [0x4010a0]
00a1de8a 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1de90 899df0feffff             mov dword ptr [ebp - 0x110], ebx
00a1de96 8985e8feffff             mov dword ptr [ebp - 0x118], eax
00a1de9c c785e0feffff09000000     mov dword ptr [ebp - 0x120], 9
00a1dea6 8d95e0feffff             lea edx, [ebp - 0x120]
00a1deac b950791801               mov ecx, 0x1187950
00a1deb1 ffd6                     call esi
00a1deb3 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1deb9 ff15e8124000             call dword ptr [0x4012e8]
00a1debf 8b17                     mov edx, dword ptr [edi]
00a1dec1 57                       push edi
00a1dec2 ff9234030000             call dword ptr [edx + 0x334]
00a1dec8 50                       push eax
00a1dec9 8d85f4feffff             lea eax, [ebp - 0x10c]
00a1decf 50                       push eax
00a1ded0 ff15e4104000             call dword ptr [0x4010e4]
00a1ded6 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1dedc 8b08                     mov ecx, dword ptr [eax]
00a1dede 8d95f0feffff             lea edx, [ebp - 0x110]
00a1dee4 52                       push edx
00a1dee5 6a15                     push 0x15
00a1dee7 50                       push eax
00a1dee8 ff5140                   call dword ptr [ecx + 0x40]
00a1deeb dbe2                     fnclex 
00a1deed 3bc3                     cmp eax, ebx
00a1deef 7d15                     jge 0xa1df06
00a1def1 6a40                     push 0x40
00a1def3 6868214500               push 0x452168
00a1def8 8b8d04feffff             mov ecx, dword ptr [ebp - 0x1fc]
00a1defe 51                       push ecx
00a1deff 50                       push eax
00a1df00 ff15a0104000             call dword ptr [0x4010a0]
00a1df06 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1df0c 899df0feffff             mov dword ptr [ebp - 0x110], ebx
00a1df12 8985e8feffff             mov dword ptr [ebp - 0x118], eax
00a1df18 c785e0feffff09000000     mov dword ptr [ebp - 0x120], 9
00a1df22 8d95e0feffff             lea edx, [ebp - 0x120]
00a1df28 b9d0711801               mov ecx, 0x11871d0
00a1df2d ffd6                     call esi
00a1df2f 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1df35 ff15e8124000             call dword ptr [0x4012e8]
00a1df3b 8b17                     mov edx, dword ptr [edi]
00a1df3d 57                       push edi
00a1df3e ff9234030000             call dword ptr [edx + 0x334]
00a1df44 50                       push eax
00a1df45 8d85f4feffff             lea eax, [ebp - 0x10c]
00a1df4b 50                       push eax
00a1df4c ff15e4104000             call dword ptr [0x4010e4]
00a1df52 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1df58 8b08                     mov ecx, dword ptr [eax]
00a1df5a 8d95f0feffff             lea edx, [ebp - 0x110]
00a1df60 52                       push edx
00a1df61 6a16                     push 0x16
00a1df63 50                       push eax
00a1df64 ff5140                   call dword ptr [ecx + 0x40]
00a1df67 dbe2                     fnclex 
00a1df69 3bc3                     cmp eax, ebx
00a1df6b 7d15                     jge 0xa1df82
00a1df6d 6a40                     push 0x40
00a1df6f 6868214500               push 0x452168
00a1df74 8b8d04feffff             mov ecx, dword ptr [ebp - 0x1fc]
00a1df7a 51                       push ecx
00a1df7b 50                       push eax
00a1df7c ff15a0104000             call dword ptr [0x4010a0]
00a1df82 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1df88 8985fcfdffff             mov dword ptr [ebp - 0x204], eax
00a1df8e 8b10                     mov edx, dword ptr [eax]
00a1df90 8d8df8feffff             lea ecx, [ebp - 0x108]
00a1df96 51                       push ecx
00a1df97 50                       push eax
00a1df98 ff92a0000000             call dword ptr [edx + 0xa0]
00a1df9e dbe2                     fnclex 
00a1dfa0 3bc3                     cmp eax, ebx
00a1dfa2 7d18                     jge 0xa1dfbc
00a1dfa4 68a0000000               push 0xa0
00a1dfa9 68dc324500               push 0x4532dc
00a1dfae 8b95fcfdffff             mov edx, dword ptr [ebp - 0x204]
00a1dfb4 52                       push edx
00a1dfb5 50                       push eax
00a1dfb6 ff15a0104000             call dword ptr [0x4010a0]
00a1dfbc 8b85f8feffff             mov eax, dword ptr [ebp - 0x108]
00a1dfc2 50                       push eax
00a1dfc3 ff1514124000             call dword ptr [0x401214]
00a1dfc9 833d0070180100           cmp dword ptr [0x1187000], 0
00a1dfd0 7508                     jne 0xa1dfda
00a1dfd2 dc3570264000             fdiv qword ptr [0x402670]
00a1dfd8 eb11                     jmp 0xa1dfeb
00a1dfda ff3574264000             push dword ptr [0x402674]
00a1dfe0 ff3570264000             push dword ptr [0x402670]
00a1dfe6 e8b9919fff               call 0x4171a4
00a1dfeb dd9d68feffff             fstp qword ptr [ebp - 0x198]
00a1dff1 c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1dffb 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1e001 b950761801               mov ecx, 0x1187650
00a1e006 ffd6                     call esi
00a1e008 8d8df8feffff             lea ecx, [ebp - 0x108]
00a1e00e ff15ec124000             call dword ptr [0x4012ec]
00a1e014 8d8df0feffff             lea ecx, [ebp - 0x110]
00a1e01a 51                       push ecx
00a1e01b 8d95f4feffff             lea edx, [ebp - 0x10c]
00a1e021 52                       push edx
00a1e022 6a02                     push 2
00a1e024 ff1560104000             call dword ptr [0x401060]
00a1e02a 83c40c                   add esp, 0xc
00a1e02d 8b07                     mov eax, dword ptr [edi]
00a1e02f 57                       push edi
00a1e030 ff9034030000             call dword ptr [eax + 0x334]
00a1e036 50                       push eax
00a1e037 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e03d 51                       push ecx
00a1e03e ff15e4104000             call dword ptr [0x4010e4]
00a1e044 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1e04a 8b10                     mov edx, dword ptr [eax]
00a1e04c 8d8df0feffff             lea ecx, [ebp - 0x110]
00a1e052 51                       push ecx
00a1e053 6a17                     push 0x17
00a1e055 50                       push eax
00a1e056 ff5240                   call dword ptr [edx + 0x40]
00a1e059 dbe2                     fnclex 
00a1e05b 3bc3                     cmp eax, ebx
00a1e05d 7d15                     jge 0xa1e074
00a1e05f 6a40                     push 0x40
00a1e061 6868214500               push 0x452168
00a1e066 8b9504feffff             mov edx, dword ptr [ebp - 0x1fc]
00a1e06c 52                       push edx
00a1e06d 50                       push eax
00a1e06e ff15a0104000             call dword ptr [0x4010a0]
00a1e074 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1e07a 899df0feffff             mov dword ptr [ebp - 0x110], ebx
00a1e080 8985e8feffff             mov dword ptr [ebp - 0x118], eax
00a1e086 c785e0feffff09000000     mov dword ptr [ebp - 0x120], 9
00a1e090 8d95e0feffff             lea edx, [ebp - 0x120]
00a1e096 b9cc781801               mov ecx, 0x11878cc
00a1e09b ffd6                     call esi
00a1e09d 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e0a3 ff15e8124000             call dword ptr [0x4012e8]
00a1e0a9 8b07                     mov eax, dword ptr [edi]
00a1e0ab 57                       push edi
00a1e0ac ff9034030000             call dword ptr [eax + 0x334]
00a1e0b2 50                       push eax
00a1e0b3 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e0b9 51                       push ecx
00a1e0ba ff15e4104000             call dword ptr [0x4010e4]
00a1e0c0 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1e0c6 8b10                     mov edx, dword ptr [eax]
00a1e0c8 8d8df0feffff             lea ecx, [ebp - 0x110]
00a1e0ce 51                       push ecx
00a1e0cf 6a18                     push 0x18
00a1e0d1 50                       push eax
00a1e0d2 ff5240                   call dword ptr [edx + 0x40]
00a1e0d5 dbe2                     fnclex 
00a1e0d7 3bc3                     cmp eax, ebx
00a1e0d9 7d15                     jge 0xa1e0f0
00a1e0db 6a40                     push 0x40
00a1e0dd 6868214500               push 0x452168
00a1e0e2 8b9504feffff             mov edx, dword ptr [ebp - 0x1fc]
00a1e0e8 52                       push edx
00a1e0e9 50                       push eax
00a1e0ea ff15a0104000             call dword ptr [0x4010a0]
00a1e0f0 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1e0f6 899df0feffff             mov dword ptr [ebp - 0x110], ebx
00a1e0fc 8985e8feffff             mov dword ptr [ebp - 0x118], eax
00a1e102 c785e0feffff09000000     mov dword ptr [ebp - 0x120], 9
00a1e10c 8d95e0feffff             lea edx, [ebp - 0x120]
00a1e112 b958711801               mov ecx, 0x1187158
00a1e117 ffd6                     call esi
00a1e119 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e11f ff15e8124000             call dword ptr [0x4012e8]
00a1e125 8b07                     mov eax, dword ptr [edi]
00a1e127 57                       push edi
00a1e128 ff9034030000             call dword ptr [eax + 0x334]
00a1e12e 50                       push eax
00a1e12f 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e135 51                       push ecx
00a1e136 ff15e4104000             call dword ptr [0x4010e4]
00a1e13c 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1e142 8b10                     mov edx, dword ptr [eax]
00a1e144 8d8df0feffff             lea ecx, [ebp - 0x110]
00a1e14a 51                       push ecx
00a1e14b 6a19                     push 0x19
00a1e14d 50                       push eax
00a1e14e ff5240                   call dword ptr [edx + 0x40]
00a1e151 dbe2                     fnclex 
00a1e153 3bc3                     cmp eax, ebx
00a1e155 7d15                     jge 0xa1e16c
00a1e157 6a40                     push 0x40
00a1e159 6868214500               push 0x452168
00a1e15e 8b9504feffff             mov edx, dword ptr [ebp - 0x1fc]
00a1e164 52                       push edx
00a1e165 50                       push eax
00a1e166 ff15a0104000             call dword ptr [0x4010a0]
00a1e16c 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1e172 899df0feffff             mov dword ptr [ebp - 0x110], ebx
00a1e178 8985e8feffff             mov dword ptr [ebp - 0x118], eax
00a1e17e c785e0feffff09000000     mov dword ptr [ebp - 0x120], 9
00a1e188 8d95e0feffff             lea edx, [ebp - 0x120]
00a1e18e b9fc781801               mov ecx, 0x11878fc
00a1e193 ffd6                     call esi
00a1e195 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e19b ff15e8124000             call dword ptr [0x4012e8]
00a1e1a1 8b07                     mov eax, dword ptr [edi]
00a1e1a3 57                       push edi
00a1e1a4 ff9034030000             call dword ptr [eax + 0x334]
00a1e1aa 50                       push eax
00a1e1ab 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e1b1 51                       push ecx
00a1e1b2 ff15e4104000             call dword ptr [0x4010e4]
00a1e1b8 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1e1be 8b10                     mov edx, dword ptr [eax]
00a1e1c0 8d8df0feffff             lea ecx, [ebp - 0x110]
00a1e1c6 51                       push ecx
00a1e1c7 6a1a                     push 0x1a
00a1e1c9 50                       push eax
00a1e1ca ff5240                   call dword ptr [edx + 0x40]
00a1e1cd dbe2                     fnclex 
00a1e1cf 3bc3                     cmp eax, ebx
00a1e1d1 7d15                     jge 0xa1e1e8
00a1e1d3 6a40                     push 0x40
00a1e1d5 6868214500               push 0x452168
00a1e1da 8b9504feffff             mov edx, dword ptr [ebp - 0x1fc]
00a1e1e0 52                       push edx
00a1e1e1 50                       push eax
00a1e1e2 ff15a0104000             call dword ptr [0x4010a0]
00a1e1e8 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1e1ee 8985fcfdffff             mov dword ptr [ebp - 0x204], eax
00a1e1f4 8b08                     mov ecx, dword ptr [eax]
00a1e1f6 8d95f8feffff             lea edx, [ebp - 0x108]
00a1e1fc 52                       push edx
00a1e1fd 50                       push eax
00a1e1fe ff91a0000000             call dword ptr [ecx + 0xa0]
00a1e204 dbe2                     fnclex 
00a1e206 3bc3                     cmp eax, ebx
00a1e208 7d18                     jge 0xa1e222
00a1e20a 68a0000000               push 0xa0
00a1e20f 68dc324500               push 0x4532dc
00a1e214 8b8dfcfdffff             mov ecx, dword ptr [ebp - 0x204]
00a1e21a 51                       push ecx
00a1e21b 50                       push eax
00a1e21c ff15a0104000             call dword ptr [0x4010a0]
00a1e222 8b95f8feffff             mov edx, dword ptr [ebp - 0x108]
00a1e228 52                       push edx
00a1e229 ff1514124000             call dword ptr [0x401214]
00a1e22f 833d0070180100           cmp dword ptr [0x1187000], 0
00a1e236 7508                     jne 0xa1e240
00a1e238 dc3570264000             fdiv qword ptr [0x402670]
00a1e23e eb11                     jmp 0xa1e251
00a1e240 ff3574264000             push dword ptr [0x402674]
00a1e246 ff3570264000             push dword ptr [0x402670]
00a1e24c e8538f9fff               call 0x4171a4
00a1e251 dd9d68feffff             fstp qword ptr [ebp - 0x198]
00a1e257 c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1e261 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1e267 b904751801               mov ecx, 0x1187504
00a1e26c ffd6                     call esi
00a1e26e 8d8df8feffff             lea ecx, [ebp - 0x108]
00a1e274 ff15ec124000             call dword ptr [0x4012ec]
00a1e27a 8d85f0feffff             lea eax, [ebp - 0x110]
00a1e280 50                       push eax
00a1e281 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e287 51                       push ecx
00a1e288 6a02                     push 2
00a1e28a ff1560104000             call dword ptr [0x401060]
00a1e290 83c40c                   add esp, 0xc
00a1e293 66391dc87a1801           cmp word ptr [0x1187ac8], bx
00a1e29a 0f84d8000000             je 0xa1e378
00a1e2a0 8b17                     mov edx, dword ptr [edi]
00a1e2a2 57                       push edi
00a1e2a3 ff9234030000             call dword ptr [edx + 0x334]
00a1e2a9 50                       push eax
00a1e2aa 8d85f4feffff             lea eax, [ebp - 0x10c]
00a1e2b0 50                       push eax
00a1e2b1 ff15e4104000             call dword ptr [0x4010e4]
00a1e2b7 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1e2bd 8b08                     mov ecx, dword ptr [eax]
00a1e2bf 8d95f0feffff             lea edx, [ebp - 0x110]
00a1e2c5 52                       push edx
00a1e2c6 6a1c                     push 0x1c
00a1e2c8 50                       push eax
00a1e2c9 ff5140                   call dword ptr [ecx + 0x40]
00a1e2cc dbe2                     fnclex 
00a1e2ce 3bc3                     cmp eax, ebx
00a1e2d0 7d15                     jge 0xa1e2e7
00a1e2d2 6a40                     push 0x40
00a1e2d4 6868214500               push 0x452168
00a1e2d9 8b8d04feffff             mov ecx, dword ptr [ebp - 0x1fc]
00a1e2df 51                       push ecx
00a1e2e0 50                       push eax
00a1e2e1 ff15a0104000             call dword ptr [0x4010a0]
00a1e2e7 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1e2ed 8985fcfdffff             mov dword ptr [ebp - 0x204], eax
00a1e2f3 8b10                     mov edx, dword ptr [eax]
00a1e2f5 8d8df8feffff             lea ecx, [ebp - 0x108]
00a1e2fb 51                       push ecx
00a1e2fc 50                       push eax
00a1e2fd ff92a0000000             call dword ptr [edx + 0xa0]
00a1e303 dbe2                     fnclex 
00a1e305 3bc3                     cmp eax, ebx
00a1e307 7d18                     jge 0xa1e321
00a1e309 68a0000000               push 0xa0
00a1e30e 68dc324500               push 0x4532dc
00a1e313 8b95fcfdffff             mov edx, dword ptr [ebp - 0x204]
00a1e319 52                       push edx
00a1e31a 50                       push eax
00a1e31b ff15a0104000             call dword ptr [0x4010a0]
00a1e321 8b85f8feffff             mov eax, dword ptr [ebp - 0x108]
00a1e327 50                       push eax
00a1e328 ff1514124000             call dword ptr [0x401214]
00a1e32e dc0d70264000             fmul qword ptr [0x402670]
00a1e334 dd9d68feffff             fstp qword ptr [ebp - 0x198]
00a1e33a c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1e344 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1e34a b9b87a1801               mov ecx, 0x1187ab8
00a1e34f ffd6                     call esi
00a1e351 8d8df8feffff             lea ecx, [ebp - 0x108]
00a1e357 ff15ec124000             call dword ptr [0x4012ec]
00a1e35d 8d8df0feffff             lea ecx, [ebp - 0x110]
00a1e363 51                       push ecx
00a1e364 8d95f4feffff             lea edx, [ebp - 0x10c]
00a1e36a 52                       push edx
00a1e36b 6a02                     push 2
00a1e36d ff1560104000             call dword ptr [0x401060]
00a1e373 83c40c                   add esp, 0xc
00a1e376 eb7c                     jmp 0xa1e3f4
00a1e378 8b07                     mov eax, dword ptr [edi]
00a1e37a 57                       push edi
00a1e37b ff9034030000             call dword ptr [eax + 0x334]
00a1e381 50                       push eax
00a1e382 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e388 51                       push ecx
00a1e389 ff15e4104000             call dword ptr [0x4010e4]
00a1e38f 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1e395 8b10                     mov edx, dword ptr [eax]
00a1e397 8d8df0feffff             lea ecx, [ebp - 0x110]
00a1e39d 51                       push ecx
00a1e39e 6a1c                     push 0x1c
00a1e3a0 50                       push eax
00a1e3a1 ff5240                   call dword ptr [edx + 0x40]
00a1e3a4 dbe2                     fnclex 
00a1e3a6 3bc3                     cmp eax, ebx
00a1e3a8 7d15                     jge 0xa1e3bf
00a1e3aa 6a40                     push 0x40
00a1e3ac 6868214500               push 0x452168
00a1e3b1 8b9504feffff             mov edx, dword ptr [ebp - 0x1fc]
00a1e3b7 52                       push edx
00a1e3b8 50                       push eax
00a1e3b9 ff15a0104000             call dword ptr [0x4010a0]
00a1e3bf 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1e3c5 899df0feffff             mov dword ptr [ebp - 0x110], ebx
00a1e3cb 8985e8feffff             mov dword ptr [ebp - 0x118], eax
00a1e3d1 c785e0feffff09000000     mov dword ptr [ebp - 0x120], 9
00a1e3db 8d95e0feffff             lea edx, [ebp - 0x120]
00a1e3e1 b9b87a1801               mov ecx, 0x1187ab8
00a1e3e6 ffd6                     call esi
00a1e3e8 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e3ee ff15e8124000             call dword ptr [0x4012e8]
00a1e3f4 8b07                     mov eax, dword ptr [edi]
00a1e3f6 57                       push edi
00a1e3f7 ff9034030000             call dword ptr [eax + 0x334]
00a1e3fd 50                       push eax
00a1e3fe 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e404 51                       push ecx
00a1e405 ff15e4104000             call dword ptr [0x4010e4]
00a1e40b 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1e411 8b10                     mov edx, dword ptr [eax]
00a1e413 8d8df0feffff             lea ecx, [ebp - 0x110]
00a1e419 51                       push ecx
00a1e41a 6a1d                     push 0x1d
00a1e41c 50                       push eax
00a1e41d ff5240                   call dword ptr [edx + 0x40]
00a1e420 dbe2                     fnclex 
00a1e422 3bc3                     cmp eax, ebx
00a1e424 7d15                     jge 0xa1e43b
00a1e426 6a40                     push 0x40
00a1e428 6868214500               push 0x452168
00a1e42d 8b9504feffff             mov edx, dword ptr [ebp - 0x1fc]
00a1e433 52                       push edx
00a1e434 50                       push eax
00a1e435 ff15a0104000             call dword ptr [0x4010a0]
00a1e43b 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1e441 899df0feffff             mov dword ptr [ebp - 0x110], ebx
00a1e447 8985e8feffff             mov dword ptr [ebp - 0x118], eax
00a1e44d c785e0feffff09000000     mov dword ptr [ebp - 0x120], 9
00a1e457 8d95e0feffff             lea edx, [ebp - 0x120]
00a1e45d b9c0701801               mov ecx, 0x11870c0
00a1e462 ffd6                     call esi
00a1e464 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e46a ff15e8124000             call dword ptr [0x4012e8]
00a1e470 8b07                     mov eax, dword ptr [edi]
00a1e472 57                       push edi
00a1e473 ff9034030000             call dword ptr [eax + 0x334]
00a1e479 50                       push eax
00a1e47a 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e480 51                       push ecx
00a1e481 ff15e4104000             call dword ptr [0x4010e4]
00a1e487 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1e48d 8b10                     mov edx, dword ptr [eax]
00a1e48f 8d8df0feffff             lea ecx, [ebp - 0x110]
00a1e495 51                       push ecx
00a1e496 6a1f                     push 0x1f
00a1e498 50                       push eax
00a1e499 ff5240                   call dword ptr [edx + 0x40]
00a1e49c dbe2                     fnclex 
00a1e49e 3bc3                     cmp eax, ebx
00a1e4a0 7d15                     jge 0xa1e4b7
00a1e4a2 6a40                     push 0x40
00a1e4a4 6868214500               push 0x452168
00a1e4a9 8b9504feffff             mov edx, dword ptr [ebp - 0x1fc]
00a1e4af 52                       push edx
00a1e4b0 50                       push eax
00a1e4b1 ff15a0104000             call dword ptr [0x4010a0]
00a1e4b7 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1e4bd 899df0feffff             mov dword ptr [ebp - 0x110], ebx
00a1e4c3 8985e8feffff             mov dword ptr [ebp - 0x118], eax
00a1e4c9 c785e0feffff09000000     mov dword ptr [ebp - 0x120], 9
00a1e4d3 8d95e0feffff             lea edx, [ebp - 0x120]
00a1e4d9 b954751801               mov ecx, 0x1187554
00a1e4de ffd6                     call esi
00a1e4e0 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e4e6 ff15e8124000             call dword ptr [0x4012e8]
00a1e4ec 8b07                     mov eax, dword ptr [edi]
00a1e4ee 57                       push edi
00a1e4ef ff9034030000             call dword ptr [eax + 0x334]
00a1e4f5 50                       push eax
00a1e4f6 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e4fc 51                       push ecx
00a1e4fd ff15e4104000             call dword ptr [0x4010e4]
00a1e503 8bf8                     mov edi, eax
00a1e505 8b17                     mov edx, dword ptr [edi]
00a1e507 8d85f0feffff             lea eax, [ebp - 0x110]
00a1e50d 50                       push eax
00a1e50e 6a20                     push 0x20
00a1e510 57                       push edi
00a1e511 ff5240                   call dword ptr [edx + 0x40]
00a1e514 dbe2                     fnclex 
00a1e516 3bc3                     cmp eax, ebx
00a1e518 7d0f                     jge 0xa1e529
00a1e51a 6a40                     push 0x40
00a1e51c 6868214500               push 0x452168
00a1e521 57                       push edi
00a1e522 50                       push eax
00a1e523 ff15a0104000             call dword ptr [0x4010a0]
00a1e529 8b85f0feffff             mov eax, dword ptr [ebp - 0x110]
00a1e52f c785f0feffff00000000     mov dword ptr [ebp - 0x110], 0
00a1e539 8985e8feffff             mov dword ptr [ebp - 0x118], eax
00a1e53f c785e0feffff09000000     mov dword ptr [ebp - 0x120], 9
00a1e549 8d95e0feffff             lea edx, [ebp - 0x120]
00a1e54f b934751801               mov ecx, 0x1187534
00a1e554 ffd6                     call esi
00a1e556 8d8df4feffff             lea ecx, [ebp - 0x10c]
00a1e55c ff15e8124000             call dword ptr [0x4012e8]
00a1e562 8b0d60771801             mov ecx, dword ptr [0x1187760]
00a1e568 8b1564771801             mov edx, dword ptr [0x1187764]
00a1e56e 898d68feffff             mov dword ptr [ebp - 0x198], ecx
00a1e574 89956cfeffff             mov dword ptr [ebp - 0x194], edx
00a1e57a bf05000000               mov edi, 5
00a1e57f 89bd60feffff             mov dword ptr [ebp - 0x1a0], edi
00a1e585 68c0701801               push 0x11870c0
00a1e58a 8d8560feffff             lea eax, [ebp - 0x1a0]
00a1e590 50                       push eax
00a1e591 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1e597 51                       push ecx
00a1e598 8b1dc0114000             mov ebx, dword ptr [0x4011c0]
00a1e59e ffd3                     call ebx
00a1e5a0 50                       push eax
00a1e5a1 ff154c124000             call dword ptr [0x40124c]
00a1e5a7 d9fa                     fsqrt 
00a1e5a9 dd9d58feffff             fstp qword ptr [ebp - 0x1a8]
00a1e5af 89bd50feffff             mov dword ptr [ebp - 0x1b0], edi
00a1e5b5 8d9550feffff             lea edx, [ebp - 0x1b0]
00a1e5bb 8d8dfcfeffff             lea ecx, [ebp - 0x104]
00a1e5c1 ffd6                     call esi
00a1e5c3 b802000000               mov eax, 2
00a1e5c8 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1e5ce 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1e5d4 68b87a1801               push 0x1187ab8
00a1e5d9 6844701801               push 0x1187044
00a1e5de 6824701801               push 0x1187024
00a1e5e3 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1e5e9 52                       push edx
00a1e5ea 8d85e0feffff             lea eax, [ebp - 0x120]
00a1e5f0 50                       push eax
00a1e5f1 ff15d0104000             call dword ptr [0x4010d0]
00a1e5f7 50                       push eax
00a1e5f8 8d8dd0feffff             lea ecx, [ebp - 0x130]
00a1e5fe 51                       push ecx
00a1e5ff 8b3da0114000             mov edi, dword ptr [0x4011a0]
00a1e605 ffd7                     call edi
00a1e607 50                       push eax
00a1e608 8d95c0feffff             lea edx, [ebp - 0x140]
00a1e60e 52                       push edx
00a1e60f ffd3                     call ebx
00a1e611 8bd0                     mov edx, eax
00a1e613 b97c711801               mov ecx, 0x118717c
00a1e618 ffd6                     call esi
00a1e61a a1e0711801               mov eax, dword ptr [0x11871e0]
00a1e61f 83f801                   cmp eax, 1
00a1e622 0f8586000000             jne 0xa1e6ae
00a1e628 b802000000               mov eax, 2
00a1e62d 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1e633 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1e639 6858711801               push 0x1187158
00a1e63e 8d8560feffff             lea eax, [ebp - 0x1a0]
00a1e644 50                       push eax
00a1e645 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1e64b 51                       push ecx
00a1e64c ffd7                     call edi
00a1e64e 8bd0                     mov edx, eax
00a1e650 b958711801               mov ecx, 0x1187158
00a1e655 ffd6                     call esi
00a1e657 b802000000               mov eax, 2
00a1e65c 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1e662 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1e668 6804751801               push 0x1187504
00a1e66d 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1e673 52                       push edx
00a1e674 8d85e0feffff             lea eax, [ebp - 0x120]
00a1e67a 50                       push eax
00a1e67b ffd7                     call edi
00a1e67d 8bd0                     mov edx, eax
00a1e67f b904751801               mov ecx, 0x1187504
00a1e684 ffd6                     call esi
00a1e686 b802000000               mov eax, 2
00a1e68b 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1e691 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1e697 68cc781801               push 0x11878cc
00a1e69c 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1e6a2 51                       push ecx
00a1e6a3 8d95e0feffff             lea edx, [ebp - 0x120]
00a1e6a9 52                       push edx
00a1e6aa ffd7                     call edi
00a1e6ac eb55                     jmp 0xa1e703
00a1e6ae 83f802                   cmp eax, 2
00a1e6b1 7559                     jne 0xa1e70c
00a1e6b3 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1e6b9 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1e6bf 6804751801               push 0x1187504
00a1e6c4 8d8560feffff             lea eax, [ebp - 0x1a0]
00a1e6ca 50                       push eax
00a1e6cb 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1e6d1 51                       push ecx
00a1e6d2 ffd3                     call ebx
00a1e6d4 8bd0                     mov edx, eax
00a1e6d6 b904751801               mov ecx, 0x1187504
00a1e6db ffd6                     call esi
00a1e6dd b802000000               mov eax, 2
00a1e6e2 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1e6e8 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1e6ee 68cc781801               push 0x11878cc
00a1e6f3 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1e6f9 52                       push edx
00a1e6fa 8d85e0feffff             lea eax, [ebp - 0x120]
00a1e700 50                       push eax
00a1e701 ffd3                     call ebx
00a1e703 8bd0                     mov edx, eax
00a1e705 b9cc781801               mov ecx, 0x11878cc
00a1e70a ffd6                     call esi
00a1e70c 8b0d9c741801             mov ecx, dword ptr [0x118749c]
00a1e712 0faf0da4741801           imul ecx, dword ptr [0x11874a4]
00a1e719 898d68feffff             mov dword ptr [ebp - 0x198], ecx
00a1e71f c78560feffff03000000     mov dword ptr [ebp - 0x1a0], 3
00a1e729 68d0711801               push 0x11871d0
00a1e72e 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1e734 52                       push edx
00a1e735 8d85e0feffff             lea eax, [ebp - 0x120]
00a1e73b 50                       push eax
00a1e73c ffd3                     call ebx
00a1e73e 8bd0                     mov edx, eax
00a1e740 b9d0711801               mov ecx, 0x11871d0
00a1e745 ffd6                     call esi
00a1e747 8b0da4741801             mov ecx, dword ptr [0x11874a4]
00a1e74d 898d68feffff             mov dword ptr [ebp - 0x198], ecx
00a1e753 b803000000               mov eax, 3
00a1e758 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1e75e 8b159c741801             mov edx, dword ptr [0x118749c]
00a1e764 899558feffff             mov dword ptr [ebp - 0x1a8], edx
00a1e76a 898550feffff             mov dword ptr [ebp - 0x1b0], eax
00a1e770 6850761801               push 0x1187650
00a1e775 8d8560feffff             lea eax, [ebp - 0x1a0]
00a1e77b 50                       push eax
00a1e77c 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1e782 51                       push ecx
00a1e783 ffd7                     call edi
00a1e785 50                       push eax
00a1e786 8d9550feffff             lea edx, [ebp - 0x1b0]
00a1e78c 52                       push edx
00a1e78d 8d85d0feffff             lea eax, [ebp - 0x130]
00a1e793 50                       push eax
00a1e794 ffd7                     call edi
00a1e796 8bd0                     mov edx, eax
00a1e798 b950761801               mov ecx, 0x1187650
00a1e79d ffd6                     call esi
00a1e79f 8b0da4741801             mov ecx, dword ptr [0x11874a4]
00a1e7a5 898d68feffff             mov dword ptr [ebp - 0x198], ecx
00a1e7ab b803000000               mov eax, 3
00a1e7b0 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1e7b6 8b159c741801             mov edx, dword ptr [0x118749c]
00a1e7bc 899558feffff             mov dword ptr [ebp - 0x1a8], edx
00a1e7c2 898550feffff             mov dword ptr [ebp - 0x1b0], eax
00a1e7c8 68cc781801               push 0x11878cc
00a1e7cd 8d8560feffff             lea eax, [ebp - 0x1a0]
00a1e7d3 50                       push eax
00a1e7d4 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1e7da 51                       push ecx
00a1e7db ffd7                     call edi
00a1e7dd 50                       push eax
00a1e7de 8d9550feffff             lea edx, [ebp - 0x1b0]
00a1e7e4 52                       push edx
00a1e7e5 8d85d0feffff             lea eax, [ebp - 0x130]
00a1e7eb 50                       push eax
00a1e7ec ffd3                     call ebx
00a1e7ee 8bd0                     mov edx, eax
00a1e7f0 b9cc781801               mov ecx, 0x11878cc
00a1e7f5 ffd6                     call esi
00a1e7f7 8b0da4741801             mov ecx, dword ptr [0x11874a4]
00a1e7fd 898d68feffff             mov dword ptr [ebp - 0x198], ecx
00a1e803 c78560feffff03000000     mov dword ptr [ebp - 0x1a0], 3
00a1e80d 6858711801               push 0x1187158
00a1e812 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1e818 52                       push edx
00a1e819 8d85e0feffff             lea eax, [ebp - 0x120]
00a1e81f 50                       push eax
00a1e820 ffd7                     call edi
00a1e822 8bd0                     mov edx, eax
00a1e824 b958711801               mov ecx, 0x1187158
00a1e829 ffd6                     call esi
00a1e82b 8b0da4741801             mov ecx, dword ptr [0x11874a4]
00a1e831 898d68feffff             mov dword ptr [ebp - 0x198], ecx
00a1e837 b803000000               mov eax, 3
00a1e83c 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1e842 8b159c741801             mov edx, dword ptr [0x118749c]
00a1e848 899558feffff             mov dword ptr [ebp - 0x1a8], edx
00a1e84e 898550feffff             mov dword ptr [ebp - 0x1b0], eax
00a1e854 68fc781801               push 0x11878fc
00a1e859 8d8560feffff             lea eax, [ebp - 0x1a0]
00a1e85f 50                       push eax
00a1e860 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1e866 51                       push ecx
00a1e867 ffd7                     call edi
00a1e869 50                       push eax
00a1e86a 8d9550feffff             lea edx, [ebp - 0x1b0]
00a1e870 52                       push edx
00a1e871 8d85d0feffff             lea eax, [ebp - 0x130]
00a1e877 50                       push eax
00a1e878 ffd7                     call edi
00a1e87a 8bd0                     mov edx, eax
00a1e87c b9fc781801               mov ecx, 0x11878fc
00a1e881 ffd6                     call esi
00a1e883 8b0da4741801             mov ecx, dword ptr [0x11874a4]
00a1e889 898d68feffff             mov dword ptr [ebp - 0x198], ecx
00a1e88f b803000000               mov eax, 3
00a1e894 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1e89a 8b159c741801             mov edx, dword ptr [0x118749c]
00a1e8a0 899558feffff             mov dword ptr [ebp - 0x1a8], edx
00a1e8a6 898550feffff             mov dword ptr [ebp - 0x1b0], eax
00a1e8ac 6804751801               push 0x1187504
00a1e8b1 8d8560feffff             lea eax, [ebp - 0x1a0]
00a1e8b7 50                       push eax
00a1e8b8 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1e8be 51                       push ecx
00a1e8bf ffd7                     call edi
00a1e8c1 50                       push eax
00a1e8c2 8d9550feffff             lea edx, [ebp - 0x1b0]
00a1e8c8 52                       push edx
00a1e8c9 8d85d0feffff             lea eax, [ebp - 0x130]
00a1e8cf 50                       push eax
00a1e8d0 ffd3                     call ebx
00a1e8d2 8bd0                     mov edx, eax
00a1e8d4 b904751801               mov ecx, 0x1187504
00a1e8d9 ffd6                     call esi
00a1e8db 6850791801               push 0x1187950
00a1e8e0 6860791801               push 0x1187960
00a1e8e5 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1e8eb 51                       push ecx
00a1e8ec ffd7                     call edi
00a1e8ee 50                       push eax
00a1e8ef 6804771801               push 0x1187704
00a1e8f4 8d95d0feffff             lea edx, [ebp - 0x130]
00a1e8fa 52                       push edx
00a1e8fb ffd7                     call edi
00a1e8fd 8bd0                     mov edx, eax
00a1e8ff b950791801               mov ecx, 0x1187950
00a1e904 ffd6                     call esi
00a1e906 68d0711801               push 0x11871d0
00a1e90b 6860791801               push 0x1187960
00a1e910 6804771801               push 0x1187704
00a1e915 8d85e0feffff             lea eax, [ebp - 0x120]
00a1e91b 50                       push eax
00a1e91c ffd7                     call edi
00a1e91e 50                       push eax
00a1e91f 8d8dd0feffff             lea ecx, [ebp - 0x130]
00a1e925 51                       push ecx
00a1e926 ffd3                     call ebx
00a1e928 8bd0                     mov edx, eax
00a1e92a b9d0711801               mov ecx, 0x11871d0
00a1e92f ffd6                     call esi
00a1e931 6850761801               push 0x1187650
00a1e936 6860791801               push 0x1187960
00a1e93b 8d95e0feffff             lea edx, [ebp - 0x120]
00a1e941 52                       push edx
00a1e942 ffd7                     call edi
00a1e944 50                       push eax
00a1e945 6804771801               push 0x1187704
00a1e94a 8d85d0feffff             lea eax, [ebp - 0x130]
00a1e950 50                       push eax
00a1e951 ffd7                     call edi
00a1e953 8bd0                     mov edx, eax
00a1e955 b950761801               mov ecx, 0x1187650
00a1e95a ffd6                     call esi
00a1e95c 68cc781801               push 0x11878cc
00a1e961 6860791801               push 0x1187960
00a1e966 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1e96c 51                       push ecx
00a1e96d ffd7                     call edi
00a1e96f 50                       push eax
00a1e970 6804771801               push 0x1187704
00a1e975 8d95d0feffff             lea edx, [ebp - 0x130]
00a1e97b 52                       push edx
00a1e97c ffd3                     call ebx
00a1e97e 8bd0                     mov edx, eax
00a1e980 b9cc781801               mov ecx, 0x11878cc
00a1e985 ffd6                     call esi
00a1e987 6858711801               push 0x1187158
00a1e98c 6860791801               push 0x1187960
00a1e991 8d85e0feffff             lea eax, [ebp - 0x120]
00a1e997 50                       push eax
00a1e998 ffd7                     call edi
00a1e99a 8bd0                     mov edx, eax
00a1e99c b958711801               mov ecx, 0x1187158
00a1e9a1 ffd6                     call esi
00a1e9a3 68fc781801               push 0x11878fc
00a1e9a8 6860791801               push 0x1187960
00a1e9ad 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1e9b3 51                       push ecx
00a1e9b4 ffd7                     call edi
00a1e9b6 50                       push eax
00a1e9b7 6804771801               push 0x1187704
00a1e9bc 8d95d0feffff             lea edx, [ebp - 0x130]
00a1e9c2 52                       push edx
00a1e9c3 ffd7                     call edi
00a1e9c5 8bd0                     mov edx, eax
00a1e9c7 b9fc781801               mov ecx, 0x11878fc
00a1e9cc ffd6                     call esi
00a1e9ce 6804751801               push 0x1187504
00a1e9d3 6860791801               push 0x1187960
00a1e9d8 8d85e0feffff             lea eax, [ebp - 0x120]
00a1e9de 50                       push eax
00a1e9df ffd7                     call edi
00a1e9e1 50                       push eax
00a1e9e2 6804771801               push 0x1187704
00a1e9e7 8d8dd0feffff             lea ecx, [ebp - 0x130]
00a1e9ed 51                       push ecx
00a1e9ee ffd3                     call ebx
00a1e9f0 8bd0                     mov edx, eax
00a1e9f2 b904751801               mov ecx, 0x1187504
00a1e9f7 ffd6                     call esi
00a1e9f9 668b1532751801           mov dx, word ptr [0x1187532]
00a1ea00 66899558feffff           mov word ptr [ebp - 0x1a8], dx
00a1ea07 c78550feffff0b000000     mov dword ptr [ebp - 0x1b0], 0xb
00a1ea11 c78568feffff00000000     mov dword ptr [ebp - 0x198], 0
00a1ea1b c78560feffff02800000     mov dword ptr [ebp - 0x1a0], 0x8002
00a1ea25 8d8550feffff             lea eax, [ebp - 0x1b0]
00a1ea2b 50                       push eax
00a1ea2c 6804751801               push 0x1187504
00a1ea31 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1ea37 51                       push ecx
00a1ea38 8d95e0feffff             lea edx, [ebp - 0x120]
00a1ea3e 52                       push edx
00a1ea3f ff151c114000             call dword ptr [0x40111c]
00a1ea45 50                       push eax
00a1ea46 8d85d0feffff             lea eax, [ebp - 0x130]
00a1ea4c 50                       push eax
00a1ea4d ff1598114000             call dword ptr [0x401198]
00a1ea53 50                       push eax
00a1ea54 ff1508114000             call dword ptr [0x401108]
00a1ea5a 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1ea60 8d8d50feffff             lea ecx, [ebp - 0x1b0]
00a1ea66 ff1524104000             call dword ptr [0x401024]
00a1ea6c 6683bd04feffff00         cmp word ptr [ebp - 0x1fc], 0
00a1ea74 7469                     je 0xa1eadf
00a1ea76 c78568feffffe8030000     mov dword ptr [ebp - 0x198], 0x3e8
00a1ea80 c78560feffff02000000     mov dword ptr [ebp - 0x1a0], 2
00a1ea8a 6804751801               push 0x1187504
00a1ea8f 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1ea95 51                       push ecx
00a1ea96 8d95e0feffff             lea edx, [ebp - 0x120]
00a1ea9c 52                       push edx
00a1ea9d ffd7                     call edi
00a1ea9f 50                       push eax
00a1eaa0 68cc781801               push 0x11878cc
00a1eaa5 8d85d0feffff             lea eax, [ebp - 0x130]
00a1eaab 50                       push eax
00a1eaac ffd3                     call ebx
00a1eaae 50                       push eax
00a1eaaf ff154c124000             call dword ptr [0x40124c]
00a1eab5 d9ed                     fldln2 
00a1eab7 d9c9                     fxch st(1)
00a1eab9 d9f1                     fyl2x 
00a1eabb dc0df01d4000             fmul qword ptr [0x401df0]
00a1eac1 dc2de81d4000             fsubr qword ptr [0x401de8]
00a1eac7 dd9d58feffff             fstp qword ptr [ebp - 0x1a8]
00a1eacd c78550feffff05000000     mov dword ptr [ebp - 0x1b0], 5
00a1ead7 8d9550feffff             lea edx, [ebp - 0x1b0]
00a1eadd eb1a                     jmp 0xa1eaf9
00a1eadf c78568feffff01000000     mov dword ptr [ebp - 0x198], 1
00a1eae9 c78560feffff02000000     mov dword ptr [ebp - 0x1a0], 2
00a1eaf3 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1eaf9 8d8d2cffffff             lea ecx, [ebp - 0xd4]
00a1eaff ffd6                     call esi
00a1eb01 c78568feffff00000000     mov dword ptr [ebp - 0x198], 0
00a1eb0b c7856cfeffff0000e03f     mov dword ptr [ebp - 0x194], 0x3fe00000
00a1eb15 c78560feffff05800000     mov dword ptr [ebp - 0x1a0], 0x8005
00a1eb1f 8d8d2cffffff             lea ecx, [ebp - 0xd4]
00a1eb25 51                       push ecx
00a1eb26 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1eb2c 52                       push edx
00a1eb2d ff150c114000             call dword ptr [0x40110c]
00a1eb33 6685c0                   test ax, ax
00a1eb36 742c                     je 0xa1eb64
00a1eb38 c78568feffff00000000     mov dword ptr [ebp - 0x198], 0
00a1eb42 c7856cfeffff0000e03f     mov dword ptr [ebp - 0x194], 0x3fe00000
00a1eb4c c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1eb56 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1eb5c 8d8d2cffffff             lea ecx, [ebp - 0xd4]
00a1eb62 ffd6                     call esi
00a1eb64 c78568feffff01000000     mov dword ptr [ebp - 0x198], 1
00a1eb6e c78560feffff02800000     mov dword ptr [ebp - 0x1a0], 0x8002
00a1eb78 8d852cffffff             lea eax, [ebp - 0xd4]
00a1eb7e 50                       push eax
00a1eb7f 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1eb85 51                       push ecx
00a1eb86 ff1500104000             call dword ptr [0x401000]
00a1eb8c 6685c0                   test ax, ax
00a1eb8f 7422                     je 0xa1ebb3
00a1eb91 c78568feffff01000000     mov dword ptr [ebp - 0x198], 1
00a1eb9b c78560feffff02000000     mov dword ptr [ebp - 0x1a0], 2
00a1eba5 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1ebab 8d8d2cffffff             lea ecx, [ebp - 0xd4]
00a1ebb1 ffd6                     call esi
00a1ebb3 68000008c0               push 0xc0080000
00a1ebb8 6a00                     push 0
00a1ebba 6800002440               push 0x40240000
00a1ebbf 6a00                     push 0
00a1ebc1 ff1548124000             call dword ptr [0x401248]
00a1ebc7 dd9d68feffff             fstp qword ptr [ebp - 0x198]
00a1ebcd c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1ebd7 686c851801               push 0x118856c
00a1ebdc 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1ebe2 52                       push edx
00a1ebe3 8d85e0feffff             lea eax, [ebp - 0x120]
00a1ebe9 50                       push eax
00a1ebea ffd7                     call edi
00a1ebec 8bd0                     mov edx, eax
00a1ebee b97c851801               mov ecx, 0x118857c
00a1ebf3 ffd6                     call esi
00a1ebf5 68000008c0               push 0xc0080000
00a1ebfa 6a00                     push 0
00a1ebfc 6800002440               push 0x40240000
00a1ec01 6a00                     push 0
00a1ec03 ff1548124000             call dword ptr [0x401248]
00a1ec09 dd9d68feffff             fstp qword ptr [ebp - 0x198]
00a1ec0f c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1ec19 688c851801               push 0x118858c
00a1ec1e 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1ec24 51                       push ecx
00a1ec25 8d95e0feffff             lea edx, [ebp - 0x120]
00a1ec2b 52                       push edx
00a1ec2c ffd7                     call edi
00a1ec2e 8bd0                     mov edx, eax
00a1ec30 b99c851801               mov ecx, 0x118859c
00a1ec35 ffd6                     call esi
00a1ec37 a1a4741801               mov eax, dword ptr [0x11874a4]
00a1ec3c 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1ec42 b803000000               mov eax, 3
00a1ec47 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1ec4d 8b0d9c741801             mov ecx, dword ptr [0x118749c]
00a1ec53 898d58feffff             mov dword ptr [ebp - 0x1a8], ecx
00a1ec59 898550feffff             mov dword ptr [ebp - 0x1b0], eax
00a1ec5f 684c851801               push 0x118854c
00a1ec64 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1ec6a 52                       push edx
00a1ec6b 8d85e0feffff             lea eax, [ebp - 0x120]
00a1ec71 50                       push eax
00a1ec72 ffd7                     call edi
00a1ec74 50                       push eax
00a1ec75 8d8d50feffff             lea ecx, [ebp - 0x1b0]
00a1ec7b 51                       push ecx
00a1ec7c 8d95d0feffff             lea edx, [ebp - 0x130]
00a1ec82 52                       push edx
00a1ec83 ffd3                     call ebx
00a1ec85 8bd0                     mov edx, eax
00a1ec87 b95c851801               mov ecx, 0x118855c
00a1ec8c ffd6                     call esi
00a1ec8e a1a4741801               mov eax, dword ptr [0x11874a4]
00a1ec93 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1ec99 b803000000               mov eax, 3
00a1ec9e 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1eca4 8b0d9c741801             mov ecx, dword ptr [0x118749c]
00a1ecaa 898d58feffff             mov dword ptr [ebp - 0x1a8], ecx
00a1ecb0 898550feffff             mov dword ptr [ebp - 0x1b0], eax
00a1ecb6 687c851801               push 0x118857c
00a1ecbb 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1ecc1 52                       push edx
00a1ecc2 8d85e0feffff             lea eax, [ebp - 0x120]
00a1ecc8 50                       push eax
00a1ecc9 ffd7                     call edi
00a1eccb 50                       push eax
00a1eccc 8d8d50feffff             lea ecx, [ebp - 0x1b0]
00a1ecd2 51                       push ecx
00a1ecd3 8d95d0feffff             lea edx, [ebp - 0x130]
00a1ecd9 52                       push edx
00a1ecda ffd3                     call ebx
00a1ecdc 8bd0                     mov edx, eax
00a1ecde b97c851801               mov ecx, 0x118857c
00a1ece3 ffd6                     call esi
00a1ece5 a1a4741801               mov eax, dword ptr [0x11874a4]
00a1ecea 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1ecf0 b803000000               mov eax, 3
00a1ecf5 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1ecfb 8b0d9c741801             mov ecx, dword ptr [0x118749c]
00a1ed01 898d58feffff             mov dword ptr [ebp - 0x1a8], ecx
00a1ed07 898550feffff             mov dword ptr [ebp - 0x1b0], eax
00a1ed0d 689c851801               push 0x118859c
00a1ed12 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1ed18 52                       push edx
00a1ed19 8d85e0feffff             lea eax, [ebp - 0x120]
00a1ed1f 50                       push eax
00a1ed20 ffd7                     call edi
00a1ed22 50                       push eax
00a1ed23 8d8d50feffff             lea ecx, [ebp - 0x1b0]
00a1ed29 51                       push ecx
00a1ed2a 8d95d0feffff             lea edx, [ebp - 0x130]
00a1ed30 52                       push edx
00a1ed31 ffd3                     call ebx
00a1ed33 8bd0                     mov edx, eax
00a1ed35 b99c851801               mov ecx, 0x118859c
00a1ed3a ffd6                     call esi
00a1ed3c a1a4741801               mov eax, dword ptr [0x11874a4]
00a1ed41 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1ed47 b803000000               mov eax, 3
00a1ed4c 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1ed52 8b0d9c741801             mov ecx, dword ptr [0x118749c]
00a1ed58 898d58feffff             mov dword ptr [ebp - 0x1a8], ecx
00a1ed5e 898550feffff             mov dword ptr [ebp - 0x1b0], eax
00a1ed64 68ac851801               push 0x11885ac
00a1ed69 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1ed6f 52                       push edx
00a1ed70 8d85e0feffff             lea eax, [ebp - 0x120]
00a1ed76 50                       push eax
00a1ed77 ffd7                     call edi
00a1ed79 50                       push eax
00a1ed7a 8d8d50feffff             lea ecx, [ebp - 0x1b0]
00a1ed80 51                       push ecx
00a1ed81 8d95d0feffff             lea edx, [ebp - 0x130]
00a1ed87 52                       push edx
00a1ed88 ffd3                     call ebx
00a1ed8a 8bd0                     mov edx, eax
00a1ed8c b9bc851801               mov ecx, 0x11885bc
00a1ed91 ffd6                     call esi
00a1ed93 a1a4741801               mov eax, dword ptr [0x11874a4]
00a1ed98 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1ed9e b803000000               mov eax, 3
00a1eda3 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1eda9 8b0d9c741801             mov ecx, dword ptr [0x118749c]
00a1edaf 898d58feffff             mov dword ptr [ebp - 0x1a8], ecx
00a1edb5 898550feffff             mov dword ptr [ebp - 0x1b0], eax
00a1edbb 68cc851801               push 0x11885cc
00a1edc0 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1edc6 52                       push edx
00a1edc7 8d85e0feffff             lea eax, [ebp - 0x120]
00a1edcd 50                       push eax
00a1edce ffd7                     call edi
00a1edd0 50                       push eax
00a1edd1 8d8d50feffff             lea ecx, [ebp - 0x1b0]
00a1edd7 51                       push ecx
00a1edd8 8d95d0feffff             lea edx, [ebp - 0x130]
00a1edde 52                       push edx
00a1eddf ffd3                     call ebx
00a1ede1 8bd0                     mov edx, eax
00a1ede3 b9dc851801               mov ecx, 0x11885dc
00a1ede8 ffd6                     call esi
00a1edea a1a4741801               mov eax, dword ptr [0x11874a4]
00a1edef 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1edf5 b803000000               mov eax, 3
00a1edfa 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1ee00 8b0d9c741801             mov ecx, dword ptr [0x118749c]
00a1ee06 898d58feffff             mov dword ptr [ebp - 0x1a8], ecx
00a1ee0c 898550feffff             mov dword ptr [ebp - 0x1b0], eax
00a1ee12 68ec851801               push 0x11885ec
00a1ee17 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1ee1d 52                       push edx
00a1ee1e 8d85e0feffff             lea eax, [ebp - 0x120]
00a1ee24 50                       push eax
00a1ee25 ffd7                     call edi
00a1ee27 50                       push eax
00a1ee28 8d8d50feffff             lea ecx, [ebp - 0x1b0]
00a1ee2e 51                       push ecx
00a1ee2f 8d95d0feffff             lea edx, [ebp - 0x130]
00a1ee35 52                       push edx
00a1ee36 ffd7                     call edi
00a1ee38 8bd0                     mov edx, eax
00a1ee3a b9fc851801               mov ecx, 0x11885fc
00a1ee3f ffd6                     call esi
00a1ee41 a19c741801               mov eax, dword ptr [0x118749c]
00a1ee46 0faf05a4741801           imul eax, dword ptr [0x11874a4]
00a1ee4d 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1ee53 c78560feffff03000000     mov dword ptr [ebp - 0x1a0], 3
00a1ee5d 680c861801               push 0x118860c
00a1ee62 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1ee68 51                       push ecx
00a1ee69 8d95e0feffff             lea edx, [ebp - 0x120]
00a1ee6f 52                       push edx
00a1ee70 ffd3                     call ebx
00a1ee72 8bd0                     mov edx, eax
00a1ee74 b91c861801               mov ecx, 0x118861c
00a1ee79 ffd6                     call esi
00a1ee7b 685c851801               push 0x118855c
00a1ee80 6860791801               push 0x1187960
00a1ee85 8d85e0feffff             lea eax, [ebp - 0x120]
00a1ee8b 50                       push eax
00a1ee8c ffd7                     call edi
00a1ee8e 50                       push eax
00a1ee8f 6804771801               push 0x1187704
00a1ee94 8d8dd0feffff             lea ecx, [ebp - 0x130]
00a1ee9a 51                       push ecx
00a1ee9b ffd3                     call ebx
00a1ee9d 8bd0                     mov edx, eax
00a1ee9f b95c851801               mov ecx, 0x118855c
00a1eea4 ffd6                     call esi
00a1eea6 687c851801               push 0x118857c
00a1eeab 6860791801               push 0x1187960
00a1eeb0 8d95e0feffff             lea edx, [ebp - 0x120]
00a1eeb6 52                       push edx
00a1eeb7 ffd7                     call edi
00a1eeb9 50                       push eax
00a1eeba 6804771801               push 0x1187704
00a1eebf 8d85d0feffff             lea eax, [ebp - 0x130]
00a1eec5 50                       push eax
00a1eec6 ffd3                     call ebx
00a1eec8 8bd0                     mov edx, eax
00a1eeca b97c851801               mov ecx, 0x118857c
00a1eecf ffd6                     call esi
00a1eed1 689c851801               push 0x118859c
00a1eed6 6860791801               push 0x1187960
00a1eedb 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1eee1 51                       push ecx
00a1eee2 ffd7                     call edi
00a1eee4 50                       push eax
00a1eee5 6804771801               push 0x1187704
00a1eeea 8d95d0feffff             lea edx, [ebp - 0x130]
00a1eef0 52                       push edx
00a1eef1 ffd3                     call ebx
00a1eef3 8bd0                     mov edx, eax
00a1eef5 b99c851801               mov ecx, 0x118859c
00a1eefa ffd6                     call esi
00a1eefc 68bc851801               push 0x11885bc
00a1ef01 6860791801               push 0x1187960
00a1ef06 8d85e0feffff             lea eax, [ebp - 0x120]
00a1ef0c 50                       push eax
00a1ef0d ffd7                     call edi
00a1ef0f 50                       push eax
00a1ef10 6804771801               push 0x1187704
00a1ef15 8d8dd0feffff             lea ecx, [ebp - 0x130]
00a1ef1b 51                       push ecx
00a1ef1c ffd3                     call ebx
00a1ef1e 8bd0                     mov edx, eax
00a1ef20 b9bc851801               mov ecx, 0x11885bc
00a1ef25 ffd6                     call esi
00a1ef27 68dc851801               push 0x11885dc
00a1ef2c 6860791801               push 0x1187960
00a1ef31 8d95e0feffff             lea edx, [ebp - 0x120]
00a1ef37 52                       push edx
00a1ef38 ffd7                     call edi
00a1ef3a 50                       push eax
00a1ef3b 6804771801               push 0x1187704
00a1ef40 8d85d0feffff             lea eax, [ebp - 0x130]
00a1ef46 50                       push eax
00a1ef47 ffd3                     call ebx
00a1ef49 8bd0                     mov edx, eax
00a1ef4b b9dc851801               mov ecx, 0x11885dc
00a1ef50 ffd6                     call esi
00a1ef52 68fc851801               push 0x11885fc
00a1ef57 6860791801               push 0x1187960
00a1ef5c 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1ef62 51                       push ecx
00a1ef63 ffd7                     call edi
00a1ef65 50                       push eax
00a1ef66 6804771801               push 0x1187704
00a1ef6b 8d95d0feffff             lea edx, [ebp - 0x130]
00a1ef71 52                       push edx
00a1ef72 ffd7                     call edi
00a1ef74 8bd0                     mov edx, eax
00a1ef76 b9fc851801               mov ecx, 0x11885fc
00a1ef7b ffd6                     call esi
00a1ef7d 681c861801               push 0x118861c
00a1ef82 6860791801               push 0x1187960
00a1ef87 6804771801               push 0x1187704
00a1ef8c 8d85e0feffff             lea eax, [ebp - 0x120]
00a1ef92 50                       push eax
00a1ef93 ffd7                     call edi
00a1ef95 50                       push eax
00a1ef96 8d8dd0feffff             lea ecx, [ebp - 0x130]
00a1ef9c 51                       push ecx
00a1ef9d ffd3                     call ebx
00a1ef9f 8bd0                     mov edx, eax
00a1efa1 b91c861801               mov ecx, 0x118861c
00a1efa6 ffd6                     call esi
00a1efa8 6a01                     push 1
00a1efaa ff15e0104000             call dword ptr [0x4010e0]
00a1efb0 33c9                     xor ecx, ecx
00a1efb2 898d68feffff             mov dword ptr [ebp - 0x198], ecx
00a1efb8 b802800000               mov eax, 0x8002
00a1efbd 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1efc3 898d58feffff             mov dword ptr [ebp - 0x1a8], ecx
00a1efc9 898550feffff             mov dword ptr [ebp - 0x1b0], eax
00a1efcf 6834751801               push 0x1187534
00a1efd4 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1efda 52                       push edx
00a1efdb 8d85e0feffff             lea eax, [ebp - 0x120]
00a1efe1 50                       push eax
00a1efe2 ff1564124000             call dword ptr [0x401264]
00a1efe8 50                       push eax
00a1efe9 8d8dfcfeffff             lea ecx, [ebp - 0x104]
00a1efef 51                       push ecx
00a1eff0 8d9550feffff             lea edx, [ebp - 0x1b0]
00a1eff6 52                       push edx
00a1eff7 8d85d0feffff             lea eax, [ebp - 0x130]
00a1effd 50                       push eax
00a1effe ff1564124000             call dword ptr [0x401264]
00a1f004 50                       push eax
00a1f005 8d8dc0feffff             lea ecx, [ebp - 0x140]
00a1f00b 51                       push ecx
00a1f00c ff156c114000             call dword ptr [0x40116c]
00a1f012 50                       push eax
00a1f013 ff1508114000             call dword ptr [0x401108]
00a1f019 6685c0                   test ax, ax
00a1f01c 0f85920d0000             jne 0xa1fdb4
00a1f022 c78568feffff00000000     mov dword ptr [ebp - 0x198], 0
00a1f02c c78560feffff02800000     mov dword ptr [ebp - 0x1a0], 0x8002
00a1f036 6894701801               push 0x1187094
00a1f03b 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1f041 52                       push edx
00a1f042 ff1550114000             call dword ptr [0x401150]
00a1f048 6685c0                   test ax, ax
00a1f04b 7424                     je 0xa1f071
00a1f04d c78568feffff04000000     mov dword ptr [ebp - 0x198], 4
00a1f057 c78560feffff02000000     mov dword ptr [ebp - 0x1a0], 2
00a1f061 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1f067 8d8d0cffffff             lea ecx, [ebp - 0xf4]
00a1f06d ffd6                     call esi
00a1f06f eb11                     jmp 0xa1f082
00a1f071 ba94701801               mov edx, 0x1187094
00a1f076 8d8d0cffffff             lea ecx, [ebp - 0xf4]
00a1f07c ff158c124000             call dword ptr [0x40128c]
00a1f082 b802000000               mov eax, 2
00a1f087 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1f08d 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1f093 8d8560feffff             lea eax, [ebp - 0x1a0]
00a1f099 50                       push eax
00a1f09a 8d8d0cffffff             lea ecx, [ebp - 0xf4]
00a1f0a0 51                       push ecx
00a1f0a1 8d95e0feffff             lea edx, [ebp - 0x120]
00a1f0a7 52                       push edx
00a1f0a8 ffd3                     call ebx
00a1f0aa 50                       push eax
00a1f0ab ff154c124000             call dword ptr [0x40124c]
00a1f0b1 d9fa                     fsqrt 
00a1f0b3 dd0560771801             fld qword ptr [0x1187760]
00a1f0b9 dc0db0154000             fmul qword ptr [0x4015b0]
00a1f0bf 833d0070180100           cmp dword ptr [0x1187000], 0
00a1f0c6 7508                     jne 0xa1f0d0
00a1f0c8 dc3d48194000             fdivr qword ptr [0x401948]
00a1f0ce eb11                     jmp 0xa1f0e1
00a1f0d0 ff354c194000             push dword ptr [0x40194c]
00a1f0d6 ff3548194000             push dword ptr [0x401948]
00a1f0dc e8e1809fff               call 0x4171c2
00a1f0e1 d8c9                     fmul st(1)
00a1f0e3 dd9d58feffff             fstp qword ptr [ebp - 0x1a8]
00a1f0e9 ddd8                     fstp st(0)
00a1f0eb c78550feffff05000000     mov dword ptr [ebp - 0x1b0], 5
00a1f0f5 8d8550feffff             lea eax, [ebp - 0x1b0]
00a1f0fb 50                       push eax
00a1f0fc 8d8dfcfeffff             lea ecx, [ebp - 0x104]
00a1f102 51                       push ecx
00a1f103 8d95d0feffff             lea edx, [ebp - 0x130]
00a1f109 52                       push edx
00a1f10a ffd7                     call edi
00a1f10c 8bd0                     mov edx, eax
00a1f10e 8d4da4                   lea ecx, [ebp - 0x5c]
00a1f111 ffd6                     call esi
00a1f113 66833dac72180100         cmp word ptr [0x11872ac], 0
00a1f11b 746c                     je 0xa1f189
00a1f11d b802000000               mov eax, 2
00a1f122 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1f128 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1f12e 8d8560feffff             lea eax, [ebp - 0x1a0]
00a1f134 50                       push eax
00a1f135 8d8d0cffffff             lea ecx, [ebp - 0xf4]
00a1f13b 51                       push ecx
00a1f13c 8d95e0feffff             lea edx, [ebp - 0x120]
00a1f142 52                       push edx
00a1f143 ffd3                     call ebx
00a1f145 50                       push eax
00a1f146 ff154c124000             call dword ptr [0x40124c]
00a1f14c d9fa                     fsqrt 
00a1f14e dd0560771801             fld qword ptr [0x1187760]
00a1f154 dc0df81d4000             fmul qword ptr [0x401df8]
00a1f15a d8c9                     fmul st(1)
00a1f15c dd9d58feffff             fstp qword ptr [ebp - 0x1a8]
00a1f162 ddd8                     fstp st(0)
00a1f164 c78550feffff05000000     mov dword ptr [ebp - 0x1b0], 5
00a1f16e 8d8550feffff             lea eax, [ebp - 0x1b0]
00a1f174 50                       push eax
00a1f175 8d8dfcfeffff             lea ecx, [ebp - 0x104]
00a1f17b 51                       push ecx
00a1f17c 8d95d0feffff             lea edx, [ebp - 0x130]
00a1f182 52                       push edx
00a1f183 ffd7                     call edi
00a1f185 8bd0                     mov edx, eax
00a1f187 eb1a                     jmp 0xa1f1a3
00a1f189 c78568feffff00000000     mov dword ptr [ebp - 0x198], 0
00a1f193 c78560feffff02000000     mov dword ptr [ebp - 0x1a0], 2
00a1f19d 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1f1a3 8d4d94                   lea ecx, [ebp - 0x6c]
00a1f1a6 ffd6                     call esi
00a1f1a8 6a02                     push 2
00a1f1aa 8d4594                   lea eax, [ebp - 0x6c]
00a1f1ad 50                       push eax
00a1f1ae 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1f1b4 51                       push ecx
00a1f1b5 ff15c8114000             call dword ptr [0x4011c8]
00a1f1bb 8d95e0feffff             lea edx, [ebp - 0x120]
00a1f1c1 b9dc721801               mov ecx, 0x11872dc
00a1f1c6 ffd6                     call esi
00a1f1c8 33c9                     xor ecx, ecx
00a1f1ca 898d68feffff             mov dword ptr [ebp - 0x198], ecx
00a1f1d0 b802800000               mov eax, 0x8002
00a1f1d5 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1f1db 898d58feffff             mov dword ptr [ebp - 0x1a8], ecx
00a1f1e1 898550feffff             mov dword ptr [ebp - 0x1b0], eax
00a1f1e7 68b87a1801               push 0x1187ab8
00a1f1ec 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1f1f2 52                       push edx
00a1f1f3 8d85e0feffff             lea eax, [ebp - 0x120]
00a1f1f9 50                       push eax
00a1f1fa ff1564124000             call dword ptr [0x401264]
00a1f200 50                       push eax
00a1f201 6854751801               push 0x1187554
00a1f206 8d8d50feffff             lea ecx, [ebp - 0x1b0]
00a1f20c 51                       push ecx
00a1f20d 8d95d0feffff             lea edx, [ebp - 0x130]
00a1f213 52                       push edx
00a1f214 ff1564124000             call dword ptr [0x401264]
00a1f21a 50                       push eax
00a1f21b 8d85c0feffff             lea eax, [ebp - 0x140]
00a1f221 50                       push eax
00a1f222 ff156c114000             call dword ptr [0x40116c]
00a1f228 50                       push eax
00a1f229 ff1508114000             call dword ptr [0x401108]
00a1f22f 6685c0                   test ax, ax
00a1f232 0f857c0b0000             jne 0xa1fdb4
00a1f238 68b87a1801               push 0x1187ab8
00a1f23d 6854751801               push 0x1187554
00a1f242 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1f248 51                       push ecx
00a1f249 ffd3                     call ebx
00a1f24b 8bd0                     mov edx, eax
00a1f24d b900711801               mov ecx, 0x1187100
00a1f252 ffd6                     call esi
00a1f254 c78568feffff04000000     mov dword ptr [ebp - 0x198], 4
00a1f25e c78560feffff02000000     mov dword ptr [ebp - 0x1a0], 2
00a1f268 6824701801               push 0x1187024
00a1f26d 6834751801               push 0x1187534
00a1f272 8d55a4                   lea edx, [ebp - 0x5c]
00a1f275 52                       push edx
00a1f276 8d85e0feffff             lea eax, [ebp - 0x120]
00a1f27c 50                       push eax
00a1f27d ff1570124000             call dword ptr [0x401270]
00a1f283 50                       push eax
00a1f284 8d4d94                   lea ecx, [ebp - 0x6c]
00a1f287 51                       push ecx
00a1f288 8d95d0feffff             lea edx, [ebp - 0x130]
00a1f28e 52                       push edx
00a1f28f ff1570124000             call dword ptr [0x401270]
00a1f295 50                       push eax
00a1f296 8d85c0feffff             lea eax, [ebp - 0x140]
00a1f29c 50                       push eax
00a1f29d ffd3                     call ebx
00a1f29f 50                       push eax
00a1f2a0 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1f2a6 51                       push ecx
00a1f2a7 8d95b0feffff             lea edx, [ebp - 0x150]
00a1f2ad 52                       push edx
00a1f2ae ffd3                     call ebx
00a1f2b0 8bd0                     mov edx, eax
00a1f2b2 8d4db4                   lea ecx, [ebp - 0x4c]
00a1f2b5 ffd6                     call esi
00a1f2b7 8d85d0feffff             lea eax, [ebp - 0x130]
00a1f2bd 50                       push eax
00a1f2be 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1f2c4 51                       push ecx
00a1f2c5 6a02                     push 2
00a1f2c7 ff1548104000             call dword ptr [0x401048]
00a1f2cd 83c40c                   add esp, 0xc
00a1f2d0 6834751801               push 0x1187534
00a1f2d5 8d5594                   lea edx, [ebp - 0x6c]
00a1f2d8 52                       push edx
00a1f2d9 8d85e0feffff             lea eax, [ebp - 0x120]
00a1f2df 50                       push eax
00a1f2e0 ff1570124000             call dword ptr [0x401270]
00a1f2e6 8bd0                     mov edx, eax
00a1f2e8 8d4d84                   lea ecx, [ebp - 0x7c]
00a1f2eb ffd6                     call esi
00a1f2ed b802000000               mov eax, 2
00a1f2f2 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1f2f8 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1f2fe 68b87a1801               push 0x1187ab8
00a1f303 6844701801               push 0x1187044
00a1f308 6824701801               push 0x1187024
00a1f30d 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1f313 51                       push ecx
00a1f314 8d95e0feffff             lea edx, [ebp - 0x120]
00a1f31a 52                       push edx
00a1f31b ff15d0104000             call dword ptr [0x4010d0]
00a1f321 50                       push eax
00a1f322 8d85d0feffff             lea eax, [ebp - 0x130]
00a1f328 50                       push eax
00a1f329 ffd7                     call edi
00a1f32b 50                       push eax
00a1f32c 8d8dc0feffff             lea ecx, [ebp - 0x140]
00a1f332 51                       push ecx
00a1f333 ffd3                     call ebx
00a1f335 8bd0                     mov edx, eax
00a1f337 8d8d70ffffff             lea ecx, [ebp - 0x90]
00a1f33d ffd6                     call esi
00a1f33f 6844701801               push 0x1187044
00a1f344 6834751801               push 0x1187534
00a1f349 8d55a4                   lea edx, [ebp - 0x5c]
00a1f34c 52                       push edx
00a1f34d 8d85e0feffff             lea eax, [ebp - 0x120]
00a1f353 50                       push eax
00a1f354 ff1570124000             call dword ptr [0x401270]
00a1f35a 50                       push eax
00a1f35b 8d4d94                   lea ecx, [ebp - 0x6c]
00a1f35e 51                       push ecx
00a1f35f 8d95d0feffff             lea edx, [ebp - 0x130]
00a1f365 52                       push edx
00a1f366 ff1570124000             call dword ptr [0x401270]
00a1f36c 50                       push eax
00a1f36d 8d85c0feffff             lea eax, [ebp - 0x140]
00a1f373 50                       push eax
00a1f374 ffd7                     call edi
00a1f376 50                       push eax
00a1f377 68c0701801               push 0x11870c0
00a1f37c 8d8db0feffff             lea ecx, [ebp - 0x150]
00a1f382 51                       push ecx
00a1f383 ffd3                     call ebx
00a1f385 8bd0                     mov edx, eax
00a1f387 8d8d60ffffff             lea ecx, [ebp - 0xa0]
00a1f38d ffd6                     call esi
00a1f38f 8d95d0feffff             lea edx, [ebp - 0x130]
00a1f395 52                       push edx
00a1f396 8d85e0feffff             lea eax, [ebp - 0x120]
00a1f39c 50                       push eax
00a1f39d 6a02                     push 2
00a1f39f ff1548104000             call dword ptr [0x401048]
00a1f3a5 83c40c                   add esp, 0xc
00a1f3a8 8d8d60ffffff             lea ecx, [ebp - 0xa0]
00a1f3ae 51                       push ecx
00a1f3af 8d9570ffffff             lea edx, [ebp - 0x90]
00a1f3b5 52                       push edx
00a1f3b6 8d85e0feffff             lea eax, [ebp - 0x120]
00a1f3bc 50                       push eax
00a1f3bd ffd7                     call edi
00a1f3bf 50                       push eax
00a1f3c0 ff154c124000             call dword ptr [0x40124c]
00a1f3c6 d9fa                     fsqrt 
00a1f3c8 dd0560771801             fld qword ptr [0x1187760]
00a1f3ce dcc0                     fadd st(0), st(0)
00a1f3d0 d8c9                     fmul st(1)
00a1f3d2 833d0070180100           cmp dword ptr [0x1187000], 0
00a1f3d9 7508                     jne 0xa1f3e3
00a1f3db dc3dd0144000             fdivr qword ptr [0x4014d0]
00a1f3e1 eb11                     jmp 0xa1f3f4
00a1f3e3 ff35d4144000             push dword ptr [0x4014d4]
00a1f3e9 ff35d0144000             push dword ptr [0x4014d0]
00a1f3ef e8ce7d9fff               call 0x4171c2
00a1f3f4 dd9d68feffff             fstp qword ptr [ebp - 0x198]
00a1f3fa ddd8                     fstp st(0)
00a1f3fc c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1f406 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1f40c 8d4dc4                   lea ecx, [ebp - 0x3c]
00a1f40f ffd6                     call esi
00a1f411 c7458000000000           mov dword ptr [ebp - 0x80], 0
00a1f418 ff4580                   inc dword ptr [ebp - 0x80]
00a1f41b dd0560771801             fld qword ptr [0x1187760]
00a1f421 dcc0                     fadd st(0), st(0)
00a1f423 dd9d68feffff             fstp qword ptr [ebp - 0x198]
00a1f429 c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1f433 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1f439 51                       push ecx
00a1f43a 8d55c4                   lea edx, [ebp - 0x3c]
00a1f43d 52                       push edx
00a1f43e 8d85e0feffff             lea eax, [ebp - 0x120]
00a1f444 50                       push eax
00a1f445 ffd7                     call edi
00a1f447 8bd0                     mov edx, eax
00a1f449 b9dc7a1801               mov ecx, 0x1187adc
00a1f44e ffd6                     call esi
00a1f450 68dc7a1801               push 0x1187adc
00a1f455 6824701801               push 0x1187024
00a1f45a 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1f460 51                       push ecx
00a1f461 ffd3                     call ebx
00a1f463 8bd0                     mov edx, eax
00a1f465 b9a8741801               mov ecx, 0x11874a8
00a1f46a ffd6                     call esi
00a1f46c c78568feffff01000000     mov dword ptr [ebp - 0x198], 1
00a1f476 b802800000               mov eax, 0x8002
00a1f47b 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1f481 b902000000               mov ecx, 2
00a1f486 898d48feffff             mov dword ptr [ebp - 0x1b8], ecx
00a1f48c 898540feffff             mov dword ptr [ebp - 0x1c0], eax
00a1f492 898d38feffff             mov dword ptr [ebp - 0x1c8], ecx
00a1f498 898530feffff             mov dword ptr [ebp - 0x1d0], eax
00a1f49e 668b1576751801           mov dx, word ptr [0x1187576]
00a1f4a5 66f7d2                   not dx
00a1f4a8 66899518feffff           mov word ptr [ebp - 0x1e8], dx
00a1f4af c78510feffff0b000000     mov dword ptr [ebp - 0x1f0], 0xb
00a1f4b9 8b550c                   mov edx, dword ptr [ebp + 0xc]
00a1f4bc 8d8d50feffff             lea ecx, [ebp - 0x1b0]
00a1f4c2 ff1520104000             call dword ptr [0x401020]
00a1f4c8 50                       push eax
00a1f4c9 8d8560feffff             lea eax, [ebp - 0x1a0]
00a1f4cf 50                       push eax
00a1f4d0 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1f4d6 51                       push ecx
00a1f4d7 ff1564124000             call dword ptr [0x401264]
00a1f4dd 50                       push eax
00a1f4de 8b1590791801             mov edx, dword ptr [0x1187990]
00a1f4e4 83c210                   add edx, 0x10
00a1f4e7 52                       push edx
00a1f4e8 8d8540feffff             lea eax, [ebp - 0x1c0]
00a1f4ee 50                       push eax
00a1f4ef 8d8dd0feffff             lea ecx, [ebp - 0x130]
00a1f4f5 51                       push ecx
00a1f4f6 ff1564124000             call dword ptr [0x401264]
00a1f4fc 50                       push eax
00a1f4fd 8d95c0feffff             lea edx, [ebp - 0x140]
00a1f503 52                       push edx
00a1f504 ff1598114000             call dword ptr [0x401198]
00a1f50a 50                       push eax
00a1f50b 8b550c                   mov edx, dword ptr [ebp + 0xc]
00a1f50e 8d8d20feffff             lea ecx, [ebp - 0x1e0]
00a1f514 ff1520104000             call dword ptr [0x401020]
00a1f51a 50                       push eax
00a1f51b 8d8530feffff             lea eax, [ebp - 0x1d0]
00a1f521 50                       push eax
00a1f522 8d8db0feffff             lea ecx, [ebp - 0x150]
00a1f528 51                       push ecx
00a1f529 ff1564124000             call dword ptr [0x401264]
00a1f52f 50                       push eax
00a1f530 8d9510feffff             lea edx, [ebp - 0x1f0]
00a1f536 52                       push edx
00a1f537 8d85a0feffff             lea eax, [ebp - 0x160]
00a1f53d 50                       push eax
00a1f53e ff1598114000             call dword ptr [0x401198]
00a1f544 50                       push eax
00a1f545 8d8d90feffff             lea ecx, [ebp - 0x170]
00a1f54b 51                       push ecx
00a1f54c ff156c114000             call dword ptr [0x40116c]
00a1f552 50                       push eax
00a1f553 ff1508114000             call dword ptr [0x401108]
00a1f559 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1f55f 8d8d10feffff             lea ecx, [ebp - 0x1f0]
00a1f565 ff1524104000             call dword ptr [0x401024]
00a1f56b 6683bd04feffff00         cmp word ptr [ebp - 0x1fc], 0
00a1f573 0f8449010000             je 0xa1f6c2
00a1f579 68a8741801               push 0x11874a8
00a1f57e 6854751801               push 0x1187554
00a1f583 8d95e0feffff             lea edx, [ebp - 0x120]
00a1f589 52                       push edx
00a1f58a ffd7                     call edi
00a1f58c 8bd0                     mov edx, eax
00a1f58e 8d8d50ffffff             lea ecx, [ebp - 0xb0]
00a1f594 ffd6                     call esi
00a1f596 8d8550ffffff             lea eax, [ebp - 0xb0]
00a1f59c 50                       push eax
00a1f59d ff154c124000             call dword ptr [0x40124c]
00a1f5a3 833d0070180100           cmp dword ptr [0x1187000], 0
00a1f5aa 7504                     jne 0xa1f5b0
00a1f5ac d9f2                     fptan 
00a1f5ae eb05                     jmp 0xa1f5b5
00a1f5b0 e8257c9fff               call 0x4171da
00a1f5b5 ddd8                     fstp st(0)
00a1f5b7 dd9d68feffff             fstp qword ptr [ebp - 0x198]
00a1f5bd c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1f5c7 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1f5cd 8d4dd4                   lea ecx, [ebp - 0x2c]
00a1f5d0 ffd6                     call esi
00a1f5d2 c78568feffff00000000     mov dword ptr [ebp - 0x198], 0
00a1f5dc c78560feffff02800000     mov dword ptr [ebp - 0x1a0], 0x8002
00a1f5e6 8d4dd4                   lea ecx, [ebp - 0x2c]
00a1f5e9 51                       push ecx
00a1f5ea 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1f5f0 52                       push edx
00a1f5f1 ff1550114000             call dword ptr [0x401150]
00a1f5f7 6685c0                   test ax, ax
00a1f5fa 742f                     je 0xa1f62b
00a1f5fc 68000042c0               push 0xc0420000
00a1f601 6a00                     push 0
00a1f603 6800002440               push 0x40240000
00a1f608 6a00                     push 0
00a1f60a ff1548124000             call dword ptr [0x401248]
00a1f610 dd9d68feffff             fstp qword ptr [ebp - 0x198]
00a1f616 c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1f620 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1f626 8d4dd4                   lea ecx, [ebp - 0x2c]
00a1f629 ffd6                     call esi
00a1f62b 6844701801               push 0x1187044
00a1f630 8d85e0feffff             lea eax, [ebp - 0x120]
00a1f636 50                       push eax
00a1f637 ff15c0124000             call dword ptr [0x4012c0]
00a1f63d 50                       push eax
00a1f63e 6824701801               push 0x1187024
00a1f643 8d8dd0feffff             lea ecx, [ebp - 0x130]
00a1f649 51                       push ecx
00a1f64a ffd7                     call edi
00a1f64c 50                       push eax
00a1f64d 6800711801               push 0x1187100
00a1f652 8d55d4                   lea edx, [ebp - 0x2c]
00a1f655 52                       push edx
00a1f656 8d85c0feffff             lea eax, [ebp - 0x140]
00a1f65c 50                       push eax
00a1f65d ffd7                     call edi
00a1f65f 50                       push eax
00a1f660 8d8db0feffff             lea ecx, [ebp - 0x150]
00a1f666 51                       push ecx
00a1f667 ffd3                     call ebx
00a1f669 8bd0                     mov edx, eax
00a1f66b b9c07b1801               mov ecx, 0x1187bc0
00a1f670 ffd6                     call esi
00a1f672 c78568feffff01000000     mov dword ptr [ebp - 0x198], 1
00a1f67c c78560feffff02000000     mov dword ptr [ebp - 0x1a0], 2
00a1f686 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1f68c 52                       push edx
00a1f68d 68dc7a1801               push 0x1187adc
00a1f692 68c07b1801               push 0x1187bc0
00a1f697 8d85e0feffff             lea eax, [ebp - 0x120]
00a1f69d 50                       push eax
00a1f69e ffd7                     call edi
00a1f6a0 50                       push eax
00a1f6a1 8d8dd0feffff             lea ecx, [ebp - 0x130]
00a1f6a7 51                       push ecx
00a1f6a8 ffd3                     call ebx
00a1f6aa 50                       push eax
00a1f6ab 8d95c0feffff             lea edx, [ebp - 0x140]
00a1f6b1 52                       push edx
00a1f6b2 ff153c114000             call dword ptr [0x40113c]
00a1f6b8 8bd0                     mov edx, eax
00a1f6ba 8d8d70ffffff             lea ecx, [ebp - 0x90]
00a1f6c0 ffd6                     call esi
00a1f6c2 8d850cffffff             lea eax, [ebp - 0xf4]
00a1f6c8 50                       push eax
00a1f6c9 68c0701801               push 0x11870c0
00a1f6ce e8ed816b00               call 0x10d78c0
00a1f6d3 8d4d84                   lea ecx, [ebp - 0x7c]
00a1f6d6 51                       push ecx
00a1f6d7 68c0701801               push 0x11870c0
00a1f6dc e80f0b6a00               call 0x10c01f0
00a1f6e1 68c07b1801               push 0x1187bc0
00a1f6e6 68dc7a1801               push 0x1187adc
00a1f6eb 8d95e0feffff             lea edx, [ebp - 0x120]
00a1f6f1 52                       push edx
00a1f6f2 ffd3                     call ebx
00a1f6f4 50                       push eax
00a1f6f5 8d85d0feffff             lea eax, [ebp - 0x130]
00a1f6fb 50                       push eax
00a1f6fc ff153c114000             call dword ptr [0x40113c]
00a1f702 8bd0                     mov edx, eax
00a1f704 8d8d60ffffff             lea ecx, [ebp - 0xa0]
00a1f70a ffd6                     call esi
00a1f70c 33c9                     xor ecx, ecx
00a1f70e 898d68feffff             mov dword ptr [ebp - 0x198], ecx
00a1f714 b802800000               mov eax, 0x8002
00a1f719 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1f71f 898d58feffff             mov dword ptr [ebp - 0x1a8], ecx
00a1f725 898550feffff             mov dword ptr [ebp - 0x1b0], eax
00a1f72b 8d8d70ffffff             lea ecx, [ebp - 0x90]
00a1f731 51                       push ecx
00a1f732 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1f738 52                       push edx
00a1f739 8d85e0feffff             lea eax, [ebp - 0x120]
00a1f73f 50                       push eax
00a1f740 ff151c114000             call dword ptr [0x40111c]
00a1f746 50                       push eax
00a1f747 8d8d60ffffff             lea ecx, [ebp - 0xa0]
00a1f74d 51                       push ecx
00a1f74e 8d9550feffff             lea edx, [ebp - 0x1b0]
00a1f754 52                       push edx
00a1f755 8d85d0feffff             lea eax, [ebp - 0x130]
00a1f75b 50                       push eax
00a1f75c ff151c114000             call dword ptr [0x40111c]
00a1f762 50                       push eax
00a1f763 8d8dc0feffff             lea ecx, [ebp - 0x140]
00a1f769 51                       push ecx
00a1f76a ff1598114000             call dword ptr [0x401198]
00a1f770 50                       push eax
00a1f771 ff1508114000             call dword ptr [0x401108]
00a1f777 6685c0                   test ax, ax
00a1f77a 0f847c020000             je 0xa1f9fc
00a1f780 c78568feffff02000000     mov dword ptr [ebp - 0x198], 2
00a1f78a c78560feffff02800000     mov dword ptr [ebp - 0x1a0], 0x8002
00a1f794 8b1590791801             mov edx, dword ptr [0x1187990]
00a1f79a 83c210                   add edx, 0x10
00a1f79d 52                       push edx
00a1f79e 8d8560feffff             lea eax, [ebp - 0x1a0]
00a1f7a4 50                       push eax
00a1f7a5 ff1550114000             call dword ptr [0x401150]
00a1f7ab 6685c0                   test ax, ax
00a1f7ae 7421                     je 0xa1f7d1
00a1f7b0 c78568feffff00000000     mov dword ptr [ebp - 0x198], 0
00a1f7ba c78560feffff02000000     mov dword ptr [ebp - 0x1a0], 2
00a1f7c4 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1f7ca b93c781801               mov ecx, 0x118783c
00a1f7cf ffd6                     call esi
00a1f7d1 c78568feffff01000000     mov dword ptr [ebp - 0x198], 1
00a1f7db b802000000               mov eax, 2
00a1f7e0 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1f7e6 898558feffff             mov dword ptr [ebp - 0x1a8], eax
00a1f7ec 898550feffff             mov dword ptr [ebp - 0x1b0], eax
00a1f7f2 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1f7f8 51                       push ecx
00a1f7f9 8d9560ffffff             lea edx, [ebp - 0xa0]
00a1f7ff 52                       push edx
00a1f800 8d8570ffffff             lea eax, [ebp - 0x90]
00a1f806 50                       push eax
00a1f807 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1f80d 51                       push ecx
00a1f80e ffd7                     call edi
00a1f810 50                       push eax
00a1f811 8d95d0feffff             lea edx, [ebp - 0x130]
00a1f817 52                       push edx
00a1f818 ffd3                     call ebx
00a1f81a 50                       push eax
00a1f81b 683c781801               push 0x118783c
00a1f820 8d8560ffffff             lea eax, [ebp - 0xa0]
00a1f826 50                       push eax
00a1f827 8d8dc0feffff             lea ecx, [ebp - 0x140]
00a1f82d 51                       push ecx
00a1f82e ffd3                     call ebx
00a1f830 50                       push eax
00a1f831 8d9550feffff             lea edx, [ebp - 0x1b0]
00a1f837 52                       push edx
00a1f838 8d85b0feffff             lea eax, [ebp - 0x150]
00a1f83e 50                       push eax
00a1f83f ff15d0104000             call dword ptr [0x4010d0]
00a1f845 50                       push eax
00a1f846 8d8da0feffff             lea ecx, [ebp - 0x160]
00a1f84c 51                       push ecx
00a1f84d ff1504104000             call dword ptr [0x401004]
00a1f853 50                       push eax
00a1f854 ff154c124000             call dword ptr [0x40124c]
00a1f85a d9fa                     fsqrt 
00a1f85c dd0560771801             fld qword ptr [0x1187760]
00a1f862 dcc0                     fadd st(0), st(0)
00a1f864 833d0070180100           cmp dword ptr [0x1187000], 0
00a1f86b 7504                     jne 0xa1f871
00a1f86d def9                     fdivp st(1)
00a1f86f eb09                     jmp 0xa1f87a
00a1f871 50                       push eax
00a1f872 b00d                     mov al, 0xd
00a1f874 e831799fff               call 0x4171aa
00a1f879 58                       pop eax
00a1f87a dd9d48feffff             fstp qword ptr [ebp - 0x1b8]
00a1f880 c78540feffff05000000     mov dword ptr [ebp - 0x1c0], 5
00a1f88a 8d9540feffff             lea edx, [ebp - 0x1c0]
00a1f890 8d8d3cffffff             lea ecx, [ebp - 0xc4]
00a1f896 ffd6                     call esi
00a1f898 33d2                     xor edx, edx
00a1f89a 837d801e                 cmp dword ptr [ebp - 0x80], 0x1e
00a1f89e 0f9fc2                   setg dl
00a1f8a1 f7da                     neg edx
00a1f8a3 66899558feffff           mov word ptr [ebp - 0x1a8], dx
00a1f8aa c78550feffff0b000000     mov dword ptr [ebp - 0x1b0], 0xb
00a1f8b4 c78568feffff01000000     mov dword ptr [ebp - 0x198], 1
00a1f8be c78560feffff02800000     mov dword ptr [ebp - 0x1a0], 0x8002
00a1f8c8 c78548fefffffca9f1d2     mov dword ptr [ebp - 0x1b8], 0xd2f1a9fc
00a1f8d2 c7854cfeffff4d62503f     mov dword ptr [ebp - 0x1b4], 0x3f50624d
00a1f8dc c78540feffff05800000     mov dword ptr [ebp - 0x1c0], 0x8005
00a1f8e6 8d8550feffff             lea eax, [ebp - 0x1b0]
00a1f8ec 50                       push eax
00a1f8ed 8d8d3cffffff             lea ecx, [ebp - 0xc4]
00a1f8f3 51                       push ecx
00a1f8f4 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1f8fa 52                       push edx
00a1f8fb 8d85e0feffff             lea eax, [ebp - 0x120]
00a1f901 50                       push eax
00a1f902 ff153c124000             call dword ptr [0x40123c]
00a1f908 50                       push eax
00a1f909 8d8dd0feffff             lea ecx, [ebp - 0x130]
00a1f90f 51                       push ecx
00a1f910 ff156c114000             call dword ptr [0x40116c]
00a1f916 50                       push eax
00a1f917 8d953cffffff             lea edx, [ebp - 0xc4]
00a1f91d 52                       push edx
00a1f91e 8d45b4                   lea eax, [ebp - 0x4c]
00a1f921 50                       push eax
00a1f922 8d8dc0feffff             lea ecx, [ebp - 0x140]
00a1f928 51                       push ecx
00a1f929 ff151c114000             call dword ptr [0x40111c]
00a1f92f 50                       push eax
00a1f930 8d95b0feffff             lea edx, [ebp - 0x150]
00a1f936 52                       push edx
00a1f937 ff156c114000             call dword ptr [0x40116c]
00a1f93d 50                       push eax
00a1f93e 8d853cffffff             lea eax, [ebp - 0xc4]
00a1f944 50                       push eax
00a1f945 8d4dc4                   lea ecx, [ebp - 0x3c]
00a1f948 51                       push ecx
00a1f949 8d95a0feffff             lea edx, [ebp - 0x160]
00a1f94f 52                       push edx
00a1f950 ff1504104000             call dword ptr [0x401004]
00a1f956 50                       push eax
00a1f957 8d8590feffff             lea eax, [ebp - 0x170]
00a1f95d 50                       push eax
00a1f95e ff153c114000             call dword ptr [0x40113c]
00a1f964 50                       push eax
00a1f965 8d8d40feffff             lea ecx, [ebp - 0x1c0]
00a1f96b 51                       push ecx
00a1f96c 8d9580feffff             lea edx, [ebp - 0x180]
00a1f972 52                       push edx
00a1f973 ff153c124000             call dword ptr [0x40123c]
00a1f979 50                       push eax
00a1f97a 8d8570feffff             lea eax, [ebp - 0x190]
00a1f980 50                       push eax
00a1f981 ff156c114000             call dword ptr [0x40116c]
00a1f987 50                       push eax
00a1f988 ff1508114000             call dword ptr [0x401108]
00a1f98e 898504feffff             mov dword ptr [ebp - 0x1fc], eax
00a1f994 8d8d50feffff             lea ecx, [ebp - 0x1b0]
00a1f99a ff1524104000             call dword ptr [0x401024]
00a1f9a0 6683bd04feffff00         cmp word ptr [ebp - 0x1fc], 0
00a1f9a8 7552                     jne 0xa1f9fc
00a1f9aa b802000000               mov eax, 2
00a1f9af 898568feffff             mov dword ptr [ebp - 0x198], eax
00a1f9b5 898560feffff             mov dword ptr [ebp - 0x1a0], eax
00a1f9bb 8d8d3cffffff             lea ecx, [ebp - 0xc4]
00a1f9c1 51                       push ecx
00a1f9c2 8d55c4                   lea edx, [ebp - 0x3c]
00a1f9c5 52                       push edx
00a1f9c6 8d85e0feffff             lea eax, [ebp - 0x120]
00a1f9cc 50                       push eax
00a1f9cd ff1570124000             call dword ptr [0x401270]
00a1f9d3 50                       push eax
00a1f9d4 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1f9da 51                       push ecx
00a1f9db 8d95d0feffff             lea edx, [ebp - 0x130]
00a1f9e1 52                       push edx
00a1f9e2 ffd3                     call ebx
00a1f9e4 8bd0                     mov edx, eax
00a1f9e6 8d4dc4                   lea ecx, [ebp - 0x3c]
00a1f9e9 ffd6                     call esi
00a1f9eb 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1f9f1 ff1524104000             call dword ptr [0x401024]
00a1f9f7 e91cfaffff               jmp 0xa1f418
00a1f9fc 6a01                     push 1
00a1f9fe 8d853cffffff             lea eax, [ebp - 0xc4]
00a1fa04 50                       push eax
00a1fa05 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1fa0b 51                       push ecx
00a1fa0c ff15c8114000             call dword ptr [0x4011c8]
00a1fa12 8d95e0feffff             lea edx, [ebp - 0x120]
00a1fa18 8d4dc4                   lea ecx, [ebp - 0x3c]
00a1fa1b ffd6                     call esi
00a1fa1d 66833d8a72180100         cmp word ptr [0x118728a], 0
00a1fa25 0f84a6000000             je 0xa1fad1
00a1fa2b c78568feffff9a999999     mov dword ptr [ebp - 0x198], 0x9999999a
00a1fa35 c7856cfeffff99193440     mov dword ptr [ebp - 0x194], 0x40341999
00a1fa3f c78560feffff05800000     mov dword ptr [ebp - 0x1a0], 0x8005
00a1fa49 681c781801               push 0x118781c
00a1fa4e 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1fa54 52                       push edx
00a1fa55 ff1550114000             call dword ptr [0x401150]
00a1fa5b 6685c0                   test ax, ax
00a1fa5e 741c                     je 0xa1fa7c
00a1fa60 c78568feffff00000000     mov dword ptr [ebp - 0x198], 0
00a1fa6a c78560feffff02000000     mov dword ptr [ebp - 0x1a0], 2
00a1fa74 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1fa7a eb4e                     jmp 0xa1faca
00a1fa7c dd0560771801             fld qword ptr [0x1187760]
00a1fa82 dcc0                     fadd st(0), st(0)
00a1fa84 dd9d68feffff             fstp qword ptr [ebp - 0x198]
00a1fa8a c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1fa94 681c781801               push 0x118781c
00a1fa99 8d8560feffff             lea eax, [ebp - 0x1a0]
00a1fa9f 50                       push eax
00a1faa0 8d4dc4                   lea ecx, [ebp - 0x3c]
00a1faa3 51                       push ecx
00a1faa4 8d95e0feffff             lea edx, [ebp - 0x120]
00a1faaa 52                       push edx
00a1faab ffd7                     call edi
00a1faad 50                       push eax
00a1faae 8d8570ffffff             lea eax, [ebp - 0x90]
00a1fab4 50                       push eax
00a1fab5 8d8dd0feffff             lea ecx, [ebp - 0x130]
00a1fabb 51                       push ecx
00a1fabc ffd7                     call edi
00a1fabe 50                       push eax
00a1fabf 8d95c0feffff             lea edx, [ebp - 0x140]
00a1fac5 52                       push edx
00a1fac6 ffd3                     call ebx
00a1fac8 8bd0                     mov edx, eax
00a1faca b95c781801               mov ecx, 0x118785c
00a1facf ffd6                     call esi
00a1fad1 8b4508                   mov eax, dword ptr [ebp + 8]
00a1fad4 8b08                     mov ecx, dword ptr [eax]
00a1fad6 8d951cffffff             lea edx, [ebp - 0xe4]
00a1fadc 52                       push edx
00a1fadd 8d55c4                   lea edx, [ebp - 0x3c]
00a1fae0 52                       push edx
00a1fae1 8d952cffffff             lea edx, [ebp - 0xd4]
00a1fae7 52                       push edx
00a1fae8 8b550c                   mov edx, dword ptr [ebp + 0xc]
00a1faeb 52                       push edx
00a1faec 50                       push eax
00a1faed ff91c80a0000             call dword ptr [ecx + 0xac8]
00a1faf3 33db                     xor ebx, ebx
00a1faf5 8b7d08                   mov edi, dword ptr [ebp + 8]
00a1faf8 43                       inc ebx
00a1faf9 895d80                   mov dword ptr [ebp - 0x80], ebx
00a1fafc db4580                   fild dword ptr [ebp - 0x80]
00a1faff dc0db8194000             fmul qword ptr [0x4019b8]
00a1fb05 dd9d68feffff             fstp qword ptr [ebp - 0x198]
00a1fb0b c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1fb15 8d45c4                   lea eax, [ebp - 0x3c]
00a1fb18 50                       push eax
00a1fb19 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1fb1f 51                       push ecx
00a1fb20 8d95e0feffff             lea edx, [ebp - 0x120]
00a1fb26 52                       push edx
00a1fb27 ff1570124000             call dword ptr [0x401270]
00a1fb2d 8bd0                     mov edx, eax
00a1fb2f 8d8d3cffffff             lea ecx, [ebp - 0xc4]
00a1fb35 ffd6                     call esi
00a1fb37 8b07                     mov eax, dword ptr [edi]
00a1fb39 68a4771801               push 0x11877a4
00a1fb3e 8d8d3cffffff             lea ecx, [ebp - 0xc4]
00a1fb44 51                       push ecx
00a1fb45 8d952cffffff             lea edx, [ebp - 0xd4]
00a1fb4b 52                       push edx
00a1fb4c 8b4d0c                   mov ecx, dword ptr [ebp + 0xc]
00a1fb4f 51                       push ecx
00a1fb50 57                       push edi
00a1fb51 ff90c80a0000             call dword ptr [eax + 0xac8]
00a1fb57 68a4771801               push 0x11877a4
00a1fb5c 8d951cffffff             lea edx, [ebp - 0xe4]
00a1fb62 52                       push edx
00a1fb63 ff150c114000             call dword ptr [0x40110c]
00a1fb69 6685c0                   test ax, ax
00a1fb6c 7437                     je 0xa1fba5
00a1fb6e baa4771801               mov edx, 0x11877a4
00a1fb73 8d8d1cffffff             lea ecx, [ebp - 0xe4]
00a1fb79 ff158c124000             call dword ptr [0x40128c]
00a1fb7f c7854cffffffffffffff     mov dword ptr [ebp - 0xb4], 0xffffffff
00a1fb89 81fbe8030000             cmp ebx, 0x3e8
00a1fb8f 0f8e63ffffff             jle 0xa1faf8
00a1fb95 68ff7f0000               push 0x7fff
00a1fb9a ff1588104000             call dword ptr [0x401088]
00a1fba0 e953ffffff               jmp 0xa1faf8
00a1fba5 6683bd4cffffff00         cmp word ptr [ebp - 0xb4], 0
00a1fbad 0f85dd000000             jne 0xa1fc90
00a1fbb3 33db                     xor ebx, ebx
00a1fbb5 43                       inc ebx
00a1fbb6 895d80                   mov dword ptr [ebp - 0x80], ebx
00a1fbb9 db4580                   fild dword ptr [ebp - 0x80]
00a1fbbc dc0db8194000             fmul qword ptr [0x4019b8]
00a1fbc2 dd9d68feffff             fstp qword ptr [ebp - 0x198]
00a1fbc8 c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1fbd2 8d45c4                   lea eax, [ebp - 0x3c]
00a1fbd5 50                       push eax
00a1fbd6 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1fbdc 51                       push ecx
00a1fbdd 8d95e0feffff             lea edx, [ebp - 0x120]
00a1fbe3 52                       push edx
00a1fbe4 ff1504104000             call dword ptr [0x401004]
00a1fbea 8bd0                     mov edx, eax
00a1fbec 8d8d3cffffff             lea ecx, [ebp - 0xc4]
00a1fbf2 ffd6                     call esi
00a1fbf4 c78568feffff00000000     mov dword ptr [ebp - 0x198], 0
00a1fbfe c78560feffff02800000     mov dword ptr [ebp - 0x1a0], 0x8002
00a1fc08 8d853cffffff             lea eax, [ebp - 0xc4]
00a1fc0e 50                       push eax
00a1fc0f 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1fc15 51                       push ecx
00a1fc16 ff1550114000             call dword ptr [0x401150]
00a1fc1c 6685c0                   test ax, ax
00a1fc1f 740b                     je 0xa1fc2c
00a1fc21 68ff7f0000               push 0x7fff
00a1fc26 ff1588104000             call dword ptr [0x401088]
00a1fc2c 8b17                     mov edx, dword ptr [edi]
00a1fc2e 68a4771801               push 0x11877a4
00a1fc33 8d853cffffff             lea eax, [ebp - 0xc4]
00a1fc39 50                       push eax
00a1fc3a 8d8d2cffffff             lea ecx, [ebp - 0xd4]
00a1fc40 51                       push ecx
00a1fc41 8b450c                   mov eax, dword ptr [ebp + 0xc]
00a1fc44 50                       push eax
00a1fc45 57                       push edi
00a1fc46 ff92c80a0000             call dword ptr [edx + 0xac8]
00a1fc4c 68a4771801               push 0x11877a4
00a1fc51 8d8d1cffffff             lea ecx, [ebp - 0xe4]
00a1fc57 51                       push ecx
00a1fc58 ff150c114000             call dword ptr [0x40110c]
00a1fc5e 6685c0                   test ax, ax
00a1fc61 742d                     je 0xa1fc90
00a1fc63 baa4771801               mov edx, 0x11877a4
00a1fc68 8d8d1cffffff             lea ecx, [ebp - 0xe4]
00a1fc6e ff158c124000             call dword ptr [0x40128c]
00a1fc74 81fbe8030000             cmp ebx, 0x3e8
00a1fc7a 0f8e35ffffff             jle 0xa1fbb5
00a1fc80 68ff7f0000               push 0x7fff
00a1fc85 ff1588104000             call dword ptr [0x401088]
00a1fc8b e925ffffff               jmp 0xa1fbb5
00a1fc90 8d953cffffff             lea edx, [ebp - 0xc4]
00a1fc96 52                       push edx
00a1fc97 8d45c4                   lea eax, [ebp - 0x3c]
00a1fc9a 50                       push eax
00a1fc9b ff1550114000             call dword ptr [0x401150]
00a1fca1 6685c0                   test ax, ax
00a1fca4 7412                     je 0xa1fcb8
00a1fca6 8d953cffffff             lea edx, [ebp - 0xc4]
00a1fcac 8d8fd8040000             lea ecx, [edi + 0x4d8]
00a1fcb2 ff158c124000             call dword ptr [0x40128c]
00a1fcb8 8d8d3cffffff             lea ecx, [ebp - 0xc4]
00a1fcbe 51                       push ecx
00a1fcbf 8d55c4                   lea edx, [ebp - 0x3c]
00a1fcc2 52                       push edx
00a1fcc3 ff1500104000             call dword ptr [0x401000]
00a1fcc9 6685c0                   test ax, ax
00a1fccc 7443                     je 0xa1fd11
00a1fcce c78568feffff9a999999     mov dword ptr [ebp - 0x198], 0x9999999a
00a1fcd8 c7856cfeffff9999b93f     mov dword ptr [ebp - 0x194], 0x3fb99999
00a1fce2 c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1fcec 8d853cffffff             lea eax, [ebp - 0xc4]
00a1fcf2 50                       push eax
00a1fcf3 8d8d60feffff             lea ecx, [ebp - 0x1a0]
00a1fcf9 51                       push ecx
00a1fcfa 8d95e0feffff             lea edx, [ebp - 0x120]
00a1fd00 52                       push edx
00a1fd01 ff1504104000             call dword ptr [0x401004]
00a1fd07 8bd0                     mov edx, eax
00a1fd09 8d8fd8040000             lea ecx, [edi + 0x4d8]
00a1fd0f ffd6                     call esi
00a1fd11 8d853cffffff             lea eax, [ebp - 0xc4]
00a1fd17 50                       push eax
00a1fd18 8d4dc4                   lea ecx, [ebp - 0x3c]
00a1fd1b 51                       push ecx
00a1fd1c ff150c114000             call dword ptr [0x40110c]
00a1fd22 6685c0                   test ax, ax
00a1fd25 0f8489000000             je 0xa1fdb4
00a1fd2b c78568feffff9a999999     mov dword ptr [ebp - 0x198], 0x9999999a
00a1fd35 c7856cfeffff9999b93f     mov dword ptr [ebp - 0x194], 0x3fb99999
00a1fd3f c78560feffff05000000     mov dword ptr [ebp - 0x1a0], 5
00a1fd49 8d953cffffff             lea edx, [ebp - 0xc4]
00a1fd4f 52                       push edx
00a1fd50 8d8560feffff             lea eax, [ebp - 0x1a0]
00a1fd56 50                       push eax
00a1fd57 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1fd5d 51                       push ecx
00a1fd5e ff1570124000             call dword ptr [0x401270]
00a1fd64 8bd0                     mov edx, eax
00a1fd66 8d8fd8040000             lea ecx, [edi + 0x4d8]
00a1fd6c ffd6                     call esi
00a1fd6e 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1fd74 ff1524104000             call dword ptr [0x401024]
00a1fd7a ff15d4104000             call dword ptr [0x4010d4]
00a1fd80 9b                       wait 
00a1fd81 688dfea100               push 0xa1fe8d
00a1fd86 e99d000000               jmp 0xa1fe28
00a1fd8b c78568feffff00000000     mov dword ptr [ebp - 0x198], 0
00a1fd95 c78560feffff02000000     mov dword ptr [ebp - 0x1a0], 2
00a1fd9f 8d9560feffff             lea edx, [ebp - 0x1a0]
00a1fda5 8b4508                   mov eax, dword ptr [ebp + 8]
00a1fda8 8d88d8040000             lea ecx, [eax + 0x4d8]
00a1fdae ff1518104000             call dword ptr [0x401018]
00a1fdb4 ff15d4104000             call dword ptr [0x4010d4]
00a1fdba 9b                       wait 
00a1fdbb 688dfea100               push 0xa1fe8d
00a1fdc0 eb66                     jmp 0xa1fe28
00a1fdc2 8d8df8feffff             lea ecx, [ebp - 0x108]
00a1fdc8 ff15ec124000             call dword ptr [0x4012ec]
00a1fdce 8d8df0feffff             lea ecx, [ebp - 0x110]
00a1fdd4 51                       push ecx
00a1fdd5 8d95f4feffff             lea edx, [ebp - 0x10c]
00a1fddb 52                       push edx
00a1fddc 6a02                     push 2
00a1fdde ff1560104000             call dword ptr [0x401060]
00a1fde4 8d8570feffff             lea eax, [ebp - 0x190]
00a1fdea 50                       push eax
00a1fdeb 8d8d80feffff             lea ecx, [ebp - 0x180]
00a1fdf1 51                       push ecx
00a1fdf2 8d9590feffff             lea edx, [ebp - 0x170]
00a1fdf8 52                       push edx
00a1fdf9 8d85a0feffff             lea eax, [ebp - 0x160]
00a1fdff 50                       push eax
00a1fe00 8d8db0feffff             lea ecx, [ebp - 0x150]
00a1fe06 51                       push ecx
00a1fe07 8d95c0feffff             lea edx, [ebp - 0x140]
00a1fe0d 52                       push edx
00a1fe0e 8d85d0feffff             lea eax, [ebp - 0x130]
00a1fe14 50                       push eax
00a1fe15 8d8de0feffff             lea ecx, [ebp - 0x120]
00a1fe1b 51                       push ecx
00a1fe1c 6a08                     push 8
00a1fe1e ff1548104000             call dword ptr [0x401048]
00a1fe24 83c430                   add esp, 0x30
00a1fe27 c3                       ret 
00a1fe28 8d4dd4                   lea ecx, [ebp - 0x2c]
00a1fe2b 8b3524104000             mov esi, dword ptr [0x401024]
00a1fe31 ffd6                     call esi
00a1fe33 8d4dc4                   lea ecx, [ebp - 0x3c]
00a1fe36 ffd6                     call esi
00a1fe38 8d4db4                   lea ecx, [ebp - 0x4c]
00a1fe3b ffd6                     call esi
00a1fe3d 8d4da4                   lea ecx, [ebp - 0x5c]
00a1fe40 ffd6                     call esi
00a1fe42 8d4d94                   lea ecx, [ebp - 0x6c]
00a1fe45 ffd6                     call esi
00a1fe47 8d4d84                   lea ecx, [ebp - 0x7c]
00a1fe4a ffd6                     call esi
00a1fe4c 8d8d70ffffff             lea ecx, [ebp - 0x90]
00a1fe52 ffd6                     call esi
00a1fe54 8d8d60ffffff             lea ecx, [ebp - 0xa0]
00a1fe5a ffd6                     call esi
00a1fe5c 8d8d50ffffff             lea ecx, [ebp - 0xb0]
00a1fe62 ffd6                     call esi
00a1fe64 8d8d3cffffff             lea ecx, [ebp - 0xc4]
00a1fe6a ffd6                     call esi
00a1fe6c 8d8d2cffffff             lea ecx, [ebp - 0xd4]
00a1fe72 ffd6                     call esi
00a1fe74 8d8d1cffffff             lea ecx, [ebp - 0xe4]
00a1fe7a ffd6                     call esi
00a1fe7c 8d8d0cffffff             lea ecx, [ebp - 0xf4]
00a1fe82 ffd6                     call esi
00a1fe84 8d8dfcfeffff             lea ecx, [ebp - 0x104]
00a1fe8a ffd6                     call esi
00a1fe8c c3                       ret 
00a1fe8d 33c0                     xor eax, eax
00a1fe8f 8b4de4                   mov ecx, dword ptr [ebp - 0x1c]
00a1fe92 64890d00000000           mov dword ptr fs:[0], ecx
00a1fe99 5f                       pop edi
00a1fe9a 5e                       pop esi
00a1fe9b 5b                       pop ebx
00a1fe9c 8be5                     mov esp, ebp
00a1fe9e 5d                       pop ebp
00a1fe9f c20800                   ret 8
00a1fea2 90                       nop 
00a1fea3 90                       nop 
00a1fea4 90                       nop 
00a1fea5 90                       nop 
00a1fea6 90                       nop 
00a1fea7 90                       nop 
00a1fea8 90                       nop 
00a1fea9 90                       nop 
00a1feaa 90                       nop 
00a1feab 90                       nop 
00a1feac 90                       nop 
00a1fead 90                       nop 
00a1feae 90                       nop 
00a1feaf 90                       nop 
