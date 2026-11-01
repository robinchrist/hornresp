010fca10 55                       push ebp
010fca11 8bec                     mov ebp, esp
010fca13 83ec08                   sub esp, 8
010fca16 6886714100               push 0x417186
010fca1b 64a100000000             mov eax, dword ptr fs:[0]
010fca21 50                       push eax
010fca22 64892500000000           mov dword ptr fs:[0], esp
010fca29 81ecf4000000             sub esp, 0xf4
010fca2f 53                       push ebx
010fca30 56                       push esi
010fca31 57                       push edi
010fca32 8965f8                   mov dword ptr [ebp - 8], esp
010fca35 c745fcd85e4100           mov dword ptr [ebp - 4], 0x415ed8
010fca3c 33c0                     xor eax, eax
010fca3e 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010fca44 8945e0                   mov dword ptr [ebp - 0x20], eax
010fca47 8945d0                   mov dword ptr [ebp - 0x30], eax
010fca4a 8945c0                   mov dword ptr [ebp - 0x40], eax
010fca4d 8945b0                   mov dword ptr [ebp - 0x50], eax
010fca50 8945a0                   mov dword ptr [ebp - 0x60], eax
010fca53 894590                   mov dword ptr [ebp - 0x70], eax
010fca56 894580                   mov dword ptr [ebp - 0x80], eax
010fca59 898570ffffff             mov dword ptr [ebp - 0x90], eax
010fca5f 898560ffffff             mov dword ptr [ebp - 0xa0], eax
010fca65 898550ffffff             mov dword ptr [ebp - 0xb0], eax
010fca6b 898540ffffff             mov dword ptr [ebp - 0xc0], eax
010fca71 898530ffffff             mov dword ptr [ebp - 0xd0], eax
010fca77 898520ffffff             mov dword ptr [ebp - 0xe0], eax
010fca7d 898510ffffff             mov dword ptr [ebp - 0xf0], eax
010fca83 898500ffffff             mov dword ptr [ebp - 0x100], eax
010fca89 8d8570ffffff             lea eax, [ebp - 0x90]
010fca8f 50                       push eax
010fca90 8d5580                   lea edx, [ebp - 0x80]
010fca93 51                       push ecx
010fca94 8b4d0c                   mov ecx, dword ptr [ebp + 0xc]
010fca97 8d8540ffffff             lea eax, [ebp - 0xc0]
010fca9d 52                       push edx
010fca9e 8b5508                   mov edx, dword ptr [ebp + 8]
010fcaa1 50                       push eax
010fcaa2 51                       push ecx
010fcaa3 52                       push edx
010fcaa4 e837d7fcff               call 0x10ca1e0
010fcaa9 8b5510                   mov edx, dword ptr [ebp + 0x10]
010fcaac 8b3520104000             mov esi, dword ptr [0x401020]
010fcab2 8d8540ffffff             lea eax, [ebp - 0xc0]
010fcab8 8d8d00ffffff             lea ecx, [ebp - 0x100]
010fcabe 50                       push eax
010fcabf ffd6                     call esi
010fcac1 8b3da0114000             mov edi, dword ptr [0x4011a0]
010fcac7 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010fcacd 50                       push eax
010fcace 51                       push ecx
010fcacf ffd7                     call edi
010fcad1 8b1d18104000             mov ebx, dword ptr [0x401018]
010fcad7 8bd0                     mov edx, eax
010fcad9 8d4dd0                   lea ecx, [ebp - 0x30]
010fcadc ffd3                     call ebx
010fcade 8d9540ffffff             lea edx, [ebp - 0xc0]
010fcae4 8d8d00ffffff             lea ecx, [ebp - 0x100]
010fcaea 52                       push edx
010fcaeb 8b5514                   mov edx, dword ptr [ebp + 0x14]
010fcaee ffd6                     call esi
010fcaf0 50                       push eax
010fcaf1 8d8520ffffff             lea eax, [ebp - 0xe0]
010fcaf7 50                       push eax
010fcaf8 ffd7                     call edi
010fcafa 8bd0                     mov edx, eax
010fcafc 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010fcb02 ffd3                     call ebx
010fcb04 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010fcb0a 8d9520ffffff             lea edx, [ebp - 0xe0]
010fcb10 51                       push ecx
010fcb11 52                       push edx
010fcb12 ff15c0124000             call dword ptr [0x4012c0]
010fcb18 8b551c                   mov edx, dword ptr [ebp + 0x1c]
010fcb1b 50                       push eax
010fcb1c 8d8d00ffffff             lea ecx, [ebp - 0x100]
010fcb22 ffd6                     call esi
010fcb24 50                       push eax
010fcb25 8d8510ffffff             lea eax, [ebp - 0xf0]
010fcb2b 50                       push eax
010fcb2c ffd7                     call edi
010fcb2e 8bd0                     mov edx, eax
010fcb30 8d4db0                   lea ecx, [ebp - 0x50]
010fcb33 ffd3                     call ebx
010fcb35 8b5518                   mov edx, dword ptr [ebp + 0x18]
010fcb38 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010fcb3e 51                       push ecx
010fcb3f 8d8d00ffffff             lea ecx, [ebp - 0x100]
010fcb45 ffd6                     call esi
010fcb47 8d9520ffffff             lea edx, [ebp - 0xe0]
010fcb4d 50                       push eax
010fcb4e 52                       push edx
010fcb4f ffd7                     call edi
010fcb51 8bd0                     mov edx, eax
010fcb53 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010fcb59 ffd3                     call ebx
010fcb5b 8d4580                   lea eax, [ebp - 0x80]
010fcb5e 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010fcb64 50                       push eax
010fcb65 51                       push ecx
010fcb66 ff15c0124000             call dword ptr [0x4012c0]
010fcb6c 8b5514                   mov edx, dword ptr [ebp + 0x14]
010fcb6f 50                       push eax
010fcb70 8d8d00ffffff             lea ecx, [ebp - 0x100]
010fcb76 ffd6                     call esi
010fcb78 8d9510ffffff             lea edx, [ebp - 0xf0]
010fcb7e 50                       push eax
010fcb7f 52                       push edx
010fcb80 ffd7                     call edi
010fcb82 8bd0                     mov edx, eax
010fcb84 8d4da0                   lea ecx, [ebp - 0x60]
010fcb87 ffd3                     call ebx
010fcb89 8b5510                   mov edx, dword ptr [ebp + 0x10]
010fcb8c 8d4580                   lea eax, [ebp - 0x80]
010fcb8f 50                       push eax
010fcb90 8d8d00ffffff             lea ecx, [ebp - 0x100]
010fcb96 ffd6                     call esi
010fcb98 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010fcb9e 50                       push eax
010fcb9f 51                       push ecx
010fcba0 ffd7                     call edi
010fcba2 8bd0                     mov edx, eax
010fcba4 8d4de0                   lea ecx, [ebp - 0x20]
010fcba7 ffd3                     call ebx
010fcba9 8d9570ffffff             lea edx, [ebp - 0x90]
010fcbaf 8d8d00ffffff             lea ecx, [ebp - 0x100]
010fcbb5 52                       push edx
010fcbb6 8b5518                   mov edx, dword ptr [ebp + 0x18]
010fcbb9 ffd6                     call esi
010fcbbb 50                       push eax
010fcbbc 8d8520ffffff             lea eax, [ebp - 0xe0]
010fcbc2 50                       push eax
010fcbc3 ffd7                     call edi
010fcbc5 8bd0                     mov edx, eax
010fcbc7 8d4d90                   lea ecx, [ebp - 0x70]
010fcbca ffd3                     call ebx
010fcbcc 8b551c                   mov edx, dword ptr [ebp + 0x1c]
010fcbcf 8d8d70ffffff             lea ecx, [ebp - 0x90]
010fcbd5 51                       push ecx
010fcbd6 8d8d00ffffff             lea ecx, [ebp - 0x100]
010fcbdc ffd6                     call esi
010fcbde 8d9520ffffff             lea edx, [ebp - 0xe0]
010fcbe4 50                       push eax
010fcbe5 52                       push edx
010fcbe6 ffd7                     call edi
010fcbe8 8bd0                     mov edx, eax
010fcbea 8d4dc0                   lea ecx, [ebp - 0x40]
010fcbed ffd3                     call ebx
010fcbef 8b3570124000             mov esi, dword ptr [0x401270]
010fcbf5 8d45d0                   lea eax, [ebp - 0x30]
010fcbf8 8d4db0                   lea ecx, [ebp - 0x50]
010fcbfb 50                       push eax
010fcbfc 8d9520ffffff             lea edx, [ebp - 0xe0]
010fcc02 51                       push ecx
010fcc03 52                       push edx
010fcc04 ffd6                     call esi
010fcc06 8b4d10                   mov ecx, dword ptr [ebp + 0x10]
010fcc09 8b3d20114000             mov edi, dword ptr [0x401120]
010fcc0f 8bd0                     mov edx, eax
010fcc11 ffd7                     call edi
010fcc13 8d8550ffffff             lea eax, [ebp - 0xb0]
010fcc19 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010fcc1f 50                       push eax
010fcc20 8d9520ffffff             lea edx, [ebp - 0xe0]
010fcc26 51                       push ecx
010fcc27 52                       push edx
010fcc28 ffd6                     call esi
010fcc2a 8b4d14                   mov ecx, dword ptr [ebp + 0x14]
010fcc2d 8bd0                     mov edx, eax
010fcc2f ffd7                     call edi
010fcc31 8d45a0                   lea eax, [ebp - 0x60]
010fcc34 8d4d90                   lea ecx, [ebp - 0x70]
010fcc37 50                       push eax
010fcc38 8d9520ffffff             lea edx, [ebp - 0xe0]
010fcc3e 51                       push ecx
010fcc3f 52                       push edx
010fcc40 ffd6                     call esi
010fcc42 8b4d18                   mov ecx, dword ptr [ebp + 0x18]
010fcc45 8bd0                     mov edx, eax
010fcc47 ffd7                     call edi
010fcc49 8d45e0                   lea eax, [ebp - 0x20]
010fcc4c 8d4dc0                   lea ecx, [ebp - 0x40]
010fcc4f 50                       push eax
010fcc50 8d9520ffffff             lea edx, [ebp - 0xe0]
010fcc56 51                       push ecx
010fcc57 52                       push edx
010fcc58 ffd6                     call esi
010fcc5a 8b4d1c                   mov ecx, dword ptr [ebp + 0x1c]
010fcc5d 8bd0                     mov edx, eax
010fcc5f ffd7                     call edi
010fcc61 68d4cc0f01               push 0x10fccd4
010fcc66 eb1a                     jmp 0x10fcc82
010fcc68 8d8510ffffff             lea eax, [ebp - 0xf0]
010fcc6e 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010fcc74 50                       push eax
010fcc75 51                       push ecx
010fcc76 6a02                     push 2
010fcc78 ff1548104000             call dword ptr [0x401048]
010fcc7e 83c40c                   add esp, 0xc
010fcc81 c3                       ret 
010fcc82 8b3524104000             mov esi, dword ptr [0x401024]
010fcc88 8d4de0                   lea ecx, [ebp - 0x20]
010fcc8b ffd6                     call esi
010fcc8d 8d4dd0                   lea ecx, [ebp - 0x30]
010fcc90 ffd6                     call esi
010fcc92 8d4dc0                   lea ecx, [ebp - 0x40]
010fcc95 ffd6                     call esi
010fcc97 8d4db0                   lea ecx, [ebp - 0x50]
010fcc9a ffd6                     call esi
010fcc9c 8d4da0                   lea ecx, [ebp - 0x60]
010fcc9f ffd6                     call esi
010fcca1 8d4d90                   lea ecx, [ebp - 0x70]
010fcca4 ffd6                     call esi
010fcca6 8d4d80                   lea ecx, [ebp - 0x80]
010fcca9 ffd6                     call esi
010fccab 8d8d70ffffff             lea ecx, [ebp - 0x90]
010fccb1 ffd6                     call esi
010fccb3 8d8d60ffffff             lea ecx, [ebp - 0xa0]
010fccb9 ffd6                     call esi
010fccbb 8d8d50ffffff             lea ecx, [ebp - 0xb0]
010fccc1 ffd6                     call esi
010fccc3 8d8d40ffffff             lea ecx, [ebp - 0xc0]
010fccc9 ffd6                     call esi
010fcccb 8d8d30ffffff             lea ecx, [ebp - 0xd0]
010fccd1 ffd6                     call esi
010fccd3 c3                       ret 
010fccd4 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
010fccd7 5f                       pop edi
010fccd8 5e                       pop esi
010fccd9 64890d00000000           mov dword ptr fs:[0], ecx
010fcce0 5b                       pop ebx
010fcce1 8be5                     mov esp, ebp
010fcce3 5d                       pop ebp
010fcce4 c21800                   ret 0x18
010fcce7 90                       nop 
010fcce8 90                       nop 
010fcce9 90                       nop 
010fccea 90                       nop 
010fcceb 90                       nop 
010fccec 90                       nop 
010fcced 90                       nop 
010fccee 90                       nop 
010fccef 90                       nop 
