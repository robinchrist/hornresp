0111b4a0  55                       push     ebp
0111b4a1  8bec                     mov      ebp, esp
0111b4a3  83ec08                   sub      esp, 8
0111b4a6  6886714100               push     0x417186
0111b4ab  64a100000000             mov      eax, dword ptr fs:[0]
0111b4b1  50                       push     eax
0111b4b2  64892500000000           mov      dword ptr fs:[0], esp
0111b4b9  81ecb8000000             sub      esp, 0xb8
0111b4bf  53                       push     ebx
0111b4c0  56                       push     esi
0111b4c1  57                       push     edi
0111b4c2  8965f8                   mov      dword ptr [ebp - 8], esp
0111b4c5  c745fcc06d4100           mov      dword ptr [ebp - 4], 0x416dc0
0111b4cc  8b4d18                   mov      ecx, dword ptr [ebp + 0x18]
0111b4cf  33c0                     xor      eax, eax
0111b4d1  bb01000000               mov      ebx, 1
0111b4d6  be02000000               mov      esi, 2
0111b4db  8d956cffffff             lea      edx, [ebp - 0x94]
0111b4e1  8945e0                   mov      dword ptr [ebp - 0x20], eax
0111b4e4  8945d0                   mov      dword ptr [ebp - 0x30], eax
0111b4e7  8945bc                   mov      dword ptr [ebp - 0x44], eax
0111b4ea  8945ac                   mov      dword ptr [ebp - 0x54], eax
0111b4ed  89459c                   mov      dword ptr [ebp - 0x64], eax
0111b4f0  89458c                   mov      dword ptr [ebp - 0x74], eax
0111b4f3  89857cffffff             mov      dword ptr [ebp - 0x84], eax
0111b4f9  89855cffffff             mov      dword ptr [ebp - 0xa4], eax
0111b4ff  89854cffffff             mov      dword ptr [ebp - 0xb4], eax
0111b505  899d74ffffff             mov      dword ptr [ebp - 0x8c], ebx
0111b50b  89b56cffffff             mov      dword ptr [ebp - 0x94], esi
0111b511  ff1520114000             call     dword ptr [0x401120]
0111b517  8b4514                   mov      eax, dword ptr [ebp + 0x14]
0111b51a  89b56cffffff             mov      dword ptr [ebp - 0x94], esi
0111b520  899d74ffffff             mov      dword ptr [ebp - 0x8c], ebx
0111b526  8b3d18104000             mov      edi, dword ptr [0x401018]
0111b52c  8b30                     mov      esi, dword ptr [eax]
0111b52e  8d956cffffff             lea      edx, [ebp - 0x94]
0111b534  8b4e14                   mov      ecx, dword ptr [esi + 0x14]
0111b537  c1e104                   shl      ecx, 4
0111b53a  8bc1                     mov      eax, ecx
0111b53c  8b4e0c                   mov      ecx, dword ptr [esi + 0xc]
0111b53f  2bc8                     sub      ecx, eax
0111b541  ffd7                     call     edi
0111b543  8b0d78751801             mov      ecx, dword ptr [0x1187578]
0111b549  898d44ffffff             mov      dword ptr [ebp - 0xbc], ecx
0111b54f  8b8544ffffff             mov      eax, dword ptr [ebp - 0xbc]
0111b555  895dcc                   mov      dword ptr [ebp - 0x34], ebx
0111b558  3bd8                     cmp      ebx, eax
0111b55a  0f8fd6000000             jg       0x111b636
0111b560  db45cc                   fild     dword ptr [ebp - 0x34]
0111b563  8d956cffffff             lea      edx, [ebp - 0x94]
0111b569  8d4de0                   lea      ecx, [ebp - 0x20]
0111b56c  c7856cffffff05000000     mov      dword ptr [ebp - 0x94], 5
0111b576  833d0070180100           cmp      dword ptr [0x1187000], 0
0111b57d  7508                     jne      0x111b587
0111b57f  dc35d0794000             fdiv     qword ptr [0x4079d0]
0111b585  eb11                     jmp      0x111b598
0111b587  ff35d4794000             push     dword ptr [0x4079d4]
0111b58d  ff35d0794000             push     dword ptr [0x4079d0]
0111b593  e80cbc2fff               call     0x4171a4
0111b598  dc0d60771801             fmul     qword ptr [0x1187760]
0111b59e  d9ff                     fcos     
0111b5a0  dd9d74ffffff             fstp     qword ptr [ebp - 0x8c]
0111b5a6  ffd7                     call     edi
0111b5a8  8d55e0                   lea      edx, [ebp - 0x20]
0111b5ab  8d45bc                   lea      eax, [ebp - 0x44]
0111b5ae  52                       push     edx
0111b5af  50                       push     eax
0111b5b0  ff153c114000             call     dword ptr [0x40113c]
0111b5b6  8bd0                     mov      edx, eax
0111b5b8  8b4614                   mov      eax, dword ptr [esi + 0x14]
0111b5bb  8bcb                     mov      ecx, ebx
0111b5bd  2bc8                     sub      ecx, eax
0111b5bf  8b460c                   mov      eax, dword ptr [esi + 0xc]
0111b5c2  c1e104                   shl      ecx, 4
0111b5c5  03c8                     add      ecx, eax
0111b5c7  ffd7                     call     edi
0111b5c9  c78574ffffff01000000     mov      dword ptr [ebp - 0x8c], 1
0111b5d3  c7856cffffff02800000     mov      dword ptr [ebp - 0x94], 0x8002
0111b5dd  8b4614                   mov      eax, dword ptr [esi + 0x14]
0111b5e0  8bcb                     mov      ecx, ebx
0111b5e2  2bc8                     sub      ecx, eax
0111b5e4  8b460c                   mov      eax, dword ptr [esi + 0xc]
0111b5e7  c1e104                   shl      ecx, 4
0111b5ea  03c8                     add      ecx, eax
0111b5ec  8d956cffffff             lea      edx, [ebp - 0x94]
0111b5f2  51                       push     ecx
0111b5f3  52                       push     edx
0111b5f4  ff1500104000             call     dword ptr [0x401000]
0111b5fa  6685c0                   test     ax, ax
0111b5fd  742b                     je       0x111b62a
0111b5ff  c78574ffffff01000000     mov      dword ptr [ebp - 0x8c], 1
0111b609  c7856cffffff02000000     mov      dword ptr [ebp - 0x94], 2
0111b613  8b4614                   mov      eax, dword ptr [esi + 0x14]
0111b616  8bcb                     mov      ecx, ebx
0111b618  2bc8                     sub      ecx, eax
0111b61a  8b460c                   mov      eax, dword ptr [esi + 0xc]
0111b61d  c1e104                   shl      ecx, 4
0111b620  8d956cffffff             lea      edx, [ebp - 0x94]
0111b626  03c8                     add      ecx, eax
0111b628  ffd7                     call     edi
0111b62a  b801000000               mov      eax, 1
0111b62f  03d8                     add      ebx, eax
0111b631  e919ffffff               jmp      0x111b54f
0111b636  a178751801               mov      eax, dword ptr [0x1187578]
0111b63b  8b0d70741801             mov      ecx, dword ptr [0x1187470]
0111b641  89853cffffff             mov      dword ptr [ebp - 0xc4], eax
0111b647  898d40ffffff             mov      dword ptr [ebp - 0xc0], ecx
0111b64d  bb01000000               mov      ebx, 1
0111b652  8b8540ffffff             mov      eax, dword ptr [ebp - 0xc0]
0111b658  8b8d3cffffff             mov      ecx, dword ptr [ebp - 0xc4]
0111b65e  c1f81f                   sar      eax, 0x1f
0111b661  8bd0                     mov      edx, eax
0111b663  33c3                     xor      eax, ebx
0111b665  33d1                     xor      edx, ecx
0111b667  895dcc                   mov      dword ptr [ebp - 0x34], ebx
0111b66a  3bc2                     cmp      eax, edx
0111b66c  0f8fb3000000             jg       0x111b725
0111b672  db45cc                   fild     dword ptr [ebp - 0x34]
0111b675  b802000000               mov      eax, 2
0111b67a  8d55d0                   lea      edx, [ebp - 0x30]
0111b67d  898574ffffff             mov      dword ptr [ebp - 0x8c], eax
0111b683  89856cffffff             mov      dword ptr [ebp - 0x94], eax
0111b689  833d0070180100           cmp      dword ptr [0x1187000], 0
0111b690  7508                     jne      0x111b69a
0111b692  dc35d0794000             fdiv     qword ptr [0x4079d0]
0111b698  eb11                     jmp      0x111b6ab
0111b69a  ff35d4794000             push     dword ptr [0x4079d4]
0111b6a0  ff35d0794000             push     dword ptr [0x4079d0]
0111b6a6  e8f9ba2fff               call     0x4171a4
0111b6ab  c7855cffffff05000000     mov      dword ptr [ebp - 0xa4], 5
0111b6b5  52                       push     edx
0111b6b6  8bd3                     mov      edx, ebx
0111b6b8  dc0d60771801             fmul     qword ptr [0x1187760]
0111b6be  d9fe                     fsin     
0111b6c0  dd9d64ffffff             fstp     qword ptr [ebp - 0x9c]
0111b6c6  8b4614                   mov      eax, dword ptr [esi + 0x14]
0111b6c9  8b4e0c                   mov      ecx, dword ptr [esi + 0xc]
0111b6cc  2bd0                     sub      edx, eax
0111b6ce  c1e204                   shl      edx, 4
0111b6d1  c1e004                   shl      eax, 4
0111b6d4  03d1                     add      edx, ecx
0111b6d6  2bc8                     sub      ecx, eax
0111b6d8  52                       push     edx
0111b6d9  8d45bc                   lea      eax, [ebp - 0x44]
0111b6dc  51                       push     ecx
0111b6dd  50                       push     eax
0111b6de  ff15c0114000             call     dword ptr [0x4011c0]
0111b6e4  8d8d6cffffff             lea      ecx, [ebp - 0x94]
0111b6ea  50                       push     eax
0111b6eb  8d55ac                   lea      edx, [ebp - 0x54]
0111b6ee  51                       push     ecx
0111b6ef  52                       push     edx
0111b6f0  ff15d0104000             call     dword ptr [0x4010d0]
0111b6f6  50                       push     eax
0111b6f7  8d855cffffff             lea      eax, [ebp - 0xa4]
0111b6fd  8d4d9c                   lea      ecx, [ebp - 0x64]
0111b700  50                       push     eax
0111b701  51                       push     ecx
0111b702  ff15a0114000             call     dword ptr [0x4011a0]
0111b708  8d558c                   lea      edx, [ebp - 0x74]
0111b70b  50                       push     eax
0111b70c  52                       push     edx
0111b70d  ff1570124000             call     dword ptr [0x401270]
0111b713  8bd0                     mov      edx, eax
0111b715  8d4dd0                   lea      ecx, [ebp - 0x30]
0111b718  ffd7                     call     edi
0111b71a  039d40ffffff             add      ebx, dword ptr [ebp - 0xc0]
0111b720  e92dffffff               jmp      0x111b652
0111b725  db0570741801             fild     dword ptr [0x1187470]
0111b72b  b805000000               mov      eax, 5
0111b730  8b1da0114000             mov      ebx, dword ptr [0x4011a0]
0111b736  89855cffffff             mov      dword ptr [ebp - 0xa4], eax
0111b73c  89856cffffff             mov      dword ptr [ebp - 0x94], eax
0111b742  833d0070180100           cmp      dword ptr [0x1187000], 0
0111b749  7508                     jne      0x111b753
0111b74b  dc3db05c4100             fdivr    qword ptr [0x415cb0]
0111b751  eb11                     jmp      0x111b764
0111b753  ff35b45c4100             push     dword ptr [0x415cb4]
0111b759  ff35b05c4100             push     dword ptr [0x415cb0]
0111b75f  e85eba2fff               call     0x4171c2
0111b764  8d855cffffff             lea      eax, [ebp - 0xa4]
0111b76a  8d8d6cffffff             lea      ecx, [ebp - 0x94]
0111b770  50                       push     eax
0111b771  8d55d0                   lea      edx, [ebp - 0x30]
0111b774  51                       push     ecx
0111b775  8d45bc                   lea      eax, [ebp - 0x44]
0111b778  52                       push     edx
0111b779  50                       push     eax
0111b77a  dd9d64ffffff             fstp     qword ptr [ebp - 0x9c]
0111b780  dd0560771801             fld      qword ptr [0x1187760]
0111b786  dcc0                     fadd     st(0), st(0)
0111b788  dd9d74ffffff             fstp     qword ptr [ebp - 0x8c]
0111b78e  ffd3                     call     ebx
0111b790  8d4dac                   lea      ecx, [ebp - 0x54]
0111b793  50                       push     eax
0111b794  51                       push     ecx
0111b795  ff15c0114000             call     dword ptr [0x4011c0]
0111b79b  8bd0                     mov      edx, eax
0111b79d  8d4dd0                   lea      ecx, [ebp - 0x30]
0111b7a0  ffd7                     call     edi
0111b7a2  8d55d0                   lea      edx, [ebp - 0x30]
0111b7a5  8d45bc                   lea      eax, [ebp - 0x44]
0111b7a8  52                       push     edx
0111b7a9  50                       push     eax
0111b7aa  c78574ffffff0a000000     mov      dword ptr [ebp - 0x8c], 0xa
0111b7b4  c7856cffffff02000000     mov      dword ptr [ebp - 0x94], 2
0111b7be  e81d6ef9ff               call     0x10b25e0
0111b7c3  8d8d6cffffff             lea      ecx, [ebp - 0x94]
0111b7c9  8d55bc                   lea      edx, [ebp - 0x44]
0111b7cc  51                       push     ecx
0111b7cd  8d45ac                   lea      eax, [ebp - 0x54]
0111b7d0  52                       push     edx
0111b7d1  50                       push     eax
0111b7d2  ffd3                     call     ebx
0111b7d4  8b4d10                   mov      ecx, dword ptr [ebp + 0x10]
0111b7d7  8bd0                     mov      edx, eax
0111b7d9  ff1520114000             call     dword ptr [0x401120]
0111b7df  8d4dbc                   lea      ecx, [ebp - 0x44]
0111b7e2  ff1524104000             call     dword ptr [0x401024]
0111b7e8  8b550c                   mov      edx, dword ptr [ebp + 0xc]
0111b7eb  c78564ffffff14000000     mov      dword ptr [ebp - 0x9c], 0x14
0111b7f5  c7855cffffff02000000     mov      dword ptr [ebp - 0xa4], 2
0111b7ff  8b5e14                   mov      ebx, dword ptr [esi + 0x14]
0111b802  8b760c                   mov      esi, dword ptr [esi + 0xc]
0111b805  8d8d6cffffff             lea      ecx, [ebp - 0x94]
0111b80b  ff1520104000             call     dword ptr [0x401020]
0111b811  50                       push     eax
0111b812  ff1560124000             call     dword ptr [0x401260]
0111b818  2bc3                     sub      eax, ebx
0111b81a  8d4dbc                   lea      ecx, [ebp - 0x44]
0111b81d  c1e004                   shl      eax, 4
0111b820  c1e304                   shl      ebx, 4
0111b823  03c6                     add      eax, esi
0111b825  2bf3                     sub      esi, ebx
0111b827  50                       push     eax
0111b828  56                       push     esi
0111b829  51                       push     ecx
0111b82a  ff15c0114000             call     dword ptr [0x4011c0]
0111b830  8bd0                     mov      edx, eax
0111b832  8d4dac                   lea      ecx, [ebp - 0x54]
0111b835  ffd7                     call     edi
0111b837  8d55ac                   lea      edx, [ebp - 0x54]
0111b83a  8d459c                   lea      eax, [ebp - 0x64]
0111b83d  52                       push     edx
0111b83e  50                       push     eax
0111b83f  e89c6df9ff               call     0x10b25e0
0111b844  8b7510                   mov      esi, dword ptr [ebp + 0x10]
0111b847  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
0111b84d  8bd6                     mov      edx, esi
0111b84f  ff1520104000             call     dword ptr [0x401020]
0111b855  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
0111b85b  50                       push     eax
0111b85c  51                       push     ecx
0111b85d  8d559c                   lea      edx, [ebp - 0x64]
0111b860  8d458c                   lea      eax, [ebp - 0x74]
0111b863  52                       push     edx
0111b864  50                       push     eax
0111b865  ff15a0114000             call     dword ptr [0x4011a0]
0111b86b  8d8d7cffffff             lea      ecx, [ebp - 0x84]
0111b871  50                       push     eax
0111b872  51                       push     ecx
0111b873  ff1570124000             call     dword ptr [0x401270]
0111b879  8bd0                     mov      edx, eax
0111b87b  8bce                     mov      ecx, esi
0111b87d  ff1520114000             call     dword ptr [0x401120]
0111b883  8d559c                   lea      edx, [ebp - 0x64]
0111b886  8d45ac                   lea      eax, [ebp - 0x54]
0111b889  52                       push     edx
0111b88a  50                       push     eax
0111b88b  6a02                     push     2
0111b88d  ff1548104000             call     dword ptr [0x401048]
0111b893  83c40c                   add      esp, 0xc
0111b896  9b                       wait     
0111b897  68d2b81101               push     0x111b8d2
0111b89c  eb23                     jmp      0x111b8c1
0111b89e  8d8d7cffffff             lea      ecx, [ebp - 0x84]
0111b8a4  8d558c                   lea      edx, [ebp - 0x74]
0111b8a7  51                       push     ecx
0111b8a8  8d459c                   lea      eax, [ebp - 0x64]
0111b8ab  52                       push     edx
0111b8ac  8d4dac                   lea      ecx, [ebp - 0x54]
0111b8af  50                       push     eax
0111b8b0  8d55bc                   lea      edx, [ebp - 0x44]
0111b8b3  51                       push     ecx
0111b8b4  52                       push     edx
0111b8b5  6a05                     push     5
0111b8b7  ff1548104000             call     dword ptr [0x401048]
0111b8bd  83c418                   add      esp, 0x18
0111b8c0  c3                       ret      
0111b8c1  8b3524104000             mov      esi, dword ptr [0x401024]
0111b8c7  8d4de0                   lea      ecx, [ebp - 0x20]
0111b8ca  ffd6                     call     esi
0111b8cc  8d4dd0                   lea      ecx, [ebp - 0x30]
0111b8cf  ffd6                     call     esi
0111b8d1  c3                       ret      
0111b8d2  8b4df0                   mov      ecx, dword ptr [ebp - 0x10]
0111b8d5  5f                       pop      edi
0111b8d6  5e                       pop      esi
0111b8d7  64890d00000000           mov      dword ptr fs:[0], ecx
0111b8de  5b                       pop      ebx
0111b8df  8be5                     mov      esp, ebp
0111b8e1  5d                       pop      ebp
0111b8e2  c21400                   ret      0x14
0111b8f0  55                       push     ebp
0111b8f1  8bec                     mov      ebp, esp
0111b8f3  83ec08                   sub      esp, 8
0111b8f6  6886714100               push     0x417186
0111b8fb  64a100000000             mov      eax, dword ptr fs:[0]
0111b901  50                       push     eax
0111b902  64892500000000           mov      dword ptr fs:[0], esp
0111b909  81ecfc000000             sub      esp, 0xfc
0111b90f  53                       push     ebx
0111b910  56                       push     esi
0111b911  57                       push     edi
0111b912  8965f8                   mov      dword ptr [ebp - 8], esp
0111b915  c745fcd06d4100           mov      dword ptr [ebp - 4], 0x416dd0
0111b91c  8b7d08                   mov      edi, dword ptr [ebp + 8]
0111b91f  33f6                     xor      esi, esi
0111b921  8bd7                     mov      edx, edi
0111b923  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
0111b929  8975e0                   mov      dword ptr [ebp - 0x20], esi
0111b92c  8975d0                   mov      dword ptr [ebp - 0x30], esi
0111b92f  8975bc                   mov      dword ptr [ebp - 0x44], esi
0111b932  8975ac                   mov      dword ptr [ebp - 0x54], esi
0111b935  89759c                   mov      dword ptr [ebp - 0x64], esi
0111b938  89758c                   mov      dword ptr [ebp - 0x74], esi
0111b93b  89b57cffffff             mov      dword ptr [ebp - 0x84], esi
0111b941  89b56cffffff             mov      dword ptr [ebp - 0x94], esi
0111b947  89b55cffffff             mov      dword ptr [ebp - 0xa4], esi
0111b94d  89b54cffffff             mov      dword ptr [ebp - 0xb4], esi
0111b953  89b53cffffff             mov      dword ptr [ebp - 0xc4], esi
0111b959  89b52cffffff             mov      dword ptr [ebp - 0xd4], esi
0111b95f  89b51cffffff             mov      dword ptr [ebp - 0xe4], esi
0111b965  89b50cffffff             mov      dword ptr [ebp - 0xf4], esi
0111b96b  ff1520104000             call     dword ptr [0x401020]
0111b971  50                       push     eax
0111b972  ff15c4114000             call     dword ptr [0x4011c4]
0111b978  dd9d24ffffff             fstp     qword ptr [ebp - 0xdc]
0111b97e  bb05000000               mov      ebx, 5
0111b983  8d951cffffff             lea      edx, [ebp - 0xe4]
0111b989  8bcf                     mov      ecx, edi
0111b98b  899d1cffffff             mov      dword ptr [ebp - 0xe4], ebx
0111b991  ff1520114000             call     dword ptr [0x401120]
0111b997  66393528771801           cmp      word ptr [0x1187728], si
0111b99e  742f                     je       0x111b9cf
0111b9a0  a160771801               mov      eax, dword ptr [0x1187760]
0111b9a5  8b0d64771801             mov      ecx, dword ptr [0x1187764]
0111b9ab  898534ffffff             mov      dword ptr [ebp - 0xcc], eax
0111b9b1  8d952cffffff             lea      edx, [ebp - 0xd4]
0111b9b7  6834851801               push     0x1188534
0111b9bc  8d459c                   lea      eax, [ebp - 0x64]
0111b9bf  52                       push     edx
0111b9c0  898d38ffffff             mov      dword ptr [ebp - 0xc8], ecx
0111b9c6  899d2cffffff             mov      dword ptr [ebp - 0xd4], ebx
0111b9cc  50                       push     eax
0111b9cd  eb2e                     jmp      0x111b9fd
0111b9cf  8b0d60771801             mov      ecx, dword ptr [0x1187760]
0111b9d5  8b1564771801             mov      edx, dword ptr [0x1187764]
0111b9db  898d34ffffff             mov      dword ptr [ebp - 0xcc], ecx
0111b9e1  8d852cffffff             lea      eax, [ebp - 0xd4]
0111b9e7  6850791801               push     0x1187950
0111b9ec  8d4d9c                   lea      ecx, [ebp - 0x64]
0111b9ef  50                       push     eax
0111b9f0  899538ffffff             mov      dword ptr [ebp - 0xc8], edx
0111b9f6  899d2cffffff             mov      dword ptr [ebp - 0xd4], ebx
0111b9fc  51                       push     ecx
0111b9fd  ff15c0114000             call     dword ptr [0x4011c0]
0111ba03  50                       push     eax
0111ba04  ff154c124000             call     dword ptr [0x40124c]
0111ba0a  d9fa                     fsqrt    
0111ba0c  899d1cffffff             mov      dword ptr [ebp - 0xe4], ebx
0111ba12  8b1d18104000             mov      ebx, dword ptr [0x401018]
0111ba18  8d951cffffff             lea      edx, [ebp - 0xe4]
0111ba1e  8d4dd0                   lea      ecx, [ebp - 0x30]
0111ba21  dd9d24ffffff             fstp     qword ptr [ebp - 0xdc]
0111ba27  ffd3                     call     ebx
0111ba29  8b4d18                   mov      ecx, dword ptr [ebp + 0x18]
0111ba2c  be02000000               mov      esi, 2
0111ba31  8d952cffffff             lea      edx, [ebp - 0xd4]
0111ba37  c78534ffffff01000000     mov      dword ptr [ebp - 0xcc], 1
0111ba41  89b52cffffff             mov      dword ptr [ebp - 0xd4], esi
0111ba47  ff1520114000             call     dword ptr [0x401120]
0111ba4d  dd0560771801             fld      qword ptr [0x1187760]
0111ba53  dcc0                     fadd     st(0), st(0)
0111ba55  8d952cffffff             lea      edx, [ebp - 0xd4]
0111ba5b  8d8d1cffffff             lea      ecx, [ebp - 0xe4]
0111ba61  52                       push     edx
0111ba62  8bd7                     mov      edx, edi
0111ba64  dd9d34ffffff             fstp     qword ptr [ebp - 0xcc]
0111ba6a  c7852cffffff05000000     mov      dword ptr [ebp - 0xd4], 5
0111ba74  ff1520104000             call     dword ptr [0x401020]
0111ba7a  8b3da0114000             mov      edi, dword ptr [0x4011a0]
0111ba80  50                       push     eax
0111ba81  8d459c                   lea      eax, [ebp - 0x64]
0111ba84  50                       push     eax
0111ba85  ffd7                     call     edi
0111ba87  50                       push     eax
0111ba88  8d4d8c                   lea      ecx, [ebp - 0x74]
0111ba8b  6824701801               push     0x1187024
0111ba90  51                       push     ecx
0111ba91  ff15c0114000             call     dword ptr [0x4011c0]
0111ba97  50                       push     eax
0111ba98  8d55d0                   lea      edx, [ebp - 0x30]
0111ba9b  8d857cffffff             lea      eax, [ebp - 0x84]
0111baa1  52                       push     edx
0111baa2  50                       push     eax
0111baa3  ffd7                     call     edi
0111baa5  8bd0                     mov      edx, eax
0111baa7  8d4dbc                   lea      ecx, [ebp - 0x44]
0111baaa  ffd3                     call     ebx
0111baac  8b4d14                   mov      ecx, dword ptr [ebp + 0x14]
0111baaf  89b52cffffff             mov      dword ptr [ebp - 0xd4], esi
0111bab5  c78534ffffff01000000     mov      dword ptr [ebp - 0xcc], 1
0111babf  8d952cffffff             lea      edx, [ebp - 0xd4]
0111bac5  8b31                     mov      esi, dword ptr [ecx]
0111bac7  8b4614                   mov      eax, dword ptr [esi + 0x14]
0111baca  8b4e0c                   mov      ecx, dword ptr [esi + 0xc]
0111bacd  c1e004                   shl      eax, 4
0111bad0  2bc8                     sub      ecx, eax
0111bad2  ffd3                     call     ebx
0111bad4  8b0d78751801             mov      ecx, dword ptr [0x1187578]
0111bada  c745cc01000000           mov      dword ptr [ebp - 0x34], 1
0111bae1  898d04ffffff             mov      dword ptr [ebp - 0xfc], ecx
0111bae7  8b9504ffffff             mov      edx, dword ptr [ebp - 0xfc]
0111baed  8b45cc                   mov      eax, dword ptr [ebp - 0x34]
0111baf0  3bc2                     cmp      eax, edx
0111baf2  0f8f62010000             jg       0x111bc5a
0111baf8  db45cc                   fild     dword ptr [ebp - 0x34]
0111bafb  8d952cffffff             lea      edx, [ebp - 0xd4]
0111bb01  8d4dac                   lea      ecx, [ebp - 0x54]
0111bb04  c7852cffffff05000000     mov      dword ptr [ebp - 0xd4], 5
0111bb0e  833d0070180100           cmp      dword ptr [0x1187000], 0
0111bb15  7508                     jne      0x111bb1f
0111bb17  dc35d0794000             fdiv     qword ptr [0x4079d0]
0111bb1d  eb11                     jmp      0x111bb30
0111bb1f  ff35d4794000             push     dword ptr [0x4079d4]
0111bb25  ff35d0794000             push     dword ptr [0x4079d0]
0111bb2b  e874b62fff               call     0x4171a4
0111bb30  dc0d60771801             fmul     qword ptr [0x1187760]
0111bb36  d9fe                     fsin     
0111bb38  dd9d34ffffff             fstp     qword ptr [ebp - 0xcc]
0111bb3e  ffd3                     call     ebx
0111bb40  b802000000               mov      eax, 2
0111bb45  8d4dac                   lea      ecx, [ebp - 0x54]
0111bb48  898534ffffff             mov      dword ptr [ebp - 0xcc], eax
0111bb4e  89852cffffff             mov      dword ptr [ebp - 0xd4], eax
0111bb54  8d45bc                   lea      eax, [ebp - 0x44]
0111bb57  8d559c                   lea      edx, [ebp - 0x64]
0111bb5a  50                       push     eax
0111bb5b  51                       push     ecx
0111bb5c  52                       push     edx
0111bb5d  ffd7                     call     edi
0111bb5f  8bd0                     mov      edx, eax
0111bb61  8d4d8c                   lea      ecx, [ebp - 0x74]
0111bb64  ffd3                     call     ebx
0111bb66  8d458c                   lea      eax, [ebp - 0x74]
0111bb69  8d8d7cffffff             lea      ecx, [ebp - 0x84]
0111bb6f  50                       push     eax
0111bb70  51                       push     ecx
0111bb71  e82a54f9ff               call     0x10b0fa0
0111bb76  8d952cffffff             lea      edx, [ebp - 0xd4]
0111bb7c  8d857cffffff             lea      eax, [ebp - 0x84]
0111bb82  52                       push     edx
0111bb83  8d8d6cffffff             lea      ecx, [ebp - 0x94]
0111bb89  50                       push     eax
0111bb8a  51                       push     ecx
0111bb8b  ffd7                     call     edi
0111bb8d  50                       push     eax
0111bb8e  8d55bc                   lea      edx, [ebp - 0x44]
0111bb91  8d45ac                   lea      eax, [ebp - 0x54]
0111bb94  52                       push     edx
0111bb95  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
0111bb9b  50                       push     eax
0111bb9c  51                       push     ecx
0111bb9d  ffd7                     call     edi
0111bb9f  8d954cffffff             lea      edx, [ebp - 0xb4]
0111bba5  50                       push     eax
0111bba6  52                       push     edx
0111bba7  ff15c0114000             call     dword ptr [0x4011c0]
0111bbad  50                       push     eax
0111bbae  8d853cffffff             lea      eax, [ebp - 0xc4]
0111bbb4  50                       push     eax
0111bbb5  ff153c114000             call     dword ptr [0x40113c]
0111bbbb  8b4dcc                   mov      ecx, dword ptr [ebp - 0x34]
0111bbbe  8bd0                     mov      edx, eax
0111bbc0  8b4614                   mov      eax, dword ptr [esi + 0x14]
0111bbc3  2bc8                     sub      ecx, eax
0111bbc5  8b460c                   mov      eax, dword ptr [esi + 0xc]
0111bbc8  c1e104                   shl      ecx, 4
0111bbcb  03c8                     add      ecx, eax
0111bbcd  ffd3                     call     ebx
0111bbcf  8d8d7cffffff             lea      ecx, [ebp - 0x84]
0111bbd5  8d558c                   lea      edx, [ebp - 0x74]
0111bbd8  51                       push     ecx
0111bbd9  52                       push     edx
0111bbda  6a02                     push     2
0111bbdc  ff1548104000             call     dword ptr [0x401048]
0111bbe2  8b45cc                   mov      eax, dword ptr [ebp - 0x34]
0111bbe5  c78534ffffff01000000     mov      dword ptr [ebp - 0xcc], 1
0111bbef  c7852cffffff02800000     mov      dword ptr [ebp - 0xd4], 0x8002
0111bbf9  8b5614                   mov      edx, dword ptr [esi + 0x14]
0111bbfc  2bc2                     sub      eax, edx
0111bbfe  8b560c                   mov      edx, dword ptr [esi + 0xc]
0111bc01  c1e004                   shl      eax, 4
0111bc04  83c40c                   add      esp, 0xc
0111bc07  03c2                     add      eax, edx
0111bc09  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
0111bc0f  50                       push     eax
0111bc10  51                       push     ecx
0111bc11  ff1500104000             call     dword ptr [0x401000]
0111bc17  6685c0                   test     ax, ax
0111bc1a  742c                     je       0x111bc48
0111bc1c  8b4dcc                   mov      ecx, dword ptr [ebp - 0x34]
0111bc1f  c78534ffffff01000000     mov      dword ptr [ebp - 0xcc], 1
0111bc29  c7852cffffff02000000     mov      dword ptr [ebp - 0xd4], 2
0111bc33  8b4614                   mov      eax, dword ptr [esi + 0x14]
0111bc36  2bc8                     sub      ecx, eax
0111bc38  8b460c                   mov      eax, dword ptr [esi + 0xc]
0111bc3b  c1e104                   shl      ecx, 4
0111bc3e  8d952cffffff             lea      edx, [ebp - 0xd4]
0111bc44  03c8                     add      ecx, eax
0111bc46  ffd3                     call     ebx
0111bc48  8b4dcc                   mov      ecx, dword ptr [ebp - 0x34]
0111bc4b  b801000000               mov      eax, 1
0111bc50  03c8                     add      ecx, eax
0111bc52  894dcc                   mov      dword ptr [ebp - 0x34], ecx
0111bc55  e98dfeffff               jmp      0x111bae7
0111bc5a  8b1578751801             mov      edx, dword ptr [0x1187578]
0111bc60  a170741801               mov      eax, dword ptr [0x1187470]
0111bc65  8995fcfeffff             mov      dword ptr [ebp - 0x104], edx
0111bc6b  898500ffffff             mov      dword ptr [ebp - 0x100], eax
0111bc71  c745cc01000000           mov      dword ptr [ebp - 0x34], 1
0111bc78  8b8500ffffff             mov      eax, dword ptr [ebp - 0x100]
0111bc7e  8b95fcfeffff             mov      edx, dword ptr [ebp - 0x104]
0111bc84  c1f81f                   sar      eax, 0x1f
0111bc87  8bc8                     mov      ecx, eax
0111bc89  33ca                     xor      ecx, edx
0111bc8b  8b55cc                   mov      edx, dword ptr [ebp - 0x34]
0111bc8e  33c2                     xor      eax, edx
0111bc90  3bc1                     cmp      eax, ecx
0111bc92  0f8fbe000000             jg       0x111bd56
0111bc98  db45cc                   fild     dword ptr [ebp - 0x34]
0111bc9b  b802000000               mov      eax, 2
0111bca0  8d55e0                   lea      edx, [ebp - 0x20]
0111bca3  898534ffffff             mov      dword ptr [ebp - 0xcc], eax
0111bca9  89852cffffff             mov      dword ptr [ebp - 0xd4], eax
0111bcaf  833d0070180100           cmp      dword ptr [0x1187000], 0
0111bcb6  7508                     jne      0x111bcc0
0111bcb8  dc35d0794000             fdiv     qword ptr [0x4079d0]
0111bcbe  eb11                     jmp      0x111bcd1
0111bcc0  ff35d4794000             push     dword ptr [0x4079d4]
0111bcc6  ff35d0794000             push     dword ptr [0x4079d0]
0111bccc  e8d3b42fff               call     0x4171a4
0111bcd1  c7851cffffff05000000     mov      dword ptr [ebp - 0xe4], 5
0111bcdb  52                       push     edx
0111bcdc  8b55cc                   mov      edx, dword ptr [ebp - 0x34]
0111bcdf  dc0d60771801             fmul     qword ptr [0x1187760]
0111bce5  d9fe                     fsin     
0111bce7  dd9d24ffffff             fstp     qword ptr [ebp - 0xdc]
0111bced  8b4614                   mov      eax, dword ptr [esi + 0x14]
0111bcf0  8b4e0c                   mov      ecx, dword ptr [esi + 0xc]
0111bcf3  2bd0                     sub      edx, eax
0111bcf5  c1e204                   shl      edx, 4
0111bcf8  c1e004                   shl      eax, 4
0111bcfb  03d1                     add      edx, ecx
0111bcfd  2bc8                     sub      ecx, eax
0111bcff  52                       push     edx
0111bd00  8d459c                   lea      eax, [ebp - 0x64]
0111bd03  51                       push     ecx
0111bd04  50                       push     eax
0111bd05  ff15c0114000             call     dword ptr [0x4011c0]
0111bd0b  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
0111bd11  50                       push     eax
0111bd12  8d558c                   lea      edx, [ebp - 0x74]
0111bd15  51                       push     ecx
0111bd16  52                       push     edx
0111bd17  ff15d0104000             call     dword ptr [0x4010d0]
0111bd1d  50                       push     eax
0111bd1e  8d851cffffff             lea      eax, [ebp - 0xe4]
0111bd24  8d8d7cffffff             lea      ecx, [ebp - 0x84]
0111bd2a  50                       push     eax
0111bd2b  51                       push     ecx
0111bd2c  ffd7                     call     edi
0111bd2e  8d956cffffff             lea      edx, [ebp - 0x94]
0111bd34  50                       push     eax
0111bd35  52                       push     edx
0111bd36  ff1570124000             call     dword ptr [0x401270]
0111bd3c  8bd0                     mov      edx, eax
0111bd3e  8d4de0                   lea      ecx, [ebp - 0x20]
0111bd41  ffd3                     call     ebx
0111bd43  8b8500ffffff             mov      eax, dword ptr [ebp - 0x100]
0111bd49  8b4dcc                   mov      ecx, dword ptr [ebp - 0x34]
0111bd4c  03c8                     add      ecx, eax
0111bd4e  894dcc                   mov      dword ptr [ebp - 0x34], ecx
0111bd51  e922ffffff               jmp      0x111bc78
0111bd56  db0570741801             fild     dword ptr [0x1187470]
0111bd5c  8b0d60771801             mov      ecx, dword ptr [0x1187760]
0111bd62  8b1564771801             mov      edx, dword ptr [0x1187764]
0111bd68  b805000000               mov      eax, 5
0111bd6d  898d34ffffff             mov      dword ptr [ebp - 0xcc], ecx
0111bd73  833d0070180100           cmp      dword ptr [0x1187000], 0
0111bd7a  7508                     jne      0x111bd84
0111bd7c  dc3db05c4100             fdivr    qword ptr [0x415cb0]
0111bd82  eb11                     jmp      0x111bd95
0111bd84  ff35b45c4100             push     dword ptr [0x415cb4]
0111bd8a  ff35b05c4100             push     dword ptr [0x415cb0]
0111bd90  e82db42fff               call     0x4171c2
0111bd95  89851cffffff             mov      dword ptr [ebp - 0xe4], eax
0111bd9b  89852cffffff             mov      dword ptr [ebp - 0xd4], eax
0111bda1  8d851cffffff             lea      eax, [ebp - 0xe4]
0111bda7  899538ffffff             mov      dword ptr [ebp - 0xc8], edx
0111bdad  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
0111bdb3  50                       push     eax
0111bdb4  8d55e0                   lea      edx, [ebp - 0x20]
0111bdb7  51                       push     ecx
0111bdb8  8d459c                   lea      eax, [ebp - 0x64]
0111bdbb  52                       push     edx
0111bdbc  50                       push     eax
0111bdbd  dd9d24ffffff             fstp     qword ptr [ebp - 0xdc]
0111bdc3  ffd7                     call     edi
0111bdc5  8d4d8c                   lea      ecx, [ebp - 0x74]
0111bdc8  50                       push     eax
0111bdc9  51                       push     ecx
0111bdca  ff15c0114000             call     dword ptr [0x4011c0]
0111bdd0  8bd0                     mov      edx, eax
0111bdd2  8d4de0                   lea      ecx, [ebp - 0x20]
0111bdd5  ffd3                     call     ebx
0111bdd7  8d55e0                   lea      edx, [ebp - 0x20]
0111bdda  8d459c                   lea      eax, [ebp - 0x64]
0111bddd  52                       push     edx
0111bdde  50                       push     eax
0111bddf  c78534ffffff0a000000     mov      dword ptr [ebp - 0xcc], 0xa
0111bde9  c7852cffffff02000000     mov      dword ptr [ebp - 0xd4], 2
0111bdf3  e8e867f9ff               call     0x10b25e0
0111bdf8  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
0111bdfe  8d559c                   lea      edx, [ebp - 0x64]
0111be01  51                       push     ecx
0111be02  8d458c                   lea      eax, [ebp - 0x74]
0111be05  52                       push     edx
0111be06  50                       push     eax
0111be07  ffd7                     call     edi
0111be09  8b4d10                   mov      ecx, dword ptr [ebp + 0x10]
0111be0c  8bd0                     mov      edx, eax
0111be0e  ff1520114000             call     dword ptr [0x401120]
0111be14  8d4d9c                   lea      ecx, [ebp - 0x64]
0111be17  ff1524104000             call     dword ptr [0x401024]
0111be1d  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
0111be23  6894701801               push     0x1187094
0111be28  51                       push     ecx
0111be29  c78534ffffff04000000     mov      dword ptr [ebp - 0xcc], 4
0111be33  c7852cffffff02800000     mov      dword ptr [ebp - 0xd4], 0x8002
0111be3d  ff1550114000             call     dword ptr [0x401150]
0111be43  6685c0                   test     ax, ax
0111be46  0f849d000000             je       0x111bee9
0111be4c  b802000000               mov      eax, 2
0111be51  8d951cffffff             lea      edx, [ebp - 0xe4]
0111be57  89850cffffff             mov      dword ptr [ebp - 0xf4], eax
0111be5d  89851cffffff             mov      dword ptr [ebp - 0xe4], eax
0111be63  898534ffffff             mov      dword ptr [ebp - 0xcc], eax
0111be69  89852cffffff             mov      dword ptr [ebp - 0xd4], eax
0111be6f  8d45bc                   lea      eax, [ebp - 0x44]
0111be72  52                       push     edx
0111be73  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
0111be79  50                       push     eax
0111be7a  8d559c                   lea      edx, [ebp - 0x64]
0111be7d  51                       push     ecx
0111be7e  52                       push     edx
0111be7f  c78514ffffff0a000000     mov      dword ptr [ebp - 0xec], 0xa
0111be89  c78524ffffff01000000     mov      dword ptr [ebp - 0xdc], 1
0111be93  ff15d0104000             call     dword ptr [0x4010d0]
0111be99  50                       push     eax
0111be9a  8d458c                   lea      eax, [ebp - 0x74]
0111be9d  50                       push     eax
0111be9e  ff1570124000             call     dword ptr [0x401270]
0111bea4  8d8d7cffffff             lea      ecx, [ebp - 0x84]
0111beaa  50                       push     eax
0111beab  51                       push     ecx
0111beac  e82f67f9ff               call     0x10b25e0
0111beb1  8d950cffffff             lea      edx, [ebp - 0xf4]
0111beb7  8d857cffffff             lea      eax, [ebp - 0x84]
0111bebd  52                       push     edx
0111bebe  8d8d6cffffff             lea      ecx, [ebp - 0x94]
0111bec4  50                       push     eax
0111bec5  51                       push     ecx
0111bec6  ffd7                     call     edi
0111bec8  8b4d10                   mov      ecx, dword ptr [ebp + 0x10]
0111becb  8bd0                     mov      edx, eax
0111becd  ff1520114000             call     dword ptr [0x401120]
0111bed3  8d957cffffff             lea      edx, [ebp - 0x84]
0111bed9  8d458c                   lea      eax, [ebp - 0x74]
0111bedc  52                       push     edx
0111bedd  50                       push     eax
0111bede  6a02                     push     2
0111bee0  ff1548104000             call     dword ptr [0x401048]
0111bee6  83c40c                   add      esp, 0xc
0111bee9  8b550c                   mov      edx, dword ptr [ebp + 0xc]
0111beec  c78524ffffff14000000     mov      dword ptr [ebp - 0xdc], 0x14
0111bef6  c7851cffffff02000000     mov      dword ptr [ebp - 0xe4], 2
0111bf00  8b4e14                   mov      ecx, dword ptr [esi + 0x14]
0111bf03  8b760c                   mov      esi, dword ptr [esi + 0xc]
0111bf06  898df4feffff             mov      dword ptr [ebp - 0x10c], ecx
0111bf0c  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
0111bf12  ff1520104000             call     dword ptr [0x401020]
0111bf18  50                       push     eax
0111bf19  ff1560124000             call     dword ptr [0x401260]
0111bf1f  8bd0                     mov      edx, eax
0111bf21  8b85f4feffff             mov      eax, dword ptr [ebp - 0x10c]
0111bf27  2bd0                     sub      edx, eax
0111bf29  c1e204                   shl      edx, 4
0111bf2c  c1e004                   shl      eax, 4
0111bf2f  03d6                     add      edx, esi
0111bf31  2bf0                     sub      esi, eax
0111bf33  52                       push     edx
0111bf34  8d459c                   lea      eax, [ebp - 0x64]
0111bf37  56                       push     esi
0111bf38  50                       push     eax
0111bf39  ff15c0114000             call     dword ptr [0x4011c0]
0111bf3f  8bd0                     mov      edx, eax
0111bf41  8d4d8c                   lea      ecx, [ebp - 0x74]
0111bf44  ffd3                     call     ebx
0111bf46  8d4d8c                   lea      ecx, [ebp - 0x74]
0111bf49  8d957cffffff             lea      edx, [ebp - 0x84]
0111bf4f  51                       push     ecx
0111bf50  52                       push     edx
0111bf51  e88a66f9ff               call     0x10b25e0
0111bf56  8b7510                   mov      esi, dword ptr [ebp + 0x10]
0111bf59  8d8d0cffffff             lea      ecx, [ebp - 0xf4]
0111bf5f  8bd6                     mov      edx, esi
0111bf61  ff1520104000             call     dword ptr [0x401020]
0111bf67  50                       push     eax
0111bf68  8d851cffffff             lea      eax, [ebp - 0xe4]
0111bf6e  8d8d7cffffff             lea      ecx, [ebp - 0x84]
0111bf74  50                       push     eax
0111bf75  8d956cffffff             lea      edx, [ebp - 0x94]
0111bf7b  51                       push     ecx
0111bf7c  52                       push     edx
0111bf7d  ffd7                     call     edi
0111bf7f  50                       push     eax
0111bf80  8d855cffffff             lea      eax, [ebp - 0xa4]
0111bf86  50                       push     eax
0111bf87  ff1570124000             call     dword ptr [0x401270]
0111bf8d  8bd0                     mov      edx, eax
0111bf8f  8bce                     mov      ecx, esi
0111bf91  ff1520114000             call     dword ptr [0x401120]
0111bf97  8d8d7cffffff             lea      ecx, [ebp - 0x84]
0111bf9d  8d558c                   lea      edx, [ebp - 0x74]
0111bfa0  51                       push     ecx
0111bfa1  52                       push     edx
0111bfa2  6a02                     push     2
0111bfa4  ff1548104000             call     dword ptr [0x401048]
0111bfaa  83c40c                   add      esp, 0xc
0111bfad  9b                       wait     
0111bfae  6807c01101               push     0x111c007
0111bfb3  eb37                     jmp      0x111bfec
0111bfb5  8d853cffffff             lea      eax, [ebp - 0xc4]
0111bfbb  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
0111bfc1  50                       push     eax
0111bfc2  8d955cffffff             lea      edx, [ebp - 0xa4]
0111bfc8  51                       push     ecx
0111bfc9  8d856cffffff             lea      eax, [ebp - 0x94]
0111bfcf  52                       push     edx
0111bfd0  8d8d7cffffff             lea      ecx, [ebp - 0x84]
0111bfd6  50                       push     eax
0111bfd7  8d558c                   lea      edx, [ebp - 0x74]
0111bfda  51                       push     ecx
0111bfdb  8d459c                   lea      eax, [ebp - 0x64]
0111bfde  52                       push     edx
0111bfdf  50                       push     eax
0111bfe0  6a07                     push     7
0111bfe2  ff1548104000             call     dword ptr [0x401048]
0111bfe8  83c420                   add      esp, 0x20
0111bfeb  c3                       ret      
0111bfec  8b3524104000             mov      esi, dword ptr [0x401024]
0111bff2  8d4de0                   lea      ecx, [ebp - 0x20]
0111bff5  ffd6                     call     esi
0111bff7  8d4dd0                   lea      ecx, [ebp - 0x30]
0111bffa  ffd6                     call     esi
0111bffc  8d4dbc                   lea      ecx, [ebp - 0x44]
0111bfff  ffd6                     call     esi
0111c001  8d4dac                   lea      ecx, [ebp - 0x54]
0111c004  ffd6                     call     esi
0111c006  c3                       ret      
0111c007  8b4df0                   mov      ecx, dword ptr [ebp - 0x10]
0111c00a  5f                       pop      edi
0111c00b  5e                       pop      esi
0111c00c  64890d00000000           mov      dword ptr fs:[0], ecx
0111c013  5b                       pop      ebx
0111c014  8be5                     mov      esp, ebp
0111c016  5d                       pop      ebp
0111c017  c21400                   ret      0x14
