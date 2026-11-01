010c7fa0  55                       push ebp
010c7fa1  8bec                     mov ebp, esp
010c7fa3  83ec08                   sub esp, 8
010c7fa6  6886714100               push 0x417186
010c7fab  64a100000000             mov eax, dword ptr fs:[0]
010c7fb1  50                       push eax
010c7fb2  64892500000000           mov dword ptr fs:[0], esp
010c7fb9  81ec90030000             sub esp, 0x390
010c7fbf  53                       push ebx
010c7fc0  56                       push esi
010c7fc1  57                       push edi
010c7fc2  8965f8                   mov dword ptr [ebp - 8], esp
010c7fc5  c745fc705c4100           mov dword ptr [ebp - 4], 0x415c70
010c7fcc  33db                     xor ebx, ebx
010c7fce  8b3584114000             mov esi, dword ptr [0x401184]
010c7fd4  53                       push ebx
010c7fd5  6a03                     push 3
010c7fd7  6a01                     push 1
010c7fd9  6a0c                     push 0xc
010c7fdb  6840861801               push 0x1188640
010c7fe0  6a10                     push 0x10
010c7fe2  6880080000               push 0x880
010c7fe7  895de0                   mov dword ptr [ebp - 0x20], ebx
010c7fea  895dd0                   mov dword ptr [ebp - 0x30], ebx
010c7fed  895dc0                   mov dword ptr [ebp - 0x40], ebx
010c7ff0  895db0                   mov dword ptr [ebp - 0x50], ebx
010c7ff3  895da0                   mov dword ptr [ebp - 0x60], ebx
010c7ff6  895d90                   mov dword ptr [ebp - 0x70], ebx
010c7ff9  895d80                   mov dword ptr [ebp - 0x80], ebx
010c7ffc  899d70ffffff             mov dword ptr [ebp - 0x90], ebx
010c8002  899d60ffffff             mov dword ptr [ebp - 0xa0], ebx
010c8008  899d4cffffff             mov dword ptr [ebp - 0xb4], ebx
010c800e  899d3cffffff             mov dword ptr [ebp - 0xc4], ebx
010c8014  899d2cffffff             mov dword ptr [ebp - 0xd4], ebx
010c801a  899d1cffffff             mov dword ptr [ebp - 0xe4], ebx
010c8020  899d0cffffff             mov dword ptr [ebp - 0xf4], ebx
010c8026  899dfcfeffff             mov dword ptr [ebp - 0x104], ebx
010c802c  899decfeffff             mov dword ptr [ebp - 0x114], ebx
010c8032  899ddcfeffff             mov dword ptr [ebp - 0x124], ebx
010c8038  899dccfeffff             mov dword ptr [ebp - 0x134], ebx
010c803e  899dbcfeffff             mov dword ptr [ebp - 0x144], ebx
010c8044  899dacfeffff             mov dword ptr [ebp - 0x154], ebx
010c804a  899d9cfeffff             mov dword ptr [ebp - 0x164], ebx
010c8050  899d8cfeffff             mov dword ptr [ebp - 0x174], ebx
010c8056  899d7cfeffff             mov dword ptr [ebp - 0x184], ebx
010c805c  899d6cfeffff             mov dword ptr [ebp - 0x194], ebx
010c8062  899d5cfeffff             mov dword ptr [ebp - 0x1a4], ebx
010c8068  899d4cfeffff             mov dword ptr [ebp - 0x1b4], ebx
010c806e  899d3cfeffff             mov dword ptr [ebp - 0x1c4], ebx
010c8074  899d2cfeffff             mov dword ptr [ebp - 0x1d4], ebx
010c807a  899d1cfeffff             mov dword ptr [ebp - 0x1e4], ebx
010c8080  899d0cfeffff             mov dword ptr [ebp - 0x1f4], ebx
010c8086  899dfcfdffff             mov dword ptr [ebp - 0x204], ebx
010c808c  899decfdffff             mov dword ptr [ebp - 0x214], ebx
010c8092  899ddcfdffff             mov dword ptr [ebp - 0x224], ebx
010c8098  899dccfdffff             mov dword ptr [ebp - 0x234], ebx
010c809e  899dbcfdffff             mov dword ptr [ebp - 0x244], ebx
010c80a4  899dacfdffff             mov dword ptr [ebp - 0x254], ebx
010c80aa  899d9cfdffff             mov dword ptr [ebp - 0x264], ebx
010c80b0  899d8cfdffff             mov dword ptr [ebp - 0x274], ebx
010c80b6  899d7cfdffff             mov dword ptr [ebp - 0x284], ebx
010c80bc  899d6cfdffff             mov dword ptr [ebp - 0x294], ebx
010c80c2  899d5cfdffff             mov dword ptr [ebp - 0x2a4], ebx
010c80c8  899d4cfdffff             mov dword ptr [ebp - 0x2b4], ebx
010c80ce  899d3cfdffff             mov dword ptr [ebp - 0x2c4], ebx
010c80d4  899d2cfdffff             mov dword ptr [ebp - 0x2d4], ebx
010c80da  899d1cfdffff             mov dword ptr [ebp - 0x2e4], ebx
010c80e0  899d0cfdffff             mov dword ptr [ebp - 0x2f4], ebx
010c80e6  899dfcfcffff             mov dword ptr [ebp - 0x304], ebx
010c80ec  899decfcffff             mov dword ptr [ebp - 0x314], ebx
010c80f2  899ddcfcffff             mov dword ptr [ebp - 0x324], ebx
010c80f8  899dccfcffff             mov dword ptr [ebp - 0x334], ebx
010c80fe  899dbcfcffff             mov dword ptr [ebp - 0x344], ebx
010c8104  899dacfcffff             mov dword ptr [ebp - 0x354], ebx
010c810a  899d9cfcffff             mov dword ptr [ebp - 0x364], ebx
010c8110  ffd6                     call esi
010c8112  53                       push ebx
010c8113  6a03                     push 3
010c8115  6a01                     push 1
010c8117  6a0c                     push 0xc
010c8119  6844861801               push 0x1188644
010c811e  6a10                     push 0x10
010c8120  6880080000               push 0x880
010c8125  ffd6                     call esi
010c8127  53                       push ebx
010c8128  6a03                     push 3
010c812a  6a01                     push 1
010c812c  6a0c                     push 0xc
010c812e  6848861801               push 0x1188648
010c8133  6a10                     push 0x10
010c8135  6880080000               push 0x880
010c813a  ffd6                     call esi
010c813c  8b0d64771801             mov ecx, dword ptr [0x1187764]
010c8142  a160771801               mov eax, dword ptr [0x1187760]
010c8147  8b550c                   mov edx, dword ptr [ebp + 0xc]
010c814a  8b3d20104000             mov edi, dword ptr [0x401020]
010c8150  898d28fdffff             mov dword ptr [ebp - 0x2d8], ecx
010c8156  be05000000               mov esi, 5
010c815b  83c454                   add esp, 0x54
010c815e  8d8d0cfdffff             lea ecx, [ebp - 0x2f4]
010c8164  898524fdffff             mov dword ptr [ebp - 0x2dc], eax
010c816a  89b51cfdffff             mov dword ptr [ebp - 0x2e4], esi
010c8170  ffd7                     call edi
010c8172  50                       push eax
010c8173  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c8179  8d85ccfdffff             lea eax, [ebp - 0x234]
010c817f  52                       push edx
010c8180  50                       push eax
010c8181  ff15c0114000             call dword ptr [0x4011c0]
010c8187  50                       push eax
010c8188  ff154c124000             call dword ptr [0x40124c]
010c818e  d9fa                     fsqrt 
010c8190  89b5fcfcffff             mov dword ptr [ebp - 0x304], esi
010c8196  8b3518104000             mov esi, dword ptr [0x401018]
010c819c  8d95fcfcffff             lea edx, [ebp - 0x304]
010c81a2  8d4dd0                   lea ecx, [ebp - 0x30]
010c81a5  dd9d04fdffff             fstp qword ptr [ebp - 0x2fc]
010c81ab  ffd6                     call esi
010c81ad  dd0560771801             fld qword ptr [0x1187760]
010c81b3  8b5510                   mov edx, dword ptr [ebp + 0x10]
010c81b6  8d8d1cfdffff             lea ecx, [ebp - 0x2e4]
010c81bc  dcc0                     fadd st(0), st(0)
010c81be  51                       push ecx
010c81bf  8d8d0cfdffff             lea ecx, [ebp - 0x2f4]
010c81c5  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c81cf  dd9d24fdffff             fstp qword ptr [ebp - 0x2dc]
010c81d5  ffd7                     call edi
010c81d7  8b3da0114000             mov edi, dword ptr [0x4011a0]
010c81dd  8d95ccfdffff             lea edx, [ebp - 0x234]
010c81e3  50                       push eax
010c81e4  52                       push edx
010c81e5  ffd7                     call edi
010c81e7  50                       push eax
010c81e8  8d85bcfdffff             lea eax, [ebp - 0x244]
010c81ee  6824701801               push 0x1187024
010c81f3  50                       push eax
010c81f4  ff15c0114000             call dword ptr [0x4011c0]
010c81fa  8bd0                     mov edx, eax
010c81fc  8d8d70ffffff             lea ecx, [ebp - 0x90]
010c8202  ffd6                     call esi
010c8204  8b5510                   mov edx, dword ptr [ebp + 0x10]
010c8207  6824701801               push 0x1187024
010c820c  8d8d0cfdffff             lea ecx, [ebp - 0x2f4]
010c8212  c78524fdffffd0070000     mov dword ptr [ebp - 0x2dc], 0x7d0
010c821c  c7851cfdffff02000000     mov dword ptr [ebp - 0x2e4], 2
010c8226  ff1520104000             call dword ptr [0x401020]
010c822c  8d8d1cfdffff             lea ecx, [ebp - 0x2e4]
010c8232  50                       push eax
010c8233  8d95ccfdffff             lea edx, [ebp - 0x234]
010c8239  51                       push ecx
010c823a  52                       push edx
010c823b  ffd7                     call edi
010c823d  50                       push eax
010c823e  8d85bcfdffff             lea eax, [ebp - 0x244]
010c8244  50                       push eax
010c8245  ff15c0114000             call dword ptr [0x4011c0]
010c824b  8bd0                     mov edx, eax
010c824d  8d8dacfeffff             lea ecx, [ebp - 0x154]
010c8253  ffd6                     call esi
010c8255  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c825b  8d8d0cffffff             lea ecx, [ebp - 0xf4]
010c8261  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c8267  c7851cfdffff02000000     mov dword ptr [ebp - 0x2e4], 2
010c8271  ffd6                     call esi
010c8273  8d8d0cffffff             lea ecx, [ebp - 0xf4]
010c8279  8d95acfeffff             lea edx, [ebp - 0x154]
010c827f  51                       push ecx
010c8280  52                       push edx
010c8281  8d85ccfdffff             lea eax, [ebp - 0x234]
010c8287  50                       push eax
010c8288  ff1570124000             call dword ptr [0x401270]
010c828e  8bd0                     mov edx, eax
010c8290  8d8decfeffff             lea ecx, [ebp - 0x114]
010c8296  ffd6                     call esi
010c8298  8d8decfeffff             lea ecx, [ebp - 0x114]
010c829e  8d95acfeffff             lea edx, [ebp - 0x154]
010c82a4  51                       push ecx
010c82a5  8d85ccfdffff             lea eax, [ebp - 0x234]
010c82ab  52                       push edx
010c82ac  50                       push eax
010c82ad  ff1570124000             call dword ptr [0x401270]
010c82b3  8bd0                     mov edx, eax
010c82b5  8d8d9cfeffff             lea ecx, [ebp - 0x164]
010c82bb  ffd6                     call esi
010c82bd  8d8d70ffffff             lea ecx, [ebp - 0x90]
010c82c3  8d950cffffff             lea edx, [ebp - 0xf4]
010c82c9  51                       push ecx
010c82ca  8d85acfdffff             lea eax, [ebp - 0x254]
010c82d0  52                       push edx
010c82d1  50                       push eax
010c82d2  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c82d8  c78528fdffff0000d03f     mov dword ptr [ebp - 0x2d8], 0x3fd00000
010c82e2  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c82ec  c78504fdffff01000000     mov dword ptr [ebp - 0x2fc], 1
010c82f6  c785fcfcffff02000000     mov dword ptr [ebp - 0x304], 2
010c8300  ffd7                     call edi
010c8302  50                       push eax
010c8303  ff154c124000             call dword ptr [0x40124c]
010c8309  d9ea                     fldl2e 
010c830b  8d8d70ffffff             lea ecx, [ebp - 0x90]
010c8311  8d957cfdffff             lea edx, [ebp - 0x284]
010c8317  51                       push ecx
010c8318  52                       push edx
010c8319  c785dcfcffff05000000     mov dword ptr [ebp - 0x324], 5
010c8323  c785d4fcffff01000000     mov dword ptr [ebp - 0x32c], 1
010c832d  c785ccfcffff02000000     mov dword ptr [ebp - 0x334], 2
010c8337  dec9                     fmulp st(1)
010c8339  d9c0                     fld st(0)
010c833b  d9fc                     frndint 
010c833d  d9c9                     fxch st(1)
010c833f  d8e1                     fsub st(1)
010c8341  d9f0                     f2xm1 
010c8343  d9e8                     fld1 
010c8345  dec1                     faddp st(1)
010c8347  d9fd                     fscale 
010c8349  ddd9                     fstp st(1)
010c834b  dd9de4fcffff             fstp qword ptr [ebp - 0x31c]
010c8351  ff15c0124000             call dword ptr [0x4012c0]
010c8357  50                       push eax
010c8358  8d850cffffff             lea eax, [ebp - 0xf4]
010c835e  8d8d6cfdffff             lea ecx, [ebp - 0x294]
010c8364  50                       push eax
010c8365  51                       push ecx
010c8366  ffd7                     call edi
010c8368  50                       push eax
010c8369  ff154c124000             call dword ptr [0x40124c]
010c836f  d9ea                     fldl2e 
010c8371  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c8377  b802000000               mov eax, 2
010c837c  52                       push edx
010c837d  8b5508                   mov edx, dword ptr [ebp + 8]
010c8380  8d8d0cfdffff             lea ecx, [ebp - 0x2f4]
010c8386  c785acfcffff05000000     mov dword ptr [ebp - 0x354], 5
010c8390  8985a4fcffff             mov dword ptr [ebp - 0x35c], eax
010c8396  89859cfcffff             mov dword ptr [ebp - 0x364], eax
010c839c  dec9                     fmulp st(1)
010c839e  d9c0                     fld st(0)
010c83a0  d9fc                     frndint 
010c83a2  d9c9                     fxch st(1)
010c83a4  d8e1                     fsub st(1)
010c83a6  d9f0                     f2xm1 
010c83a8  d9e8                     fld1 
010c83aa  dec1                     faddp st(1)
010c83ac  d9fd                     fscale 
010c83ae  ddd9                     fstp st(1)
010c83b0  dd9db4fcffff             fstp qword ptr [ebp - 0x34c]
010c83b6  ff1520104000             call dword ptr [0x401020]
010c83bc  50                       push eax
010c83bd  8d85ccfdffff             lea eax, [ebp - 0x234]
010c83c3  50                       push eax
010c83c4  ffd7                     call edi
010c83c6  8b5514                   mov edx, dword ptr [ebp + 0x14]
010c83c9  8d8dfcfcffff             lea ecx, [ebp - 0x304]
010c83cf  50                       push eax
010c83d0  51                       push ecx
010c83d1  8d8decfcffff             lea ecx, [ebp - 0x314]
010c83d7  ff1520104000             call dword ptr [0x401020]
010c83dd  8d95bcfdffff             lea edx, [ebp - 0x244]
010c83e3  50                       push eax
010c83e4  52                       push edx
010c83e5  ff1570124000             call dword ptr [0x401270]
010c83eb  50                       push eax
010c83ec  8d85dcfcffff             lea eax, [ebp - 0x324]
010c83f2  8d8d9cfdffff             lea ecx, [ebp - 0x264]
010c83f8  50                       push eax
010c83f9  51                       push ecx
010c83fa  ffd7                     call edi
010c83fc  8d95ccfcffff             lea edx, [ebp - 0x334]
010c8402  50                       push eax
010c8403  52                       push edx
010c8404  8b5514                   mov edx, dword ptr [ebp + 0x14]
010c8407  8d8dbcfcffff             lea ecx, [ebp - 0x344]
010c840d  ff1520104000             call dword ptr [0x401020]
010c8413  50                       push eax
010c8414  8d858cfdffff             lea eax, [ebp - 0x274]
010c841a  50                       push eax
010c841b  ff1504104000             call dword ptr [0x401004]
010c8421  8d8dacfcffff             lea ecx, [ebp - 0x354]
010c8427  50                       push eax
010c8428  8d955cfdffff             lea edx, [ebp - 0x2a4]
010c842e  51                       push ecx
010c842f  52                       push edx
010c8430  ffd7                     call edi
010c8432  50                       push eax
010c8433  8d854cfdffff             lea eax, [ebp - 0x2b4]
010c8439  50                       push eax
010c843a  ff1570124000             call dword ptr [0x401270]
010c8440  8d8d9cfcffff             lea ecx, [ebp - 0x364]
010c8446  50                       push eax
010c8447  8d953cfdffff             lea edx, [ebp - 0x2c4]
010c844d  51                       push ecx
010c844e  52                       push edx
010c844f  ff15d0104000             call dword ptr [0x4010d0]
010c8455  50                       push eax
010c8456  8d852cfdffff             lea eax, [ebp - 0x2d4]
010c845c  50                       push eax
010c845d  ffd7                     call edi
010c845f  8bd0                     mov edx, eax
010c8461  8d4d80                   lea ecx, [ebp - 0x80]
010c8464  ffd6                     call esi
010c8466  8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
010c846c  8d95bcfdffff             lea edx, [ebp - 0x244]
010c8472  51                       push ecx
010c8473  52                       push edx
010c8474  6a02                     push 2
010c8476  ff1548104000             call dword ptr [0x401048]
010c847c  83c40c                   add esp, 0xc
010c847f  8d8570ffffff             lea eax, [ebp - 0x90]
010c8485  8d8decfeffff             lea ecx, [ebp - 0x114]
010c848b  8d95acfdffff             lea edx, [ebp - 0x254]
010c8491  50                       push eax
010c8492  51                       push ecx
010c8493  52                       push edx
010c8494  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c849a  c78528fdffff0000d03f     mov dword ptr [ebp - 0x2d8], 0x3fd00000
010c84a4  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c84ae  c78504fdffff01000000     mov dword ptr [ebp - 0x2fc], 1
010c84b8  c785fcfcffff02000000     mov dword ptr [ebp - 0x304], 2
010c84c2  ffd7                     call edi
010c84c4  50                       push eax
010c84c5  ff154c124000             call dword ptr [0x40124c]
010c84cb  d9ea                     fldl2e 
010c84cd  dec9                     fmulp st(1)
010c84cf  d9c0                     fld st(0)
010c84d1  d9fc                     frndint 
010c84d3  d9c9                     fxch st(1)
010c84d5  d8e1                     fsub st(1)
010c84d7  d9f0                     f2xm1 
010c84d9  d9e8                     fld1 
010c84db  dec1                     faddp st(1)
010c84dd  d9fd                     fscale 
010c84df  8d8570ffffff             lea eax, [ebp - 0x90]
010c84e5  8d8d7cfdffff             lea ecx, [ebp - 0x284]
010c84eb  50                       push eax
010c84ec  51                       push ecx
010c84ed  ddd9                     fstp st(1)
010c84ef  dd9de4fcffff             fstp qword ptr [ebp - 0x31c]
010c84f5  c785dcfcffff05000000     mov dword ptr [ebp - 0x324], 5
010c84ff  c785d4fcffff01000000     mov dword ptr [ebp - 0x32c], 1
010c8509  c785ccfcffff02000000     mov dword ptr [ebp - 0x334], 2
010c8513  ff15c0124000             call dword ptr [0x4012c0]
010c8519  50                       push eax
010c851a  8d95ecfeffff             lea edx, [ebp - 0x114]
010c8520  8d856cfdffff             lea eax, [ebp - 0x294]
010c8526  52                       push edx
010c8527  50                       push eax
010c8528  ffd7                     call edi
010c852a  50                       push eax
010c852b  ff154c124000             call dword ptr [0x40124c]
010c8531  d9ea                     fldl2e 
010c8533  8b5508                   mov edx, dword ptr [ebp + 8]
010c8536  8d8d1cfdffff             lea ecx, [ebp - 0x2e4]
010c853c  b802000000               mov eax, 2
010c8541  51                       push ecx
010c8542  8d8d0cfdffff             lea ecx, [ebp - 0x2f4]
010c8548  c785acfcffff05000000     mov dword ptr [ebp - 0x354], 5
010c8552  8985a4fcffff             mov dword ptr [ebp - 0x35c], eax
010c8558  89859cfcffff             mov dword ptr [ebp - 0x364], eax
010c855e  dec9                     fmulp st(1)
010c8560  d9c0                     fld st(0)
010c8562  d9fc                     frndint 
010c8564  d9c9                     fxch st(1)
010c8566  d8e1                     fsub st(1)
010c8568  d9f0                     f2xm1 
010c856a  d9e8                     fld1 
010c856c  dec1                     faddp st(1)
010c856e  d9fd                     fscale 
010c8570  ddd9                     fstp st(1)
010c8572  dd9db4fcffff             fstp qword ptr [ebp - 0x34c]
010c8578  ff1520104000             call dword ptr [0x401020]
010c857e  8d95ccfdffff             lea edx, [ebp - 0x234]
010c8584  50                       push eax
010c8585  52                       push edx
010c8586  ffd7                     call edi
010c8588  8b5514                   mov edx, dword ptr [ebp + 0x14]
010c858b  50                       push eax
010c858c  8d85fcfcffff             lea eax, [ebp - 0x304]
010c8592  8d8decfcffff             lea ecx, [ebp - 0x314]
010c8598  50                       push eax
010c8599  ff1520104000             call dword ptr [0x401020]
010c859f  8d8dbcfdffff             lea ecx, [ebp - 0x244]
010c85a5  50                       push eax
010c85a6  51                       push ecx
010c85a7  ff1570124000             call dword ptr [0x401270]
010c85ad  50                       push eax
010c85ae  8d95dcfcffff             lea edx, [ebp - 0x324]
010c85b4  8d859cfdffff             lea eax, [ebp - 0x264]
010c85ba  52                       push edx
010c85bb  50                       push eax
010c85bc  ffd7                     call edi
010c85be  8b5514                   mov edx, dword ptr [ebp + 0x14]
010c85c1  8d8dccfcffff             lea ecx, [ebp - 0x334]
010c85c7  50                       push eax
010c85c8  51                       push ecx
010c85c9  8d8dbcfcffff             lea ecx, [ebp - 0x344]
010c85cf  ff1520104000             call dword ptr [0x401020]
010c85d5  8d958cfdffff             lea edx, [ebp - 0x274]
010c85db  50                       push eax
010c85dc  52                       push edx
010c85dd  ff1504104000             call dword ptr [0x401004]
010c85e3  50                       push eax
010c85e4  8d85acfcffff             lea eax, [ebp - 0x354]
010c85ea  8d8d5cfdffff             lea ecx, [ebp - 0x2a4]
010c85f0  50                       push eax
010c85f1  51                       push ecx
010c85f2  ffd7                     call edi
010c85f4  8d954cfdffff             lea edx, [ebp - 0x2b4]
010c85fa  50                       push eax
010c85fb  52                       push edx
010c85fc  ff1570124000             call dword ptr [0x401270]
010c8602  50                       push eax
010c8603  8d859cfcffff             lea eax, [ebp - 0x364]
010c8609  8d8d3cfdffff             lea ecx, [ebp - 0x2c4]
010c860f  50                       push eax
010c8610  51                       push ecx
010c8611  ff15d0104000             call dword ptr [0x4010d0]
010c8617  8d952cfdffff             lea edx, [ebp - 0x2d4]
010c861d  50                       push eax
010c861e  52                       push edx
010c861f  ffd7                     call edi
010c8621  8bd0                     mov edx, eax
010c8623  8d8d60ffffff             lea ecx, [ebp - 0xa0]
010c8629  ffd6                     call esi
010c862b  8d854cfdffff             lea eax, [ebp - 0x2b4]
010c8631  8d8dbcfdffff             lea ecx, [ebp - 0x244]
010c8637  50                       push eax
010c8638  51                       push ecx
010c8639  6a02                     push 2
010c863b  ff1548104000             call dword ptr [0x401048]
010c8641  83c40c                   add esp, 0xc
010c8644  8d9570ffffff             lea edx, [ebp - 0x90]
010c864a  8d859cfeffff             lea eax, [ebp - 0x164]
010c8650  8d8dacfdffff             lea ecx, [ebp - 0x254]
010c8656  52                       push edx
010c8657  50                       push eax
010c8658  51                       push ecx
010c8659  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c865f  c78528fdffff0000d03f     mov dword ptr [ebp - 0x2d8], 0x3fd00000
010c8669  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c8673  c78504fdffff01000000     mov dword ptr [ebp - 0x2fc], 1
010c867d  c785fcfcffff02000000     mov dword ptr [ebp - 0x304], 2
010c8687  ffd7                     call edi
010c8689  50                       push eax
010c868a  ff154c124000             call dword ptr [0x40124c]
010c8690  d9ea                     fldl2e 
010c8692  8d9570ffffff             lea edx, [ebp - 0x90]
010c8698  8d857cfdffff             lea eax, [ebp - 0x284]
010c869e  52                       push edx
010c869f  50                       push eax
010c86a0  c785dcfcffff05000000     mov dword ptr [ebp - 0x324], 5
010c86aa  c785d4fcffff01000000     mov dword ptr [ebp - 0x32c], 1
010c86b4  c785ccfcffff02000000     mov dword ptr [ebp - 0x334], 2
010c86be  dec9                     fmulp st(1)
010c86c0  d9c0                     fld st(0)
010c86c2  d9fc                     frndint 
010c86c4  d9c9                     fxch st(1)
010c86c6  d8e1                     fsub st(1)
010c86c8  d9f0                     f2xm1 
010c86ca  d9e8                     fld1 
010c86cc  dec1                     faddp st(1)
010c86ce  d9fd                     fscale 
010c86d0  ddd9                     fstp st(1)
010c86d2  dd9de4fcffff             fstp qword ptr [ebp - 0x31c]
010c86d8  ff15c0124000             call dword ptr [0x4012c0]
010c86de  8d8d9cfeffff             lea ecx, [ebp - 0x164]
010c86e4  50                       push eax
010c86e5  8d956cfdffff             lea edx, [ebp - 0x294]
010c86eb  51                       push ecx
010c86ec  52                       push edx
010c86ed  ffd7                     call edi
010c86ef  50                       push eax
010c86f0  ff154c124000             call dword ptr [0x40124c]
010c86f6  d9ea                     fldl2e 
010c86f8  8b5508                   mov edx, dword ptr [ebp + 8]
010c86fb  b802000000               mov eax, 2
010c8700  8985a4fcffff             mov dword ptr [ebp - 0x35c], eax
010c8706  89859cfcffff             mov dword ptr [ebp - 0x364], eax
010c870c  8d851cfdffff             lea eax, [ebp - 0x2e4]
010c8712  8d8d0cfdffff             lea ecx, [ebp - 0x2f4]
010c8718  50                       push eax
010c8719  c785acfcffff05000000     mov dword ptr [ebp - 0x354], 5
010c8723  dec9                     fmulp st(1)
010c8725  d9c0                     fld st(0)
010c8727  d9fc                     frndint 
010c8729  d9c9                     fxch st(1)
010c872b  d8e1                     fsub st(1)
010c872d  d9f0                     f2xm1 
010c872f  d9e8                     fld1 
010c8731  dec1                     faddp st(1)
010c8733  d9fd                     fscale 
010c8735  ddd9                     fstp st(1)
010c8737  dd9db4fcffff             fstp qword ptr [ebp - 0x34c]
010c873d  ff1520104000             call dword ptr [0x401020]
010c8743  8d8dccfdffff             lea ecx, [ebp - 0x234]
010c8749  50                       push eax
010c874a  51                       push ecx
010c874b  ffd7                     call edi
010c874d  8d95fcfcffff             lea edx, [ebp - 0x304]
010c8753  50                       push eax
010c8754  52                       push edx
010c8755  8b5514                   mov edx, dword ptr [ebp + 0x14]
010c8758  8d8decfcffff             lea ecx, [ebp - 0x314]
010c875e  ff1520104000             call dword ptr [0x401020]
010c8764  50                       push eax
010c8765  8d85bcfdffff             lea eax, [ebp - 0x244]
010c876b  50                       push eax
010c876c  ff1570124000             call dword ptr [0x401270]
010c8772  8d8ddcfcffff             lea ecx, [ebp - 0x324]
010c8778  50                       push eax
010c8779  8d959cfdffff             lea edx, [ebp - 0x264]
010c877f  51                       push ecx
010c8780  52                       push edx
010c8781  ffd7                     call edi
010c8783  8b5514                   mov edx, dword ptr [ebp + 0x14]
010c8786  50                       push eax
010c8787  8d85ccfcffff             lea eax, [ebp - 0x334]
010c878d  8d8dbcfcffff             lea ecx, [ebp - 0x344]
010c8793  50                       push eax
010c8794  ff1520104000             call dword ptr [0x401020]
010c879a  8d8d8cfdffff             lea ecx, [ebp - 0x274]
010c87a0  50                       push eax
010c87a1  51                       push ecx
010c87a2  ff1504104000             call dword ptr [0x401004]
010c87a8  50                       push eax
010c87a9  8d95acfcffff             lea edx, [ebp - 0x354]
010c87af  8d855cfdffff             lea eax, [ebp - 0x2a4]
010c87b5  52                       push edx
010c87b6  50                       push eax
010c87b7  ffd7                     call edi
010c87b9  8d8d4cfdffff             lea ecx, [ebp - 0x2b4]
010c87bf  50                       push eax
010c87c0  51                       push ecx
010c87c1  ff1570124000             call dword ptr [0x401270]
010c87c7  50                       push eax
010c87c8  8d959cfcffff             lea edx, [ebp - 0x364]
010c87ce  8d853cfdffff             lea eax, [ebp - 0x2c4]
010c87d4  52                       push edx
010c87d5  50                       push eax
010c87d6  ff15d0104000             call dword ptr [0x4010d0]
010c87dc  8d8d2cfdffff             lea ecx, [ebp - 0x2d4]
010c87e2  50                       push eax
010c87e3  51                       push ecx
010c87e4  ffd7                     call edi
010c87e6  8bd0                     mov edx, eax
010c87e8  8d8d4cffffff             lea ecx, [ebp - 0xb4]
010c87ee  ffd6                     call esi
010c87f0  8d954cfdffff             lea edx, [ebp - 0x2b4]
010c87f6  8d85bcfdffff             lea eax, [ebp - 0x244]
010c87fc  52                       push edx
010c87fd  50                       push eax
010c87fe  6a02                     push 2
010c8800  ff1548104000             call dword ptr [0x401048]
010c8806  83c40c                   add esp, 0xc
010c8809  8d8d60ffffff             lea ecx, [ebp - 0xa0]
010c880f  51                       push ecx
010c8810  ff154c124000             call dword ptr [0x40124c]
010c8816  d9fa                     fsqrt 
010c8818  8d5580                   lea edx, [ebp - 0x80]
010c881b  52                       push edx
010c881c  dd9d94fcffff             fstp qword ptr [ebp - 0x36c]
010c8822  ff154c124000             call dword ptr [0x40124c]
010c8828  d9fa                     fsqrt 
010c882a  6800000040               push 0x40000000
010c882f  53                       push ebx
010c8830  83ec08                   sub esp, 8
010c8833  dd8594fcffff             fld qword ptr [ebp - 0x36c]
010c8839  dcc0                     fadd st(0), st(0)
010c883b  d8e1                     fsub st(1)
010c883d  dd1c24                   fstp qword ptr [esp]
010c8840  ddd8                     fstp st(0)
010c8842  ff1548124000             call dword ptr [0x401248]
010c8848  dd9d24fdffff             fstp qword ptr [ebp - 0x2dc]
010c884e  8d854cffffff             lea eax, [ebp - 0xb4]
010c8854  8d8d1cfdffff             lea ecx, [ebp - 0x2e4]
010c885a  50                       push eax
010c885b  8d95ccfdffff             lea edx, [ebp - 0x234]
010c8861  51                       push ecx
010c8862  52                       push edx
010c8863  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c886d  ff1504104000             call dword ptr [0x401004]
010c8873  8bd0                     mov edx, eax
010c8875  8d8d2cffffff             lea ecx, [ebp - 0xd4]
010c887b  ffd6                     call esi
010c887d  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c8883  8d8ddcfdffff             lea ecx, [ebp - 0x224]
010c8889  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c888f  c7851cfdffff02000000     mov dword ptr [ebp - 0x2e4], 2
010c8899  ffd6                     call esi
010c889b  a160771801               mov eax, dword ptr [0x1187760]
010c88a0  8b0d64771801             mov ecx, dword ptr [0x1187764]
010c88a6  898514fdffff             mov dword ptr [ebp - 0x2ec], eax
010c88ac  8d5580                   lea edx, [ebp - 0x80]
010c88af  898d18fdffff             mov dword ptr [ebp - 0x2e8], ecx
010c88b5  8d850cfdffff             lea eax, [ebp - 0x2f4]
010c88bb  52                       push edx
010c88bc  8d8dbcfdffff             lea ecx, [ebp - 0x244]
010c88c2  50                       push eax
010c88c3  51                       push ecx
010c88c4  c7850cfdffff05000000     mov dword ptr [ebp - 0x2f4], 5
010c88ce  ff15c0114000             call dword ptr [0x4011c0]
010c88d4  50                       push eax
010c88d5  ff154c124000             call dword ptr [0x40124c]
010c88db  d9fa                     fsqrt 
010c88dd  8b1560771801             mov edx, dword ptr [0x1187760]
010c88e3  a164771801               mov eax, dword ptr [0x1187764]
010c88e8  899524fdffff             mov dword ptr [ebp - 0x2dc], edx
010c88ee  8d8d60ffffff             lea ecx, [ebp - 0xa0]
010c88f4  898528fdffff             mov dword ptr [ebp - 0x2d8], eax
010c88fa  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c8900  51                       push ecx
010c8901  8d85ccfdffff             lea eax, [ebp - 0x234]
010c8907  52                       push edx
010c8908  50                       push eax
010c8909  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c8913  dd9d94fcffff             fstp qword ptr [ebp - 0x36c]
010c8919  ff15c0114000             call dword ptr [0x4011c0]
010c891f  50                       push eax
010c8920  ff154c124000             call dword ptr [0x40124c]
010c8926  d9fa                     fsqrt 
010c8928  8d8dfcfcffff             lea ecx, [ebp - 0x304]
010c892e  8d95dcfdffff             lea edx, [ebp - 0x224]
010c8934  51                       push ecx
010c8935  8d85acfdffff             lea eax, [ebp - 0x254]
010c893b  52                       push edx
010c893c  50                       push eax
010c893d  c785fcfcffff05000000     mov dword ptr [ebp - 0x304], 5
010c8947  dca594fcffff             fsub qword ptr [ebp - 0x36c]
010c894d  dd9d04fdffff             fstp qword ptr [ebp - 0x2fc]
010c8953  ff1504104000             call dword ptr [0x401004]
010c8959  8bd0                     mov edx, eax
010c895b  8d4de0                   lea ecx, [ebp - 0x20]
010c895e  ffd6                     call esi
010c8960  8b0d60771801             mov ecx, dword ptr [0x1187760]
010c8966  8b1564771801             mov edx, dword ptr [0x1187764]
010c896c  898d14fdffff             mov dword ptr [ebp - 0x2ec], ecx
010c8972  8d8560ffffff             lea eax, [ebp - 0xa0]
010c8978  899518fdffff             mov dword ptr [ebp - 0x2e8], edx
010c897e  8d8d0cfdffff             lea ecx, [ebp - 0x2f4]
010c8984  50                       push eax
010c8985  8d95bcfdffff             lea edx, [ebp - 0x244]
010c898b  51                       push ecx
010c898c  52                       push edx
010c898d  c7850cfdffff05000000     mov dword ptr [ebp - 0x2f4], 5
010c8997  ff15c0114000             call dword ptr [0x4011c0]
010c899d  50                       push eax
010c899e  ff154c124000             call dword ptr [0x40124c]
010c89a4  d9fa                     fsqrt 
010c89a6  a160771801               mov eax, dword ptr [0x1187760]
010c89ab  8b0d64771801             mov ecx, dword ptr [0x1187764]
010c89b1  898524fdffff             mov dword ptr [ebp - 0x2dc], eax
010c89b7  898d28fdffff             mov dword ptr [ebp - 0x2d8], ecx
010c89bd  dd9d94fcffff             fstp qword ptr [ebp - 0x36c]
010c89c3  8d954cffffff             lea edx, [ebp - 0xb4]
010c89c9  8d851cfdffff             lea eax, [ebp - 0x2e4]
010c89cf  52                       push edx
010c89d0  8d8dccfdffff             lea ecx, [ebp - 0x234]
010c89d6  50                       push eax
010c89d7  51                       push ecx
010c89d8  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c89e2  ff15c0114000             call dword ptr [0x4011c0]
010c89e8  50                       push eax
010c89e9  ff154c124000             call dword ptr [0x40124c]
010c89ef  d9fa                     fsqrt 
010c89f1  8d95fcfcffff             lea edx, [ebp - 0x304]
010c89f7  8d45e0                   lea eax, [ebp - 0x20]
010c89fa  52                       push edx
010c89fb  8d8dacfdffff             lea ecx, [ebp - 0x254]
010c8a01  50                       push eax
010c8a02  51                       push ecx
010c8a03  c785fcfcffff05000000     mov dword ptr [ebp - 0x304], 5
010c8a0d  dca594fcffff             fsub qword ptr [ebp - 0x36c]
010c8a13  dd9d04fdffff             fstp qword ptr [ebp - 0x2fc]
010c8a19  ff1504104000             call dword ptr [0x401004]
010c8a1f  8bd0                     mov edx, eax
010c8a21  8d4dc0                   lea ecx, [ebp - 0x40]
010c8a24  ffd6                     call esi
010c8a26  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c8a2c  8d8ddcfeffff             lea ecx, [ebp - 0x124]
010c8a32  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c8a38  c7851cfdffff02000000     mov dword ptr [ebp - 0x2e4], 2
010c8a42  ffd6                     call esi
010c8a44  8d95dcfeffff             lea edx, [ebp - 0x124]
010c8a4a  8d45e0                   lea eax, [ebp - 0x20]
010c8a4d  52                       push edx
010c8a4e  8d8dacfeffff             lea ecx, [ebp - 0x154]
010c8a54  50                       push eax
010c8a55  8d95ccfdffff             lea edx, [ebp - 0x234]
010c8a5b  51                       push ecx
010c8a5c  52                       push edx
010c8a5d  ff15c0114000             call dword ptr [0x4011c0]
010c8a63  50                       push eax
010c8a64  8d85bcfdffff             lea eax, [ebp - 0x244]
010c8a6a  50                       push eax
010c8a6b  ff1570124000             call dword ptr [0x401270]
010c8a71  8bd0                     mov edx, eax
010c8a73  8d8d8cfeffff             lea ecx, [ebp - 0x174]
010c8a79  ffd6                     call esi
010c8a7b  8d8d8cfeffff             lea ecx, [ebp - 0x174]
010c8a81  8d55c0                   lea edx, [ebp - 0x40]
010c8a84  51                       push ecx
010c8a85  8d85acfeffff             lea eax, [ebp - 0x154]
010c8a8b  52                       push edx
010c8a8c  8d8dccfdffff             lea ecx, [ebp - 0x234]
010c8a92  50                       push eax
010c8a93  51                       push ecx
010c8a94  ff15c0114000             call dword ptr [0x4011c0]
010c8a9a  8d95bcfdffff             lea edx, [ebp - 0x244]
010c8aa0  50                       push eax
010c8aa1  52                       push edx
010c8aa2  ff1570124000             call dword ptr [0x401270]
010c8aa8  8bd0                     mov edx, eax
010c8aaa  8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
010c8ab0  ffd6                     call esi
010c8ab2  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c8ab8  8d8dfcfeffff             lea ecx, [ebp - 0x104]
010c8abe  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c8ac4  c7851cfdffff02000000     mov dword ptr [ebp - 0x2e4], 2
010c8ace  ffd6                     call esi
010c8ad0  8d858cfeffff             lea eax, [ebp - 0x174]
010c8ad6  50                       push eax
010c8ad7  ff154c124000             call dword ptr [0x40124c]
010c8add  d9ff                     fcos 
010c8adf  8d8dfcfeffff             lea ecx, [ebp - 0x104]
010c8ae5  8d95acfeffff             lea edx, [ebp - 0x154]
010c8aeb  51                       push ecx
010c8aec  8d851cfdffff             lea eax, [ebp - 0x2e4]
010c8af2  52                       push edx
010c8af3  8d8dccfdffff             lea ecx, [ebp - 0x234]
010c8af9  50                       push eax
010c8afa  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c8b04  51                       push ecx
010c8b05  dd9d24fdffff             fstp qword ptr [ebp - 0x2dc]
010c8b0b  ffd7                     call edi
010c8b0d  8d95bcfdffff             lea edx, [ebp - 0x244]
010c8b13  50                       push eax
010c8b14  52                       push edx
010c8b15  ff1570124000             call dword ptr [0x401270]
010c8b1b  8bd0                     mov edx, eax
010c8b1d  8d8dbcfeffff             lea ecx, [ebp - 0x144]
010c8b23  ffd6                     call esi
010c8b25  8d853cfeffff             lea eax, [ebp - 0x1c4]
010c8b2b  50                       push eax
010c8b2c  ff154c124000             call dword ptr [0x40124c]
010c8b32  d9ff                     fcos 
010c8b34  8d8dbcfeffff             lea ecx, [ebp - 0x144]
010c8b3a  8d95acfeffff             lea edx, [ebp - 0x154]
010c8b40  51                       push ecx
010c8b41  8d851cfdffff             lea eax, [ebp - 0x2e4]
010c8b47  52                       push edx
010c8b48  8d8dccfdffff             lea ecx, [ebp - 0x234]
010c8b4e  50                       push eax
010c8b4f  51                       push ecx
010c8b50  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c8b5a  dd9d24fdffff             fstp qword ptr [ebp - 0x2dc]
010c8b60  ffd7                     call edi
010c8b62  8d95bcfdffff             lea edx, [ebp - 0x244]
010c8b68  50                       push eax
010c8b69  52                       push edx
010c8b6a  ff1570124000             call dword ptr [0x401270]
010c8b70  8bd0                     mov edx, eax
010c8b72  8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010c8b78  ffd6                     call esi
010c8b7a  8b0d64771801             mov ecx, dword ptr [0x1187764]
010c8b80  a160771801               mov eax, dword ptr [0x1187760]
010c8b85  8b5508                   mov edx, dword ptr [ebp + 8]
010c8b88  898d28fdffff             mov dword ptr [ebp - 0x2d8], ecx
010c8b8e  8d8d0cfdffff             lea ecx, [ebp - 0x2f4]
010c8b94  898524fdffff             mov dword ptr [ebp - 0x2dc], eax
010c8b9a  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c8ba4  ff1520104000             call dword ptr [0x401020]
010c8baa  50                       push eax
010c8bab  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c8bb1  8d85ccfdffff             lea eax, [ebp - 0x234]
010c8bb7  52                       push edx
010c8bb8  50                       push eax
010c8bb9  ff15c0114000             call dword ptr [0x4011c0]
010c8bbf  50                       push eax
010c8bc0  ff154c124000             call dword ptr [0x40124c]
010c8bc6  d9fa                     fsqrt 
010c8bc8  8d95fcfcffff             lea edx, [ebp - 0x304]
010c8bce  8d8dccfeffff             lea ecx, [ebp - 0x134]
010c8bd4  c785fcfcffff05000000     mov dword ptr [ebp - 0x304], 5
010c8bde  dd9d04fdffff             fstp qword ptr [ebp - 0x2fc]
010c8be4  ffd6                     call esi
010c8be6  8d8d8cfeffff             lea ecx, [ebp - 0x174]
010c8bec  51                       push ecx
010c8bed  ff154c124000             call dword ptr [0x40124c]
010c8bf3  d9fe                     fsin 
010c8bf5  8d95ccfeffff             lea edx, [ebp - 0x134]
010c8bfb  8d85acfeffff             lea eax, [ebp - 0x154]
010c8c01  52                       push edx
010c8c02  8d8d1cfdffff             lea ecx, [ebp - 0x2e4]
010c8c08  50                       push eax
010c8c09  8d95ccfdffff             lea edx, [ebp - 0x234]
010c8c0f  51                       push ecx
010c8c10  52                       push edx
010c8c11  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c8c1b  dd9d24fdffff             fstp qword ptr [ebp - 0x2dc]
010c8c21  ffd7                     call edi
010c8c23  50                       push eax
010c8c24  8d85bcfdffff             lea eax, [ebp - 0x244]
010c8c2a  50                       push eax
010c8c2b  ff1570124000             call dword ptr [0x401270]
010c8c31  8bd0                     mov edx, eax
010c8c33  8d8d6cfeffff             lea ecx, [ebp - 0x194]
010c8c39  ffd6                     call esi
010c8c3b  8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
010c8c41  51                       push ecx
010c8c42  ff154c124000             call dword ptr [0x40124c]
010c8c48  d9fe                     fsin 
010c8c4a  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c8c54  8d956cfeffff             lea edx, [ebp - 0x194]
010c8c5a  dd9d24fdffff             fstp qword ptr [ebp - 0x2dc]
010c8c60  8d85acfeffff             lea eax, [ebp - 0x154]
010c8c66  52                       push edx
010c8c67  8d8d1cfdffff             lea ecx, [ebp - 0x2e4]
010c8c6d  50                       push eax
010c8c6e  8d95ccfdffff             lea edx, [ebp - 0x234]
010c8c74  51                       push ecx
010c8c75  52                       push edx
010c8c76  ffd7                     call edi
010c8c78  50                       push eax
010c8c79  8d85bcfdffff             lea eax, [ebp - 0x244]
010c8c7f  50                       push eax
010c8c80  ff1570124000             call dword ptr [0x401270]
010c8c86  8bd0                     mov edx, eax
010c8c88  8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010c8c8e  ffd6                     call esi
010c8c90  a144861801               mov eax, dword ptr [0x1188644]
010c8c95  8d95fcfeffff             lea edx, [ebp - 0x104]
010c8c9b  8b4814                   mov ecx, dword ptr [eax + 0x14]
010c8c9e  c1e104                   shl ecx, 4
010c8ca1  898d7cfcffff             mov dword ptr [ebp - 0x384], ecx
010c8ca7  8b480c                   mov ecx, dword ptr [eax + 0xc]
010c8caa  8b857cfcffff             mov eax, dword ptr [ebp - 0x384]
010c8cb0  2bc8                     sub ecx, eax
010c8cb2  83c110                   add ecx, 0x10
010c8cb5  ff158c124000             call dword ptr [0x40128c]
010c8cbb  a148861801               mov eax, dword ptr [0x1188648]
010c8cc0  8d95ccfeffff             lea edx, [ebp - 0x134]
010c8cc6  8b4814                   mov ecx, dword ptr [eax + 0x14]
010c8cc9  c1e104                   shl ecx, 4
010c8ccc  898d78fcffff             mov dword ptr [ebp - 0x388], ecx
010c8cd2  8b480c                   mov ecx, dword ptr [eax + 0xc]
010c8cd5  8b8578fcffff             mov eax, dword ptr [ebp - 0x388]
010c8cdb  2bc8                     sub ecx, eax
010c8cdd  83c110                   add ecx, 0x10
010c8ce0  ff158c124000             call dword ptr [0x40128c]
010c8ce6  a144861801               mov eax, dword ptr [0x1188644]
010c8ceb  b902000000               mov ecx, 2
010c8cf0  8d95bcfeffff             lea edx, [ebp - 0x144]
010c8cf6  2b4814                   sub ecx, dword ptr [eax + 0x14]
010c8cf9  c1e104                   shl ecx, 4
010c8cfc  03480c                   add ecx, dword ptr [eax + 0xc]
010c8cff  ff158c124000             call dword ptr [0x40128c]
010c8d05  a148861801               mov eax, dword ptr [0x1188648]
010c8d0a  b902000000               mov ecx, 2
010c8d0f  8d956cfeffff             lea edx, [ebp - 0x194]
010c8d15  2b4814                   sub ecx, dword ptr [eax + 0x14]
010c8d18  c1e104                   shl ecx, 4
010c8d1b  03480c                   add ecx, dword ptr [eax + 0xc]
010c8d1e  ff158c124000             call dword ptr [0x40128c]
010c8d24  a144861801               mov eax, dword ptr [0x1188644]
010c8d29  b903000000               mov ecx, 3
010c8d2e  8d955cfeffff             lea edx, [ebp - 0x1a4]
010c8d34  2b4814                   sub ecx, dword ptr [eax + 0x14]
010c8d37  c1e104                   shl ecx, 4
010c8d3a  03480c                   add ecx, dword ptr [eax + 0xc]
010c8d3d  ff158c124000             call dword ptr [0x40128c]
010c8d43  a148861801               mov eax, dword ptr [0x1188648]
010c8d48  b903000000               mov ecx, 3
010c8d4d  8d952cfeffff             lea edx, [ebp - 0x1d4]
010c8d53  2b4814                   sub ecx, dword ptr [eax + 0x14]
010c8d56  c1e104                   shl ecx, 4
010c8d59  03480c                   add ecx, dword ptr [eax + 0xc]
010c8d5c  ff158c124000             call dword ptr [0x40128c]
010c8d62  8b1544861801             mov edx, dword ptr [0x1188644]
010c8d68  a148861801               mov eax, dword ptr [0x1188648]
010c8d6d  8b5214                   mov edx, dword ptr [edx + 0x14]
010c8d70  8b4814                   mov ecx, dword ptr [eax + 0x14]
010c8d73  899574fcffff             mov dword ptr [ebp - 0x38c], edx
010c8d79  8b1544861801             mov edx, dword ptr [0x1188644]
010c8d7f  8b400c                   mov eax, dword ptr [eax + 0xc]
010c8d82  8b520c                   mov edx, dword ptr [edx + 0xc]
010c8d85  899570fcffff             mov dword ptr [ebp - 0x390], edx
010c8d8b  ba02000000               mov edx, 2
010c8d90  2bd1                     sub edx, ecx
010c8d92  c1e204                   shl edx, 4
010c8d95  c1e104                   shl ecx, 4
010c8d98  03d0                     add edx, eax
010c8d9a  2bc1                     sub eax, ecx
010c8d9c  83c010                   add eax, 0x10
010c8d9f  52                       push edx
010c8da0  50                       push eax
010c8da1  8d85ccfdffff             lea eax, [ebp - 0x234]
010c8da7  50                       push eax
010c8da8  ff1504104000             call dword ptr [0x401004]
010c8dae  8b8d74fcffff             mov ecx, dword ptr [ebp - 0x38c]
010c8db4  ba02000000               mov edx, 2
010c8db9  2bd1                     sub edx, ecx
010c8dbb  50                       push eax
010c8dbc  8b8570fcffff             mov eax, dword ptr [ebp - 0x390]
010c8dc2  c1e204                   shl edx, 4
010c8dc5  c1e104                   shl ecx, 4
010c8dc8  03d0                     add edx, eax
010c8dca  2bc1                     sub eax, ecx
010c8dcc  83c010                   add eax, 0x10
010c8dcf  52                       push edx
010c8dd0  50                       push eax
010c8dd1  8d85bcfdffff             lea eax, [ebp - 0x244]
010c8dd7  50                       push eax
010c8dd8  ff1504104000             call dword ptr [0x401004]
010c8dde  8d8dacfdffff             lea ecx, [ebp - 0x254]
010c8de4  50                       push eax
010c8de5  51                       push ecx
010c8de6  ff15c0114000             call dword ptr [0x4011c0]
010c8dec  8bd0                     mov edx, eax
010c8dee  a140861801               mov eax, dword ptr [0x1188640]
010c8df3  b902000000               mov ecx, 2
010c8df8  2b4814                   sub ecx, dword ptr [eax + 0x14]
010c8dfb  c1e104                   shl ecx, 4
010c8dfe  03480c                   add ecx, dword ptr [eax + 0xc]
010c8e01  ffd6                     call esi
010c8e03  8b1544861801             mov edx, dword ptr [0x1188644]
010c8e09  8b0d48861801             mov ecx, dword ptr [0x1188648]
010c8e0f  8b5214                   mov edx, dword ptr [edx + 0x14]
010c8e12  8b4114                   mov eax, dword ptr [ecx + 0x14]
010c8e15  899574fcffff             mov dword ptr [ebp - 0x38c], edx
010c8e1b  8b1544861801             mov edx, dword ptr [0x1188644]
010c8e21  8b490c                   mov ecx, dword ptr [ecx + 0xc]
010c8e24  8b520c                   mov edx, dword ptr [edx + 0xc]
010c8e27  899570fcffff             mov dword ptr [ebp - 0x390], edx
010c8e2d  ba03000000               mov edx, 3
010c8e32  2bd0                     sub edx, eax
010c8e34  c1e204                   shl edx, 4
010c8e37  03d1                     add edx, ecx
010c8e39  52                       push edx
010c8e3a  ba02000000               mov edx, 2
010c8e3f  2bd0                     sub edx, eax
010c8e41  8d85ccfdffff             lea eax, [ebp - 0x234]
010c8e47  c1e204                   shl edx, 4
010c8e4a  03d1                     add edx, ecx
010c8e4c  52                       push edx
010c8e4d  50                       push eax
010c8e4e  ff1504104000             call dword ptr [0x401004]
010c8e54  8b8d70fcffff             mov ecx, dword ptr [ebp - 0x390]
010c8e5a  50                       push eax
010c8e5b  8b8574fcffff             mov eax, dword ptr [ebp - 0x38c]
010c8e61  ba03000000               mov edx, 3
010c8e66  2bd0                     sub edx, eax
010c8e68  c1e204                   shl edx, 4
010c8e6b  03d1                     add edx, ecx
010c8e6d  52                       push edx
010c8e6e  ba02000000               mov edx, 2
010c8e73  2bd0                     sub edx, eax
010c8e75  8d85bcfdffff             lea eax, [ebp - 0x244]
010c8e7b  c1e204                   shl edx, 4
010c8e7e  03d1                     add edx, ecx
010c8e80  52                       push edx
010c8e81  50                       push eax
010c8e82  ff1504104000             call dword ptr [0x401004]
010c8e88  8d8dacfdffff             lea ecx, [ebp - 0x254]
010c8e8e  50                       push eax
010c8e8f  51                       push ecx
010c8e90  ff15c0114000             call dword ptr [0x4011c0]
010c8e96  8bd0                     mov edx, eax
010c8e98  a140861801               mov eax, dword ptr [0x1188640]
010c8e9d  b903000000               mov ecx, 3
010c8ea2  2b4814                   sub ecx, dword ptr [eax + 0x14]
010c8ea5  c1e104                   shl ecx, 4
010c8ea8  03480c                   add ecx, dword ptr [eax + 0xc]
010c8eab  ffd6                     call esi
010c8ead  b802000000               mov eax, 2
010c8eb2  898524fdffff             mov dword ptr [ebp - 0x2dc], eax
010c8eb8  89851cfdffff             mov dword ptr [ebp - 0x2e4], eax
010c8ebe  8bc8                     mov ecx, eax
010c8ec0  a140861801               mov eax, dword ptr [0x1188640]
010c8ec5  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c8ecb  52                       push edx
010c8ecc  8b5014                   mov edx, dword ptr [eax + 0x14]
010c8ecf  2bca                     sub ecx, edx
010c8ed1  8b500c                   mov edx, dword ptr [eax + 0xc]
010c8ed4  c1e104                   shl ecx, 4
010c8ed7  03ca                     add ecx, edx
010c8ed9  8d95ccfdffff             lea edx, [ebp - 0x234]
010c8edf  51                       push ecx
010c8ee0  52                       push edx
010c8ee1  ffd7                     call edi
010c8ee3  50                       push eax
010c8ee4  a140861801               mov eax, dword ptr [0x1188640]
010c8ee9  b903000000               mov ecx, 3
010c8eee  8b5014                   mov edx, dword ptr [eax + 0x14]
010c8ef1  2bca                     sub ecx, edx
010c8ef3  8b500c                   mov edx, dword ptr [eax + 0xc]
010c8ef6  c1e104                   shl ecx, 4
010c8ef9  03ca                     add ecx, edx
010c8efb  8d95bcfdffff             lea edx, [ebp - 0x244]
010c8f01  51                       push ecx
010c8f02  52                       push edx
010c8f03  ff1504104000             call dword ptr [0x401004]
010c8f09  8bd0                     mov edx, eax
010c8f0b  a140861801               mov eax, dword ptr [0x1188640]
010c8f10  8b4814                   mov ecx, dword ptr [eax + 0x14]
010c8f13  c1e104                   shl ecx, 4
010c8f16  898d6cfcffff             mov dword ptr [ebp - 0x394], ecx
010c8f1c  8b480c                   mov ecx, dword ptr [eax + 0xc]
010c8f1f  8b856cfcffff             mov eax, dword ptr [ebp - 0x394]
010c8f25  2bc8                     sub ecx, eax
010c8f27  83c110                   add ecx, 0x10
010c8f2a  ffd6                     call esi
010c8f2c  a140861801               mov eax, dword ptr [0x1188640]
010c8f31  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c8f37  c7851cfdffff02800000     mov dword ptr [ebp - 0x2e4], 0x8002
010c8f41  8b4814                   mov ecx, dword ptr [eax + 0x14]
010c8f44  8b500c                   mov edx, dword ptr [eax + 0xc]
010c8f47  c1e104                   shl ecx, 4
010c8f4a  2bd1                     sub edx, ecx
010c8f4c  8d851cfdffff             lea eax, [ebp - 0x2e4]
010c8f52  83c210                   add edx, 0x10
010c8f55  52                       push edx
010c8f56  50                       push eax
010c8f57  ff150c114000             call dword ptr [0x40110c]
010c8f5d  6685c0                   test ax, ax
010c8f60  7437                     je 0x10c8f99
010c8f62  a140861801               mov eax, dword ptr [0x1188640]
010c8f67  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c8f6d  c7851cfdffff02000000     mov dword ptr [ebp - 0x2e4], 2
010c8f77  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c8f7d  8b4814                   mov ecx, dword ptr [eax + 0x14]
010c8f80  c1e104                   shl ecx, 4
010c8f83  898d68fcffff             mov dword ptr [ebp - 0x398], ecx
010c8f89  8b480c                   mov ecx, dword ptr [eax + 0xc]
010c8f8c  8b8568fcffff             mov eax, dword ptr [ebp - 0x398]
010c8f92  2bc8                     sub ecx, eax
010c8f94  83c110                   add ecx, 0x10
010c8f97  ffd6                     call esi
010c8f99  c7855cffffff03000000     mov dword ptr [ebp - 0xa4], 3
010c8fa3  8b855cffffff             mov eax, dword ptr [ebp - 0xa4]
010c8fa9  53                       push ebx
010c8faa  40                       inc eax
010c8fab  50                       push eax
010c8fac  6a01                     push 1
010c8fae  6a0c                     push 0xc
010c8fb0  6840861801               push 0x1188640
010c8fb5  6a10                     push 0x10
010c8fb7  6880080000               push 0x880
010c8fbc  89855cffffff             mov dword ptr [ebp - 0xa4], eax
010c8fc2  ff1570114000             call dword ptr [0x401170]
010c8fc8  8b8d5cffffff             mov ecx, dword ptr [ebp - 0xa4]
010c8fce  53                       push ebx
010c8fcf  51                       push ecx
010c8fd0  6a01                     push 1
010c8fd2  6a0c                     push 0xc
010c8fd4  6844861801               push 0x1188644
010c8fd9  6a10                     push 0x10
010c8fdb  6880080000               push 0x880
010c8fe0  ff1570114000             call dword ptr [0x401170]
010c8fe6  8b955cffffff             mov edx, dword ptr [ebp - 0xa4]
010c8fec  53                       push ebx
010c8fed  52                       push edx
010c8fee  6a01                     push 1
010c8ff0  6a0c                     push 0xc
010c8ff2  6848861801               push 0x1188648
010c8ff7  6a10                     push 0x10
010c8ff9  6880080000               push 0x880
010c8ffe  ff1570114000             call dword ptr [0x401170]
010c9004  83c454                   add esp, 0x54
010c9007  8d859cfeffff             lea eax, [ebp - 0x164]
010c900d  8d8dacfeffff             lea ecx, [ebp - 0x154]
010c9013  8d95ccfdffff             lea edx, [ebp - 0x234]
010c9019  50                       push eax
010c901a  51                       push ecx
010c901b  52                       push edx
010c901c  ff1570124000             call dword ptr [0x401270]
010c9022  8bd0                     mov edx, eax
010c9024  8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010c902a  ffd6                     call esi
010c902c  8d8570ffffff             lea eax, [ebp - 0x90]
010c9032  8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010c9038  50                       push eax
010c9039  8d95acfdffff             lea edx, [ebp - 0x254]
010c903f  51                       push ecx
010c9040  52                       push edx
010c9041  c78524fdffff00000000     mov dword ptr [ebp - 0x2dc], 0
010c904b  c78528fdffff0000d03f     mov dword ptr [ebp - 0x2d8], 0x3fd00000
010c9055  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c905f  c78504fdffff01000000     mov dword ptr [ebp - 0x2fc], 1
010c9069  c785fcfcffff02000000     mov dword ptr [ebp - 0x304], 2
010c9073  ffd7                     call edi
010c9075  50                       push eax
010c9076  ff154c124000             call dword ptr [0x40124c]
010c907c  d9ea                     fldl2e 
010c907e  8d8570ffffff             lea eax, [ebp - 0x90]
010c9084  8d8d7cfdffff             lea ecx, [ebp - 0x284]
010c908a  50                       push eax
010c908b  51                       push ecx
010c908c  c785dcfcffff05000000     mov dword ptr [ebp - 0x324], 5
010c9096  c785d4fcffff01000000     mov dword ptr [ebp - 0x32c], 1
010c90a0  c785ccfcffff02000000     mov dword ptr [ebp - 0x334], 2
010c90aa  dec9                     fmulp st(1)
010c90ac  d9c0                     fld st(0)
010c90ae  d9fc                     frndint 
010c90b0  d9c9                     fxch st(1)
010c90b2  d8e1                     fsub st(1)
010c90b4  d9f0                     f2xm1 
010c90b6  d9e8                     fld1 
010c90b8  dec1                     faddp st(1)
010c90ba  d9fd                     fscale 
010c90bc  ddd9                     fstp st(1)
010c90be  dd9de4fcffff             fstp qword ptr [ebp - 0x31c]
010c90c4  ff15c0124000             call dword ptr [0x4012c0]
010c90ca  50                       push eax
010c90cb  8d954cfeffff             lea edx, [ebp - 0x1b4]
010c90d1  8d856cfdffff             lea eax, [ebp - 0x294]
010c90d7  52                       push edx
010c90d8  50                       push eax
010c90d9  ffd7                     call edi
010c90db  50                       push eax
010c90dc  ff154c124000             call dword ptr [0x40124c]
010c90e2  d9ea                     fldl2e 
010c90e4  8b5508                   mov edx, dword ptr [ebp + 8]
010c90e7  8d8d1cfdffff             lea ecx, [ebp - 0x2e4]
010c90ed  b802000000               mov eax, 2
010c90f2  51                       push ecx
010c90f3  8d8d0cfdffff             lea ecx, [ebp - 0x2f4]
010c90f9  c785acfcffff05000000     mov dword ptr [ebp - 0x354], 5
010c9103  8985a4fcffff             mov dword ptr [ebp - 0x35c], eax
010c9109  89859cfcffff             mov dword ptr [ebp - 0x364], eax
010c910f  dec9                     fmulp st(1)
010c9111  d9c0                     fld st(0)
010c9113  d9fc                     frndint 
010c9115  d9c9                     fxch st(1)
010c9117  d8e1                     fsub st(1)
010c9119  d9f0                     f2xm1 
010c911b  d9e8                     fld1 
010c911d  dec1                     faddp st(1)
010c911f  d9fd                     fscale 
010c9121  ddd9                     fstp st(1)
010c9123  dd9db4fcffff             fstp qword ptr [ebp - 0x34c]
010c9129  ff1520104000             call dword ptr [0x401020]
010c912f  8d95ccfdffff             lea edx, [ebp - 0x234]
010c9135  50                       push eax
010c9136  52                       push edx
010c9137  ffd7                     call edi
010c9139  8b5514                   mov edx, dword ptr [ebp + 0x14]
010c913c  50                       push eax
010c913d  8d85fcfcffff             lea eax, [ebp - 0x304]
010c9143  8d8decfcffff             lea ecx, [ebp - 0x314]
010c9149  50                       push eax
010c914a  ff1520104000             call dword ptr [0x401020]
010c9150  8d8dbcfdffff             lea ecx, [ebp - 0x244]
010c9156  50                       push eax
010c9157  51                       push ecx
010c9158  ff1570124000             call dword ptr [0x401270]
010c915e  50                       push eax
010c915f  8d95dcfcffff             lea edx, [ebp - 0x324]
010c9165  8d859cfdffff             lea eax, [ebp - 0x264]
010c916b  52                       push edx
010c916c  50                       push eax
010c916d  ffd7                     call edi
010c916f  8b5514                   mov edx, dword ptr [ebp + 0x14]
010c9172  8d8dccfcffff             lea ecx, [ebp - 0x334]
010c9178  50                       push eax
010c9179  51                       push ecx
010c917a  8d8dbcfcffff             lea ecx, [ebp - 0x344]
010c9180  ff1520104000             call dword ptr [0x401020]
010c9186  8d958cfdffff             lea edx, [ebp - 0x274]
010c918c  50                       push eax
010c918d  52                       push edx
010c918e  ff1504104000             call dword ptr [0x401004]
010c9194  50                       push eax
010c9195  8d85acfcffff             lea eax, [ebp - 0x354]
010c919b  8d8d5cfdffff             lea ecx, [ebp - 0x2a4]
010c91a1  50                       push eax
010c91a2  51                       push ecx
010c91a3  ffd7                     call edi
010c91a5  8d954cfdffff             lea edx, [ebp - 0x2b4]
010c91ab  50                       push eax
010c91ac  52                       push edx
010c91ad  ff1570124000             call dword ptr [0x401270]
010c91b3  50                       push eax
010c91b4  8d859cfcffff             lea eax, [ebp - 0x364]
010c91ba  8d8d3cfdffff             lea ecx, [ebp - 0x2c4]
010c91c0  50                       push eax
010c91c1  51                       push ecx
010c91c2  ff15d0104000             call dword ptr [0x4010d0]
010c91c8  8d952cfdffff             lea edx, [ebp - 0x2d4]
010c91ce  50                       push eax
010c91cf  52                       push edx
010c91d0  ffd7                     call edi
010c91d2  8bd0                     mov edx, eax
010c91d4  8d8d3cffffff             lea ecx, [ebp - 0xc4]
010c91da  ffd6                     call esi
010c91dc  8d854cfdffff             lea eax, [ebp - 0x2b4]
010c91e2  8d8dbcfdffff             lea ecx, [ebp - 0x244]
010c91e8  50                       push eax
010c91e9  51                       push ecx
010c91ea  6a02                     push 2
010c91ec  ff1548104000             call dword ptr [0x401048]
010c91f2  83c40c                   add esp, 0xc
010c91f5  8d954cffffff             lea edx, [ebp - 0xb4]
010c91fb  52                       push edx
010c91fc  ff154c124000             call dword ptr [0x40124c]
010c9202  d9fa                     fsqrt 
010c9204  8d8560ffffff             lea eax, [ebp - 0xa0]
010c920a  50                       push eax
010c920b  dd9d94fcffff             fstp qword ptr [ebp - 0x36c]
010c9211  ff154c124000             call dword ptr [0x40124c]
010c9217  d9fa                     fsqrt 
010c9219  6800000040               push 0x40000000
010c921e  53                       push ebx
010c921f  83ec08                   sub esp, 8
010c9222  dd8594fcffff             fld qword ptr [ebp - 0x36c]
010c9228  dcc0                     fadd st(0), st(0)
010c922a  d8e1                     fsub st(1)
010c922c  dd1c24                   fstp qword ptr [esp]
010c922f  ddd8                     fstp st(0)
010c9231  ff1548124000             call dword ptr [0x401248]
010c9237  dd9d24fdffff             fstp qword ptr [ebp - 0x2dc]
010c923d  8d8d3cffffff             lea ecx, [ebp - 0xc4]
010c9243  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c9249  51                       push ecx
010c924a  8d85ccfdffff             lea eax, [ebp - 0x234]
010c9250  52                       push edx
010c9251  50                       push eax
010c9252  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c925c  ff1504104000             call dword ptr [0x401004]
010c9262  8bd0                     mov edx, eax
010c9264  8d8d1cffffff             lea ecx, [ebp - 0xe4]
010c926a  ffd6                     call esi
010c926c  8d8dccfeffff             lea ecx, [ebp - 0x134]
010c9272  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c9278  51                       push ecx
010c9279  8d852cfeffff             lea eax, [ebp - 0x1d4]
010c927f  52                       push edx
010c9280  8d8d6cfeffff             lea ecx, [ebp - 0x194]
010c9286  50                       push eax
010c9287  8d95ccfdffff             lea edx, [ebp - 0x234]
010c928d  51                       push ecx
010c928e  52                       push edx
010c928f  c78524fdffff03000000     mov dword ptr [ebp - 0x2dc], 3
010c9299  c7851cfdffff02000000     mov dword ptr [ebp - 0x2e4], 2
010c92a3  ff1504104000             call dword ptr [0x401004]
010c92a9  50                       push eax
010c92aa  8d85bcfdffff             lea eax, [ebp - 0x244]
010c92b0  50                       push eax
010c92b1  ffd7                     call edi
010c92b3  8d8dacfdffff             lea ecx, [ebp - 0x254]
010c92b9  50                       push eax
010c92ba  51                       push ecx
010c92bb  ff1570124000             call dword ptr [0x401270]
010c92c1  8bd0                     mov edx, eax
010c92c3  8d4da0                   lea ecx, [ebp - 0x60]
010c92c6  ffd6                     call esi
010c92c8  dd0560771801             fld qword ptr [0x1187760]
010c92ce  8d951cffffff             lea edx, [ebp - 0xe4]
010c92d4  8d851cfdffff             lea eax, [ebp - 0x2e4]
010c92da  dcc0                     fadd st(0), st(0)
010c92dc  52                       push edx
010c92dd  8d4da0                   lea ecx, [ebp - 0x60]
010c92e0  50                       push eax
010c92e1  8d95ccfdffff             lea edx, [ebp - 0x234]
010c92e7  51                       push ecx
010c92e8  52                       push edx
010c92e9  dd9d24fdffff             fstp qword ptr [ebp - 0x2dc]
010c92ef  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c92f9  ffd7                     call edi
010c92fb  50                       push eax
010c92fc  8d85bcfdffff             lea eax, [ebp - 0x244]
010c9302  50                       push eax
010c9303  ff15c0114000             call dword ptr [0x4011c0]
010c9309  8bd0                     mov edx, eax
010c930b  8d4db0                   lea ecx, [ebp - 0x50]
010c930e  ffd6                     call esi
010c9310  8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
010c9316  8d55b0                   lea edx, [ebp - 0x50]
010c9319  51                       push ecx
010c931a  8d85acfeffff             lea eax, [ebp - 0x154]
010c9320  52                       push edx
010c9321  8d8dccfdffff             lea ecx, [ebp - 0x234]
010c9327  50                       push eax
010c9328  51                       push ecx
010c9329  ff15c0114000             call dword ptr [0x4011c0]
010c932f  8d95bcfdffff             lea edx, [ebp - 0x244]
010c9335  50                       push eax
010c9336  52                       push edx
010c9337  ff1570124000             call dword ptr [0x401270]
010c933d  8bd0                     mov edx, eax
010c933f  8d8dfcfdffff             lea ecx, [ebp - 0x204]
010c9345  ffd6                     call esi
010c9347  8d85fcfdffff             lea eax, [ebp - 0x204]
010c934d  50                       push eax
010c934e  ff154c124000             call dword ptr [0x40124c]
010c9354  d9ff                     fcos 
010c9356  8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010c935c  8d95acfeffff             lea edx, [ebp - 0x154]
010c9362  51                       push ecx
010c9363  8d851cfdffff             lea eax, [ebp - 0x2e4]
010c9369  52                       push edx
010c936a  8d8dccfdffff             lea ecx, [ebp - 0x234]
010c9370  50                       push eax
010c9371  51                       push ecx
010c9372  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c937c  dd9d24fdffff             fstp qword ptr [ebp - 0x2dc]
010c9382  ffd7                     call edi
010c9384  8d95bcfdffff             lea edx, [ebp - 0x244]
010c938a  50                       push eax
010c938b  52                       push edx
010c938c  ff1570124000             call dword ptr [0x401270]
010c9392  8bd0                     mov edx, eax
010c9394  8d8d1cfeffff             lea ecx, [ebp - 0x1e4]
010c939a  ffd6                     call esi
010c939c  8d85fcfdffff             lea eax, [ebp - 0x204]
010c93a2  50                       push eax
010c93a3  ff154c124000             call dword ptr [0x40124c]
010c93a9  d9fe                     fsin 
010c93ab  8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010c93b1  8d95acfeffff             lea edx, [ebp - 0x154]
010c93b7  51                       push ecx
010c93b8  8d851cfdffff             lea eax, [ebp - 0x2e4]
010c93be  52                       push edx
010c93bf  8d8dccfdffff             lea ecx, [ebp - 0x234]
010c93c5  50                       push eax
010c93c6  51                       push ecx
010c93c7  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c93d1  dd9d24fdffff             fstp qword ptr [ebp - 0x2dc]
010c93d7  ffd7                     call edi
010c93d9  8d95bcfdffff             lea edx, [ebp - 0x244]
010c93df  50                       push eax
010c93e0  52                       push edx
010c93e1  ff1570124000             call dword ptr [0x401270]
010c93e7  8bd0                     mov edx, eax
010c93e9  8d8decfdffff             lea ecx, [ebp - 0x214]
010c93ef  ffd6                     call esi
010c93f1  8d954cfeffff             lea edx, [ebp - 0x1b4]
010c93f7  8d8d9cfeffff             lea ecx, [ebp - 0x164]
010c93fd  ff158c124000             call dword ptr [0x40128c]
010c9403  8d954cffffff             lea edx, [ebp - 0xb4]
010c9409  8d8d60ffffff             lea ecx, [ebp - 0xa0]
010c940f  ff158c124000             call dword ptr [0x40128c]
010c9415  8d953cffffff             lea edx, [ebp - 0xc4]
010c941b  8d8d4cffffff             lea ecx, [ebp - 0xb4]
010c9421  ff158c124000             call dword ptr [0x40128c]
010c9427  8d951cffffff             lea edx, [ebp - 0xe4]
010c942d  8d8d2cffffff             lea ecx, [ebp - 0xd4]
010c9433  ff158c124000             call dword ptr [0x40128c]
010c9439  8d95fcfdffff             lea edx, [ebp - 0x204]
010c943f  8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
010c9445  ff158c124000             call dword ptr [0x40128c]
010c944b  8d95bcfeffff             lea edx, [ebp - 0x144]
010c9451  8d8dfcfeffff             lea ecx, [ebp - 0x104]
010c9457  ff158c124000             call dword ptr [0x40128c]
010c945d  8d955cfeffff             lea edx, [ebp - 0x1a4]
010c9463  8d8dbcfeffff             lea ecx, [ebp - 0x144]
010c9469  ff158c124000             call dword ptr [0x40128c]
010c946f  8d951cfeffff             lea edx, [ebp - 0x1e4]
010c9475  8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010c947b  ff158c124000             call dword ptr [0x40128c]
010c9481  8d956cfeffff             lea edx, [ebp - 0x194]
010c9487  8d8dccfeffff             lea ecx, [ebp - 0x134]
010c948d  ff158c124000             call dword ptr [0x40128c]
010c9493  8d952cfeffff             lea edx, [ebp - 0x1d4]
010c9499  8d8d6cfeffff             lea ecx, [ebp - 0x194]
010c949f  ff158c124000             call dword ptr [0x40128c]
010c94a5  8d95ecfdffff             lea edx, [ebp - 0x214]
010c94ab  8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010c94b1  ff158c124000             call dword ptr [0x40128c]
010c94b7  a144861801               mov eax, dword ptr [0x1188644]
010c94bc  8b8d5cffffff             mov ecx, dword ptr [ebp - 0xa4]
010c94c2  8d951cfeffff             lea edx, [ebp - 0x1e4]
010c94c8  2b4814                   sub ecx, dword ptr [eax + 0x14]
010c94cb  c1e104                   shl ecx, 4
010c94ce  03480c                   add ecx, dword ptr [eax + 0xc]
010c94d1  ff158c124000             call dword ptr [0x40128c]
010c94d7  a148861801               mov eax, dword ptr [0x1188648]
010c94dc  8b8d5cffffff             mov ecx, dword ptr [ebp - 0xa4]
010c94e2  8d95ecfdffff             lea edx, [ebp - 0x214]
010c94e8  2b4814                   sub ecx, dword ptr [eax + 0x14]
010c94eb  c1e104                   shl ecx, 4
010c94ee  03480c                   add ecx, dword ptr [eax + 0xc]
010c94f1  ff158c124000             call dword ptr [0x40128c]
010c94f7  8b955cffffff             mov edx, dword ptr [ebp - 0xa4]
010c94fd  8b0d48861801             mov ecx, dword ptr [0x1188648]
010c9503  8bc2                     mov eax, edx
010c9505  2b4114                   sub eax, dword ptr [ecx + 0x14]
010c9508  8b490c                   mov ecx, dword ptr [ecx + 0xc]
010c950b  898d64fcffff             mov dword ptr [ebp - 0x39c], ecx
010c9511  8b0d44861801             mov ecx, dword ptr [0x1188644]
010c9517  2b5114                   sub edx, dword ptr [ecx + 0x14]
010c951a  899560fcffff             mov dword ptr [ebp - 0x3a0], edx
010c9520  8b510c                   mov edx, dword ptr [ecx + 0xc]
010c9523  8b8d64fcffff             mov ecx, dword ptr [ebp - 0x39c]
010c9529  899570fcffff             mov dword ptr [ebp - 0x390], edx
010c952f  8bd0                     mov edx, eax
010c9531  c1e204                   shl edx, 4
010c9534  c1e004                   shl eax, 4
010c9537  03d1                     add edx, ecx
010c9539  8d4408f0                 lea eax, [eax + ecx - 0x10]
010c953d  52                       push edx
010c953e  8d8dccfdffff             lea ecx, [ebp - 0x234]
010c9544  50                       push eax
010c9545  51                       push ecx
010c9546  ff1504104000             call dword ptr [0x401004]
010c954c  8b8d70fcffff             mov ecx, dword ptr [ebp - 0x390]
010c9552  50                       push eax
010c9553  8b8560fcffff             mov eax, dword ptr [ebp - 0x3a0]
010c9559  8bd0                     mov edx, eax
010c955b  c1e204                   shl edx, 4
010c955e  c1e004                   shl eax, 4
010c9561  03d1                     add edx, ecx
010c9563  8d4408f0                 lea eax, [eax + ecx - 0x10]
010c9567  52                       push edx
010c9568  8d8dbcfdffff             lea ecx, [ebp - 0x244]
010c956e  50                       push eax
010c956f  51                       push ecx
010c9570  ff1504104000             call dword ptr [0x401004]
010c9576  8d95acfdffff             lea edx, [ebp - 0x254]
010c957c  50                       push eax
010c957d  52                       push edx
010c957e  ff15c0114000             call dword ptr [0x4011c0]
010c9584  8b8d5cffffff             mov ecx, dword ptr [ebp - 0xa4]
010c958a  8bd0                     mov edx, eax
010c958c  a140861801               mov eax, dword ptr [0x1188640]
010c9591  2b4814                   sub ecx, dword ptr [eax + 0x14]
010c9594  c1e104                   shl ecx, 4
010c9597  03480c                   add ecx, dword ptr [eax + 0xc]
010c959a  ffd6                     call esi
010c959c  a144861801               mov eax, dword ptr [0x1188644]
010c95a1  8b8d5cffffff             mov ecx, dword ptr [ebp - 0xa4]
010c95a7  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c95ad  c7851cfdffff02800000     mov dword ptr [ebp - 0x2e4], 0x8002
010c95b7  8b5014                   mov edx, dword ptr [eax + 0x14]
010c95ba  2bca                     sub ecx, edx
010c95bc  8b500c                   mov edx, dword ptr [eax + 0xc]
010c95bf  c1e104                   shl ecx, 4
010c95c2  03ca                     add ecx, edx
010c95c4  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c95ca  51                       push ecx
010c95cb  52                       push edx
010c95cc  ff150c114000             call dword ptr [0x40110c]
010c95d2  6685c0                   test ax, ax
010c95d5  c78524fdffffffffffff     mov dword ptr [ebp - 0x2dc], 0xffffffff
010c95df  7506                     jne 0x10c95e7
010c95e1  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c95e7  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c95ed  b94c861801               mov ecx, 0x118864c
010c95f2  c7851cfdffff0b000000     mov dword ptr [ebp - 0x2e4], 0xb
010c95fc  ffd6                     call esi
010c95fe  a144861801               mov eax, dword ptr [0x1188644]
010c9603  8b8d5cffffff             mov ecx, dword ptr [ebp - 0xa4]
010c9609  8b5014                   mov edx, dword ptr [eax + 0x14]
010c960c  2bca                     sub ecx, edx
010c960e  8b500c                   mov edx, dword ptr [eax + 0xc]
010c9611  c1e104                   shl ecx, 4
010c9614  03ca                     add ecx, edx
010c9616  8d957cfeffff             lea edx, [ebp - 0x184]
010c961c  51                       push ecx
010c961d  52                       push edx
010c961e  ff1590124000             call dword ptr [0x401290]
010c9624  6685c0                   test ax, ax
010c9627  7447                     je 0x10c9670
010c9629  a144861801               mov eax, dword ptr [0x1188644]
010c962e  8b955cffffff             mov edx, dword ptr [ebp - 0xa4]
010c9634  8b4814                   mov ecx, dword ptr [eax + 0x14]
010c9637  2bd1                     sub edx, ecx
010c9639  8b480c                   mov ecx, dword ptr [eax + 0xc]
010c963c  c1e204                   shl edx, 4
010c963f  03d1                     add edx, ecx
010c9641  8d8d7cfeffff             lea ecx, [ebp - 0x184]
010c9647  ff158c124000             call dword ptr [0x40128c]
010c964d  8b855cffffff             mov eax, dword ptr [ebp - 0xa4]
010c9653  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c9659  b9a8861801               mov ecx, 0x11886a8
010c965e  898524fdffff             mov dword ptr [ebp - 0x2dc], eax
010c9664  c7851cfdffff03000000     mov dword ptr [ebp - 0x2e4], 3
010c966e  ffd6                     call esi
010c9670  8b550c                   mov edx, dword ptr [ebp + 0xc]
010c9673  8d8d0cfdffff             lea ecx, [ebp - 0x2f4]
010c9679  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c967f  c7851cfdffff02800000     mov dword ptr [ebp - 0x2e4], 0x8002
010c9689  ff1520104000             call dword ptr [0x401020]
010c968f  8d8d1cfdffff             lea ecx, [ebp - 0x2e4]
010c9695  50                       push eax
010c9696  51                       push ecx
010c9697  ff1550114000             call dword ptr [0x401150]
010c969d  6685c0                   test ax, ax
010c96a0  0f8469010000             je 0x10c980f
010c96a6  a140861801               mov eax, dword ptr [0x1188640]
010c96ab  8b955cffffff             mov edx, dword ptr [ebp - 0xa4]
010c96b1  8b4814                   mov ecx, dword ptr [eax + 0x14]
010c96b4  2bd1                     sub edx, ecx
010c96b6  8b480c                   mov ecx, dword ptr [eax + 0xc]
010c96b9  c1e204                   shl edx, 4
010c96bc  03d1                     add edx, ecx
010c96be  52                       push edx
010c96bf  ff154c124000             call dword ptr [0x40124c]
010c96c5  d9e8                     fld1 
010c96c7  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c96cd  8d8d0cfeffff             lea ecx, [ebp - 0x1f4]
010c96d3  833d0070180100           cmp dword ptr [0x1187000], 0
010c96da  7504                     jne 0x10c96e0
010c96dc  d9f3                     fpatan 
010c96de  eb05                     jmp 0x10c96e5
010c96e0  e8e3da34ff               call 0x4171c8
010c96e5  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c96ef  833d0070180100           cmp dword ptr [0x1187000], 0
010c96f6  7508                     jne 0x10c9700
010c96f8  dc3560771801             fdiv qword ptr [0x1187760]
010c96fe  eb11                     jmp 0x10c9711
010c9700  ff3564771801             push dword ptr [0x1187764]
010c9706  ff3560771801             push dword ptr [0x1187760]
010c970c  e893da34ff               call 0x4171a4
010c9711  dc0dd0794000             fmul qword ptr [0x4079d0]
010c9717  dd9d24fdffff             fstp qword ptr [ebp - 0x2dc]
010c971d  ffd6                     call esi
010c971f  8b0d44861801             mov ecx, dword ptr [0x1188644]
010c9725  8b855cffffff             mov eax, dword ptr [ebp - 0xa4]
010c972b  8b5114                   mov edx, dword ptr [ecx + 0x14]
010c972e  8b490c                   mov ecx, dword ptr [ecx + 0xc]
010c9731  2bc2                     sub eax, edx
010c9733  8bd0                     mov edx, eax
010c9735  c1e204                   shl edx, 4
010c9738  c1e004                   shl eax, 4
010c973b  03d1                     add edx, ecx
010c973d  8d4408f0                 lea eax, [eax + ecx - 0x10]
010c9741  52                       push edx
010c9742  50                       push eax
010c9743  ff150c114000             call dword ptr [0x40110c]
010c9749  6685c0                   test ax, ax
010c974c  7439                     je 0x10c9787
010c974e  8d8d0cfeffff             lea ecx, [ebp - 0x1f4]
010c9754  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c975a  51                       push ecx
010c975b  8d85ccfdffff             lea eax, [ebp - 0x234]
010c9761  52                       push edx
010c9762  50                       push eax
010c9763  c78524fdffffb4000000     mov dword ptr [ebp - 0x2dc], 0xb4
010c976d  c7851cfdffff02000000     mov dword ptr [ebp - 0x2e4], 2
010c9777  ff1570124000             call dword ptr [0x401270]
010c977d  8bd0                     mov edx, eax
010c977f  8d8d0cfeffff             lea ecx, [ebp - 0x1f4]
010c9785  ffd6                     call esi
010c9787  8b5518                   mov edx, dword ptr [ebp + 0x18]
010c978a  8d8d1cfdffff             lea ecx, [ebp - 0x2e4]
010c9790  ff1520104000             call dword ptr [0x401020]
010c9796  50                       push eax
010c9797  ff15c4114000             call dword ptr [0x4011c4]
010c979d  dd9d14fdffff             fstp qword ptr [ebp - 0x2ec]
010c97a3  8d8d0cfeffff             lea ecx, [ebp - 0x1f4]
010c97a9  8d950cfdffff             lea edx, [ebp - 0x2f4]
010c97af  51                       push ecx
010c97b0  52                       push edx
010c97b1  c7850cfdffff05800000     mov dword ptr [ebp - 0x2f4], 0x8005
010c97bb  ff1590124000             call dword ptr [0x401290]
010c97c1  6685c0                   test ax, ax
010c97c4  7573                     jne 0x10c9839
010c97c6  a148861801               mov eax, dword ptr [0x1188648]
010c97cb  8b955cffffff             mov edx, dword ptr [ebp - 0xa4]
010c97d1  8b4814                   mov ecx, dword ptr [eax + 0x14]
010c97d4  2bd1                     sub edx, ecx
010c97d6  8b480c                   mov ecx, dword ptr [eax + 0xc]
010c97d9  c1e204                   shl edx, 4
010c97dc  03d1                     add edx, ecx
010c97de  8d4d90                   lea ecx, [ebp - 0x70]
010c97e1  ff158c124000             call dword ptr [0x40128c]
010c97e7  8b855cffffff             mov eax, dword ptr [ebp - 0xa4]
010c97ed  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c97f3  b9b8861801               mov ecx, 0x11886b8
010c97f8  898524fdffff             mov dword ptr [ebp - 0x2dc], eax
010c97fe  c7851cfdffff03000000     mov dword ptr [ebp - 0x2e4], 3
010c9808  ffd6                     call esi
010c980a  e994f7ffff               jmp 0x10c8fa3
010c980f  a148861801               mov eax, dword ptr [0x1188648]
010c9814  8b8d5cffffff             mov ecx, dword ptr [ebp - 0xa4]
010c981a  8b5014                   mov edx, dword ptr [eax + 0x14]
010c981d  2bca                     sub ecx, edx
010c981f  8b500c                   mov edx, dword ptr [eax + 0xc]
010c9822  c1e104                   shl ecx, 4
010c9825  03ca                     add ecx, edx
010c9827  8d5590                   lea edx, [ebp - 0x70]
010c982a  51                       push ecx
010c982b  52                       push edx
010c982c  ff1590124000             call dword ptr [0x401290]
010c9832  6685c0                   test ax, ax
010c9835  7424                     je 0x10c985b
010c9837  eb8d                     jmp 0x10c97c6
010c9839  a148861801               mov eax, dword ptr [0x1188648]
010c983e  8b955cffffff             mov edx, dword ptr [ebp - 0xa4]
010c9844  8b4814                   mov ecx, dword ptr [eax + 0x14]
010c9847  2bd1                     sub edx, ecx
010c9849  8b480c                   mov ecx, dword ptr [eax + 0xc]
010c984c  4a                       dec edx
010c984d  c1e204                   shl edx, 4
010c9850  03d1                     add edx, ecx
010c9852  8d4dd0                   lea ecx, [ebp - 0x30]
010c9855  ff158c124000             call dword ptr [0x40128c]
010c985b  bab8861801               mov edx, 0x11886b8
010c9860  b98c861801               mov ecx, 0x118868c
010c9865  ff158c124000             call dword ptr [0x40128c]
010c986b  8b3d60124000             mov edi, dword ptr [0x401260]
010c9871  68b8861801               push 0x11886b8
010c9876  ffd7                     call edi
010c9878  898584fcffff             mov dword ptr [ebp - 0x37c], eax
010c987e  bb01000000               mov ebx, 1
010c9883  3b9d84fcffff             cmp ebx, dword ptr [ebp - 0x37c]
010c9889  7f4a                     jg 0x10c98d5
010c988b  a148861801               mov eax, dword ptr [0x1188648]
010c9890  8bcb                     mov ecx, ebx
010c9892  8b5014                   mov edx, dword ptr [eax + 0x14]
010c9895  2bca                     sub ecx, edx
010c9897  8b500c                   mov edx, dword ptr [eax + 0xc]
010c989a  c1e104                   shl ecx, 4
010c989d  03ca                     add ecx, edx
010c989f  8d55d0                   lea edx, [ebp - 0x30]
010c98a2  51                       push ecx
010c98a3  52                       push edx
010c98a4  ff1500104000             call dword ptr [0x401000]
010c98aa  6685c0                   test ax, ax
010c98ad  7509                     jne 0x10c98b8
010c98af  b801000000               mov eax, 1
010c98b4  03d8                     add ebx, eax
010c98b6  ebcb                     jmp 0x10c9883
010c98b8  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c98be  b98c861801               mov ecx, 0x118868c
010c98c3  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c98c9  c7851cfdffff03000000     mov dword ptr [ebp - 0x2e4], 3
010c98d3  ffd6                     call esi
010c98d5  68a8861801               push 0x11886a8
010c98da  688c861801               push 0x118868c
010c98df  ff1500104000             call dword ptr [0x401000]
010c98e5  6685c0                   test ax, ax
010c98e8  7451                     je 0x10c993b
010c98ea  688c861801               push 0x118868c
010c98ef  ffd7                     call edi
010c98f1  8bd0                     mov edx, eax
010c98f3  a144861801               mov eax, dword ptr [0x1188644]
010c98f8  b96c861801               mov ecx, 0x118866c
010c98fd  8b7014                   mov esi, dword ptr [eax + 0x14]
010c9900  2bd6                     sub edx, esi
010c9902  8b700c                   mov esi, dword ptr [eax + 0xc]
010c9905  c1e204                   shl edx, 4
010c9908  03d6                     add edx, esi
010c990a  8b358c124000             mov esi, dword ptr [0x40128c]
010c9910  ffd6                     call esi
010c9912  688c861801               push 0x118868c
010c9917  ffd7                     call edi
010c9919  8bd0                     mov edx, eax
010c991b  a148861801               mov eax, dword ptr [0x1188648]
010c9920  8b4814                   mov ecx, dword ptr [eax + 0x14]
010c9923  2bd1                     sub edx, ecx
010c9925  8b480c                   mov ecx, dword ptr [eax + 0xc]
010c9928  c1e204                   shl edx, 4
010c992b  03d1                     add edx, ecx
010c992d  b97c861801               mov ecx, 0x118867c
010c9932  ffd6                     call esi
010c9934  688c861801               push 0x118868c
010c9939  eb4f                     jmp 0x10c998a
010c993b  68a8861801               push 0x11886a8
010c9940  ffd7                     call edi
010c9942  8bd0                     mov edx, eax
010c9944  a144861801               mov eax, dword ptr [0x1188644]
010c9949  b96c861801               mov ecx, 0x118866c
010c994e  8b7014                   mov esi, dword ptr [eax + 0x14]
010c9951  2bd6                     sub edx, esi
010c9953  8b700c                   mov esi, dword ptr [eax + 0xc]
010c9956  c1e204                   shl edx, 4
010c9959  03d6                     add edx, esi
010c995b  8b358c124000             mov esi, dword ptr [0x40128c]
010c9961  ffd6                     call esi
010c9963  68a8861801               push 0x11886a8
010c9968  ffd7                     call edi
010c996a  8bd0                     mov edx, eax
010c996c  a148861801               mov eax, dword ptr [0x1188648]
010c9971  8b4814                   mov ecx, dword ptr [eax + 0x14]
010c9974  2bd1                     sub edx, ecx
010c9976  8b480c                   mov ecx, dword ptr [eax + 0xc]
010c9979  c1e204                   shl edx, 4
010c997c  03d1                     add edx, ecx
010c997e  b97c861801               mov ecx, 0x118867c
010c9983  ffd6                     call esi
010c9985  68a8861801               push 0x11886a8
010c998a  ffd7                     call edi
010c998c  688c861801               push 0x118868c
010c9991  a3a0861801               mov dword ptr [0x11886a0], eax
010c9996  a3a4861801               mov dword ptr [0x11886a4], eax
010c999b  ffd7                     call edi
010c999d  8bc8                     mov ecx, eax
010c999f  a140861801               mov eax, dword ptr [0x1188640]
010c99a4  8b7014                   mov esi, dword ptr [eax + 0x14]
010c99a7  8b780c                   mov edi, dword ptr [eax + 0xc]
010c99aa  2bce                     sub ecx, esi
010c99ac  c1e104                   shl ecx, 4
010c99af  03cf                     add ecx, edi
010c99b1  51                       push ecx
010c99b2  ff154c124000             call dword ptr [0x40124c]
010c99b8  d9e8                     fld1 
010c99ba  8b7d18                   mov edi, dword ptr [ebp + 0x18]
010c99bd  8b3520114000             mov esi, dword ptr [0x401120]
010c99c3  833d0070180100           cmp dword ptr [0x1187000], 0
010c99ca  7504                     jne 0x10c99d0
010c99cc  d9f3                     fpatan 
010c99ce  eb05                     jmp 0x10c99d5
010c99d0  e8f3d734ff               call 0x4171c8
010c99d5  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c99db  8bcf                     mov ecx, edi
010c99dd  c7851cfdffff05000000     mov dword ptr [ebp - 0x2e4], 5
010c99e7  833d0070180100           cmp dword ptr [0x1187000], 0
010c99ee  7508                     jne 0x10c99f8
010c99f0  dc3560771801             fdiv qword ptr [0x1187760]
010c99f6  eb11                     jmp 0x10c9a09
010c99f8  ff3564771801             push dword ptr [0x1187764]
010c99fe  ff3560771801             push dword ptr [0x1187760]
010c9a04  e89bd734ff               call 0x4171a4
010c9a09  dc0dd0794000             fmul qword ptr [0x4079d0]
010c9a0f  dd9d24fdffff             fstp qword ptr [ebp - 0x2dc]
010c9a15  ffd6                     call esi
010c9a17  8b0d44861801             mov ecx, dword ptr [0x1188644]
010c9a1d  8bc3                     mov eax, ebx
010c9a1f  8b5114                   mov edx, dword ptr [ecx + 0x14]
010c9a22  8b490c                   mov ecx, dword ptr [ecx + 0xc]
010c9a25  2bc2                     sub eax, edx
010c9a27  8bd0                     mov edx, eax
010c9a29  c1e204                   shl edx, 4
010c9a2c  c1e004                   shl eax, 4
010c9a2f  03d1                     add edx, ecx
010c9a31  8d4408f0                 lea eax, [eax + ecx - 0x10]
010c9a35  52                       push edx
010c9a36  50                       push eax
010c9a37  ff150c114000             call dword ptr [0x40110c]
010c9a3d  6685c0                   test ax, ax
010c9a40  bbb4000000               mov ebx, 0xb4
010c9a45  7439                     je 0x10c9a80
010c9a47  8bd7                     mov edx, edi
010c9a49  8d8d0cfdffff             lea ecx, [ebp - 0x2f4]
010c9a4f  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c9a55  c7851cfdffff02000000     mov dword ptr [ebp - 0x2e4], 2
010c9a5f  ff1520104000             call dword ptr [0x401020]
010c9a65  8d8d1cfdffff             lea ecx, [ebp - 0x2e4]
010c9a6b  50                       push eax
010c9a6c  8d95ccfdffff             lea edx, [ebp - 0x234]
010c9a72  51                       push ecx
010c9a73  52                       push edx
010c9a74  ff1570124000             call dword ptr [0x401270]
010c9a7a  8bd0                     mov edx, eax
010c9a7c  8bcf                     mov ecx, edi
010c9a7e  ffd6                     call esi
010c9a80  8bd7                     mov edx, edi
010c9a82  8d8d0cfdffff             lea ecx, [ebp - 0x2f4]
010c9a88  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c9a8e  c7851cfdffff02800000     mov dword ptr [ebp - 0x2e4], 0x8002
010c9a98  ff1520104000             call dword ptr [0x401020]
010c9a9e  50                       push eax
010c9a9f  8d851cfdffff             lea eax, [ebp - 0x2e4]
010c9aa5  50                       push eax
010c9aa6  ff1500104000             call dword ptr [0x401000]
010c9aac  6685c0                   test ax, ax
010c9aaf  741a                     je 0x10c9acb
010c9ab1  8d951cfdffff             lea edx, [ebp - 0x2e4]
010c9ab7  8bcf                     mov ecx, edi
010c9ab9  899d24fdffff             mov dword ptr [ebp - 0x2dc], ebx
010c9abf  c7851cfdffff02000000     mov dword ptr [ebp - 0x2e4], 2
010c9ac9  ffd6                     call esi
010c9acb  9b                       wait 
010c9acc  68269c0c01               push 0x10c9c26
010c9ad1  eb59                     jmp 0x10c9b2c
010c9ad3  8d8d2cfdffff             lea ecx, [ebp - 0x2d4]
010c9ad9  8d953cfdffff             lea edx, [ebp - 0x2c4]
010c9adf  51                       push ecx
010c9ae0  8d854cfdffff             lea eax, [ebp - 0x2b4]
010c9ae6  52                       push edx
010c9ae7  8d8d5cfdffff             lea ecx, [ebp - 0x2a4]
010c9aed  50                       push eax
010c9aee  8d956cfdffff             lea edx, [ebp - 0x294]
010c9af4  51                       push ecx
010c9af5  8d857cfdffff             lea eax, [ebp - 0x284]
010c9afb  52                       push edx
010c9afc  8d8d8cfdffff             lea ecx, [ebp - 0x274]
010c9b02  50                       push eax
010c9b03  8d959cfdffff             lea edx, [ebp - 0x264]
010c9b09  51                       push ecx
010c9b0a  8d85acfdffff             lea eax, [ebp - 0x254]
010c9b10  52                       push edx
010c9b11  8d8dbcfdffff             lea ecx, [ebp - 0x244]
010c9b17  50                       push eax
010c9b18  8d95ccfdffff             lea edx, [ebp - 0x234]
010c9b1e  51                       push ecx
010c9b1f  52                       push edx
010c9b20  6a0b                     push 0xb
010c9b22  ff1548104000             call dword ptr [0x401048]
010c9b28  83c430                   add esp, 0x30
010c9b2b  c3                       ret 
010c9b2c  8b3524104000             mov esi, dword ptr [0x401024]
010c9b32  8d4de0                   lea ecx, [ebp - 0x20]
010c9b35  ffd6                     call esi
010c9b37  8d4dd0                   lea ecx, [ebp - 0x30]
010c9b3a  ffd6                     call esi
010c9b3c  8d4dc0                   lea ecx, [ebp - 0x40]
010c9b3f  ffd6                     call esi
010c9b41  8d4db0                   lea ecx, [ebp - 0x50]
010c9b44  ffd6                     call esi
010c9b46  8d4da0                   lea ecx, [ebp - 0x60]
010c9b49  ffd6                     call esi
010c9b4b  8d4d90                   lea ecx, [ebp - 0x70]
010c9b4e  ffd6                     call esi
010c9b50  8d4d80                   lea ecx, [ebp - 0x80]
010c9b53  ffd6                     call esi
010c9b55  8d8d70ffffff             lea ecx, [ebp - 0x90]
010c9b5b  ffd6                     call esi
010c9b5d  8d8d60ffffff             lea ecx, [ebp - 0xa0]
010c9b63  ffd6                     call esi
010c9b65  8d8d4cffffff             lea ecx, [ebp - 0xb4]
010c9b6b  ffd6                     call esi
010c9b6d  8d8d3cffffff             lea ecx, [ebp - 0xc4]
010c9b73  ffd6                     call esi
010c9b75  8d8d2cffffff             lea ecx, [ebp - 0xd4]
010c9b7b  ffd6                     call esi
010c9b7d  8d8d1cffffff             lea ecx, [ebp - 0xe4]
010c9b83  ffd6                     call esi
010c9b85  8d8d0cffffff             lea ecx, [ebp - 0xf4]
010c9b8b  ffd6                     call esi
010c9b8d  8d8dfcfeffff             lea ecx, [ebp - 0x104]
010c9b93  ffd6                     call esi
010c9b95  8d8decfeffff             lea ecx, [ebp - 0x114]
010c9b9b  ffd6                     call esi
010c9b9d  8d8ddcfeffff             lea ecx, [ebp - 0x124]
010c9ba3  ffd6                     call esi
010c9ba5  8d8dccfeffff             lea ecx, [ebp - 0x134]
010c9bab  ffd6                     call esi
010c9bad  8d8dbcfeffff             lea ecx, [ebp - 0x144]
010c9bb3  ffd6                     call esi
010c9bb5  8d8dacfeffff             lea ecx, [ebp - 0x154]
010c9bbb  ffd6                     call esi
010c9bbd  8d8d9cfeffff             lea ecx, [ebp - 0x164]
010c9bc3  ffd6                     call esi
010c9bc5  8d8d8cfeffff             lea ecx, [ebp - 0x174]
010c9bcb  ffd6                     call esi
010c9bcd  8d8d7cfeffff             lea ecx, [ebp - 0x184]
010c9bd3  ffd6                     call esi
010c9bd5  8d8d6cfeffff             lea ecx, [ebp - 0x194]
010c9bdb  ffd6                     call esi
010c9bdd  8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010c9be3  ffd6                     call esi
010c9be5  8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010c9beb  ffd6                     call esi
010c9bed  8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
010c9bf3  ffd6                     call esi
010c9bf5  8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010c9bfb  ffd6                     call esi
010c9bfd  8d8d1cfeffff             lea ecx, [ebp - 0x1e4]
010c9c03  ffd6                     call esi
010c9c05  8d8d0cfeffff             lea ecx, [ebp - 0x1f4]
010c9c0b  ffd6                     call esi
010c9c0d  8d8dfcfdffff             lea ecx, [ebp - 0x204]
010c9c13  ffd6                     call esi
010c9c15  8d8decfdffff             lea ecx, [ebp - 0x214]
010c9c1b  ffd6                     call esi
010c9c1d  8d8ddcfdffff             lea ecx, [ebp - 0x224]
010c9c23  ffd6                     call esi
010c9c25  c3                       ret 
010c9c26  8b4df0                   mov ecx, dword ptr [ebp - 0x10]
010c9c29  5f                       pop edi
010c9c2a  5e                       pop esi
010c9c2b  64890d00000000           mov dword ptr fs:[0], ecx
010c9c32  5b                       pop ebx
010c9c33  8be5                     mov esp, ebp
010c9c35  5d                       pop ebp
010c9c36  c21400                   ret 0x14
010c9c39  90                       nop 
010c9c3a  90                       nop 
010c9c3b  90                       nop 
010c9c3c  90                       nop 
010c9c3d  90                       nop 
010c9c3e  90                       nop 
010c9c3f  90                       nop 
