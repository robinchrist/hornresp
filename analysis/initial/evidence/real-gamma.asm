0112af00: 55                       push ebp
0112af01: 8bec                     mov ebp, esp
0112af03: 83ec0c                   sub esp, 0xc
0112af06: 6886714100               push 0x417186
0112af0b: 64a100000000             mov eax, dword ptr fs:[0]
0112af11: 50                       push eax
0112af12: 64892500000000           mov dword ptr fs:[0], esp
0112af19: 81ec44010000             sub esp, 0x144
0112af1f: 53                       push ebx
0112af20: 56                       push esi
0112af21: 57                       push edi
0112af22: 8965f4                   mov dword ptr [ebp - 0xc], esp
0112af25: c745f8506e4100           mov dword ptr [ebp - 8], 0x416e50
0112af2c: 6a0c                     push 0xc
0112af2e: 8d8560ffffff             lea eax, [ebp - 0xa0]
0112af34: 33db                     xor ebx, ebx
0112af36: 68fc974900               push 0x4997fc
0112af3b: 50                       push eax
0112af3c: 895ddc                   mov dword ptr [ebp - 0x24], ebx
0112af3f: 895dcc                   mov dword ptr [ebp - 0x34], ebx
0112af42: 895dbc                   mov dword ptr [ebp - 0x44], ebx
0112af45: 895dac                   mov dword ptr [ebp - 0x54], ebx
0112af48: 895d9c                   mov dword ptr [ebp - 0x64], ebx
0112af4b: 895d8c                   mov dword ptr [ebp - 0x74], ebx
0112af4e: 899d7cffffff             mov dword ptr [ebp - 0x84], ebx
0112af54: 899d4cffffff             mov dword ptr [ebp - 0xb4], ebx
0112af5a: 899d3cffffff             mov dword ptr [ebp - 0xc4], ebx
0112af60: 899d2cffffff             mov dword ptr [ebp - 0xd4], ebx
0112af66: 899d1cffffff             mov dword ptr [ebp - 0xe4], ebx
0112af6c: 899d0cffffff             mov dword ptr [ebp - 0xf4], ebx
0112af72: 899dfcfeffff             mov dword ptr [ebp - 0x104], ebx
0112af78: 899decfeffff             mov dword ptr [ebp - 0x114], ebx
0112af7e: 899ddcfeffff             mov dword ptr [ebp - 0x124], ebx
0112af84: 899dccfeffff             mov dword ptr [ebp - 0x134], ebx
0112af8a: 899dc8feffff             mov dword ptr [ebp - 0x138], ebx
0112af90: ff154c114000             call dword ptr [0x40114c]
0112af96: 8b8d6cffffff             mov ecx, dword ptr [ebp - 0x94]
0112af9c: 8b3518104000             mov esi, dword ptr [0x401018]
0112afa2: 8d950cffffff             lea edx, [ebp - 0xf4]
0112afa8: 83c110                   add ecx, 0x10
0112afab: c78514ffffff01000000     mov dword ptr [ebp - 0xec], 1
0112afb5: c7850cffffff02000000     mov dword ptr [ebp - 0xf4], 2
0112afbf: ffd6                     call esi
0112afc1: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112afc7: bf05000000               mov edi, 5
0112afcc: 8d950cffffff             lea edx, [ebp - 0xf4]
0112afd2: c78514ffffff1ab66ffc     mov dword ptr [ebp - 0xec], 0xfc6fb61a
0112afdc: 8d4820                   lea ecx, [eax + 0x20]
0112afdf: c78518ffffff8c78e23f     mov dword ptr [ebp - 0xe8], 0x3fe2788c
0112afe9: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112afef: ffd6                     call esi
0112aff1: 8b8d6cffffff             mov ecx, dword ptr [ebp - 0x94]
0112aff7: 8d950cffffff             lea edx, [ebp - 0xf4]
0112affd: 83c130                   add ecx, 0x30
0112b000: c78514ffffff2ffa6a02     mov dword ptr [ebp - 0xec], 0x26afa2f
0112b00a: c78518fffffff4fce4bf     mov dword ptr [ebp - 0xe8], 0xbfe4fcf4
0112b014: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b01a: ffd6                     call esi
0112b01c: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112b022: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b028: c78514ffffff4370a28f     mov dword ptr [ebp - 0xec], 0x8fa27043
0112b032: c78518ffffff5e81a5bf     mov dword ptr [ebp - 0xe8], 0xbfa5815e
0112b03c: 8d4840                   lea ecx, [eax + 0x40]
0112b03f: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b045: ffd6                     call esi
0112b047: 8b8d6cffffff             mov ecx, dword ptr [ebp - 0x94]
0112b04d: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b053: 83c150                   add ecx, 0x50
0112b056: c78514ffffffd13fb420     mov dword ptr [ebp - 0xec], 0x20b43fd1
0112b060: c78518ffffff2351c53f     mov dword ptr [ebp - 0xe8], 0x3fc55123
0112b06a: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b070: ffd6                     call esi
0112b072: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112b078: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b07e: c78514ffffff8d40c303     mov dword ptr [ebp - 0xec], 0x3c3408d
0112b088: c78518fffffff19aa5bf     mov dword ptr [ebp - 0xe8], 0xbfa59af1
0112b092: 8d4860                   lea ecx, [eax + 0x60]
0112b095: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b09b: ffd6                     call esi
0112b09d: 8b8d6cffffff             mov ecx, dword ptr [ebp - 0x94]
0112b0a3: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b0a9: 83c170                   add ecx, 0x70
0112b0ac: c78514ffffff313e4828     mov dword ptr [ebp - 0xec], 0x28483e31
0112b0b6: c78518ffffffafb483bf     mov dword ptr [ebp - 0xe8], 0xbf83b4af
0112b0c0: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b0c6: ffd6                     call esi
0112b0c8: c78514ffffff3f607f52     mov dword ptr [ebp - 0xec], 0x527f603f
0112b0d2: c78518ffffff9c917d3f     mov dword ptr [ebp - 0xe8], 0x3f7d919c
0112b0dc: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b0e2: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112b0e8: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b0ee: 8d8880000000             lea ecx, [eax + 0x80]
0112b0f4: ffd6                     call esi
0112b0f6: 8b8d6cffffff             mov ecx, dword ptr [ebp - 0x94]
0112b0fc: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b102: 81c190000000             add ecx, 0x90
0112b108: c78514ffffff49a3e32c     mov dword ptr [ebp - 0xec], 0x2ce3a349
0112b112: c78518ffffff111753bf     mov dword ptr [ebp - 0xe8], 0xbf531711
0112b11c: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b122: ffd6                     call esi
0112b124: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112b12a: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b130: c78514ffffffe44ef1e6     mov dword ptr [ebp - 0xec], 0xe6f14ee4
0112b13a: c78518ffffff4f362cbf     mov dword ptr [ebp - 0xe8], 0xbf2c364f
0112b144: 8d88a0000000             lea ecx, [eax + 0xa0]
0112b14a: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b150: ffd6                     call esi
0112b152: 8b8d6cffffff             mov ecx, dword ptr [ebp - 0x94]
0112b158: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b15e: 81c1b0000000             add ecx, 0xb0
0112b164: c78514ffffffe605da8c     mov dword ptr [ebp - 0xec], 0x8cda05e6
0112b16e: c78518ffffffa7c8203f     mov dword ptr [ebp - 0xe8], 0x3f20c8a7
0112b178: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b17e: ffd6                     call esi
0112b180: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112b186: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b18c: c78514ffffff038547af     mov dword ptr [ebp - 0xec], 0xaf478503
0112b196: c78518ffffffe81cf5be     mov dword ptr [ebp - 0xe8], 0xbef51ce8
0112b1a0: 8d88c0000000             lea ecx, [eax + 0xc0]
0112b1a6: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b1ac: ffd6                     call esi
0112b1ae: 8b8d6cffffff             mov ecx, dword ptr [ebp - 0x94]
0112b1b4: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b1ba: 81c1d0000000             add ecx, 0xd0
0112b1c0: c78514ffffff993cc01f     mov dword ptr [ebp - 0xec], 0x1fc03c99
0112b1ca: c78518ffffffd4fab4be     mov dword ptr [ebp - 0xe8], 0xbeb4fad4
0112b1d4: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b1da: ffd6                     call esi
0112b1dc: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112b1e2: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b1e8: c78514ffffff8a5fbd9d     mov dword ptr [ebp - 0xec], 0x9dbd5f8a
0112b1f2: c78518ffffff5002b33e     mov dword ptr [ebp - 0xe8], 0x3eb30250
0112b1fc: 8d88e0000000             lea ecx, [eax + 0xe0]
0112b202: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b208: ffd6                     call esi
0112b20a: 8b8d6cffffff             mov ecx, dword ptr [ebp - 0x94]
0112b210: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b216: 81c1f0000000             add ecx, 0xf0
0112b21c: c78514ffffffd36c6d66     mov dword ptr [ebp - 0xec], 0x666d6cd3
0112b226: c78518ffffff86998bbe     mov dword ptr [ebp - 0xe8], 0xbe8b9986
0112b230: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b236: ffd6                     call esi
0112b238: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112b23e: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b244: c78514ffffff9f7e9bb2     mov dword ptr [ebp - 0xec], 0xb29b7e9f
0112b24e: c78518ffffffb7443a3e     mov dword ptr [ebp - 0xe8], 0x3e3a44b7
0112b258: 8d8800010000             lea ecx, [eax + 0x100]
0112b25e: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b264: ffd6                     call esi
0112b266: 8b8d6cffffff             mov ecx, dword ptr [ebp - 0x94]
0112b26c: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b272: 81c110010000             add ecx, 0x110
0112b278: c78514ffffff9646cff1     mov dword ptr [ebp - 0xec], 0xf1cf4696
0112b282: c78518ffffffc37b353e     mov dword ptr [ebp - 0xe8], 0x3e357bc3
0112b28c: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b292: ffd6                     call esi
0112b294: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112b29a: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b2a0: c78514fffffffde44bf6     mov dword ptr [ebp - 0xec], 0xf64be4fd
0112b2aa: c78518ffffff4c4b14be     mov dword ptr [ebp - 0xe8], 0xbe144b4c
0112b2b4: 8d8820010000             lea ecx, [eax + 0x120]
0112b2ba: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b2c0: ffd6                     call esi
0112b2c2: 8b8d6cffffff             mov ecx, dword ptr [ebp - 0x94]
0112b2c8: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b2ce: 81c130010000             add ecx, 0x130
0112b2d4: c78514ffffffd807b7fa     mov dword ptr [ebp - 0xec], 0xfab707d8
0112b2de: c78518ffffff76aedc3d     mov dword ptr [ebp - 0xe8], 0x3ddcae76
0112b2e8: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b2ee: ffd6                     call esi
0112b2f0: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112b2f6: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b2fc: c78514ffffffdb45cfa0     mov dword ptr [ebp - 0xec], 0xa0cf45db
0112b306: c78518ffffff0b1da13d     mov dword ptr [ebp - 0xe8], 0x3da11d0b
0112b310: 8d8840010000             lea ecx, [eax + 0x140]
0112b316: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b31c: ffd6                     call esi
0112b31e: 8b8d6cffffff             mov ecx, dword ptr [ebp - 0x94]
0112b324: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b32a: 81c150010000             add ecx, 0x150
0112b330: c78514ffffff727df70d     mov dword ptr [ebp - 0xec], 0xdf77d72
0112b33a: c78518ffffff3a4290bd     mov dword ptr [ebp - 0xe8], 0xbd90423a
0112b344: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b34a: ffd6                     call esi
0112b34c: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112b352: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b358: c78514ffffffc06e48ef     mov dword ptr [ebp - 0xec], 0xef486ec0
0112b362: c78518ffffffabf1613d     mov dword ptr [ebp - 0xe8], 0x3d61f1ab
0112b36c: 8d8860010000             lea ecx, [eax + 0x160]
0112b372: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b378: ffd6                     call esi
0112b37a: 8b8d6cffffff             mov ecx, dword ptr [ebp - 0x94]
0112b380: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b386: 81c170010000             add ecx, 0x170
0112b38c: c78514ffffffd53e30b6     mov dword ptr [ebp - 0xec], 0xb6303ed5
0112b396: c78518ffffff8b3117bd     mov dword ptr [ebp - 0xe8], 0xbd17318b
0112b3a0: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b3a6: ffd6                     call esi
0112b3a8: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112b3ae: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b3b4: c78514ffffff37b41eb0     mov dword ptr [ebp - 0xec], 0xb01eb437
0112b3be: c78518ffffffc651f8bc     mov dword ptr [ebp - 0xe8], 0xbcf851c6
0112b3c8: 8d8880010000             lea ecx, [eax + 0x180]
0112b3ce: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b3d4: ffd6                     call esi
0112b3d6: 8b8d6cffffff             mov ecx, dword ptr [ebp - 0x94]
0112b3dc: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b3e2: 81c190010000             add ecx, 0x190
0112b3e8: c78514ffffff8578dd44     mov dword ptr [ebp - 0xec], 0x44dd7885
0112b3f2: c78518ffffff5c38d93c     mov dword ptr [ebp - 0xe8], 0x3cd9385c
0112b3fc: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b402: ffd6                     call esi
0112b404: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112b40a: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b410: c78514ffffffbc89d897     mov dword ptr [ebp - 0xec], 0x97d889bc
0112b41a: c78518ffffffb2d29c3c     mov dword ptr [ebp - 0xe8], 0x3c9cd2b2
0112b424: 8d88a0010000             lea ecx, [eax + 0x1a0]
0112b42a: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b430: ffd6                     call esi
0112b432: 8b550c                   mov edx, dword ptr [ebp + 0xc]
0112b435: 8d8dfcfeffff             lea ecx, [ebp - 0x104]
0112b43b: ff1520104000             call dword ptr [0x401020]
0112b441: 8b550c                   mov edx, dword ptr [ebp + 0xc]
0112b444: 50                       push eax
0112b445: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
0112b44b: ff1520104000             call dword ptr [0x401020]
0112b451: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
0112b457: 50                       push eax
0112b458: 51                       push ecx
0112b459: ff1520124000             call dword ptr [0x401220]
0112b45f: 50                       push eax
0112b460: ff1550114000             call dword ptr [0x401150]
0112b466: 6685c0                   test ax, ax
0112b469: 0f8414010000             je 0x112b583
0112b46f: 8b550c                   mov edx, dword ptr [ebp + 0xc]
0112b472: 8d8dfcfeffff             lea ecx, [ebp - 0x104]
0112b478: 899d14ffffff             mov dword ptr [ebp - 0xec], ebx
0112b47e: c7850cffffff02800000     mov dword ptr [ebp - 0xf4], 0x8002
0112b488: ff1520104000             call dword ptr [0x401020]
0112b48e: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b494: 50                       push eax
0112b495: 52                       push edx
0112b496: ff1500104000             call dword ptr [0x401000]
0112b49c: 6685c0                   test ax, ax
0112b49f: 0f84b5000000             je 0x112b55a
0112b4a5: bb01000000               mov ebx, 1
0112b4aa: bf02000000               mov edi, 2
0112b4af: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b4b5: 8d4d8c                   lea ecx, [ebp - 0x74]
0112b4b8: 899d14ffffff             mov dword ptr [ebp - 0xec], ebx
0112b4be: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b4c4: ffd6                     call esi
0112b4c6: 8b550c                   mov edx, dword ptr [ebp + 0xc]
0112b4c9: 8d8dfcfeffff             lea ecx, [ebp - 0x104]
0112b4cf: 899d14ffffff             mov dword ptr [ebp - 0xec], ebx
0112b4d5: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b4db: ff1520104000             call dword ptr [0x401020]
0112b4e1: 50                       push eax
0112b4e2: 8d850cffffff             lea eax, [ebp - 0xf4]
0112b4e8: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
0112b4ee: 50                       push eax
0112b4ef: 51                       push ecx
0112b4f0: ff1504104000             call dword ptr [0x401004]
0112b4f6: 8d953cffffff             lea edx, [ebp - 0xc4]
0112b4fc: 50                       push eax
0112b4fd: 52                       push edx
0112b4fe: ff1520124000             call dword ptr [0x401220]
0112b504: 8bd0                     mov edx, eax
0112b506: 8d4dac                   lea ecx, [ebp - 0x54]
0112b509: ffd6                     call esi
0112b50b: 8d45ac                   lea eax, [ebp - 0x54]
0112b50e: 50                       push eax
0112b50f: ff1560124000             call dword ptr [0x401260]
0112b515: 8985c0feffff             mov dword ptr [ebp - 0x140], eax
0112b51b: 3bbdc0feffff             cmp edi, dword ptr [ebp - 0x140]
0112b521: 0f8fc8030000             jg 0x112b8ef
0112b527: 8d4d8c                   lea ecx, [ebp - 0x74]
0112b52a: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b530: 51                       push ecx
0112b531: 8d854cffffff             lea eax, [ebp - 0xb4]
0112b537: 52                       push edx
0112b538: 50                       push eax
0112b539: 89bd14ffffff             mov dword ptr [ebp - 0xec], edi
0112b53f: c7850cffffff03000000     mov dword ptr [ebp - 0xf4], 3
0112b549: ff15a0114000             call dword ptr [0x4011a0]
0112b54f: 8bd0                     mov edx, eax
0112b551: 8d4d8c                   lea ecx, [ebp - 0x74]
0112b554: ffd6                     call esi
0112b556: 03fb                     add edi, ebx
0112b558: ebc1                     jmp 0x112b51b
0112b55a: 6800c07240               push 0x4072c000
0112b55f: 53                       push ebx
0112b560: 6800002440               push 0x40240000
0112b565: 53                       push ebx
0112b566: ff1548124000             call dword ptr [0x401248]
0112b56c: dd9d14ffffff             fstp qword ptr [ebp - 0xec]
0112b572: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112b578: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b57e: e967030000               jmp 0x112b8ea
0112b583: 8b550c                   mov edx, dword ptr [ebp + 0xc]
0112b586: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
0112b58c: c78504ffffff01000000     mov dword ptr [ebp - 0xfc], 1
0112b596: c785fcfeffff02800000     mov dword ptr [ebp - 0x104], 0x8002
0112b5a0: ff1520104000             call dword ptr [0x401020]
0112b5a6: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
0112b5ac: 50                       push eax
0112b5ad: 51                       push ecx
0112b5ae: ff153c114000             call dword ptr [0x40113c]
0112b5b4: 8d95fcfeffff             lea edx, [ebp - 0x104]
0112b5ba: 50                       push eax
0112b5bb: 52                       push edx
0112b5bc: ff1500104000             call dword ptr [0x401000]
0112b5c2: 8b550c                   mov edx, dword ptr [ebp + 0xc]
0112b5c5: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
0112b5cb: 6685c0                   test ax, ax
0112b5ce: 0f84eb000000             je 0x112b6bf
0112b5d4: ff1520104000             call dword ptr [0x401020]
0112b5da: 50                       push eax
0112b5db: 8d854cffffff             lea eax, [ebp - 0xb4]
0112b5e1: 50                       push eax
0112b5e2: ff153c114000             call dword ptr [0x40113c]
0112b5e8: 8bd0                     mov edx, eax
0112b5ea: 8d4ddc                   lea ecx, [ebp - 0x24]
0112b5ed: ffd6                     call esi
0112b5ef: 8d4ddc                   lea ecx, [ebp - 0x24]
0112b5f2: 8d954cffffff             lea edx, [ebp - 0xb4]
0112b5f8: 51                       push ecx
0112b5f9: 52                       push edx
0112b5fa: ff1520124000             call dword ptr [0x401220]
0112b600: 8bd0                     mov edx, eax
0112b602: 8d4dcc                   lea ecx, [ebp - 0x34]
0112b605: ffd6                     call esi
0112b607: 8d950cffffff             lea edx, [ebp - 0xf4]
0112b60d: 8d4d9c                   lea ecx, [ebp - 0x64]
0112b610: c78514ffffff01000000     mov dword ptr [ebp - 0xec], 1
0112b61a: c7850cffffff02000000     mov dword ptr [ebp - 0xf4], 2
0112b624: ffd6                     call esi
0112b626: 8d45cc                   lea eax, [ebp - 0x34]
0112b629: 50                       push eax
0112b62a: ff1560124000             call dword ptr [0x401260]
0112b630: 8985b8feffff             mov dword ptr [ebp - 0x148], eax
0112b636: b801000000               mov eax, 1
0112b63b: 898578ffffff             mov dword ptr [ebp - 0x88], eax
0112b641: 3b85b8feffff             cmp eax, dword ptr [ebp - 0x148]
0112b647: 7f58                     jg 0x112b6a1
0112b649: 8d4d9c                   lea ecx, [ebp - 0x64]
0112b64c: 898514ffffff             mov dword ptr [ebp - 0xec], eax
0112b652: 8d55dc                   lea edx, [ebp - 0x24]
0112b655: 51                       push ecx
0112b656: 8d850cffffff             lea eax, [ebp - 0xf4]
0112b65c: 52                       push edx
0112b65d: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
0112b663: 50                       push eax
0112b664: 51                       push ecx
0112b665: c7850cffffff03000000     mov dword ptr [ebp - 0xf4], 3
0112b66f: ff1504104000             call dword ptr [0x401004]
0112b675: 8d953cffffff             lea edx, [ebp - 0xc4]
0112b67b: 50                       push eax
0112b67c: 52                       push edx
0112b67d: ff15a0114000             call dword ptr [0x4011a0]
0112b683: 8bd0                     mov edx, eax
0112b685: 8d4d9c                   lea ecx, [ebp - 0x64]
0112b688: ffd6                     call esi
0112b68a: 8b8d78ffffff             mov ecx, dword ptr [ebp - 0x88]
0112b690: b801000000               mov eax, 1
0112b695: 03c8                     add ecx, eax
0112b697: 898d78ffffff             mov dword ptr [ebp - 0x88], ecx
0112b69d: 8bc1                     mov eax, ecx
0112b69f: eba0                     jmp 0x112b641
0112b6a1: 8d45dc                   lea eax, [ebp - 0x24]
0112b6a4: 8d4dcc                   lea ecx, [ebp - 0x34]
0112b6a7: 50                       push eax
0112b6a8: 8d954cffffff             lea edx, [ebp - 0xb4]
0112b6ae: 51                       push ecx
0112b6af: 52                       push edx
0112b6b0: ff1504104000             call dword ptr [0x401004]
0112b6b6: 8bd0                     mov edx, eax
0112b6b8: 8d4ddc                   lea ecx, [ebp - 0x24]
0112b6bb: ffd6                     call esi
0112b6bd: eb11                     jmp 0x112b6d0
0112b6bf: ff1520104000             call dword ptr [0x401020]
0112b6c5: 8bd0                     mov edx, eax
0112b6c7: 8d4ddc                   lea ecx, [ebp - 0x24]
0112b6ca: ff158c124000             call dword ptr [0x40128c]
0112b6d0: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112b6d6: 8d8d7cffffff             lea ecx, [ebp - 0x84]
0112b6dc: 8d90a0010000             lea edx, [eax + 0x1a0]
0112b6e2: ff158c124000             call dword ptr [0x40128c]
0112b6e8: c78578ffffff19000000     mov dword ptr [ebp - 0x88], 0x19
0112b6f2: 8b8d78ffffff             mov ecx, dword ptr [ebp - 0x88]
0112b6f8: b801000000               mov eax, 1
0112b6fd: 3bc8                     cmp ecx, eax
0112b6ff: 7c55                     jl 0x112b756
0112b701: 8d8d7cffffff             lea ecx, [ebp - 0x84]
0112b707: 8d55dc                   lea edx, [ebp - 0x24]
0112b70a: 51                       push ecx
0112b70b: 8d854cffffff             lea eax, [ebp - 0xb4]
0112b711: 52                       push edx
0112b712: 50                       push eax
0112b713: ff15a0114000             call dword ptr [0x4011a0]
0112b719: 8b8d78ffffff             mov ecx, dword ptr [ebp - 0x88]
0112b71f: 50                       push eax
0112b720: 8b856cffffff             mov eax, dword ptr [ebp - 0x94]
0112b726: 8d953cffffff             lea edx, [ebp - 0xc4]
0112b72c: c1e104                   shl ecx, 4
0112b72f: 03c8                     add ecx, eax
0112b731: 51                       push ecx
0112b732: 52                       push edx
0112b733: ff1570124000             call dword ptr [0x401270]
0112b739: 8bd0                     mov edx, eax
0112b73b: 8d8d7cffffff             lea ecx, [ebp - 0x84]
0112b741: ffd6                     call esi
0112b743: 8b8d78ffffff             mov ecx, dword ptr [ebp - 0x88]
0112b749: 83c8ff                   or eax, 0xffffffff
0112b74c: 03c8                     add ecx, eax
0112b74e: 898d78ffffff             mov dword ptr [ebp - 0x88], ecx
0112b754: eb9c                     jmp 0x112b6f2
0112b756: 8d850cffffff             lea eax, [ebp - 0xf4]
0112b75c: 8d8d7cffffff             lea ecx, [ebp - 0x84]
0112b762: 50                       push eax
0112b763: 8d55dc                   lea edx, [ebp - 0x24]
0112b766: 51                       push ecx
0112b767: 8d854cffffff             lea eax, [ebp - 0xb4]
0112b76d: 52                       push edx
0112b76e: 50                       push eax
0112b76f: c78514ffffff01000000     mov dword ptr [ebp - 0xec], 1
0112b779: c7850cffffff02000000     mov dword ptr [ebp - 0xf4], 2
0112b783: ff15a0114000             call dword ptr [0x4011a0]
0112b789: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
0112b78f: 50                       push eax
0112b790: 51                       push ecx
0112b791: ff15c0114000             call dword ptr [0x4011c0]
0112b797: 8bd0                     mov edx, eax
0112b799: 8d4d8c                   lea ecx, [ebp - 0x74]
0112b79c: ffd6                     call esi
0112b79e: 8b550c                   mov edx, dword ptr [ebp + 0xc]
0112b7a1: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
0112b7a7: c78504ffffff01000000     mov dword ptr [ebp - 0xfc], 1
0112b7b1: c785fcfeffff02800000     mov dword ptr [ebp - 0x104], 0x8002
0112b7bb: ff1520104000             call dword ptr [0x401020]
0112b7c1: 8d954cffffff             lea edx, [ebp - 0xb4]
0112b7c7: 50                       push eax
0112b7c8: 52                       push edx
0112b7c9: ff153c114000             call dword ptr [0x40113c]
0112b7cf: 50                       push eax
0112b7d0: 8d85fcfeffff             lea eax, [ebp - 0x104]
0112b7d6: 50                       push eax
0112b7d7: ff1500104000             call dword ptr [0x401000]
0112b7dd: 6685c0                   test ax, ax
0112b7e0: 0f8409010000             je 0x112b8ef
0112b7e6: 8d4d8c                   lea ecx, [ebp - 0x74]
0112b7e9: 8d559c                   lea edx, [ebp - 0x64]
0112b7ec: 51                       push ecx
0112b7ed: 8d854cffffff             lea eax, [ebp - 0xb4]
0112b7f3: 52                       push edx
0112b7f4: 50                       push eax
0112b7f5: ff15a0114000             call dword ptr [0x4011a0]
0112b7fb: 8bd0                     mov edx, eax
0112b7fd: 8d4d8c                   lea ecx, [ebp - 0x74]
0112b800: ffd6                     call esi
0112b802: 899d14ffffff             mov dword ptr [ebp - 0xec], ebx
0112b808: 8b5d0c                   mov ebx, dword ptr [ebp + 0xc]
0112b80b: 8bd3                     mov edx, ebx
0112b80d: 8d8dfcfeffff             lea ecx, [ebp - 0x104]
0112b813: c7850cffffff02800000     mov dword ptr [ebp - 0xf4], 0x8002
0112b81d: ff1520104000             call dword ptr [0x401020]
0112b823: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
0112b829: 50                       push eax
0112b82a: 51                       push ecx
0112b82b: ff150c114000             call dword ptr [0x40110c]
0112b831: 6685c0                   test ax, ax
0112b834: 0f84b5000000             je 0x112b8ef
0112b83a: dd0560771801             fld qword ptr [0x1187760]
0112b840: 8b1560771801             mov edx, dword ptr [0x1187760]
0112b846: a164771801               mov eax, dword ptr [0x1187764]
0112b84b: 8d8dfcfeffff             lea ecx, [ebp - 0x104]
0112b851: 899504ffffff             mov dword ptr [ebp - 0xfc], edx
0112b857: d9e0                     fchs 
0112b859: 51                       push ecx
0112b85a: 8bd3                     mov edx, ebx
0112b85c: dd9dd4feffff             fstp qword ptr [ebp - 0x12c]
0112b862: 8d8decfeffff             lea ecx, [ebp - 0x114]
0112b868: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
0112b86e: 898508ffffff             mov dword ptr [ebp - 0xf8], eax
0112b874: 89bdfcfeffff             mov dword ptr [ebp - 0x104], edi
0112b87a: ff1520104000             call dword ptr [0x401020]
0112b880: 8b1da0114000             mov ebx, dword ptr [0x4011a0]
0112b886: 8d953cffffff             lea edx, [ebp - 0xc4]
0112b88c: 50                       push eax
0112b88d: 52                       push edx
0112b88e: ffd3                     call ebx
0112b890: 50                       push eax
0112b891: ff154c124000             call dword ptr [0x40124c]
0112b897: d9fe                     fsin 
0112b899: 8b550c                   mov edx, dword ptr [ebp + 0xc]
0112b89c: 8d85ccfeffff             lea eax, [ebp - 0x134]
0112b8a2: 50                       push eax
0112b8a3: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
0112b8a9: 89bddcfeffff             mov dword ptr [ebp - 0x124], edi
0112b8af: dd9de4feffff             fstp qword ptr [ebp - 0x11c]
0112b8b5: ff1520104000             call dword ptr [0x401020]
0112b8bb: 8d4d8c                   lea ecx, [ebp - 0x74]
0112b8be: 50                       push eax
0112b8bf: 8d954cffffff             lea edx, [ebp - 0xb4]
0112b8c5: 51                       push ecx
0112b8c6: 52                       push edx
0112b8c7: ffd3                     call ebx
0112b8c9: 50                       push eax
0112b8ca: 8d85dcfeffff             lea eax, [ebp - 0x124]
0112b8d0: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
0112b8d6: 50                       push eax
0112b8d7: 51                       push ecx
0112b8d8: ffd3                     call ebx
0112b8da: 8d951cffffff             lea edx, [ebp - 0xe4]
0112b8e0: 50                       push eax
0112b8e1: 52                       push edx
0112b8e2: ff15c0114000             call dword ptr [0x4011c0]
0112b8e8: 8bd0                     mov edx, eax
0112b8ea: 8d4d8c                   lea ecx, [ebp - 0x74]
0112b8ed: ffd6                     call esi
0112b8ef: 8d558c                   lea edx, [ebp - 0x74]
0112b8f2: 8d4dbc                   lea ecx, [ebp - 0x44]
0112b8f5: ff158c124000             call dword ptr [0x40128c]
0112b8fb: 9b                       wait 
0112b8fc: 687db91201               push 0x112b97d
0112b901: eb37                     jmp 0x112b93a
0112b903: f645fc04                 test byte ptr [ebp - 4], 4
0112b907: 7409                     je 0x112b912
0112b909: 8d4dbc                   lea ecx, [ebp - 0x44]
0112b90c: ff1524104000             call dword ptr [0x401024]
0112b912: 8d851cffffff             lea eax, [ebp - 0xe4]
0112b918: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
0112b91e: 50                       push eax
0112b91f: 8d953cffffff             lea edx, [ebp - 0xc4]
0112b925: 51                       push ecx
0112b926: 8d854cffffff             lea eax, [ebp - 0xb4]
0112b92c: 52                       push edx
0112b92d: 50                       push eax
0112b92e: 6a04                     push 4
0112b930: ff1548104000             call dword ptr [0x401048]
0112b936: 83c414                   add esp, 0x14
0112b939: c3                       ret 
0112b93a: 8b3524104000             mov esi, dword ptr [0x401024]
0112b940: 8d4ddc                   lea ecx, [ebp - 0x24]
0112b943: ffd6                     call esi
0112b945: 8d4dcc                   lea ecx, [ebp - 0x34]
0112b948: ffd6                     call esi
0112b94a: 8d4dac                   lea ecx, [ebp - 0x54]
0112b94d: ffd6                     call esi
0112b94f: 8d4d9c                   lea ecx, [ebp - 0x64]
0112b952: ffd6                     call esi
0112b954: 8d4d8c                   lea ecx, [ebp - 0x74]
0112b957: ffd6                     call esi
0112b959: 8d8d7cffffff             lea ecx, [ebp - 0x84]
0112b95f: ffd6                     call esi
0112b961: 8d95c8feffff             lea edx, [ebp - 0x138]
0112b967: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
0112b96d: 52                       push edx
0112b96e: 6a00                     push 0
0112b970: 898dc8feffff             mov dword ptr [ebp - 0x138], ecx
0112b976: ff15bc104000             call dword ptr [0x4010bc]
0112b97c: c3                       ret 
0112b97d: 8b4508                   mov eax, dword ptr [ebp + 8]
0112b980: 8b55bc                   mov edx, dword ptr [ebp - 0x44]
0112b983: 8bc8                     mov ecx, eax
0112b985: 5f                       pop edi
0112b986: 5e                       pop esi
0112b987: 5b                       pop ebx
0112b988: 8911                     mov dword ptr [ecx], edx
0112b98a: 8b55c0                   mov edx, dword ptr [ebp - 0x40]
0112b98d: 895104                   mov dword ptr [ecx + 4], edx
0112b990: 8b55c4                   mov edx, dword ptr [ebp - 0x3c]
0112b993: 895108                   mov dword ptr [ecx + 8], edx
0112b996: 8b55c8                   mov edx, dword ptr [ebp - 0x38]
0112b999: 89510c                   mov dword ptr [ecx + 0xc], edx
0112b99c: 8b4dec                   mov ecx, dword ptr [ebp - 0x14]
0112b99f: 64890d00000000           mov dword ptr fs:[0], ecx
0112b9a6: 8be5                     mov esp, ebp
0112b9a8: 5d                       pop ebp
0112b9a9: c20800                   ret 8
