
Range 0x10b25e0..0x10b26ab
010b25e0: 55                       push ebp
010b25e1: 8bec                     mov ebp, esp
010b25e3: 83ec08                   sub esp, 8
010b25e6: 6886714100               push 0x417186
010b25eb: 64a100000000             mov eax, dword ptr fs:[0]
010b25f1: 50                       push eax
010b25f2: 64892500000000           mov dword ptr fs:[0], esp
010b25f9: 83ec3c                   sub esp, 0x3c
010b25fc: 53                       push ebx
010b25fd: 56                       push esi
010b25fe: 57                       push edi
010b25ff: 8965f8                   mov dword ptr [ebp - 8], esp
010b2602: c745fc805b4100           mov dword ptr [ebp - 4], 0x415b80
010b2609: d9ed                     fldln2 
010b260b: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010b260e: 33c0                     xor eax, eax
010b2610: 8d4dd0                   lea ecx, [ebp - 0x30]
010b2613: 8945e0                   mov dword ptr [ebp - 0x20], eax
010b2616: dd05b0134000             fld qword ptr [0x4013b0]
010b261c: 8945d0                   mov dword ptr [ebp - 0x30], eax
010b261f: 8945c0                   mov dword ptr [ebp - 0x40], eax
010b2622: d9f1                     fyl2x 
010b2624: dd5db8                   fstp qword ptr [ebp - 0x48]
010b2627: ff1520104000             call dword ptr [0x401020]
010b262d: 50                       push eax
010b262e: ff154c124000             call dword ptr [0x40124c]
010b2634: d9ed                     fldln2 
010b2636: 8d55c0                   lea edx, [ebp - 0x40]
010b2639: 8d4de0                   lea ecx, [ebp - 0x20]
010b263c: c745c005000000           mov dword ptr [ebp - 0x40], 5
010b2643: d9c9                     fxch st(1)
010b2645: d9f1                     fyl2x 
010b2647: 833d0070180100           cmp dword ptr [0x1187000], 0
010b264e: 7505                     jne 0x10b2655
010b2650: dc75b8                   fdiv qword ptr [ebp - 0x48]
010b2653: eb0b                     jmp 0x10b2660
010b2655: ff75bc                   push dword ptr [ebp - 0x44]
010b2658: ff75b8                   push dword ptr [ebp - 0x48]
010b265b: e8444b36ff               call 0x4171a4
010b2660: dd5dc8                   fstp qword ptr [ebp - 0x38]
010b2663: ff1518104000             call dword ptr [0x401018]
010b2669: 9b                       wait 
010b266a: 687c260b01               push 0x10b267c
010b266f: eb0a                     jmp 0x10b267b
010b2671: 8d4de0                   lea ecx, [ebp - 0x20]
010b2674: ff1524104000             call dword ptr [0x401024]
010b267a: c3                       ret 
010b267b: c3                       ret 
010b267c: 8b4508                   mov eax, dword ptr [ebp + 8]
010b267f: 8b55e0                   mov edx, dword ptr [ebp - 0x20]
010b2682: 8bc8                     mov ecx, eax
010b2684: 5f                       pop edi
010b2685: 5e                       pop esi
010b2686: 5b                       pop ebx
010b2687: 8911                     mov dword ptr [ecx], edx
010b2689: 8b55e4                   mov edx, dword ptr [ebp - 0x1c]
010b268c: 895104                   mov dword ptr [ecx + 4], edx
010b268f: 8b55e8                   mov edx, dword ptr [ebp - 0x18]
010b2692: 895108                   mov dword ptr [ecx + 8], edx
010b2695: 8b55ec                   mov edx, dword ptr [ebp - 0x14]
010b2698: 89510c                   mov dword ptr [ecx + 0xc], edx
010b269b: 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
010b269e: 64890d00000000           mov dword ptr fs:[0], ecx
010b26a5: 8be5                     mov esp, ebp
010b26a7: 5d                       pop ebp
010b26a8: c20800                   ret 8

Range 0x112b9b0..0x112c73b
0112b9b0: 55                       push ebp
0112b9b1: 8bec                     mov ebp, esp
0112b9b3: 83ec0c                   sub esp, 0xc
0112b9b6: 6886714100               push 0x417186
0112b9bb: 64a100000000             mov eax, dword ptr fs:[0]
0112b9c1: 50                       push eax
0112b9c2: 64892500000000           mov dword ptr fs:[0], esp
0112b9c9: 81ec5c010000             sub esp, 0x15c
0112b9cf: 53                       push ebx
0112b9d0: 56                       push esi
0112b9d1: 57                       push edi
0112b9d2: 8965f4                   mov dword ptr [ebp - 0xc], esp
0112b9d5: c745f8606e4100           mov dword ptr [ebp - 8], 0x416e60
0112b9dc: 8b550c                   mov edx, dword ptr [ebp + 0xc]
0112b9df: 8b3520104000             mov esi, dword ptr [0x401020]
0112b9e5: 33ff                     xor edi, edi
0112b9e7: 8d8ddcfeffff             lea ecx, [ebp - 0x124]
0112b9ed: 897ddc                   mov dword ptr [ebp - 0x24], edi
0112b9f0: 897dcc                   mov dword ptr [ebp - 0x34], edi
0112b9f3: 897dbc                   mov dword ptr [ebp - 0x44], edi
0112b9f6: 897dac                   mov dword ptr [ebp - 0x54], edi
0112b9f9: 897d9c                   mov dword ptr [ebp - 0x64], edi
0112b9fc: 897d8c                   mov dword ptr [ebp - 0x74], edi
0112b9ff: 89bd7cffffff             mov dword ptr [ebp - 0x84], edi
0112ba05: 89bd6cffffff             mov dword ptr [ebp - 0x94], edi
0112ba0b: 89bd5cffffff             mov dword ptr [ebp - 0xa4], edi
0112ba11: 89bd4cffffff             mov dword ptr [ebp - 0xb4], edi
0112ba17: 89bd3cffffff             mov dword ptr [ebp - 0xc4], edi
0112ba1d: 89bd2cffffff             mov dword ptr [ebp - 0xd4], edi
0112ba23: 89bd1cffffff             mov dword ptr [ebp - 0xe4], edi
0112ba29: 89bd0cffffff             mov dword ptr [ebp - 0xf4], edi
0112ba2f: 89bdfcfeffff             mov dword ptr [ebp - 0x104], edi
0112ba35: 89bdecfeffff             mov dword ptr [ebp - 0x114], edi
0112ba3b: 89bddcfeffff             mov dword ptr [ebp - 0x124], edi
0112ba41: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
0112ba47: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
0112ba4d: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
0112ba53: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
0112ba59: ffd6                     call esi
0112ba5b: 50                       push eax
0112ba5c: 8d854cffffff             lea eax, [ebp - 0xb4]
0112ba62: 50                       push eax
0112ba63: ff153c114000             call dword ptr [0x40113c]
0112ba69: 8b1d18104000             mov ebx, dword ptr [0x401018]
0112ba6f: 8bd0                     mov edx, eax
0112ba71: 8d8d7cffffff             lea ecx, [ebp - 0x84]
0112ba77: ffd3                     call ebx
0112ba79: 8d8ddcfeffff             lea ecx, [ebp - 0x124]
0112ba7f: 8d957cffffff             lea edx, [ebp - 0x84]
0112ba85: 51                       push ecx
0112ba86: 8d854cffffff             lea eax, [ebp - 0xb4]
0112ba8c: 52                       push edx
0112ba8d: 50                       push eax
0112ba8e: c785e4feffff9a999999     mov dword ptr [ebp - 0x11c], 0x9999999a
0112ba98: c785e8feffff9999f13f     mov dword ptr [ebp - 0x118], 0x3ff19999
0112baa2: c785dcfeffff05000000     mov dword ptr [ebp - 0x124], 5
0112baac: c785d4feffff01000000     mov dword ptr [ebp - 0x12c], 1
0112bab6: c785ccfeffff02000000     mov dword ptr [ebp - 0x134], 2
0112bac0: ff15a0114000             call dword ptr [0x4011a0]
0112bac6: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
0112bacc: 50                       push eax
0112bacd: 51                       push ecx
0112bace: ff1520124000             call dword ptr [0x401220]
0112bad4: 50                       push eax
0112bad5: 8d95ccfeffff             lea edx, [ebp - 0x134]
0112badb: 8d852cffffff             lea eax, [ebp - 0xd4]
0112bae1: 52                       push edx
0112bae2: 50                       push eax
0112bae3: ff1570124000             call dword ptr [0x401270]
0112bae9: 8bd0                     mov edx, eax
0112baeb: 8d8d6cffffff             lea ecx, [ebp - 0x94]
0112baf1: ffd3                     call ebx
0112baf3: 8d8d7cffffff             lea ecx, [ebp - 0x84]
0112baf9: 8d956cffffff             lea edx, [ebp - 0x94]
0112baff: 51                       push ecx
0112bb00: 8d854cffffff             lea eax, [ebp - 0xb4]
0112bb06: 52                       push edx
0112bb07: 50                       push eax
0112bb08: e883090000               call 0x112c490
0112bb0d: 8b5510                   mov edx, dword ptr [ebp + 0x10]
0112bb10: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
0112bb16: 51                       push ecx
0112bb17: 8d8ddcfeffff             lea ecx, [ebp - 0x124]
0112bb1d: ffd6                     call esi
0112bb1f: 8b3504104000             mov esi, dword ptr [0x401004]
0112bb25: 8d953cffffff             lea edx, [ebp - 0xc4]
0112bb2b: 50                       push eax
0112bb2c: 52                       push edx
0112bb2d: ffd6                     call esi
0112bb2f: 8bd0                     mov edx, eax
0112bb31: 8d4dcc                   lea ecx, [ebp - 0x34]
0112bb34: ffd3                     call ebx
0112bb36: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
0112bb3c: ff1524104000             call dword ptr [0x401024]
0112bb42: 8d856cffffff             lea eax, [ebp - 0x94]
0112bb48: 8d8ddcfeffff             lea ecx, [ebp - 0x124]
0112bb4e: 50                       push eax
0112bb4f: 8d954cffffff             lea edx, [ebp - 0xb4]
0112bb55: 51                       push ecx
0112bb56: 52                       push edx
0112bb57: c785e4feffff05000000     mov dword ptr [ebp - 0x11c], 5
0112bb61: c785dcfeffff02000000     mov dword ptr [ebp - 0x124], 2
0112bb6b: ff1570124000             call dword ptr [0x401270]
0112bb71: 8bd0                     mov edx, eax
0112bb73: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
0112bb79: ffd3                     call ebx
0112bb7b: 8d857cffffff             lea eax, [ebp - 0x84]
0112bb81: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
0112bb87: 50                       push eax
0112bb88: 8d954cffffff             lea edx, [ebp - 0xb4]
0112bb8e: 51                       push ecx
0112bb8f: 52                       push edx
0112bb90: e8fb080000               call 0x112c490
0112bb95: 8b5510                   mov edx, dword ptr [ebp + 0x10]
0112bb98: 8d854cffffff             lea eax, [ebp - 0xb4]
0112bb9e: 50                       push eax
0112bb9f: 8d8ddcfeffff             lea ecx, [ebp - 0x124]
0112bba5: ff1520104000             call dword ptr [0x401020]
0112bbab: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
0112bbb1: 50                       push eax
0112bbb2: 51                       push ecx
0112bbb3: ffd6                     call esi
0112bbb5: 8bd0                     mov edx, eax
0112bbb7: 8d4dbc                   lea ecx, [ebp - 0x44]
0112bbba: ffd3                     call ebx
0112bbbc: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
0112bbc2: ff1524104000             call dword ptr [0x401024]
0112bbc8: b802000000               mov eax, 2
0112bbcd: b901000000               mov ecx, 1
0112bbd2: 8985dcfeffff             mov dword ptr [ebp - 0x124], eax
0112bbd8: 8985ccfeffff             mov dword ptr [ebp - 0x134], eax
0112bbde: 8985bcfeffff             mov dword ptr [ebp - 0x144], eax
0112bbe4: 8d95dcfeffff             lea edx, [ebp - 0x124]
0112bbea: 898de4feffff             mov dword ptr [ebp - 0x11c], ecx
0112bbf0: 898dc4feffff             mov dword ptr [ebp - 0x13c], ecx
0112bbf6: 8d85ccfeffff             lea eax, [ebp - 0x134]
0112bbfc: 52                       push edx
0112bbfd: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
0112bc03: 50                       push eax
0112bc04: 8d959cfeffff             lea edx, [ebp - 0x164]
0112bc0a: 51                       push ecx
0112bc0b: 8d85acfeffff             lea eax, [ebp - 0x154]
0112bc11: 52                       push edx
0112bc12: 8d4d9c                   lea ecx, [ebp - 0x64]
0112bc15: 50                       push eax
0112bc16: 51                       push ecx
0112bc17: c785d4feffff14000000     mov dword ptr [ebp - 0x12c], 0x14
0112bc21: ff15cc104000             call dword ptr [0x4010cc]
0112bc27: 3bc7                     cmp eax, edi
0112bc29: 0f8492010000             je 0x112bdc1
0112bc2f: b802000000               mov eax, 2
0112bc34: b901000000               mov ecx, 1
0112bc39: 8985ccfeffff             mov dword ptr [ebp - 0x134], eax
0112bc3f: 8985dcfeffff             mov dword ptr [ebp - 0x124], eax
0112bc45: 8d955cffffff             lea edx, [ebp - 0xa4]
0112bc4b: 898dd4feffff             mov dword ptr [ebp - 0x12c], ecx
0112bc51: 898de4feffff             mov dword ptr [ebp - 0x11c], ecx
0112bc57: 8d855cffffff             lea eax, [ebp - 0xa4]
0112bc5d: 52                       push edx
0112bc5e: 8d8d6cffffff             lea ecx, [ebp - 0x94]
0112bc64: 50                       push eax
0112bc65: 8d954cffffff             lea edx, [ebp - 0xb4]
0112bc6b: 51                       push ecx
0112bc6c: 52                       push edx
0112bc6d: ffd6                     call esi
0112bc6f: 50                       push eax
0112bc70: 8d85ccfeffff             lea eax, [ebp - 0x134]
0112bc76: 8d8ddcfeffff             lea ecx, [ebp - 0x124]
0112bc7c: 50                       push eax
0112bc7d: 8d55cc                   lea edx, [ebp - 0x34]
0112bc80: 51                       push ecx
0112bc81: 8d45bc                   lea eax, [ebp - 0x44]
0112bc84: 52                       push edx
0112bc85: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
0112bc8b: 50                       push eax
0112bc8c: 51                       push ecx
0112bc8d: ff15c0114000             call dword ptr [0x4011c0]
0112bc93: 8d952cffffff             lea edx, [ebp - 0xd4]
0112bc99: 50                       push eax
0112bc9a: 52                       push edx
0112bc9b: ffd6                     call esi
0112bc9d: 50                       push eax
0112bc9e: 8d851cffffff             lea eax, [ebp - 0xe4]
0112bca4: 50                       push eax
0112bca5: ff15c0114000             call dword ptr [0x4011c0]
0112bcab: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
0112bcb1: 50                       push eax
0112bcb2: 51                       push ecx
0112bcb3: ff15a0114000             call dword ptr [0x4011a0]
0112bcb9: 8d95fcfeffff             lea edx, [ebp - 0x104]
0112bcbf: 50                       push eax
0112bcc0: 52                       push edx
0112bcc1: ff1520124000             call dword ptr [0x401220]
0112bcc7: 50                       push eax
0112bcc8: 8d85ecfeffff             lea eax, [ebp - 0x114]
0112bcce: 50                       push eax
0112bccf: ffd6                     call esi
0112bcd1: 8bd0                     mov edx, eax
0112bcd3: 8d4d8c                   lea ecx, [ebp - 0x74]
0112bcd6: ffd3                     call ebx
0112bcd8: 8d8d7cffffff             lea ecx, [ebp - 0x84]
0112bcde: 8d558c                   lea edx, [ebp - 0x74]
0112bce1: 51                       push ecx
0112bce2: 8d854cffffff             lea eax, [ebp - 0xb4]
0112bce8: 52                       push edx
0112bce9: 50                       push eax
0112bcea: e8a1070000               call 0x112c490
0112bcef: 8b5510                   mov edx, dword ptr [ebp + 0x10]
0112bcf2: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
0112bcf8: 51                       push ecx
0112bcf9: 8d8ddcfeffff             lea ecx, [ebp - 0x124]
0112bcff: ff1520104000             call dword ptr [0x401020]
0112bd05: 8d953cffffff             lea edx, [ebp - 0xc4]
0112bd0b: 50                       push eax
0112bd0c: 52                       push edx
0112bd0d: ffd6                     call esi
0112bd0f: 8bd0                     mov edx, eax
0112bd11: 8d4dac                   lea ecx, [ebp - 0x54]
0112bd14: ffd3                     call ebx
0112bd16: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
0112bd1c: ff1524104000             call dword ptr [0x401024]
0112bd22: 8d458c                   lea eax, [ebp - 0x74]
0112bd25: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
0112bd2b: 50                       push eax
0112bd2c: 8d954cffffff             lea edx, [ebp - 0xb4]
0112bd32: 51                       push ecx
0112bd33: 52                       push edx
0112bd34: c785e4feffff01000000     mov dword ptr [ebp - 0x11c], 1
0112bd3e: c785dcfeffff02800000     mov dword ptr [ebp - 0x124], 0x8002
0112bd48: ffd6                     call esi
0112bd4a: 50                       push eax
0112bd4b: 8d853cffffff             lea eax, [ebp - 0xc4]
0112bd51: 50                       push eax
0112bd52: ff153c114000             call dword ptr [0x40113c]
0112bd58: 8d8ddcfeffff             lea ecx, [ebp - 0x124]
0112bd5e: 50                       push eax
0112bd5f: 51                       push ecx
0112bd60: ff150c114000             call dword ptr [0x40110c]
0112bd66: 6685c0                   test ax, ax
0112bd69: 7556                     jne 0x112bdc1
0112bd6b: 8d955cffffff             lea edx, [ebp - 0xa4]
0112bd71: 8d8d6cffffff             lea ecx, [ebp - 0x94]
0112bd77: ff158c124000             call dword ptr [0x40128c]
0112bd7d: 8d55bc                   lea edx, [ebp - 0x44]
0112bd80: 8d4dcc                   lea ecx, [ebp - 0x34]
0112bd83: ff158c124000             call dword ptr [0x40128c]
0112bd89: 8d558c                   lea edx, [ebp - 0x74]
0112bd8c: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
0112bd92: ff158c124000             call dword ptr [0x40128c]
0112bd98: 8d55ac                   lea edx, [ebp - 0x54]
0112bd9b: 8d4dbc                   lea ecx, [ebp - 0x44]
0112bd9e: ff158c124000             call dword ptr [0x40128c]
0112bda4: 8d959cfeffff             lea edx, [ebp - 0x164]
0112bdaa: 8d85acfeffff             lea eax, [ebp - 0x154]
0112bdb0: 52                       push edx
0112bdb1: 8d4d9c                   lea ecx, [ebp - 0x64]
0112bdb4: 50                       push eax
0112bdb5: 51                       push ecx
0112bdb6: ff15d8124000             call dword ptr [0x4012d8]
0112bdbc: e966feffff               jmp 0x112bc27
0112bdc1: 8d558c                   lea edx, [ebp - 0x74]
0112bdc4: 8d4ddc                   lea ecx, [ebp - 0x24]
0112bdc7: ff158c124000             call dword ptr [0x40128c]
0112bdcd: 9b                       wait 
0112bdce: 6872be1201               push 0x112be72
0112bdd3: eb4c                     jmp 0x112be21
0112bdd5: f645fc04                 test byte ptr [ebp - 4], 4
0112bdd9: 7409                     je 0x112bde4
0112bddb: 8d4ddc                   lea ecx, [ebp - 0x24]
0112bdde: ff1524104000             call dword ptr [0x401024]
0112bde4: 8d95ecfeffff             lea edx, [ebp - 0x114]
0112bdea: 8d85fcfeffff             lea eax, [ebp - 0x104]
0112bdf0: 52                       push edx
0112bdf1: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
0112bdf7: 50                       push eax
0112bdf8: 8d951cffffff             lea edx, [ebp - 0xe4]
0112bdfe: 51                       push ecx
0112bdff: 8d852cffffff             lea eax, [ebp - 0xd4]
0112be05: 52                       push edx
0112be06: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
0112be0c: 50                       push eax
0112be0d: 8d954cffffff             lea edx, [ebp - 0xb4]
0112be13: 51                       push ecx
0112be14: 52                       push edx
0112be15: 6a07                     push 7
0112be17: ff1548104000             call dword ptr [0x401048]
0112be1d: 83c420                   add esp, 0x20
0112be20: c3                       ret 
0112be21: 8d859cfeffff             lea eax, [ebp - 0x164]
0112be27: 8d8dacfeffff             lea ecx, [ebp - 0x154]
0112be2d: 50                       push eax
0112be2e: 51                       push ecx
0112be2f: 6a02                     push 2
0112be31: ff1548104000             call dword ptr [0x401048]
0112be37: 8b3524104000             mov esi, dword ptr [0x401024]
0112be3d: 83c40c                   add esp, 0xc
0112be40: 8d4dcc                   lea ecx, [ebp - 0x34]
0112be43: ffd6                     call esi
0112be45: 8d4dbc                   lea ecx, [ebp - 0x44]
0112be48: ffd6                     call esi
0112be4a: 8d4dac                   lea ecx, [ebp - 0x54]
0112be4d: ffd6                     call esi
0112be4f: 8d4d9c                   lea ecx, [ebp - 0x64]
0112be52: ffd6                     call esi
0112be54: 8d4d8c                   lea ecx, [ebp - 0x74]
0112be57: ffd6                     call esi
0112be59: 8d8d7cffffff             lea ecx, [ebp - 0x84]
0112be5f: ffd6                     call esi
0112be61: 8d8d6cffffff             lea ecx, [ebp - 0x94]
0112be67: ffd6                     call esi
0112be69: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
0112be6f: ffd6                     call esi
0112be71: c3                       ret 
0112be72: 8b4508                   mov eax, dword ptr [ebp + 8]
0112be75: 8b4ddc                   mov ecx, dword ptr [ebp - 0x24]
0112be78: 8bd0                     mov edx, eax
0112be7a: 5f                       pop edi
0112be7b: 5e                       pop esi
0112be7c: 5b                       pop ebx
0112be7d: 890a                     mov dword ptr [edx], ecx
0112be7f: 8b4de0                   mov ecx, dword ptr [ebp - 0x20]
0112be82: 894a04                   mov dword ptr [edx + 4], ecx
0112be85: 8b4de4                   mov ecx, dword ptr [ebp - 0x1c]
0112be88: 894a08                   mov dword ptr [edx + 8], ecx
0112be8b: 8b4de8                   mov ecx, dword ptr [ebp - 0x18]
0112be8e: 894a0c                   mov dword ptr [edx + 0xc], ecx
0112be91: 8b4dec                   mov ecx, dword ptr [ebp - 0x14]
0112be94: 64890d00000000           mov dword ptr fs:[0], ecx
0112be9b: 8be5                     mov esp, ebp
0112be9d: 5d                       pop ebp
0112be9e: c20c00                   ret 0xc
0112bea1: 90                       nop 
0112bea2: 90                       nop 
0112bea3: 90                       nop 
0112bea4: 90                       nop 
0112bea5: 90                       nop 
0112bea6: 90                       nop 
0112bea7: 90                       nop 
0112bea8: 90                       nop 
0112bea9: 90                       nop 
0112beaa: 90                       nop 
0112beab: 90                       nop 
0112beac: 90                       nop 
0112bead: 90                       nop 
0112beae: 90                       nop 
0112beaf: 90                       nop 
0112beb0: 55                       push ebp
0112beb1: 8bec                     mov ebp, esp
0112beb3: 83ec0c                   sub esp, 0xc
0112beb6: 6886714100               push 0x417186
0112bebb: 64a100000000             mov eax, dword ptr fs:[0]
0112bec1: 50                       push eax
0112bec2: 64892500000000           mov dword ptr fs:[0], esp
0112bec9: 81ec8c010000             sub esp, 0x18c
0112becf: 53                       push ebx
0112bed0: 56                       push esi
0112bed1: 57                       push edi
0112bed2: 8965f4                   mov dword ptr [ebp - 0xc], esp
0112bed5: c745f8706e4100           mov dword ptr [ebp - 8], 0x416e70
0112bedc: 8b550c                   mov edx, dword ptr [ebp + 0xc]
0112bedf: 8b3520104000             mov esi, dword ptr [0x401020]
0112bee5: 33db                     xor ebx, ebx
0112bee7: 8d8dacfeffff             lea ecx, [ebp - 0x154]
0112beed: 895ddc                   mov dword ptr [ebp - 0x24], ebx
0112bef0: 895dcc                   mov dword ptr [ebp - 0x34], ebx
0112bef3: 895dbc                   mov dword ptr [ebp - 0x44], ebx
0112bef6: 895dac                   mov dword ptr [ebp - 0x54], ebx
0112bef9: 895d9c                   mov dword ptr [ebp - 0x64], ebx
0112befc: 895d8c                   mov dword ptr [ebp - 0x74], ebx
0112beff: 899d7cffffff             mov dword ptr [ebp - 0x84], ebx
0112bf05: 899d6cffffff             mov dword ptr [ebp - 0x94], ebx
0112bf0b: 899d5cffffff             mov dword ptr [ebp - 0xa4], ebx
0112bf11: 899d4cffffff             mov dword ptr [ebp - 0xb4], ebx
0112bf17: 899d3cffffff             mov dword ptr [ebp - 0xc4], ebx
0112bf1d: 899d2cffffff             mov dword ptr [ebp - 0xd4], ebx
0112bf23: 899d1cffffff             mov dword ptr [ebp - 0xe4], ebx
0112bf29: 899d0cffffff             mov dword ptr [ebp - 0xf4], ebx
0112bf2f: 899dfcfeffff             mov dword ptr [ebp - 0x104], ebx
0112bf35: 899decfeffff             mov dword ptr [ebp - 0x114], ebx
0112bf3b: 899ddcfeffff             mov dword ptr [ebp - 0x124], ebx
0112bf41: 899dccfeffff             mov dword ptr [ebp - 0x134], ebx
0112bf47: 899dbcfeffff             mov dword ptr [ebp - 0x144], ebx
0112bf4d: 899dacfeffff             mov dword ptr [ebp - 0x154], ebx
0112bf53: 899d9cfeffff             mov dword ptr [ebp - 0x164], ebx
0112bf59: 899d8cfeffff             mov dword ptr [ebp - 0x174], ebx
0112bf5f: 899d7cfeffff             mov dword ptr [ebp - 0x184], ebx
0112bf65: 899d6cfeffff             mov dword ptr [ebp - 0x194], ebx
0112bf6b: ffd6                     call esi
0112bf6d: 50                       push eax
0112bf6e: 8d851cffffff             lea eax, [ebp - 0xe4]
0112bf74: 50                       push eax
0112bf75: ff153c114000             call dword ptr [0x40113c]
0112bf7b: 8b3d18104000             mov edi, dword ptr [0x401018]
0112bf81: 8bd0                     mov edx, eax
0112bf83: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
0112bf89: ffd7                     call edi
0112bf8b: 8b5514                   mov edx, dword ptr [ebp + 0x14]
0112bf8e: 8d8dacfeffff             lea ecx, [ebp - 0x154]
0112bf94: 51                       push ecx
0112bf95: 8d8d9cfeffff             lea ecx, [ebp - 0x164]
0112bf9b: 899db4feffff             mov dword ptr [ebp - 0x14c], ebx
0112bfa1: c785b8feffff0000e03f     mov dword ptr [ebp - 0x148], 0x3fe00000
0112bfab: c785acfeffff05000000     mov dword ptr [ebp - 0x154], 5
0112bfb5: ffd6                     call esi
0112bfb7: 8d951cffffff             lea edx, [ebp - 0xe4]
0112bfbd: 50                       push eax
0112bfbe: 52                       push edx
0112bfbf: ff15a0114000             call dword ptr [0x4011a0]
0112bfc5: 8bd0                     mov edx, eax
0112bfc7: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
0112bfcd: ffd7                     call edi
0112bfcf: 8b4d10                   mov ecx, dword ptr [ebp + 0x10]
0112bfd2: 8d855cffffff             lea eax, [ebp - 0xa4]
0112bfd8: 50                       push eax
0112bfd9: 8d951cffffff             lea edx, [ebp - 0xe4]
0112bfdf: 51                       push ecx
0112bfe0: 52                       push edx
0112bfe1: e8aa040000               call 0x112c490
0112bfe6: 8d951cffffff             lea edx, [ebp - 0xe4]
0112bfec: 8d4dbc                   lea ecx, [ebp - 0x44]
0112bfef: ffd7                     call edi
0112bff1: 8d45bc                   lea eax, [ebp - 0x44]
0112bff4: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
0112bffa: 50                       push eax
0112bffb: 51                       push ecx
0112bffc: ff15b4104000             call dword ptr [0x4010b4]
0112c002: 6685c0                   test ax, ax
0112c005: 7469                     je 0x112c070
0112c007: 8b5514                   mov edx, dword ptr [ebp + 0x14]
0112c00a: 8d8dacfeffff             lea ecx, [ebp - 0x154]
0112c010: ffd6                     call esi
0112c012: 8bd0                     mov edx, eax
0112c014: 8d4ddc                   lea ecx, [ebp - 0x24]
0112c017: ff158c124000             call dword ptr [0x40128c]
0112c01d: 8d95acfeffff             lea edx, [ebp - 0x154]
0112c023: 8d855cffffff             lea eax, [ebp - 0xa4]
0112c029: 52                       push edx
0112c02a: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
0112c030: 50                       push eax
0112c031: 51                       push ecx
0112c032: c785b4feffff9a999999     mov dword ptr [ebp - 0x14c], 0x9999999a
0112c03c: c785b8feffff9999f13f     mov dword ptr [ebp - 0x148], 0x3ff19999
0112c046: c785acfeffff05000000     mov dword ptr [ebp - 0x154], 5
0112c050: ff15a0114000             call dword ptr [0x4011a0]
0112c056: 8d950cffffff             lea edx, [ebp - 0xf4]
0112c05c: 50                       push eax
0112c05d: 52                       push edx
0112c05e: ff1520124000             call dword ptr [0x401220]
0112c064: 8bd0                     mov edx, eax
0112c066: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
0112c06c: ffd7                     call edi
0112c06e: eb38                     jmp 0x112c0a8
0112c070: 8d852cffffff             lea eax, [ebp - 0xd4]
0112c076: 8d4dbc                   lea ecx, [ebp - 0x44]
0112c079: 50                       push eax
0112c07a: 8d951cffffff             lea edx, [ebp - 0xe4]
0112c080: 51                       push ecx
0112c081: 52                       push edx
0112c082: ff1570124000             call dword ptr [0x401270]
0112c088: 8bd0                     mov edx, eax
0112c08a: 8d4ddc                   lea ecx, [ebp - 0x24]
0112c08d: ffd7                     call edi
0112c08f: 8b5510                   mov edx, dword ptr [ebp + 0x10]
0112c092: 8d8dacfeffff             lea ecx, [ebp - 0x154]
0112c098: ffd6                     call esi
0112c09a: 8bd0                     mov edx, eax
0112c09c: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
0112c0a2: ff158c124000             call dword ptr [0x40128c]
0112c0a8: 8d855cffffff             lea eax, [ebp - 0xa4]
0112c0ae: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
0112c0b4: 50                       push eax
0112c0b5: 8d951cffffff             lea edx, [ebp - 0xe4]
0112c0bb: 51                       push ecx
0112c0bc: 52                       push edx
0112c0bd: e8ce030000               call 0x112c490
0112c0c2: 8b3504104000             mov esi, dword ptr [0x401004]
0112c0c8: 8d851cffffff             lea eax, [ebp - 0xe4]
0112c0ce: 8d4ddc                   lea ecx, [ebp - 0x24]
0112c0d1: 50                       push eax
0112c0d2: 8d950cffffff             lea edx, [ebp - 0xf4]
0112c0d8: 51                       push ecx
0112c0d9: 52                       push edx
0112c0da: ffd6                     call esi
0112c0dc: 8bd0                     mov edx, eax
0112c0de: 8d4dcc                   lea ecx, [ebp - 0x34]
0112c0e1: ffd7                     call edi
0112c0e3: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
0112c0e9: ff1524104000             call dword ptr [0x401024]
0112c0ef: 8d854cffffff             lea eax, [ebp - 0xb4]
0112c0f5: 8d8dacfeffff             lea ecx, [ebp - 0x154]
0112c0fb: 50                       push eax
0112c0fc: 8d951cffffff             lea edx, [ebp - 0xe4]
0112c102: 51                       push ecx
0112c103: 52                       push edx
0112c104: c785b4feffff05000000     mov dword ptr [ebp - 0x14c], 5
0112c10e: c785acfeffff02000000     mov dword ptr [ebp - 0x154], 2
0112c118: ff1570124000             call dword ptr [0x401270]
0112c11e: 8bd0                     mov edx, eax
0112c120: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
0112c126: ffd7                     call edi
0112c128: 8d855cffffff             lea eax, [ebp - 0xa4]
0112c12e: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
0112c134: 50                       push eax
0112c135: 8d951cffffff             lea edx, [ebp - 0xe4]
0112c13b: 51                       push ecx
0112c13c: 52                       push edx
0112c13d: e84e030000               call 0x112c490
0112c142: 8d851cffffff             lea eax, [ebp - 0xe4]
0112c148: 8d4ddc                   lea ecx, [ebp - 0x24]
0112c14b: 50                       push eax
0112c14c: 8d950cffffff             lea edx, [ebp - 0xf4]
0112c152: 51                       push ecx
0112c153: 52                       push edx
0112c154: ffd6                     call esi
0112c156: 8bd0                     mov edx, eax
0112c158: 8d4d9c                   lea ecx, [ebp - 0x64]
0112c15b: ffd7                     call edi
0112c15d: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
0112c163: ff1524104000             call dword ptr [0x401024]
0112c169: b802000000               mov eax, 2
0112c16e: b901000000               mov ecx, 1
0112c173: 8985acfeffff             mov dword ptr [ebp - 0x154], eax
0112c179: 89859cfeffff             mov dword ptr [ebp - 0x164], eax
0112c17f: 89858cfeffff             mov dword ptr [ebp - 0x174], eax
0112c185: 898db4feffff             mov dword ptr [ebp - 0x14c], ecx
0112c18b: 898d94feffff             mov dword ptr [ebp - 0x16c], ecx
0112c191: 8d85acfeffff             lea eax, [ebp - 0x154]
0112c197: 8d8d9cfeffff             lea ecx, [ebp - 0x164]
0112c19d: 50                       push eax
0112c19e: 8d958cfeffff             lea edx, [ebp - 0x174]
0112c1a4: 51                       push ecx
0112c1a5: 8d856cfeffff             lea eax, [ebp - 0x194]
0112c1ab: 52                       push edx
0112c1ac: 8d8d7cfeffff             lea ecx, [ebp - 0x184]
0112c1b2: 50                       push eax
0112c1b3: 8d957cffffff             lea edx, [ebp - 0x84]
0112c1b9: 51                       push ecx
0112c1ba: 52                       push edx
0112c1bb: c785a4feffff14000000     mov dword ptr [ebp - 0x15c], 0x14
0112c1c5: ff15cc104000             call dword ptr [0x4010cc]
0112c1cb: 3bc3                     cmp eax, ebx
0112c1cd: 0f8495010000             je 0x112c368
0112c1d3: b802000000               mov eax, 2
0112c1d8: b901000000               mov ecx, 1
0112c1dd: 89859cfeffff             mov dword ptr [ebp - 0x164], eax
0112c1e3: 8985acfeffff             mov dword ptr [ebp - 0x154], eax
0112c1e9: 898da4feffff             mov dword ptr [ebp - 0x15c], ecx
0112c1ef: 898db4feffff             mov dword ptr [ebp - 0x14c], ecx
0112c1f5: 8d853cffffff             lea eax, [ebp - 0xc4]
0112c1fb: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
0112c201: 50                       push eax
0112c202: 8d954cffffff             lea edx, [ebp - 0xb4]
0112c208: 51                       push ecx
0112c209: 8d851cffffff             lea eax, [ebp - 0xe4]
0112c20f: 52                       push edx
0112c210: 50                       push eax
0112c211: ffd6                     call esi
0112c213: 8d8d9cfeffff             lea ecx, [ebp - 0x164]
0112c219: 50                       push eax
0112c21a: 8d95acfeffff             lea edx, [ebp - 0x154]
0112c220: 51                       push ecx
0112c221: 8d45cc                   lea eax, [ebp - 0x34]
0112c224: 52                       push edx
0112c225: 8d4d9c                   lea ecx, [ebp - 0x64]
0112c228: 50                       push eax
0112c229: 8d950cffffff             lea edx, [ebp - 0xf4]
0112c22f: 51                       push ecx
0112c230: 52                       push edx
0112c231: ff15c0114000             call dword ptr [0x4011c0]
0112c237: 50                       push eax
0112c238: 8d85fcfeffff             lea eax, [ebp - 0x104]
0112c23e: 50                       push eax
0112c23f: ffd6                     call esi
0112c241: 8d8decfeffff             lea ecx, [ebp - 0x114]
0112c247: 50                       push eax
0112c248: 51                       push ecx
0112c249: ff15c0114000             call dword ptr [0x4011c0]
0112c24f: 8d95dcfeffff             lea edx, [ebp - 0x124]
0112c255: 50                       push eax
0112c256: 52                       push edx
0112c257: ff15a0114000             call dword ptr [0x4011a0]
0112c25d: 50                       push eax
0112c25e: 8d85ccfeffff             lea eax, [ebp - 0x134]
0112c264: 50                       push eax
0112c265: ff1520124000             call dword ptr [0x401220]
0112c26b: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
0112c271: 50                       push eax
0112c272: 51                       push ecx
0112c273: ffd6                     call esi
0112c275: 8bd0                     mov edx, eax
0112c277: 8d8d6cffffff             lea ecx, [ebp - 0x94]
0112c27d: ffd7                     call edi
0112c27f: 8d955cffffff             lea edx, [ebp - 0xa4]
0112c285: 8d856cffffff             lea eax, [ebp - 0x94]
0112c28b: 52                       push edx
0112c28c: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
0112c292: 50                       push eax
0112c293: 51                       push ecx
0112c294: e8f7010000               call 0x112c490
0112c299: 8d951cffffff             lea edx, [ebp - 0xe4]
0112c29f: 8d45dc                   lea eax, [ebp - 0x24]
0112c2a2: 52                       push edx
0112c2a3: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
0112c2a9: 50                       push eax
0112c2aa: 51                       push ecx
0112c2ab: ffd6                     call esi
0112c2ad: 8bd0                     mov edx, eax
0112c2af: 8d4d8c                   lea ecx, [ebp - 0x74]
0112c2b2: ffd7                     call edi
0112c2b4: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
0112c2ba: ff1524104000             call dword ptr [0x401024]
0112c2c0: 8d956cffffff             lea edx, [ebp - 0x94]
0112c2c6: 8d853cffffff             lea eax, [ebp - 0xc4]
0112c2cc: 52                       push edx
0112c2cd: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
0112c2d3: 50                       push eax
0112c2d4: 51                       push ecx
0112c2d5: c785b4feffff01000000     mov dword ptr [ebp - 0x14c], 1
0112c2df: c785acfeffff02800000     mov dword ptr [ebp - 0x154], 0x8002
0112c2e9: ffd6                     call esi
0112c2eb: 8d950cffffff             lea edx, [ebp - 0xf4]
0112c2f1: 50                       push eax
0112c2f2: 52                       push edx
0112c2f3: ff153c114000             call dword ptr [0x40113c]
0112c2f9: 50                       push eax
0112c2fa: 8d85acfeffff             lea eax, [ebp - 0x154]
0112c300: 50                       push eax
0112c301: ff150c114000             call dword ptr [0x40110c]
0112c307: 6685c0                   test ax, ax
0112c30a: 755c                     jne 0x112c368
0112c30c: 8d953cffffff             lea edx, [ebp - 0xc4]
0112c312: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
0112c318: ff158c124000             call dword ptr [0x40128c]
0112c31e: 8d559c                   lea edx, [ebp - 0x64]
0112c321: 8d4dcc                   lea ecx, [ebp - 0x34]
0112c324: ff158c124000             call dword ptr [0x40128c]
0112c32a: 8d956cffffff             lea edx, [ebp - 0x94]
0112c330: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
0112c336: ff158c124000             call dword ptr [0x40128c]
0112c33c: 8d558c                   lea edx, [ebp - 0x74]
0112c33f: 8d4d9c                   lea ecx, [ebp - 0x64]
0112c342: ff158c124000             call dword ptr [0x40128c]
0112c348: 8d8d6cfeffff             lea ecx, [ebp - 0x194]
0112c34e: 8d957cfeffff             lea edx, [ebp - 0x184]
0112c354: 51                       push ecx
0112c355: 8d857cffffff             lea eax, [ebp - 0x84]
0112c35b: 52                       push edx
0112c35c: 50                       push eax
0112c35d: ff15d8124000             call dword ptr [0x4012d8]
0112c363: e963feffff               jmp 0x112c1cb
0112c368: 8d8d6cffffff             lea ecx, [ebp - 0x94]
0112c36e: 8d95acfeffff             lea edx, [ebp - 0x154]
0112c374: 51                       push ecx
0112c375: 8d851cffffff             lea eax, [ebp - 0xe4]
0112c37b: 52                       push edx
0112c37c: 50                       push eax
0112c37d: c785b4feffff0a000000     mov dword ptr [ebp - 0x14c], 0xa
0112c387: c785acfeffff02000000     mov dword ptr [ebp - 0x154], 2
0112c391: ff1570124000             call dword ptr [0x401270]
0112c397: 8bd0                     mov edx, eax
0112c399: 8d4dac                   lea ecx, [ebp - 0x54]
0112c39c: ffd7                     call edi
0112c39e: 9b                       wait 
0112c39f: 685bc41201               push 0x112c45b
0112c3a4: eb4c                     jmp 0x112c3f2
0112c3a6: f645fc04                 test byte ptr [ebp - 4], 4
0112c3aa: 7409                     je 0x112c3b5
0112c3ac: 8d4dac                   lea ecx, [ebp - 0x54]
0112c3af: ff1524104000             call dword ptr [0x401024]
0112c3b5: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
0112c3bb: 8d95ccfeffff             lea edx, [ebp - 0x134]
0112c3c1: 51                       push ecx
0112c3c2: 8d85dcfeffff             lea eax, [ebp - 0x124]
0112c3c8: 52                       push edx
0112c3c9: 8d8decfeffff             lea ecx, [ebp - 0x114]
0112c3cf: 50                       push eax
0112c3d0: 8d95fcfeffff             lea edx, [ebp - 0x104]
0112c3d6: 51                       push ecx
0112c3d7: 8d850cffffff             lea eax, [ebp - 0xf4]
0112c3dd: 52                       push edx
0112c3de: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
0112c3e4: 50                       push eax
0112c3e5: 51                       push ecx
0112c3e6: 6a07                     push 7
0112c3e8: ff1548104000             call dword ptr [0x401048]
0112c3ee: 83c420                   add esp, 0x20
0112c3f1: c3                       ret 
0112c3f2: 8d956cfeffff             lea edx, [ebp - 0x194]
0112c3f8: 8d857cfeffff             lea eax, [ebp - 0x184]
0112c3fe: 52                       push edx
0112c3ff: 50                       push eax
0112c400: 6a02                     push 2
0112c402: ff1548104000             call dword ptr [0x401048]
0112c408: 8b3524104000             mov esi, dword ptr [0x401024]
0112c40e: 83c40c                   add esp, 0xc
0112c411: 8d4ddc                   lea ecx, [ebp - 0x24]
0112c414: ffd6                     call esi
0112c416: 8d4dcc                   lea ecx, [ebp - 0x34]
0112c419: ffd6                     call esi
0112c41b: 8d4dbc                   lea ecx, [ebp - 0x44]
0112c41e: ffd6                     call esi
0112c420: 8d4d9c                   lea ecx, [ebp - 0x64]
0112c423: ffd6                     call esi
0112c425: 8d4d8c                   lea ecx, [ebp - 0x74]
0112c428: ffd6                     call esi
0112c42a: 8d8d7cffffff             lea ecx, [ebp - 0x84]
0112c430: ffd6                     call esi
0112c432: 8d8d6cffffff             lea ecx, [ebp - 0x94]
0112c438: ffd6                     call esi
0112c43a: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
0112c440: ffd6                     call esi
0112c442: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
0112c448: ffd6                     call esi
0112c44a: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
0112c450: ffd6                     call esi
0112c452: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
0112c458: ffd6                     call esi
0112c45a: c3                       ret 
0112c45b: 8b4508                   mov eax, dword ptr [ebp + 8]
0112c45e: 8b55ac                   mov edx, dword ptr [ebp - 0x54]
0112c461: 8bc8                     mov ecx, eax
0112c463: 5f                       pop edi
0112c464: 5e                       pop esi
0112c465: 5b                       pop ebx
0112c466: 8911                     mov dword ptr [ecx], edx
0112c468: 8b55b0                   mov edx, dword ptr [ebp - 0x50]
0112c46b: 895104                   mov dword ptr [ecx + 4], edx
0112c46e: 8b55b4                   mov edx, dword ptr [ebp - 0x4c]
0112c471: 895108                   mov dword ptr [ecx + 8], edx
0112c474: 8b55b8                   mov edx, dword ptr [ebp - 0x48]
0112c477: 89510c                   mov dword ptr [ecx + 0xc], edx
0112c47a: 8b4dec                   mov ecx, dword ptr [ebp - 0x14]
0112c47d: 64890d00000000           mov dword ptr fs:[0], ecx
0112c484: 8be5                     mov esp, ebp
0112c486: 5d                       pop ebp
0112c487: c21000                   ret 0x10
0112c48a: 90                       nop 
0112c48b: 90                       nop 
0112c48c: 90                       nop 
0112c48d: 90                       nop 
0112c48e: 90                       nop 
0112c48f: 90                       nop 
0112c490: 55                       push ebp
0112c491: 8bec                     mov ebp, esp
0112c493: 83ec0c                   sub esp, 0xc
0112c496: 6886714100               push 0x417186
0112c49b: 64a100000000             mov eax, dword ptr fs:[0]
0112c4a1: 50                       push eax
0112c4a2: 64892500000000           mov dword ptr fs:[0], esp
0112c4a9: 81ec28010000             sub esp, 0x128
0112c4af: 53                       push ebx
0112c4b0: 56                       push esi
0112c4b1: 57                       push edi
0112c4b2: 8965f4                   mov dword ptr [ebp - 0xc], esp
0112c4b5: c745f8806e4100           mov dword ptr [ebp - 8], 0x416e80
0112c4bc: 8b5d0c                   mov ebx, dword ptr [ebp + 0xc]
0112c4bf: 8b3520104000             mov esi, dword ptr [0x401020]
0112c4c5: 33c0                     xor eax, eax
0112c4c7: 8bd3                     mov edx, ebx
0112c4c9: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
0112c4cf: 8945dc                   mov dword ptr [ebp - 0x24], eax
0112c4d2: 8945cc                   mov dword ptr [ebp - 0x34], eax
0112c4d5: 8945bc                   mov dword ptr [ebp - 0x44], eax
0112c4d8: 8945ac                   mov dword ptr [ebp - 0x54], eax
0112c4db: 89459c                   mov dword ptr [ebp - 0x64], eax
0112c4de: 89458c                   mov dword ptr [ebp - 0x74], eax
0112c4e1: 89857cffffff             mov dword ptr [ebp - 0x84], eax
0112c4e7: 89856cffffff             mov dword ptr [ebp - 0x94], eax
0112c4ed: 89855cffffff             mov dword ptr [ebp - 0xa4], eax
0112c4f3: 89854cffffff             mov dword ptr [ebp - 0xb4], eax
0112c4f9: 89853cffffff             mov dword ptr [ebp - 0xc4], eax
0112c4ff: 89851cffffff             mov dword ptr [ebp - 0xe4], eax
0112c505: 89850cffffff             mov dword ptr [ebp - 0xf4], eax
0112c50b: 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
0112c511: 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
0112c517: 8985dcfeffff             mov dword ptr [ebp - 0x124], eax
0112c51d: 8985ccfeffff             mov dword ptr [ebp - 0x134], eax
0112c523: 898534ffffff             mov dword ptr [ebp - 0xcc], eax
0112c529: c7852cffffff02800000     mov dword ptr [ebp - 0xd4], 0x8002
0112c533: ffd6                     call esi
0112c535: 50                       push eax
0112c536: 8d852cffffff             lea eax, [ebp - 0xd4]
0112c53c: 50                       push eax
0112c53d: ff15b4104000             call dword ptr [0x4010b4]
0112c543: 6685c0                   test ax, ax
0112c546: 7422                     je 0x112c56a
0112c548: 8d952cffffff             lea edx, [ebp - 0xd4]
0112c54e: 8bcb                     mov ecx, ebx
0112c550: c78534ffffff01000000     mov dword ptr [ebp - 0xcc], 1
0112c55a: c7852cffffff02000000     mov dword ptr [ebp - 0xd4], 2
0112c564: ff1520114000             call dword ptr [0x401120]
0112c56a: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
0112c570: b805000000               mov eax, 5
0112c575: 51                       push ecx
0112c576: 8bd3                     mov edx, ebx
0112c578: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
0112c57e: c78514ffffff00000000     mov dword ptr [ebp - 0xec], 0
0112c588: c78518ffffff0000e03f     mov dword ptr [ebp - 0xe8], 0x3fe00000
0112c592: 89850cffffff             mov dword ptr [ebp - 0xf4], eax
0112c598: c78534ffffff1f85eb51     mov dword ptr [ebp - 0xcc], 0x51eb851f
0112c5a2: c78538ffffffb81e1940     mov dword ptr [ebp - 0xc8], 0x40191eb8
0112c5ac: 89852cffffff             mov dword ptr [ebp - 0xd4], eax
0112c5b2: ffd6                     call esi
0112c5b4: 8b3da0114000             mov edi, dword ptr [0x4011a0]
0112c5ba: 8d55cc                   lea edx, [ebp - 0x34]
0112c5bd: 50                       push eax
0112c5be: 52                       push edx
0112c5bf: ffd7                     call edi
0112c5c1: 8bd0                     mov edx, eax
0112c5c3: 8d4dbc                   lea ecx, [ebp - 0x44]
0112c5c6: ff1518104000             call dword ptr [0x401018]
0112c5cc: 8d45bc                   lea eax, [ebp - 0x44]
0112c5cf: 8d4dac                   lea ecx, [ebp - 0x54]
0112c5d2: 50                       push eax
0112c5d3: 51                       push ecx
0112c5d4: e80760f8ff               call 0x10b25e0
0112c5d9: 8d95fcfeffff             lea edx, [ebp - 0x104]
0112c5df: 8d8decfeffff             lea ecx, [ebp - 0x114]
0112c5e5: 52                       push edx
0112c5e6: 8b5510                   mov edx, dword ptr [ebp + 0x10]
0112c5e9: c78504ffffffc3f5285c     mov dword ptr [ebp - 0xfc], 0x5c28f5c3
0112c5f3: c78508ffffff8fc2f53f     mov dword ptr [ebp - 0xf8], 0x3ff5c28f
0112c5fd: c785fcfeffff05000000     mov dword ptr [ebp - 0x104], 5
0112c607: ffd6                     call esi
0112c609: 50                       push eax
0112c60a: 8d458c                   lea eax, [ebp - 0x74]
0112c60d: 50                       push eax
0112c60e: ffd7                     call edi
0112c610: 50                       push eax
0112c611: 8bd3                     mov edx, ebx
0112c613: 8d8ddcfeffff             lea ecx, [ebp - 0x124]
0112c619: ffd6                     call esi
0112c61b: 8d8d7cffffff             lea ecx, [ebp - 0x84]
0112c621: 50                       push eax
0112c622: 51                       push ecx
0112c623: ff15c0114000             call dword ptr [0x4011c0]
0112c629: 8bd0                     mov edx, eax
0112c62b: 8d8d6cffffff             lea ecx, [ebp - 0x94]
0112c631: ff1518104000             call dword ptr [0x401018]
0112c637: 8d956cffffff             lea edx, [ebp - 0x94]
0112c63d: 8d855cffffff             lea eax, [ebp - 0xa4]
0112c643: 52                       push edx
0112c644: 50                       push eax
0112c645: e8965ff8ff               call 0x10b25e0
0112c64a: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
0112c650: 8d55ac                   lea edx, [ebp - 0x54]
0112c653: 51                       push ecx
0112c654: 8d459c                   lea eax, [ebp - 0x64]
0112c657: 52                       push edx
0112c658: 50                       push eax
0112c659: ffd7                     call edi
0112c65b: 50                       push eax
0112c65c: 8bd3                     mov edx, ebx
0112c65e: 8d8dccfeffff             lea ecx, [ebp - 0x134]
0112c664: ffd6                     call esi
0112c666: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
0112c66c: 50                       push eax
0112c66d: 8d954cffffff             lea edx, [ebp - 0xb4]
0112c673: 51                       push ecx
0112c674: 52                       push edx
0112c675: ffd7                     call edi
0112c677: 50                       push eax
0112c678: 8d853cffffff             lea eax, [ebp - 0xc4]
0112c67e: 50                       push eax
0112c67f: ff1504104000             call dword ptr [0x401004]
0112c685: 8bd0                     mov edx, eax
0112c687: 8d4ddc                   lea ecx, [ebp - 0x24]
0112c68a: ff1518104000             call dword ptr [0x401018]
0112c690: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
0112c696: 8d956cffffff             lea edx, [ebp - 0x94]
0112c69c: 51                       push ecx
0112c69d: 52                       push edx
0112c69e: 8d45ac                   lea eax, [ebp - 0x54]
0112c6a1: 8d4dbc                   lea ecx, [ebp - 0x44]
0112c6a4: 50                       push eax
0112c6a5: 51                       push ecx
0112c6a6: 6a04                     push 4
0112c6a8: ff1548104000             call dword ptr [0x401048]
0112c6ae: 83c414                   add esp, 0x14
0112c6b1: 9b                       wait 
0112c6b2: 680cc71201               push 0x112c70c
0112c6b7: eb52                     jmp 0x112c70b
0112c6b9: f645fc04                 test byte ptr [ebp - 4], 4
0112c6bd: 7409                     je 0x112c6c8
0112c6bf: 8d4ddc                   lea ecx, [ebp - 0x24]
0112c6c2: ff1524104000             call dword ptr [0x401024]
0112c6c8: 8d953cffffff             lea edx, [ebp - 0xc4]
0112c6ce: 8d854cffffff             lea eax, [ebp - 0xb4]
0112c6d4: 52                       push edx
0112c6d5: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
0112c6db: 50                       push eax
0112c6dc: 8d956cffffff             lea edx, [ebp - 0x94]
0112c6e2: 51                       push ecx
0112c6e3: 8d857cffffff             lea eax, [ebp - 0x84]
0112c6e9: 52                       push edx
0112c6ea: 8d4d8c                   lea ecx, [ebp - 0x74]
0112c6ed: 50                       push eax
0112c6ee: 8d559c                   lea edx, [ebp - 0x64]
0112c6f1: 51                       push ecx
0112c6f2: 8d45ac                   lea eax, [ebp - 0x54]
0112c6f5: 52                       push edx
0112c6f6: 8d4dbc                   lea ecx, [ebp - 0x44]
0112c6f9: 50                       push eax
0112c6fa: 8d55cc                   lea edx, [ebp - 0x34]
0112c6fd: 51                       push ecx
0112c6fe: 52                       push edx
0112c6ff: 6a0a                     push 0xa
0112c701: ff1548104000             call dword ptr [0x401048]
0112c707: 83c42c                   add esp, 0x2c
0112c70a: c3                       ret 
0112c70b: c3                       ret 
0112c70c: 8b4508                   mov eax, dword ptr [ebp + 8]
0112c70f: 8b55dc                   mov edx, dword ptr [ebp - 0x24]
0112c712: 8bc8                     mov ecx, eax
0112c714: 5f                       pop edi
0112c715: 5e                       pop esi
0112c716: 5b                       pop ebx
0112c717: 8911                     mov dword ptr [ecx], edx
0112c719: 8b55e0                   mov edx, dword ptr [ebp - 0x20]
0112c71c: 895104                   mov dword ptr [ecx + 4], edx
0112c71f: 8b55e4                   mov edx, dword ptr [ebp - 0x1c]
0112c722: 895108                   mov dword ptr [ecx + 8], edx
0112c725: 8b55e8                   mov edx, dword ptr [ebp - 0x18]
0112c728: 89510c                   mov dword ptr [ecx + 0xc], edx
0112c72b: 8b4dec                   mov ecx, dword ptr [ebp - 0x14]
0112c72e: 64890d00000000           mov dword ptr fs:[0], ecx
0112c735: 8be5                     mov esp, ebp
0112c737: 5d                       pop ebp
0112c738: c20c00                   ret 0xc
