010f7570: 55                       push ebp
010f7571: 8bec                     mov ebp, esp
010f7573: 83ec0c                   sub esp, 0xc
010f7576: 6886714100               push 0x417186
010f757b: 64a100000000             mov eax, dword ptr fs:[0]
010f7581: 50                       push eax
010f7582: 64892500000000           mov dword ptr fs:[0], esp
010f7589: 81ec78010000             sub esp, 0x178
010f758f: 53                       push ebx
010f7590: 56                       push esi
010f7591: 57                       push edi
010f7592: 8965f4                   mov dword ptr [ebp - 0xc], esp
010f7595: c745f8585e4100           mov dword ptr [ebp - 8], 0x415e58
010f759c: 8b750c                   mov esi, dword ptr [ebp + 0xc]
010f759f: 8b1d20104000             mov ebx, dword ptr [0x401020]
010f75a5: 33c0                     xor eax, eax
010f75a7: 8bd6                     mov edx, esi
010f75a9: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f75af: 8945dc                   mov dword ptr [ebp - 0x24], eax
010f75b2: 8945cc                   mov dword ptr [ebp - 0x34], eax
010f75b5: 8945bc                   mov dword ptr [ebp - 0x44], eax
010f75b8: 8945ac                   mov dword ptr [ebp - 0x54], eax
010f75bb: 89459c                   mov dword ptr [ebp - 0x64], eax
010f75be: 89458c                   mov dword ptr [ebp - 0x74], eax
010f75c1: 89857cffffff             mov dword ptr [ebp - 0x84], eax
010f75c7: 89856cffffff             mov dword ptr [ebp - 0x94], eax
010f75cd: 89855cffffff             mov dword ptr [ebp - 0xa4], eax
010f75d3: 89854cffffff             mov dword ptr [ebp - 0xb4], eax
010f75d9: 89853cffffff             mov dword ptr [ebp - 0xc4], eax
010f75df: 89852cffffff             mov dword ptr [ebp - 0xd4], eax
010f75e5: 89851cffffff             mov dword ptr [ebp - 0xe4], eax
010f75eb: 89850cffffff             mov dword ptr [ebp - 0xf4], eax
010f75f1: 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
010f75f7: 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
010f75fd: 8985dcfeffff             mov dword ptr [ebp - 0x124], eax
010f7603: 8985ccfeffff             mov dword ptr [ebp - 0x134], eax
010f7609: 8985acfeffff             mov dword ptr [ebp - 0x154], eax
010f760f: 89859cfeffff             mov dword ptr [ebp - 0x164], eax
010f7615: 89858cfeffff             mov dword ptr [ebp - 0x174], eax
010f761b: 89857cfeffff             mov dword ptr [ebp - 0x184], eax
010f7621: c785c4feffff08000000     mov dword ptr [ebp - 0x13c], 8
010f762b: c785bcfeffff02800000     mov dword ptr [ebp - 0x144], 0x8002
010f7635: ffd3                     call ebx
010f7637: 8b3d3c114000             mov edi, dword ptr [0x40113c]
010f763d: 50                       push eax
010f763e: 8d856cffffff             lea eax, [ebp - 0x94]
010f7644: 50                       push eax
010f7645: ffd7                     call edi
010f7647: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010f764d: 50                       push eax
010f764e: 51                       push ecx
010f764f: ff150c114000             call dword ptr [0x40110c]
010f7655: 6685c0                   test ax, ax
010f7658: 8bd6                     mov edx, esi
010f765a: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f7660: 0f8412030000             je 0x10f7978
010f7666: ffd3                     call ebx
010f7668: 50                       push eax
010f7669: 8bd6                     mov edx, esi
010f766b: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010f7671: ffd3                     call ebx
010f7673: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010f7679: 8d956cffffff             lea edx, [ebp - 0x94]
010f767f: 50                       push eax
010f7680: 52                       push edx
010f7681: ffd6                     call esi
010f7683: 8bd0                     mov edx, eax
010f7685: 8d4d9c                   lea ecx, [ebp - 0x64]
010f7688: ff1518104000             call dword ptr [0x401018]
010f768e: 8d857cfeffff             lea eax, [ebp - 0x184]
010f7694: 8d4d9c                   lea ecx, [ebp - 0x64]
010f7697: 50                       push eax
010f7698: 8d958cfeffff             lea edx, [ebp - 0x174]
010f769e: 51                       push ecx
010f769f: 8d459c                   lea eax, [ebp - 0x64]
010f76a2: 52                       push edx
010f76a3: 8d8d9cfeffff             lea ecx, [ebp - 0x164]
010f76a9: 50                       push eax
010f76aa: 8d559c                   lea edx, [ebp - 0x64]
010f76ad: 51                       push ecx
010f76ae: 8d85acfeffff             lea eax, [ebp - 0x154]
010f76b4: 52                       push edx
010f76b5: 8d4d9c                   lea ecx, [ebp - 0x64]
010f76b8: 50                       push eax
010f76b9: 8d95bcfeffff             lea edx, [ebp - 0x144]
010f76bf: 51                       push ecx
010f76c0: 8d459c                   lea eax, [ebp - 0x64]
010f76c3: 52                       push edx
010f76c4: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f76ca: 50                       push eax
010f76cb: 8d956cffffff             lea edx, [ebp - 0x94]
010f76d1: bf05000000               mov edi, 5
010f76d6: 51                       push ecx
010f76d7: 52                       push edx
010f76d8: c78584feffff00009ce8     mov dword ptr [ebp - 0x17c], 0xe89c0000
010f76e2: c78588feffffb2ce2a42     mov dword ptr [ebp - 0x178], 0x422aceb2
010f76ec: 89bd7cfeffff             mov dword ptr [ebp - 0x184], edi
010f76f2: c78594feffff00009094     mov dword ptr [ebp - 0x16c], 0x94900000
010f76fc: c78598feffffc7e308c2     mov dword ptr [ebp - 0x168], 0xc208e3c7
010f7706: 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010f770c: c785a4feffff9a99599c     mov dword ptr [ebp - 0x15c], 0x9c59999a
010f7716: c785a8feffff766bc341     mov dword ptr [ebp - 0x158], 0x41c36b76
010f7720: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
010f7726: c785b4feffff5c8fc205     mov dword ptr [ebp - 0x14c], 0x5c28f5c
010f7730: c785b8feffffcb6365c1     mov dword ptr [ebp - 0x148], 0xc16563cb
010f773a: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f7740: c785c4feffff82566048     mov dword ptr [ebp - 0x13c], 0x48605682
010f774a: c785c8feffff05e5f240     mov dword ptr [ebp - 0x138], 0x40f2e505
010f7754: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f775a: c785d4feffff22db9ec5     mov dword ptr [ebp - 0x12c], 0xc59edb22
010f7764: c785d8fefffff71c6740     mov dword ptr [ebp - 0x128], 0x40671cf7
010f776e: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f7774: ffd6                     call esi
010f7776: 50                       push eax
010f7777: 8d855cffffff             lea eax, [ebp - 0xa4]
010f777d: 50                       push eax
010f777e: ff1504104000             call dword ptr [0x401004]
010f7784: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
010f778a: 50                       push eax
010f778b: 51                       push ecx
010f778c: ffd6                     call esi
010f778e: 8b1d70124000             mov ebx, dword ptr [0x401270]
010f7794: 8d953cffffff             lea edx, [ebp - 0xc4]
010f779a: 50                       push eax
010f779b: 52                       push edx
010f779c: ffd3                     call ebx
010f779e: 50                       push eax
010f779f: 8d852cffffff             lea eax, [ebp - 0xd4]
010f77a5: 50                       push eax
010f77a6: ffd6                     call esi
010f77a8: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010f77ae: 50                       push eax
010f77af: 51                       push ecx
010f77b0: ffd3                     call ebx
010f77b2: 8d950cffffff             lea edx, [ebp - 0xf4]
010f77b8: 50                       push eax
010f77b9: 52                       push edx
010f77ba: ffd6                     call esi
010f77bc: 50                       push eax
010f77bd: 8d85fcfeffff             lea eax, [ebp - 0x104]
010f77c3: 50                       push eax
010f77c4: ffd3                     call ebx
010f77c6: 8d8decfeffff             lea ecx, [ebp - 0x114]
010f77cc: 50                       push eax
010f77cd: 51                       push ecx
010f77ce: ffd6                     call esi
010f77d0: 8d95dcfeffff             lea edx, [ebp - 0x124]
010f77d6: 50                       push eax
010f77d7: 52                       push edx
010f77d8: ffd3                     call ebx
010f77da: 8bd0                     mov edx, eax
010f77dc: 8d4d8c                   lea ecx, [ebp - 0x74]
010f77df: ff1518104000             call dword ptr [0x401018]
010f77e5: 8d85fcfeffff             lea eax, [ebp - 0x104]
010f77eb: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010f77f1: 50                       push eax
010f77f2: 8d953cffffff             lea edx, [ebp - 0xc4]
010f77f8: 51                       push ecx
010f77f9: 52                       push edx
010f77fa: 6a03                     push 3
010f77fc: ff1548104000             call dword ptr [0x401048]
010f7802: 83c410                   add esp, 0x10
010f7805: 8d858cfeffff             lea eax, [ebp - 0x174]
010f780b: 8d4d9c                   lea ecx, [ebp - 0x64]
010f780e: 8d959cfeffff             lea edx, [ebp - 0x164]
010f7814: 50                       push eax
010f7815: 51                       push ecx
010f7816: 8d459c                   lea eax, [ebp - 0x64]
010f7819: 52                       push edx
010f781a: 8d8dacfeffff             lea ecx, [ebp - 0x154]
010f7820: 50                       push eax
010f7821: 8d559c                   lea edx, [ebp - 0x64]
010f7824: 51                       push ecx
010f7825: 8d85bcfeffff             lea eax, [ebp - 0x144]
010f782b: 52                       push edx
010f782c: 8d4d9c                   lea ecx, [ebp - 0x64]
010f782f: 50                       push eax
010f7830: 8d95ccfeffff             lea edx, [ebp - 0x134]
010f7836: 51                       push ecx
010f7837: 8d459c                   lea eax, [ebp - 0x64]
010f783a: 52                       push edx
010f783b: 8d8d6cffffff             lea ecx, [ebp - 0x94]
010f7841: 50                       push eax
010f7842: 51                       push ecx
010f7843: c78594feffff000056e7     mov dword ptr [ebp - 0x16c], 0xe7560000
010f784d: c78598feffffb2ce2a42     mov dword ptr [ebp - 0x168], 0x422aceb2
010f7857: 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010f785d: c785a4feffff0000809c     mov dword ptr [ebp - 0x15c], 0x9c800000
010f7867: c785a8feffffb6aece41     mov dword ptr [ebp - 0x158], 0x41ceaeb6
010f7871: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
010f7877: c785b4feffff23dbf916     mov dword ptr [ebp - 0x14c], 0x16f9db23
010f7881: c785b8feffff131c6241     mov dword ptr [ebp - 0x148], 0x41621c13
010f788b: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f7891: c785c4feffff8ffcc1c0     mov dword ptr [ebp - 0x13c], 0xc0c1fc8f
010f789b: c785c8feffff14f1ec40     mov dword ptr [ebp - 0x138], 0x40ecf114
010f78a5: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f78ab: c785d4feffffe6a9b3ff     mov dword ptr [ebp - 0x12c], 0xffb3a9e6
010f78b5: c785d8feffffa6bd7040     mov dword ptr [ebp - 0x128], 0x4070bda6
010f78bf: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f78c5: ffd3                     call ebx
010f78c7: 8d955cffffff             lea edx, [ebp - 0xa4]
010f78cd: 50                       push eax
010f78ce: 52                       push edx
010f78cf: ffd6                     call esi
010f78d1: 50                       push eax
010f78d2: 8d854cffffff             lea eax, [ebp - 0xb4]
010f78d8: 50                       push eax
010f78d9: ffd3                     call ebx
010f78db: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
010f78e1: 50                       push eax
010f78e2: 51                       push ecx
010f78e3: ffd6                     call esi
010f78e5: 8d952cffffff             lea edx, [ebp - 0xd4]
010f78eb: 50                       push eax
010f78ec: 52                       push edx
010f78ed: ffd3                     call ebx
010f78ef: 50                       push eax
010f78f0: 8d851cffffff             lea eax, [ebp - 0xe4]
010f78f6: 50                       push eax
010f78f7: ffd6                     call esi
010f78f9: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010f78ff: 50                       push eax
010f7900: 51                       push ecx
010f7901: ffd3                     call ebx
010f7903: 8d95fcfeffff             lea edx, [ebp - 0x104]
010f7909: 50                       push eax
010f790a: 52                       push edx
010f790b: ffd6                     call esi
010f790d: 50                       push eax
010f790e: 8d85ecfeffff             lea eax, [ebp - 0x114]
010f7914: 50                       push eax
010f7915: ffd3                     call ebx
010f7917: 8b3518104000             mov esi, dword ptr [0x401018]
010f791d: 8bd0                     mov edx, eax
010f791f: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f7925: ffd6                     call esi
010f7927: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010f792d: 8d952cffffff             lea edx, [ebp - 0xd4]
010f7933: 51                       push ecx
010f7934: 8d854cffffff             lea eax, [ebp - 0xb4]
010f793a: 52                       push edx
010f793b: 8d8d6cffffff             lea ecx, [ebp - 0x94]
010f7941: 50                       push eax
010f7942: 51                       push ecx
010f7943: 6a04                     push 4
010f7945: ff1548104000             call dword ptr [0x401048]
010f794b: 83c414                   add esp, 0x14
010f794e: 8d558c                   lea edx, [ebp - 0x74]
010f7951: 8d857cffffff             lea eax, [ebp - 0x84]
010f7957: 8d8d6cffffff             lea ecx, [ebp - 0x94]
010f795d: 52                       push edx
010f795e: 50                       push eax
010f795f: 51                       push ecx
010f7960: ff15c0114000             call dword ptr [0x4011c0]
010f7966: 8bd0                     mov edx, eax
010f7968: 8d4dac                   lea ecx, [ebp - 0x54]
010f796b: ffd6                     call esi
010f796d: 9b                       wait 
010f796e: 68f47d0f01               push 0x10f7df4
010f7973: e954040000               jmp 0x10f7dcc
010f7978: ffd3                     call ebx
010f797a: 8d956cffffff             lea edx, [ebp - 0x94]
010f7980: 50                       push eax
010f7981: 52                       push edx
010f7982: ffd7                     call edi
010f7984: 8b1d18104000             mov ebx, dword ptr [0x401018]
010f798a: 8bd0                     mov edx, eax
010f798c: 8d4dcc                   lea ecx, [ebp - 0x34]
010f798f: ffd3                     call ebx
010f7991: 8d85ccfeffff             lea eax, [ebp - 0x134]
010f7997: 8d4dcc                   lea ecx, [ebp - 0x34]
010f799a: 50                       push eax
010f799b: 8d956cffffff             lea edx, [ebp - 0x94]
010f79a1: 51                       push ecx
010f79a2: 52                       push edx
010f79a3: c785d4feffff08000000     mov dword ptr [ebp - 0x12c], 8
010f79ad: c785ccfeffff02000000     mov dword ptr [ebp - 0x134], 2
010f79b7: ff15c0114000             call dword ptr [0x4011c0]
010f79bd: 8bd0                     mov edx, eax
010f79bf: 8d4ddc                   lea ecx, [ebp - 0x24]
010f79c2: ffd3                     call ebx
010f79c4: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010f79ca: 8d45dc                   lea eax, [ebp - 0x24]
010f79cd: 8d4ddc                   lea ecx, [ebp - 0x24]
010f79d0: 50                       push eax
010f79d1: 8d956cffffff             lea edx, [ebp - 0x94]
010f79d7: 51                       push ecx
010f79d8: 52                       push edx
010f79d9: ffd6                     call esi
010f79db: 8bd0                     mov edx, eax
010f79dd: 8d4d9c                   lea ecx, [ebp - 0x64]
010f79e0: ffd3                     call ebx
010f79e2: 8d45cc                   lea eax, [ebp - 0x34]
010f79e5: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f79eb: 50                       push eax
010f79ec: 8d956cffffff             lea edx, [ebp - 0x94]
010f79f2: bf05000000               mov edi, 5
010f79f7: 51                       push ecx
010f79f8: 52                       push edx
010f79f9: c785d4feffff7ffd9654     mov dword ptr [ebp - 0x12c], 0x5496fd7f
010f7a03: c785d8fefffffb21e93f     mov dword ptr [ebp - 0x128], 0x3fe921fb
010f7a0d: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f7a13: ff1504104000             call dword ptr [0x401004]
010f7a19: 8bd0                     mov edx, eax
010f7a1b: 8d4dbc                   lea ecx, [ebp - 0x44]
010f7a1e: ffd3                     call ebx
010f7a20: 8d858cfeffff             lea eax, [ebp - 0x174]
010f7a26: 8d4d9c                   lea ecx, [ebp - 0x64]
010f7a29: 50                       push eax
010f7a2a: 8d959cfeffff             lea edx, [ebp - 0x164]
010f7a30: 51                       push ecx
010f7a31: 8d459c                   lea eax, [ebp - 0x64]
010f7a34: 52                       push edx
010f7a35: 8d8dacfeffff             lea ecx, [ebp - 0x154]
010f7a3b: 50                       push eax
010f7a3c: 8d559c                   lea edx, [ebp - 0x64]
010f7a3f: 51                       push ecx
010f7a40: 8d85bcfeffff             lea eax, [ebp - 0x144]
010f7a46: 52                       push edx
010f7a47: 8d4d9c                   lea ecx, [ebp - 0x64]
010f7a4a: 50                       push eax
010f7a4b: 8d95ccfeffff             lea edx, [ebp - 0x134]
010f7a51: 51                       push ecx
010f7a52: 8d856cffffff             lea eax, [ebp - 0x94]
010f7a58: 52                       push edx
010f7a59: 50                       push eax
010f7a5a: c78594feffff01000000     mov dword ptr [ebp - 0x16c], 1
010f7a64: c7858cfeffff02000000     mov dword ptr [ebp - 0x174], 2
010f7a6e: c785a4feffff0a9f7f81     mov dword ptr [ebp - 0x15c], 0x817f9f0a
010f7a78: c785a8fefffffbff51bf     mov dword ptr [ebp - 0x158], 0xbf51fffb
010f7a82: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
010f7a88: c785b4feffff370f343e     mov dword ptr [ebp - 0x14c], 0x3e340f37
010f7a92: c785b8feffff65acfc3e     mov dword ptr [ebp - 0x148], 0x3efcac65
010f7a9c: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f7aa2: c785c4feffff519c2990     mov dword ptr [ebp - 0x13c], 0x90299c51
010f7aac: c785c8feffff8764c1be     mov dword ptr [ebp - 0x138], 0xbec16487
010f7ab6: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f7abc: c785d4feffff612829ab     mov dword ptr [ebp - 0x12c], 0xab292861
010f7ac6: c785d8feffff8a1a8c3e     mov dword ptr [ebp - 0x128], 0x3e8c1a8a
010f7ad0: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f7ad6: ffd6                     call esi
010f7ad8: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
010f7ade: 50                       push eax
010f7adf: 51                       push ecx
010f7ae0: ff1570124000             call dword ptr [0x401270]
010f7ae6: 8d954cffffff             lea edx, [ebp - 0xb4]
010f7aec: 50                       push eax
010f7aed: 52                       push edx
010f7aee: ffd6                     call esi
010f7af0: 50                       push eax
010f7af1: 8d853cffffff             lea eax, [ebp - 0xc4]
010f7af7: 50                       push eax
010f7af8: ff1570124000             call dword ptr [0x401270]
010f7afe: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
010f7b04: 50                       push eax
010f7b05: 51                       push ecx
010f7b06: ffd6                     call esi
010f7b08: 8d951cffffff             lea edx, [ebp - 0xe4]
010f7b0e: 50                       push eax
010f7b0f: 52                       push edx
010f7b10: ff1570124000             call dword ptr [0x401270]
010f7b16: 50                       push eax
010f7b17: 8d850cffffff             lea eax, [ebp - 0xf4]
010f7b1d: 50                       push eax
010f7b1e: ffd6                     call esi
010f7b20: 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010f7b26: 50                       push eax
010f7b27: 51                       push ecx
010f7b28: ff1570124000             call dword ptr [0x401270]
010f7b2e: 8bd0                     mov edx, eax
010f7b30: 8d4d8c                   lea ecx, [ebp - 0x74]
010f7b33: ffd3                     call ebx
010f7b35: 8d951cffffff             lea edx, [ebp - 0xe4]
010f7b3b: 8d853cffffff             lea eax, [ebp - 0xc4]
010f7b41: 52                       push edx
010f7b42: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
010f7b48: 50                       push eax
010f7b49: 51                       push ecx
010f7b4a: 6a03                     push 3
010f7b4c: ff1548104000             call dword ptr [0x401048]
010f7b52: 83c410                   add esp, 0x10
010f7b55: 8d958cfeffff             lea edx, [ebp - 0x174]
010f7b5b: 8d459c                   lea eax, [ebp - 0x64]
010f7b5e: 8d8d9cfeffff             lea ecx, [ebp - 0x164]
010f7b64: 52                       push edx
010f7b65: 50                       push eax
010f7b66: 8d559c                   lea edx, [ebp - 0x64]
010f7b69: 51                       push ecx
010f7b6a: 8d85acfeffff             lea eax, [ebp - 0x154]
010f7b70: 52                       push edx
010f7b71: 8d4d9c                   lea ecx, [ebp - 0x64]
010f7b74: 50                       push eax
010f7b75: 8d95bcfeffff             lea edx, [ebp - 0x144]
010f7b7b: 51                       push ecx
010f7b7c: 8d459c                   lea eax, [ebp - 0x64]
010f7b7f: 52                       push edx
010f7b80: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f7b86: 50                       push eax
010f7b87: 8d956cffffff             lea edx, [ebp - 0x94]
010f7b8d: 51                       push ecx
010f7b8e: 52                       push edx
010f7b8f: c78594feffff023248fe     mov dword ptr [ebp - 0x16c], 0xfe483202
010f7b99: c78598feffffffff8fbf     mov dword ptr [ebp - 0x168], 0xbf8fffff
010f7ba3: 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010f7ba9: c785a4feffff61a51a7e     mov dword ptr [ebp - 0x15c], 0x7e1aa561
010f7bb3: c785a8feffffecbf223f     mov dword ptr [ebp - 0x158], 0x3f22bfec
010f7bbd: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
010f7bc3: c785b4fefffffcfb06cd     mov dword ptr [ebp - 0x14c], 0xcd06fbfc
010f7bcd: c785b8feffffc9fcdcbe     mov dword ptr [ebp - 0x148], 0xbedcfcc9
010f7bd7: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f7bdd: c785c4feffffa926978c     mov dword ptr [ebp - 0x13c], 0x8c9726a9
010f7be7: c785c8feffff7892a93e     mov dword ptr [ebp - 0x138], 0x3ea99278
010f7bf1: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f7bf7: c785d4feffff29dfd0e7     mov dword ptr [ebp - 0x12c], 0xe7d0df29
010f7c01: c785d8feffffe418793e     mov dword ptr [ebp - 0x128], 0x3e7918e4
010f7c0b: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f7c11: ffd6                     call esi
010f7c13: 50                       push eax
010f7c14: 8d855cffffff             lea eax, [ebp - 0xa4]
010f7c1a: 50                       push eax
010f7c1b: ff1504104000             call dword ptr [0x401004]
010f7c21: 50                       push eax
010f7c22: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
010f7c28: 51                       push ecx
010f7c29: ffd6                     call esi
010f7c2b: 8d953cffffff             lea edx, [ebp - 0xc4]
010f7c31: 50                       push eax
010f7c32: 52                       push edx
010f7c33: ff1570124000             call dword ptr [0x401270]
010f7c39: 50                       push eax
010f7c3a: 8d852cffffff             lea eax, [ebp - 0xd4]
010f7c40: 50                       push eax
010f7c41: ffd6                     call esi
010f7c43: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010f7c49: 50                       push eax
010f7c4a: 51                       push ecx
010f7c4b: ff1570124000             call dword ptr [0x401270]
010f7c51: 8d950cffffff             lea edx, [ebp - 0xf4]
010f7c57: 50                       push eax
010f7c58: 52                       push edx
010f7c59: ffd6                     call esi
010f7c5b: 50                       push eax
010f7c5c: 8d85fcfeffff             lea eax, [ebp - 0x104]
010f7c62: 50                       push eax
010f7c63: ff1570124000             call dword ptr [0x401270]
010f7c69: 8bd0                     mov edx, eax
010f7c6b: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f7c71: ffd3                     call ebx
010f7c73: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010f7c79: 8d953cffffff             lea edx, [ebp - 0xc4]
010f7c7f: 51                       push ecx
010f7c80: 52                       push edx
010f7c81: 6a02                     push 2
010f7c83: ff1548104000             call dword ptr [0x401048]
010f7c89: 83c40c                   add esp, 0xc
010f7c8c: 8d85ccfeffff             lea eax, [ebp - 0x134]
010f7c92: 8d4dcc                   lea ecx, [ebp - 0x34]
010f7c95: 8d956cffffff             lea edx, [ebp - 0x94]
010f7c9b: 50                       push eax
010f7c9c: 51                       push ecx
010f7c9d: 52                       push edx
010f7c9e: c785d4feffff6443976d     mov dword ptr [ebp - 0x12c], 0x6d974364
010f7ca8: c785d8feffff305fe43f     mov dword ptr [ebp - 0x128], 0x3fe45f30
010f7cb2: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f7cb8: ff15c0114000             call dword ptr [0x4011c0]
010f7cbe: 50                       push eax
010f7cbf: ff154c124000             call dword ptr [0x40124c]
010f7cc5: d9fa                     fsqrt 
010f7cc7: 8d45bc                   lea eax, [ebp - 0x44]
010f7cca: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
010f7cd0: 50                       push eax
010f7cd1: dd9da4feffff             fstp qword ptr [ebp - 0x15c]
010f7cd7: ff154c124000             call dword ptr [0x40124c]
010f7cdd: d9ff                     fcos 
010f7cdf: 8d4dbc                   lea ecx, [ebp - 0x44]
010f7ce2: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f7ce8: 51                       push ecx
010f7ce9: dd9dc4feffff             fstp qword ptr [ebp - 0x13c]
010f7cef: ff154c124000             call dword ptr [0x40124c]
010f7cf5: d9fe                     fsin 
010f7cf7: 8d959cfeffff             lea edx, [ebp - 0x164]
010f7cfd: 8d85bcfeffff             lea eax, [ebp - 0x144]
010f7d03: 52                       push edx
010f7d04: 8d4d8c                   lea ecx, [ebp - 0x74]
010f7d07: 50                       push eax
010f7d08: 8d955cffffff             lea edx, [ebp - 0xa4]
010f7d0e: 51                       push ecx
010f7d0f: 52                       push edx
010f7d10: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f7d16: dd9db4feffff             fstp qword ptr [ebp - 0x14c]
010f7d1c: ffd6                     call esi
010f7d1e: 50                       push eax
010f7d1f: 8d45dc                   lea eax, [ebp - 0x24]
010f7d22: 8d8dacfeffff             lea ecx, [ebp - 0x154]
010f7d28: 50                       push eax
010f7d29: 8d954cffffff             lea edx, [ebp - 0xb4]
010f7d2f: 51                       push ecx
010f7d30: 52                       push edx
010f7d31: ffd6                     call esi
010f7d33: 50                       push eax
010f7d34: 8d857cffffff             lea eax, [ebp - 0x84]
010f7d3a: 50                       push eax
010f7d3b: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
010f7d41: 51                       push ecx
010f7d42: ffd6                     call esi
010f7d44: 8d952cffffff             lea edx, [ebp - 0xd4]
010f7d4a: 50                       push eax
010f7d4b: 52                       push edx
010f7d4c: ff1504104000             call dword ptr [0x401004]
010f7d52: 50                       push eax
010f7d53: 8d851cffffff             lea eax, [ebp - 0xe4]
010f7d59: 50                       push eax
010f7d5a: ffd6                     call esi
010f7d5c: 8bd0                     mov edx, eax
010f7d5e: 8d4dac                   lea ecx, [ebp - 0x54]
010f7d61: ffd3                     call ebx
010f7d63: 9b                       wait 
010f7d64: 68f47d0f01               push 0x10f7df4
010f7d69: eb61                     jmp 0x10f7dcc
010f7d6b: f645fc04                 test byte ptr [ebp - 4], 4
010f7d6f: 7409                     je 0x10f7d7a
010f7d71: 8d4dac                   lea ecx, [ebp - 0x54]
010f7d74: ff1524104000             call dword ptr [0x401024]
010f7d7a: 8d8ddcfeffff             lea ecx, [ebp - 0x124]
010f7d80: 8d95ecfeffff             lea edx, [ebp - 0x114]
010f7d86: 51                       push ecx
010f7d87: 8d85fcfeffff             lea eax, [ebp - 0x104]
010f7d8d: 52                       push edx
010f7d8e: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010f7d94: 50                       push eax
010f7d95: 8d951cffffff             lea edx, [ebp - 0xe4]
010f7d9b: 51                       push ecx
010f7d9c: 8d852cffffff             lea eax, [ebp - 0xd4]
010f7da2: 52                       push edx
010f7da3: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
010f7da9: 50                       push eax
010f7daa: 8d954cffffff             lea edx, [ebp - 0xb4]
010f7db0: 51                       push ecx
010f7db1: 8d855cffffff             lea eax, [ebp - 0xa4]
010f7db7: 52                       push edx
010f7db8: 8d8d6cffffff             lea ecx, [ebp - 0x94]
010f7dbe: 50                       push eax
010f7dbf: 51                       push ecx
010f7dc0: 6a0a                     push 0xa
010f7dc2: ff1548104000             call dword ptr [0x401048]
010f7dc8: 83c42c                   add esp, 0x2c
010f7dcb: c3                       ret 
010f7dcc: 8b3524104000             mov esi, dword ptr [0x401024]
010f7dd2: 8d4ddc                   lea ecx, [ebp - 0x24]
010f7dd5: ffd6                     call esi
010f7dd7: 8d4dcc                   lea ecx, [ebp - 0x34]
010f7dda: ffd6                     call esi
010f7ddc: 8d4dbc                   lea ecx, [ebp - 0x44]
010f7ddf: ffd6                     call esi
010f7de1: 8d4d9c                   lea ecx, [ebp - 0x64]
010f7de4: ffd6                     call esi
010f7de6: 8d4d8c                   lea ecx, [ebp - 0x74]
010f7de9: ffd6                     call esi
010f7deb: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f7df1: ffd6                     call esi
010f7df3: c3                       ret 
010f7df4: 8b4508                   mov eax, dword ptr [ebp + 8]
010f7df7: 8b4dac                   mov ecx, dword ptr [ebp - 0x54]
010f7dfa: 8bd0                     mov edx, eax
010f7dfc: 5f                       pop edi
010f7dfd: 5e                       pop esi
010f7dfe: 5b                       pop ebx
010f7dff: 890a                     mov dword ptr [edx], ecx
010f7e01: 8b4db0                   mov ecx, dword ptr [ebp - 0x50]
010f7e04: 894a04                   mov dword ptr [edx + 4], ecx
010f7e07: 8b4db4                   mov ecx, dword ptr [ebp - 0x4c]
010f7e0a: 894a08                   mov dword ptr [edx + 8], ecx
010f7e0d: 8b4db8                   mov ecx, dword ptr [ebp - 0x48]
010f7e10: 894a0c                   mov dword ptr [edx + 0xc], ecx
010f7e13: 8b4dec                   mov ecx, dword ptr [ebp - 0x14]
010f7e16: 64890d00000000           mov dword ptr fs:[0], ecx
010f7e1d: 8be5                     mov esp, ebp
010f7e1f: 5d                       pop ebp
010f7e20: c20800                   ret 8
010f7e30: 55                       push ebp
010f7e31: 8bec                     mov ebp, esp
010f7e33: 83ec0c                   sub esp, 0xc
010f7e36: 6886714100               push 0x417186
010f7e3b: 64a100000000             mov eax, dword ptr fs:[0]
010f7e41: 50                       push eax
010f7e42: 64892500000000           mov dword ptr fs:[0], esp
010f7e49: 81ec68010000             sub esp, 0x168
010f7e4f: 53                       push ebx
010f7e50: 56                       push esi
010f7e51: 57                       push edi
010f7e52: 8965f4                   mov dword ptr [ebp - 0xc], esp
010f7e55: c745f8685e4100           mov dword ptr [ebp - 8], 0x415e68
010f7e5c: 8b5d0c                   mov ebx, dword ptr [ebp + 0xc]
010f7e5f: 8b3520104000             mov esi, dword ptr [0x401020]
010f7e65: 33c0                     xor eax, eax
010f7e67: bf08000000               mov edi, 8
010f7e6c: 8bd3                     mov edx, ebx
010f7e6e: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f7e74: 8945dc                   mov dword ptr [ebp - 0x24], eax
010f7e77: 8945cc                   mov dword ptr [ebp - 0x34], eax
010f7e7a: 8945bc                   mov dword ptr [ebp - 0x44], eax
010f7e7d: 8945ac                   mov dword ptr [ebp - 0x54], eax
010f7e80: 89459c                   mov dword ptr [ebp - 0x64], eax
010f7e83: 89458c                   mov dword ptr [ebp - 0x74], eax
010f7e86: 89857cffffff             mov dword ptr [ebp - 0x84], eax
010f7e8c: 89856cffffff             mov dword ptr [ebp - 0x94], eax
010f7e92: 89855cffffff             mov dword ptr [ebp - 0xa4], eax
010f7e98: 89854cffffff             mov dword ptr [ebp - 0xb4], eax
010f7e9e: 89853cffffff             mov dword ptr [ebp - 0xc4], eax
010f7ea4: 89852cffffff             mov dword ptr [ebp - 0xd4], eax
010f7eaa: 89851cffffff             mov dword ptr [ebp - 0xe4], eax
010f7eb0: 89850cffffff             mov dword ptr [ebp - 0xf4], eax
010f7eb6: 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
010f7ebc: 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
010f7ec2: 8985ccfeffff             mov dword ptr [ebp - 0x134], eax
010f7ec8: 8985bcfeffff             mov dword ptr [ebp - 0x144], eax
010f7ece: 8985acfeffff             mov dword ptr [ebp - 0x154], eax
010f7ed4: 89859cfeffff             mov dword ptr [ebp - 0x164], eax
010f7eda: 89858cfeffff             mov dword ptr [ebp - 0x174], eax
010f7ee0: 89bde4feffff             mov dword ptr [ebp - 0x11c], edi
010f7ee6: c785dcfeffff02800000     mov dword ptr [ebp - 0x124], 0x8002
010f7ef0: ffd6                     call esi
010f7ef2: 50                       push eax
010f7ef3: 8d85dcfeffff             lea eax, [ebp - 0x124]
010f7ef9: 50                       push eax
010f7efa: ff150c114000             call dword ptr [0x40110c]
010f7f00: 6685c0                   test ax, ax
010f7f03: 0f84aa030000             je 0x10f82b3
010f7f09: 8bd3                     mov edx, ebx
010f7f0b: 8d8ddcfeffff             lea ecx, [ebp - 0x124]
010f7f11: ffd6                     call esi
010f7f13: 50                       push eax
010f7f14: 8bd3                     mov edx, ebx
010f7f16: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f7f1c: ffd6                     call esi
010f7f1e: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010f7f24: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f7f2a: 50                       push eax
010f7f2b: 51                       push ecx
010f7f2c: ffd6                     call esi
010f7f2e: 8bd0                     mov edx, eax
010f7f30: 8d4dbc                   lea ecx, [ebp - 0x44]
010f7f33: ff1518104000             call dword ptr [0x401018]
010f7f39: 8d958cfeffff             lea edx, [ebp - 0x174]
010f7f3f: 8d45bc                   lea eax, [ebp - 0x44]
010f7f42: 52                       push edx
010f7f43: 8d8d9cfeffff             lea ecx, [ebp - 0x164]
010f7f49: 50                       push eax
010f7f4a: 8d55bc                   lea edx, [ebp - 0x44]
010f7f4d: 51                       push ecx
010f7f4e: 8d85acfeffff             lea eax, [ebp - 0x154]
010f7f54: 52                       push edx
010f7f55: 8d4dbc                   lea ecx, [ebp - 0x44]
010f7f58: 50                       push eax
010f7f59: 8d95bcfeffff             lea edx, [ebp - 0x144]
010f7f5f: 51                       push ecx
010f7f60: 8d45bc                   lea eax, [ebp - 0x44]
010f7f63: 52                       push edx
010f7f64: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f7f6a: 50                       push eax
010f7f6b: 8d55bc                   lea edx, [ebp - 0x44]
010f7f6e: 51                       push ecx
010f7f6f: 8d85dcfeffff             lea eax, [ebp - 0x124]
010f7f75: 52                       push edx
010f7f76: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f7f7c: bf05000000               mov edi, 5
010f7f81: 50                       push eax
010f7f82: 51                       push ecx
010f7f83: c78594feffff0000a0b9     mov dword ptr [ebp - 0x16c], 0xb9a00000
010f7f8d: c78598feffff9809e6c1     mov dword ptr [ebp - 0x168], 0xc1e60998
010f7f97: 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010f7f9d: c785a4feffff000010b9     mov dword ptr [ebp - 0x15c], 0xb9100000
010f7fa7: c785a8feffffa44ffa41     mov dword ptr [ebp - 0x158], 0x41fa4fa4
010f7fb1: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
010f7fb7: c785b4feffff9a99997b     mov dword ptr [ebp - 0x14c], 0x7b99999a
010f7fc1: c785b8fefffffd89bec1     mov dword ptr [ebp - 0x148], 0xc1be89fd
010f7fcb: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f7fd1: c785c4feffff14ae4729     mov dword ptr [ebp - 0x13c], 0x2947ae14
010f7fdb: c785c8feffff71c06441     mov dword ptr [ebp - 0x138], 0x4164c071
010f7fe5: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f7feb: c785d4feffffeca353d7     mov dword ptr [ebp - 0x12c], 0xd753a3ec
010f7ff5: c785d8feffff7e13f5c0     mov dword ptr [ebp - 0x128], 0xc0f5137e
010f7fff: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f8005: c785e4feffff0c2a60f1     mov dword ptr [ebp - 0x11c], 0xf1602a0c
010f800f: c785e8feffffca8e6c40     mov dword ptr [ebp - 0x118], 0x406c8eca
010f8019: 89bddcfeffff             mov dword ptr [ebp - 0x124], edi
010f801f: ffd6                     call esi
010f8021: 8b1d70124000             mov ebx, dword ptr [0x401270]
010f8027: 8d956cffffff             lea edx, [ebp - 0x94]
010f802d: 50                       push eax
010f802e: 52                       push edx
010f802f: ffd3                     call ebx
010f8031: 50                       push eax
010f8032: 8d855cffffff             lea eax, [ebp - 0xa4]
010f8038: 50                       push eax
010f8039: ffd6                     call esi
010f803b: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
010f8041: 50                       push eax
010f8042: 51                       push ecx
010f8043: ffd3                     call ebx
010f8045: 8d953cffffff             lea edx, [ebp - 0xc4]
010f804b: 50                       push eax
010f804c: 52                       push edx
010f804d: ffd6                     call esi
010f804f: 50                       push eax
010f8050: 8d852cffffff             lea eax, [ebp - 0xd4]
010f8056: 50                       push eax
010f8057: ffd3                     call ebx
010f8059: 50                       push eax
010f805a: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010f8060: 51                       push ecx
010f8061: ffd6                     call esi
010f8063: 8d950cffffff             lea edx, [ebp - 0xf4]
010f8069: 50                       push eax
010f806a: 52                       push edx
010f806b: ffd3                     call ebx
010f806d: 50                       push eax
010f806e: 8d85fcfeffff             lea eax, [ebp - 0x104]
010f8074: 50                       push eax
010f8075: ffd6                     call esi
010f8077: 8d8decfeffff             lea ecx, [ebp - 0x114]
010f807d: 50                       push eax
010f807e: 51                       push ecx
010f807f: ffd3                     call ebx
010f8081: 8bd0                     mov edx, eax
010f8083: 8d4dac                   lea ecx, [ebp - 0x54]
010f8086: ff1518104000             call dword ptr [0x401018]
010f808c: 8d950cffffff             lea edx, [ebp - 0xf4]
010f8092: 8d852cffffff             lea eax, [ebp - 0xd4]
010f8098: 52                       push edx
010f8099: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
010f809f: 50                       push eax
010f80a0: 8d956cffffff             lea edx, [ebp - 0x94]
010f80a6: 51                       push ecx
010f80a7: 52                       push edx
010f80a8: 6a04                     push 4
010f80aa: ff1548104000             call dword ptr [0x401048]
010f80b0: 83c414                   add esp, 0x14
010f80b3: 8d859cfeffff             lea eax, [ebp - 0x164]
010f80b9: 8d4dbc                   lea ecx, [ebp - 0x44]
010f80bc: 8d95acfeffff             lea edx, [ebp - 0x154]
010f80c2: 50                       push eax
010f80c3: 51                       push ecx
010f80c4: 8d45bc                   lea eax, [ebp - 0x44]
010f80c7: 52                       push edx
010f80c8: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010f80ce: 50                       push eax
010f80cf: 8d55bc                   lea edx, [ebp - 0x44]
010f80d2: 51                       push ecx
010f80d3: 8d85ccfeffff             lea eax, [ebp - 0x134]
010f80d9: 52                       push edx
010f80da: 8d4dbc                   lea ecx, [ebp - 0x44]
010f80dd: 50                       push eax
010f80de: 8d95dcfeffff             lea edx, [ebp - 0x124]
010f80e4: 51                       push ecx
010f80e5: 8d45bc                   lea eax, [ebp - 0x44]
010f80e8: 52                       push edx
010f80e9: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f80ef: 50                       push eax
010f80f0: 51                       push ecx
010f80f1: c785a4feffff00001a12     mov dword ptr [ebp - 0x15c], 0x121a0000
010f80fb: c785a8feffff7fa92242     mov dword ptr [ebp - 0x158], 0x4222a97f
010f8105: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
010f810b: c785b4feffff66666656     mov dword ptr [ebp - 0x14c], 0x56666666
010f8115: c785b8feffffce35c641     mov dword ptr [ebp - 0x148], 0x41c635ce
010f811f: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f8125: c785c4feffff2731089c     mov dword ptr [ebp - 0x13c], 0x9c083127
010f812f: c785c8fefffff66c5b41     mov dword ptr [ebp - 0x138], 0x415b6cf6
010f8139: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f813f: c785d4feffff68226c78     mov dword ptr [ebp - 0x12c], 0x786c2268
010f8149: c785d8feffffe82ae740     mov dword ptr [ebp - 0x128], 0x40e72ae8
010f8153: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f8159: c785e4feffff1596d3f9     mov dword ptr [ebp - 0x11c], 0xf9d39615
010f8163: c785e8feffff4b436c40     mov dword ptr [ebp - 0x118], 0x406c434b
010f816d: 89bddcfeffff             mov dword ptr [ebp - 0x124], edi
010f8173: ffd3                     call ebx
010f8175: 8d956cffffff             lea edx, [ebp - 0x94]
010f817b: 50                       push eax
010f817c: 52                       push edx
010f817d: ffd6                     call esi
010f817f: 50                       push eax
010f8180: 8d855cffffff             lea eax, [ebp - 0xa4]
010f8186: 50                       push eax
010f8187: ffd3                     call ebx
010f8189: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
010f818f: 50                       push eax
010f8190: 51                       push ecx
010f8191: ffd6                     call esi
010f8193: 50                       push eax
010f8194: 8d953cffffff             lea edx, [ebp - 0xc4]
010f819a: 52                       push edx
010f819b: ffd3                     call ebx
010f819d: 50                       push eax
010f819e: 8d852cffffff             lea eax, [ebp - 0xd4]
010f81a4: 50                       push eax
010f81a5: ffd6                     call esi
010f81a7: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010f81ad: 50                       push eax
010f81ae: 51                       push ecx
010f81af: ffd3                     call ebx
010f81b1: 8d950cffffff             lea edx, [ebp - 0xf4]
010f81b7: 50                       push eax
010f81b8: 52                       push edx
010f81b9: ffd6                     call esi
010f81bb: 50                       push eax
010f81bc: 8d85fcfeffff             lea eax, [ebp - 0x104]
010f81c2: 50                       push eax
010f81c3: ffd3                     call ebx
010f81c5: 8bd0                     mov edx, eax
010f81c7: 8d4d9c                   lea ecx, [ebp - 0x64]
010f81ca: ff1518104000             call dword ptr [0x401018]
010f81d0: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010f81d6: 8d953cffffff             lea edx, [ebp - 0xc4]
010f81dc: 51                       push ecx
010f81dd: 8d855cffffff             lea eax, [ebp - 0xa4]
010f81e3: 52                       push edx
010f81e4: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f81ea: 50                       push eax
010f81eb: 51                       push ecx
010f81ec: 6a04                     push 4
010f81ee: ff1548104000             call dword ptr [0x401048]
010f81f4: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f81f7: 83c414                   add esp, 0x14
010f81fa: 8d856cffffff             lea eax, [ebp - 0x94]
010f8200: c785e4feffff6443976d     mov dword ptr [ebp - 0x11c], 0x6d974364
010f820a: 52                       push edx
010f820b: 50                       push eax
010f820c: c785e8feffff305fe43f     mov dword ptr [ebp - 0x118], 0x3fe45f30
010f8216: 89bddcfeffff             mov dword ptr [ebp - 0x124], edi
010f821c: e84ff3ffff               call 0x10f7570
010f8221: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f8224: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f822a: ff1520104000             call dword ptr [0x401020]
010f8230: 50                       push eax
010f8231: ff154c124000             call dword ptr [0x40124c]
010f8237: d9ed                     fldln2 
010f8239: 8d4dac                   lea ecx, [ebp - 0x54]
010f823c: 8d559c                   lea edx, [ebp - 0x64]
010f823f: 51                       push ecx
010f8240: 8d857cffffff             lea eax, [ebp - 0x84]
010f8246: d9c9                     fxch st(1)
010f8248: d9f1                     fyl2x 
010f824a: 52                       push edx
010f824b: 50                       push eax
010f824c: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f8252: dd9dc4feffff             fstp qword ptr [ebp - 0x13c]
010f8258: ff15c0114000             call dword ptr [0x4011c0]
010f825e: 8d8ddcfeffff             lea ecx, [ebp - 0x124]
010f8264: 50                       push eax
010f8265: 8d956cffffff             lea edx, [ebp - 0x94]
010f826b: 51                       push ecx
010f826c: 8d855cffffff             lea eax, [ebp - 0xa4]
010f8272: 52                       push edx
010f8273: 50                       push eax
010f8274: ffd6                     call esi
010f8276: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010f827c: 50                       push eax
010f827d: 8d954cffffff             lea edx, [ebp - 0xb4]
010f8283: 51                       push ecx
010f8284: 52                       push edx
010f8285: ffd6                     call esi
010f8287: 50                       push eax
010f8288: 8d853cffffff             lea eax, [ebp - 0xc4]
010f828e: 50                       push eax
010f828f: ffd3                     call ebx
010f8291: 8bd0                     mov edx, eax
010f8293: 8d4d8c                   lea ecx, [ebp - 0x74]
010f8296: ff1518104000             call dword ptr [0x401018]
010f829c: 8d8d6cffffff             lea ecx, [ebp - 0x94]
010f82a2: ff1524104000             call dword ptr [0x401024]
010f82a8: 9b                       wait 
010f82a9: 682a870f01               push 0x10f872a
010f82ae: e957040000               jmp 0x10f870a
010f82b3: 8d8ddcfeffff             lea ecx, [ebp - 0x124]
010f82b9: 8bd3                     mov edx, ebx
010f82bb: 51                       push ecx
010f82bc: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f82c2: 89bde4feffff             mov dword ptr [ebp - 0x11c], edi
010f82c8: c785dcfeffff02000000     mov dword ptr [ebp - 0x124], 2
010f82d2: ffd6                     call esi
010f82d4: 8d957cffffff             lea edx, [ebp - 0x84]
010f82da: 50                       push eax
010f82db: 52                       push edx
010f82dc: ff15c0114000             call dword ptr [0x4011c0]
010f82e2: 8b3d18104000             mov edi, dword ptr [0x401018]
010f82e8: 8bd0                     mov edx, eax
010f82ea: 8d4ddc                   lea ecx, [ebp - 0x24]
010f82ed: ffd7                     call edi
010f82ef: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010f82f5: 8d45dc                   lea eax, [ebp - 0x24]
010f82f8: 8d4ddc                   lea ecx, [ebp - 0x24]
010f82fb: 50                       push eax
010f82fc: 8d957cffffff             lea edx, [ebp - 0x84]
010f8302: 51                       push ecx
010f8303: 52                       push edx
010f8304: ffd6                     call esi
010f8306: 8bd0                     mov edx, eax
010f8308: 8d4dbc                   lea ecx, [ebp - 0x44]
010f830b: ffd7                     call edi
010f830d: bf05000000               mov edi, 5
010f8312: 8bd3                     mov edx, ebx
010f8314: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f831a: c785e4feffff7ffd9654     mov dword ptr [ebp - 0x11c], 0x5496fd7f
010f8324: c785e8fefffffb21e93f     mov dword ptr [ebp - 0x118], 0x3fe921fb
010f832e: 89bddcfeffff             mov dword ptr [ebp - 0x124], edi
010f8334: ff1520104000             call dword ptr [0x401020]
010f833a: 50                       push eax
010f833b: 8d85dcfeffff             lea eax, [ebp - 0x124]
010f8341: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f8347: 50                       push eax
010f8348: 51                       push ecx
010f8349: ff1504104000             call dword ptr [0x401004]
010f834f: 8bd0                     mov edx, eax
010f8351: 8d4dcc                   lea ecx, [ebp - 0x34]
010f8354: ff1518104000             call dword ptr [0x401018]
010f835a: 8d959cfeffff             lea edx, [ebp - 0x164]
010f8360: 8d45bc                   lea eax, [ebp - 0x44]
010f8363: 52                       push edx
010f8364: 8d8dacfeffff             lea ecx, [ebp - 0x154]
010f836a: 50                       push eax
010f836b: 8d55bc                   lea edx, [ebp - 0x44]
010f836e: 51                       push ecx
010f836f: 8d85bcfeffff             lea eax, [ebp - 0x144]
010f8375: 52                       push edx
010f8376: 8d4dbc                   lea ecx, [ebp - 0x44]
010f8379: 50                       push eax
010f837a: 8d95ccfeffff             lea edx, [ebp - 0x134]
010f8380: 51                       push ecx
010f8381: 8d45bc                   lea eax, [ebp - 0x44]
010f8384: 52                       push edx
010f8385: 8d8ddcfeffff             lea ecx, [ebp - 0x124]
010f838b: 50                       push eax
010f838c: 8d957cffffff             lea edx, [ebp - 0x84]
010f8392: 51                       push ecx
010f8393: 52                       push edx
010f8394: c785a4feffff01000000     mov dword ptr [ebp - 0x15c], 1
010f839e: c7859cfeffff02000000     mov dword ptr [ebp - 0x164], 2
010f83a8: c785b4feffff0a9f7f81     mov dword ptr [ebp - 0x14c], 0x817f9f0a
010f83b2: c785b8fefffffbff51bf     mov dword ptr [ebp - 0x148], 0xbf51fffb
010f83bc: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f83c2: c785c4feffff370f343e     mov dword ptr [ebp - 0x13c], 0x3e340f37
010f83cc: c785c8feffff65acfc3e     mov dword ptr [ebp - 0x138], 0x3efcac65
010f83d6: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f83dc: c785d4feffff519c2990     mov dword ptr [ebp - 0x12c], 0x90299c51
010f83e6: c785d8feffff8764c1be     mov dword ptr [ebp - 0x128], 0xbec16487
010f83f0: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f83f6: c785e4feffff612829ab     mov dword ptr [ebp - 0x11c], 0xab292861
010f8400: c785e8feffff8a1a8c3e     mov dword ptr [ebp - 0x118], 0x3e8c1a8a
010f840a: 89bddcfeffff             mov dword ptr [ebp - 0x124], edi
010f8410: ffd6                     call esi
010f8412: 8b1d70124000             mov ebx, dword ptr [0x401270]
010f8418: 50                       push eax
010f8419: 8d856cffffff             lea eax, [ebp - 0x94]
010f841f: 50                       push eax
010f8420: ffd3                     call ebx
010f8422: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
010f8428: 50                       push eax
010f8429: 51                       push ecx
010f842a: ffd6                     call esi
010f842c: 8d954cffffff             lea edx, [ebp - 0xb4]
010f8432: 50                       push eax
010f8433: 52                       push edx
010f8434: ffd3                     call ebx
010f8436: 50                       push eax
010f8437: 8d853cffffff             lea eax, [ebp - 0xc4]
010f843d: 50                       push eax
010f843e: ffd6                     call esi
010f8440: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
010f8446: 50                       push eax
010f8447: 51                       push ecx
010f8448: ffd3                     call ebx
010f844a: 8d951cffffff             lea edx, [ebp - 0xe4]
010f8450: 50                       push eax
010f8451: 52                       push edx
010f8452: ffd6                     call esi
010f8454: 50                       push eax
010f8455: 8d850cffffff             lea eax, [ebp - 0xf4]
010f845b: 50                       push eax
010f845c: ffd3                     call ebx
010f845e: 8bd0                     mov edx, eax
010f8460: 8d4dac                   lea ecx, [ebp - 0x54]
010f8463: ff1518104000             call dword ptr [0x401018]
010f8469: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
010f846f: 8d954cffffff             lea edx, [ebp - 0xb4]
010f8475: 51                       push ecx
010f8476: 8d856cffffff             lea eax, [ebp - 0x94]
010f847c: 52                       push edx
010f847d: 50                       push eax
010f847e: 6a03                     push 3
010f8480: ff1548104000             call dword ptr [0x401048]
010f8486: 83c410                   add esp, 0x10
010f8489: 8d8d9cfeffff             lea ecx, [ebp - 0x164]
010f848f: 8d55bc                   lea edx, [ebp - 0x44]
010f8492: 8d85acfeffff             lea eax, [ebp - 0x154]
010f8498: 51                       push ecx
010f8499: 52                       push edx
010f849a: 8d4dbc                   lea ecx, [ebp - 0x44]
010f849d: 50                       push eax
010f849e: 8d95bcfeffff             lea edx, [ebp - 0x144]
010f84a4: 51                       push ecx
010f84a5: 8d45bc                   lea eax, [ebp - 0x44]
010f84a8: 52                       push edx
010f84a9: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f84af: 50                       push eax
010f84b0: 8d55bc                   lea edx, [ebp - 0x44]
010f84b3: 51                       push ecx
010f84b4: 8d85dcfeffff             lea eax, [ebp - 0x124]
010f84ba: 52                       push edx
010f84bb: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f84c1: 50                       push eax
010f84c2: 51                       push ecx
010f84c3: c785a4feffff023248fe     mov dword ptr [ebp - 0x15c], 0xfe483202
010f84cd: c785a8feffffffff8fbf     mov dword ptr [ebp - 0x158], 0xbf8fffff
010f84d7: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
010f84dd: c785b4feffff61a51a7e     mov dword ptr [ebp - 0x14c], 0x7e1aa561
010f84e7: c785b8feffffecbf223f     mov dword ptr [ebp - 0x148], 0x3f22bfec
010f84f1: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f84f7: c785c4fefffffcfb06cd     mov dword ptr [ebp - 0x13c], 0xcd06fbfc
010f8501: c785c8feffffc9fcdcbe     mov dword ptr [ebp - 0x138], 0xbedcfcc9
010f850b: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f8511: c785d4feffffa926978c     mov dword ptr [ebp - 0x12c], 0x8c9726a9
010f851b: c785d8feffff7892a93e     mov dword ptr [ebp - 0x128], 0x3ea99278
010f8525: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f852b: c785e4feffff29dfd0e7     mov dword ptr [ebp - 0x11c], 0xe7d0df29
010f8535: c785e8feffffe418793e     mov dword ptr [ebp - 0x118], 0x3e7918e4
010f853f: 89bddcfeffff             mov dword ptr [ebp - 0x124], edi
010f8545: ffd6                     call esi
010f8547: 8d956cffffff             lea edx, [ebp - 0x94]
010f854d: 50                       push eax
010f854e: 52                       push edx
010f854f: ff1504104000             call dword ptr [0x401004]
010f8555: 50                       push eax
010f8556: 8d855cffffff             lea eax, [ebp - 0xa4]
010f855c: 50                       push eax
010f855d: ffd6                     call esi
010f855f: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
010f8565: 50                       push eax
010f8566: 51                       push ecx
010f8567: ffd3                     call ebx
010f8569: 8d953cffffff             lea edx, [ebp - 0xc4]
010f856f: 50                       push eax
010f8570: 52                       push edx
010f8571: ffd6                     call esi
010f8573: 50                       push eax
010f8574: 8d852cffffff             lea eax, [ebp - 0xd4]
010f857a: 50                       push eax
010f857b: ffd3                     call ebx
010f857d: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010f8583: 50                       push eax
010f8584: 51                       push ecx
010f8585: ffd6                     call esi
010f8587: 8d950cffffff             lea edx, [ebp - 0xf4]
010f858d: 50                       push eax
010f858e: 52                       push edx
010f858f: ffd3                     call ebx
010f8591: 8bd0                     mov edx, eax
010f8593: 8d4d9c                   lea ecx, [ebp - 0x64]
010f8596: ff1518104000             call dword ptr [0x401018]
010f859c: 8d852cffffff             lea eax, [ebp - 0xd4]
010f85a2: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
010f85a8: 50                       push eax
010f85a9: 51                       push ecx
010f85aa: 6a02                     push 2
010f85ac: ff1548104000             call dword ptr [0x401048]
010f85b2: 83c40c                   add esp, 0xc
010f85b5: 8d95dcfeffff             lea edx, [ebp - 0x124]
010f85bb: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f85c1: c785e4feffff6443976d     mov dword ptr [ebp - 0x11c], 0x6d974364
010f85cb: 52                       push edx
010f85cc: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f85cf: c785e8feffff305fe43f     mov dword ptr [ebp - 0x118], 0x3fe45f30
010f85d9: 89bddcfeffff             mov dword ptr [ebp - 0x124], edi
010f85df: ff1520104000             call dword ptr [0x401020]
010f85e5: 50                       push eax
010f85e6: 8d857cffffff             lea eax, [ebp - 0x84]
010f85ec: 50                       push eax
010f85ed: ff15c0114000             call dword ptr [0x4011c0]
010f85f3: 50                       push eax
010f85f4: ff154c124000             call dword ptr [0x40124c]
010f85fa: d9fa                     fsqrt 
010f85fc: 8d4dcc                   lea ecx, [ebp - 0x34]
010f85ff: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
010f8605: 51                       push ecx
010f8606: dd9da4feffff             fstp qword ptr [ebp - 0x15c]
010f860c: ff154c124000             call dword ptr [0x40124c]
010f8612: d9fe                     fsin 
010f8614: 8d55cc                   lea edx, [ebp - 0x34]
010f8617: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f861d: 52                       push edx
010f861e: dd9dc4feffff             fstp qword ptr [ebp - 0x13c]
010f8624: ff154c124000             call dword ptr [0x40124c]
010f862a: d9ff                     fcos 
010f862c: 8d859cfeffff             lea eax, [ebp - 0x164]
010f8632: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010f8638: 50                       push eax
010f8639: 8d55ac                   lea edx, [ebp - 0x54]
010f863c: 51                       push ecx
010f863d: 8d856cffffff             lea eax, [ebp - 0x94]
010f8643: 52                       push edx
010f8644: 50                       push eax
010f8645: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f864b: dd9db4feffff             fstp qword ptr [ebp - 0x14c]
010f8651: ffd6                     call esi
010f8653: 8d4ddc                   lea ecx, [ebp - 0x24]
010f8656: 50                       push eax
010f8657: 8d95acfeffff             lea edx, [ebp - 0x154]
010f865d: 51                       push ecx
010f865e: 8d855cffffff             lea eax, [ebp - 0xa4]
010f8664: 52                       push edx
010f8665: 50                       push eax
010f8666: ffd6                     call esi
010f8668: 8d4d9c                   lea ecx, [ebp - 0x64]
010f866b: 50                       push eax
010f866c: 8d954cffffff             lea edx, [ebp - 0xb4]
010f8672: 51                       push ecx
010f8673: 52                       push edx
010f8674: ffd6                     call esi
010f8676: 50                       push eax
010f8677: 8d853cffffff             lea eax, [ebp - 0xc4]
010f867d: 50                       push eax
010f867e: ffd3                     call ebx
010f8680: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
010f8686: 50                       push eax
010f8687: 51                       push ecx
010f8688: ffd6                     call esi
010f868a: 8bd0                     mov edx, eax
010f868c: 8d4d8c                   lea ecx, [ebp - 0x74]
010f868f: ff1518104000             call dword ptr [0x401018]
010f8695: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
010f869b: ff1524104000             call dword ptr [0x401024]
010f86a1: 9b                       wait 
010f86a2: 682a870f01               push 0x10f872a
010f86a7: eb61                     jmp 0x10f870a
010f86a9: f645fc04                 test byte ptr [ebp - 4], 4
010f86ad: 7409                     je 0x10f86b8
010f86af: 8d4d8c                   lea ecx, [ebp - 0x74]
010f86b2: ff1524104000             call dword ptr [0x401024]
010f86b8: 8d95ecfeffff             lea edx, [ebp - 0x114]
010f86be: 8d85fcfeffff             lea eax, [ebp - 0x104]
010f86c4: 52                       push edx
010f86c5: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010f86cb: 50                       push eax
010f86cc: 8d951cffffff             lea edx, [ebp - 0xe4]
010f86d2: 51                       push ecx
010f86d3: 8d852cffffff             lea eax, [ebp - 0xd4]
010f86d9: 52                       push edx
010f86da: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
010f86e0: 50                       push eax
010f86e1: 8d954cffffff             lea edx, [ebp - 0xb4]
010f86e7: 51                       push ecx
010f86e8: 8d855cffffff             lea eax, [ebp - 0xa4]
010f86ee: 52                       push edx
010f86ef: 8d8d6cffffff             lea ecx, [ebp - 0x94]
010f86f5: 50                       push eax
010f86f6: 8d957cffffff             lea edx, [ebp - 0x84]
010f86fc: 51                       push ecx
010f86fd: 52                       push edx
010f86fe: 6a0a                     push 0xa
010f8700: ff1548104000             call dword ptr [0x401048]
010f8706: 83c42c                   add esp, 0x2c
010f8709: c3                       ret 
010f870a: 8b3524104000             mov esi, dword ptr [0x401024]
010f8710: 8d4ddc                   lea ecx, [ebp - 0x24]
010f8713: ffd6                     call esi
010f8715: 8d4dcc                   lea ecx, [ebp - 0x34]
010f8718: ffd6                     call esi
010f871a: 8d4dbc                   lea ecx, [ebp - 0x44]
010f871d: ffd6                     call esi
010f871f: 8d4dac                   lea ecx, [ebp - 0x54]
010f8722: ffd6                     call esi
010f8724: 8d4d9c                   lea ecx, [ebp - 0x64]
010f8727: ffd6                     call esi
010f8729: c3                       ret 
010f872a: 8b4508                   mov eax, dword ptr [ebp + 8]
010f872d: 8b558c                   mov edx, dword ptr [ebp - 0x74]
010f8730: 8bc8                     mov ecx, eax
010f8732: 5f                       pop edi
010f8733: 5e                       pop esi
010f8734: 5b                       pop ebx
010f8735: 8911                     mov dword ptr [ecx], edx
010f8737: 8b5590                   mov edx, dword ptr [ebp - 0x70]
010f873a: 895104                   mov dword ptr [ecx + 4], edx
010f873d: 8b5594                   mov edx, dword ptr [ebp - 0x6c]
010f8740: 895108                   mov dword ptr [ecx + 8], edx
010f8743: 8b5598                   mov edx, dword ptr [ebp - 0x68]
010f8746: 89510c                   mov dword ptr [ecx + 0xc], edx
010f8749: 8b4dec                   mov ecx, dword ptr [ebp - 0x14]
010f874c: 64890d00000000           mov dword ptr fs:[0], ecx
010f8753: 8be5                     mov esp, ebp
010f8755: 5d                       pop ebp
010f8756: c20800                   ret 8
010f8760: 55                       push ebp
010f8761: 8bec                     mov ebp, esp
010f8763: 83ec0c                   sub esp, 0xc
010f8766: 6886714100               push 0x417186
010f876b: 64a100000000             mov eax, dword ptr fs:[0]
010f8771: 50                       push eax
010f8772: 64892500000000           mov dword ptr fs:[0], esp
010f8779: 81ec88010000             sub esp, 0x188
010f877f: 53                       push ebx
010f8780: 56                       push esi
010f8781: 57                       push edi
010f8782: 8965f4                   mov dword ptr [ebp - 0xc], esp
010f8785: c745f8785e4100           mov dword ptr [ebp - 8], 0x415e78
010f878c: 8b5d0c                   mov ebx, dword ptr [ebp + 0xc]
010f878f: 8b3520104000             mov esi, dword ptr [0x401020]
010f8795: 33c0                     xor eax, eax
010f8797: bf08000000               mov edi, 8
010f879c: 8bd3                     mov edx, ebx
010f879e: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010f87a4: 8945dc                   mov dword ptr [ebp - 0x24], eax
010f87a7: 8945cc                   mov dword ptr [ebp - 0x34], eax
010f87aa: 8945bc                   mov dword ptr [ebp - 0x44], eax
010f87ad: 8945ac                   mov dword ptr [ebp - 0x54], eax
010f87b0: 89459c                   mov dword ptr [ebp - 0x64], eax
010f87b3: 89458c                   mov dword ptr [ebp - 0x74], eax
010f87b6: 89857cffffff             mov dword ptr [ebp - 0x84], eax
010f87bc: 89856cffffff             mov dword ptr [ebp - 0x94], eax
010f87c2: 89855cffffff             mov dword ptr [ebp - 0xa4], eax
010f87c8: 89854cffffff             mov dword ptr [ebp - 0xb4], eax
010f87ce: 89853cffffff             mov dword ptr [ebp - 0xc4], eax
010f87d4: 89852cffffff             mov dword ptr [ebp - 0xd4], eax
010f87da: 89851cffffff             mov dword ptr [ebp - 0xe4], eax
010f87e0: 89850cffffff             mov dword ptr [ebp - 0xf4], eax
010f87e6: 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
010f87ec: 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
010f87f2: 8985dcfeffff             mov dword ptr [ebp - 0x124], eax
010f87f8: 8985bcfeffff             mov dword ptr [ebp - 0x144], eax
010f87fe: 8985acfeffff             mov dword ptr [ebp - 0x154], eax
010f8804: 89859cfeffff             mov dword ptr [ebp - 0x164], eax
010f880a: 89858cfeffff             mov dword ptr [ebp - 0x174], eax
010f8810: 89857cfeffff             mov dword ptr [ebp - 0x184], eax
010f8816: 89856cfeffff             mov dword ptr [ebp - 0x194], eax
010f881c: 89bdd4feffff             mov dword ptr [ebp - 0x12c], edi
010f8822: c785ccfeffff02800000     mov dword ptr [ebp - 0x134], 0x8002
010f882c: ffd6                     call esi
010f882e: 50                       push eax
010f882f: 8d85ccfeffff             lea eax, [ebp - 0x134]
010f8835: 50                       push eax
010f8836: ff150c114000             call dword ptr [0x40110c]
010f883c: 6685c0                   test ax, ax
010f883f: 0f844d040000             je 0x10f8c92
010f8845: 8bd3                     mov edx, ebx
010f8847: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f884d: ffd6                     call esi
010f884f: 50                       push eax
010f8850: 8bd3                     mov edx, ebx
010f8852: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010f8858: ffd6                     call esi
010f885a: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010f8860: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f8866: 50                       push eax
010f8867: 51                       push ecx
010f8868: ffd6                     call esi
010f886a: 8bd0                     mov edx, eax
010f886c: 8d4dbc                   lea ecx, [ebp - 0x44]
010f886f: ff1518104000             call dword ptr [0x401018]
010f8875: bf05000000               mov edi, 5
010f887a: 8bd3                     mov edx, ebx
010f887c: 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010f8882: c78584feffff00606a44     mov dword ptr [ebp - 0x17c], 0x446a6000
010f888c: c78588feffff0bd491c2     mov dword ptr [ebp - 0x178], 0xc291d40b
010f8896: 89bd7cfeffff             mov dword ptr [ebp - 0x184], edi
010f889c: c78594feffff00009f6e     mov dword ptr [ebp - 0x16c], 0x6e9f0000
010f88a6: c78598feffffc48e7242     mov dword ptr [ebp - 0x168], 0x42728ec4
010f88b0: 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010f88b6: c785a4feffff00009c82     mov dword ptr [ebp - 0x15c], 0x829c0000
010f88c0: c785a8feffff60ff27c2     mov dword ptr [ebp - 0x158], 0xc227ff60
010f88ca: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
010f88d0: c785b4feffffcdcc8c3b     mov dword ptr [ebp - 0x14c], 0x3b8ccccd
010f88da: c785b8feffff0be7c541     mov dword ptr [ebp - 0x148], 0x41c5e70b
010f88e4: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f88ea: c785c4feffffb4c876ae     mov dword ptr [ebp - 0x13c], 0xae76c8b4
010f88f4: c785c8feffff982a50c1     mov dword ptr [ebp - 0x138], 0xc1502a98
010f88fe: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f8904: c785d4feffff630b410e     mov dword ptr [ebp - 0x12c], 0xe410b63
010f890e: c785d8fefffff89fc040     mov dword ptr [ebp - 0x128], 0x40c09ff8
010f8918: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f891e: ff1520104000             call dword ptr [0x401020]
010f8924: 50                       push eax
010f8925: 8d957cfeffff             lea edx, [ebp - 0x184]
010f892b: 8d45bc                   lea eax, [ebp - 0x44]
010f892e: 52                       push edx
010f892f: 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010f8935: 50                       push eax
010f8936: 8d55bc                   lea edx, [ebp - 0x44]
010f8939: 51                       push ecx
010f893a: 8d859cfeffff             lea eax, [ebp - 0x164]
010f8940: 52                       push edx
010f8941: 8d4dbc                   lea ecx, [ebp - 0x44]
010f8944: 50                       push eax
010f8945: 8d95acfeffff             lea edx, [ebp - 0x154]
010f894b: 51                       push ecx
010f894c: 8d45bc                   lea eax, [ebp - 0x44]
010f894f: 52                       push edx
010f8950: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010f8956: 50                       push eax
010f8957: 8d55bc                   lea edx, [ebp - 0x44]
010f895a: 51                       push ecx
010f895b: 8d85ccfeffff             lea eax, [ebp - 0x134]
010f8961: 52                       push edx
010f8962: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f8968: 50                       push eax
010f8969: 51                       push ecx
010f896a: ffd6                     call esi
010f896c: 8b1d70124000             mov ebx, dword ptr [0x401270]
010f8972: 8d956cffffff             lea edx, [ebp - 0x94]
010f8978: 50                       push eax
010f8979: 52                       push edx
010f897a: ffd3                     call ebx
010f897c: 50                       push eax
010f897d: 8d855cffffff             lea eax, [ebp - 0xa4]
010f8983: 50                       push eax
010f8984: ffd6                     call esi
010f8986: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
010f898c: 50                       push eax
010f898d: 51                       push ecx
010f898e: ffd3                     call ebx
010f8990: 8d953cffffff             lea edx, [ebp - 0xc4]
010f8996: 50                       push eax
010f8997: 52                       push edx
010f8998: ffd6                     call esi
010f899a: 50                       push eax
010f899b: 8d852cffffff             lea eax, [ebp - 0xd4]
010f89a1: 50                       push eax
010f89a2: ffd3                     call ebx
010f89a4: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010f89aa: 50                       push eax
010f89ab: 51                       push ecx
010f89ac: ffd6                     call esi
010f89ae: 8d950cffffff             lea edx, [ebp - 0xf4]
010f89b4: 50                       push eax
010f89b5: 52                       push edx
010f89b6: ffd3                     call ebx
010f89b8: 50                       push eax
010f89b9: 8d85fcfeffff             lea eax, [ebp - 0x104]
010f89bf: 50                       push eax
010f89c0: ffd6                     call esi
010f89c2: 8d8decfeffff             lea ecx, [ebp - 0x114]
010f89c8: 50                       push eax
010f89c9: 51                       push ecx
010f89ca: ffd3                     call ebx
010f89cc: 8d95dcfeffff             lea edx, [ebp - 0x124]
010f89d2: 50                       push eax
010f89d3: 52                       push edx
010f89d4: ffd6                     call esi
010f89d6: 8bd0                     mov edx, eax
010f89d8: 8d4dac                   lea ecx, [ebp - 0x54]
010f89db: ff1518104000             call dword ptr [0x401018]
010f89e1: 8d85ecfeffff             lea eax, [ebp - 0x114]
010f89e7: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010f89ed: 50                       push eax
010f89ee: 8d952cffffff             lea edx, [ebp - 0xd4]
010f89f4: 51                       push ecx
010f89f5: 8d854cffffff             lea eax, [ebp - 0xb4]
010f89fb: 52                       push edx
010f89fc: 8d8d6cffffff             lea ecx, [ebp - 0x94]
010f8a02: 50                       push eax
010f8a03: 51                       push ecx
010f8a04: 57                       push edi
010f8a05: ff1548104000             call dword ptr [0x401048]
010f8a0b: 83c418                   add esp, 0x18
010f8a0e: 8d957cfeffff             lea edx, [ebp - 0x184]
010f8a14: 8d45bc                   lea eax, [ebp - 0x44]
010f8a17: 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010f8a1d: 52                       push edx
010f8a1e: 50                       push eax
010f8a1f: 8d55bc                   lea edx, [ebp - 0x44]
010f8a22: 51                       push ecx
010f8a23: 8d859cfeffff             lea eax, [ebp - 0x164]
010f8a29: 52                       push edx
010f8a2a: 8d4dbc                   lea ecx, [ebp - 0x44]
010f8a2d: 50                       push eax
010f8a2e: 8d95acfeffff             lea edx, [ebp - 0x154]
010f8a34: 51                       push ecx
010f8a35: 8d45bc                   lea eax, [ebp - 0x44]
010f8a38: 52                       push edx
010f8a39: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010f8a3f: 50                       push eax
010f8a40: 8d55bc                   lea edx, [ebp - 0x44]
010f8a43: 51                       push ecx
010f8a44: 8d85ccfeffff             lea eax, [ebp - 0x134]
010f8a4a: 52                       push edx
010f8a4b: 8d4dbc                   lea ecx, [ebp - 0x44]
010f8a4e: 50                       push eax
010f8a4f: c78584feffff00a09f1e     mov dword ptr [ebp - 0x17c], 0x1e9fa000
010f8a59: c78588feffffcabbb642     mov dword ptr [ebp - 0x178], 0x42b6bbca
010f8a63: 89bd7cfeffff             mov dword ptr [ebp - 0x184], edi
010f8a69: c78594feffff0000d09b     mov dword ptr [ebp - 0x16c], 0x9bd00000
010f8a73: c78598feffffadb45842     mov dword ptr [ebp - 0x168], 0x4258b4ad
010f8a7d: 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010f8a83: c785a4feffff0000e077     mov dword ptr [ebp - 0x15c], 0x77e00000
010f8a8d: c785a8feffff5fd1eb41     mov dword ptr [ebp - 0x158], 0x41ebd15f
010f8a97: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
010f8a9d: c785b4feffff85eb5100     mov dword ptr [ebp - 0x14c], 0x51eb85
010f8aa7: c785b8feffff2a6b7541     mov dword ptr [ebp - 0x148], 0x41756b2a
010f8ab1: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f8ab7: c785c4feffffe17a14ae     mov dword ptr [ebp - 0x13c], 0xae147ae1
010f8ac1: c785c8feffffa9e9f840     mov dword ptr [ebp - 0x138], 0x40f8e9a9
010f8acb: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f8ad1: c785d4feffffcec133a1     mov dword ptr [ebp - 0x12c], 0xa133c1ce
010f8adb: c785d8feffff692f7640     mov dword ptr [ebp - 0x128], 0x40762f69
010f8ae5: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f8aeb: 51                       push ecx
010f8aec: 8d957cffffff             lea edx, [ebp - 0x84]
010f8af2: 52                       push edx
010f8af3: ffd3                     call ebx
010f8af5: 50                       push eax
010f8af6: 8d856cffffff             lea eax, [ebp - 0x94]
010f8afc: 50                       push eax
010f8afd: ffd6                     call esi
010f8aff: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
010f8b05: 50                       push eax
010f8b06: 51                       push ecx
010f8b07: ffd3                     call ebx
010f8b09: 8d954cffffff             lea edx, [ebp - 0xb4]
010f8b0f: 50                       push eax
010f8b10: 52                       push edx
010f8b11: ffd6                     call esi
010f8b13: 50                       push eax
010f8b14: 8d853cffffff             lea eax, [ebp - 0xc4]
010f8b1a: 50                       push eax
010f8b1b: ffd3                     call ebx
010f8b1d: 8d8d2cffffff             lea ecx, [ebp - 0xd4]
010f8b23: 50                       push eax
010f8b24: 51                       push ecx
010f8b25: ffd6                     call esi
010f8b27: 8d951cffffff             lea edx, [ebp - 0xe4]
010f8b2d: 50                       push eax
010f8b2e: 52                       push edx
010f8b2f: ffd3                     call ebx
010f8b31: 50                       push eax
010f8b32: 8d850cffffff             lea eax, [ebp - 0xf4]
010f8b38: 50                       push eax
010f8b39: ffd6                     call esi
010f8b3b: 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010f8b41: 50                       push eax
010f8b42: 51                       push ecx
010f8b43: ffd3                     call ebx
010f8b45: 8d95ecfeffff             lea edx, [ebp - 0x114]
010f8b4b: 50                       push eax
010f8b4c: 52                       push edx
010f8b4d: ffd6                     call esi
010f8b4f: 50                       push eax
010f8b50: 8d85dcfeffff             lea eax, [ebp - 0x124]
010f8b56: 50                       push eax
010f8b57: ffd3                     call ebx
010f8b59: 8bd0                     mov edx, eax
010f8b5b: 8d4d9c                   lea ecx, [ebp - 0x64]
010f8b5e: ff1518104000             call dword ptr [0x401018]
010f8b64: 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010f8b6a: 8d951cffffff             lea edx, [ebp - 0xe4]
010f8b70: 51                       push ecx
010f8b71: 8d853cffffff             lea eax, [ebp - 0xc4]
010f8b77: 52                       push edx
010f8b78: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
010f8b7e: 50                       push eax
010f8b7f: 8d957cffffff             lea edx, [ebp - 0x84]
010f8b85: 51                       push ecx
010f8b86: 52                       push edx
010f8b87: 57                       push edi
010f8b88: ff1548104000             call dword ptr [0x401048]
010f8b8e: 8b450c                   mov eax, dword ptr [ebp + 0xc]
010f8b91: 83c418                   add esp, 0x18
010f8b94: 8d8d6cffffff             lea ecx, [ebp - 0x94]
010f8b9a: c78594feffff6443976d     mov dword ptr [ebp - 0x16c], 0x6d974364
010f8ba4: 50                       push eax
010f8ba5: 51                       push ecx
010f8ba6: c78598feffff305fe43f     mov dword ptr [ebp - 0x168], 0x3fe45f30
010f8bb0: 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010f8bb6: e8e583fbff               call 0x10b0fa0
010f8bbb: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f8bbe: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f8bc4: ff1520104000             call dword ptr [0x401020]
010f8bca: 50                       push eax
010f8bcb: ff154c124000             call dword ptr [0x40124c]
010f8bd1: d9ed                     fldln2 
010f8bd3: 8d55ac                   lea edx, [ebp - 0x54]
010f8bd6: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f8bdc: c785b4feffff01000000     mov dword ptr [ebp - 0x14c], 1
010f8be6: c785acfeffff02000000     mov dword ptr [ebp - 0x154], 2
010f8bf0: d9c9                     fxch st(1)
010f8bf2: d9f1                     fyl2x 
010f8bf4: 52                       push edx
010f8bf5: dd9dc4feffff             fstp qword ptr [ebp - 0x13c]
010f8bfb: 8b3dc0114000             mov edi, dword ptr [0x4011c0]
010f8c01: 8d459c                   lea eax, [ebp - 0x64]
010f8c04: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f8c0a: 50                       push eax
010f8c0b: 51                       push ecx
010f8c0c: ffd7                     call edi
010f8c0e: 50                       push eax
010f8c0f: 8d958cfeffff             lea edx, [ebp - 0x174]
010f8c15: 8d856cffffff             lea eax, [ebp - 0x94]
010f8c1b: 52                       push edx
010f8c1c: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010f8c22: 50                       push eax
010f8c23: 8d955cffffff             lea edx, [ebp - 0xa4]
010f8c29: 51                       push ecx
010f8c2a: 52                       push edx
010f8c2b: ffd6                     call esi
010f8c2d: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f8c30: 50                       push eax
010f8c31: 8d85acfeffff             lea eax, [ebp - 0x154]
010f8c37: 8d8d9cfeffff             lea ecx, [ebp - 0x164]
010f8c3d: 50                       push eax
010f8c3e: ff1520104000             call dword ptr [0x401020]
010f8c44: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
010f8c4a: 50                       push eax
010f8c4b: 51                       push ecx
010f8c4c: ffd7                     call edi
010f8c4e: 8d953cffffff             lea edx, [ebp - 0xc4]
010f8c54: 50                       push eax
010f8c55: 52                       push edx
010f8c56: ff1504104000             call dword ptr [0x401004]
010f8c5c: 50                       push eax
010f8c5d: 8d852cffffff             lea eax, [ebp - 0xd4]
010f8c63: 50                       push eax
010f8c64: ffd6                     call esi
010f8c66: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010f8c6c: 50                       push eax
010f8c6d: 51                       push ecx
010f8c6e: ffd3                     call ebx
010f8c70: 8bd0                     mov edx, eax
010f8c72: 8d4d8c                   lea ecx, [ebp - 0x74]
010f8c75: ff1518104000             call dword ptr [0x401018]
010f8c7b: 8d8d6cffffff             lea ecx, [ebp - 0x94]
010f8c81: ff1524104000             call dword ptr [0x401024]
010f8c87: 9b                       wait 
010f8c88: 680e910f01               push 0x10f910e
010f8c8d: e95c040000               jmp 0x10f90ee
010f8c92: 8d95ccfeffff             lea edx, [ebp - 0x134]
010f8c98: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010f8c9e: 52                       push edx
010f8c9f: 8bd3                     mov edx, ebx
010f8ca1: 89bdd4feffff             mov dword ptr [ebp - 0x12c], edi
010f8ca7: c785ccfeffff02000000     mov dword ptr [ebp - 0x134], 2
010f8cb1: ffd6                     call esi
010f8cb3: 50                       push eax
010f8cb4: 8d857cffffff             lea eax, [ebp - 0x84]
010f8cba: 50                       push eax
010f8cbb: ff15c0114000             call dword ptr [0x4011c0]
010f8cc1: 8b3d18104000             mov edi, dword ptr [0x401018]
010f8cc7: 8bd0                     mov edx, eax
010f8cc9: 8d4ddc                   lea ecx, [ebp - 0x24]
010f8ccc: ffd7                     call edi
010f8cce: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010f8cd4: 8d4ddc                   lea ecx, [ebp - 0x24]
010f8cd7: 8d55dc                   lea edx, [ebp - 0x24]
010f8cda: 51                       push ecx
010f8cdb: 8d857cffffff             lea eax, [ebp - 0x84]
010f8ce1: 52                       push edx
010f8ce2: 50                       push eax
010f8ce3: ffd6                     call esi
010f8ce5: 8bd0                     mov edx, eax
010f8ce7: 8d4dbc                   lea ecx, [ebp - 0x44]
010f8cea: ffd7                     call edi
010f8cec: bf05000000               mov edi, 5
010f8cf1: 8bd3                     mov edx, ebx
010f8cf3: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010f8cf9: c785d4feffff08e24e7f     mov dword ptr [ebp - 0x12c], 0x7f4ee208
010f8d03: c785d8feffff7cd90240     mov dword ptr [ebp - 0x128], 0x4002d97c
010f8d0d: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f8d13: ff1520104000             call dword ptr [0x401020]
010f8d19: 8b1d04104000             mov ebx, dword ptr [0x401004]
010f8d1f: 8d8dccfeffff             lea ecx, [ebp - 0x134]
010f8d25: 50                       push eax
010f8d26: 8d957cffffff             lea edx, [ebp - 0x84]
010f8d2c: 51                       push ecx
010f8d2d: 52                       push edx
010f8d2e: ffd3                     call ebx
010f8d30: 8bd0                     mov edx, eax
010f8d32: 8d4dcc                   lea ecx, [ebp - 0x34]
010f8d35: ff1518104000             call dword ptr [0x401018]
010f8d3b: 8d858cfeffff             lea eax, [ebp - 0x174]
010f8d41: 8d4dbc                   lea ecx, [ebp - 0x44]
010f8d44: 50                       push eax
010f8d45: 8d959cfeffff             lea edx, [ebp - 0x164]
010f8d4b: 51                       push ecx
010f8d4c: 8d45bc                   lea eax, [ebp - 0x44]
010f8d4f: 52                       push edx
010f8d50: 8d8dacfeffff             lea ecx, [ebp - 0x154]
010f8d56: 50                       push eax
010f8d57: 8d55bc                   lea edx, [ebp - 0x44]
010f8d5a: 51                       push ecx
010f8d5b: 8d85bcfeffff             lea eax, [ebp - 0x144]
010f8d61: 52                       push edx
010f8d62: 8d4dbc                   lea ecx, [ebp - 0x44]
010f8d65: 50                       push eax
010f8d66: 8d95ccfeffff             lea edx, [ebp - 0x134]
010f8d6c: 51                       push ecx
010f8d6d: 8d857cffffff             lea eax, [ebp - 0x84]
010f8d73: 52                       push edx
010f8d74: 50                       push eax
010f8d75: c78594feffff01000000     mov dword ptr [ebp - 0x16c], 1
010f8d7f: c7858cfeffff02000000     mov dword ptr [ebp - 0x174], 2
010f8d89: c785a4fefffffd8282f7     mov dword ptr [ebp - 0x15c], 0xf78282fd
010f8d93: c785a8fefffffaff5d3f     mov dword ptr [ebp - 0x158], 0x3f5dfffa
010f8d9d: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
010f8da3: c785b4feffffd35cd1a2     mov dword ptr [ebp - 0x14c], 0xa2d15cd3
010f8dad: c785b8feffffa06f02bf     mov dword ptr [ebp - 0x148], 0xbf026fa0
010f8db7: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f8dbd: c785c4feffff150edf00     mov dword ptr [ebp - 0x13c], 0xdf0e15
010f8dc7: c785c8feffff7c9dc43e     mov dword ptr [ebp - 0x138], 0x3ec49d7c
010f8dd1: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f8dd7: c785d4feffff148d4d63     mov dword ptr [ebp - 0x12c], 0x634d8d14
010f8de1: c785d8fefffff520903e     mov dword ptr [ebp - 0x128], 0x3e9020f5
010f8deb: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f8df1: ffd6                     call esi
010f8df3: 8d8d6cffffff             lea ecx, [ebp - 0x94]
010f8df9: 50                       push eax
010f8dfa: 51                       push ecx
010f8dfb: ffd3                     call ebx
010f8dfd: 8d955cffffff             lea edx, [ebp - 0xa4]
010f8e03: 50                       push eax
010f8e04: 52                       push edx
010f8e05: ffd6                     call esi
010f8e07: 8b1d70124000             mov ebx, dword ptr [0x401270]
010f8e0d: 50                       push eax
010f8e0e: 8d854cffffff             lea eax, [ebp - 0xb4]
010f8e14: 50                       push eax
010f8e15: ffd3                     call ebx
010f8e17: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
010f8e1d: 50                       push eax
010f8e1e: 51                       push ecx
010f8e1f: ffd6                     call esi
010f8e21: 8d952cffffff             lea edx, [ebp - 0xd4]
010f8e27: 50                       push eax
010f8e28: 52                       push edx
010f8e29: ffd3                     call ebx
010f8e2b: 50                       push eax
010f8e2c: 8d851cffffff             lea eax, [ebp - 0xe4]
010f8e32: 50                       push eax
010f8e33: ffd6                     call esi
010f8e35: 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010f8e3b: 50                       push eax
010f8e3c: 51                       push ecx
010f8e3d: ffd3                     call ebx
010f8e3f: 8bd0                     mov edx, eax
010f8e41: 8d4dac                   lea ecx, [ebp - 0x54]
010f8e44: ff1518104000             call dword ptr [0x401018]
010f8e4a: 8d952cffffff             lea edx, [ebp - 0xd4]
010f8e50: 8d854cffffff             lea eax, [ebp - 0xb4]
010f8e56: 52                       push edx
010f8e57: 50                       push eax
010f8e58: 6a02                     push 2
010f8e5a: ff1548104000             call dword ptr [0x401048]
010f8e60: 83c40c                   add esp, 0xc
010f8e63: 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010f8e69: 8d55bc                   lea edx, [ebp - 0x44]
010f8e6c: 8d859cfeffff             lea eax, [ebp - 0x164]
010f8e72: 51                       push ecx
010f8e73: 52                       push edx
010f8e74: 8d4dbc                   lea ecx, [ebp - 0x44]
010f8e77: 50                       push eax
010f8e78: 8d95acfeffff             lea edx, [ebp - 0x154]
010f8e7e: 51                       push ecx
010f8e7f: 8d45bc                   lea eax, [ebp - 0x44]
010f8e82: 52                       push edx
010f8e83: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010f8e89: 50                       push eax
010f8e8a: 8d55bc                   lea edx, [ebp - 0x44]
010f8e8d: 51                       push ecx
010f8e8e: 8d85ccfeffff             lea eax, [ebp - 0x134]
010f8e94: 52                       push edx
010f8e95: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f8e9b: 50                       push eax
010f8e9c: 51                       push ecx
010f8e9d: c78594feffff810c92ff     mov dword ptr [ebp - 0x16c], 0xff920c81
010f8ea7: c78598feffffffffa73f     mov dword ptr [ebp - 0x168], 0x3fa7ffff
010f8eb1: 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010f8eb7: c785a4feffff8043575c     mov dword ptr [ebp - 0x15c], 0x5c574380
010f8ec1: c785a8feffffea3f2abf     mov dword ptr [ebp - 0x158], 0xbf2a3fea
010f8ecb: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
010f8ed1: c785b4feffff43a6d814     mov dword ptr [ebp - 0x14c], 0x14d8a643
010f8edb: c785b8feffff21b8e13e     mov dword ptr [ebp - 0x148], 0x3ee1b821
010f8ee5: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f8eeb: c785c4fefffff17838f1     mov dword ptr [ebp - 0x13c], 0xf13878f1
010f8ef5: c785c8feffffcf9aadbe     mov dword ptr [ebp - 0x138], 0xbead9acf
010f8eff: 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
010f8f05: c785d4feffff228143d5     mov dword ptr [ebp - 0x12c], 0xd5438122
010f8f0f: c785d8feffffa7657c3e     mov dword ptr [ebp - 0x128], 0x3e7c65a7
010f8f19: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f8f1f: ffd6                     call esi
010f8f21: 8d956cffffff             lea edx, [ebp - 0x94]
010f8f27: 50                       push eax
010f8f28: 52                       push edx
010f8f29: ffd3                     call ebx
010f8f2b: 50                       push eax
010f8f2c: 8d855cffffff             lea eax, [ebp - 0xa4]
010f8f32: 50                       push eax
010f8f33: ffd6                     call esi
010f8f35: 50                       push eax
010f8f36: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
010f8f3c: 51                       push ecx
010f8f3d: ffd3                     call ebx
010f8f3f: 8d953cffffff             lea edx, [ebp - 0xc4]
010f8f45: 50                       push eax
010f8f46: 52                       push edx
010f8f47: ffd6                     call esi
010f8f49: 50                       push eax
010f8f4a: 8d852cffffff             lea eax, [ebp - 0xd4]
010f8f50: 50                       push eax
010f8f51: ffd3                     call ebx
010f8f53: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010f8f59: 50                       push eax
010f8f5a: 51                       push ecx
010f8f5b: ffd6                     call esi
010f8f5d: 8d950cffffff             lea edx, [ebp - 0xf4]
010f8f63: 50                       push eax
010f8f64: 52                       push edx
010f8f65: ffd3                     call ebx
010f8f67: 8bd0                     mov edx, eax
010f8f69: 8d4d9c                   lea ecx, [ebp - 0x64]
010f8f6c: ff1518104000             call dword ptr [0x401018]
010f8f72: 8d852cffffff             lea eax, [ebp - 0xd4]
010f8f78: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
010f8f7e: 50                       push eax
010f8f7f: 8d956cffffff             lea edx, [ebp - 0x94]
010f8f85: 51                       push ecx
010f8f86: 52                       push edx
010f8f87: 6a03                     push 3
010f8f89: ff1548104000             call dword ptr [0x401048]
010f8f8f: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f8f92: 83c410                   add esp, 0x10
010f8f95: 8d85ccfeffff             lea eax, [ebp - 0x134]
010f8f9b: 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010f8fa1: 50                       push eax
010f8fa2: c785d4feffff6443976d     mov dword ptr [ebp - 0x12c], 0x6d974364
010f8fac: c785d8feffff305fe43f     mov dword ptr [ebp - 0x128], 0x3fe45f30
010f8fb6: 89bdccfeffff             mov dword ptr [ebp - 0x134], edi
010f8fbc: ff1520104000             call dword ptr [0x401020]
010f8fc2: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f8fc8: 50                       push eax
010f8fc9: 51                       push ecx
010f8fca: ff15c0114000             call dword ptr [0x4011c0]
010f8fd0: 50                       push eax
010f8fd1: ff154c124000             call dword ptr [0x40124c]
010f8fd7: d9fa                     fsqrt 
010f8fd9: 8d55cc                   lea edx, [ebp - 0x34]
010f8fdc: 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010f8fe2: 52                       push edx
010f8fe3: dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010f8fe9: ff154c124000             call dword ptr [0x40124c]
010f8fef: d9fe                     fsin 
010f8ff1: 8d45cc                   lea eax, [ebp - 0x34]
010f8ff4: 89bdacfeffff             mov dword ptr [ebp - 0x154], edi
010f8ffa: 50                       push eax
010f8ffb: dd9db4feffff             fstp qword ptr [ebp - 0x14c]
010f9001: ff154c124000             call dword ptr [0x40124c]
010f9007: d9ff                     fcos 
010f9009: 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010f900f: 8d95acfeffff             lea edx, [ebp - 0x154]
010f9015: 51                       push ecx
010f9016: 8d45ac                   lea eax, [ebp - 0x54]
010f9019: 52                       push edx
010f901a: 8d8d6cffffff             lea ecx, [ebp - 0x94]
010f9020: 50                       push eax
010f9021: 51                       push ecx
010f9022: 89bd9cfeffff             mov dword ptr [ebp - 0x164], edi
010f9028: dd9da4feffff             fstp qword ptr [ebp - 0x15c]
010f902e: ffd6                     call esi
010f9030: 50                       push eax
010f9031: 8d55dc                   lea edx, [ebp - 0x24]
010f9034: 8d859cfeffff             lea eax, [ebp - 0x164]
010f903a: 52                       push edx
010f903b: 8d8d5cffffff             lea ecx, [ebp - 0xa4]
010f9041: 50                       push eax
010f9042: 51                       push ecx
010f9043: ffd6                     call esi
010f9045: 8d559c                   lea edx, [ebp - 0x64]
010f9048: 50                       push eax
010f9049: 52                       push edx
010f904a: 8d854cffffff             lea eax, [ebp - 0xb4]
010f9050: 50                       push eax
010f9051: ffd6                     call esi
010f9053: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
010f9059: 50                       push eax
010f905a: 51                       push ecx
010f905b: ffd3                     call ebx
010f905d: 8d952cffffff             lea edx, [ebp - 0xd4]
010f9063: 50                       push eax
010f9064: 52                       push edx
010f9065: ffd6                     call esi
010f9067: 8bd0                     mov edx, eax
010f9069: 8d4d8c                   lea ecx, [ebp - 0x74]
010f906c: ff1518104000             call dword ptr [0x401018]
010f9072: 8d8d3cffffff             lea ecx, [ebp - 0xc4]
010f9078: ff1524104000             call dword ptr [0x401024]
010f907e: 9b                       wait 
010f907f: 680e910f01               push 0x10f910e
010f9084: eb68                     jmp 0x10f90ee
010f9086: f645fc04                 test byte ptr [ebp - 4], 4
010f908a: 7409                     je 0x10f9095
010f908c: 8d4d8c                   lea ecx, [ebp - 0x74]
010f908f: ff1524104000             call dword ptr [0x401024]
010f9095: 8d85dcfeffff             lea eax, [ebp - 0x124]
010f909b: 8d8decfeffff             lea ecx, [ebp - 0x114]
010f90a1: 50                       push eax
010f90a2: 8d95fcfeffff             lea edx, [ebp - 0x104]
010f90a8: 51                       push ecx
010f90a9: 8d850cffffff             lea eax, [ebp - 0xf4]
010f90af: 52                       push edx
010f90b0: 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010f90b6: 50                       push eax
010f90b7: 8d952cffffff             lea edx, [ebp - 0xd4]
010f90bd: 51                       push ecx
010f90be: 8d853cffffff             lea eax, [ebp - 0xc4]
010f90c4: 52                       push edx
010f90c5: 8d8d4cffffff             lea ecx, [ebp - 0xb4]
010f90cb: 50                       push eax
010f90cc: 8d955cffffff             lea edx, [ebp - 0xa4]
010f90d2: 51                       push ecx
010f90d3: 8d856cffffff             lea eax, [ebp - 0x94]
010f90d9: 52                       push edx
010f90da: 8d8d7cffffff             lea ecx, [ebp - 0x84]
010f90e0: 50                       push eax
010f90e1: 51                       push ecx
010f90e2: 6a0b                     push 0xb
010f90e4: ff1548104000             call dword ptr [0x401048]
010f90ea: 83c430                   add esp, 0x30
010f90ed: c3                       ret 
010f90ee: 8b3524104000             mov esi, dword ptr [0x401024]
010f90f4: 8d4ddc                   lea ecx, [ebp - 0x24]
010f90f7: ffd6                     call esi
010f90f9: 8d4dcc                   lea ecx, [ebp - 0x34]
010f90fc: ffd6                     call esi
010f90fe: 8d4dbc                   lea ecx, [ebp - 0x44]
010f9101: ffd6                     call esi
010f9103: 8d4dac                   lea ecx, [ebp - 0x54]
010f9106: ffd6                     call esi
010f9108: 8d4d9c                   lea ecx, [ebp - 0x64]
010f910b: ffd6                     call esi
010f910d: c3                       ret 
010f910e: 8b4508                   mov eax, dword ptr [ebp + 8]
010f9111: 8b4d8c                   mov ecx, dword ptr [ebp - 0x74]
010f9114: 8bd0                     mov edx, eax
010f9116: 5f                       pop edi
010f9117: 5e                       pop esi
010f9118: 5b                       pop ebx
010f9119: 890a                     mov dword ptr [edx], ecx
010f911b: 8b4d90                   mov ecx, dword ptr [ebp - 0x70]
010f911e: 894a04                   mov dword ptr [edx + 4], ecx
010f9121: 8b4d94                   mov ecx, dword ptr [ebp - 0x6c]
010f9124: 894a08                   mov dword ptr [edx + 8], ecx
010f9127: 8b4d98                   mov ecx, dword ptr [ebp - 0x68]
010f912a: 894a0c                   mov dword ptr [edx + 0xc], ecx
010f912d: 8b4dec                   mov ecx, dword ptr [ebp - 0x14]
010f9130: 64890d00000000           mov dword ptr fs:[0], ecx
010f9137: 8be5                     mov esp, ebp
010f9139: 5d                       pop ebp
010f913a: c20800                   ret 8
010f58d0: 55                       push ebp
010f58d1: 8bec                     mov ebp, esp
010f58d3: 83ec08                   sub esp, 8
010f58d6: 6886714100               push 0x417186
010f58db: 64a100000000             mov eax, dword ptr fs:[0]
010f58e1: 50                       push eax
010f58e2: 64892500000000           mov dword ptr fs:[0], esp
010f58e9: 81ec34010000             sub esp, 0x134
010f58ef: 53                       push ebx
010f58f0: 56                       push esi
010f58f1: 57                       push edi
010f58f2: 8965f8                   mov dword ptr [ebp - 8], esp
010f58f5: c745fc185e4100           mov dword ptr [ebp - 4], 0x415e18
010f58fc: 8b5508                   mov edx, dword ptr [ebp + 8]
010f58ff: 8b3d20104000             mov edi, dword ptr [0x401020]
010f5905: 33f6                     xor esi, esi
010f5907: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f590d: 8975e0                   mov dword ptr [ebp - 0x20], esi
010f5910: 8975d0                   mov dword ptr [ebp - 0x30], esi
010f5913: 8975c0                   mov dword ptr [ebp - 0x40], esi
010f5916: 8975b0                   mov dword ptr [ebp - 0x50], esi
010f5919: 8975a0                   mov dword ptr [ebp - 0x60], esi
010f591c: 897590                   mov dword ptr [ebp - 0x70], esi
010f591f: 897580                   mov dword ptr [ebp - 0x80], esi
010f5922: 89b570ffffff             mov dword ptr [ebp - 0x90], esi
010f5928: 89b560ffffff             mov dword ptr [ebp - 0xa0], esi
010f592e: 89b550ffffff             mov dword ptr [ebp - 0xb0], esi
010f5934: 89b540ffffff             mov dword ptr [ebp - 0xc0], esi
010f593a: 89b530ffffff             mov dword ptr [ebp - 0xd0], esi
010f5940: 89b520ffffff             mov dword ptr [ebp - 0xe0], esi
010f5946: 89b510ffffff             mov dword ptr [ebp - 0xf0], esi
010f594c: 89b500ffffff             mov dword ptr [ebp - 0x100], esi
010f5952: 89b5f0feffff             mov dword ptr [ebp - 0x110], esi
010f5958: 89b5e0feffff             mov dword ptr [ebp - 0x120], esi
010f595e: 89b5d0feffff             mov dword ptr [ebp - 0x130], esi
010f5964: 89b5c0feffff             mov dword ptr [ebp - 0x140], esi
010f596a: ffd7                     call edi
010f596c: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f596f: 50                       push eax
010f5970: 8d8de0feffff             lea ecx, [ebp - 0x120]
010f5976: ffd7                     call edi
010f5978: 50                       push eax
010f5979: ff1550114000             call dword ptr [0x401150]
010f597f: 6685c0                   test ax, ax
010f5982: 7452                     je 0x10f59d6
010f5984: 8b3d18104000             mov edi, dword ptr [0x401018]
010f598a: bb02000000               mov ebx, 2
010f598f: 8d95f0feffff             lea edx, [ebp - 0x110]
010f5995: b93c781801               mov ecx, 0x118783c
010f599a: c785f8feffff01000000     mov dword ptr [ebp - 0x108], 1
010f59a4: 899df0feffff             mov dword ptr [ebp - 0x110], ebx
010f59aa: ffd7                     call edi
010f59ac: 8d95f0feffff             lea edx, [ebp - 0x110]
010f59b2: b9c07b1801               mov ecx, 0x1187bc0
010f59b7: 89b5f8feffff             mov dword ptr [ebp - 0x108], esi
010f59bd: 899df0feffff             mov dword ptr [ebp - 0x110], ebx
010f59c3: ffd7                     call edi
010f59c5: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010f59cb: 8b1dc0114000             mov ebx, dword ptr [0x4011c0]
010f59d1: e9a1020000               jmp 0x10f5c77
010f59d6: 8b5510                   mov edx, dword ptr [ebp + 0x10]
010f59d9: bb02000000               mov ebx, 2
010f59de: 8d8dc0feffff             lea ecx, [ebp - 0x140]
010f59e4: c785d8feffff01000000     mov dword ptr [ebp - 0x128], 1
010f59ee: 899dd0feffff             mov dword ptr [ebp - 0x130], ebx
010f59f4: ffd7                     call edi
010f59f6: 8b550c                   mov edx, dword ptr [ebp + 0xc]
010f59f9: 50                       push eax
010f59fa: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f5a00: ffd7                     call edi
010f5a02: 8b5508                   mov edx, dword ptr [ebp + 8]
010f5a05: 50                       push eax
010f5a06: 8d8de0feffff             lea ecx, [ebp - 0x120]
010f5a0c: ffd7                     call edi
010f5a0e: 8b35c0114000             mov esi, dword ptr [0x4011c0]
010f5a14: 50                       push eax
010f5a15: 8d45c0                   lea eax, [ebp - 0x40]
010f5a18: 50                       push eax
010f5a19: ffd6                     call esi
010f5a1b: 8d8dd0feffff             lea ecx, [ebp - 0x130]
010f5a21: 50                       push eax
010f5a22: 8d55b0                   lea edx, [ebp - 0x50]
010f5a25: 51                       push ecx
010f5a26: 52                       push edx
010f5a27: ff1504104000             call dword ptr [0x401004]
010f5a2d: 50                       push eax
010f5a2e: 8d45a0                   lea eax, [ebp - 0x60]
010f5a31: 50                       push eax
010f5a32: ffd6                     call esi
010f5a34: 8b3d18104000             mov edi, dword ptr [0x401018]
010f5a3a: 8bd0                     mov edx, eax
010f5a3c: 8d4dd0                   lea ecx, [ebp - 0x30]
010f5a3f: ffd7                     call edi
010f5a41: 8b35a0114000             mov esi, dword ptr [0x4011a0]
010f5a47: 8d4dd0                   lea ecx, [ebp - 0x30]
010f5a4a: 68a8741801               push 0x11874a8
010f5a4f: 8d55c0                   lea edx, [ebp - 0x40]
010f5a52: 51                       push ecx
010f5a53: 52                       push edx
010f5a54: ffd6                     call esi
010f5a56: 8bd0                     mov edx, eax
010f5a58: 8d4de0                   lea ecx, [ebp - 0x20]
010f5a5b: ffd7                     call edi
010f5a5d: a160771801               mov eax, dword ptr [0x1187760]
010f5a62: 8b0d64771801             mov ecx, dword ptr [0x1187764]
010f5a68: 8985f8feffff             mov dword ptr [ebp - 0x108], eax
010f5a6e: 8d55e0                   lea edx, [ebp - 0x20]
010f5a71: 8d45b0                   lea eax, [ebp - 0x50]
010f5a74: 52                       push edx
010f5a75: 50                       push eax
010f5a76: 899dc8feffff             mov dword ptr [ebp - 0x138], ebx
010f5a7c: 899dc0feffff             mov dword ptr [ebp - 0x140], ebx
010f5a82: 898dfcfeffff             mov dword ptr [ebp - 0x104], ecx
010f5a88: c785f0feffff05000000     mov dword ptr [ebp - 0x110], 5
010f5a92: e809b5fbff               call 0x10b0fa0
010f5a97: 8d4de0                   lea ecx, [ebp - 0x20]
010f5a9a: 8d5590                   lea edx, [ebp - 0x70]
010f5a9d: 51                       push ecx
010f5a9e: 52                       push edx
010f5a9f: 899de8feffff             mov dword ptr [ebp - 0x118], ebx
010f5aa5: 899de0feffff             mov dword ptr [ebp - 0x120], ebx
010f5aab: e8b02c0000               call 0x10f8760
010f5ab0: 8d85c0feffff             lea eax, [ebp - 0x140]
010f5ab6: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f5abc: 50                       push eax
010f5abd: 8d55e0                   lea edx, [ebp - 0x20]
010f5ac0: 51                       push ecx
010f5ac1: 8d45c0                   lea eax, [ebp - 0x40]
010f5ac4: 52                       push edx
010f5ac5: 50                       push eax
010f5ac6: 899dd8feffff             mov dword ptr [ebp - 0x128], ebx
010f5acc: 899dd0feffff             mov dword ptr [ebp - 0x130], ebx
010f5ad2: ffd6                     call esi
010f5ad4: 8d4db0                   lea ecx, [ebp - 0x50]
010f5ad7: 50                       push eax
010f5ad8: 8d95e0feffff             lea edx, [ebp - 0x120]
010f5ade: 51                       push ecx
010f5adf: 8d45a0                   lea eax, [ebp - 0x60]
010f5ae2: 52                       push edx
010f5ae3: 50                       push eax
010f5ae4: ff15d0104000             call dword ptr [0x4010d0]
010f5aea: 8d4d90                   lea ecx, [ebp - 0x70]
010f5aed: 50                       push eax
010f5aee: 8d95d0feffff             lea edx, [ebp - 0x130]
010f5af4: 51                       push ecx
010f5af5: 8d4580                   lea eax, [ebp - 0x80]
010f5af8: 52                       push edx
010f5af9: 50                       push eax
010f5afa: ff15d0104000             call dword ptr [0x4010d0]
010f5b00: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010f5b06: 50                       push eax
010f5b07: 51                       push ecx
010f5b08: ff1570124000             call dword ptr [0x401270]
010f5b0e: 8d9560ffffff             lea edx, [ebp - 0xa0]
010f5b14: 50                       push eax
010f5b15: 52                       push edx
010f5b16: ffd6                     call esi
010f5b18: 50                       push eax
010f5b19: 8d8550ffffff             lea eax, [ebp - 0xb0]
010f5b1f: 50                       push eax
010f5b20: ff15c0114000             call dword ptr [0x4011c0]
010f5b26: 8bd0                     mov edx, eax
010f5b28: b93c781801               mov ecx, 0x118783c
010f5b2d: ffd7                     call edi
010f5b2f: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010f5b35: 8d5590                   lea edx, [ebp - 0x70]
010f5b38: 51                       push ecx
010f5b39: 8d45b0                   lea eax, [ebp - 0x50]
010f5b3c: 52                       push edx
010f5b3d: 50                       push eax
010f5b3e: 6a03                     push 3
010f5b40: ff1548104000             call dword ptr [0x401048]
010f5b46: 83c410                   add esp, 0x10
010f5b49: 8d4de0                   lea ecx, [ebp - 0x20]
010f5b4c: 8d55c0                   lea edx, [ebp - 0x40]
010f5b4f: 51                       push ecx
010f5b50: 52                       push edx
010f5b51: e81a1a0000               call 0x10f7570
010f5b56: 8d45e0                   lea eax, [ebp - 0x20]
010f5b59: 8d4db0                   lea ecx, [ebp - 0x50]
010f5b5c: 50                       push eax
010f5b5d: 51                       push ecx
010f5b5e: e83db4fbff               call 0x10b0fa0
010f5b63: 8d55e0                   lea edx, [ebp - 0x20]
010f5b66: 8d4590                   lea eax, [ebp - 0x70]
010f5b69: 52                       push edx
010f5b6a: 50                       push eax
010f5b6b: e8c0220000               call 0x10f7e30
010f5b70: 8d4de0                   lea ecx, [ebp - 0x20]
010f5b73: 8d5580                   lea edx, [ebp - 0x80]
010f5b76: 51                       push ecx
010f5b77: 52                       push edx
010f5b78: e8e32b0000               call 0x10f8760
010f5b7d: 8d45e0                   lea eax, [ebp - 0x20]
010f5b80: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f5b86: 50                       push eax
010f5b87: 51                       push ecx
010f5b88: e813b4fbff               call 0x10b0fa0
010f5b8d: 8d55e0                   lea edx, [ebp - 0x20]
010f5b90: 8d8530ffffff             lea eax, [ebp - 0xd0]
010f5b96: 52                       push edx
010f5b97: 50                       push eax
010f5b98: 899df8feffff             mov dword ptr [ebp - 0x108], ebx
010f5b9e: 899df0feffff             mov dword ptr [ebp - 0x110], ebx
010f5ba4: e8b72b0000               call 0x10f8760
010f5ba9: 8d4dc0                   lea ecx, [ebp - 0x40]
010f5bac: 8d55b0                   lea edx, [ebp - 0x50]
010f5baf: 51                       push ecx
010f5bb0: 8d45a0                   lea eax, [ebp - 0x60]
010f5bb3: 52                       push edx
010f5bb4: 50                       push eax
010f5bb5: 899de8feffff             mov dword ptr [ebp - 0x118], ebx
010f5bbb: 899de0feffff             mov dword ptr [ebp - 0x120], ebx
010f5bc1: ffd6                     call esi
010f5bc3: 8d4d90                   lea ecx, [ebp - 0x70]
010f5bc6: 50                       push eax
010f5bc7: 8d5580                   lea edx, [ebp - 0x80]
010f5bca: 51                       push ecx
010f5bcb: 8d8570ffffff             lea eax, [ebp - 0x90]
010f5bd1: 52                       push edx
010f5bd2: 50                       push eax
010f5bd3: ffd6                     call esi
010f5bd5: 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010f5bdb: 50                       push eax
010f5bdc: 51                       push ecx
010f5bdd: ff1570124000             call dword ptr [0x401270]
010f5be3: 8b1dd0104000             mov ebx, dword ptr [0x4010d0]
010f5be9: 50                       push eax
010f5bea: 8d9550ffffff             lea edx, [ebp - 0xb0]
010f5bf0: 8d85f0feffff             lea eax, [ebp - 0x110]
010f5bf6: 52                       push edx
010f5bf7: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010f5bfd: 50                       push eax
010f5bfe: 51                       push ecx
010f5bff: ffd3                     call ebx
010f5c01: 50                       push eax
010f5c02: 8d9530ffffff             lea edx, [ebp - 0xd0]
010f5c08: 8d85e0feffff             lea eax, [ebp - 0x120]
010f5c0e: 52                       push edx
010f5c0f: 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010f5c15: 50                       push eax
010f5c16: 51                       push ecx
010f5c17: ffd3                     call ebx
010f5c19: 8d9510ffffff             lea edx, [ebp - 0xf0]
010f5c1f: 50                       push eax
010f5c20: 52                       push edx
010f5c21: ff1570124000             call dword ptr [0x401270]
010f5c27: 8b1dc0114000             mov ebx, dword ptr [0x4011c0]
010f5c2d: 50                       push eax
010f5c2e: 8d8500ffffff             lea eax, [ebp - 0x100]
010f5c34: 50                       push eax
010f5c35: ffd3                     call ebx
010f5c37: 8bd0                     mov edx, eax
010f5c39: b9c07b1801               mov ecx, 0x1187bc0
010f5c3e: ffd7                     call edi
010f5c40: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010f5c46: 8d9560ffffff             lea edx, [ebp - 0xa0]
010f5c4c: 51                       push ecx
010f5c4d: 8d8530ffffff             lea eax, [ebp - 0xd0]
010f5c53: 52                       push edx
010f5c54: 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010f5c5a: 50                       push eax
010f5c5b: 8d5580                   lea edx, [ebp - 0x80]
010f5c5e: 51                       push ecx
010f5c5f: 8d4590                   lea eax, [ebp - 0x70]
010f5c62: 52                       push edx
010f5c63: 8d4db0                   lea ecx, [ebp - 0x50]
010f5c66: 50                       push eax
010f5c67: 8d55c0                   lea edx, [ebp - 0x40]
010f5c6a: 51                       push ecx
010f5c6b: 52                       push edx
010f5c6c: 6a08                     push 8
010f5c6e: ff1548104000             call dword ptr [0x401048]
010f5c74: 83c424                   add esp, 0x24
010f5c77: 6844701801               push 0x1187044
010f5c7c: 8d45c0                   lea eax, [ebp - 0x40]
010f5c7f: 6824701801               push 0x1187024
010f5c84: 50                       push eax
010f5c85: ffd6                     call esi
010f5c87: 8b5508                   mov edx, dword ptr [ebp + 8]
010f5c8a: 50                       push eax
010f5c8b: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f5c91: ff1520104000             call dword ptr [0x401020]
010f5c97: 8d4db0                   lea ecx, [ebp - 0x50]
010f5c9a: 50                       push eax
010f5c9b: 51                       push ecx
010f5c9c: ffd3                     call ebx
010f5c9e: 50                       push eax
010f5c9f: 8d55a0                   lea edx, [ebp - 0x60]
010f5ca2: 683c781801               push 0x118783c
010f5ca7: 52                       push edx
010f5ca8: ffd6                     call esi
010f5caa: 8bd0                     mov edx, eax
010f5cac: b93c781801               mov ecx, 0x118783c
010f5cb1: ffd7                     call edi
010f5cb3: 6844701801               push 0x1187044
010f5cb8: 8d45c0                   lea eax, [ebp - 0x40]
010f5cbb: 6824701801               push 0x1187024
010f5cc0: 50                       push eax
010f5cc1: ffd6                     call esi
010f5cc3: 8b5508                   mov edx, dword ptr [ebp + 8]
010f5cc6: 50                       push eax
010f5cc7: 8d8df0feffff             lea ecx, [ebp - 0x110]
010f5ccd: ff1520104000             call dword ptr [0x401020]
010f5cd3: 8d4db0                   lea ecx, [ebp - 0x50]
010f5cd6: 50                       push eax
010f5cd7: 51                       push ecx
010f5cd8: ffd3                     call ebx
010f5cda: 50                       push eax
010f5cdb: 8d55a0                   lea edx, [ebp - 0x60]
010f5cde: 68c07b1801               push 0x1187bc0
010f5ce3: 52                       push edx
010f5ce4: ffd6                     call esi
010f5ce6: 8bd0                     mov edx, eax
010f5ce8: b9c07b1801               mov ecx, 0x1187bc0
010f5ced: ffd7                     call edi
010f5cef: 9b                       wait 
010f5cf0: 68605d0f01               push 0x10f5d60
010f5cf5: eb58                     jmp 0x10f5d4f
010f5cf7: 8d8500ffffff             lea eax, [ebp - 0x100]
010f5cfd: 8d8d10ffffff             lea ecx, [ebp - 0xf0]
010f5d03: 50                       push eax
010f5d04: 8d9520ffffff             lea edx, [ebp - 0xe0]
010f5d0a: 51                       push ecx
010f5d0b: 8d8530ffffff             lea eax, [ebp - 0xd0]
010f5d11: 52                       push edx
010f5d12: 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010f5d18: 50                       push eax
010f5d19: 8d9550ffffff             lea edx, [ebp - 0xb0]
010f5d1f: 51                       push ecx
010f5d20: 8d8560ffffff             lea eax, [ebp - 0xa0]
010f5d26: 52                       push edx
010f5d27: 8d8d70ffffff             lea ecx, [ebp - 0x90]
010f5d2d: 50                       push eax
010f5d2e: 8d5580                   lea edx, [ebp - 0x80]
010f5d31: 51                       push ecx
010f5d32: 8d4590                   lea eax, [ebp - 0x70]
010f5d35: 52                       push edx
010f5d36: 8d4da0                   lea ecx, [ebp - 0x60]
010f5d39: 50                       push eax
010f5d3a: 8d55b0                   lea edx, [ebp - 0x50]
010f5d3d: 51                       push ecx
010f5d3e: 8d45c0                   lea eax, [ebp - 0x40]
010f5d41: 52                       push edx
010f5d42: 50                       push eax
010f5d43: 6a0d                     push 0xd
010f5d45: ff1548104000             call dword ptr [0x401048]
010f5d4b: 83c438                   add esp, 0x38
010f5d4e: c3                       ret 
010f5d4f: 8b3524104000             mov esi, dword ptr [0x401024]
010f5d55: 8d4de0                   lea ecx, [ebp - 0x20]
010f5d58: ffd6                     call esi
010f5d5a: 8d4dd0                   lea ecx, [ebp - 0x30]
010f5d5d: ffd6                     call esi
010f5d5f: c3                       ret 
010f5d60: 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
010f5d63: 5f                       pop edi
010f5d64: 5e                       pop esi
010f5d65: 64890d00000000           mov dword ptr fs:[0], ecx
010f5d6c: 5b                       pop ebx
010f5d6d: 8be5                     mov esp, ebp
010f5d6f: 5d                       pop ebp
010f5d70: c20c00                   ret 0xc
