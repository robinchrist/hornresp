007be5ae: dd05d0144000             fld qword ptr [0x4014d0]
007be5b4: e8278cc5ff               call 0x4171e0
007be5b9: dd9d54fcffff             fstp qword ptr [ebp - 0x3ac]
007be5bf: dd05a8154000             fld qword ptr [0x4015a8]
007be5c5: dc8d54fcffff             fmul qword ptr [ebp - 0x3ac]
007be5cb: dd1d60771801             fstp qword ptr [0x1187760]
007be5d1: c745fc10000000           mov dword ptr [ebp - 4], 0x10
007be5d8: c785c8fcffff60860000     mov dword ptr [ebp - 0x338], 0x8660
007be5e2: c785c0fcffff03000000     mov dword ptr [ebp - 0x340], 3
007be5ec: 8d95c0fcffff             lea edx, [ebp - 0x340]
007be5f2: b924701801               mov ecx, 0x1187024
007be5f7: ff1518104000             call dword ptr [0x401018]
007be5fd: c745fc11000000           mov dword ptr [ebp - 4], 0x11
007be604: 68000000c0               push 0xc0000000
007be609: 6a00                     push 0
007be60b: 6800002440               push 0x40240000
007be610: 6a00                     push 0
007be612: ff1548124000             call dword ptr [0x401248]
007be618: dd9dc8fcffff             fstp qword ptr [ebp - 0x338]
007be61e: c785c0fcffff05000000     mov dword ptr [ebp - 0x340], 5
007be628: 6824701801               push 0x1187024
007be62d: 8d95c0fcffff             lea edx, [ebp - 0x340]
007be633: 52                       push edx
007be634: 8d8550fdffff             lea eax, [ebp - 0x2b0]
007be63a: 50                       push eax
007be63b: ff15a0114000             call dword ptr [0x4011a0]
007be641: 8bd0                     mov edx, eax
007be643: b934701801               mov ecx, 0x1187034
007be648: ff1518104000             call dword ptr [0x401018]
007be64e: c745fc12000000           mov dword ptr [ebp - 4], 0x12
007be655: c785c8fcffffca15dee5     mov dword ptr [ebp - 0x338], 0xe5de15ca
007be65f: c785ccfcffff22be533f     mov dword ptr [ebp - 0x334], 0x3f53be22
007be669: c785c0fcffff05000000     mov dword ptr [ebp - 0x340], 5
007be673: 8d95c0fcffff             lea edx, [ebp - 0x340]
007be679: b944701801               mov ecx, 0x1187044
007be67e: ff1518104000             call dword ptr [0x401018]
007be684: c745fc13000000           mov dword ptr [ebp - 4], 0x13
007be68b: 6800000840               push 0x40080000
007be690: 6a00                     push 0
007be692: 6800002440               push 0x40240000
007be697: 6a00                     push 0
007be699: ff1548124000             call dword ptr [0x401248]
007be69f: dd9dc8fcffff             fstp qword ptr [ebp - 0x338]
007be6a5: c785c0fcffff05000000     mov dword ptr [ebp - 0x340], 5
007be6af: 6844701801               push 0x1187044
007be6b4: 8d8dc0fcffff             lea ecx, [ebp - 0x340]
007be6ba: 51                       push ecx
007be6bb: 8d9550fdffff             lea edx, [ebp - 0x2b0]
007be6c1: 52                       push edx
007be6c2: ff15a0114000             call dword ptr [0x4011a0]
007be6c8: 8bd0                     mov edx, eax
007be6ca: b954701801               mov ecx, 0x1187054
007be6cf: ff1518104000             call dword ptr [0x401018]
007be6d5: c745fc14000000           mov dword ptr [ebp - 4], 0x14
007be6dc: c785c8fcffff0a000000     mov dword ptr [ebp - 0x338], 0xa
007be6e6: c785c0fcffff02000000     mov dword ptr [ebp - 0x340], 2
007be6f0: 8d95c0fcffff             lea edx, [ebp - 0x340]
007be6f6: b90c761801               mov ecx, 0x118760c
007be6fb: ff1518104000             call dword ptr [0x401018]
007be701: c745fc15000000           mov dword ptr [ebp - 4], 0x15
