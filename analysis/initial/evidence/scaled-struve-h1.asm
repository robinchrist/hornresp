010b18d0  55                       push     ebp
010b18d1  8bec                     mov      ebp, esp
010b18d3  83ec0c                   sub      esp, 0xc
010b18d6  6886714100               push     0x417186
010b18db  64a100000000             mov      eax, dword ptr fs:[0]
010b18e1  50                       push     eax
010b18e2  64892500000000           mov      dword ptr fs:[0], esp
010b18e9  81ec38020000             sub      esp, 0x238
010b18ef  53                       push     ebx
010b18f0  56                       push     esi
010b18f1  57                       push     edi
010b18f2  8965f4                   mov      dword ptr [ebp - 0xc], esp
010b18f5  c745f8705b4100           mov      dword ptr [ebp - 8], 0x415b70
010b18fc  8b3d18104000             mov      edi, dword ptr [0x401018]
010b1902  33c0                     xor      eax, eax
010b1904  bb05000000               mov      ebx, 5
010b1909  8d955cfeffff             lea      edx, [ebp - 0x1a4]
010b190f  8d4dcc                   lea      ecx, [ebp - 0x34]
010b1912  8945dc                   mov      dword ptr [ebp - 0x24], eax
010b1915  8945cc                   mov      dword ptr [ebp - 0x34], eax
010b1918  8945bc                   mov      dword ptr [ebp - 0x44], eax
010b191b  8945ac                   mov      dword ptr [ebp - 0x54], eax
010b191e  89459c                   mov      dword ptr [ebp - 0x64], eax
010b1921  89458c                   mov      dword ptr [ebp - 0x74], eax
010b1924  89857cffffff             mov      dword ptr [ebp - 0x84], eax
010b192a  89856cffffff             mov      dword ptr [ebp - 0x94], eax
010b1930  89855cffffff             mov      dword ptr [ebp - 0xa4], eax
010b1936  89854cffffff             mov      dword ptr [ebp - 0xb4], eax
010b193c  89853cffffff             mov      dword ptr [ebp - 0xc4], eax
010b1942  89852cffffff             mov      dword ptr [ebp - 0xd4], eax
010b1948  89851cffffff             mov      dword ptr [ebp - 0xe4], eax
010b194e  89850cffffff             mov      dword ptr [ebp - 0xf4], eax
010b1954  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
010b195a  8985ecfeffff             mov      dword ptr [ebp - 0x114], eax
010b1960  8985dcfeffff             mov      dword ptr [ebp - 0x124], eax
010b1966  8985ccfeffff             mov      dword ptr [ebp - 0x134], eax
010b196c  8985bcfeffff             mov      dword ptr [ebp - 0x144], eax
010b1972  8985acfeffff             mov      dword ptr [ebp - 0x154], eax
010b1978  89859cfeffff             mov      dword ptr [ebp - 0x164], eax
010b197e  89858cfeffff             mov      dword ptr [ebp - 0x174], eax
010b1984  89857cfeffff             mov      dword ptr [ebp - 0x184], eax
010b198a  89856cfeffff             mov      dword ptr [ebp - 0x194], eax
010b1990  89854cfeffff             mov      dword ptr [ebp - 0x1b4], eax
010b1996  89853cfeffff             mov      dword ptr [ebp - 0x1c4], eax
010b199c  89852cfeffff             mov      dword ptr [ebp - 0x1d4], eax
010b19a2  89851cfeffff             mov      dword ptr [ebp - 0x1e4], eax
010b19a8  89850cfeffff             mov      dword ptr [ebp - 0x1f4], eax
010b19ae  8985f4fdffff             mov      dword ptr [ebp - 0x20c], eax
010b19b4  8985e4fdffff             mov      dword ptr [ebp - 0x21c], eax
010b19ba  8985d4fdffff             mov      dword ptr [ebp - 0x22c], eax
010b19c0  8985c4fdffff             mov      dword ptr [ebp - 0x23c], eax
010b19c6  898564feffff             mov      dword ptr [ebp - 0x19c], eax
010b19cc  c78568feffff0000f03f     mov      dword ptr [ebp - 0x198], 0x3ff00000
010b19d6  899d5cfeffff             mov      dword ptr [ebp - 0x1a4], ebx
010b19dc  ffd7                     call     edi
010b19de  8b750c                   mov      esi, dword ptr [ebp + 0xc]
010b19e1  8d8d4cfeffff             lea      ecx, [ebp - 0x1b4]
010b19e7  8bd6                     mov      edx, esi
010b19e9  c78564feffff00000000     mov      dword ptr [ebp - 0x19c], 0
010b19f3  c78568feffff00003440     mov      dword ptr [ebp - 0x198], 0x40340000
010b19fd  c7855cfeffff05800000     mov      dword ptr [ebp - 0x1a4], 0x8005
010b1a07  ff1520104000             call     dword ptr [0x401020]
010b1a0d  50                       push     eax
010b1a0e  8d855cfeffff             lea      eax, [ebp - 0x1a4]
010b1a14  50                       push     eax
010b1a15  ff15b4104000             call     dword ptr [0x4010b4]
010b1a1b  6685c0                   test     ax, ax
010b1a1e  c78564feffff00000000     mov      dword ptr [ebp - 0x19c], 0
010b1a28  0f845e020000             je       0x10b1c8c
010b1a2e  8d955cfeffff             lea      edx, [ebp - 0x1a4]
010b1a34  8d8d6cffffff             lea      ecx, [ebp - 0x94]
010b1a3a  c78568feffff00000000     mov      dword ptr [ebp - 0x198], 0
010b1a44  899d5cfeffff             mov      dword ptr [ebp - 0x1a4], ebx
010b1a4a  ffd7                     call     edi
010b1a4c  dd05685b4100             fld      qword ptr [0x415b68]
010b1a52  833d0070180100           cmp      dword ptr [0x1187000], 0
010b1a59  7508                     jne      0x10b1a63
010b1a5b  dc3560771801             fdiv     qword ptr [0x1187760]
010b1a61  eb11                     jmp      0x10b1a74
010b1a63  ff3564771801             push     dword ptr [0x1187764]
010b1a69  ff3560771801             push     dword ptr [0x1187760]
010b1a6f  e8305736ff               call     0x4171a4
010b1a74  8d955cfeffff             lea      edx, [ebp - 0x1a4]
010b1a7a  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
010b1a80  899d5cfeffff             mov      dword ptr [ebp - 0x1a4], ebx
010b1a86  dd9d64feffff             fstp     qword ptr [ebp - 0x19c]
010b1a8c  ffd7                     call     edi
010b1a8e  b902000000               mov      ecx, 2
010b1a93  b801000000               mov      eax, 1
010b1a98  898d5cfeffff             mov      dword ptr [ebp - 0x1a4], ecx
010b1a9e  898d4cfeffff             mov      dword ptr [ebp - 0x1b4], ecx
010b1aa4  898d3cfeffff             mov      dword ptr [ebp - 0x1c4], ecx
010b1aaa  8d8d5cfeffff             lea      ecx, [ebp - 0x1a4]
010b1ab0  898564feffff             mov      dword ptr [ebp - 0x19c], eax
010b1ab6  898544feffff             mov      dword ptr [ebp - 0x1bc], eax
010b1abc  8d954cfeffff             lea      edx, [ebp - 0x1b4]
010b1ac2  51                       push     ecx
010b1ac3  8d853cfeffff             lea      eax, [ebp - 0x1c4]
010b1ac9  52                       push     edx
010b1aca  8d8de4fdffff             lea      ecx, [ebp - 0x21c]
010b1ad0  50                       push     eax
010b1ad1  8d95f4fdffff             lea      edx, [ebp - 0x20c]
010b1ad7  51                       push     ecx
010b1ad8  8d459c                   lea      eax, [ebp - 0x64]
010b1adb  52                       push     edx
010b1adc  50                       push     eax
010b1add  c78554feffff3c000000     mov      dword ptr [ebp - 0x1ac], 0x3c
010b1ae7  ff15cc104000             call     dword ptr [0x4010cc]
010b1aed  8b35a0114000             mov      esi, dword ptr [0x4011a0]
010b1af3  85c0                     test     eax, eax
010b1af5  0f8468010000             je       0x10b1c63
010b1afb  8d4dcc                   lea      ecx, [ebp - 0x34]
010b1afe  8d950cffffff             lea      edx, [ebp - 0xf4]
010b1b04  51                       push     ecx
010b1b05  52                       push     edx
010b1b06  c78544feffff00000000     mov      dword ptr [ebp - 0x1bc], 0
010b1b10  c78548feffff00001040     mov      dword ptr [ebp - 0x1b8], 0x40100000
010b1b1a  899d3cfeffff             mov      dword ptr [ebp - 0x1c4], ebx
010b1b20  c78534feffff00000000     mov      dword ptr [ebp - 0x1cc], 0
010b1b2a  c78538feffff0000f03f     mov      dword ptr [ebp - 0x1c8], 0x3ff00000
010b1b34  899d2cfeffff             mov      dword ptr [ebp - 0x1d4], ebx
010b1b3a  ff15c0124000             call     dword ptr [0x4012c0]
010b1b40  8b550c                   mov      edx, dword ptr [ebp + 0xc]
010b1b43  50                       push     eax
010b1b44  8d8d5cfeffff             lea      ecx, [ebp - 0x1a4]
010b1b4a  ff1520104000             call     dword ptr [0x401020]
010b1b50  50                       push     eax
010b1b51  8d85fcfeffff             lea      eax, [ebp - 0x104]
010b1b57  50                       push     eax
010b1b58  ffd6                     call     esi
010b1b5a  8b550c                   mov      edx, dword ptr [ebp + 0xc]
010b1b5d  50                       push     eax
010b1b5e  8d8d4cfeffff             lea      ecx, [ebp - 0x1b4]
010b1b64  ff1520104000             call     dword ptr [0x401020]
010b1b6a  8d8decfeffff             lea      ecx, [ebp - 0x114]
010b1b70  50                       push     eax
010b1b71  51                       push     ecx
010b1b72  ffd6                     call     esi
010b1b74  50                       push     eax
010b1b75  8d953cfeffff             lea      edx, [ebp - 0x1c4]
010b1b7b  8d459c                   lea      eax, [ebp - 0x64]
010b1b7e  52                       push     edx
010b1b7f  8d8ddcfeffff             lea      ecx, [ebp - 0x124]
010b1b85  50                       push     eax
010b1b86  51                       push     ecx
010b1b87  ffd6                     call     esi
010b1b89  50                       push     eax
010b1b8a  8d559c                   lea      edx, [ebp - 0x64]
010b1b8d  8d85ccfeffff             lea      eax, [ebp - 0x134]
010b1b93  52                       push     edx
010b1b94  50                       push     eax
010b1b95  ffd6                     call     esi
010b1b97  8d8d2cfeffff             lea      ecx, [ebp - 0x1d4]
010b1b9d  50                       push     eax
010b1b9e  8d95bcfeffff             lea      edx, [ebp - 0x144]
010b1ba4  51                       push     ecx
010b1ba5  52                       push     edx
010b1ba6  ff1504104000             call     dword ptr [0x401004]
010b1bac  50                       push     eax
010b1bad  8d85acfeffff             lea      eax, [ebp - 0x154]
010b1bb3  50                       push     eax
010b1bb4  ff15c0114000             call     dword ptr [0x4011c0]
010b1bba  8bd0                     mov      edx, eax
010b1bbc  8d4dcc                   lea      ecx, [ebp - 0x34]
010b1bbf  ffd7                     call     edi
010b1bc1  8d8d6cffffff             lea      ecx, [ebp - 0x94]
010b1bc7  8d55cc                   lea      edx, [ebp - 0x34]
010b1bca  51                       push     ecx
010b1bcb  8d850cffffff             lea      eax, [ebp - 0xf4]
010b1bd1  52                       push     edx
010b1bd2  50                       push     eax
010b1bd3  ff1570124000             call     dword ptr [0x401270]
010b1bd9  8bd0                     mov      edx, eax
010b1bdb  8d8d6cffffff             lea      ecx, [ebp - 0x94]
010b1be1  ffd7                     call     edi
010b1be3  68000028c0               push     0xc0280000
010b1be8  6a00                     push     0
010b1bea  6800002440               push     0x40240000
010b1bef  6a00                     push     0
010b1bf1  ff1548124000             call     dword ptr [0x401248]
010b1bf7  dd9d64feffff             fstp     qword ptr [ebp - 0x19c]
010b1bfd  8d4dcc                   lea      ecx, [ebp - 0x34]
010b1c00  8d950cffffff             lea      edx, [ebp - 0xf4]
010b1c06  51                       push     ecx
010b1c07  52                       push     edx
010b1c08  899d5cfeffff             mov      dword ptr [ebp - 0x1a4], ebx
010b1c0e  ff153c114000             call     dword ptr [0x40113c]
010b1c14  50                       push     eax
010b1c15  8d856cffffff             lea      eax, [ebp - 0x94]
010b1c1b  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
010b1c21  50                       push     eax
010b1c22  51                       push     ecx
010b1c23  ff153c114000             call     dword ptr [0x40113c]
010b1c29  50                       push     eax
010b1c2a  8d955cfeffff             lea      edx, [ebp - 0x1a4]
010b1c30  8d85ecfeffff             lea      eax, [ebp - 0x114]
010b1c36  52                       push     edx
010b1c37  50                       push     eax
010b1c38  ffd6                     call     esi
010b1c3a  50                       push     eax
010b1c3b  ff150c114000             call     dword ptr [0x40110c]
010b1c41  6685c0                   test     ax, ax
010b1c44  751d                     jne      0x10b1c63
010b1c46  8d8de4fdffff             lea      ecx, [ebp - 0x21c]
010b1c4c  8d95f4fdffff             lea      edx, [ebp - 0x20c]
010b1c52  51                       push     ecx
010b1c53  8d459c                   lea      eax, [ebp - 0x64]
010b1c56  52                       push     edx
010b1c57  50                       push     eax
010b1c58  ff15d8124000             call     dword ptr [0x4012d8]
010b1c5e  e990feffff               jmp      0x10b1af3
010b1c63  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
010b1c69  8d956cffffff             lea      edx, [ebp - 0x94]
010b1c6f  51                       push     ecx
010b1c70  8d850cffffff             lea      eax, [ebp - 0xf4]
010b1c76  52                       push     edx
010b1c77  50                       push     eax
010b1c78  ffd6                     call     esi
010b1c7a  8bd0                     mov      edx, eax
010b1c7c  8d8d7cffffff             lea      ecx, [ebp - 0x84]
010b1c82  ffd7                     call     edi
010b1c84  8b5d0c                   mov      ebx, dword ptr [ebp + 0xc]
010b1c87  e9ff070000               jmp      0x10b248b
010b1c8c  8d955cfeffff             lea      edx, [ebp - 0x1a4]
010b1c92  8d8d6cffffff             lea      ecx, [ebp - 0x94]
010b1c98  c78568feffff0000f03f     mov      dword ptr [ebp - 0x198], 0x3ff00000
010b1ca2  899d5cfeffff             mov      dword ptr [ebp - 0x1a4], ebx
010b1ca8  ffd7                     call     edi
010b1caa  8d8d5cfeffff             lea      ecx, [ebp - 0x1a4]
010b1cb0  8bd6                     mov      edx, esi
010b1cb2  51                       push     ecx
010b1cb3  8d8d4cfeffff             lea      ecx, [ebp - 0x1b4]
010b1cb9  c78564feffff00000000     mov      dword ptr [ebp - 0x19c], 0
010b1cc3  c78568feffff0000e03f     mov      dword ptr [ebp - 0x198], 0x3fe00000
010b1ccd  899d5cfeffff             mov      dword ptr [ebp - 0x1a4], ebx
010b1cd3  ff1520104000             call     dword ptr [0x401020]
010b1cd9  8b35a0114000             mov      esi, dword ptr [0x4011a0]
010b1cdf  8d950cffffff             lea      edx, [ebp - 0xf4]
010b1ce5  50                       push     eax
010b1ce6  52                       push     edx
010b1ce7  ffd6                     call     esi
010b1ce9  50                       push     eax
010b1cea  8d85fcfeffff             lea      eax, [ebp - 0x104]
010b1cf0  50                       push     eax
010b1cf1  ff1520124000             call     dword ptr [0x401220]
010b1cf7  8bd0                     mov      edx, eax
010b1cf9  8d4d8c                   lea      ecx, [ebp - 0x74]
010b1cfc  ffd7                     call     edi
010b1cfe  8b550c                   mov      edx, dword ptr [ebp + 0xc]
010b1d01  8d8d4cfeffff             lea      ecx, [ebp - 0x1b4]
010b1d07  c78564feffff00000000     mov      dword ptr [ebp - 0x19c], 0
010b1d11  c78568feffff00004940     mov      dword ptr [ebp - 0x198], 0x40490000
010b1d1b  c7855cfeffff05800000     mov      dword ptr [ebp - 0x1a4], 0x8005
010b1d25  ff1520104000             call     dword ptr [0x401020]
010b1d2b  8d8d5cfeffff             lea      ecx, [ebp - 0x1a4]
010b1d31  50                       push     eax
010b1d32  51                       push     ecx
010b1d33  ff1500104000             call     dword ptr [0x401000]
010b1d39  6685c0                   test     ax, ax
010b1d3c  741f                     je       0x10b1d5d
010b1d3e  8d955cfeffff             lea      edx, [ebp - 0x1a4]
010b1d44  8d4d8c                   lea      ecx, [ebp - 0x74]
010b1d47  c78564feffff19000000     mov      dword ptr [ebp - 0x19c], 0x19
010b1d51  c7855cfeffff02000000     mov      dword ptr [ebp - 0x1a4], 2
010b1d5b  ffd7                     call     edi
010b1d5d  b801000000               mov      eax, 1
010b1d62  b902000000               mov      ecx, 2
010b1d67  898564feffff             mov      dword ptr [ebp - 0x19c], eax
010b1d6d  898554feffff             mov      dword ptr [ebp - 0x1ac], eax
010b1d73  8d955cfeffff             lea      edx, [ebp - 0x1a4]
010b1d79  898d5cfeffff             mov      dword ptr [ebp - 0x1a4], ecx
010b1d7f  898d4cfeffff             mov      dword ptr [ebp - 0x1b4], ecx
010b1d85  8d458c                   lea      eax, [ebp - 0x74]
010b1d88  52                       push     edx
010b1d89  8d8d4cfeffff             lea      ecx, [ebp - 0x1b4]
010b1d8f  50                       push     eax
010b1d90  8d95c4fdffff             lea      edx, [ebp - 0x23c]
010b1d96  51                       push     ecx
010b1d97  8d85d4fdffff             lea      eax, [ebp - 0x22c]
010b1d9d  52                       push     edx
010b1d9e  8d4d9c                   lea      ecx, [ebp - 0x64]
010b1da1  50                       push     eax
010b1da2  51                       push     ecx
010b1da3  ff15cc104000             call     dword ptr [0x4010cc]
010b1da9  85c0                     test     eax, eax
010b1dab  0f8468010000             je       0x10b1f19
010b1db1  8d55cc                   lea      edx, [ebp - 0x34]
010b1db4  8d850cffffff             lea      eax, [ebp - 0xf4]
010b1dba  52                       push     edx
010b1dbb  50                       push     eax
010b1dbc  c78564feffff00000000     mov      dword ptr [ebp - 0x19c], 0
010b1dc6  c78568feffff00001040     mov      dword ptr [ebp - 0x198], 0x40100000
010b1dd0  899d5cfeffff             mov      dword ptr [ebp - 0x1a4], ebx
010b1dd6  c78554feffff00000000     mov      dword ptr [ebp - 0x1ac], 0
010b1de0  c78558feffff0000f03f     mov      dword ptr [ebp - 0x1a8], 0x3ff00000
010b1dea  899d4cfeffff             mov      dword ptr [ebp - 0x1b4], ebx
010b1df0  ff15c0124000             call     dword ptr [0x4012c0]
010b1df6  8d8d5cfeffff             lea      ecx, [ebp - 0x1a4]
010b1dfc  50                       push     eax
010b1dfd  8d559c                   lea      edx, [ebp - 0x64]
010b1e00  51                       push     ecx
010b1e01  8d85fcfeffff             lea      eax, [ebp - 0x104]
010b1e07  52                       push     edx
010b1e08  50                       push     eax
010b1e09  ffd6                     call     esi
010b1e0b  8d4d9c                   lea      ecx, [ebp - 0x64]
010b1e0e  50                       push     eax
010b1e0f  8d95ecfeffff             lea      edx, [ebp - 0x114]
010b1e15  51                       push     ecx
010b1e16  52                       push     edx
010b1e17  ffd6                     call     esi
010b1e19  50                       push     eax
010b1e1a  8d854cfeffff             lea      eax, [ebp - 0x1b4]
010b1e20  8d8ddcfeffff             lea      ecx, [ebp - 0x124]
010b1e26  50                       push     eax
010b1e27  51                       push     ecx
010b1e28  ff1504104000             call     dword ptr [0x401004]
010b1e2e  8d95ccfeffff             lea      edx, [ebp - 0x134]
010b1e34  50                       push     eax
010b1e35  52                       push     edx
010b1e36  ffd6                     call     esi
010b1e38  8b550c                   mov      edx, dword ptr [ebp + 0xc]
010b1e3b  50                       push     eax
010b1e3c  8d8d3cfeffff             lea      ecx, [ebp - 0x1c4]
010b1e42  ff1520104000             call     dword ptr [0x401020]
010b1e48  8b550c                   mov      edx, dword ptr [ebp + 0xc]
010b1e4b  50                       push     eax
010b1e4c  8d8d2cfeffff             lea      ecx, [ebp - 0x1d4]
010b1e52  ff1520104000             call     dword ptr [0x401020]
010b1e58  50                       push     eax
010b1e59  8d85bcfeffff             lea      eax, [ebp - 0x144]
010b1e5f  50                       push     eax
010b1e60  ffd6                     call     esi
010b1e62  8d8dacfeffff             lea      ecx, [ebp - 0x154]
010b1e68  50                       push     eax
010b1e69  51                       push     ecx
010b1e6a  ff15c0114000             call     dword ptr [0x4011c0]
010b1e70  8bd0                     mov      edx, eax
010b1e72  8d4dcc                   lea      ecx, [ebp - 0x34]
010b1e75  ffd7                     call     edi
010b1e77  8d956cffffff             lea      edx, [ebp - 0x94]
010b1e7d  8d45cc                   lea      eax, [ebp - 0x34]
010b1e80  52                       push     edx
010b1e81  8d8d0cffffff             lea      ecx, [ebp - 0xf4]
010b1e87  50                       push     eax
010b1e88  51                       push     ecx
010b1e89  ff1570124000             call     dword ptr [0x401270]
010b1e8f  8bd0                     mov      edx, eax
010b1e91  8d8d6cffffff             lea      ecx, [ebp - 0x94]
010b1e97  ffd7                     call     edi
010b1e99  68000028c0               push     0xc0280000
010b1e9e  6a00                     push     0
010b1ea0  6800002440               push     0x40240000
010b1ea5  6a00                     push     0
010b1ea7  ff1548124000             call     dword ptr [0x401248]
010b1ead  dd9d64feffff             fstp     qword ptr [ebp - 0x19c]
010b1eb3  8d55cc                   lea      edx, [ebp - 0x34]
010b1eb6  8d850cffffff             lea      eax, [ebp - 0xf4]
010b1ebc  52                       push     edx
010b1ebd  50                       push     eax
010b1ebe  899d5cfeffff             mov      dword ptr [ebp - 0x1a4], ebx
010b1ec4  ff153c114000             call     dword ptr [0x40113c]
010b1eca  8d8d6cffffff             lea      ecx, [ebp - 0x94]
010b1ed0  50                       push     eax
010b1ed1  8d95fcfeffff             lea      edx, [ebp - 0x104]
010b1ed7  51                       push     ecx
010b1ed8  52                       push     edx
010b1ed9  ff153c114000             call     dword ptr [0x40113c]
010b1edf  50                       push     eax
010b1ee0  8d855cfeffff             lea      eax, [ebp - 0x1a4]
010b1ee6  8d8decfeffff             lea      ecx, [ebp - 0x114]
010b1eec  50                       push     eax
010b1eed  51                       push     ecx
010b1eee  ffd6                     call     esi
010b1ef0  50                       push     eax
010b1ef1  ff150c114000             call     dword ptr [0x40110c]
010b1ef7  6685c0                   test     ax, ax
010b1efa  751d                     jne      0x10b1f19
010b1efc  8d95c4fdffff             lea      edx, [ebp - 0x23c]
010b1f02  8d85d4fdffff             lea      eax, [ebp - 0x22c]
010b1f08  52                       push     edx
010b1f09  8d4d9c                   lea      ecx, [ebp - 0x64]
010b1f0c  50                       push     eax
010b1f0d  51                       push     ecx
010b1f0e  ff15d8124000             call     dword ptr [0x4012d8]
010b1f14  e990feffff               jmp      0x10b1da9
010b1f19  8d955cfeffff             lea      edx, [ebp - 0x1a4]
010b1f1f  8d8d4cfeffff             lea      ecx, [ebp - 0x1b4]
010b1f25  52                       push     edx
010b1f26  8b550c                   mov      edx, dword ptr [ebp + 0xc]
010b1f29  c78564feffff00000000     mov      dword ptr [ebp - 0x19c], 0
010b1f33  c78568feffff00001040     mov      dword ptr [ebp - 0x198], 0x40100000
010b1f3d  899d5cfeffff             mov      dword ptr [ebp - 0x1a4], ebx
010b1f43  ff1520104000             call     dword ptr [0x401020]
010b1f49  50                       push     eax
010b1f4a  8d850cffffff             lea      eax, [ebp - 0xf4]
010b1f50  50                       push     eax
010b1f51  ff15c0114000             call     dword ptr [0x4011c0]
010b1f57  8bd0                     mov      edx, eax
010b1f59  8d8d3cffffff             lea      ecx, [ebp - 0xc4]
010b1f5f  ffd7                     call     edi
010b1f61  8d8d3cffffff             lea      ecx, [ebp - 0xc4]
010b1f67  8d953cffffff             lea      edx, [ebp - 0xc4]
010b1f6d  51                       push     ecx
010b1f6e  8d850cffffff             lea      eax, [ebp - 0xf4]
010b1f74  52                       push     edx
010b1f75  50                       push     eax
010b1f76  ffd6                     call     esi
010b1f78  8bd0                     mov      edx, eax
010b1f7a  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
010b1f80  ffd7                     call     edi
010b1f82  8d8d5cfeffff             lea      ecx, [ebp - 0x1a4]
010b1f88  8d954cffffff             lea      edx, [ebp - 0xb4]
010b1f8e  51                       push     ecx
010b1f8f  8d850cffffff             lea      eax, [ebp - 0xf4]
010b1f95  52                       push     edx
010b1f96  50                       push     eax
010b1f97  c78564feffffec1d8e27     mov      dword ptr [ebp - 0x19c], 0x278e1dec
010b1fa1  c78568feffff2bcad13e     mov      dword ptr [ebp - 0x198], 0x3ed1ca2b
010b1fab  899d5cfeffff             mov      dword ptr [ebp - 0x1a4], ebx
010b1fb1  c78554feffffc52001ba     mov      dword ptr [ebp - 0x1ac], 0xba0120c5
010b1fbb  c78558feffff6711f53e     mov      dword ptr [ebp - 0x1a8], 0x3ef51167
010b1fc5  899d4cfeffff             mov      dword ptr [ebp - 0x1b4], ebx
010b1fcb  c78544feffff649abfba     mov      dword ptr [ebp - 0x1bc], 0xbabf9a64
010b1fd5  c78548feffffd0720e3f     mov      dword ptr [ebp - 0x1b8], 0x3f0e72d0
010b1fdf  899d3cfeffff             mov      dword ptr [ebp - 0x1c4], ebx
010b1fe5  c78534feffff427fb52b     mov      dword ptr [ebp - 0x1cc], 0x2bb57f42
010b1fef  c78538feffff73412d3f     mov      dword ptr [ebp - 0x1c8], 0x3f2d4173
010b1ff9  899d2cfeffff             mov      dword ptr [ebp - 0x1d4], ebx
010b1fff  c78524feffff2713b12c     mov      dword ptr [ebp - 0x1dc], 0x2cb11327
010b2009  c78528feffff83ef673f     mov      dword ptr [ebp - 0x1d8], 0x3f67ef83
010b2013  899d1cfeffff             mov      dword ptr [ebp - 0x1e4], ebx
010b2019  c78514feffff9d227035     mov      dword ptr [ebp - 0x1ec], 0x3570229d
010b2023  c78518feffff4588d93f     mov      dword ptr [ebp - 0x1e8], 0x3fd98845
010b202d  899d0cfeffff             mov      dword ptr [ebp - 0x1f4], ebx
010b2033  ffd6                     call     esi
010b2035  8d8d4cfeffff             lea      ecx, [ebp - 0x1b4]
010b203b  50                       push     eax
010b203c  8d95fcfeffff             lea      edx, [ebp - 0x104]
010b2042  51                       push     ecx
010b2043  52                       push     edx
010b2044  ff1504104000             call     dword ptr [0x401004]
010b204a  50                       push     eax
010b204b  8d854cffffff             lea      eax, [ebp - 0xb4]
010b2051  8d8decfeffff             lea      ecx, [ebp - 0x114]
010b2057  50                       push     eax
010b2058  51                       push     ecx
010b2059  ffd6                     call     esi
010b205b  50                       push     eax
010b205c  8d953cfeffff             lea      edx, [ebp - 0x1c4]
010b2062  8d85dcfeffff             lea      eax, [ebp - 0x124]
010b2068  52                       push     edx
010b2069  50                       push     eax
010b206a  ff1570124000             call     dword ptr [0x401270]
010b2070  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
010b2076  50                       push     eax
010b2077  8d95ccfeffff             lea      edx, [ebp - 0x134]
010b207d  51                       push     ecx
010b207e  52                       push     edx
010b207f  ffd6                     call     esi
010b2081  50                       push     eax
010b2082  8d852cfeffff             lea      eax, [ebp - 0x1d4]
010b2088  8d8dbcfeffff             lea      ecx, [ebp - 0x144]
010b208e  50                       push     eax
010b208f  51                       push     ecx
010b2090  ff1504104000             call     dword ptr [0x401004]
010b2096  50                       push     eax
010b2097  8d954cffffff             lea      edx, [ebp - 0xb4]
010b209d  8d85acfeffff             lea      eax, [ebp - 0x154]
010b20a3  52                       push     edx
010b20a4  50                       push     eax
010b20a5  ffd6                     call     esi
010b20a7  8d8d1cfeffff             lea      ecx, [ebp - 0x1e4]
010b20ad  50                       push     eax
010b20ae  8d959cfeffff             lea      edx, [ebp - 0x164]
010b20b4  51                       push     ecx
010b20b5  52                       push     edx
010b20b6  ff1570124000             call     dword ptr [0x401270]
010b20bc  50                       push     eax
010b20bd  8d854cffffff             lea      eax, [ebp - 0xb4]
010b20c3  8d8d8cfeffff             lea      ecx, [ebp - 0x174]
010b20c9  50                       push     eax
010b20ca  51                       push     ecx
010b20cb  ffd6                     call     esi
010b20cd  50                       push     eax
010b20ce  8d950cfeffff             lea      edx, [ebp - 0x1f4]
010b20d4  8d857cfeffff             lea      eax, [ebp - 0x184]
010b20da  52                       push     edx
010b20db  50                       push     eax
010b20dc  ff1570124000             call     dword ptr [0x401270]
010b20e2  8bd0                     mov      edx, eax
010b20e4  8d4dac                   lea      ecx, [ebp - 0x54]
010b20e7  ffd7                     call     edi
010b20e9  8d8d9cfeffff             lea      ecx, [ebp - 0x164]
010b20ef  8d95dcfeffff             lea      edx, [ebp - 0x124]
010b20f5  51                       push     ecx
010b20f6  52                       push     edx
010b20f7  6a02                     push     2
010b20f9  ff1548104000             call     dword ptr [0x401048]
010b20ff  83c40c                   add      esp, 0xc
010b2102  8d853cffffff             lea      eax, [ebp - 0xc4]
010b2108  8d8d5cfeffff             lea      ecx, [ebp - 0x1a4]
010b210e  8d954cffffff             lea      edx, [ebp - 0xb4]
010b2114  50                       push     eax
010b2115  51                       push     ecx
010b2116  8d850cffffff             lea      eax, [ebp - 0xf4]
010b211c  52                       push     edx
010b211d  50                       push     eax
010b211e  c78564feffff5e32e36c     mov      dword ptr [ebp - 0x19c], 0x6ce3325e
010b2128  c78568feffff80b2cebe     mov      dword ptr [ebp - 0x198], 0xbeceb280
010b2132  899d5cfeffff             mov      dword ptr [ebp - 0x1a4], ebx
010b2138  c78554feffff0ff3a3e9     mov      dword ptr [ebp - 0x1ac], 0xe9a3f30f
010b2142  c78558feffff0502f13e     mov      dword ptr [ebp - 0x1a8], 0x3ef10205
010b214c  899d4cfeffff             mov      dword ptr [ebp - 0x1b4], ebx
010b2152  c78544feffff567bab41     mov      dword ptr [ebp - 0x1bc], 0x41ab7b56
010b215c  c78548feffff5ee7043f     mov      dword ptr [ebp - 0x1b8], 0x3f04e75e
010b2166  899d3cfeffff             mov      dword ptr [ebp - 0x1c4], ebx
010b216c  c78534fefffff926071c     mov      dword ptr [ebp - 0x1cc], 0x1c0726f9
010b2176  c78538feffff5be91b3f     mov      dword ptr [ebp - 0x1c8], 0x3f1be95b
010b2180  899d2cfeffff             mov      dword ptr [ebp - 0x1d4], ebx
010b2186  c78524feffffbc964ef3     mov      dword ptr [ebp - 0x1dc], 0xf34e96bc
010b2190  c78528feffffa7f0443f     mov      dword ptr [ebp - 0x1d8], 0x3f44f0a7
010b219a  899d1cfeffff             mov      dword ptr [ebp - 0x1e4], ebx
010b21a0  c78514feffff1cb25cd2     mov      dword ptr [ebp - 0x1ec], 0xd25cb21c
010b21aa  c78518feffff3326a33f     mov      dword ptr [ebp - 0x1e8], 0x3fa32633
010b21b4  899d0cfeffff             mov      dword ptr [ebp - 0x1f4], ebx
010b21ba  ffd6                     call     esi
010b21bc  8d8d4cfeffff             lea      ecx, [ebp - 0x1b4]
010b21c2  50                       push     eax
010b21c3  8d95fcfeffff             lea      edx, [ebp - 0x104]
010b21c9  51                       push     ecx
010b21ca  52                       push     edx
010b21cb  ff1570124000             call     dword ptr [0x401270]
010b21d1  50                       push     eax
010b21d2  8d854cffffff             lea      eax, [ebp - 0xb4]
010b21d8  8d8decfeffff             lea      ecx, [ebp - 0x114]
010b21de  50                       push     eax
010b21df  51                       push     ecx
010b21e0  ffd6                     call     esi
010b21e2  50                       push     eax
010b21e3  8d953cfeffff             lea      edx, [ebp - 0x1c4]
010b21e9  8d85dcfeffff             lea      eax, [ebp - 0x124]
010b21ef  52                       push     edx
010b21f0  50                       push     eax
010b21f1  ff1504104000             call     dword ptr [0x401004]
010b21f7  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
010b21fd  50                       push     eax
010b21fe  51                       push     ecx
010b21ff  8d95ccfeffff             lea      edx, [ebp - 0x134]
010b2205  52                       push     edx
010b2206  ffd6                     call     esi
010b2208  50                       push     eax
010b2209  8d852cfeffff             lea      eax, [ebp - 0x1d4]
010b220f  8d8dbcfeffff             lea      ecx, [ebp - 0x144]
010b2215  50                       push     eax
010b2216  51                       push     ecx
010b2217  ff1570124000             call     dword ptr [0x401270]
010b221d  50                       push     eax
010b221e  8d954cffffff             lea      edx, [ebp - 0xb4]
010b2224  8d85acfeffff             lea      eax, [ebp - 0x154]
010b222a  52                       push     edx
010b222b  50                       push     eax
010b222c  ffd6                     call     esi
010b222e  8d8d1cfeffff             lea      ecx, [ebp - 0x1e4]
010b2234  50                       push     eax
010b2235  8d959cfeffff             lea      edx, [ebp - 0x164]
010b223b  51                       push     ecx
010b223c  52                       push     edx
010b223d  ff1504104000             call     dword ptr [0x401004]
010b2243  50                       push     eax
010b2244  8d854cffffff             lea      eax, [ebp - 0xb4]
010b224a  8d8d8cfeffff             lea      ecx, [ebp - 0x174]
010b2250  50                       push     eax
010b2251  51                       push     ecx
010b2252  ffd6                     call     esi
010b2254  50                       push     eax
010b2255  8d950cfeffff             lea      edx, [ebp - 0x1f4]
010b225b  8d857cfeffff             lea      eax, [ebp - 0x184]
010b2261  52                       push     edx
010b2262  50                       push     eax
010b2263  ff1570124000             call     dword ptr [0x401270]
010b2269  8d8d6cfeffff             lea      ecx, [ebp - 0x194]
010b226f  50                       push     eax
010b2270  51                       push     ecx
010b2271  ffd6                     call     esi
010b2273  8bd0                     mov      edx, eax
010b2275  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
010b227b  ffd7                     call     edi
010b227d  8d957cfeffff             lea      edx, [ebp - 0x184]
010b2283  8d85bcfeffff             lea      eax, [ebp - 0x144]
010b2289  52                       push     edx
010b228a  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
010b2290  50                       push     eax
010b2291  51                       push     ecx
010b2292  6a03                     push     3
010b2294  ff1548104000             call     dword ptr [0x401048]
010b229a  dd0560771801             fld      qword ptr [0x1187760]
010b22a0  dc0d88174000             fmul     qword ptr [0x401788]
010b22a6  8b550c                   mov      edx, dword ptr [ebp + 0xc]
010b22a9  83c410                   add      esp, 0x10
010b22ac  8d8d4cfeffff             lea      ecx, [ebp - 0x1b4]
010b22b2  899d5cfeffff             mov      dword ptr [ebp - 0x1a4], ebx
010b22b8  dd9d64feffff             fstp     qword ptr [ebp - 0x19c]
010b22be  ff1520104000             call     dword ptr [0x401020]
010b22c4  50                       push     eax
010b22c5  8d955cfeffff             lea      edx, [ebp - 0x1a4]
010b22cb  8d850cffffff             lea      eax, [ebp - 0xf4]
010b22d1  52                       push     edx
010b22d2  50                       push     eax
010b22d3  ff1504104000             call     dword ptr [0x401004]
010b22d9  8bd0                     mov      edx, eax
010b22db  8d4ddc                   lea      ecx, [ebp - 0x24]
010b22de  ffd7                     call     edi
010b22e0  8b550c                   mov      edx, dword ptr [ebp + 0xc]
010b22e3  8d8d5cfeffff             lea      ecx, [ebp - 0x1a4]
010b22e9  ff1520104000             call     dword ptr [0x401020]
010b22ef  50                       push     eax
010b22f0  ff154c124000             call     dword ptr [0x40124c]
010b22f6  d9fa                     fsqrt    
010b22f8  8d4ddc                   lea      ecx, [ebp - 0x24]
010b22fb  899d2cfeffff             mov      dword ptr [ebp - 0x1d4], ebx
010b2301  51                       push     ecx
010b2302  dd0550144000             fld      qword ptr [0x401450]
010b2308  833d0070180100           cmp      dword ptr [0x1187000], 0
010b230f  7504                     jne      0x10b2315
010b2311  d8f1                     fdiv     st(1)
010b2313  eb09                     jmp      0x10b231e
010b2315  50                       push     eax
010b2316  b008                     mov      al, 8
010b2318  e88d4e36ff               call     0x4171aa
010b231d  58                       pop      eax
010b231e  dd9d34feffff             fstp     qword ptr [ebp - 0x1cc]
010b2324  ddd8                     fstp     st(0)
010b2326  ff154c124000             call     dword ptr [0x40124c]
010b232c  d9fe                     fsin     
010b232e  8d55dc                   lea      edx, [ebp - 0x24]
010b2331  899d4cfeffff             mov      dword ptr [ebp - 0x1b4], ebx
010b2337  52                       push     edx
010b2338  dd9d54feffff             fstp     qword ptr [ebp - 0x1ac]
010b233e  ff154c124000             call     dword ptr [0x40124c]
010b2344  d9ff                     fcos     
010b2346  8d852cfeffff             lea      eax, [ebp - 0x1d4]
010b234c  8d4dac                   lea      ecx, [ebp - 0x54]
010b234f  50                       push     eax
010b2350  8d954cfeffff             lea      edx, [ebp - 0x1b4]
010b2356  51                       push     ecx
010b2357  8d850cffffff             lea      eax, [ebp - 0xf4]
010b235d  52                       push     edx
010b235e  50                       push     eax
010b235f  899d3cfeffff             mov      dword ptr [ebp - 0x1c4], ebx
010b2365  dd9d44feffff             fstp     qword ptr [ebp - 0x1bc]
010b236b  ffd6                     call     esi
010b236d  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
010b2373  50                       push     eax
010b2374  8d953cfeffff             lea      edx, [ebp - 0x1c4]
010b237a  51                       push     ecx
010b237b  8d85fcfeffff             lea      eax, [ebp - 0x104]
010b2381  52                       push     edx
010b2382  50                       push     eax
010b2383  ffd6                     call     esi
010b2385  8d8decfeffff             lea      ecx, [ebp - 0x114]
010b238b  50                       push     eax
010b238c  51                       push     ecx
010b238d  ff1570124000             call     dword ptr [0x401270]
010b2393  8d95dcfeffff             lea      edx, [ebp - 0x124]
010b2399  50                       push     eax
010b239a  52                       push     edx
010b239b  ffd6                     call     esi
010b239d  8bd0                     mov      edx, eax
010b239f  8d4dbc                   lea      ecx, [ebp - 0x44]
010b23a2  ffd7                     call     edi
010b23a4  8d8decfeffff             lea      ecx, [ebp - 0x114]
010b23aa  ff1524104000             call     dword ptr [0x401024]
010b23b0  dd0550144000             fld      qword ptr [0x401450]
010b23b6  833d0070180100           cmp      dword ptr [0x1187000], 0
010b23bd  7508                     jne      0x10b23c7
010b23bf  dc3560771801             fdiv     qword ptr [0x1187760]
010b23c5  eb11                     jmp      0x10b23d8
010b23c7  ff3564771801             push     dword ptr [0x1187764]
010b23cd  ff3560771801             push     dword ptr [0x1187760]
010b23d3  e8cc4d36ff               call     0x4171a4
010b23d8  8d852cfeffff             lea      eax, [ebp - 0x1d4]
010b23de  8d8d3cfeffff             lea      ecx, [ebp - 0x1c4]
010b23e4  899d2cfeffff             mov      dword ptr [ebp - 0x1d4], ebx
010b23ea  899d3cfeffff             mov      dword ptr [ebp - 0x1c4], ebx
010b23f0  8b5d0c                   mov      ebx, dword ptr [ebp + 0xc]
010b23f3  50                       push     eax
010b23f4  8d956cffffff             lea      edx, [ebp - 0x94]
010b23fa  51                       push     ecx
010b23fb  52                       push     edx
010b23fc  8bd3                     mov      edx, ebx
010b23fe  8d8d5cfeffff             lea      ecx, [ebp - 0x1a4]
010b2404  c78544feffff00000000     mov      dword ptr [ebp - 0x1bc], 0
010b240e  c78548feffff0000f03f     mov      dword ptr [ebp - 0x1b8], 0x3ff00000
010b2418  dd9d34feffff             fstp     qword ptr [ebp - 0x1cc]
010b241e  ff1520104000             call     dword ptr [0x401020]
010b2424  50                       push     eax
010b2425  8bd3                     mov      edx, ebx
010b2427  8d8d4cfeffff             lea      ecx, [ebp - 0x1b4]
010b242d  ff1520104000             call     dword ptr [0x401020]
010b2433  50                       push     eax
010b2434  8d850cffffff             lea      eax, [ebp - 0xf4]
010b243a  50                       push     eax
010b243b  ffd6                     call     esi
010b243d  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
010b2443  50                       push     eax
010b2444  51                       push     ecx
010b2445  ff15c0114000             call     dword ptr [0x4011c0]
010b244b  8d95ecfeffff             lea      edx, [ebp - 0x114]
010b2451  50                       push     eax
010b2452  52                       push     edx
010b2453  ff1570124000             call     dword ptr [0x401270]
010b2459  50                       push     eax
010b245a  8d85dcfeffff             lea      eax, [ebp - 0x124]
010b2460  50                       push     eax
010b2461  ffd6                     call     esi
010b2463  8d4dbc                   lea      ecx, [ebp - 0x44]
010b2466  50                       push     eax
010b2467  51                       push     ecx
010b2468  8d95ccfeffff             lea      edx, [ebp - 0x134]
010b246e  52                       push     edx
010b246f  ff1570124000             call     dword ptr [0x401270]
010b2475  8bd0                     mov      edx, eax
010b2477  8d8d7cffffff             lea      ecx, [ebp - 0x84]
010b247d  ffd7                     call     edi
010b247f  8d8decfeffff             lea      ecx, [ebp - 0x114]
010b2485  ff1524104000             call     dword ptr [0x401024]
010b248b  8bd3                     mov      edx, ebx
010b248d  8d8d5cfeffff             lea      ecx, [ebp - 0x1a4]
010b2493  ff1520104000             call     dword ptr [0x401020]
010b2499  50                       push     eax
010b249a  8d857cffffff             lea      eax, [ebp - 0x84]
010b24a0  8d8d0cffffff             lea      ecx, [ebp - 0xf4]
010b24a6  50                       push     eax
010b24a7  51                       push     ecx
010b24a8  ffd6                     call     esi
010b24aa  8bd0                     mov      edx, eax
010b24ac  8d8d1cffffff             lea      ecx, [ebp - 0xe4]
010b24b2  ffd7                     call     edi
010b24b4  9b                       wait     
010b24b5  68a3250b01               push     0x10b25a3
010b24ba  eb6b                     jmp      0x10b2527
010b24bc  f645fc04                 test     byte ptr [ebp - 4], 4
010b24c0  740c                     je       0x10b24ce
010b24c2  8d8d1cffffff             lea      ecx, [ebp - 0xe4]
010b24c8  ff1524104000             call     dword ptr [0x401024]
010b24ce  8d956cfeffff             lea      edx, [ebp - 0x194]
010b24d4  8d857cfeffff             lea      eax, [ebp - 0x184]
010b24da  52                       push     edx
010b24db  8d8d8cfeffff             lea      ecx, [ebp - 0x174]
010b24e1  50                       push     eax
010b24e2  8d959cfeffff             lea      edx, [ebp - 0x164]
010b24e8  51                       push     ecx
010b24e9  8d85acfeffff             lea      eax, [ebp - 0x154]
010b24ef  52                       push     edx
010b24f0  8d8dbcfeffff             lea      ecx, [ebp - 0x144]
010b24f6  50                       push     eax
010b24f7  8d95ccfeffff             lea      edx, [ebp - 0x134]
010b24fd  51                       push     ecx
010b24fe  8d85dcfeffff             lea      eax, [ebp - 0x124]
010b2504  52                       push     edx
010b2505  8d8decfeffff             lea      ecx, [ebp - 0x114]
010b250b  50                       push     eax
010b250c  8d95fcfeffff             lea      edx, [ebp - 0x104]
010b2512  51                       push     ecx
010b2513  8d850cffffff             lea      eax, [ebp - 0xf4]
010b2519  52                       push     edx
010b251a  50                       push     eax
010b251b  6a0b                     push     0xb
010b251d  ff1548104000             call     dword ptr [0x401048]
010b2523  83c430                   add      esp, 0x30
010b2526  c3                       ret      
010b2527  8d8dc4fdffff             lea      ecx, [ebp - 0x23c]
010b252d  8d95d4fdffff             lea      edx, [ebp - 0x22c]
010b2533  51                       push     ecx
010b2534  8d85e4fdffff             lea      eax, [ebp - 0x21c]
010b253a  52                       push     edx
010b253b  8d8df4fdffff             lea      ecx, [ebp - 0x20c]
010b2541  50                       push     eax
010b2542  51                       push     ecx
010b2543  6a04                     push     4
010b2545  ff1548104000             call     dword ptr [0x401048]
010b254b  8b3524104000             mov      esi, dword ptr [0x401024]
010b2551  83c414                   add      esp, 0x14
010b2554  8d4ddc                   lea      ecx, [ebp - 0x24]
010b2557  ffd6                     call     esi
010b2559  8d4dcc                   lea      ecx, [ebp - 0x34]
010b255c  ffd6                     call     esi
010b255e  8d4dbc                   lea      ecx, [ebp - 0x44]
010b2561  ffd6                     call     esi
010b2563  8d4dac                   lea      ecx, [ebp - 0x54]
010b2566  ffd6                     call     esi
010b2568  8d4d9c                   lea      ecx, [ebp - 0x64]
010b256b  ffd6                     call     esi
010b256d  8d4d8c                   lea      ecx, [ebp - 0x74]
010b2570  ffd6                     call     esi
010b2572  8d8d7cffffff             lea      ecx, [ebp - 0x84]
010b2578  ffd6                     call     esi
010b257a  8d8d6cffffff             lea      ecx, [ebp - 0x94]
010b2580  ffd6                     call     esi
010b2582  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
010b2588  ffd6                     call     esi
010b258a  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
010b2590  ffd6                     call     esi
010b2592  8d8d3cffffff             lea      ecx, [ebp - 0xc4]
010b2598  ffd6                     call     esi
010b259a  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
010b25a0  ffd6                     call     esi
010b25a2  c3                       ret      
010b25a3  8b4508                   mov      eax, dword ptr [ebp + 8]
010b25a6  8b8d1cffffff             mov      ecx, dword ptr [ebp - 0xe4]
010b25ac  8bd0                     mov      edx, eax
010b25ae  5f                       pop      edi
010b25af  5e                       pop      esi
010b25b0  5b                       pop      ebx
010b25b1  890a                     mov      dword ptr [edx], ecx
010b25b3  8b8d20ffffff             mov      ecx, dword ptr [ebp - 0xe0]
010b25b9  894a04                   mov      dword ptr [edx + 4], ecx
010b25bc  8b8d24ffffff             mov      ecx, dword ptr [ebp - 0xdc]
010b25c2  894a08                   mov      dword ptr [edx + 8], ecx
010b25c5  8b8d28ffffff             mov      ecx, dword ptr [ebp - 0xd8]
010b25cb  894a0c                   mov      dword ptr [edx + 0xc], ecx
010b25ce  8b4dec                   mov      ecx, dword ptr [ebp - 0x14]
010b25d1  64890d00000000           mov      dword ptr fs:[0], ecx
010b25d8  8be5                     mov      esp, ebp
010b25da  5d                       pop      ebp
010b25db  c20800                   ret      8
