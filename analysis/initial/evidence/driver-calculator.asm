
0x5cfda0..0x5d1130 SHA256=2da4ea41f97bd7fd7449f03db2d8910ddf520beeea075839c062967c7390a9c0
005cfda0  55                       push     ebp
005cfda1  8bec                     mov      ebp, esp
005cfda3  83ec14                   sub      esp, 0x14
005cfda6  6886714100               push     0x417186
005cfdab  64a100000000             mov      eax, dword ptr fs:[0]
005cfdb1  50                       push     eax
005cfdb2  64892500000000           mov      dword ptr fs:[0], esp
005cfdb9  81ec3c010000             sub      esp, 0x13c
005cfdbf  53                       push     ebx
005cfdc0  56                       push     esi
005cfdc1  57                       push     edi
005cfdc2  8965ec                   mov      dword ptr [ebp - 0x14], esp
005cfdc5  c745f000284000           mov      dword ptr [ebp - 0x10], 0x402800
005cfdcc  33c0                     xor      eax, eax
005cfdce  8945f4                   mov      dword ptr [ebp - 0xc], eax
005cfdd1  8945f8                   mov      dword ptr [ebp - 8], eax
005cfdd4  8945e0                   mov      dword ptr [ebp - 0x20], eax
005cfdd7  8945cc                   mov      dword ptr [ebp - 0x34], eax
005cfdda  8945bc                   mov      dword ptr [ebp - 0x44], eax
005cfddd  8945b8                   mov      dword ptr [ebp - 0x48], eax
005cfde0  8945b4                   mov      dword ptr [ebp - 0x4c], eax
005cfde3  8945b0                   mov      dword ptr [ebp - 0x50], eax
005cfde6  8945ac                   mov      dword ptr [ebp - 0x54], eax
005cfde9  89459c                   mov      dword ptr [ebp - 0x64], eax
005cfdec  89458c                   mov      dword ptr [ebp - 0x74], eax
005cfdef  89857cffffff             mov      dword ptr [ebp - 0x84], eax
005cfdf5  89856cffffff             mov      dword ptr [ebp - 0x94], eax
005cfdfb  89855cffffff             mov      dword ptr [ebp - 0xa4], eax
005cfe01  89854cffffff             mov      dword ptr [ebp - 0xb4], eax
005cfe07  89853cffffff             mov      dword ptr [ebp - 0xc4], eax
005cfe0d  89852cffffff             mov      dword ptr [ebp - 0xd4], eax
005cfe13  89851cffffff             mov      dword ptr [ebp - 0xe4], eax
005cfe19  89850cffffff             mov      dword ptr [ebp - 0xf4], eax
005cfe1f  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
005cfe25  33ff                     xor      edi, edi
005cfe27  8b7508                   mov      esi, dword ptr [ebp + 8]
005cfe2a  8b1d8c124000             mov      ebx, dword ptr [0x40128c]
005cfe30  b808000000               mov      eax, 8
005cfe35  3bf8                     cmp      edi, eax
005cfe37  7f20                     jg       0x5cfe59
005cfe39  8bc7                     mov      eax, edi
005cfe3b  c1e004                   shl      eax, 4
005cfe3e  8b960c010000             mov      edx, dword ptr [esi + 0x10c]
005cfe44  03d0                     add      edx, eax
005cfe46  8b8e44010000             mov      ecx, dword ptr [esi + 0x144]
005cfe4c  03c8                     add      ecx, eax
005cfe4e  ffd3                     call     ebx
005cfe50  b801000000               mov      eax, 1
005cfe55  03f8                     add      edi, eax
005cfe57  ebd7                     jmp      0x5cfe30
005cfe59  8d8ed8000000             lea      ecx, [esi + 0xd8]
005cfe5f  8b9660010000             mov      edx, dword ptr [esi + 0x160]
005cfe65  ffd3                     call     ebx
005cfe67  8d8eb8000000             lea      ecx, [esi + 0xb8]
005cfe6d  8b9660010000             mov      edx, dword ptr [esi + 0x160]
005cfe73  83c210                   add      edx, 0x10
005cfe76  ffd3                     call     ebx
005cfe78  8d4e5c                   lea      ecx, [esi + 0x5c]
005cfe7b  8b9660010000             mov      edx, dword ptr [esi + 0x160]
005cfe81  83c220                   add      edx, 0x20
005cfe84  ffd3                     call     ebx
005cfe86  8dbee8000000             lea      edi, [esi + 0xe8]
005cfe8c  8b9660010000             mov      edx, dword ptr [esi + 0x160]
005cfe92  83c230                   add      edx, 0x30
005cfe95  8bcf                     mov      ecx, edi
005cfe97  ffd3                     call     ebx
005cfe99  8d8e84000000             lea      ecx, [esi + 0x84]
005cfe9f  8b9660010000             mov      edx, dword ptr [esi + 0x160]
005cfea5  83c240                   add      edx, 0x40
005cfea8  ffd3                     call     ebx
005cfeaa  8d8e98000000             lea      ecx, [esi + 0x98]
005cfeb0  8b9660010000             mov      edx, dword ptr [esi + 0x160]
005cfeb6  83c250                   add      edx, 0x50
005cfeb9  ffd3                     call     ebx
005cfebb  6a01                     push     1
005cfebd  ff15e0104000             call     dword ptr [0x4010e0]
005cfec3  6800001840               push     0x40180000
005cfec8  6a00                     push     0
005cfeca  6800002440               push     0x40240000
005cfecf  6a00                     push     0
005cfed1  ff1548124000             call     dword ptr [0x401248]
005cfed7  dd9d34ffffff             fstp     qword ptr [ebp - 0xcc]
005cfedd  c7852cffffff05000000     mov      dword ptr [ebp - 0xd4], 5
005cfee7  b802000000               mov      eax, 2
005cfeec  898524ffffff             mov      dword ptr [ebp - 0xdc], eax
005cfef2  89851cffffff             mov      dword ptr [ebp - 0xe4], eax
005cfef8  898514ffffff             mov      dword ptr [ebp - 0xec], eax
005cfefe  89850cffffff             mov      dword ptr [ebp - 0xf4], eax
005cff04  8d852cffffff             lea      eax, [ebp - 0xd4]
005cff0a  50                       push     eax
005cff0b  57                       push     edi
005cff0c  8d4d9c                   lea      ecx, [ebp - 0x64]
005cff0f  51                       push     ecx
005cff10  8b1da0114000             mov      ebx, dword ptr [0x4011a0]
005cff16  ffd3                     call     ebx
005cff18  50                       push     eax
005cff19  6844701801               push     0x1187044
005cff1e  6824701801               push     0x1187024
005cff23  8d951cffffff             lea      edx, [ebp - 0xe4]
005cff29  52                       push     edx
005cff2a  8d458c                   lea      eax, [ebp - 0x74]
005cff2d  50                       push     eax
005cff2e  8b3dd0104000             mov      edi, dword ptr [0x4010d0]
005cff34  ffd7                     call     edi
005cff36  50                       push     eax
005cff37  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005cff3d  51                       push     ecx
005cff3e  ffd3                     call     ebx
005cff40  50                       push     eax
005cff41  8d86d8000000             lea      eax, [esi + 0xd8]
005cff47  50                       push     eax
005cff48  8d950cffffff             lea      edx, [ebp - 0xf4]
005cff4e  52                       push     edx
005cff4f  8d856cffffff             lea      eax, [ebp - 0x94]
005cff55  50                       push     eax
005cff56  ffd7                     call     edi
005cff58  50                       push     eax
005cff59  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
005cff5f  51                       push     ecx
005cff60  ffd3                     call     ebx
005cff62  50                       push     eax
005cff63  8d954cffffff             lea      edx, [ebp - 0xb4]
005cff69  52                       push     edx
005cff6a  ff15c0114000             call     dword ptr [0x4011c0]
005cff70  8bd0                     mov      edx, eax
005cff72  8d4e48                   lea      ecx, [esi + 0x48]
005cff75  8b3d18104000             mov      edi, dword ptr [0x401018]
005cff7b  ffd7                     call     edi
005cff7d  c78534fffffff0324500     mov      dword ptr [ebp - 0xcc], 0x4532f0
005cff87  c7852cffffff08000000     mov      dword ptr [ebp - 0xd4], 8
005cff91  8d952cffffff             lea      edx, [ebp - 0xd4]
005cff97  8d4d9c                   lea      ecx, [ebp - 0x64]
005cff9a  ff1578124000             call     dword ptr [0x401278]
005cffa0  6a01                     push     1
005cffa2  6a01                     push     1
005cffa4  8d459c                   lea      eax, [ebp - 0x64]
005cffa7  50                       push     eax
005cffa8  8d4648                   lea      eax, [esi + 0x48]
005cffab  50                       push     eax
005cffac  8d4d8c                   lea      ecx, [ebp - 0x74]
005cffaf  51                       push     ecx
005cffb0  ff1590104000             call     dword ptr [0x401090]
005cffb6  8d558c                   lea      edx, [ebp - 0x74]
005cffb9  8d4e48                   lea      ecx, [esi + 0x48]
005cffbc  ffd7                     call     edi
005cffbe  8d558c                   lea      edx, [ebp - 0x74]
005cffc1  52                       push     edx
005cffc2  8d459c                   lea      eax, [ebp - 0x64]
005cffc5  50                       push     eax
005cffc6  6a02                     push     2
005cffc8  ff1548104000             call     dword ptr [0x401048]
005cffce  83c40c                   add      esp, 0xc
005cffd1  c78534ffffff73a4c732     mov      dword ptr [ebp - 0xcc], 0x32c7a473
005cffdb  c78538ffffffc3d9952b     mov      dword ptr [ebp - 0xc8], 0x2b95d9c3
005cffe5  b805800000               mov      eax, 0x8005
005cffea  89852cffffff             mov      dword ptr [ebp - 0xd4], eax
005cfff0  c78524ffffffa1513da3     mov      dword ptr [ebp - 0xdc], 0xa33d51a1
005cfffa  c78528fffffffe44b254     mov      dword ptr [ebp - 0xd8], 0x54b244fe
005d0004  89851cffffff             mov      dword ptr [ebp - 0xe4], eax
005d000a  8d4648                   lea      eax, [esi + 0x48]
005d000d  50                       push     eax
005d000e  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
005d0014  51                       push     ecx
005d0015  8d559c                   lea      edx, [ebp - 0x64]
005d0018  52                       push     edx
005d0019  ff153c124000             call     dword ptr [0x40123c]
005d001f  50                       push     eax
005d0020  8d4648                   lea      eax, [esi + 0x48]
005d0023  50                       push     eax
005d0024  8d851cffffff             lea      eax, [ebp - 0xe4]
005d002a  50                       push     eax
005d002b  8d4d8c                   lea      ecx, [ebp - 0x74]
005d002e  51                       push     ecx
005d002f  ff151c114000             call     dword ptr [0x40111c]
005d0035  50                       push     eax
005d0036  8d957cffffff             lea      edx, [ebp - 0x84]
005d003c  52                       push     edx
005d003d  ff156c114000             call     dword ptr [0x40116c]
005d0043  50                       push     eax
005d0044  ff1508114000             call     dword ptr [0x401108]
005d004a  6685c0                   test     ax, ax
005d004d  740b                     je       0x5d005a
005d004f  68bd7f0000               push     0x7fbd
005d0054  ff1588104000             call     dword ptr [0x401088]
005d005a  dd0560771801             fld      qword ptr [0x1187760]
005d0060  dcc0                     fadd     st(0), st(0)
005d0062  dd9d34ffffff             fstp     qword ptr [ebp - 0xcc]
005d0068  c7852cffffff05000000     mov      dword ptr [ebp - 0xd4], 5
005d0072  8d852cffffff             lea      eax, [ebp - 0xd4]
005d0078  50                       push     eax
005d0079  8d465c                   lea      eax, [esi + 0x5c]
005d007c  50                       push     eax
005d007d  8d4d9c                   lea      ecx, [ebp - 0x64]
005d0080  51                       push     ecx
005d0081  ffd3                     call     ebx
005d0083  8bd0                     mov      edx, eax
005d0085  b9dc7a1801               mov      ecx, 0x1187adc
005d008a  ffd7                     call     edi
005d008c  68dc7a1801               push     0x1187adc
005d0091  6824701801               push     0x1187024
005d0096  8d559c                   lea      edx, [ebp - 0x64]
005d0099  52                       push     edx
005d009a  ff15c0114000             call     dword ptr [0x4011c0]
005d00a0  8bd0                     mov      edx, eax
005d00a2  b9a8741801               mov      ecx, 0x11874a8
005d00a7  ffd7                     call     edi
005d00a9  b802000000               mov      eax, 2
005d00ae  8945a4                   mov      dword ptr [ebp - 0x5c], eax
005d00b1  89459c                   mov      dword ptr [ebp - 0x64], eax
005d00b4  8d459c                   lea      eax, [ebp - 0x64]
005d00b7  50                       push     eax
005d00b8  8d86d8000000             lea      eax, [esi + 0xd8]
005d00be  50                       push     eax
005d00bf  e8fc77b000               call     0x10d78c0
005d00c4  8d4d9c                   lea      ecx, [ebp - 0x64]
005d00c7  ff1524104000             call     dword ptr [0x401024]
005d00cd  b802000000               mov      eax, 2
005d00d2  898534ffffff             mov      dword ptr [ebp - 0xcc], eax
005d00d8  89852cffffff             mov      dword ptr [ebp - 0xd4], eax
005d00de  68c07b1801               push     0x1187bc0
005d00e3  8d86d8000000             lea      eax, [esi + 0xd8]
005d00e9  50                       push     eax
005d00ea  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
005d00f0  51                       push     ecx
005d00f1  8d559c                   lea      edx, [ebp - 0x64]
005d00f4  52                       push     edx
005d00f5  ff15d0104000             call     dword ptr [0x4010d0]
005d00fb  50                       push     eax
005d00fc  8d458c                   lea      eax, [ebp - 0x74]
005d00ff  50                       push     eax
005d0100  ffd3                     call     ebx
005d0102  50                       push     eax
005d0103  68dc7a1801               push     0x1187adc
005d0108  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d010e  51                       push     ecx
005d010f  ff15c0114000             call     dword ptr [0x4011c0]
005d0115  8bd0                     mov      edx, eax
005d0117  8d4dcc                   lea      ecx, [ebp - 0x34]
005d011a  ffd7                     call     edi
005d011c  c78514ffffff01000000     mov      dword ptr [ebp - 0xec], 1
005d0126  b802000000               mov      eax, 2
005d012b  89850cffffff             mov      dword ptr [ebp - 0xf4], eax
005d0131  898534ffffff             mov      dword ptr [ebp - 0xcc], eax
005d0137  89852cffffff             mov      dword ptr [ebp - 0xd4], eax
005d013d  68000008c0               push     0xc0080000
005d0142  6a00                     push     0
005d0144  6800002440               push     0x40240000
005d0149  6a00                     push     0
005d014b  ff1548124000             call     dword ptr [0x401248]
005d0151  dd9d24ffffff             fstp     qword ptr [ebp - 0xdc]
005d0157  c7851cffffff05000000     mov      dword ptr [ebp - 0xe4], 5
005d0161  8d950cffffff             lea      edx, [ebp - 0xf4]
005d0167  52                       push     edx
005d0168  68dc7a1801               push     0x1187adc
005d016d  8d852cffffff             lea      eax, [ebp - 0xd4]
005d0173  50                       push     eax
005d0174  8d4d9c                   lea      ecx, [ebp - 0x64]
005d0177  51                       push     ecx
005d0178  ff15d0104000             call     dword ptr [0x4010d0]
005d017e  50                       push     eax
005d017f  8d4648                   lea      eax, [esi + 0x48]
005d0182  50                       push     eax
005d0183  8d558c                   lea      edx, [ebp - 0x74]
005d0186  52                       push     edx
005d0187  ffd3                     call     ebx
005d0189  50                       push     eax
005d018a  8d851cffffff             lea      eax, [ebp - 0xe4]
005d0190  50                       push     eax
005d0191  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d0197  51                       push     ecx
005d0198  ffd3                     call     ebx
005d019a  50                       push     eax
005d019b  8d956cffffff             lea      edx, [ebp - 0x94]
005d01a1  52                       push     edx
005d01a2  ff15c0114000             call     dword ptr [0x4011c0]
005d01a8  8bd0                     mov      edx, eax
005d01aa  8d4dbc                   lea      ecx, [ebp - 0x44]
005d01ad  ffd7                     call     edi
005d01af  8d45bc                   lea      eax, [ebp - 0x44]
005d01b2  50                       push     eax
005d01b3  8d4dcc                   lea      ecx, [ebp - 0x34]
005d01b6  51                       push     ecx
005d01b7  8d559c                   lea      edx, [ebp - 0x64]
005d01ba  52                       push     edx
005d01bb  ff1504104000             call     dword ptr [0x401004]
005d01c1  8bd0                     mov      edx, eax
005d01c3  8d4e70                   lea      ecx, [esi + 0x70]
005d01c6  ffd7                     call     edi
005d01c8  6a02                     push     2
005d01ca  8d4670                   lea      eax, [esi + 0x70]
005d01cd  50                       push     eax
005d01ce  8d459c                   lea      eax, [ebp - 0x64]
005d01d1  50                       push     eax
005d01d2  ff15c8114000             call     dword ptr [0x4011c8]
005d01d8  c78534ffffff7b14ae47     mov      dword ptr [ebp - 0xcc], 0x47ae147b
005d01e2  c78538ffffffe17a843f     mov      dword ptr [ebp - 0xc8], 0x3f847ae1
005d01ec  c7852cffffff05800000     mov      dword ptr [ebp - 0xd4], 0x8005
005d01f6  6a02                     push     2
005d01f8  8d4670                   lea      eax, [esi + 0x70]
005d01fb  50                       push     eax
005d01fc  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d0202  51                       push     ecx
005d0203  ff15c8114000             call     dword ptr [0x4011c8]
005d0209  c78524ffffff713d0ad7     mov      dword ptr [ebp - 0xdc], 0xd70a3d71
005d0213  c78528ffffffff69f840     mov      dword ptr [ebp - 0xd8], 0x40f869ff
005d021d  c7851cffffff05800000     mov      dword ptr [ebp - 0xe4], 0x8005
005d0227  8d559c                   lea      edx, [ebp - 0x64]
005d022a  52                       push     edx
005d022b  8d852cffffff             lea      eax, [ebp - 0xd4]
005d0231  50                       push     eax
005d0232  8d4d8c                   lea      ecx, [ebp - 0x74]
005d0235  51                       push     ecx
005d0236  ff153c124000             call     dword ptr [0x40123c]
005d023c  50                       push     eax
005d023d  8d957cffffff             lea      edx, [ebp - 0x84]
005d0243  52                       push     edx
005d0244  8d851cffffff             lea      eax, [ebp - 0xe4]
005d024a  50                       push     eax
005d024b  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d0251  51                       push     ecx
005d0252  ff151c114000             call     dword ptr [0x40111c]
005d0258  50                       push     eax
005d0259  8d955cffffff             lea      edx, [ebp - 0xa4]
005d025f  52                       push     edx
005d0260  ff156c114000             call     dword ptr [0x40116c]
005d0266  50                       push     eax
005d0267  ff1508114000             call     dword ptr [0x401108]
005d026d  668985f8feffff           mov      word ptr [ebp - 0x108], ax
005d0274  8d857cffffff             lea      eax, [ebp - 0x84]
005d027a  50                       push     eax
005d027b  8d4d9c                   lea      ecx, [ebp - 0x64]
005d027e  51                       push     ecx
005d027f  6a02                     push     2
005d0281  ff1548104000             call     dword ptr [0x401048]
005d0287  83c40c                   add      esp, 0xc
005d028a  6683bdf8feffff00         cmp      word ptr [ebp - 0x108], 0
005d0292  740b                     je       0x5d029f
005d0294  68bd7f0000               push     0x7fbd
005d0299  ff1588104000             call     dword ptr [0x401088]
005d029f  dd0560771801             fld      qword ptr [0x1187760]
005d02a5  dcc0                     fadd     st(0), st(0)
005d02a7  dd9d34ffffff             fstp     qword ptr [ebp - 0xcc]
005d02ad  c7852cffffff05000000     mov      dword ptr [ebp - 0xd4], 5
005d02b7  8d86b8000000             lea      eax, [esi + 0xb8]
005d02bd  50                       push     eax
005d02be  8d952cffffff             lea      edx, [ebp - 0xd4]
005d02c4  52                       push     edx
005d02c5  8d465c                   lea      eax, [esi + 0x5c]
005d02c8  50                       push     eax
005d02c9  8d459c                   lea      eax, [ebp - 0x64]
005d02cc  50                       push     eax
005d02cd  ffd3                     call     ebx
005d02cf  50                       push     eax
005d02d0  8d4648                   lea      eax, [esi + 0x48]
005d02d3  50                       push     eax
005d02d4  8d4d8c                   lea      ecx, [ebp - 0x74]
005d02d7  51                       push     ecx
005d02d8  ffd3                     call     ebx
005d02da  50                       push     eax
005d02db  8d8684000000             lea      eax, [esi + 0x84]
005d02e1  50                       push     eax
005d02e2  8d957cffffff             lea      edx, [ebp - 0x84]
005d02e8  52                       push     edx
005d02e9  ffd3                     call     ebx
005d02eb  50                       push     eax
005d02ec  8d856cffffff             lea      eax, [ebp - 0x94]
005d02f2  50                       push     eax
005d02f3  ff15c0114000             call     dword ptr [0x4011c0]
005d02f9  50                       push     eax
005d02fa  ff154c124000             call     dword ptr [0x40124c]
005d0300  d9fa                     fsqrt    
005d0302  dd9d24ffffff             fstp     qword ptr [ebp - 0xdc]
005d0308  c7851cffffff05000000     mov      dword ptr [ebp - 0xe4], 5
005d0312  8d4e34                   lea      ecx, [esi + 0x34]
005d0315  8d951cffffff             lea      edx, [ebp - 0xe4]
005d031b  ffd7                     call     edi
005d031d  6a02                     push     2
005d031f  8d4634                   lea      eax, [esi + 0x34]
005d0322  50                       push     eax
005d0323  8d4d9c                   lea      ecx, [ebp - 0x64]
005d0326  51                       push     ecx
005d0327  ff15c8114000             call     dword ptr [0x4011c8]
005d032d  c78534ffffff7b14ae47     mov      dword ptr [ebp - 0xcc], 0x47ae147b
005d0337  c78538ffffffe17a843f     mov      dword ptr [ebp - 0xc8], 0x3f847ae1
005d0341  c7852cffffff05800000     mov      dword ptr [ebp - 0xd4], 0x8005
005d034b  6a02                     push     2
005d034d  8d4634                   lea      eax, [esi + 0x34]
005d0350  50                       push     eax
005d0351  8d957cffffff             lea      edx, [ebp - 0x84]
005d0357  52                       push     edx
005d0358  ff15c8114000             call     dword ptr [0x4011c8]
005d035e  c78524ffffff713d0ad7     mov      dword ptr [ebp - 0xdc], 0xd70a3d71
005d0368  c78528ffffffff69f840     mov      dword ptr [ebp - 0xd8], 0x40f869ff
005d0372  c7851cffffff05800000     mov      dword ptr [ebp - 0xe4], 0x8005
005d037c  8d459c                   lea      eax, [ebp - 0x64]
005d037f  50                       push     eax
005d0380  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
005d0386  51                       push     ecx
005d0387  8d558c                   lea      edx, [ebp - 0x74]
005d038a  52                       push     edx
005d038b  ff153c124000             call     dword ptr [0x40123c]
005d0391  50                       push     eax
005d0392  8d857cffffff             lea      eax, [ebp - 0x84]
005d0398  50                       push     eax
005d0399  8d8d1cffffff             lea      ecx, [ebp - 0xe4]
005d039f  51                       push     ecx
005d03a0  8d956cffffff             lea      edx, [ebp - 0x94]
005d03a6  52                       push     edx
005d03a7  ff151c114000             call     dword ptr [0x40111c]
005d03ad  50                       push     eax
005d03ae  8d855cffffff             lea      eax, [ebp - 0xa4]
005d03b4  50                       push     eax
005d03b5  ff156c114000             call     dword ptr [0x40116c]
005d03bb  50                       push     eax
005d03bc  ff1508114000             call     dword ptr [0x401108]
005d03c2  668985f8feffff           mov      word ptr [ebp - 0x108], ax
005d03c9  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d03cf  51                       push     ecx
005d03d0  8d559c                   lea      edx, [ebp - 0x64]
005d03d3  52                       push     edx
005d03d4  6a02                     push     2
005d03d6  ff1548104000             call     dword ptr [0x401048]
005d03dc  83c40c                   add      esp, 0xc
005d03df  6683bdf8feffff00         cmp      word ptr [ebp - 0x108], 0
005d03e7  740b                     je       0x5d03f4
005d03e9  68bd7f0000               push     0x7fbd
005d03ee  ff1588104000             call     dword ptr [0x401088]
005d03f4  c78524ffffff01000000     mov      dword ptr [ebp - 0xdc], 1
005d03fe  c7851cffffff02000000     mov      dword ptr [ebp - 0xe4], 2
005d0408  dd0560771801             fld      qword ptr [0x1187760]
005d040e  dcc0                     fadd     st(0), st(0)
005d0410  dd9d34ffffff             fstp     qword ptr [ebp - 0xcc]
005d0416  c7852cffffff05000000     mov      dword ptr [ebp - 0xd4], 5
005d0420  8d851cffffff             lea      eax, [ebp - 0xe4]
005d0426  50                       push     eax
005d0427  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
005d042d  51                       push     ecx
005d042e  8d465c                   lea      eax, [esi + 0x5c]
005d0431  50                       push     eax
005d0432  8d559c                   lea      edx, [ebp - 0x64]
005d0435  52                       push     edx
005d0436  ffd3                     call     ebx
005d0438  50                       push     eax
005d0439  8d4648                   lea      eax, [esi + 0x48]
005d043c  50                       push     eax
005d043d  8d458c                   lea      eax, [ebp - 0x74]
005d0440  50                       push     eax
005d0441  ffd3                     call     ebx
005d0443  50                       push     eax
005d0444  8d8698000000             lea      eax, [esi + 0x98]
005d044a  50                       push     eax
005d044b  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d0451  51                       push     ecx
005d0452  ffd3                     call     ebx
005d0454  50                       push     eax
005d0455  8d956cffffff             lea      edx, [ebp - 0x94]
005d045b  52                       push     edx
005d045c  ff15c0114000             call     dword ptr [0x4011c0]
005d0462  8bd0                     mov      edx, eax
005d0464  8d8ec8000000             lea      ecx, [esi + 0xc8]
005d046a  ffd7                     call     edi
005d046c  6a02                     push     2
005d046e  8d86c8000000             lea      eax, [esi + 0xc8]
005d0474  50                       push     eax
005d0475  8d459c                   lea      eax, [ebp - 0x64]
005d0478  50                       push     eax
005d0479  ff15c8114000             call     dword ptr [0x4011c8]
005d047f  c78534ffffff7b14ae47     mov      dword ptr [ebp - 0xcc], 0x47ae147b
005d0489  c78538ffffffe17a843f     mov      dword ptr [ebp - 0xc8], 0x3f847ae1
005d0493  c7852cffffff05800000     mov      dword ptr [ebp - 0xd4], 0x8005
005d049d  6a02                     push     2
005d049f  8d86c8000000             lea      eax, [esi + 0xc8]
005d04a5  50                       push     eax
005d04a6  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d04ac  51                       push     ecx
005d04ad  ff15c8114000             call     dword ptr [0x4011c8]
005d04b3  c78524ffffff713d0ad7     mov      dword ptr [ebp - 0xdc], 0xd70a3d71
005d04bd  c78528ffffffff69f840     mov      dword ptr [ebp - 0xd8], 0x40f869ff
005d04c7  c7851cffffff05800000     mov      dword ptr [ebp - 0xe4], 0x8005
005d04d1  8d559c                   lea      edx, [ebp - 0x64]
005d04d4  52                       push     edx
005d04d5  8d852cffffff             lea      eax, [ebp - 0xd4]
005d04db  50                       push     eax
005d04dc  8d4d8c                   lea      ecx, [ebp - 0x74]
005d04df  51                       push     ecx
005d04e0  ff153c124000             call     dword ptr [0x40123c]
005d04e6  50                       push     eax
005d04e7  8d957cffffff             lea      edx, [ebp - 0x84]
005d04ed  52                       push     edx
005d04ee  8d851cffffff             lea      eax, [ebp - 0xe4]
005d04f4  50                       push     eax
005d04f5  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d04fb  51                       push     ecx
005d04fc  ff151c114000             call     dword ptr [0x40111c]
005d0502  50                       push     eax
005d0503  8d955cffffff             lea      edx, [ebp - 0xa4]
005d0509  52                       push     edx
005d050a  ff156c114000             call     dword ptr [0x40116c]
005d0510  50                       push     eax
005d0511  ff1508114000             call     dword ptr [0x401108]
005d0517  668985f8feffff           mov      word ptr [ebp - 0x108], ax
005d051e  8d857cffffff             lea      eax, [ebp - 0x84]
005d0524  50                       push     eax
005d0525  8d4d9c                   lea      ecx, [ebp - 0x64]
005d0528  51                       push     ecx
005d0529  6a02                     push     2
005d052b  ff1548104000             call     dword ptr [0x401048]
005d0531  83c40c                   add      esp, 0xc
005d0534  6683bdf8feffff00         cmp      word ptr [ebp - 0x108], 0
005d053c  740b                     je       0x5d0549
005d053e  68bd7f0000               push     0x7fbd
005d0543  ff1588104000             call     dword ptr [0x401088]
005d0549  6a02                     push     2
005d054b  8d86d8000000             lea      eax, [esi + 0xd8]
005d0551  50                       push     eax
005d0552  8d559c                   lea      edx, [ebp - 0x64]
005d0555  52                       push     edx
005d0556  ff15c8114000             call     dword ptr [0x4011c8]
005d055c  8d559c                   lea      edx, [ebp - 0x64]
005d055f  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d0565  ffd7                     call     edi
005d0567  8d4d9c                   lea      ecx, [ebp - 0x64]
005d056a  ff1524104000             call     dword ptr [0x401024]
005d0570  6a02                     push     2
005d0572  8d86b8000000             lea      eax, [esi + 0xb8]
005d0578  50                       push     eax
005d0579  8d459c                   lea      eax, [ebp - 0x64]
005d057c  50                       push     eax
005d057d  ff15c8114000             call     dword ptr [0x4011c8]
005d0583  8d559c                   lea      edx, [ebp - 0x64]
005d0586  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d058c  83c110                   add      ecx, 0x10
005d058f  ffd7                     call     edi
005d0591  8d4d9c                   lea      ecx, [ebp - 0x64]
005d0594  ff1524104000             call     dword ptr [0x401024]
005d059a  6a02                     push     2
005d059c  8d4634                   lea      eax, [esi + 0x34]
005d059f  50                       push     eax
005d05a0  8d4d9c                   lea      ecx, [ebp - 0x64]
005d05a3  51                       push     ecx
005d05a4  ff15c8114000             call     dword ptr [0x4011c8]
005d05aa  8d559c                   lea      edx, [ebp - 0x64]
005d05ad  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d05b3  83c120                   add      ecx, 0x20
005d05b6  ffd7                     call     edi
005d05b8  8d4d9c                   lea      ecx, [ebp - 0x64]
005d05bb  ff1524104000             call     dword ptr [0x401024]
005d05c1  c78534fffffff0324500     mov      dword ptr [ebp - 0xcc], 0x4532f0
005d05cb  c7852cffffff08000000     mov      dword ptr [ebp - 0xd4], 8
005d05d5  8d952cffffff             lea      edx, [ebp - 0xd4]
005d05db  8d4d9c                   lea      ecx, [ebp - 0x64]
005d05de  ff1578124000             call     dword ptr [0x401278]
005d05e4  6a01                     push     1
005d05e6  6a01                     push     1
005d05e8  8d559c                   lea      edx, [ebp - 0x64]
005d05eb  52                       push     edx
005d05ec  8d4648                   lea      eax, [esi + 0x48]
005d05ef  50                       push     eax
005d05f0  8d458c                   lea      eax, [ebp - 0x74]
005d05f3  50                       push     eax
005d05f4  ff1590104000             call     dword ptr [0x401090]
005d05fa  8d558c                   lea      edx, [ebp - 0x74]
005d05fd  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d0603  83c130                   add      ecx, 0x30
005d0606  ffd7                     call     edi
005d0608  8d4d8c                   lea      ecx, [ebp - 0x74]
005d060b  51                       push     ecx
005d060c  8d559c                   lea      edx, [ebp - 0x64]
005d060f  52                       push     edx
005d0610  6a02                     push     2
005d0612  ff1548104000             call     dword ptr [0x401048]
005d0618  83c40c                   add      esp, 0xc
005d061b  6a02                     push     2
005d061d  8d86c8000000             lea      eax, [esi + 0xc8]
005d0623  50                       push     eax
005d0624  8d459c                   lea      eax, [ebp - 0x64]
005d0627  50                       push     eax
005d0628  ff15c8114000             call     dword ptr [0x4011c8]
005d062e  8d559c                   lea      edx, [ebp - 0x64]
005d0631  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d0637  83c140                   add      ecx, 0x40
005d063a  ffd7                     call     edi
005d063c  8d4d9c                   lea      ecx, [ebp - 0x64]
005d063f  ff1524104000             call     dword ptr [0x401024]
005d0645  6a02                     push     2
005d0647  8d4670                   lea      eax, [esi + 0x70]
005d064a  50                       push     eax
005d064b  8d4d9c                   lea      ecx, [ebp - 0x64]
005d064e  51                       push     ecx
005d064f  ff15c8114000             call     dword ptr [0x4011c8]
005d0655  8d559c                   lea      edx, [ebp - 0x64]
005d0658  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d065e  83c150                   add      ecx, 0x50
005d0661  ffd7                     call     edi
005d0663  8d4d9c                   lea      ecx, [ebp - 0x64]
005d0666  ff1524104000             call     dword ptr [0x401024]
005d066c  8b8660010000             mov      eax, dword ptr [esi + 0x160]
005d0672  8d4840                   lea      ecx, [eax + 0x40]
005d0675  898db4feffff             mov      dword ptr [ebp - 0x14c], ecx
005d067b  83c050                   add      eax, 0x50
005d067e  8985b0feffff             mov      dword ptr [ebp - 0x150], eax
005d0684  51                       push     ecx
005d0685  50                       push     eax
005d0686  8d559c                   lea      edx, [ebp - 0x64]
005d0689  52                       push     edx
005d068a  ffd3                     call     ebx
005d068c  50                       push     eax
005d068d  8b85b4feffff             mov      eax, dword ptr [ebp - 0x14c]
005d0693  50                       push     eax
005d0694  8b8db0feffff             mov      ecx, dword ptr [ebp - 0x150]
005d069a  51                       push     ecx
005d069b  8d558c                   lea      edx, [ebp - 0x74]
005d069e  52                       push     edx
005d069f  ff1570124000             call     dword ptr [0x401270]
005d06a5  50                       push     eax
005d06a6  8d857cffffff             lea      eax, [ebp - 0x84]
005d06ac  50                       push     eax
005d06ad  ff15c0114000             call     dword ptr [0x4011c0]
005d06b3  8bd0                     mov      edx, eax
005d06b5  8b8660010000             mov      eax, dword ptr [esi + 0x160]
005d06bb  8d4860                   lea      ecx, [eax + 0x60]
005d06be  ffd7                     call     edi
005d06c0  8d4d8c                   lea      ecx, [ebp - 0x74]
005d06c3  ff1524104000             call     dword ptr [0x401024]
005d06c9  8b0e                     mov      ecx, dword ptr [esi]
005d06cb  56                       push     esi
005d06cc  ff912c030000             call     dword ptr [ecx + 0x32c]
005d06d2  50                       push     eax
005d06d3  8d55b4                   lea      edx, [ebp - 0x4c]
005d06d6  52                       push     edx
005d06d7  ff15e4104000             call     dword ptr [0x4010e4]
005d06dd  8bd8                     mov      ebx, eax
005d06df  8b03                     mov      eax, dword ptr [ebx]
005d06e1  8d4db0                   lea      ecx, [ebp - 0x50]
005d06e4  51                       push     ecx
005d06e5  6a06                     push     6
005d06e7  53                       push     ebx
005d06e8  ff5040                   call     dword ptr [eax + 0x40]
005d06eb  dbe2                     fnclex   
005d06ed  85c0                     test     eax, eax
005d06ef  7d0f                     jge      0x5d0700
005d06f1  6a40                     push     0x40
005d06f3  6868214500               push     0x452168
005d06f8  53                       push     ebx
005d06f9  50                       push     eax
005d06fa  ff15a0104000             call     dword ptr [0x4010a0]
005d0700  8b5db0                   mov      ebx, dword ptr [ebp - 0x50]
005d0703  899df0feffff             mov      dword ptr [ebp - 0x110], ebx
005d0709  c78534ffffff4c244500     mov      dword ptr [ebp - 0xcc], 0x45244c
005d0713  c7852cffffff08000000     mov      dword ptr [ebp - 0xd4], 8
005d071d  8d952cffffff             lea      edx, [ebp - 0xd4]
005d0723  8d4d9c                   lea      ecx, [ebp - 0x64]
005d0726  ff1578124000             call     dword ptr [0x401278]
005d072c  8b8660010000             mov      eax, dword ptr [esi + 0x160]
005d0732  6a01                     push     1
005d0734  6a01                     push     1
005d0736  8d559c                   lea      edx, [ebp - 0x64]
005d0739  52                       push     edx
005d073a  83c060                   add      eax, 0x60
005d073d  50                       push     eax
005d073e  8d458c                   lea      eax, [ebp - 0x74]
005d0741  50                       push     eax
005d0742  ff1590104000             call     dword ptr [0x401090]
005d0748  8b1b                     mov      ebx, dword ptr [ebx]
005d074a  8d4d8c                   lea      ecx, [ebp - 0x74]
005d074d  51                       push     ecx
005d074e  8d55b8                   lea      edx, [ebp - 0x48]
005d0751  52                       push     edx
005d0752  ff15e8114000             call     dword ptr [0x4011e8]
005d0758  50                       push     eax
005d0759  8bc3                     mov      eax, ebx
005d075b  8b9df0feffff             mov      ebx, dword ptr [ebp - 0x110]
005d0761  53                       push     ebx
005d0762  ff5054                   call     dword ptr [eax + 0x54]
005d0765  dbe2                     fnclex   
005d0767  85c0                     test     eax, eax
005d0769  7d0f                     jge      0x5d077a
005d076b  6a54                     push     0x54
005d076d  68f0074500               push     0x4507f0
005d0772  53                       push     ebx
005d0773  50                       push     eax
005d0774  ff15a0104000             call     dword ptr [0x4010a0]
005d077a  8d4db8                   lea      ecx, [ebp - 0x48]
005d077d  ff15ec124000             call     dword ptr [0x4012ec]
005d0783  8d4db0                   lea      ecx, [ebp - 0x50]
005d0786  51                       push     ecx
005d0787  8d55b4                   lea      edx, [ebp - 0x4c]
005d078a  52                       push     edx
005d078b  bb02000000               mov      ebx, 2
005d0790  53                       push     ebx
005d0791  ff1560104000             call     dword ptr [0x401060]
005d0797  8d458c                   lea      eax, [ebp - 0x74]
005d079a  50                       push     eax
005d079b  8d4d9c                   lea      ecx, [ebp - 0x64]
005d079e  51                       push     ecx
005d079f  53                       push     ebx
005d07a0  ff1548104000             call     dword ptr [0x401048]
005d07a6  83c418                   add      esp, 0x18
005d07a9  c78514ffffff01000000     mov      dword ptr [ebp - 0xec], 1
005d07b3  899d0cffffff             mov      dword ptr [ebp - 0xf4], ebx
005d07b9  dd0560771801             fld      qword ptr [0x1187760]
005d07bf  dcc0                     fadd     st(0), st(0)
005d07c1  dd9d34ffffff             fstp     qword ptr [ebp - 0xcc]
005d07c7  c7852cffffff05000000     mov      dword ptr [ebp - 0xd4], 5
005d07d1  899d24ffffff             mov      dword ptr [ebp - 0xdc], ebx
005d07d7  899d1cffffff             mov      dword ptr [ebp - 0xe4], ebx
005d07dd  6800000840               push     0x40080000
005d07e2  6a00                     push     0
005d07e4  6800002440               push     0x40240000
005d07e9  6a00                     push     0
005d07eb  ff1548124000             call     dword ptr [0x401248]
005d07f1  dd9d04ffffff             fstp     qword ptr [ebp - 0xfc]
005d07f7  c785fcfeffff05000000     mov      dword ptr [ebp - 0x104], 5
005d0801  8b8660010000             mov      eax, dword ptr [esi + 0x160]
005d0807  8d5070                   lea      edx, [eax + 0x70]
005d080a  8995a8feffff             mov      dword ptr [ebp - 0x158], edx
005d0810  8d8d0cffffff             lea      ecx, [ebp - 0xf4]
005d0816  51                       push     ecx
005d0817  8d952cffffff             lea      edx, [ebp - 0xd4]
005d081d  52                       push     edx
005d081e  83c020                   add      eax, 0x20
005d0821  50                       push     eax
005d0822  8d459c                   lea      eax, [ebp - 0x64]
005d0825  50                       push     eax
005d0826  8b1da0114000             mov      ebx, dword ptr [0x4011a0]
005d082c  ffd3                     call     ebx
005d082e  50                       push     eax
005d082f  8d8d1cffffff             lea      ecx, [ebp - 0xe4]
005d0835  51                       push     ecx
005d0836  8d558c                   lea      edx, [ebp - 0x74]
005d0839  52                       push     edx
005d083a  ff15d0104000             call     dword ptr [0x4010d0]
005d0840  50                       push     eax
005d0841  8b860c010000             mov      eax, dword ptr [esi + 0x10c]
005d0847  83c030                   add      eax, 0x30
005d084a  50                       push     eax
005d084b  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d0851  51                       push     ecx
005d0852  ffd3                     call     ebx
005d0854  50                       push     eax
005d0855  8d956cffffff             lea      edx, [ebp - 0x94]
005d085b  52                       push     edx
005d085c  ff15c0114000             call     dword ptr [0x4011c0]
005d0862  50                       push     eax
005d0863  8d85fcfeffff             lea      eax, [ebp - 0x104]
005d0869  50                       push     eax
005d086a  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
005d0870  51                       push     ecx
005d0871  ffd3                     call     ebx
005d0873  8bd0                     mov      edx, eax
005d0875  8b9da8feffff             mov      ebx, dword ptr [ebp - 0x158]
005d087b  8bcb                     mov      ecx, ebx
005d087d  ffd7                     call     edi
005d087f  66833d6076180100         cmp      word ptr [0x1187660], 0
005d0887  0f84ee010000             je       0x5d0a7b
005d088d  c78534ffffff01000000     mov      dword ptr [ebp - 0xcc], 1
005d0897  c7852cffffff02800000     mov      dword ptr [ebp - 0xd4], 0x8002
005d08a1  53                       push     ebx
005d08a2  8d952cffffff             lea      edx, [ebp - 0xd4]
005d08a8  52                       push     edx
005d08a9  ff1550114000             call     dword ptr [0x401150]
005d08af  6685c0                   test     ax, ax
005d08b2  8b06                     mov      eax, dword ptr [esi]
005d08b4  56                       push     esi
005d08b5  0f84ff000000             je       0x5d09ba
005d08bb  ff9010030000             call     dword ptr [eax + 0x310]
005d08c1  50                       push     eax
005d08c2  8d4db4                   lea      ecx, [ebp - 0x4c]
005d08c5  51                       push     ecx
005d08c6  ff15e4104000             call     dword ptr [0x4010e4]
005d08cc  8bf8                     mov      edi, eax
005d08ce  c78524ffffff5c6f4500     mov      dword ptr [ebp - 0xdc], 0x456f5c
005d08d8  bb08000000               mov      ebx, 8
005d08dd  899d1cffffff             mov      dword ptr [ebp - 0xe4], ebx
005d08e3  c78534ffffffbc224500     mov      dword ptr [ebp - 0xcc], 0x4522bc
005d08ed  899d2cffffff             mov      dword ptr [ebp - 0xd4], ebx
005d08f3  8d952cffffff             lea      edx, [ebp - 0xd4]
005d08f9  8d4d9c                   lea      ecx, [ebp - 0x64]
005d08fc  ff1578124000             call     dword ptr [0x401278]
005d0902  6a01                     push     1
005d0904  6a01                     push     1
005d0906  8d559c                   lea      edx, [ebp - 0x64]
005d0909  52                       push     edx
005d090a  8b8660010000             mov      eax, dword ptr [esi + 0x160]
005d0910  83c070                   add      eax, 0x70
005d0913  50                       push     eax
005d0914  8d4d8c                   lea      ecx, [ebp - 0x74]
005d0917  51                       push     ecx
005d0918  ff1590104000             call     dword ptr [0x401090]
005d091e  c78514ffffff706f4500     mov      dword ptr [ebp - 0xec], 0x456f70
005d0928  899d0cffffff             mov      dword ptr [ebp - 0xf4], ebx
005d092e  8b1f                     mov      ebx, dword ptr [edi]
005d0930  8d951cffffff             lea      edx, [ebp - 0xe4]
005d0936  52                       push     edx
005d0937  8d458c                   lea      eax, [ebp - 0x74]
005d093a  50                       push     eax
005d093b  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d0941  51                       push     ecx
005d0942  ff15f0114000             call     dword ptr [0x4011f0]
005d0948  50                       push     eax
005d0949  8d950cffffff             lea      edx, [ebp - 0xf4]
005d094f  52                       push     edx
005d0950  8d856cffffff             lea      eax, [ebp - 0x94]
005d0956  50                       push     eax
005d0957  ff15f0114000             call     dword ptr [0x4011f0]
005d095d  50                       push     eax
005d095e  8d4db8                   lea      ecx, [ebp - 0x48]
005d0961  51                       push     ecx
005d0962  ff15e8114000             call     dword ptr [0x4011e8]
005d0968  50                       push     eax
005d0969  57                       push     edi
005d096a  ff5354                   call     dword ptr [ebx + 0x54]
005d096d  dbe2                     fnclex   
005d096f  85c0                     test     eax, eax
005d0971  7d0f                     jge      0x5d0982
005d0973  6a54                     push     0x54
005d0975  68f0074500               push     0x4507f0
005d097a  57                       push     edi
005d097b  50                       push     eax
005d097c  ff15a0104000             call     dword ptr [0x4010a0]
005d0982  8d4db8                   lea      ecx, [ebp - 0x48]
005d0985  ff15ec124000             call     dword ptr [0x4012ec]
005d098b  8d4db4                   lea      ecx, [ebp - 0x4c]
005d098e  ff15e8124000             call     dword ptr [0x4012e8]
005d0994  8d956cffffff             lea      edx, [ebp - 0x94]
005d099a  52                       push     edx
005d099b  8d857cffffff             lea      eax, [ebp - 0x84]
005d09a1  50                       push     eax
005d09a2  8d4d8c                   lea      ecx, [ebp - 0x74]
005d09a5  51                       push     ecx
005d09a6  8d559c                   lea      edx, [ebp - 0x64]
005d09a9  52                       push     edx
005d09aa  6a04                     push     4
005d09ac  ff1548104000             call     dword ptr [0x401048]
005d09b2  83c414                   add      esp, 0x14
005d09b5  e923020000               jmp      0x5d0bdd
005d09ba  ff9010030000             call     dword ptr [eax + 0x310]
005d09c0  50                       push     eax
005d09c1  8d4db4                   lea      ecx, [ebp - 0x4c]
005d09c4  51                       push     ecx
005d09c5  ff15e4104000             call     dword ptr [0x4010e4]
005d09cb  8bf8                     mov      edi, eax
005d09cd  c78524ffffff5c6f4500     mov      dword ptr [ebp - 0xdc], 0x456f5c
005d09d7  bb08000000               mov      ebx, 8
005d09dc  899d1cffffff             mov      dword ptr [ebp - 0xe4], ebx
005d09e2  c78534ffffffbc224500     mov      dword ptr [ebp - 0xcc], 0x4522bc
005d09ec  899d2cffffff             mov      dword ptr [ebp - 0xd4], ebx
005d09f2  8d952cffffff             lea      edx, [ebp - 0xd4]
005d09f8  8d4d9c                   lea      ecx, [ebp - 0x64]
005d09fb  ff1578124000             call     dword ptr [0x401278]
005d0a01  6a01                     push     1
005d0a03  6a01                     push     1
005d0a05  8d559c                   lea      edx, [ebp - 0x64]
005d0a08  52                       push     edx
005d0a09  8b8660010000             mov      eax, dword ptr [esi + 0x160]
005d0a0f  83c070                   add      eax, 0x70
005d0a12  50                       push     eax
005d0a13  8d4d8c                   lea      ecx, [ebp - 0x74]
005d0a16  51                       push     ecx
005d0a17  ff1590104000             call     dword ptr [0x401090]
005d0a1d  c78514ffffff806f4500     mov      dword ptr [ebp - 0xec], 0x456f80
005d0a27  899d0cffffff             mov      dword ptr [ebp - 0xf4], ebx
005d0a2d  8b1f                     mov      ebx, dword ptr [edi]
005d0a2f  8d951cffffff             lea      edx, [ebp - 0xe4]
005d0a35  52                       push     edx
005d0a36  8d458c                   lea      eax, [ebp - 0x74]
005d0a39  50                       push     eax
005d0a3a  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d0a40  51                       push     ecx
005d0a41  ff15f0114000             call     dword ptr [0x4011f0]
005d0a47  50                       push     eax
005d0a48  8d950cffffff             lea      edx, [ebp - 0xf4]
005d0a4e  52                       push     edx
005d0a4f  8d856cffffff             lea      eax, [ebp - 0x94]
005d0a55  50                       push     eax
005d0a56  ff15f0114000             call     dword ptr [0x4011f0]
005d0a5c  50                       push     eax
005d0a5d  8d4db8                   lea      ecx, [ebp - 0x48]
005d0a60  51                       push     ecx
005d0a61  ff15e8114000             call     dword ptr [0x4011e8]
005d0a67  50                       push     eax
005d0a68  57                       push     edi
005d0a69  ff5354                   call     dword ptr [ebx + 0x54]
005d0a6c  dbe2                     fnclex   
005d0a6e  85c0                     test     eax, eax
005d0a70  0f8d0cffffff             jge      0x5d0982
005d0a76  e9f8feffff               jmp      0x5d0973
005d0a7b  8b06                     mov      eax, dword ptr [esi]
005d0a7d  56                       push     esi
005d0a7e  ff9010030000             call     dword ptr [eax + 0x310]
005d0a84  50                       push     eax
005d0a85  8d4db4                   lea      ecx, [ebp - 0x4c]
005d0a88  51                       push     ecx
005d0a89  ff15e4104000             call     dword ptr [0x4010e4]
005d0a8f  8bd8                     mov      ebx, eax
005d0a91  c78514ffffff946f4500     mov      dword ptr [ebp - 0xec], 0x456f94
005d0a9b  b808000000               mov      eax, 8
005d0aa0  89850cffffff             mov      dword ptr [ebp - 0xf4], eax
005d0aa6  c78524ffffff4c224500     mov      dword ptr [ebp - 0xdc], 0x45224c
005d0ab0  89851cffffff             mov      dword ptr [ebp - 0xe4], eax
005d0ab6  8d951cffffff             lea      edx, [ebp - 0xe4]
005d0abc  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d0ac2  ff1578124000             call     dword ptr [0x401278]
005d0ac8  b802000000               mov      eax, 2
005d0acd  898534ffffff             mov      dword ptr [ebp - 0xcc], eax
005d0ad3  89852cffffff             mov      dword ptr [ebp - 0xd4], eax
005d0ad9  8b860c010000             mov      eax, dword ptr [esi + 0x10c]
005d0adf  83c020                   add      eax, 0x20
005d0ae2  50                       push     eax
005d0ae3  8d952cffffff             lea      edx, [ebp - 0xd4]
005d0ae9  52                       push     edx
005d0aea  8d459c                   lea      eax, [ebp - 0x64]
005d0aed  50                       push     eax
005d0aee  ff15d0104000             call     dword ptr [0x4010d0]
005d0af4  50                       push     eax
005d0af5  8b860c010000             mov      eax, dword ptr [esi + 0x10c]
005d0afb  83c010                   add      eax, 0x10
005d0afe  50                       push     eax
005d0aff  8d4d8c                   lea      ecx, [ebp - 0x74]
005d0b02  51                       push     ecx
005d0b03  ff15c0114000             call     dword ptr [0x4011c0]
005d0b09  8bd0                     mov      edx, eax
005d0b0b  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d0b11  ffd7                     call     edi
005d0b13  6a01                     push     1
005d0b15  6a01                     push     1
005d0b17  8d956cffffff             lea      edx, [ebp - 0x94]
005d0b1d  52                       push     edx
005d0b1e  8d857cffffff             lea      eax, [ebp - 0x84]
005d0b24  50                       push     eax
005d0b25  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
005d0b2b  51                       push     ecx
005d0b2c  ff1590104000             call     dword ptr [0x401090]
005d0b32  c78504ffffffc46f4500     mov      dword ptr [ebp - 0xfc], 0x456fc4
005d0b3c  c785fcfeffff08000000     mov      dword ptr [ebp - 0x104], 8
005d0b46  8b3b                     mov      edi, dword ptr [ebx]
005d0b48  8d950cffffff             lea      edx, [ebp - 0xf4]
005d0b4e  52                       push     edx
005d0b4f  8d855cffffff             lea      eax, [ebp - 0xa4]
005d0b55  50                       push     eax
005d0b56  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
005d0b5c  51                       push     ecx
005d0b5d  ff15f0114000             call     dword ptr [0x4011f0]
005d0b63  50                       push     eax
005d0b64  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d0b6a  52                       push     edx
005d0b6b  8d853cffffff             lea      eax, [ebp - 0xc4]
005d0b71  50                       push     eax
005d0b72  ff15f0114000             call     dword ptr [0x4011f0]
005d0b78  50                       push     eax
005d0b79  8d4db8                   lea      ecx, [ebp - 0x48]
005d0b7c  51                       push     ecx
005d0b7d  ff15e8114000             call     dword ptr [0x4011e8]
005d0b83  50                       push     eax
005d0b84  53                       push     ebx
005d0b85  ff5754                   call     dword ptr [edi + 0x54]
005d0b88  dbe2                     fnclex   
005d0b8a  85c0                     test     eax, eax
005d0b8c  7d0f                     jge      0x5d0b9d
005d0b8e  6a54                     push     0x54
005d0b90  68f0074500               push     0x4507f0
005d0b95  53                       push     ebx
005d0b96  50                       push     eax
005d0b97  ff15a0104000             call     dword ptr [0x4010a0]
005d0b9d  8d4db8                   lea      ecx, [ebp - 0x48]
005d0ba0  ff15ec124000             call     dword ptr [0x4012ec]
005d0ba6  8d4db4                   lea      ecx, [ebp - 0x4c]
005d0ba9  ff15e8124000             call     dword ptr [0x4012e8]
005d0baf  8d953cffffff             lea      edx, [ebp - 0xc4]
005d0bb5  52                       push     edx
005d0bb6  8d854cffffff             lea      eax, [ebp - 0xb4]
005d0bbc  50                       push     eax
005d0bbd  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
005d0bc3  51                       push     ecx
005d0bc4  8d956cffffff             lea      edx, [ebp - 0x94]
005d0bca  52                       push     edx
005d0bcb  8d857cffffff             lea      eax, [ebp - 0x84]
005d0bd1  50                       push     eax
005d0bd2  6a05                     push     5
005d0bd4  ff1548104000             call     dword ptr [0x401048]
005d0bda  83c418                   add      esp, 0x18
005d0bdd  8b0e                     mov      ecx, dword ptr [esi]
005d0bdf  56                       push     esi
005d0be0  ff913c070000             call     dword ptr [ecx + 0x73c]
005d0be6  bb01000000               mov      ebx, 1
005d0beb  33ff                     xor      edi, edi
005d0bed  b807000000               mov      eax, 7
005d0bf2  3bf8                     cmp      edi, eax
005d0bf4  0f8fa5040000             jg       0x5d109f
005d0bfa  8bc7                     mov      eax, edi
005d0bfc  c1e004                   shl      eax, 4
005d0bff  8b9660010000             mov      edx, dword ptr [esi + 0x160]
005d0c05  03d0                     add      edx, eax
005d0c07  8b8e98010000             mov      ecx, dword ptr [esi + 0x198]
005d0c0d  03c8                     add      ecx, eax
005d0c0f  ff158c124000             call     dword ptr [0x40128c]
005d0c15  03fb                     add      edi, ebx
005d0c17  ebd4                     jmp      0x5d0bed
005d0c19  8b7508                   mov      esi, dword ptr [ebp + 8]
005d0c1c  8b867c010000             mov      eax, dword ptr [esi + 0x17c]
005d0c22  66833800                 cmp      word ptr [eax], 0
005d0c26  741f                     je       0x5d0c47
005d0c28  bad86f4500               mov      edx, 0x456fd8
005d0c2d  8d4de0                   lea      ecx, [ebp - 0x20]
005d0c30  ff152c124000             call     dword ptr [0x40122c]
005d0c36  8b9698010000             mov      edx, dword ptr [esi + 0x198]
005d0c3c  8b8e60010000             mov      ecx, dword ptr [esi + 0x160]
005d0c42  e9ce000000               jmp      0x5d0d15
005d0c47  6683780200               cmp      word ptr [eax + 2], 0
005d0c4c  7425                     je       0x5d0c73
005d0c4e  ba0c704500               mov      edx, 0x45700c
005d0c53  8d4de0                   lea      ecx, [ebp - 0x20]
005d0c56  ff152c124000             call     dword ptr [0x40122c]
005d0c5c  8b9698010000             mov      edx, dword ptr [esi + 0x198]
005d0c62  83c210                   add      edx, 0x10
005d0c65  8b8e60010000             mov      ecx, dword ptr [esi + 0x160]
005d0c6b  83c110                   add      ecx, 0x10
005d0c6e  e9a2000000               jmp      0x5d0d15
005d0c73  6683780400               cmp      word ptr [eax + 4], 0
005d0c78  7422                     je       0x5d0c9c
005d0c7a  ba64704500               mov      edx, 0x457064
005d0c7f  8d4de0                   lea      ecx, [ebp - 0x20]
005d0c82  ff152c124000             call     dword ptr [0x40122c]
005d0c88  8b9698010000             mov      edx, dword ptr [esi + 0x198]
005d0c8e  83c220                   add      edx, 0x20
005d0c91  8b8e60010000             mov      ecx, dword ptr [esi + 0x160]
005d0c97  83c120                   add      ecx, 0x20
005d0c9a  eb79                     jmp      0x5d0d15
005d0c9c  6683780600               cmp      word ptr [eax + 6], 0
005d0ca1  7422                     je       0x5d0cc5
005d0ca3  ba98704500               mov      edx, 0x457098
005d0ca8  8d4de0                   lea      ecx, [ebp - 0x20]
005d0cab  ff152c124000             call     dword ptr [0x40122c]
005d0cb1  8b9698010000             mov      edx, dword ptr [esi + 0x198]
005d0cb7  83c230                   add      edx, 0x30
005d0cba  8b8e60010000             mov      ecx, dword ptr [esi + 0x160]
005d0cc0  83c130                   add      ecx, 0x30
005d0cc3  eb50                     jmp      0x5d0d15
005d0cc5  6683780800               cmp      word ptr [eax + 8], 0
005d0cca  7422                     je       0x5d0cee
005d0ccc  bad0704500               mov      edx, 0x4570d0
005d0cd1  8d4de0                   lea      ecx, [ebp - 0x20]
005d0cd4  ff152c124000             call     dword ptr [0x40122c]
005d0cda  8b9698010000             mov      edx, dword ptr [esi + 0x198]
005d0ce0  83c240                   add      edx, 0x40
005d0ce3  8b8e60010000             mov      ecx, dword ptr [esi + 0x160]
005d0ce9  83c140                   add      ecx, 0x40
005d0cec  eb27                     jmp      0x5d0d15
005d0cee  6683780a00               cmp      word ptr [eax + 0xa], 0
005d0cf3  7426                     je       0x5d0d1b
005d0cf5  ba08714500               mov      edx, 0x457108
005d0cfa  8d4de0                   lea      ecx, [ebp - 0x20]
005d0cfd  ff152c124000             call     dword ptr [0x40122c]
005d0d03  8b9698010000             mov      edx, dword ptr [esi + 0x198]
005d0d09  83c250                   add      edx, 0x50
005d0d0c  8b8e60010000             mov      ecx, dword ptr [esi + 0x160]
005d0d12  83c150                   add      ecx, 0x50
005d0d15  ff158c124000             call     dword ptr [0x40128c]
005d0d1b  8b55e0                   mov      edx, dword ptr [ebp - 0x20]
005d0d1e  52                       push     edx
005d0d1f  6840714500               push     0x457140
005d0d24  ff1584104000             call     dword ptr [0x401084]
005d0d2a  8bd0                     mov      edx, eax
005d0d2c  8d4de0                   lea      ecx, [ebp - 0x20]
005d0d2f  ff15a8124000             call     dword ptr [0x4012a8]
005d0d35  b804000280               mov      eax, 0x80020004
005d0d3a  894584                   mov      dword ptr [ebp - 0x7c], eax
005d0d3d  bb0a000000               mov      ebx, 0xa
005d0d42  899d7cffffff             mov      dword ptr [ebp - 0x84], ebx
005d0d48  894594                   mov      dword ptr [ebp - 0x6c], eax
005d0d4b  895d8c                   mov      dword ptr [ebp - 0x74], ebx
005d0d4e  c78524ffffff88714500     mov      dword ptr [ebp - 0xdc], 0x457188
005d0d58  c7851cffffff08000000     mov      dword ptr [ebp - 0xe4], 8
005d0d62  8d951cffffff             lea      edx, [ebp - 0xe4]
005d0d68  8d4d9c                   lea      ecx, [ebp - 0x64]
005d0d6b  ff1578124000             call     dword ptr [0x401278]
005d0d71  8d45e0                   lea      eax, [ebp - 0x20]
005d0d74  898534ffffff             mov      dword ptr [ebp - 0xcc], eax
005d0d7a  c7852cffffff08400000     mov      dword ptr [ebp - 0xd4], 0x4008
005d0d84  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d0d8a  51                       push     ecx
005d0d8b  8d558c                   lea      edx, [ebp - 0x74]
005d0d8e  52                       push     edx
005d0d8f  8d459c                   lea      eax, [ebp - 0x64]
005d0d92  50                       push     eax
005d0d93  6a30                     push     0x30
005d0d95  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
005d0d9b  51                       push     ecx
005d0d9c  ff15dc104000             call     dword ptr [0x4010dc]
005d0da2  8d957cffffff             lea      edx, [ebp - 0x84]
005d0da8  52                       push     edx
005d0da9  8d458c                   lea      eax, [ebp - 0x74]
005d0dac  50                       push     eax
005d0dad  8d4d9c                   lea      ecx, [ebp - 0x64]
005d0db0  51                       push     ecx
005d0db1  6a03                     push     3
005d0db3  ff1548104000             call     dword ptr [0x401048]
005d0db9  83c410                   add      esp, 0x10
005d0dbc  c78534ffffffffffffff     mov      dword ptr [ebp - 0xcc], 0xffffffff
005d0dc6  c7852cffffff0b000000     mov      dword ptr [ebp - 0xd4], 0xb
005d0dd0  8d952cffffff             lea      edx, [ebp - 0xd4]
005d0dd6  b908731801               mov      ecx, 0x1187308
005d0ddb  ff1518104000             call     dword ptr [0x401018]
005d0de1  66837e5800               cmp      word ptr [esi + 0x58], 0
005d0de6  0f84d7000000             je       0x5d0ec3
005d0dec  8b16                     mov      edx, dword ptr [esi]
005d0dee  56                       push     esi
005d0def  ff920c030000             call     dword ptr [edx + 0x30c]
005d0df5  50                       push     eax
005d0df6  8d45b0                   lea      eax, [ebp - 0x50]
005d0df9  50                       push     eax
005d0dfa  ff15e4104000             call     dword ptr [0x4010e4]
005d0e00  8bf8                     mov      edi, eax
005d0e02  8b0e                     mov      ecx, dword ptr [esi]
005d0e04  8d55b4                   lea      edx, [ebp - 0x4c]
005d0e07  52                       push     edx
005d0e08  56                       push     esi
005d0e09  ff91e8010000             call     dword ptr [ecx + 0x1e8]
005d0e0f  dbe2                     fnclex   
005d0e11  85c0                     test     eax, eax
005d0e13  7d12                     jge      0x5d0e27
005d0e15  68e8010000               push     0x1e8
005d0e1a  68e46b4500               push     0x456be4
005d0e1f  56                       push     esi
005d0e20  50                       push     eax
005d0e21  ff15a0104000             call     dword ptr [0x4010a0]
005d0e27  c78534ffffff09000000     mov      dword ptr [ebp - 0xcc], 9
005d0e31  c7852cffffff02000000     mov      dword ptr [ebp - 0xd4], 2
005d0e3b  8b1f                     mov      ebx, dword ptr [edi]
005d0e3d  8d45ac                   lea      eax, [ebp - 0x54]
005d0e40  50                       push     eax
005d0e41  6a00                     push     0
005d0e43  68c4714500               push     0x4571c4
005d0e48  8b4db4                   mov      ecx, dword ptr [ebp - 0x4c]
005d0e4b  51                       push     ecx
005d0e4c  8d559c                   lea      edx, [ebp - 0x64]
005d0e4f  52                       push     edx
005d0e50  ff1598124000             call     dword ptr [0x401298]
005d0e56  83c410                   add      esp, 0x10
005d0e59  50                       push     eax
005d0e5a  8d852cffffff             lea      eax, [ebp - 0xd4]
005d0e60  50                       push     eax
005d0e61  8d4d8c                   lea      ecx, [ebp - 0x74]
005d0e64  51                       push     ecx
005d0e65  ff1504104000             call     dword ptr [0x401004]
005d0e6b  50                       push     eax
005d0e6c  ff15f8114000             call     dword ptr [0x4011f8]
005d0e72  50                       push     eax
005d0e73  57                       push     edi
005d0e74  ff5340                   call     dword ptr [ebx + 0x40]
005d0e77  dbe2                     fnclex   
005d0e79  85c0                     test     eax, eax
005d0e7b  7d0f                     jge      0x5d0e8c
005d0e7d  6a40                     push     0x40
005d0e7f  6868214500               push     0x452168
005d0e84  57                       push     edi
005d0e85  50                       push     eax
005d0e86  ff15a0104000             call     dword ptr [0x4010a0]
005d0e8c  8b45ac                   mov      eax, dword ptr [ebp - 0x54]
005d0e8f  8bf8                     mov      edi, eax
005d0e91  8b10                     mov      edx, dword ptr [eax]
005d0e93  50                       push     eax
005d0e94  ff9224010000             call     dword ptr [edx + 0x124]
005d0e9a  dbe2                     fnclex   
005d0e9c  85c0                     test     eax, eax
005d0e9e  7d12                     jge      0x5d0eb2
005d0ea0  6824010000               push     0x124
005d0ea5  6878214500               push     0x452178
005d0eaa  57                       push     edi
005d0eab  50                       push     eax
005d0eac  ff15a0104000             call     dword ptr [0x4010a0]
005d0eb2  8d45ac                   lea      eax, [ebp - 0x54]
005d0eb5  50                       push     eax
005d0eb6  8d4db0                   lea      ecx, [ebp - 0x50]
005d0eb9  51                       push     ecx
005d0eba  8d55b4                   lea      edx, [ebp - 0x4c]
005d0ebd  52                       push     edx
005d0ebe  e9ce000000               jmp      0x5d0f91
005d0ec3  8b06                     mov      eax, dword ptr [esi]
005d0ec5  56                       push     esi
005d0ec6  ff900c030000             call     dword ptr [eax + 0x30c]
005d0ecc  50                       push     eax
005d0ecd  8d4db0                   lea      ecx, [ebp - 0x50]
005d0ed0  51                       push     ecx
005d0ed1  ff15e4104000             call     dword ptr [0x4010e4]
005d0ed7  8bf8                     mov      edi, eax
005d0ed9  8b16                     mov      edx, dword ptr [esi]
005d0edb  8d45b4                   lea      eax, [ebp - 0x4c]
005d0ede  50                       push     eax
005d0edf  56                       push     esi
005d0ee0  ff92e8010000             call     dword ptr [edx + 0x1e8]
005d0ee6  dbe2                     fnclex   
005d0ee8  85c0                     test     eax, eax
005d0eea  7d12                     jge      0x5d0efe
005d0eec  68e8010000               push     0x1e8
005d0ef1  68e46b4500               push     0x456be4
005d0ef6  56                       push     esi
005d0ef7  50                       push     eax
005d0ef8  ff15a0104000             call     dword ptr [0x4010a0]
005d0efe  899d34ffffff             mov      dword ptr [ebp - 0xcc], ebx
005d0f04  c7852cffffff02000000     mov      dword ptr [ebp - 0xd4], 2
005d0f0e  8b1f                     mov      ebx, dword ptr [edi]
005d0f10  8d4dac                   lea      ecx, [ebp - 0x54]
005d0f13  51                       push     ecx
005d0f14  6a00                     push     0
005d0f16  68c4714500               push     0x4571c4
005d0f1b  8b55b4                   mov      edx, dword ptr [ebp - 0x4c]
005d0f1e  52                       push     edx
005d0f1f  8d459c                   lea      eax, [ebp - 0x64]
005d0f22  50                       push     eax
005d0f23  ff1598124000             call     dword ptr [0x401298]
005d0f29  83c410                   add      esp, 0x10
005d0f2c  50                       push     eax
005d0f2d  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
005d0f33  51                       push     ecx
005d0f34  8d558c                   lea      edx, [ebp - 0x74]
005d0f37  52                       push     edx
005d0f38  ff1504104000             call     dword ptr [0x401004]
005d0f3e  50                       push     eax
005d0f3f  ff15f8114000             call     dword ptr [0x4011f8]
005d0f45  50                       push     eax
005d0f46  57                       push     edi
005d0f47  ff5340                   call     dword ptr [ebx + 0x40]
005d0f4a  dbe2                     fnclex   
005d0f4c  85c0                     test     eax, eax
005d0f4e  7d0f                     jge      0x5d0f5f
005d0f50  6a40                     push     0x40
005d0f52  6868214500               push     0x452168
005d0f57  57                       push     edi
005d0f58  50                       push     eax
005d0f59  ff15a0104000             call     dword ptr [0x4010a0]
005d0f5f  8b45ac                   mov      eax, dword ptr [ebp - 0x54]
005d0f62  8bf8                     mov      edi, eax
005d0f64  8b08                     mov      ecx, dword ptr [eax]
005d0f66  50                       push     eax
005d0f67  ff9124010000             call     dword ptr [ecx + 0x124]
005d0f6d  dbe2                     fnclex   
005d0f6f  85c0                     test     eax, eax
005d0f71  7d12                     jge      0x5d0f85
005d0f73  6824010000               push     0x124
005d0f78  6878214500               push     0x452178
005d0f7d  57                       push     edi
005d0f7e  50                       push     eax
005d0f7f  ff15a0104000             call     dword ptr [0x4010a0]
005d0f85  8d55ac                   lea      edx, [ebp - 0x54]
005d0f88  52                       push     edx
005d0f89  8d45b0                   lea      eax, [ebp - 0x50]
005d0f8c  50                       push     eax
005d0f8d  8d4db4                   lea      ecx, [ebp - 0x4c]
005d0f90  51                       push     ecx
005d0f91  6a03                     push     3
005d0f93  ff1560104000             call     dword ptr [0x401060]
005d0f99  83c410                   add      esp, 0x10
005d0f9c  8d4d9c                   lea      ecx, [ebp - 0x64]
005d0f9f  ff1524104000             call     dword ptr [0x401024]
005d0fa5  66c746580000             mov      word ptr [esi + 0x58], 0
005d0fab  c785d0feffff08000000     mov      dword ptr [ebp - 0x130], 8
005d0fb5  bb01000000               mov      ebx, 1
005d0fba  33ff                     xor      edi, edi
005d0fbc  3bbdd0feffff             cmp      edi, dword ptr [ebp - 0x130]
005d0fc2  7f1f                     jg       0x5d0fe3
005d0fc4  8bc7                     mov      eax, edi
005d0fc6  c1e004                   shl      eax, 4
005d0fc9  8b9644010000             mov      edx, dword ptr [esi + 0x144]
005d0fcf  03d0                     add      edx, eax
005d0fd1  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d0fd7  03c8                     add      ecx, eax
005d0fd9  ff158c124000             call     dword ptr [0x40128c]
005d0fdf  03fb                     add      edi, ebx
005d0fe1  ebd9                     jmp      0x5d0fbc
005d0fe3  bb01000000               mov      ebx, 1
005d0fe8  33ff                     xor      edi, edi
005d0fea  b807000000               mov      eax, 7
005d0fef  3bf8                     cmp      edi, eax
005d0ff1  7f1f                     jg       0x5d1012
005d0ff3  8bc7                     mov      eax, edi
005d0ff5  c1e004                   shl      eax, 4
005d0ff8  8b9698010000             mov      edx, dword ptr [esi + 0x198]
005d0ffe  03d0                     add      edx, eax
005d1000  8b8e60010000             mov      ecx, dword ptr [esi + 0x160]
005d1006  03c8                     add      ecx, eax
005d1008  ff158c124000             call     dword ptr [0x40128c]
005d100e  03fb                     add      edi, ebx
005d1010  ebd8                     jmp      0x5d0fea
005d1012  8bbe60010000             mov      edi, dword ptr [esi + 0x160]
005d1018  8d5f40                   lea      ebx, [edi + 0x40]
005d101b  8d4750                   lea      eax, [edi + 0x50]
005d101e  53                       push     ebx
005d101f  50                       push     eax
005d1020  8d559c                   lea      edx, [ebp - 0x64]
005d1023  52                       push     edx
005d1024  ff15a0114000             call     dword ptr [0x4011a0]
005d102a  50                       push     eax
005d102b  53                       push     ebx
005d102c  8d4750                   lea      eax, [edi + 0x50]
005d102f  50                       push     eax
005d1030  8d458c                   lea      eax, [ebp - 0x74]
005d1033  50                       push     eax
005d1034  ff1570124000             call     dword ptr [0x401270]
005d103a  50                       push     eax
005d103b  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d1041  51                       push     ecx
005d1042  ff15c0114000             call     dword ptr [0x4011c0]
005d1048  8bd0                     mov      edx, eax
005d104a  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d1050  8b1d18104000             mov      ebx, dword ptr [0x401018]
005d1056  ffd3                     call     ebx
005d1058  6a03                     push     3
005d105a  8d956cffffff             lea      edx, [ebp - 0x94]
005d1060  52                       push     edx
005d1061  8d855cffffff             lea      eax, [ebp - 0xa4]
005d1067  50                       push     eax
005d1068  ff15c8114000             call     dword ptr [0x4011c8]
005d106e  8d955cffffff             lea      edx, [ebp - 0xa4]
005d1074  8d4f60                   lea      ecx, [edi + 0x60]
005d1077  ffd3                     call     ebx
005d1079  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
005d107f  51                       push     ecx
005d1080  8d956cffffff             lea      edx, [ebp - 0x94]
005d1086  52                       push     edx
005d1087  8d458c                   lea      eax, [ebp - 0x74]
005d108a  50                       push     eax
005d108b  6a03                     push     3
005d108d  ff1548104000             call     dword ptr [0x401048]
005d1093  83c410                   add      esp, 0x10
005d1096  8b0e                     mov      ecx, dword ptr [esi]
005d1098  56                       push     esi
005d1099  ff9140070000             call     dword ptr [ecx + 0x740]
005d109f  ff15d4104000             call     dword ptr [0x4010d4]
005d10a5  9b                       wait     
005d10a6  681b115d00               push     0x5d111b
005d10ab  eb54                     jmp      0x5d1101
005d10ad  8d4db8                   lea      ecx, [ebp - 0x48]
005d10b0  ff15ec124000             call     dword ptr [0x4012ec]
005d10b6  8d55ac                   lea      edx, [ebp - 0x54]
005d10b9  52                       push     edx
005d10ba  8d45b0                   lea      eax, [ebp - 0x50]
005d10bd  50                       push     eax
005d10be  8d4db4                   lea      ecx, [ebp - 0x4c]
005d10c1  51                       push     ecx
005d10c2  6a03                     push     3
005d10c4  ff1560104000             call     dword ptr [0x401060]
005d10ca  8d953cffffff             lea      edx, [ebp - 0xc4]
005d10d0  52                       push     edx
005d10d1  8d854cffffff             lea      eax, [ebp - 0xb4]
005d10d7  50                       push     eax
005d10d8  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
005d10de  51                       push     ecx
005d10df  8d956cffffff             lea      edx, [ebp - 0x94]
005d10e5  52                       push     edx
005d10e6  8d857cffffff             lea      eax, [ebp - 0x84]
005d10ec  50                       push     eax
005d10ed  8d4d8c                   lea      ecx, [ebp - 0x74]
005d10f0  51                       push     ecx
005d10f1  8d559c                   lea      edx, [ebp - 0x64]
005d10f4  52                       push     edx
005d10f5  6a07                     push     7
005d10f7  ff1548104000             call     dword ptr [0x401048]
005d10fd  83c430                   add      esp, 0x30
005d1100  c3                       ret      
005d1101  8d4de0                   lea      ecx, [ebp - 0x20]
005d1104  ff15ec124000             call     dword ptr [0x4012ec]
005d110a  8d4dcc                   lea      ecx, [ebp - 0x34]
005d110d  8b3524104000             mov      esi, dword ptr [0x401024]
005d1113  ffd6                     call     esi
005d1115  8d4dbc                   lea      ecx, [ebp - 0x44]
005d1118  ffd6                     call     esi
005d111a  c3                       ret      
005d111b  33c0                     xor      eax, eax
005d111d  8b4de4                   mov      ecx, dword ptr [ebp - 0x1c]
005d1120  64890d00000000           mov      dword ptr fs:[0], ecx
005d1127  5f                       pop      edi
005d1128  5e                       pop      esi
005d1129  5b                       pop      ebx
005d112a  8be5                     mov      esp, ebp
005d112c  5d                       pop      ebp
005d112d  c20400                   ret      4

0x5d1130..0x5d2aa2 SHA256=721bbb5e6f9fef450dd2b35f808b94f0189e1279c83c45b26d04faedbf9f4c0a
005d1130  55                       push     ebp
005d1131  8bec                     mov      ebp, esp
005d1133  83ec14                   sub      esp, 0x14
005d1136  6886714100               push     0x417186
005d113b  64a100000000             mov      eax, dword ptr fs:[0]
005d1141  50                       push     eax
005d1142  64892500000000           mov      dword ptr fs:[0], esp
005d1149  81ec8c010000             sub      esp, 0x18c
005d114f  53                       push     ebx
005d1150  56                       push     esi
005d1151  57                       push     edi
005d1152  8965ec                   mov      dword ptr [ebp - 0x14], esp
005d1155  c745f028284000           mov      dword ptr [ebp - 0x10], 0x402828
005d115c  33c0                     xor      eax, eax
005d115e  8945f4                   mov      dword ptr [ebp - 0xc], eax
005d1161  8945f8                   mov      dword ptr [ebp - 8], eax
005d1164  8945e0                   mov      dword ptr [ebp - 0x20], eax
005d1167  8945cc                   mov      dword ptr [ebp - 0x34], eax
005d116a  8945bc                   mov      dword ptr [ebp - 0x44], eax
005d116d  8945ac                   mov      dword ptr [ebp - 0x54], eax
005d1170  89459c                   mov      dword ptr [ebp - 0x64], eax
005d1173  894598                   mov      dword ptr [ebp - 0x68], eax
005d1176  894594                   mov      dword ptr [ebp - 0x6c], eax
005d1179  894590                   mov      dword ptr [ebp - 0x70], eax
005d117c  89458c                   mov      dword ptr [ebp - 0x74], eax
005d117f  89857cffffff             mov      dword ptr [ebp - 0x84], eax
005d1185  89856cffffff             mov      dword ptr [ebp - 0x94], eax
005d118b  89855cffffff             mov      dword ptr [ebp - 0xa4], eax
005d1191  89854cffffff             mov      dword ptr [ebp - 0xb4], eax
005d1197  89853cffffff             mov      dword ptr [ebp - 0xc4], eax
005d119d  89852cffffff             mov      dword ptr [ebp - 0xd4], eax
005d11a3  89851cffffff             mov      dword ptr [ebp - 0xe4], eax
005d11a9  89850cffffff             mov      dword ptr [ebp - 0xf4], eax
005d11af  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
005d11b5  8985ecfeffff             mov      dword ptr [ebp - 0x114], eax
005d11bb  8985dcfeffff             mov      dword ptr [ebp - 0x124], eax
005d11c1  8985ccfeffff             mov      dword ptr [ebp - 0x134], eax
005d11c7  bb01000000               mov      ebx, 1
005d11cc  33f6                     xor      esi, esi
005d11ce  8b7d08                   mov      edi, dword ptr [ebp + 8]
005d11d1  b807000000               mov      eax, 7
005d11d6  3bf0                     cmp      esi, eax
005d11d8  7f1f                     jg       0x5d11f9
005d11da  8bc6                     mov      eax, esi
005d11dc  c1e004                   shl      eax, 4
005d11df  8b9760010000             mov      edx, dword ptr [edi + 0x160]
005d11e5  03d0                     add      edx, eax
005d11e7  8b8f98010000             mov      ecx, dword ptr [edi + 0x198]
005d11ed  03c8                     add      ecx, eax
005d11ef  ff158c124000             call     dword ptr [0x40128c]
005d11f5  03f3                     add      esi, ebx
005d11f7  ebd8                     jmp      0x5d11d1
005d11f9  68000010c0               push     0xc0100000
005d11fe  6a00                     push     0
005d1200  6800002440               push     0x40240000
005d1205  6a00                     push     0
005d1207  ff1548124000             call     dword ptr [0x401248]
005d120d  dd9d04ffffff             fstp     qword ptr [ebp - 0xfc]
005d1213  c785fcfeffff05000000     mov      dword ptr [ebp - 0x104], 5
005d121d  8db7d8000000             lea      esi, [edi + 0xd8]
005d1223  8b870c010000             mov      eax, dword ptr [edi + 0x10c]
005d1229  50                       push     eax
005d122a  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
005d1230  51                       push     ecx
005d1231  8d957cffffff             lea      edx, [ebp - 0x84]
005d1237  52                       push     edx
005d1238  8b1da0114000             mov      ebx, dword ptr [0x4011a0]
005d123e  ffd3                     call     ebx
005d1240  8bd0                     mov      edx, eax
005d1242  8bce                     mov      ecx, esi
005d1244  8b3518104000             mov      esi, dword ptr [0x401018]
005d124a  ffd6                     call     esi
005d124c  8b970c010000             mov      edx, dword ptr [edi + 0x10c]
005d1252  83c210                   add      edx, 0x10
005d1255  8d8fb8000000             lea      ecx, [edi + 0xb8]
005d125b  ff158c124000             call     dword ptr [0x40128c]
005d1261  8b970c010000             mov      edx, dword ptr [edi + 0x10c]
005d1267  83c220                   add      edx, 0x20
005d126a  8d4f34                   lea      ecx, [edi + 0x34]
005d126d  ff158c124000             call     dword ptr [0x40128c]
005d1273  8d4f48                   lea      ecx, [edi + 0x48]
005d1276  8b970c010000             mov      edx, dword ptr [edi + 0x10c]
005d127c  83c230                   add      edx, 0x30
005d127f  ff158c124000             call     dword ptr [0x40128c]
005d1285  8b970c010000             mov      edx, dword ptr [edi + 0x10c]
005d128b  83c240                   add      edx, 0x40
005d128e  8d8fc8000000             lea      ecx, [edi + 0xc8]
005d1294  ff158c124000             call     dword ptr [0x40128c]
005d129a  68000008c0               push     0xc0080000
005d129f  6a00                     push     0
005d12a1  6800002440               push     0x40240000
005d12a6  6a00                     push     0
005d12a8  ff1548124000             call     dword ptr [0x401248]
005d12ae  dd9d04ffffff             fstp     qword ptr [ebp - 0xfc]
005d12b4  c785fcfeffff05000000     mov      dword ptr [ebp - 0x104], 5
005d12be  8b870c010000             mov      eax, dword ptr [edi + 0x10c]
005d12c4  83c050                   add      eax, 0x50
005d12c7  50                       push     eax
005d12c8  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
005d12ce  51                       push     ecx
005d12cf  8d957cffffff             lea      edx, [ebp - 0x84]
005d12d5  52                       push     edx
005d12d6  ffd3                     call     ebx
005d12d8  8bd0                     mov      edx, eax
005d12da  8d4f70                   lea      ecx, [edi + 0x70]
005d12dd  ffd6                     call     esi
005d12df  6a01                     push     1
005d12e1  ff15e0104000             call     dword ptr [0x4010e0]
005d12e7  c78504ffffff00000000     mov      dword ptr [ebp - 0xfc], 0
005d12f1  c785fcfeffff02000000     mov      dword ptr [ebp - 0x104], 2
005d12fb  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d1301  8d4dcc                   lea      ecx, [ebp - 0x34]
005d1304  ffd6                     call     esi
005d1306  8d4770                   lea      eax, [edi + 0x70]
005d1309  50                       push     eax
005d130a  8d4748                   lea      eax, [edi + 0x48]
005d130d  50                       push     eax
005d130e  8d857cffffff             lea      eax, [ebp - 0x84]
005d1314  50                       push     eax
005d1315  ffd3                     call     ebx
005d1317  50                       push     eax
005d1318  ff154c124000             call     dword ptr [0x40124c]
005d131e  d9fa                     fsqrt    
005d1320  dd0560771801             fld      qword ptr [0x1187760]
005d1326  dcc0                     fadd     st(0), st(0)
005d1328  d8c9                     fmul     st(1)
005d132a  833d0070180100           cmp      dword ptr [0x1187000], 0
005d1331  7508                     jne      0x5d133b
005d1333  dc3dd0144000             fdivr    qword ptr [0x4014d0]
005d1339  eb11                     jmp      0x5d134c
005d133b  ff35d4144000             push     dword ptr [0x4014d4]
005d1341  ff35d0144000             push     dword ptr [0x4014d0]
005d1347  e8765ee4ff               call     0x4171c2
005d134c  dd9d04ffffff             fstp     qword ptr [ebp - 0xfc]
005d1352  ddd8                     fstp     st(0)
005d1354  c785fcfeffff05000000     mov      dword ptr [ebp - 0x104], 5
005d135e  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d1364  8d4dbc                   lea      ecx, [ebp - 0x44]
005d1367  ffd6                     call     esi
005d1369  b802000000               mov      eax, 2
005d136e  898504ffffff             mov      dword ptr [ebp - 0xfc], eax
005d1374  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
005d137a  8d4dcc                   lea      ecx, [ebp - 0x34]
005d137d  51                       push     ecx
005d137e  8d55bc                   lea      edx, [ebp - 0x44]
005d1381  52                       push     edx
005d1382  8d857cffffff             lea      eax, [ebp - 0x84]
005d1388  50                       push     eax
005d1389  ff1570124000             call     dword ptr [0x401270]
005d138f  50                       push     eax
005d1390  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
005d1396  51                       push     ecx
005d1397  8d956cffffff             lea      edx, [ebp - 0x94]
005d139d  52                       push     edx
005d139e  ff15c0114000             call     dword ptr [0x4011c0]
005d13a4  8bd0                     mov      edx, eax
005d13a6  8d4f5c                   lea      ecx, [edi + 0x5c]
005d13a9  ffd6                     call     esi
005d13ab  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d13b1  ff1524104000             call     dword ptr [0x401024]
005d13b7  6a02                     push     2
005d13b9  8d475c                   lea      eax, [edi + 0x5c]
005d13bc  50                       push     eax
005d13bd  8d857cffffff             lea      eax, [ebp - 0x84]
005d13c3  50                       push     eax
005d13c4  ff15c8114000             call     dword ptr [0x4011c8]
005d13ca  c78504ffffff713d0ad7     mov      dword ptr [ebp - 0xfc], 0xd70a3d71
005d13d4  c78508ffffffff69f840     mov      dword ptr [ebp - 0xf8], 0x40f869ff
005d13de  c785fcfeffff05800000     mov      dword ptr [ebp - 0x104], 0x8005
005d13e8  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d13ee  51                       push     ecx
005d13ef  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d13f5  52                       push     edx
005d13f6  ff1500104000             call     dword ptr [0x401000]
005d13fc  668985c0feffff           mov      word ptr [ebp - 0x140], ax
005d1403  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d1409  ff1524104000             call     dword ptr [0x401024]
005d140f  6683bdc0feffff00         cmp      word ptr [ebp - 0x140], 0
005d1417  740b                     je       0x5d1424
005d1419  68bd7f0000               push     0x7fbd
005d141e  ff1588104000             call     dword ptr [0x401088]
005d1424  dd0560771801             fld      qword ptr [0x1187760]
005d142a  dcc0                     fadd     st(0), st(0)
005d142c  dd9d04ffffff             fstp     qword ptr [ebp - 0xfc]
005d1432  c785fcfeffff05000000     mov      dword ptr [ebp - 0x104], 5
005d143c  8d85fcfeffff             lea      eax, [ebp - 0x104]
005d1442  50                       push     eax
005d1443  8d475c                   lea      eax, [edi + 0x5c]
005d1446  50                       push     eax
005d1447  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d144d  51                       push     ecx
005d144e  ffd3                     call     ebx
005d1450  8bd0                     mov      edx, eax
005d1452  b9dc7a1801               mov      ecx, 0x1187adc
005d1457  ffd6                     call     esi
005d1459  68dc7a1801               push     0x1187adc
005d145e  6834701801               push     0x1187034
005d1463  8d957cffffff             lea      edx, [ebp - 0x84]
005d1469  52                       push     edx
005d146a  ff15c0114000             call     dword ptr [0x4011c0]
005d1470  8bd0                     mov      edx, eax
005d1472  b9a8741801               mov      ecx, 0x11874a8
005d1477  ffd6                     call     esi
005d1479  b802000000               mov      eax, 2
005d147e  894584                   mov      dword ptr [ebp - 0x7c], eax
005d1481  89857cffffff             mov      dword ptr [ebp - 0x84], eax
005d1487  8d857cffffff             lea      eax, [ebp - 0x84]
005d148d  50                       push     eax
005d148e  8d87d8000000             lea      eax, [edi + 0xd8]
005d1494  50                       push     eax
005d1495  e82664b000               call     0x10d78c0
005d149a  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d14a0  ff1524104000             call     dword ptr [0x401024]
005d14a6  8d87d8000000             lea      eax, [edi + 0xd8]
005d14ac  50                       push     eax
005d14ad  6844701801               push     0x1187044
005d14b2  6824701801               push     0x1187024
005d14b7  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d14bd  51                       push     ecx
005d14be  ffd3                     call     ebx
005d14c0  50                       push     eax
005d14c1  8d956cffffff             lea      edx, [ebp - 0x94]
005d14c7  52                       push     edx
005d14c8  ff15c0114000             call     dword ptr [0x4011c0]
005d14ce  50                       push     eax
005d14cf  68c07b1801               push     0x1187bc0
005d14d4  8d855cffffff             lea      eax, [ebp - 0xa4]
005d14da  50                       push     eax
005d14db  ffd3                     call     ebx
005d14dd  8bd0                     mov      edx, eax
005d14df  b9c07b1801               mov      ecx, 0x1187bc0
005d14e4  ffd6                     call     esi
005d14e6  68c07b1801               push     0x1187bc0
005d14eb  6854701801               push     0x1187054
005d14f0  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d14f6  51                       push     ecx
005d14f7  ffd3                     call     ebx
005d14f9  50                       push     eax
005d14fa  6834701801               push     0x1187034
005d14ff  8d956cffffff             lea      edx, [ebp - 0x94]
005d1505  52                       push     edx
005d1506  ffd3                     call     ebx
005d1508  50                       push     eax
005d1509  8d87d8000000             lea      eax, [edi + 0xd8]
005d150f  50                       push     eax
005d1510  8d855cffffff             lea      eax, [ebp - 0xa4]
005d1516  50                       push     eax
005d1517  ffd3                     call     ebx
005d1519  50                       push     eax
005d151a  68dc7a1801               push     0x1187adc
005d151f  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
005d1525  51                       push     ecx
005d1526  ff15c0114000             call     dword ptr [0x4011c0]
005d152c  8bd0                     mov      edx, eax
005d152e  8d4d9c                   lea      ecx, [ebp - 0x64]
005d1531  ffd6                     call     esi
005d1533  c785f4feffff01000000     mov      dword ptr [ebp - 0x10c], 1
005d153d  b802000000               mov      eax, 2
005d1542  8985ecfeffff             mov      dword ptr [ebp - 0x114], eax
005d1548  898504ffffff             mov      dword ptr [ebp - 0xfc], eax
005d154e  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
005d1554  8d95ecfeffff             lea      edx, [ebp - 0x114]
005d155a  52                       push     edx
005d155b  68dc7a1801               push     0x1187adc
005d1560  8d85fcfeffff             lea      eax, [ebp - 0x104]
005d1566  50                       push     eax
005d1567  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d156d  51                       push     ecx
005d156e  ff15d0104000             call     dword ptr [0x4010d0]
005d1574  50                       push     eax
005d1575  8d4748                   lea      eax, [edi + 0x48]
005d1578  50                       push     eax
005d1579  8d956cffffff             lea      edx, [ebp - 0x94]
005d157f  52                       push     edx
005d1580  ffd3                     call     ebx
005d1582  50                       push     eax
005d1583  8d855cffffff             lea      eax, [ebp - 0xa4]
005d1589  50                       push     eax
005d158a  ff15c0114000             call     dword ptr [0x4011c0]
005d1590  8bd0                     mov      edx, eax
005d1592  8d4dac                   lea      ecx, [ebp - 0x54]
005d1595  ffd6                     call     esi
005d1597  c78504ffffff00000000     mov      dword ptr [ebp - 0xfc], 0
005d15a1  c785fcfeffff02800000     mov      dword ptr [ebp - 0x104], 0x8002
005d15ab  8d4770                   lea      eax, [edi + 0x70]
005d15ae  50                       push     eax
005d15af  8d4d9c                   lea      ecx, [ebp - 0x64]
005d15b2  51                       push     ecx
005d15b3  8d957cffffff             lea      edx, [ebp - 0x84]
005d15b9  52                       push     edx
005d15ba  ff1570124000             call     dword ptr [0x401270]
005d15c0  50                       push     eax
005d15c1  8d45ac                   lea      eax, [ebp - 0x54]
005d15c4  50                       push     eax
005d15c5  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d15cb  51                       push     ecx
005d15cc  ff1504104000             call     dword ptr [0x401004]
005d15d2  50                       push     eax
005d15d3  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d15d9  52                       push     edx
005d15da  ff150c114000             call     dword ptr [0x40110c]
005d15e0  668985c0feffff           mov      word ptr [ebp - 0x140], ax
005d15e7  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d15ed  ff1524104000             call     dword ptr [0x401024]
005d15f3  6683bdc0feffff00         cmp      word ptr [ebp - 0x140], 0
005d15fb  8d575c                   lea      edx, [edi + 0x5c]
005d15fe  8d4dcc                   lea      ecx, [ebp - 0x34]
005d1601  7503                     jne      0x5d1606
005d1603  8d4dbc                   lea      ecx, [ebp - 0x44]
005d1606  ff158c124000             call     dword ptr [0x40128c]
005d160c  c78504ffffff2d431ceb     mov      dword ptr [ebp - 0xfc], 0xeb1c432d
005d1616  c78508ffffffe2361a3f     mov      dword ptr [ebp - 0xf8], 0x3f1a36e2
005d1620  c785fcfeffff05800000     mov      dword ptr [ebp - 0x104], 0x8005
005d162a  8d45cc                   lea      eax, [ebp - 0x34]
005d162d  50                       push     eax
005d162e  8d4dbc                   lea      ecx, [ebp - 0x44]
005d1631  51                       push     ecx
005d1632  8d957cffffff             lea      edx, [ebp - 0x84]
005d1638  52                       push     edx
005d1639  ff1504104000             call     dword ptr [0x401004]
005d163f  50                       push     eax
005d1640  8d856cffffff             lea      eax, [ebp - 0x94]
005d1646  50                       push     eax
005d1647  ff153c114000             call     dword ptr [0x40113c]
005d164d  50                       push     eax
005d164e  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
005d1654  51                       push     ecx
005d1655  ff150c114000             call     dword ptr [0x40110c]
005d165b  6685c0                   test     ax, ax
005d165e  0f8405fdffff             je       0x5d1369
005d1664  b802000000               mov      eax, 2
005d1669  898504ffffff             mov      dword ptr [ebp - 0xfc], eax
005d166f  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
005d1675  8985f4feffff             mov      dword ptr [ebp - 0x10c], eax
005d167b  8985ecfeffff             mov      dword ptr [ebp - 0x114], eax
005d1681  6854701801               push     0x1187054
005d1686  6834701801               push     0x1187034
005d168b  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d1691  52                       push     edx
005d1692  8d857cffffff             lea      eax, [ebp - 0x84]
005d1698  50                       push     eax
005d1699  ff15d0104000             call     dword ptr [0x4010d0]
005d169f  50                       push     eax
005d16a0  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d16a6  51                       push     ecx
005d16a7  ffd3                     call     ebx
005d16a9  50                       push     eax
005d16aa  8d87d8000000             lea      eax, [edi + 0xd8]
005d16b0  50                       push     eax
005d16b1  8d95ecfeffff             lea      edx, [ebp - 0x114]
005d16b7  52                       push     edx
005d16b8  8d855cffffff             lea      eax, [ebp - 0xa4]
005d16be  50                       push     eax
005d16bf  ff15d0104000             call     dword ptr [0x4010d0]
005d16c5  50                       push     eax
005d16c6  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
005d16cc  51                       push     ecx
005d16cd  ffd3                     call     ebx
005d16cf  50                       push     eax
005d16d0  8d4748                   lea      eax, [edi + 0x48]
005d16d3  50                       push     eax
005d16d4  8d953cffffff             lea      edx, [ebp - 0xc4]
005d16da  52                       push     edx
005d16db  ffd3                     call     ebx
005d16dd  8bd0                     mov      edx, eax
005d16df  8d8fe8000000             lea      ecx, [edi + 0xe8]
005d16e5  ffd6                     call     esi
005d16e7  c785f4feffff01000000     mov      dword ptr [ebp - 0x10c], 1
005d16f1  b802000000               mov      eax, 2
005d16f6  8985ecfeffff             mov      dword ptr [ebp - 0x114], eax
005d16fc  dd0560771801             fld      qword ptr [0x1187760]
005d1702  dcc0                     fadd     st(0), st(0)
005d1704  dd9d04ffffff             fstp     qword ptr [ebp - 0xfc]
005d170a  c785fcfeffff05000000     mov      dword ptr [ebp - 0x104], 5
005d1714  8985e4feffff             mov      dword ptr [ebp - 0x11c], eax
005d171a  8985dcfeffff             mov      dword ptr [ebp - 0x124], eax
005d1720  8d475c                   lea      eax, [edi + 0x5c]
005d1723  8d8decfeffff             lea      ecx, [ebp - 0x114]
005d1729  51                       push     ecx
005d172a  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d1730  52                       push     edx
005d1731  50                       push     eax
005d1732  8d857cffffff             lea      eax, [ebp - 0x84]
005d1738  50                       push     eax
005d1739  ffd3                     call     ebx
005d173b  50                       push     eax
005d173c  8d4748                   lea      eax, [edi + 0x48]
005d173f  50                       push     eax
005d1740  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d1746  51                       push     ecx
005d1747  ffd3                     call     ebx
005d1749  50                       push     eax
005d174a  8d955cffffff             lea      edx, [ebp - 0xa4]
005d1750  52                       push     edx
005d1751  ff15c0114000             call     dword ptr [0x4011c0]
005d1757  50                       push     eax
005d1758  8d87b8000000             lea      eax, [edi + 0xb8]
005d175e  50                       push     eax
005d175f  8d4734                   lea      eax, [edi + 0x34]
005d1762  50                       push     eax
005d1763  8d8ddcfeffff             lea      ecx, [ebp - 0x124]
005d1769  51                       push     ecx
005d176a  8d954cffffff             lea      edx, [ebp - 0xb4]
005d1770  52                       push     edx
005d1771  ff15d0104000             call     dword ptr [0x4010d0]
005d1777  50                       push     eax
005d1778  8d853cffffff             lea      eax, [ebp - 0xc4]
005d177e  50                       push     eax
005d177f  ff15c0114000             call     dword ptr [0x4011c0]
005d1785  50                       push     eax
005d1786  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
005d178c  51                       push     ecx
005d178d  ffd3                     call     ebx
005d178f  8bd0                     mov      edx, eax
005d1791  8d8d1cffffff             lea      ecx, [ebp - 0xe4]
005d1797  ffd6                     call     esi
005d1799  6a03                     push     3
005d179b  8d951cffffff             lea      edx, [ebp - 0xe4]
005d17a1  52                       push     edx
005d17a2  8d850cffffff             lea      eax, [ebp - 0xf4]
005d17a8  50                       push     eax
005d17a9  ff15c8114000             call     dword ptr [0x4011c8]
005d17af  8d8f84000000             lea      ecx, [edi + 0x84]
005d17b5  8d950cffffff             lea      edx, [ebp - 0xf4]
005d17bb  ffd6                     call     esi
005d17bd  8d8d0cffffff             lea      ecx, [ebp - 0xf4]
005d17c3  51                       push     ecx
005d17c4  8d951cffffff             lea      edx, [ebp - 0xe4]
005d17ca  52                       push     edx
005d17cb  6a02                     push     2
005d17cd  ff1548104000             call     dword ptr [0x401048]
005d17d3  83c40c                   add      esp, 0xc
005d17d6  c785f4feffff01000000     mov      dword ptr [ebp - 0x10c], 1
005d17e0  c785ecfeffff02000000     mov      dword ptr [ebp - 0x114], 2
005d17ea  dd0560771801             fld      qword ptr [0x1187760]
005d17f0  dcc0                     fadd     st(0), st(0)
005d17f2  dd9d04ffffff             fstp     qword ptr [ebp - 0xfc]
005d17f8  c785fcfeffff05000000     mov      dword ptr [ebp - 0x104], 5
005d1802  8d85ecfeffff             lea      eax, [ebp - 0x114]
005d1808  50                       push     eax
005d1809  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
005d180f  51                       push     ecx
005d1810  8d475c                   lea      eax, [edi + 0x5c]
005d1813  50                       push     eax
005d1814  8d957cffffff             lea      edx, [ebp - 0x84]
005d181a  52                       push     edx
005d181b  ffd3                     call     ebx
005d181d  50                       push     eax
005d181e  8d4748                   lea      eax, [edi + 0x48]
005d1821  50                       push     eax
005d1822  8d856cffffff             lea      eax, [ebp - 0x94]
005d1828  50                       push     eax
005d1829  ffd3                     call     ebx
005d182b  50                       push     eax
005d182c  8d8fc8000000             lea      ecx, [edi + 0xc8]
005d1832  51                       push     ecx
005d1833  8d955cffffff             lea      edx, [ebp - 0xa4]
005d1839  52                       push     edx
005d183a  ffd3                     call     ebx
005d183c  50                       push     eax
005d183d  8d854cffffff             lea      eax, [ebp - 0xb4]
005d1843  50                       push     eax
005d1844  ff15c0114000             call     dword ptr [0x4011c0]
005d184a  8bd0                     mov      edx, eax
005d184c  8d8d3cffffff             lea      ecx, [ebp - 0xc4]
005d1852  ffd6                     call     esi
005d1854  6a03                     push     3
005d1856  8d8d3cffffff             lea      ecx, [ebp - 0xc4]
005d185c  51                       push     ecx
005d185d  8d952cffffff             lea      edx, [ebp - 0xd4]
005d1863  52                       push     edx
005d1864  ff15c8114000             call     dword ptr [0x4011c8]
005d186a  8d8f98000000             lea      ecx, [edi + 0x98]
005d1870  8d952cffffff             lea      edx, [ebp - 0xd4]
005d1876  ffd6                     call     esi
005d1878  8d852cffffff             lea      eax, [ebp - 0xd4]
005d187e  50                       push     eax
005d187f  8d8d3cffffff             lea      ecx, [ebp - 0xc4]
005d1885  51                       push     ecx
005d1886  6a02                     push     2
005d1888  ff1548104000             call     dword ptr [0x401048]
005d188e  83c40c                   add      esp, 0xc
005d1891  8d8784000000             lea      eax, [edi + 0x84]
005d1897  50                       push     eax
005d1898  8d8798000000             lea      eax, [edi + 0x98]
005d189e  50                       push     eax
005d189f  8d957cffffff             lea      edx, [ebp - 0x84]
005d18a5  52                       push     edx
005d18a6  ffd3                     call     ebx
005d18a8  50                       push     eax
005d18a9  8d8784000000             lea      eax, [edi + 0x84]
005d18af  50                       push     eax
005d18b0  8d8798000000             lea      eax, [edi + 0x98]
005d18b6  50                       push     eax
005d18b7  8d856cffffff             lea      eax, [ebp - 0x94]
005d18bd  50                       push     eax
005d18be  ff1570124000             call     dword ptr [0x401270]
005d18c4  50                       push     eax
005d18c5  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
005d18cb  51                       push     ecx
005d18cc  ff15c0114000             call     dword ptr [0x4011c0]
005d18d2  8bd0                     mov      edx, eax
005d18d4  8d8fa8000000             lea      ecx, [edi + 0xa8]
005d18da  ffd6                     call     esi
005d18dc  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d18e2  ff1524104000             call     dword ptr [0x401024]
005d18e8  6800001040               push     0x40100000
005d18ed  6a00                     push     0
005d18ef  6800002440               push     0x40240000
005d18f4  6a00                     push     0
005d18f6  ff1548124000             call     dword ptr [0x401248]
005d18fc  dd9d04ffffff             fstp     qword ptr [ebp - 0xfc]
005d1902  c785fcfeffff05000000     mov      dword ptr [ebp - 0x104], 5
005d190c  8d87d8000000             lea      eax, [edi + 0xd8]
005d1912  50                       push     eax
005d1913  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d1919  52                       push     edx
005d191a  8d857cffffff             lea      eax, [ebp - 0x84]
005d1920  50                       push     eax
005d1921  ffd3                     call     ebx
005d1923  8bd0                     mov      edx, eax
005d1925  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d192b  ffd6                     call     esi
005d192d  6a02                     push     2
005d192f  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d1935  51                       push     ecx
005d1936  8d955cffffff             lea      edx, [ebp - 0xa4]
005d193c  52                       push     edx
005d193d  ff15c8114000             call     dword ptr [0x4011c8]
005d1943  8d955cffffff             lea      edx, [ebp - 0xa4]
005d1949  8b8f60010000             mov      ecx, dword ptr [edi + 0x160]
005d194f  ffd6                     call     esi
005d1951  8d855cffffff             lea      eax, [ebp - 0xa4]
005d1957  50                       push     eax
005d1958  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d195e  51                       push     ecx
005d195f  6a02                     push     2
005d1961  ff1548104000             call     dword ptr [0x401048]
005d1967  83c40c                   add      esp, 0xc
005d196a  6a02                     push     2
005d196c  8d87b8000000             lea      eax, [edi + 0xb8]
005d1972  50                       push     eax
005d1973  8d957cffffff             lea      edx, [ebp - 0x84]
005d1979  52                       push     edx
005d197a  ff15c8114000             call     dword ptr [0x4011c8]
005d1980  8d957cffffff             lea      edx, [ebp - 0x84]
005d1986  8b8f60010000             mov      ecx, dword ptr [edi + 0x160]
005d198c  83c110                   add      ecx, 0x10
005d198f  ffd6                     call     esi
005d1991  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d1997  ff1524104000             call     dword ptr [0x401024]
005d199d  6a02                     push     2
005d199f  8d475c                   lea      eax, [edi + 0x5c]
005d19a2  50                       push     eax
005d19a3  8d857cffffff             lea      eax, [ebp - 0x84]
005d19a9  50                       push     eax
005d19aa  ff15c8114000             call     dword ptr [0x4011c8]
005d19b0  8d957cffffff             lea      edx, [ebp - 0x84]
005d19b6  8b8f60010000             mov      ecx, dword ptr [edi + 0x160]
005d19bc  83c120                   add      ecx, 0x20
005d19bf  ffd6                     call     esi
005d19c1  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d19c7  ff1524104000             call     dword ptr [0x401024]
005d19cd  6800000840               push     0x40080000
005d19d2  6a00                     push     0
005d19d4  6800002440               push     0x40240000
005d19d9  6a00                     push     0
005d19db  ff1548124000             call     dword ptr [0x401248]
005d19e1  dd9d04ffffff             fstp     qword ptr [ebp - 0xfc]
005d19e7  c785fcfeffff05000000     mov      dword ptr [ebp - 0x104], 5
005d19f1  8d87e8000000             lea      eax, [edi + 0xe8]
005d19f7  50                       push     eax
005d19f8  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
005d19fe  51                       push     ecx
005d19ff  8d957cffffff             lea      edx, [ebp - 0x84]
005d1a05  52                       push     edx
005d1a06  ffd3                     call     ebx
005d1a08  8bd0                     mov      edx, eax
005d1a0a  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d1a10  ffd6                     call     esi
005d1a12  6a03                     push     3
005d1a14  8d856cffffff             lea      eax, [ebp - 0x94]
005d1a1a  50                       push     eax
005d1a1b  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
005d1a21  51                       push     ecx
005d1a22  ff15c8114000             call     dword ptr [0x4011c8]
005d1a28  8d955cffffff             lea      edx, [ebp - 0xa4]
005d1a2e  8b8f60010000             mov      ecx, dword ptr [edi + 0x160]
005d1a34  83c130                   add      ecx, 0x30
005d1a37  ffd6                     call     esi
005d1a39  8d955cffffff             lea      edx, [ebp - 0xa4]
005d1a3f  52                       push     edx
005d1a40  8d856cffffff             lea      eax, [ebp - 0x94]
005d1a46  50                       push     eax
005d1a47  6a02                     push     2
005d1a49  ff1548104000             call     dword ptr [0x401048]
005d1a4f  83c40c                   add      esp, 0xc
005d1a52  6a03                     push     3
005d1a54  8d8784000000             lea      eax, [edi + 0x84]
005d1a5a  50                       push     eax
005d1a5b  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d1a61  51                       push     ecx
005d1a62  ff15c8114000             call     dword ptr [0x4011c8]
005d1a68  8d957cffffff             lea      edx, [ebp - 0x84]
005d1a6e  8b8f60010000             mov      ecx, dword ptr [edi + 0x160]
005d1a74  83c140                   add      ecx, 0x40
005d1a77  ffd6                     call     esi
005d1a79  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d1a7f  ff1524104000             call     dword ptr [0x401024]
005d1a85  6a03                     push     3
005d1a87  8d8798000000             lea      eax, [edi + 0x98]
005d1a8d  50                       push     eax
005d1a8e  8d957cffffff             lea      edx, [ebp - 0x84]
005d1a94  52                       push     edx
005d1a95  ff15c8114000             call     dword ptr [0x4011c8]
005d1a9b  8d957cffffff             lea      edx, [ebp - 0x84]
005d1aa1  8b8f60010000             mov      ecx, dword ptr [edi + 0x160]
005d1aa7  83c150                   add      ecx, 0x50
005d1aaa  ffd6                     call     esi
005d1aac  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d1ab2  ff1524104000             call     dword ptr [0x401024]
005d1ab8  6a03                     push     3
005d1aba  8d87a8000000             lea      eax, [edi + 0xa8]
005d1ac0  50                       push     eax
005d1ac1  8d857cffffff             lea      eax, [ebp - 0x84]
005d1ac7  50                       push     eax
005d1ac8  ff15c8114000             call     dword ptr [0x4011c8]
005d1ace  8b8760010000             mov      eax, dword ptr [edi + 0x160]
005d1ad4  8d4860                   lea      ecx, [eax + 0x60]
005d1ad7  898d7cfeffff             mov      dword ptr [ebp - 0x184], ecx
005d1add  8d957cffffff             lea      edx, [ebp - 0x84]
005d1ae3  ffd6                     call     esi
005d1ae5  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d1aeb  ff1524104000             call     dword ptr [0x401024]
005d1af1  6800000840               push     0x40080000
005d1af6  6a00                     push     0
005d1af8  6800002440               push     0x40240000
005d1afd  6a00                     push     0
005d1aff  ff1548124000             call     dword ptr [0x401248]
005d1b05  dd9d04ffffff             fstp     qword ptr [ebp - 0xfc]
005d1b0b  c785fcfeffff05000000     mov      dword ptr [ebp - 0x104], 5
005d1b15  8d4dac                   lea      ecx, [ebp - 0x54]
005d1b18  51                       push     ecx
005d1b19  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d1b1f  52                       push     edx
005d1b20  8d857cffffff             lea      eax, [ebp - 0x84]
005d1b26  50                       push     eax
005d1b27  ffd3                     call     ebx
005d1b29  8bd0                     mov      edx, eax
005d1b2b  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d1b31  ffd6                     call     esi
005d1b33  6a02                     push     2
005d1b35  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d1b3b  51                       push     ecx
005d1b3c  8d955cffffff             lea      edx, [ebp - 0xa4]
005d1b42  52                       push     edx
005d1b43  ff15c8114000             call     dword ptr [0x4011c8]
005d1b49  8d955cffffff             lea      edx, [ebp - 0xa4]
005d1b4f  8b9f60010000             mov      ebx, dword ptr [edi + 0x160]
005d1b55  8d4b70                   lea      ecx, [ebx + 0x70]
005d1b58  ffd6                     call     esi
005d1b5a  8d855cffffff             lea      eax, [ebp - 0xa4]
005d1b60  50                       push     eax
005d1b61  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d1b67  51                       push     ecx
005d1b68  6a02                     push     2
005d1b6a  ff1548104000             call     dword ptr [0x401048]
005d1b70  83c40c                   add      esp, 0xc
005d1b73  c78504ffffff7b14ae47     mov      dword ptr [ebp - 0xfc], 0x47ae147b
005d1b7d  c78508ffffffe17a843f     mov      dword ptr [ebp - 0xf8], 0x3f847ae1
005d1b87  b805800000               mov      eax, 0x8005
005d1b8c  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
005d1b92  c785f4feffff713d0ad7     mov      dword ptr [ebp - 0x10c], 0xd70a3d71
005d1b9c  c785f8feffffff69f840     mov      dword ptr [ebp - 0x108], 0x40f869ff
005d1ba6  8985ecfeffff             mov      dword ptr [ebp - 0x114], eax
005d1bac  53                       push     ebx
005d1bad  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d1bb3  52                       push     edx
005d1bb4  8d857cffffff             lea      eax, [ebp - 0x84]
005d1bba  50                       push     eax
005d1bbb  ff153c124000             call     dword ptr [0x40123c]
005d1bc1  50                       push     eax
005d1bc2  53                       push     ebx
005d1bc3  8d8decfeffff             lea      ecx, [ebp - 0x114]
005d1bc9  51                       push     ecx
005d1bca  8d956cffffff             lea      edx, [ebp - 0x94]
005d1bd0  52                       push     edx
005d1bd1  8b1d1c114000             mov      ebx, dword ptr [0x40111c]
005d1bd7  ffd3                     call     ebx
005d1bd9  50                       push     eax
005d1bda  8d855cffffff             lea      eax, [ebp - 0xa4]
005d1be0  50                       push     eax
005d1be1  ff156c114000             call     dword ptr [0x40116c]
005d1be7  50                       push     eax
005d1be8  ff1508114000             call     dword ptr [0x401108]
005d1bee  6685c0                   test     ax, ax
005d1bf1  740b                     je       0x5d1bfe
005d1bf3  68bd7f0000               push     0x7fbd
005d1bf8  ff1588104000             call     dword ptr [0x401088]
005d1bfe  c78504ffffff7b14ae47     mov      dword ptr [ebp - 0xfc], 0x47ae147b
005d1c08  c78508ffffffe17a843f     mov      dword ptr [ebp - 0xf8], 0x3f847ae1
005d1c12  b805800000               mov      eax, 0x8005
005d1c17  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
005d1c1d  c785f4feffff713d0ad7     mov      dword ptr [ebp - 0x10c], 0xd70a3d71
005d1c27  c785f8feffffff69f840     mov      dword ptr [ebp - 0x108], 0x40f869ff
005d1c31  8985ecfeffff             mov      dword ptr [ebp - 0x114], eax
005d1c37  8b8760010000             mov      eax, dword ptr [edi + 0x160]
005d1c3d  83c010                   add      eax, 0x10
005d1c40  898578feffff             mov      dword ptr [ebp - 0x188], eax
005d1c46  50                       push     eax
005d1c47  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
005d1c4d  51                       push     ecx
005d1c4e  8d957cffffff             lea      edx, [ebp - 0x84]
005d1c54  52                       push     edx
005d1c55  ff153c124000             call     dword ptr [0x40123c]
005d1c5b  50                       push     eax
005d1c5c  8b8578feffff             mov      eax, dword ptr [ebp - 0x188]
005d1c62  50                       push     eax
005d1c63  8d8decfeffff             lea      ecx, [ebp - 0x114]
005d1c69  51                       push     ecx
005d1c6a  8d956cffffff             lea      edx, [ebp - 0x94]
005d1c70  52                       push     edx
005d1c71  ffd3                     call     ebx
005d1c73  50                       push     eax
005d1c74  8d855cffffff             lea      eax, [ebp - 0xa4]
005d1c7a  50                       push     eax
005d1c7b  ff156c114000             call     dword ptr [0x40116c]
005d1c81  50                       push     eax
005d1c82  ff1508114000             call     dword ptr [0x401108]
005d1c88  6685c0                   test     ax, ax
005d1c8b  740b                     je       0x5d1c98
005d1c8d  68bd7f0000               push     0x7fbd
005d1c92  ff1588104000             call     dword ptr [0x401088]
005d1c98  c78504ffffff7b14ae47     mov      dword ptr [ebp - 0xfc], 0x47ae147b
005d1ca2  c78508ffffffe17a843f     mov      dword ptr [ebp - 0xf8], 0x3f847ae1
005d1cac  b805800000               mov      eax, 0x8005
005d1cb1  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
005d1cb7  c785f4feffff713d0ad7     mov      dword ptr [ebp - 0x10c], 0xd70a3d71
005d1cc1  c785f8feffffff69f840     mov      dword ptr [ebp - 0x108], 0x40f869ff
005d1ccb  8985ecfeffff             mov      dword ptr [ebp - 0x114], eax
005d1cd1  8b8760010000             mov      eax, dword ptr [edi + 0x160]
005d1cd7  83c020                   add      eax, 0x20
005d1cda  898574feffff             mov      dword ptr [ebp - 0x18c], eax
005d1ce0  50                       push     eax
005d1ce1  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
005d1ce7  51                       push     ecx
005d1ce8  8d957cffffff             lea      edx, [ebp - 0x84]
005d1cee  52                       push     edx
005d1cef  ff153c124000             call     dword ptr [0x40123c]
005d1cf5  50                       push     eax
005d1cf6  8b8574feffff             mov      eax, dword ptr [ebp - 0x18c]
005d1cfc  50                       push     eax
005d1cfd  8d8decfeffff             lea      ecx, [ebp - 0x114]
005d1d03  51                       push     ecx
005d1d04  8d956cffffff             lea      edx, [ebp - 0x94]
005d1d0a  52                       push     edx
005d1d0b  ffd3                     call     ebx
005d1d0d  50                       push     eax
005d1d0e  8d855cffffff             lea      eax, [ebp - 0xa4]
005d1d14  50                       push     eax
005d1d15  ff156c114000             call     dword ptr [0x40116c]
005d1d1b  50                       push     eax
005d1d1c  ff1508114000             call     dword ptr [0x401108]
005d1d22  6685c0                   test     ax, ax
005d1d25  740b                     je       0x5d1d32
005d1d27  68bd7f0000               push     0x7fbd
005d1d2c  ff1588104000             call     dword ptr [0x401088]
005d1d32  c78504fffffffca9f1d2     mov      dword ptr [ebp - 0xfc], 0xd2f1a9fc
005d1d3c  c78508ffffff4d62503f     mov      dword ptr [ebp - 0xf8], 0x3f50624d
005d1d46  b805800000               mov      eax, 0x8005
005d1d4b  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
005d1d51  c785f4feffff5a643bdf     mov      dword ptr [ebp - 0x10c], 0xdf3b645a
005d1d5b  c785f8feffffff87c340     mov      dword ptr [ebp - 0x108], 0x40c387ff
005d1d65  8985ecfeffff             mov      dword ptr [ebp - 0x114], eax
005d1d6b  8b8760010000             mov      eax, dword ptr [edi + 0x160]
005d1d71  83c030                   add      eax, 0x30
005d1d74  898570feffff             mov      dword ptr [ebp - 0x190], eax
005d1d7a  50                       push     eax
005d1d7b  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
005d1d81  51                       push     ecx
005d1d82  8d957cffffff             lea      edx, [ebp - 0x84]
005d1d88  52                       push     edx
005d1d89  ff153c124000             call     dword ptr [0x40123c]
005d1d8f  50                       push     eax
005d1d90  8b8570feffff             mov      eax, dword ptr [ebp - 0x190]
005d1d96  50                       push     eax
005d1d97  8d8decfeffff             lea      ecx, [ebp - 0x114]
005d1d9d  51                       push     ecx
005d1d9e  8d956cffffff             lea      edx, [ebp - 0x94]
005d1da4  52                       push     edx
005d1da5  ffd3                     call     ebx
005d1da7  50                       push     eax
005d1da8  8d855cffffff             lea      eax, [ebp - 0xa4]
005d1dae  50                       push     eax
005d1daf  ff156c114000             call     dword ptr [0x40116c]
005d1db5  50                       push     eax
005d1db6  ff1508114000             call     dword ptr [0x401108]
005d1dbc  6685c0                   test     ax, ax
005d1dbf  740b                     je       0x5d1dcc
005d1dc1  68bd7f0000               push     0x7fbd
005d1dc6  ff1588104000             call     dword ptr [0x401088]
005d1dcc  c78504ffffff7b14ae47     mov      dword ptr [ebp - 0xfc], 0x47ae147b
005d1dd6  c78508ffffffe17a843f     mov      dword ptr [ebp - 0xf8], 0x3f847ae1
005d1de0  b805800000               mov      eax, 0x8005
005d1de5  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
005d1deb  c785f4feffff713d0ad7     mov      dword ptr [ebp - 0x10c], 0xd70a3d71
005d1df5  c785f8feffffff69f840     mov      dword ptr [ebp - 0x108], 0x40f869ff
005d1dff  8985ecfeffff             mov      dword ptr [ebp - 0x114], eax
005d1e05  8b8760010000             mov      eax, dword ptr [edi + 0x160]
005d1e0b  83c040                   add      eax, 0x40
005d1e0e  89856cfeffff             mov      dword ptr [ebp - 0x194], eax
005d1e14  50                       push     eax
005d1e15  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
005d1e1b  51                       push     ecx
005d1e1c  8d957cffffff             lea      edx, [ebp - 0x84]
005d1e22  52                       push     edx
005d1e23  ff153c124000             call     dword ptr [0x40123c]
005d1e29  50                       push     eax
005d1e2a  8b856cfeffff             mov      eax, dword ptr [ebp - 0x194]
005d1e30  50                       push     eax
005d1e31  8d8decfeffff             lea      ecx, [ebp - 0x114]
005d1e37  51                       push     ecx
005d1e38  8d956cffffff             lea      edx, [ebp - 0x94]
005d1e3e  52                       push     edx
005d1e3f  ffd3                     call     ebx
005d1e41  50                       push     eax
005d1e42  8d855cffffff             lea      eax, [ebp - 0xa4]
005d1e48  50                       push     eax
005d1e49  ff156c114000             call     dword ptr [0x40116c]
005d1e4f  50                       push     eax
005d1e50  ff1508114000             call     dword ptr [0x401108]
005d1e56  6685c0                   test     ax, ax
005d1e59  740b                     je       0x5d1e66
005d1e5b  68bd7f0000               push     0x7fbd
005d1e60  ff1588104000             call     dword ptr [0x401088]
005d1e66  c78504ffffff7b14ae47     mov      dword ptr [ebp - 0xfc], 0x47ae147b
005d1e70  c78508ffffffe17a843f     mov      dword ptr [ebp - 0xf8], 0x3f847ae1
005d1e7a  b805800000               mov      eax, 0x8005
005d1e7f  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
005d1e85  c785f4feffff713d0ad7     mov      dword ptr [ebp - 0x10c], 0xd70a3d71
005d1e8f  c785f8feffffff69f840     mov      dword ptr [ebp - 0x108], 0x40f869ff
005d1e99  8985ecfeffff             mov      dword ptr [ebp - 0x114], eax
005d1e9f  8b8760010000             mov      eax, dword ptr [edi + 0x160]
005d1ea5  83c050                   add      eax, 0x50
005d1ea8  898568feffff             mov      dword ptr [ebp - 0x198], eax
005d1eae  50                       push     eax
005d1eaf  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
005d1eb5  51                       push     ecx
005d1eb6  8d957cffffff             lea      edx, [ebp - 0x84]
005d1ebc  52                       push     edx
005d1ebd  ff153c124000             call     dword ptr [0x40123c]
005d1ec3  50                       push     eax
005d1ec4  8b8568feffff             mov      eax, dword ptr [ebp - 0x198]
005d1eca  50                       push     eax
005d1ecb  8d8decfeffff             lea      ecx, [ebp - 0x114]
005d1ed1  51                       push     ecx
005d1ed2  8d956cffffff             lea      edx, [ebp - 0x94]
005d1ed8  52                       push     edx
005d1ed9  ffd3                     call     ebx
005d1edb  50                       push     eax
005d1edc  8d855cffffff             lea      eax, [ebp - 0xa4]
005d1ee2  50                       push     eax
005d1ee3  ff156c114000             call     dword ptr [0x40116c]
005d1ee9  50                       push     eax
005d1eea  ff1508114000             call     dword ptr [0x401108]
005d1ef0  6685c0                   test     ax, ax
005d1ef3  740b                     je       0x5d1f00
005d1ef5  68bd7f0000               push     0x7fbd
005d1efa  ff1588104000             call     dword ptr [0x401088]
005d1f00  c78504ffffff7b14ae47     mov      dword ptr [ebp - 0xfc], 0x47ae147b
005d1f0a  c78508ffffffe17a843f     mov      dword ptr [ebp - 0xf8], 0x3f847ae1
005d1f14  b805800000               mov      eax, 0x8005
005d1f19  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
005d1f1f  c785f4feffff713d0ad7     mov      dword ptr [ebp - 0x10c], 0xd70a3d71
005d1f29  c785f8feffffff69f840     mov      dword ptr [ebp - 0x108], 0x40f869ff
005d1f33  8985ecfeffff             mov      dword ptr [ebp - 0x114], eax
005d1f39  8b8d7cfeffff             mov      ecx, dword ptr [ebp - 0x184]
005d1f3f  51                       push     ecx
005d1f40  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d1f46  52                       push     edx
005d1f47  8d857cffffff             lea      eax, [ebp - 0x84]
005d1f4d  50                       push     eax
005d1f4e  ff153c124000             call     dword ptr [0x40123c]
005d1f54  50                       push     eax
005d1f55  8b8d7cfeffff             mov      ecx, dword ptr [ebp - 0x184]
005d1f5b  51                       push     ecx
005d1f5c  8d95ecfeffff             lea      edx, [ebp - 0x114]
005d1f62  52                       push     edx
005d1f63  8d856cffffff             lea      eax, [ebp - 0x94]
005d1f69  50                       push     eax
005d1f6a  ffd3                     call     ebx
005d1f6c  50                       push     eax
005d1f6d  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
005d1f73  51                       push     ecx
005d1f74  ff156c114000             call     dword ptr [0x40116c]
005d1f7a  50                       push     eax
005d1f7b  ff1508114000             call     dword ptr [0x401108]
005d1f81  6685c0                   test     ax, ax
005d1f84  740b                     je       0x5d1f91
005d1f86  68bd7f0000               push     0x7fbd
005d1f8b  ff1588104000             call     dword ptr [0x401088]
005d1f91  8b17                     mov      edx, dword ptr [edi]
005d1f93  57                       push     edi
005d1f94  ff922c030000             call     dword ptr [edx + 0x32c]
005d1f9a  50                       push     eax
005d1f9b  8d4594                   lea      eax, [ebp - 0x6c]
005d1f9e  50                       push     eax
005d1f9f  ff15e4104000             call     dword ptr [0x4010e4]
005d1fa5  8bd8                     mov      ebx, eax
005d1fa7  8b0b                     mov      ecx, dword ptr [ebx]
005d1fa9  8d5590                   lea      edx, [ebp - 0x70]
005d1fac  52                       push     edx
005d1fad  6a06                     push     6
005d1faf  53                       push     ebx
005d1fb0  ff5140                   call     dword ptr [ecx + 0x40]
005d1fb3  dbe2                     fnclex   
005d1fb5  85c0                     test     eax, eax
005d1fb7  7d0f                     jge      0x5d1fc8
005d1fb9  6a40                     push     0x40
005d1fbb  6868214500               push     0x452168
005d1fc0  53                       push     ebx
005d1fc1  50                       push     eax
005d1fc2  ff15a0104000             call     dword ptr [0x4010a0]
005d1fc8  8b5d90                   mov      ebx, dword ptr [ebp - 0x70]
005d1fcb  899db8feffff             mov      dword ptr [ebp - 0x148], ebx
005d1fd1  c78504ffffff4c244500     mov      dword ptr [ebp - 0xfc], 0x45244c
005d1fdb  c785fcfeffff08000000     mov      dword ptr [ebp - 0x104], 8
005d1fe5  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d1feb  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d1ff1  ff1578124000             call     dword ptr [0x401278]
005d1ff7  8b8760010000             mov      eax, dword ptr [edi + 0x160]
005d1ffd  6a01                     push     1
005d1fff  6a01                     push     1
005d2001  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d2007  51                       push     ecx
005d2008  83c060                   add      eax, 0x60
005d200b  50                       push     eax
005d200c  8d956cffffff             lea      edx, [ebp - 0x94]
005d2012  52                       push     edx
005d2013  ff1590104000             call     dword ptr [0x401090]
005d2019  8b1b                     mov      ebx, dword ptr [ebx]
005d201b  8d856cffffff             lea      eax, [ebp - 0x94]
005d2021  50                       push     eax
005d2022  8d4d98                   lea      ecx, [ebp - 0x68]
005d2025  51                       push     ecx
005d2026  ff15e8114000             call     dword ptr [0x4011e8]
005d202c  50                       push     eax
005d202d  8bd3                     mov      edx, ebx
005d202f  8b9db8feffff             mov      ebx, dword ptr [ebp - 0x148]
005d2035  53                       push     ebx
005d2036  ff5254                   call     dword ptr [edx + 0x54]
005d2039  dbe2                     fnclex   
005d203b  85c0                     test     eax, eax
005d203d  7d0f                     jge      0x5d204e
005d203f  6a54                     push     0x54
005d2041  68f0074500               push     0x4507f0
005d2046  53                       push     ebx
005d2047  50                       push     eax
005d2048  ff15a0104000             call     dword ptr [0x4010a0]
005d204e  8d4d98                   lea      ecx, [ebp - 0x68]
005d2051  ff15ec124000             call     dword ptr [0x4012ec]
005d2057  8d4590                   lea      eax, [ebp - 0x70]
005d205a  50                       push     eax
005d205b  8d4d94                   lea      ecx, [ebp - 0x6c]
005d205e  51                       push     ecx
005d205f  bb02000000               mov      ebx, 2
005d2064  53                       push     ebx
005d2065  ff1560104000             call     dword ptr [0x401060]
005d206b  8d956cffffff             lea      edx, [ebp - 0x94]
005d2071  52                       push     edx
005d2072  8d857cffffff             lea      eax, [ebp - 0x84]
005d2078  50                       push     eax
005d2079  53                       push     ebx
005d207a  ff1548104000             call     dword ptr [0x401048]
005d2080  83c418                   add      esp, 0x18
005d2083  c785e4feffff01000000     mov      dword ptr [ebp - 0x11c], 1
005d208d  899ddcfeffff             mov      dword ptr [ebp - 0x124], ebx
005d2093  dd0560771801             fld      qword ptr [0x1187760]
005d2099  dcc0                     fadd     st(0), st(0)
005d209b  dd9d04ffffff             fstp     qword ptr [ebp - 0xfc]
005d20a1  c785fcfeffff05000000     mov      dword ptr [ebp - 0x104], 5
005d20ab  899df4feffff             mov      dword ptr [ebp - 0x10c], ebx
005d20b1  899decfeffff             mov      dword ptr [ebp - 0x114], ebx
005d20b7  6800000840               push     0x40080000
005d20bc  6a00                     push     0
005d20be  6800002440               push     0x40240000
005d20c3  6a00                     push     0
005d20c5  ff1548124000             call     dword ptr [0x401248]
005d20cb  dd9dd4feffff             fstp     qword ptr [ebp - 0x12c]
005d20d1  c785ccfeffff05000000     mov      dword ptr [ebp - 0x134], 5
005d20db  8b8760010000             mov      eax, dword ptr [edi + 0x160]
005d20e1  8d4870                   lea      ecx, [eax + 0x70]
005d20e4  898d60feffff             mov      dword ptr [ebp - 0x1a0], ecx
005d20ea  8d95dcfeffff             lea      edx, [ebp - 0x124]
005d20f0  52                       push     edx
005d20f1  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
005d20f7  51                       push     ecx
005d20f8  83c020                   add      eax, 0x20
005d20fb  50                       push     eax
005d20fc  8d957cffffff             lea      edx, [ebp - 0x84]
005d2102  52                       push     edx
005d2103  8b1da0114000             mov      ebx, dword ptr [0x4011a0]
005d2109  ffd3                     call     ebx
005d210b  50                       push     eax
005d210c  8d85ecfeffff             lea      eax, [ebp - 0x114]
005d2112  50                       push     eax
005d2113  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d2119  51                       push     ecx
005d211a  ff15d0104000             call     dword ptr [0x4010d0]
005d2120  50                       push     eax
005d2121  8b970c010000             mov      edx, dword ptr [edi + 0x10c]
005d2127  83c230                   add      edx, 0x30
005d212a  52                       push     edx
005d212b  8d855cffffff             lea      eax, [ebp - 0xa4]
005d2131  50                       push     eax
005d2132  ffd3                     call     ebx
005d2134  50                       push     eax
005d2135  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
005d213b  51                       push     ecx
005d213c  ff15c0114000             call     dword ptr [0x4011c0]
005d2142  50                       push     eax
005d2143  8d95ccfeffff             lea      edx, [ebp - 0x134]
005d2149  52                       push     edx
005d214a  8d853cffffff             lea      eax, [ebp - 0xc4]
005d2150  50                       push     eax
005d2151  ffd3                     call     ebx
005d2153  8bd0                     mov      edx, eax
005d2155  8b8d60feffff             mov      ecx, dword ptr [ebp - 0x1a0]
005d215b  ffd6                     call     esi
005d215d  66833d6076180100         cmp      word ptr [0x1187660], 0
005d2165  0f8412020000             je       0x5d237d
005d216b  c78504ffffff01000000     mov      dword ptr [ebp - 0xfc], 1
005d2175  c785fcfeffff02800000     mov      dword ptr [ebp - 0x104], 0x8002
005d217f  8b8d60feffff             mov      ecx, dword ptr [ebp - 0x1a0]
005d2185  51                       push     ecx
005d2186  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d218c  52                       push     edx
005d218d  ff1550114000             call     dword ptr [0x401150]
005d2193  6685c0                   test     ax, ax
005d2196  8b07                     mov      eax, dword ptr [edi]
005d2198  57                       push     edi
005d2199  0f8411010000             je       0x5d22b0
005d219f  ff9010030000             call     dword ptr [eax + 0x310]
005d21a5  50                       push     eax
005d21a6  8d4d94                   lea      ecx, [ebp - 0x6c]
005d21a9  51                       push     ecx
005d21aa  ff15e4104000             call     dword ptr [0x4010e4]
005d21b0  8bf0                     mov      esi, eax
005d21b2  c785f4feffff5c6f4500     mov      dword ptr [ebp - 0x10c], 0x456f5c
005d21bc  bb08000000               mov      ebx, 8
005d21c1  899decfeffff             mov      dword ptr [ebp - 0x114], ebx
005d21c7  c78504ffffffbc224500     mov      dword ptr [ebp - 0xfc], 0x4522bc
005d21d1  899dfcfeffff             mov      dword ptr [ebp - 0x104], ebx
005d21d7  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d21dd  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d21e3  ff1578124000             call     dword ptr [0x401278]
005d21e9  6a01                     push     1
005d21eb  6a01                     push     1
005d21ed  8d957cffffff             lea      edx, [ebp - 0x84]
005d21f3  52                       push     edx
005d21f4  8b8760010000             mov      eax, dword ptr [edi + 0x160]
005d21fa  83c070                   add      eax, 0x70
005d21fd  50                       push     eax
005d21fe  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d2204  51                       push     ecx
005d2205  ff1590104000             call     dword ptr [0x401090]
005d220b  c785e4feffff706f4500     mov      dword ptr [ebp - 0x11c], 0x456f70
005d2215  899ddcfeffff             mov      dword ptr [ebp - 0x124], ebx
005d221b  8b1e                     mov      ebx, dword ptr [esi]
005d221d  8d95ecfeffff             lea      edx, [ebp - 0x114]
005d2223  52                       push     edx
005d2224  8d856cffffff             lea      eax, [ebp - 0x94]
005d222a  50                       push     eax
005d222b  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
005d2231  51                       push     ecx
005d2232  ff15f0114000             call     dword ptr [0x4011f0]
005d2238  50                       push     eax
005d2239  8d95dcfeffff             lea      edx, [ebp - 0x124]
005d223f  52                       push     edx
005d2240  8d854cffffff             lea      eax, [ebp - 0xb4]
005d2246  50                       push     eax
005d2247  ff15f0114000             call     dword ptr [0x4011f0]
005d224d  50                       push     eax
005d224e  8d4d98                   lea      ecx, [ebp - 0x68]
005d2251  51                       push     ecx
005d2252  ff15e8114000             call     dword ptr [0x4011e8]
005d2258  50                       push     eax
005d2259  56                       push     esi
005d225a  ff5354                   call     dword ptr [ebx + 0x54]
005d225d  dbe2                     fnclex   
005d225f  85c0                     test     eax, eax
005d2261  7d0f                     jge      0x5d2272
005d2263  6a54                     push     0x54
005d2265  68f0074500               push     0x4507f0
005d226a  56                       push     esi
005d226b  50                       push     eax
005d226c  ff15a0104000             call     dword ptr [0x4010a0]
005d2272  8d4d98                   lea      ecx, [ebp - 0x68]
005d2275  ff15ec124000             call     dword ptr [0x4012ec]
005d227b  8d4d94                   lea      ecx, [ebp - 0x6c]
005d227e  ff15e8124000             call     dword ptr [0x4012e8]
005d2284  8d954cffffff             lea      edx, [ebp - 0xb4]
005d228a  52                       push     edx
005d228b  8d855cffffff             lea      eax, [ebp - 0xa4]
005d2291  50                       push     eax
005d2292  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d2298  51                       push     ecx
005d2299  8d957cffffff             lea      edx, [ebp - 0x84]
005d229f  52                       push     edx
005d22a0  6a04                     push     4
005d22a2  ff1548104000             call     dword ptr [0x401048]
005d22a8  83c414                   add      esp, 0x14
005d22ab  e935020000               jmp      0x5d24e5
005d22b0  ff9010030000             call     dword ptr [eax + 0x310]
005d22b6  50                       push     eax
005d22b7  8d4d94                   lea      ecx, [ebp - 0x6c]
005d22ba  51                       push     ecx
005d22bb  ff15e4104000             call     dword ptr [0x4010e4]
005d22c1  8bf0                     mov      esi, eax
005d22c3  c785f4feffff5c6f4500     mov      dword ptr [ebp - 0x10c], 0x456f5c
005d22cd  bb08000000               mov      ebx, 8
005d22d2  899decfeffff             mov      dword ptr [ebp - 0x114], ebx
005d22d8  c78504ffffffbc224500     mov      dword ptr [ebp - 0xfc], 0x4522bc
005d22e2  899dfcfeffff             mov      dword ptr [ebp - 0x104], ebx
005d22e8  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d22ee  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d22f4  ff1578124000             call     dword ptr [0x401278]
005d22fa  6a01                     push     1
005d22fc  6a01                     push     1
005d22fe  8d957cffffff             lea      edx, [ebp - 0x84]
005d2304  52                       push     edx
005d2305  8b8760010000             mov      eax, dword ptr [edi + 0x160]
005d230b  83c070                   add      eax, 0x70
005d230e  50                       push     eax
005d230f  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d2315  51                       push     ecx
005d2316  ff1590104000             call     dword ptr [0x401090]
005d231c  c785e4feffff806f4500     mov      dword ptr [ebp - 0x11c], 0x456f80
005d2326  899ddcfeffff             mov      dword ptr [ebp - 0x124], ebx
005d232c  8b1e                     mov      ebx, dword ptr [esi]
005d232e  8d95ecfeffff             lea      edx, [ebp - 0x114]
005d2334  52                       push     edx
005d2335  8d856cffffff             lea      eax, [ebp - 0x94]
005d233b  50                       push     eax
005d233c  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
005d2342  51                       push     ecx
005d2343  ff15f0114000             call     dword ptr [0x4011f0]
005d2349  50                       push     eax
005d234a  8d95dcfeffff             lea      edx, [ebp - 0x124]
005d2350  52                       push     edx
005d2351  8d854cffffff             lea      eax, [ebp - 0xb4]
005d2357  50                       push     eax
005d2358  ff15f0114000             call     dword ptr [0x4011f0]
005d235e  50                       push     eax
005d235f  8d4d98                   lea      ecx, [ebp - 0x68]
005d2362  51                       push     ecx
005d2363  ff15e8114000             call     dword ptr [0x4011e8]
005d2369  50                       push     eax
005d236a  56                       push     esi
005d236b  ff5354                   call     dword ptr [ebx + 0x54]
005d236e  dbe2                     fnclex   
005d2370  85c0                     test     eax, eax
005d2372  0f8dfafeffff             jge      0x5d2272
005d2378  e9e6feffff               jmp      0x5d2263
005d237d  8b07                     mov      eax, dword ptr [edi]
005d237f  57                       push     edi
005d2380  ff9010030000             call     dword ptr [eax + 0x310]
005d2386  50                       push     eax
005d2387  8d4d94                   lea      ecx, [ebp - 0x6c]
005d238a  51                       push     ecx
005d238b  ff15e4104000             call     dword ptr [0x4010e4]
005d2391  8bd8                     mov      ebx, eax
005d2393  c785e4feffff946f4500     mov      dword ptr [ebp - 0x11c], 0x456f94
005d239d  b808000000               mov      eax, 8
005d23a2  8985dcfeffff             mov      dword ptr [ebp - 0x124], eax
005d23a8  c785f4feffff4c224500     mov      dword ptr [ebp - 0x10c], 0x45224c
005d23b2  8985ecfeffff             mov      dword ptr [ebp - 0x114], eax
005d23b8  8d95ecfeffff             lea      edx, [ebp - 0x114]
005d23be  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
005d23c4  ff1578124000             call     dword ptr [0x401278]
005d23ca  b802000000               mov      eax, 2
005d23cf  898504ffffff             mov      dword ptr [ebp - 0xfc], eax
005d23d5  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
005d23db  8b870c010000             mov      eax, dword ptr [edi + 0x10c]
005d23e1  83c020                   add      eax, 0x20
005d23e4  50                       push     eax
005d23e5  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d23eb  52                       push     edx
005d23ec  8d857cffffff             lea      eax, [ebp - 0x84]
005d23f2  50                       push     eax
005d23f3  ff15d0104000             call     dword ptr [0x4010d0]
005d23f9  50                       push     eax
005d23fa  8b870c010000             mov      eax, dword ptr [edi + 0x10c]
005d2400  83c010                   add      eax, 0x10
005d2403  50                       push     eax
005d2404  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d240a  51                       push     ecx
005d240b  ff15c0114000             call     dword ptr [0x4011c0]
005d2411  8bd0                     mov      edx, eax
005d2413  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
005d2419  ffd6                     call     esi
005d241b  6a01                     push     1
005d241d  6a01                     push     1
005d241f  8d954cffffff             lea      edx, [ebp - 0xb4]
005d2425  52                       push     edx
005d2426  8d855cffffff             lea      eax, [ebp - 0xa4]
005d242c  50                       push     eax
005d242d  8d8d3cffffff             lea      ecx, [ebp - 0xc4]
005d2433  51                       push     ecx
005d2434  ff1590104000             call     dword ptr [0x401090]
005d243a  c785d4feffffc46f4500     mov      dword ptr [ebp - 0x12c], 0x456fc4
005d2444  c785ccfeffff08000000     mov      dword ptr [ebp - 0x134], 8
005d244e  8b33                     mov      esi, dword ptr [ebx]
005d2450  8d95dcfeffff             lea      edx, [ebp - 0x124]
005d2456  52                       push     edx
005d2457  8d853cffffff             lea      eax, [ebp - 0xc4]
005d245d  50                       push     eax
005d245e  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
005d2464  51                       push     ecx
005d2465  ff15f0114000             call     dword ptr [0x4011f0]
005d246b  50                       push     eax
005d246c  8d95ccfeffff             lea      edx, [ebp - 0x134]
005d2472  52                       push     edx
005d2473  8d851cffffff             lea      eax, [ebp - 0xe4]
005d2479  50                       push     eax
005d247a  ff15f0114000             call     dword ptr [0x4011f0]
005d2480  50                       push     eax
005d2481  8d4d98                   lea      ecx, [ebp - 0x68]
005d2484  51                       push     ecx
005d2485  ff15e8114000             call     dword ptr [0x4011e8]
005d248b  50                       push     eax
005d248c  53                       push     ebx
005d248d  ff5654                   call     dword ptr [esi + 0x54]
005d2490  dbe2                     fnclex   
005d2492  85c0                     test     eax, eax
005d2494  7d0f                     jge      0x5d24a5
005d2496  6a54                     push     0x54
005d2498  68f0074500               push     0x4507f0
005d249d  53                       push     ebx
005d249e  50                       push     eax
005d249f  ff15a0104000             call     dword ptr [0x4010a0]
005d24a5  8d4d98                   lea      ecx, [ebp - 0x68]
005d24a8  ff15ec124000             call     dword ptr [0x4012ec]
005d24ae  8d4d94                   lea      ecx, [ebp - 0x6c]
005d24b1  ff15e8124000             call     dword ptr [0x4012e8]
005d24b7  8d951cffffff             lea      edx, [ebp - 0xe4]
005d24bd  52                       push     edx
005d24be  8d852cffffff             lea      eax, [ebp - 0xd4]
005d24c4  50                       push     eax
005d24c5  8d8d3cffffff             lea      ecx, [ebp - 0xc4]
005d24cb  51                       push     ecx
005d24cc  8d954cffffff             lea      edx, [ebp - 0xb4]
005d24d2  52                       push     edx
005d24d3  8d855cffffff             lea      eax, [ebp - 0xa4]
005d24d9  50                       push     eax
005d24da  6a05                     push     5
005d24dc  ff1548104000             call     dword ptr [0x401048]
005d24e2  83c418                   add      esp, 0x18
005d24e5  8b0f                     mov      ecx, dword ptr [edi]
005d24e7  57                       push     edi
005d24e8  ff9140070000             call     dword ptr [ecx + 0x740]
005d24ee  bb01000000               mov      ebx, 1
005d24f3  33f6                     xor      esi, esi
005d24f5  b808000000               mov      eax, 8
005d24fa  3bf0                     cmp      esi, eax
005d24fc  0f8ff8040000             jg       0x5d29fa
005d2502  8bc6                     mov      eax, esi
005d2504  c1e004                   shl      eax, 4
005d2507  8b970c010000             mov      edx, dword ptr [edi + 0x10c]
005d250d  03d0                     add      edx, eax
005d250f  8b8f44010000             mov      ecx, dword ptr [edi + 0x144]
005d2515  03c8                     add      ecx, eax
005d2517  ff158c124000             call     dword ptr [0x40128c]
005d251d  03f3                     add      esi, ebx
005d251f  ebd4                     jmp      0x5d24f5
005d2521  8b7508                   mov      esi, dword ptr [ebp + 8]
005d2524  8b8628010000             mov      eax, dword ptr [esi + 0x128]
005d252a  66833800                 cmp      word ptr [eax], 0
005d252e  7427                     je       0x5d2557
005d2530  bad86f4500               mov      edx, 0x456fd8
005d2535  8d4de0                   lea      ecx, [ebp - 0x20]
005d2538  ff152c124000             call     dword ptr [0x40122c]
005d253e  8b9644010000             mov      edx, dword ptr [esi + 0x144]
005d2544  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d254a  8b1d8c124000             mov      ebx, dword ptr [0x40128c]
005d2550  ffd3                     call     ebx
005d2552  e9a3010000               jmp      0x5d26fa
005d2557  6683780200               cmp      word ptr [eax + 2], 0
005d255c  742d                     je       0x5d258b
005d255e  ba0c704500               mov      edx, 0x45700c
005d2563  8d4de0                   lea      ecx, [ebp - 0x20]
005d2566  ff152c124000             call     dword ptr [0x40122c]
005d256c  8b9644010000             mov      edx, dword ptr [esi + 0x144]
005d2572  83c210                   add      edx, 0x10
005d2575  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d257b  83c110                   add      ecx, 0x10
005d257e  8b1d8c124000             mov      ebx, dword ptr [0x40128c]
005d2584  ffd3                     call     ebx
005d2586  e96f010000               jmp      0x5d26fa
005d258b  6683780400               cmp      word ptr [eax + 4], 0
005d2590  742d                     je       0x5d25bf
005d2592  badc714500               mov      edx, 0x4571dc
005d2597  8d4de0                   lea      ecx, [ebp - 0x20]
005d259a  ff152c124000             call     dword ptr [0x40122c]
005d25a0  8b9644010000             mov      edx, dword ptr [esi + 0x144]
005d25a6  83c220                   add      edx, 0x20
005d25a9  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d25af  83c120                   add      ecx, 0x20
005d25b2  8b1d8c124000             mov      ebx, dword ptr [0x40128c]
005d25b8  ffd3                     call     ebx
005d25ba  e93b010000               jmp      0x5d26fa
005d25bf  6683780600               cmp      word ptr [eax + 6], 0
005d25c4  742d                     je       0x5d25f3
005d25c6  ba38724500               mov      edx, 0x457238
005d25cb  8d4de0                   lea      ecx, [ebp - 0x20]
005d25ce  ff152c124000             call     dword ptr [0x40122c]
005d25d4  8b9644010000             mov      edx, dword ptr [esi + 0x144]
005d25da  83c230                   add      edx, 0x30
005d25dd  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d25e3  83c130                   add      ecx, 0x30
005d25e6  8b1d8c124000             mov      ebx, dword ptr [0x40128c]
005d25ec  ffd3                     call     ebx
005d25ee  e907010000               jmp      0x5d26fa
005d25f3  6683780800               cmp      word ptr [eax + 8], 0
005d25f8  742d                     je       0x5d2627
005d25fa  ba70724500               mov      edx, 0x457270
005d25ff  8d4de0                   lea      ecx, [ebp - 0x20]
005d2602  ff152c124000             call     dword ptr [0x40122c]
005d2608  8b9644010000             mov      edx, dword ptr [esi + 0x144]
005d260e  83c240                   add      edx, 0x40
005d2611  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d2617  83c140                   add      ecx, 0x40
005d261a  8b1d8c124000             mov      ebx, dword ptr [0x40128c]
005d2620  ffd3                     call     ebx
005d2622  e9d3000000               jmp      0x5d26fa
005d2627  6683780a00               cmp      word ptr [eax + 0xa], 0
005d262c  742d                     je       0x5d265b
005d262e  baa8724500               mov      edx, 0x4572a8
005d2633  8d4de0                   lea      ecx, [ebp - 0x20]
005d2636  ff152c124000             call     dword ptr [0x40122c]
005d263c  8b9644010000             mov      edx, dword ptr [esi + 0x144]
005d2642  83c250                   add      edx, 0x50
005d2645  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d264b  83c150                   add      ecx, 0x50
005d264e  8b1d8c124000             mov      ebx, dword ptr [0x40128c]
005d2654  ffd3                     call     ebx
005d2656  e99f000000               jmp      0x5d26fa
005d265b  6683780c00               cmp      word ptr [eax + 0xc], 0
005d2660  742a                     je       0x5d268c
005d2662  bae0724500               mov      edx, 0x4572e0
005d2667  8d4de0                   lea      ecx, [ebp - 0x20]
005d266a  ff152c124000             call     dword ptr [0x40122c]
005d2670  8b9644010000             mov      edx, dword ptr [esi + 0x144]
005d2676  83c260                   add      edx, 0x60
005d2679  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d267f  83c160                   add      ecx, 0x60
005d2682  8b1d8c124000             mov      ebx, dword ptr [0x40128c]
005d2688  ffd3                     call     ebx
005d268a  eb6e                     jmp      0x5d26fa
005d268c  6683780e00               cmp      word ptr [eax + 0xe], 0
005d2691  742a                     je       0x5d26bd
005d2693  ba14734500               mov      edx, 0x457314
005d2698  8d4de0                   lea      ecx, [ebp - 0x20]
005d269b  ff152c124000             call     dword ptr [0x40122c]
005d26a1  8b9644010000             mov      edx, dword ptr [esi + 0x144]
005d26a7  83c270                   add      edx, 0x70
005d26aa  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d26b0  83c170                   add      ecx, 0x70
005d26b3  8b1d8c124000             mov      ebx, dword ptr [0x40128c]
005d26b9  ffd3                     call     ebx
005d26bb  eb3d                     jmp      0x5d26fa
005d26bd  6683781000               cmp      word ptr [eax + 0x10], 0
005d26c2  7430                     je       0x5d26f4
005d26c4  ba4c734500               mov      edx, 0x45734c
005d26c9  8d4de0                   lea      ecx, [ebp - 0x20]
005d26cc  ff152c124000             call     dword ptr [0x40122c]
005d26d2  8b9644010000             mov      edx, dword ptr [esi + 0x144]
005d26d8  81c280000000             add      edx, 0x80
005d26de  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d26e4  81c180000000             add      ecx, 0x80
005d26ea  8b1d8c124000             mov      ebx, dword ptr [0x40128c]
005d26f0  ffd3                     call     ebx
005d26f2  eb06                     jmp      0x5d26fa
005d26f4  8b1d8c124000             mov      ebx, dword ptr [0x40128c]
005d26fa  8b55e0                   mov      edx, dword ptr [ebp - 0x20]
005d26fd  52                       push     edx
005d26fe  6884734500               push     0x457384
005d2703  ff1584104000             call     dword ptr [0x401084]
005d2709  8bd0                     mov      edx, eax
005d270b  8d4de0                   lea      ecx, [ebp - 0x20]
005d270e  ff15a8124000             call     dword ptr [0x4012a8]
005d2714  b904000280               mov      ecx, 0x80020004
005d2719  898d64ffffff             mov      dword ptr [ebp - 0x9c], ecx
005d271f  b80a000000               mov      eax, 0xa
005d2724  89855cffffff             mov      dword ptr [ebp - 0xa4], eax
005d272a  898d74ffffff             mov      dword ptr [ebp - 0x8c], ecx
005d2730  89856cffffff             mov      dword ptr [ebp - 0x94], eax
005d2736  c785f4feffffcc734500     mov      dword ptr [ebp - 0x10c], 0x4573cc
005d2740  c785ecfeffff08000000     mov      dword ptr [ebp - 0x114], 8
005d274a  8d95ecfeffff             lea      edx, [ebp - 0x114]
005d2750  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d2756  ff1578124000             call     dword ptr [0x401278]
005d275c  8d45e0                   lea      eax, [ebp - 0x20]
005d275f  898504ffffff             mov      dword ptr [ebp - 0xfc], eax
005d2765  c785fcfeffff08400000     mov      dword ptr [ebp - 0x104], 0x4008
005d276f  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
005d2775  51                       push     ecx
005d2776  8d956cffffff             lea      edx, [ebp - 0x94]
005d277c  52                       push     edx
005d277d  8d857cffffff             lea      eax, [ebp - 0x84]
005d2783  50                       push     eax
005d2784  6a30                     push     0x30
005d2786  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
005d278c  51                       push     ecx
005d278d  ff15dc104000             call     dword ptr [0x4010dc]
005d2793  8d955cffffff             lea      edx, [ebp - 0xa4]
005d2799  52                       push     edx
005d279a  8d856cffffff             lea      eax, [ebp - 0x94]
005d27a0  50                       push     eax
005d27a1  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d27a7  51                       push     ecx
005d27a8  6a03                     push     3
005d27aa  ff1548104000             call     dword ptr [0x401048]
005d27b0  83c410                   add      esp, 0x10
005d27b3  c78504ffffffffffffff     mov      dword ptr [ebp - 0xfc], 0xffffffff
005d27bd  c785fcfeffff0b000000     mov      dword ptr [ebp - 0x104], 0xb
005d27c7  8d95fcfeffff             lea      edx, [ebp - 0x104]
005d27cd  b908731801               mov      ecx, 0x1187308
005d27d2  ff1518104000             call     dword ptr [0x401018]
005d27d8  66837e5800               cmp      word ptr [esi + 0x58], 0
005d27dd  8b16                     mov      edx, dword ptr [esi]
005d27df  56                       push     esi
005d27e0  0f84a5000000             je       0x5d288b
005d27e6  ff9208030000             call     dword ptr [edx + 0x308]
005d27ec  50                       push     eax
005d27ed  8d4590                   lea      eax, [ebp - 0x70]
005d27f0  50                       push     eax
005d27f1  ff15e4104000             call     dword ptr [0x4010e4]
005d27f7  8bf8                     mov      edi, eax
005d27f9  89bdbcfeffff             mov      dword ptr [ebp - 0x144], edi
005d27ff  8b0e                     mov      ecx, dword ptr [esi]
005d2801  8d5594                   lea      edx, [ebp - 0x6c]
005d2804  52                       push     edx
005d2805  56                       push     esi
005d2806  ff91e8010000             call     dword ptr [ecx + 0x1e8]
005d280c  dbe2                     fnclex   
005d280e  85c0                     test     eax, eax
005d2810  7d12                     jge      0x5d2824
005d2812  68e8010000               push     0x1e8
005d2817  68e46b4500               push     0x456be4
005d281c  56                       push     esi
005d281d  50                       push     eax
005d281e  ff15a0104000             call     dword ptr [0x4010a0]
005d2824  8b3f                     mov      edi, dword ptr [edi]
005d2826  8d458c                   lea      eax, [ebp - 0x74]
005d2829  50                       push     eax
005d282a  6a00                     push     0
005d282c  68c4714500               push     0x4571c4
005d2831  8b4d94                   mov      ecx, dword ptr [ebp - 0x6c]
005d2834  51                       push     ecx
005d2835  8d957cffffff             lea      edx, [ebp - 0x84]
005d283b  52                       push     edx
005d283c  ff1598124000             call     dword ptr [0x401298]
005d2842  83c410                   add      esp, 0x10
005d2845  50                       push     eax
005d2846  ff15f8114000             call     dword ptr [0x4011f8]
005d284c  50                       push     eax
005d284d  8bc7                     mov      eax, edi
005d284f  8bbdbcfeffff             mov      edi, dword ptr [ebp - 0x144]
005d2855  57                       push     edi
005d2856  ff5040                   call     dword ptr [eax + 0x40]
005d2859  dbe2                     fnclex   
005d285b  85c0                     test     eax, eax
005d285d  7d0f                     jge      0x5d286e
005d285f  6a40                     push     0x40
005d2861  6868214500               push     0x452168
005d2866  57                       push     edi
005d2867  50                       push     eax
005d2868  ff15a0104000             call     dword ptr [0x4010a0]
005d286e  8b458c                   mov      eax, dword ptr [ebp - 0x74]
005d2871  8bf8                     mov      edi, eax
005d2873  8b08                     mov      ecx, dword ptr [eax]
005d2875  50                       push     eax
005d2876  ff9124010000             call     dword ptr [ecx + 0x124]
005d287c  dbe2                     fnclex   
005d287e  85c0                     test     eax, eax
005d2880  0f8ddc000000             jge      0x5d2962
005d2886  e9c5000000               jmp      0x5d2950
005d288b  ff9208030000             call     dword ptr [edx + 0x308]
005d2891  50                       push     eax
005d2892  8d4590                   lea      eax, [ebp - 0x70]
005d2895  50                       push     eax
005d2896  ff15e4104000             call     dword ptr [0x4010e4]
005d289c  8bf8                     mov      edi, eax
005d289e  89bdbcfeffff             mov      dword ptr [ebp - 0x144], edi
005d28a4  8b0e                     mov      ecx, dword ptr [esi]
005d28a6  8d5594                   lea      edx, [ebp - 0x6c]
005d28a9  52                       push     edx
005d28aa  56                       push     esi
005d28ab  ff91e8010000             call     dword ptr [ecx + 0x1e8]
005d28b1  dbe2                     fnclex   
005d28b3  85c0                     test     eax, eax
005d28b5  7d12                     jge      0x5d28c9
005d28b7  68e8010000               push     0x1e8
005d28bc  68e46b4500               push     0x456be4
005d28c1  56                       push     esi
005d28c2  50                       push     eax
005d28c3  ff15a0104000             call     dword ptr [0x4010a0]
005d28c9  c78504ffffff01000000     mov      dword ptr [ebp - 0xfc], 1
005d28d3  c785fcfeffff02000000     mov      dword ptr [ebp - 0x104], 2
005d28dd  8b3f                     mov      edi, dword ptr [edi]
005d28df  8d458c                   lea      eax, [ebp - 0x74]
005d28e2  50                       push     eax
005d28e3  6a00                     push     0
005d28e5  68c4714500               push     0x4571c4
005d28ea  8b4d94                   mov      ecx, dword ptr [ebp - 0x6c]
005d28ed  51                       push     ecx
005d28ee  8d957cffffff             lea      edx, [ebp - 0x84]
005d28f4  52                       push     edx
005d28f5  ff1598124000             call     dword ptr [0x401298]
005d28fb  83c410                   add      esp, 0x10
005d28fe  50                       push     eax
005d28ff  8d85fcfeffff             lea      eax, [ebp - 0x104]
005d2905  50                       push     eax
005d2906  8d8d6cffffff             lea      ecx, [ebp - 0x94]
005d290c  51                       push     ecx
005d290d  ff1504104000             call     dword ptr [0x401004]
005d2913  50                       push     eax
005d2914  ff15f8114000             call     dword ptr [0x4011f8]
005d291a  50                       push     eax
005d291b  8bd7                     mov      edx, edi
005d291d  8bbdbcfeffff             mov      edi, dword ptr [ebp - 0x144]
005d2923  57                       push     edi
005d2924  ff5240                   call     dword ptr [edx + 0x40]
005d2927  dbe2                     fnclex   
005d2929  85c0                     test     eax, eax
005d292b  7d0f                     jge      0x5d293c
005d292d  6a40                     push     0x40
005d292f  6868214500               push     0x452168
005d2934  57                       push     edi
005d2935  50                       push     eax
005d2936  ff15a0104000             call     dword ptr [0x4010a0]
005d293c  8b458c                   mov      eax, dword ptr [ebp - 0x74]
005d293f  8bf8                     mov      edi, eax
005d2941  8b08                     mov      ecx, dword ptr [eax]
005d2943  50                       push     eax
005d2944  ff9124010000             call     dword ptr [ecx + 0x124]
005d294a  dbe2                     fnclex   
005d294c  85c0                     test     eax, eax
005d294e  7d12                     jge      0x5d2962
005d2950  6824010000               push     0x124
005d2955  6878214500               push     0x452178
005d295a  57                       push     edi
005d295b  50                       push     eax
005d295c  ff15a0104000             call     dword ptr [0x4010a0]
005d2962  8d558c                   lea      edx, [ebp - 0x74]
005d2965  52                       push     edx
005d2966  8d4590                   lea      eax, [ebp - 0x70]
005d2969  50                       push     eax
005d296a  8d4d94                   lea      ecx, [ebp - 0x6c]
005d296d  51                       push     ecx
005d296e  6a03                     push     3
005d2970  ff1560104000             call     dword ptr [0x401060]
005d2976  83c410                   add      esp, 0x10
005d2979  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d297f  ff1524104000             call     dword ptr [0x401024]
005d2985  33ff                     xor      edi, edi
005d2987  66897e58                 mov      word ptr [esi + 0x58], di
005d298b  c78598feffff08000000     mov      dword ptr [ebp - 0x168], 8
005d2995  3bbd98feffff             cmp      edi, dword ptr [ebp - 0x168]
005d299b  7f20                     jg       0x5d29bd
005d299d  8bc7                     mov      eax, edi
005d299f  c1e004                   shl      eax, 4
005d29a2  8b9644010000             mov      edx, dword ptr [esi + 0x144]
005d29a8  03d0                     add      edx, eax
005d29aa  8b8e0c010000             mov      ecx, dword ptr [esi + 0x10c]
005d29b0  03c8                     add      ecx, eax
005d29b2  ffd3                     call     ebx
005d29b4  b801000000               mov      eax, 1
005d29b9  03f8                     add      edi, eax
005d29bb  ebd8                     jmp      0x5d2995
005d29bd  c78594feffff01000000     mov      dword ptr [ebp - 0x16c], 1
005d29c7  33ff                     xor      edi, edi
005d29c9  b807000000               mov      eax, 7
005d29ce  3bf8                     cmp      edi, eax
005d29d0  7f1f                     jg       0x5d29f1
005d29d2  8bc7                     mov      eax, edi
005d29d4  c1e004                   shl      eax, 4
005d29d7  8b9698010000             mov      edx, dword ptr [esi + 0x198]
005d29dd  03d0                     add      edx, eax
005d29df  8b8e60010000             mov      ecx, dword ptr [esi + 0x160]
005d29e5  03c8                     add      ecx, eax
005d29e7  ffd3                     call     ebx
005d29e9  03bd94feffff             add      edi, dword ptr [ebp - 0x16c]
005d29ef  ebd8                     jmp      0x5d29c9
005d29f1  8b16                     mov      edx, dword ptr [esi]
005d29f3  56                       push     esi
005d29f4  ff923c070000             call     dword ptr [edx + 0x73c]
005d29fa  ff15d4104000             call     dword ptr [0x4010d4]
005d2a00  9b                       wait     
005d2a01  688d2a5d00               push     0x5d2a8d
005d2a06  eb61                     jmp      0x5d2a69
005d2a08  8d4d98                   lea      ecx, [ebp - 0x68]
005d2a0b  ff15ec124000             call     dword ptr [0x4012ec]
005d2a11  8d458c                   lea      eax, [ebp - 0x74]
005d2a14  50                       push     eax
005d2a15  8d4d90                   lea      ecx, [ebp - 0x70]
005d2a18  51                       push     ecx
005d2a19  8d5594                   lea      edx, [ebp - 0x6c]
005d2a1c  52                       push     edx
005d2a1d  6a03                     push     3
005d2a1f  ff1560104000             call     dword ptr [0x401060]
005d2a25  8d850cffffff             lea      eax, [ebp - 0xf4]
005d2a2b  50                       push     eax
005d2a2c  8d8d1cffffff             lea      ecx, [ebp - 0xe4]
005d2a32  51                       push     ecx
005d2a33  8d952cffffff             lea      edx, [ebp - 0xd4]
005d2a39  52                       push     edx
005d2a3a  8d853cffffff             lea      eax, [ebp - 0xc4]
005d2a40  50                       push     eax
005d2a41  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
005d2a47  51                       push     ecx
005d2a48  8d955cffffff             lea      edx, [ebp - 0xa4]
005d2a4e  52                       push     edx
005d2a4f  8d856cffffff             lea      eax, [ebp - 0x94]
005d2a55  50                       push     eax
005d2a56  8d8d7cffffff             lea      ecx, [ebp - 0x84]
005d2a5c  51                       push     ecx
005d2a5d  6a08                     push     8
005d2a5f  ff1548104000             call     dword ptr [0x401048]
005d2a65  83c434                   add      esp, 0x34
005d2a68  c3                       ret      
005d2a69  8d4de0                   lea      ecx, [ebp - 0x20]
005d2a6c  ff15ec124000             call     dword ptr [0x4012ec]
005d2a72  8d4dcc                   lea      ecx, [ebp - 0x34]
005d2a75  8b3524104000             mov      esi, dword ptr [0x401024]
005d2a7b  ffd6                     call     esi
005d2a7d  8d4dbc                   lea      ecx, [ebp - 0x44]
005d2a80  ffd6                     call     esi
005d2a82  8d4dac                   lea      ecx, [ebp - 0x54]
005d2a85  ffd6                     call     esi
005d2a87  8d4d9c                   lea      ecx, [ebp - 0x64]
005d2a8a  ffd6                     call     esi
005d2a8c  c3                       ret      
005d2a8d  33c0                     xor      eax, eax
005d2a8f  8b4de4                   mov      ecx, dword ptr [ebp - 0x1c]
005d2a92  64890d00000000           mov      dword ptr fs:[0], ecx
005d2a99  5f                       pop      edi
005d2a9a  5e                       pop      esi
005d2a9b  5b                       pop      ebx
005d2a9c  8be5                     mov      esp, ebp
005d2a9e  5d                       pop      ebp
005d2a9f  c20400                   ret      4
