005d1130 55                       push ebp
005d1131 8bec                     mov ebp, esp
005d1133 83ec14                   sub esp, 0x14
005d1136 6886714100               push 0x417186
005d113b 64a100000000             mov eax, dword ptr fs:[0]
005d1141 50                       push eax
005d1142 64892500000000           mov dword ptr fs:[0], esp
005d1149 81ec8c010000             sub esp, 0x18c
005d114f 53                       push ebx
005d1150 56                       push esi
005d1151 57                       push edi
005d1152 8965ec                   mov dword ptr [ebp - 0x14], esp
005d1155 c745f028284000           mov dword ptr [ebp - 0x10], 0x402828
005d115c 33c0                     xor eax, eax
005d115e 8945f4                   mov dword ptr [ebp - 0xc], eax
005d1161 8945f8                   mov dword ptr [ebp - 8], eax
005d1164 8945e0                   mov dword ptr [ebp - 0x20], eax
005d1167 8945cc                   mov dword ptr [ebp - 0x34], eax
005d116a 8945bc                   mov dword ptr [ebp - 0x44], eax
005d116d 8945ac                   mov dword ptr [ebp - 0x54], eax
005d1170 89459c                   mov dword ptr [ebp - 0x64], eax
005d1173 894598                   mov dword ptr [ebp - 0x68], eax
005d1176 894594                   mov dword ptr [ebp - 0x6c], eax
005d1179 894590                   mov dword ptr [ebp - 0x70], eax
005d117c 89458c                   mov dword ptr [ebp - 0x74], eax
005d117f 89857cffffff             mov dword ptr [ebp - 0x84], eax
005d1185 89856cffffff             mov dword ptr [ebp - 0x94], eax
005d118b 89855cffffff             mov dword ptr [ebp - 0xa4], eax
005d1191 89854cffffff             mov dword ptr [ebp - 0xb4], eax
005d1197 89853cffffff             mov dword ptr [ebp - 0xc4], eax
005d119d 89852cffffff             mov dword ptr [ebp - 0xd4], eax
005d11a3 89851cffffff             mov dword ptr [ebp - 0xe4], eax
005d11a9 89850cffffff             mov dword ptr [ebp - 0xf4], eax
005d11af 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
005d11b5 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
005d11bb 8985dcfeffff             mov dword ptr [ebp - 0x124], eax
005d11c1 8985ccfeffff             mov dword ptr [ebp - 0x134], eax
005d11c7 bb01000000               mov ebx, 1
005d11cc 33f6                     xor esi, esi
005d11ce 8b7d08                   mov edi, dword ptr [ebp + 8]
005d11d1 b807000000               mov eax, 7
005d11d6 3bf0                     cmp esi, eax
005d11d8 7f1f                     jg 0x5d11f9
005d11da 8bc6                     mov eax, esi
005d11dc c1e004                   shl eax, 4
005d11df 8b9760010000             mov edx, dword ptr [edi + 0x160]
005d11e5 03d0                     add edx, eax
005d11e7 8b8f98010000             mov ecx, dword ptr [edi + 0x198]
005d11ed 03c8                     add ecx, eax
005d11ef ff158c124000             call dword ptr [0x40128c]
005d11f5 03f3                     add esi, ebx
005d11f7 ebd8                     jmp 0x5d11d1
005d11f9 68000010c0               push 0xc0100000
005d11fe 6a00                     push 0
005d1200 6800002440               push 0x40240000
005d1205 6a00                     push 0
005d1207 ff1548124000             call dword ptr [0x401248]
005d120d dd9d04ffffff             fstp qword ptr [ebp - 0xfc]
005d1213 c785fcfeffff05000000     mov dword ptr [ebp - 0x104], 5
005d121d 8db7d8000000             lea esi, [edi + 0xd8]
005d1223 8b870c010000             mov eax, dword ptr [edi + 0x10c]
005d1229 50                       push eax
005d122a 8d8dfcfeffff             lea ecx, [ebp - 0x104]
005d1230 51                       push ecx
005d1231 8d957cffffff             lea edx, [ebp - 0x84]
005d1237 52                       push edx
005d1238 8b1da0114000             mov ebx, dword ptr [0x4011a0]
005d123e ffd3                     call ebx
005d1240 8bd0                     mov edx, eax
005d1242 8bce                     mov ecx, esi
005d1244 8b3518104000             mov esi, dword ptr [0x401018]
005d124a ffd6                     call esi
005d124c 8b970c010000             mov edx, dword ptr [edi + 0x10c]
005d1252 83c210                   add edx, 0x10
005d1255 8d8fb8000000             lea ecx, [edi + 0xb8]
005d125b ff158c124000             call dword ptr [0x40128c]
005d1261 8b970c010000             mov edx, dword ptr [edi + 0x10c]
005d1267 83c220                   add edx, 0x20
005d126a 8d4f34                   lea ecx, [edi + 0x34]
005d126d ff158c124000             call dword ptr [0x40128c]
005d1273 8d4f48                   lea ecx, [edi + 0x48]
005d1276 8b970c010000             mov edx, dword ptr [edi + 0x10c]
005d127c 83c230                   add edx, 0x30
005d127f ff158c124000             call dword ptr [0x40128c]
005d1285 8b970c010000             mov edx, dword ptr [edi + 0x10c]
005d128b 83c240                   add edx, 0x40
005d128e 8d8fc8000000             lea ecx, [edi + 0xc8]
005d1294 ff158c124000             call dword ptr [0x40128c]
005d129a 68000008c0               push 0xc0080000
005d129f 6a00                     push 0
005d12a1 6800002440               push 0x40240000
005d12a6 6a00                     push 0
005d12a8 ff1548124000             call dword ptr [0x401248]
005d12ae dd9d04ffffff             fstp qword ptr [ebp - 0xfc]
005d12b4 c785fcfeffff05000000     mov dword ptr [ebp - 0x104], 5
005d12be 8b870c010000             mov eax, dword ptr [edi + 0x10c]
005d12c4 83c050                   add eax, 0x50
005d12c7 50                       push eax
005d12c8 8d8dfcfeffff             lea ecx, [ebp - 0x104]
005d12ce 51                       push ecx
005d12cf 8d957cffffff             lea edx, [ebp - 0x84]
005d12d5 52                       push edx
005d12d6 ffd3                     call ebx
005d12d8 8bd0                     mov edx, eax
005d12da 8d4f70                   lea ecx, [edi + 0x70]
005d12dd ffd6                     call esi
005d12df 6a01                     push 1
005d12e1 ff15e0104000             call dword ptr [0x4010e0]
005d12e7 c78504ffffff00000000     mov dword ptr [ebp - 0xfc], 0
005d12f1 c785fcfeffff02000000     mov dword ptr [ebp - 0x104], 2
005d12fb 8d95fcfeffff             lea edx, [ebp - 0x104]
005d1301 8d4dcc                   lea ecx, [ebp - 0x34]
005d1304 ffd6                     call esi
005d1306 8d4770                   lea eax, [edi + 0x70]
005d1309 50                       push eax
005d130a 8d4748                   lea eax, [edi + 0x48]
005d130d 50                       push eax
005d130e 8d857cffffff             lea eax, [ebp - 0x84]
005d1314 50                       push eax
005d1315 ffd3                     call ebx
005d1317 50                       push eax
005d1318 ff154c124000             call dword ptr [0x40124c]
005d131e d9fa                     fsqrt 
005d1320 dd0560771801             fld qword ptr [0x1187760]
005d1326 dcc0                     fadd st(0), st(0)
005d1328 d8c9                     fmul st(1)
005d132a 833d0070180100           cmp dword ptr [0x1187000], 0
005d1331 7508                     jne 0x5d133b
005d1333 dc3dd0144000             fdivr qword ptr [0x4014d0]
005d1339 eb11                     jmp 0x5d134c
005d133b ff35d4144000             push dword ptr [0x4014d4]
005d1341 ff35d0144000             push dword ptr [0x4014d0]
005d1347 e8765ee4ff               call 0x4171c2
005d134c dd9d04ffffff             fstp qword ptr [ebp - 0xfc]
005d1352 ddd8                     fstp st(0)
005d1354 c785fcfeffff05000000     mov dword ptr [ebp - 0x104], 5
005d135e 8d95fcfeffff             lea edx, [ebp - 0x104]
005d1364 8d4dbc                   lea ecx, [ebp - 0x44]
005d1367 ffd6                     call esi
005d1369 b802000000               mov eax, 2
005d136e 898504ffffff             mov dword ptr [ebp - 0xfc], eax
005d1374 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
005d137a 8d4dcc                   lea ecx, [ebp - 0x34]
005d137d 51                       push ecx
005d137e 8d55bc                   lea edx, [ebp - 0x44]
005d1381 52                       push edx
005d1382 8d857cffffff             lea eax, [ebp - 0x84]
005d1388 50                       push eax
005d1389 ff1570124000             call dword ptr [0x401270]
005d138f 50                       push eax
005d1390 8d8dfcfeffff             lea ecx, [ebp - 0x104]
005d1396 51                       push ecx
005d1397 8d956cffffff             lea edx, [ebp - 0x94]
005d139d 52                       push edx
005d139e ff15c0114000             call dword ptr [0x4011c0]
005d13a4 8bd0                     mov edx, eax
005d13a6 8d4f5c                   lea ecx, [edi + 0x5c]
005d13a9 ffd6                     call esi
005d13ab 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d13b1 ff1524104000             call dword ptr [0x401024]
005d13b7 6a02                     push 2
005d13b9 8d475c                   lea eax, [edi + 0x5c]
005d13bc 50                       push eax
005d13bd 8d857cffffff             lea eax, [ebp - 0x84]
005d13c3 50                       push eax
005d13c4 ff15c8114000             call dword ptr [0x4011c8]
005d13ca c78504ffffff713d0ad7     mov dword ptr [ebp - 0xfc], 0xd70a3d71
005d13d4 c78508ffffffff69f840     mov dword ptr [ebp - 0xf8], 0x40f869ff
005d13de c785fcfeffff05800000     mov dword ptr [ebp - 0x104], 0x8005
005d13e8 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d13ee 51                       push ecx
005d13ef 8d95fcfeffff             lea edx, [ebp - 0x104]
005d13f5 52                       push edx
005d13f6 ff1500104000             call dword ptr [0x401000]
005d13fc 668985c0feffff           mov word ptr [ebp - 0x140], ax
005d1403 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d1409 ff1524104000             call dword ptr [0x401024]
005d140f 6683bdc0feffff00         cmp word ptr [ebp - 0x140], 0
005d1417 740b                     je 0x5d1424
005d1419 68bd7f0000               push 0x7fbd
005d141e ff1588104000             call dword ptr [0x401088]
005d1424 dd0560771801             fld qword ptr [0x1187760]
005d142a dcc0                     fadd st(0), st(0)
005d142c dd9d04ffffff             fstp qword ptr [ebp - 0xfc]
005d1432 c785fcfeffff05000000     mov dword ptr [ebp - 0x104], 5
005d143c 8d85fcfeffff             lea eax, [ebp - 0x104]
005d1442 50                       push eax
005d1443 8d475c                   lea eax, [edi + 0x5c]
005d1446 50                       push eax
005d1447 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d144d 51                       push ecx
005d144e ffd3                     call ebx
005d1450 8bd0                     mov edx, eax
005d1452 b9dc7a1801               mov ecx, 0x1187adc
005d1457 ffd6                     call esi
005d1459 68dc7a1801               push 0x1187adc
005d145e 6834701801               push 0x1187034
005d1463 8d957cffffff             lea edx, [ebp - 0x84]
005d1469 52                       push edx
005d146a ff15c0114000             call dword ptr [0x4011c0]
005d1470 8bd0                     mov edx, eax
005d1472 b9a8741801               mov ecx, 0x11874a8
005d1477 ffd6                     call esi
005d1479 b802000000               mov eax, 2
005d147e 894584                   mov dword ptr [ebp - 0x7c], eax
005d1481 89857cffffff             mov dword ptr [ebp - 0x84], eax
005d1487 8d857cffffff             lea eax, [ebp - 0x84]
005d148d 50                       push eax
005d148e 8d87d8000000             lea eax, [edi + 0xd8]
005d1494 50                       push eax
005d1495 e82664b000               call 0x10d78c0
005d149a 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d14a0 ff1524104000             call dword ptr [0x401024]
005d14a6 8d87d8000000             lea eax, [edi + 0xd8]
005d14ac 50                       push eax
005d14ad 6844701801               push 0x1187044
005d14b2 6824701801               push 0x1187024
005d14b7 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d14bd 51                       push ecx
005d14be ffd3                     call ebx
005d14c0 50                       push eax
005d14c1 8d956cffffff             lea edx, [ebp - 0x94]
005d14c7 52                       push edx
005d14c8 ff15c0114000             call dword ptr [0x4011c0]
005d14ce 50                       push eax
005d14cf 68c07b1801               push 0x1187bc0
005d14d4 8d855cffffff             lea eax, [ebp - 0xa4]
005d14da 50                       push eax
005d14db ffd3                     call ebx
005d14dd 8bd0                     mov edx, eax
005d14df b9c07b1801               mov ecx, 0x1187bc0
005d14e4 ffd6                     call esi
005d14e6 68c07b1801               push 0x1187bc0
005d14eb 6854701801               push 0x1187054
005d14f0 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d14f6 51                       push ecx
005d14f7 ffd3                     call ebx
005d14f9 50                       push eax
005d14fa 6834701801               push 0x1187034
005d14ff 8d956cffffff             lea edx, [ebp - 0x94]
005d1505 52                       push edx
005d1506 ffd3                     call ebx
005d1508 50                       push eax
005d1509 8d87d8000000             lea eax, [edi + 0xd8]
005d150f 50                       push eax
005d1510 8d855cffffff             lea eax, [ebp - 0xa4]
005d1516 50                       push eax
005d1517 ffd3                     call ebx
005d1519 50                       push eax
005d151a 68dc7a1801               push 0x1187adc
005d151f 8d8d4cffffff             lea ecx, [ebp - 0xb4]
005d1525 51                       push ecx
005d1526 ff15c0114000             call dword ptr [0x4011c0]
005d152c 8bd0                     mov edx, eax
005d152e 8d4d9c                   lea ecx, [ebp - 0x64]
005d1531 ffd6                     call esi
005d1533 c785f4feffff01000000     mov dword ptr [ebp - 0x10c], 1
005d153d b802000000               mov eax, 2
005d1542 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
005d1548 898504ffffff             mov dword ptr [ebp - 0xfc], eax
005d154e 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
005d1554 8d95ecfeffff             lea edx, [ebp - 0x114]
005d155a 52                       push edx
005d155b 68dc7a1801               push 0x1187adc
005d1560 8d85fcfeffff             lea eax, [ebp - 0x104]
005d1566 50                       push eax
005d1567 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d156d 51                       push ecx
005d156e ff15d0104000             call dword ptr [0x4010d0]
005d1574 50                       push eax
005d1575 8d4748                   lea eax, [edi + 0x48]
005d1578 50                       push eax
005d1579 8d956cffffff             lea edx, [ebp - 0x94]
005d157f 52                       push edx
005d1580 ffd3                     call ebx
005d1582 50                       push eax
005d1583 8d855cffffff             lea eax, [ebp - 0xa4]
005d1589 50                       push eax
005d158a ff15c0114000             call dword ptr [0x4011c0]
005d1590 8bd0                     mov edx, eax
005d1592 8d4dac                   lea ecx, [ebp - 0x54]
005d1595 ffd6                     call esi
005d1597 c78504ffffff00000000     mov dword ptr [ebp - 0xfc], 0
005d15a1 c785fcfeffff02800000     mov dword ptr [ebp - 0x104], 0x8002
005d15ab 8d4770                   lea eax, [edi + 0x70]
005d15ae 50                       push eax
005d15af 8d4d9c                   lea ecx, [ebp - 0x64]
005d15b2 51                       push ecx
005d15b3 8d957cffffff             lea edx, [ebp - 0x84]
005d15b9 52                       push edx
005d15ba ff1570124000             call dword ptr [0x401270]
005d15c0 50                       push eax
005d15c1 8d45ac                   lea eax, [ebp - 0x54]
005d15c4 50                       push eax
005d15c5 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d15cb 51                       push ecx
005d15cc ff1504104000             call dword ptr [0x401004]
005d15d2 50                       push eax
005d15d3 8d95fcfeffff             lea edx, [ebp - 0x104]
005d15d9 52                       push edx
005d15da ff150c114000             call dword ptr [0x40110c]
005d15e0 668985c0feffff           mov word ptr [ebp - 0x140], ax
005d15e7 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d15ed ff1524104000             call dword ptr [0x401024]
005d15f3 6683bdc0feffff00         cmp word ptr [ebp - 0x140], 0
005d15fb 8d575c                   lea edx, [edi + 0x5c]
005d15fe 8d4dcc                   lea ecx, [ebp - 0x34]
005d1601 7503                     jne 0x5d1606
005d1603 8d4dbc                   lea ecx, [ebp - 0x44]
005d1606 ff158c124000             call dword ptr [0x40128c]
005d160c c78504ffffff2d431ceb     mov dword ptr [ebp - 0xfc], 0xeb1c432d
005d1616 c78508ffffffe2361a3f     mov dword ptr [ebp - 0xf8], 0x3f1a36e2
005d1620 c785fcfeffff05800000     mov dword ptr [ebp - 0x104], 0x8005
005d162a 8d45cc                   lea eax, [ebp - 0x34]
005d162d 50                       push eax
005d162e 8d4dbc                   lea ecx, [ebp - 0x44]
005d1631 51                       push ecx
005d1632 8d957cffffff             lea edx, [ebp - 0x84]
005d1638 52                       push edx
005d1639 ff1504104000             call dword ptr [0x401004]
005d163f 50                       push eax
005d1640 8d856cffffff             lea eax, [ebp - 0x94]
005d1646 50                       push eax
005d1647 ff153c114000             call dword ptr [0x40113c]
005d164d 50                       push eax
005d164e 8d8dfcfeffff             lea ecx, [ebp - 0x104]
005d1654 51                       push ecx
005d1655 ff150c114000             call dword ptr [0x40110c]
005d165b 6685c0                   test ax, ax
005d165e 0f8405fdffff             je 0x5d1369
005d1664 b802000000               mov eax, 2
005d1669 898504ffffff             mov dword ptr [ebp - 0xfc], eax
005d166f 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
005d1675 8985f4feffff             mov dword ptr [ebp - 0x10c], eax
005d167b 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
005d1681 6854701801               push 0x1187054
005d1686 6834701801               push 0x1187034
005d168b 8d95fcfeffff             lea edx, [ebp - 0x104]
005d1691 52                       push edx
005d1692 8d857cffffff             lea eax, [ebp - 0x84]
005d1698 50                       push eax
005d1699 ff15d0104000             call dword ptr [0x4010d0]
005d169f 50                       push eax
005d16a0 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d16a6 51                       push ecx
005d16a7 ffd3                     call ebx
005d16a9 50                       push eax
005d16aa 8d87d8000000             lea eax, [edi + 0xd8]
005d16b0 50                       push eax
005d16b1 8d95ecfeffff             lea edx, [ebp - 0x114]
005d16b7 52                       push edx
005d16b8 8d855cffffff             lea eax, [ebp - 0xa4]
005d16be 50                       push eax
005d16bf ff15d0104000             call dword ptr [0x4010d0]
005d16c5 50                       push eax
005d16c6 8d8d4cffffff             lea ecx, [ebp - 0xb4]
005d16cc 51                       push ecx
005d16cd ffd3                     call ebx
005d16cf 50                       push eax
005d16d0 8d4748                   lea eax, [edi + 0x48]
005d16d3 50                       push eax
005d16d4 8d953cffffff             lea edx, [ebp - 0xc4]
005d16da 52                       push edx
005d16db ffd3                     call ebx
005d16dd 8bd0                     mov edx, eax
005d16df 8d8fe8000000             lea ecx, [edi + 0xe8]
005d16e5 ffd6                     call esi
005d16e7 c785f4feffff01000000     mov dword ptr [ebp - 0x10c], 1
005d16f1 b802000000               mov eax, 2
005d16f6 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
005d16fc dd0560771801             fld qword ptr [0x1187760]
005d1702 dcc0                     fadd st(0), st(0)
005d1704 dd9d04ffffff             fstp qword ptr [ebp - 0xfc]
005d170a c785fcfeffff05000000     mov dword ptr [ebp - 0x104], 5
005d1714 8985e4feffff             mov dword ptr [ebp - 0x11c], eax
005d171a 8985dcfeffff             mov dword ptr [ebp - 0x124], eax
005d1720 8d475c                   lea eax, [edi + 0x5c]
005d1723 8d8decfeffff             lea ecx, [ebp - 0x114]
005d1729 51                       push ecx
005d172a 8d95fcfeffff             lea edx, [ebp - 0x104]
005d1730 52                       push edx
005d1731 50                       push eax
005d1732 8d857cffffff             lea eax, [ebp - 0x84]
005d1738 50                       push eax
005d1739 ffd3                     call ebx
005d173b 50                       push eax
005d173c 8d4748                   lea eax, [edi + 0x48]
005d173f 50                       push eax
005d1740 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d1746 51                       push ecx
005d1747 ffd3                     call ebx
005d1749 50                       push eax
005d174a 8d955cffffff             lea edx, [ebp - 0xa4]
005d1750 52                       push edx
005d1751 ff15c0114000             call dword ptr [0x4011c0]
005d1757 50                       push eax
005d1758 8d87b8000000             lea eax, [edi + 0xb8]
005d175e 50                       push eax
005d175f 8d4734                   lea eax, [edi + 0x34]
005d1762 50                       push eax
005d1763 8d8ddcfeffff             lea ecx, [ebp - 0x124]
005d1769 51                       push ecx
005d176a 8d954cffffff             lea edx, [ebp - 0xb4]
005d1770 52                       push edx
005d1771 ff15d0104000             call dword ptr [0x4010d0]
005d1777 50                       push eax
005d1778 8d853cffffff             lea eax, [ebp - 0xc4]
005d177e 50                       push eax
005d177f ff15c0114000             call dword ptr [0x4011c0]
005d1785 50                       push eax
005d1786 8d8d2cffffff             lea ecx, [ebp - 0xd4]
005d178c 51                       push ecx
005d178d ffd3                     call ebx
005d178f 8bd0                     mov edx, eax
005d1791 8d8d1cffffff             lea ecx, [ebp - 0xe4]
005d1797 ffd6                     call esi
005d1799 6a03                     push 3
005d179b 8d951cffffff             lea edx, [ebp - 0xe4]
005d17a1 52                       push edx
005d17a2 8d850cffffff             lea eax, [ebp - 0xf4]
005d17a8 50                       push eax
005d17a9 ff15c8114000             call dword ptr [0x4011c8]
005d17af 8d8f84000000             lea ecx, [edi + 0x84]
005d17b5 8d950cffffff             lea edx, [ebp - 0xf4]
005d17bb ffd6                     call esi
005d17bd 8d8d0cffffff             lea ecx, [ebp - 0xf4]
005d17c3 51                       push ecx
005d17c4 8d951cffffff             lea edx, [ebp - 0xe4]
005d17ca 52                       push edx
005d17cb 6a02                     push 2
005d17cd ff1548104000             call dword ptr [0x401048]
005d17d3 83c40c                   add esp, 0xc
005d17d6 c785f4feffff01000000     mov dword ptr [ebp - 0x10c], 1
005d17e0 c785ecfeffff02000000     mov dword ptr [ebp - 0x114], 2
005d17ea dd0560771801             fld qword ptr [0x1187760]
005d17f0 dcc0                     fadd st(0), st(0)
005d17f2 dd9d04ffffff             fstp qword ptr [ebp - 0xfc]
005d17f8 c785fcfeffff05000000     mov dword ptr [ebp - 0x104], 5
005d1802 8d85ecfeffff             lea eax, [ebp - 0x114]
005d1808 50                       push eax
005d1809 8d8dfcfeffff             lea ecx, [ebp - 0x104]
005d180f 51                       push ecx
005d1810 8d475c                   lea eax, [edi + 0x5c]
005d1813 50                       push eax
005d1814 8d957cffffff             lea edx, [ebp - 0x84]
005d181a 52                       push edx
005d181b ffd3                     call ebx
005d181d 50                       push eax
005d181e 8d4748                   lea eax, [edi + 0x48]
005d1821 50                       push eax
005d1822 8d856cffffff             lea eax, [ebp - 0x94]
005d1828 50                       push eax
005d1829 ffd3                     call ebx
005d182b 50                       push eax
005d182c 8d8fc8000000             lea ecx, [edi + 0xc8]
005d1832 51                       push ecx
005d1833 8d955cffffff             lea edx, [ebp - 0xa4]
005d1839 52                       push edx
005d183a ffd3                     call ebx
005d183c 50                       push eax
005d183d 8d854cffffff             lea eax, [ebp - 0xb4]
005d1843 50                       push eax
005d1844 ff15c0114000             call dword ptr [0x4011c0]
005d184a 8bd0                     mov edx, eax
005d184c 8d8d3cffffff             lea ecx, [ebp - 0xc4]
005d1852 ffd6                     call esi
005d1854 6a03                     push 3
005d1856 8d8d3cffffff             lea ecx, [ebp - 0xc4]
005d185c 51                       push ecx
005d185d 8d952cffffff             lea edx, [ebp - 0xd4]
005d1863 52                       push edx
005d1864 ff15c8114000             call dword ptr [0x4011c8]
005d186a 8d8f98000000             lea ecx, [edi + 0x98]
005d1870 8d952cffffff             lea edx, [ebp - 0xd4]
005d1876 ffd6                     call esi
005d1878 8d852cffffff             lea eax, [ebp - 0xd4]
005d187e 50                       push eax
005d187f 8d8d3cffffff             lea ecx, [ebp - 0xc4]
005d1885 51                       push ecx
005d1886 6a02                     push 2
005d1888 ff1548104000             call dword ptr [0x401048]
005d188e 83c40c                   add esp, 0xc
005d1891 8d8784000000             lea eax, [edi + 0x84]
005d1897 50                       push eax
005d1898 8d8798000000             lea eax, [edi + 0x98]
005d189e 50                       push eax
005d189f 8d957cffffff             lea edx, [ebp - 0x84]
005d18a5 52                       push edx
005d18a6 ffd3                     call ebx
005d18a8 50                       push eax
005d18a9 8d8784000000             lea eax, [edi + 0x84]
005d18af 50                       push eax
005d18b0 8d8798000000             lea eax, [edi + 0x98]
005d18b6 50                       push eax
005d18b7 8d856cffffff             lea eax, [ebp - 0x94]
005d18bd 50                       push eax
005d18be ff1570124000             call dword ptr [0x401270]
005d18c4 50                       push eax
005d18c5 8d8d5cffffff             lea ecx, [ebp - 0xa4]
005d18cb 51                       push ecx
005d18cc ff15c0114000             call dword ptr [0x4011c0]
005d18d2 8bd0                     mov edx, eax
005d18d4 8d8fa8000000             lea ecx, [edi + 0xa8]
005d18da ffd6                     call esi
005d18dc 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d18e2 ff1524104000             call dword ptr [0x401024]
005d18e8 6800001040               push 0x40100000
005d18ed 6a00                     push 0
005d18ef 6800002440               push 0x40240000
005d18f4 6a00                     push 0
005d18f6 ff1548124000             call dword ptr [0x401248]
005d18fc dd9d04ffffff             fstp qword ptr [ebp - 0xfc]
005d1902 c785fcfeffff05000000     mov dword ptr [ebp - 0x104], 5
005d190c 8d87d8000000             lea eax, [edi + 0xd8]
005d1912 50                       push eax
005d1913 8d95fcfeffff             lea edx, [ebp - 0x104]
005d1919 52                       push edx
005d191a 8d857cffffff             lea eax, [ebp - 0x84]
005d1920 50                       push eax
005d1921 ffd3                     call ebx
005d1923 8bd0                     mov edx, eax
005d1925 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d192b ffd6                     call esi
005d192d 6a02                     push 2
005d192f 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d1935 51                       push ecx
005d1936 8d955cffffff             lea edx, [ebp - 0xa4]
005d193c 52                       push edx
005d193d ff15c8114000             call dword ptr [0x4011c8]
005d1943 8d955cffffff             lea edx, [ebp - 0xa4]
005d1949 8b8f60010000             mov ecx, dword ptr [edi + 0x160]
005d194f ffd6                     call esi
005d1951 8d855cffffff             lea eax, [ebp - 0xa4]
005d1957 50                       push eax
005d1958 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d195e 51                       push ecx
005d195f 6a02                     push 2
005d1961 ff1548104000             call dword ptr [0x401048]
005d1967 83c40c                   add esp, 0xc
005d196a 6a02                     push 2
005d196c 8d87b8000000             lea eax, [edi + 0xb8]
005d1972 50                       push eax
005d1973 8d957cffffff             lea edx, [ebp - 0x84]
005d1979 52                       push edx
005d197a ff15c8114000             call dword ptr [0x4011c8]
005d1980 8d957cffffff             lea edx, [ebp - 0x84]
005d1986 8b8f60010000             mov ecx, dword ptr [edi + 0x160]
005d198c 83c110                   add ecx, 0x10
005d198f ffd6                     call esi
005d1991 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d1997 ff1524104000             call dword ptr [0x401024]
005d199d 6a02                     push 2
005d199f 8d475c                   lea eax, [edi + 0x5c]
005d19a2 50                       push eax
005d19a3 8d857cffffff             lea eax, [ebp - 0x84]
005d19a9 50                       push eax
005d19aa ff15c8114000             call dword ptr [0x4011c8]
005d19b0 8d957cffffff             lea edx, [ebp - 0x84]
005d19b6 8b8f60010000             mov ecx, dword ptr [edi + 0x160]
005d19bc 83c120                   add ecx, 0x20
005d19bf ffd6                     call esi
005d19c1 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d19c7 ff1524104000             call dword ptr [0x401024]
005d19cd 6800000840               push 0x40080000
005d19d2 6a00                     push 0
005d19d4 6800002440               push 0x40240000
005d19d9 6a00                     push 0
005d19db ff1548124000             call dword ptr [0x401248]
005d19e1 dd9d04ffffff             fstp qword ptr [ebp - 0xfc]
005d19e7 c785fcfeffff05000000     mov dword ptr [ebp - 0x104], 5
005d19f1 8d87e8000000             lea eax, [edi + 0xe8]
005d19f7 50                       push eax
005d19f8 8d8dfcfeffff             lea ecx, [ebp - 0x104]
005d19fe 51                       push ecx
005d19ff 8d957cffffff             lea edx, [ebp - 0x84]
005d1a05 52                       push edx
005d1a06 ffd3                     call ebx
005d1a08 8bd0                     mov edx, eax
005d1a0a 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d1a10 ffd6                     call esi
005d1a12 6a03                     push 3
005d1a14 8d856cffffff             lea eax, [ebp - 0x94]
005d1a1a 50                       push eax
005d1a1b 8d8d5cffffff             lea ecx, [ebp - 0xa4]
005d1a21 51                       push ecx
005d1a22 ff15c8114000             call dword ptr [0x4011c8]
005d1a28 8d955cffffff             lea edx, [ebp - 0xa4]
005d1a2e 8b8f60010000             mov ecx, dword ptr [edi + 0x160]
005d1a34 83c130                   add ecx, 0x30
005d1a37 ffd6                     call esi
005d1a39 8d955cffffff             lea edx, [ebp - 0xa4]
005d1a3f 52                       push edx
005d1a40 8d856cffffff             lea eax, [ebp - 0x94]
005d1a46 50                       push eax
005d1a47 6a02                     push 2
005d1a49 ff1548104000             call dword ptr [0x401048]
005d1a4f 83c40c                   add esp, 0xc
005d1a52 6a03                     push 3
005d1a54 8d8784000000             lea eax, [edi + 0x84]
005d1a5a 50                       push eax
005d1a5b 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d1a61 51                       push ecx
005d1a62 ff15c8114000             call dword ptr [0x4011c8]
005d1a68 8d957cffffff             lea edx, [ebp - 0x84]
005d1a6e 8b8f60010000             mov ecx, dword ptr [edi + 0x160]
005d1a74 83c140                   add ecx, 0x40
005d1a77 ffd6                     call esi
005d1a79 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d1a7f ff1524104000             call dword ptr [0x401024]
005d1a85 6a03                     push 3
005d1a87 8d8798000000             lea eax, [edi + 0x98]
005d1a8d 50                       push eax
005d1a8e 8d957cffffff             lea edx, [ebp - 0x84]
005d1a94 52                       push edx
005d1a95 ff15c8114000             call dword ptr [0x4011c8]
005d1a9b 8d957cffffff             lea edx, [ebp - 0x84]
005d1aa1 8b8f60010000             mov ecx, dword ptr [edi + 0x160]
005d1aa7 83c150                   add ecx, 0x50
005d1aaa ffd6                     call esi
005d1aac 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d1ab2 ff1524104000             call dword ptr [0x401024]
005d1ab8 6a03                     push 3
005d1aba 8d87a8000000             lea eax, [edi + 0xa8]
005d1ac0 50                       push eax
005d1ac1 8d857cffffff             lea eax, [ebp - 0x84]
005d1ac7 50                       push eax
005d1ac8 ff15c8114000             call dword ptr [0x4011c8]
005d1ace 8b8760010000             mov eax, dword ptr [edi + 0x160]
005d1ad4 8d4860                   lea ecx, [eax + 0x60]
005d1ad7 898d7cfeffff             mov dword ptr [ebp - 0x184], ecx
005d1add 8d957cffffff             lea edx, [ebp - 0x84]
005d1ae3 ffd6                     call esi
005d1ae5 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d1aeb ff1524104000             call dword ptr [0x401024]
005d1af1 6800000840               push 0x40080000
005d1af6 6a00                     push 0
005d1af8 6800002440               push 0x40240000
005d1afd 6a00                     push 0
005d1aff ff1548124000             call dword ptr [0x401248]
005d1b05 dd9d04ffffff             fstp qword ptr [ebp - 0xfc]
005d1b0b c785fcfeffff05000000     mov dword ptr [ebp - 0x104], 5
005d1b15 8d4dac                   lea ecx, [ebp - 0x54]
005d1b18 51                       push ecx
005d1b19 8d95fcfeffff             lea edx, [ebp - 0x104]
005d1b1f 52                       push edx
005d1b20 8d857cffffff             lea eax, [ebp - 0x84]
005d1b26 50                       push eax
005d1b27 ffd3                     call ebx
005d1b29 8bd0                     mov edx, eax
005d1b2b 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d1b31 ffd6                     call esi
005d1b33 6a02                     push 2
005d1b35 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d1b3b 51                       push ecx
005d1b3c 8d955cffffff             lea edx, [ebp - 0xa4]
005d1b42 52                       push edx
005d1b43 ff15c8114000             call dword ptr [0x4011c8]
005d1b49 8d955cffffff             lea edx, [ebp - 0xa4]
005d1b4f 8b9f60010000             mov ebx, dword ptr [edi + 0x160]
005d1b55 8d4b70                   lea ecx, [ebx + 0x70]
005d1b58 ffd6                     call esi
005d1b5a 8d855cffffff             lea eax, [ebp - 0xa4]
005d1b60 50                       push eax
005d1b61 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d1b67 51                       push ecx
005d1b68 6a02                     push 2
005d1b6a ff1548104000             call dword ptr [0x401048]
005d1b70 83c40c                   add esp, 0xc
005d1b73 c78504ffffff7b14ae47     mov dword ptr [ebp - 0xfc], 0x47ae147b
005d1b7d c78508ffffffe17a843f     mov dword ptr [ebp - 0xf8], 0x3f847ae1
005d1b87 b805800000               mov eax, 0x8005
005d1b8c 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
005d1b92 c785f4feffff713d0ad7     mov dword ptr [ebp - 0x10c], 0xd70a3d71
005d1b9c c785f8feffffff69f840     mov dword ptr [ebp - 0x108], 0x40f869ff
005d1ba6 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
005d1bac 53                       push ebx
005d1bad 8d95fcfeffff             lea edx, [ebp - 0x104]
005d1bb3 52                       push edx
005d1bb4 8d857cffffff             lea eax, [ebp - 0x84]
005d1bba 50                       push eax
005d1bbb ff153c124000             call dword ptr [0x40123c]
005d1bc1 50                       push eax
005d1bc2 53                       push ebx
005d1bc3 8d8decfeffff             lea ecx, [ebp - 0x114]
005d1bc9 51                       push ecx
005d1bca 8d956cffffff             lea edx, [ebp - 0x94]
005d1bd0 52                       push edx
005d1bd1 8b1d1c114000             mov ebx, dword ptr [0x40111c]
005d1bd7 ffd3                     call ebx
005d1bd9 50                       push eax
005d1bda 8d855cffffff             lea eax, [ebp - 0xa4]
005d1be0 50                       push eax
005d1be1 ff156c114000             call dword ptr [0x40116c]
005d1be7 50                       push eax
005d1be8 ff1508114000             call dword ptr [0x401108]
005d1bee 6685c0                   test ax, ax
005d1bf1 740b                     je 0x5d1bfe
005d1bf3 68bd7f0000               push 0x7fbd
005d1bf8 ff1588104000             call dword ptr [0x401088]
005d1bfe c78504ffffff7b14ae47     mov dword ptr [ebp - 0xfc], 0x47ae147b
005d1c08 c78508ffffffe17a843f     mov dword ptr [ebp - 0xf8], 0x3f847ae1
005d1c12 b805800000               mov eax, 0x8005
005d1c17 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
005d1c1d c785f4feffff713d0ad7     mov dword ptr [ebp - 0x10c], 0xd70a3d71
005d1c27 c785f8feffffff69f840     mov dword ptr [ebp - 0x108], 0x40f869ff
005d1c31 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
005d1c37 8b8760010000             mov eax, dword ptr [edi + 0x160]
005d1c3d 83c010                   add eax, 0x10
005d1c40 898578feffff             mov dword ptr [ebp - 0x188], eax
005d1c46 50                       push eax
005d1c47 8d8dfcfeffff             lea ecx, [ebp - 0x104]
005d1c4d 51                       push ecx
005d1c4e 8d957cffffff             lea edx, [ebp - 0x84]
005d1c54 52                       push edx
005d1c55 ff153c124000             call dword ptr [0x40123c]
005d1c5b 50                       push eax
005d1c5c 8b8578feffff             mov eax, dword ptr [ebp - 0x188]
005d1c62 50                       push eax
005d1c63 8d8decfeffff             lea ecx, [ebp - 0x114]
005d1c69 51                       push ecx
005d1c6a 8d956cffffff             lea edx, [ebp - 0x94]
005d1c70 52                       push edx
005d1c71 ffd3                     call ebx
005d1c73 50                       push eax
005d1c74 8d855cffffff             lea eax, [ebp - 0xa4]
005d1c7a 50                       push eax
005d1c7b ff156c114000             call dword ptr [0x40116c]
005d1c81 50                       push eax
005d1c82 ff1508114000             call dword ptr [0x401108]
005d1c88 6685c0                   test ax, ax
005d1c8b 740b                     je 0x5d1c98
005d1c8d 68bd7f0000               push 0x7fbd
005d1c92 ff1588104000             call dword ptr [0x401088]
005d1c98 c78504ffffff7b14ae47     mov dword ptr [ebp - 0xfc], 0x47ae147b
005d1ca2 c78508ffffffe17a843f     mov dword ptr [ebp - 0xf8], 0x3f847ae1
005d1cac b805800000               mov eax, 0x8005
005d1cb1 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
005d1cb7 c785f4feffff713d0ad7     mov dword ptr [ebp - 0x10c], 0xd70a3d71
005d1cc1 c785f8feffffff69f840     mov dword ptr [ebp - 0x108], 0x40f869ff
005d1ccb 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
005d1cd1 8b8760010000             mov eax, dword ptr [edi + 0x160]
005d1cd7 83c020                   add eax, 0x20
005d1cda 898574feffff             mov dword ptr [ebp - 0x18c], eax
005d1ce0 50                       push eax
005d1ce1 8d8dfcfeffff             lea ecx, [ebp - 0x104]
005d1ce7 51                       push ecx
005d1ce8 8d957cffffff             lea edx, [ebp - 0x84]
005d1cee 52                       push edx
005d1cef ff153c124000             call dword ptr [0x40123c]
005d1cf5 50                       push eax
005d1cf6 8b8574feffff             mov eax, dword ptr [ebp - 0x18c]
005d1cfc 50                       push eax
005d1cfd 8d8decfeffff             lea ecx, [ebp - 0x114]
005d1d03 51                       push ecx
005d1d04 8d956cffffff             lea edx, [ebp - 0x94]
005d1d0a 52                       push edx
005d1d0b ffd3                     call ebx
005d1d0d 50                       push eax
005d1d0e 8d855cffffff             lea eax, [ebp - 0xa4]
005d1d14 50                       push eax
005d1d15 ff156c114000             call dword ptr [0x40116c]
005d1d1b 50                       push eax
005d1d1c ff1508114000             call dword ptr [0x401108]
005d1d22 6685c0                   test ax, ax
005d1d25 740b                     je 0x5d1d32
005d1d27 68bd7f0000               push 0x7fbd
005d1d2c ff1588104000             call dword ptr [0x401088]
005d1d32 c78504fffffffca9f1d2     mov dword ptr [ebp - 0xfc], 0xd2f1a9fc
005d1d3c c78508ffffff4d62503f     mov dword ptr [ebp - 0xf8], 0x3f50624d
005d1d46 b805800000               mov eax, 0x8005
005d1d4b 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
005d1d51 c785f4feffff5a643bdf     mov dword ptr [ebp - 0x10c], 0xdf3b645a
005d1d5b c785f8feffffff87c340     mov dword ptr [ebp - 0x108], 0x40c387ff
005d1d65 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
005d1d6b 8b8760010000             mov eax, dword ptr [edi + 0x160]
005d1d71 83c030                   add eax, 0x30
005d1d74 898570feffff             mov dword ptr [ebp - 0x190], eax
005d1d7a 50                       push eax
005d1d7b 8d8dfcfeffff             lea ecx, [ebp - 0x104]
005d1d81 51                       push ecx
005d1d82 8d957cffffff             lea edx, [ebp - 0x84]
005d1d88 52                       push edx
005d1d89 ff153c124000             call dword ptr [0x40123c]
005d1d8f 50                       push eax
005d1d90 8b8570feffff             mov eax, dword ptr [ebp - 0x190]
005d1d96 50                       push eax
005d1d97 8d8decfeffff             lea ecx, [ebp - 0x114]
005d1d9d 51                       push ecx
005d1d9e 8d956cffffff             lea edx, [ebp - 0x94]
005d1da4 52                       push edx
005d1da5 ffd3                     call ebx
005d1da7 50                       push eax
005d1da8 8d855cffffff             lea eax, [ebp - 0xa4]
005d1dae 50                       push eax
005d1daf ff156c114000             call dword ptr [0x40116c]
005d1db5 50                       push eax
005d1db6 ff1508114000             call dword ptr [0x401108]
005d1dbc 6685c0                   test ax, ax
005d1dbf 740b                     je 0x5d1dcc
005d1dc1 68bd7f0000               push 0x7fbd
005d1dc6 ff1588104000             call dword ptr [0x401088]
005d1dcc c78504ffffff7b14ae47     mov dword ptr [ebp - 0xfc], 0x47ae147b
005d1dd6 c78508ffffffe17a843f     mov dword ptr [ebp - 0xf8], 0x3f847ae1
005d1de0 b805800000               mov eax, 0x8005
005d1de5 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
005d1deb c785f4feffff713d0ad7     mov dword ptr [ebp - 0x10c], 0xd70a3d71
005d1df5 c785f8feffffff69f840     mov dword ptr [ebp - 0x108], 0x40f869ff
005d1dff 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
005d1e05 8b8760010000             mov eax, dword ptr [edi + 0x160]
005d1e0b 83c040                   add eax, 0x40
005d1e0e 89856cfeffff             mov dword ptr [ebp - 0x194], eax
005d1e14 50                       push eax
005d1e15 8d8dfcfeffff             lea ecx, [ebp - 0x104]
005d1e1b 51                       push ecx
005d1e1c 8d957cffffff             lea edx, [ebp - 0x84]
005d1e22 52                       push edx
005d1e23 ff153c124000             call dword ptr [0x40123c]
005d1e29 50                       push eax
005d1e2a 8b856cfeffff             mov eax, dword ptr [ebp - 0x194]
005d1e30 50                       push eax
005d1e31 8d8decfeffff             lea ecx, [ebp - 0x114]
005d1e37 51                       push ecx
005d1e38 8d956cffffff             lea edx, [ebp - 0x94]
005d1e3e 52                       push edx
005d1e3f ffd3                     call ebx
005d1e41 50                       push eax
005d1e42 8d855cffffff             lea eax, [ebp - 0xa4]
005d1e48 50                       push eax
005d1e49 ff156c114000             call dword ptr [0x40116c]
005d1e4f 50                       push eax
005d1e50 ff1508114000             call dword ptr [0x401108]
005d1e56 6685c0                   test ax, ax
005d1e59 740b                     je 0x5d1e66
005d1e5b 68bd7f0000               push 0x7fbd
005d1e60 ff1588104000             call dword ptr [0x401088]
005d1e66 c78504ffffff7b14ae47     mov dword ptr [ebp - 0xfc], 0x47ae147b
005d1e70 c78508ffffffe17a843f     mov dword ptr [ebp - 0xf8], 0x3f847ae1
005d1e7a b805800000               mov eax, 0x8005
005d1e7f 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
005d1e85 c785f4feffff713d0ad7     mov dword ptr [ebp - 0x10c], 0xd70a3d71
005d1e8f c785f8feffffff69f840     mov dword ptr [ebp - 0x108], 0x40f869ff
005d1e99 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
005d1e9f 8b8760010000             mov eax, dword ptr [edi + 0x160]
005d1ea5 83c050                   add eax, 0x50
005d1ea8 898568feffff             mov dword ptr [ebp - 0x198], eax
005d1eae 50                       push eax
005d1eaf 8d8dfcfeffff             lea ecx, [ebp - 0x104]
005d1eb5 51                       push ecx
005d1eb6 8d957cffffff             lea edx, [ebp - 0x84]
005d1ebc 52                       push edx
005d1ebd ff153c124000             call dword ptr [0x40123c]
005d1ec3 50                       push eax
005d1ec4 8b8568feffff             mov eax, dword ptr [ebp - 0x198]
005d1eca 50                       push eax
005d1ecb 8d8decfeffff             lea ecx, [ebp - 0x114]
005d1ed1 51                       push ecx
005d1ed2 8d956cffffff             lea edx, [ebp - 0x94]
005d1ed8 52                       push edx
005d1ed9 ffd3                     call ebx
005d1edb 50                       push eax
005d1edc 8d855cffffff             lea eax, [ebp - 0xa4]
005d1ee2 50                       push eax
005d1ee3 ff156c114000             call dword ptr [0x40116c]
005d1ee9 50                       push eax
005d1eea ff1508114000             call dword ptr [0x401108]
005d1ef0 6685c0                   test ax, ax
005d1ef3 740b                     je 0x5d1f00
005d1ef5 68bd7f0000               push 0x7fbd
005d1efa ff1588104000             call dword ptr [0x401088]
005d1f00 c78504ffffff7b14ae47     mov dword ptr [ebp - 0xfc], 0x47ae147b
005d1f0a c78508ffffffe17a843f     mov dword ptr [ebp - 0xf8], 0x3f847ae1
005d1f14 b805800000               mov eax, 0x8005
005d1f19 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
005d1f1f c785f4feffff713d0ad7     mov dword ptr [ebp - 0x10c], 0xd70a3d71
005d1f29 c785f8feffffff69f840     mov dword ptr [ebp - 0x108], 0x40f869ff
005d1f33 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
005d1f39 8b8d7cfeffff             mov ecx, dword ptr [ebp - 0x184]
005d1f3f 51                       push ecx
005d1f40 8d95fcfeffff             lea edx, [ebp - 0x104]
005d1f46 52                       push edx
005d1f47 8d857cffffff             lea eax, [ebp - 0x84]
005d1f4d 50                       push eax
005d1f4e ff153c124000             call dword ptr [0x40123c]
005d1f54 50                       push eax
005d1f55 8b8d7cfeffff             mov ecx, dword ptr [ebp - 0x184]
005d1f5b 51                       push ecx
005d1f5c 8d95ecfeffff             lea edx, [ebp - 0x114]
005d1f62 52                       push edx
005d1f63 8d856cffffff             lea eax, [ebp - 0x94]
005d1f69 50                       push eax
005d1f6a ffd3                     call ebx
005d1f6c 50                       push eax
005d1f6d 8d8d5cffffff             lea ecx, [ebp - 0xa4]
005d1f73 51                       push ecx
005d1f74 ff156c114000             call dword ptr [0x40116c]
005d1f7a 50                       push eax
005d1f7b ff1508114000             call dword ptr [0x401108]
005d1f81 6685c0                   test ax, ax
005d1f84 740b                     je 0x5d1f91
005d1f86 68bd7f0000               push 0x7fbd
005d1f8b ff1588104000             call dword ptr [0x401088]
005d1f91 8b17                     mov edx, dword ptr [edi]
005d1f93 57                       push edi
005d1f94 ff922c030000             call dword ptr [edx + 0x32c]
005d1f9a 50                       push eax
005d1f9b 8d4594                   lea eax, [ebp - 0x6c]
005d1f9e 50                       push eax
005d1f9f ff15e4104000             call dword ptr [0x4010e4]
005d1fa5 8bd8                     mov ebx, eax
005d1fa7 8b0b                     mov ecx, dword ptr [ebx]
005d1fa9 8d5590                   lea edx, [ebp - 0x70]
005d1fac 52                       push edx
005d1fad 6a06                     push 6
005d1faf 53                       push ebx
005d1fb0 ff5140                   call dword ptr [ecx + 0x40]
005d1fb3 dbe2                     fnclex 
005d1fb5 85c0                     test eax, eax
005d1fb7 7d0f                     jge 0x5d1fc8
005d1fb9 6a40                     push 0x40
005d1fbb 6868214500               push 0x452168
005d1fc0 53                       push ebx
005d1fc1 50                       push eax
005d1fc2 ff15a0104000             call dword ptr [0x4010a0]
005d1fc8 8b5d90                   mov ebx, dword ptr [ebp - 0x70]
005d1fcb 899db8feffff             mov dword ptr [ebp - 0x148], ebx
005d1fd1 c78504ffffff4c244500     mov dword ptr [ebp - 0xfc], 0x45244c
005d1fdb c785fcfeffff08000000     mov dword ptr [ebp - 0x104], 8
005d1fe5 8d95fcfeffff             lea edx, [ebp - 0x104]
005d1feb 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d1ff1 ff1578124000             call dword ptr [0x401278]
005d1ff7 8b8760010000             mov eax, dword ptr [edi + 0x160]
005d1ffd 6a01                     push 1
005d1fff 6a01                     push 1
005d2001 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d2007 51                       push ecx
005d2008 83c060                   add eax, 0x60
005d200b 50                       push eax
005d200c 8d956cffffff             lea edx, [ebp - 0x94]
005d2012 52                       push edx
005d2013 ff1590104000             call dword ptr [0x401090]
005d2019 8b1b                     mov ebx, dword ptr [ebx]
005d201b 8d856cffffff             lea eax, [ebp - 0x94]
005d2021 50                       push eax
005d2022 8d4d98                   lea ecx, [ebp - 0x68]
005d2025 51                       push ecx
005d2026 ff15e8114000             call dword ptr [0x4011e8]
005d202c 50                       push eax
005d202d 8bd3                     mov edx, ebx
005d202f 8b9db8feffff             mov ebx, dword ptr [ebp - 0x148]
005d2035 53                       push ebx
005d2036 ff5254                   call dword ptr [edx + 0x54]
005d2039 dbe2                     fnclex 
005d203b 85c0                     test eax, eax
005d203d 7d0f                     jge 0x5d204e
005d203f 6a54                     push 0x54
005d2041 68f0074500               push 0x4507f0
005d2046 53                       push ebx
005d2047 50                       push eax
005d2048 ff15a0104000             call dword ptr [0x4010a0]
005d204e 8d4d98                   lea ecx, [ebp - 0x68]
005d2051 ff15ec124000             call dword ptr [0x4012ec]
005d2057 8d4590                   lea eax, [ebp - 0x70]
005d205a 50                       push eax
005d205b 8d4d94                   lea ecx, [ebp - 0x6c]
005d205e 51                       push ecx
005d205f bb02000000               mov ebx, 2
005d2064 53                       push ebx
005d2065 ff1560104000             call dword ptr [0x401060]
005d206b 8d956cffffff             lea edx, [ebp - 0x94]
005d2071 52                       push edx
005d2072 8d857cffffff             lea eax, [ebp - 0x84]
005d2078 50                       push eax
005d2079 53                       push ebx
005d207a ff1548104000             call dword ptr [0x401048]
005d2080 83c418                   add esp, 0x18
005d2083 c785e4feffff01000000     mov dword ptr [ebp - 0x11c], 1
005d208d 899ddcfeffff             mov dword ptr [ebp - 0x124], ebx
005d2093 dd0560771801             fld qword ptr [0x1187760]
005d2099 dcc0                     fadd st(0), st(0)
005d209b dd9d04ffffff             fstp qword ptr [ebp - 0xfc]
005d20a1 c785fcfeffff05000000     mov dword ptr [ebp - 0x104], 5
005d20ab 899df4feffff             mov dword ptr [ebp - 0x10c], ebx
005d20b1 899decfeffff             mov dword ptr [ebp - 0x114], ebx
005d20b7 6800000840               push 0x40080000
005d20bc 6a00                     push 0
005d20be 6800002440               push 0x40240000
005d20c3 6a00                     push 0
005d20c5 ff1548124000             call dword ptr [0x401248]
005d20cb dd9dd4feffff             fstp qword ptr [ebp - 0x12c]
005d20d1 c785ccfeffff05000000     mov dword ptr [ebp - 0x134], 5
005d20db 8b8760010000             mov eax, dword ptr [edi + 0x160]
005d20e1 8d4870                   lea ecx, [eax + 0x70]
005d20e4 898d60feffff             mov dword ptr [ebp - 0x1a0], ecx
005d20ea 8d95dcfeffff             lea edx, [ebp - 0x124]
005d20f0 52                       push edx
005d20f1 8d8dfcfeffff             lea ecx, [ebp - 0x104]
005d20f7 51                       push ecx
005d20f8 83c020                   add eax, 0x20
005d20fb 50                       push eax
005d20fc 8d957cffffff             lea edx, [ebp - 0x84]
005d2102 52                       push edx
005d2103 8b1da0114000             mov ebx, dword ptr [0x4011a0]
005d2109 ffd3                     call ebx
005d210b 50                       push eax
005d210c 8d85ecfeffff             lea eax, [ebp - 0x114]
005d2112 50                       push eax
005d2113 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d2119 51                       push ecx
005d211a ff15d0104000             call dword ptr [0x4010d0]
005d2120 50                       push eax
005d2121 8b970c010000             mov edx, dword ptr [edi + 0x10c]
005d2127 83c230                   add edx, 0x30
005d212a 52                       push edx
005d212b 8d855cffffff             lea eax, [ebp - 0xa4]
005d2131 50                       push eax
005d2132 ffd3                     call ebx
005d2134 50                       push eax
005d2135 8d8d4cffffff             lea ecx, [ebp - 0xb4]
005d213b 51                       push ecx
005d213c ff15c0114000             call dword ptr [0x4011c0]
005d2142 50                       push eax
005d2143 8d95ccfeffff             lea edx, [ebp - 0x134]
005d2149 52                       push edx
005d214a 8d853cffffff             lea eax, [ebp - 0xc4]
005d2150 50                       push eax
005d2151 ffd3                     call ebx
005d2153 8bd0                     mov edx, eax
005d2155 8b8d60feffff             mov ecx, dword ptr [ebp - 0x1a0]
005d215b ffd6                     call esi
005d215d 66833d6076180100         cmp word ptr [0x1187660], 0
005d2165 0f8412020000             je 0x5d237d
005d216b c78504ffffff01000000     mov dword ptr [ebp - 0xfc], 1
005d2175 c785fcfeffff02800000     mov dword ptr [ebp - 0x104], 0x8002
005d217f 8b8d60feffff             mov ecx, dword ptr [ebp - 0x1a0]
005d2185 51                       push ecx
005d2186 8d95fcfeffff             lea edx, [ebp - 0x104]
005d218c 52                       push edx
005d218d ff1550114000             call dword ptr [0x401150]
005d2193 6685c0                   test ax, ax
005d2196 8b07                     mov eax, dword ptr [edi]
005d2198 57                       push edi
005d2199 0f8411010000             je 0x5d22b0
005d219f ff9010030000             call dword ptr [eax + 0x310]
005d21a5 50                       push eax
005d21a6 8d4d94                   lea ecx, [ebp - 0x6c]
005d21a9 51                       push ecx
005d21aa ff15e4104000             call dword ptr [0x4010e4]
005d21b0 8bf0                     mov esi, eax
005d21b2 c785f4feffff5c6f4500     mov dword ptr [ebp - 0x10c], 0x456f5c
005d21bc bb08000000               mov ebx, 8
005d21c1 899decfeffff             mov dword ptr [ebp - 0x114], ebx
005d21c7 c78504ffffffbc224500     mov dword ptr [ebp - 0xfc], 0x4522bc
005d21d1 899dfcfeffff             mov dword ptr [ebp - 0x104], ebx
005d21d7 8d95fcfeffff             lea edx, [ebp - 0x104]
005d21dd 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d21e3 ff1578124000             call dword ptr [0x401278]
005d21e9 6a01                     push 1
005d21eb 6a01                     push 1
005d21ed 8d957cffffff             lea edx, [ebp - 0x84]
005d21f3 52                       push edx
005d21f4 8b8760010000             mov eax, dword ptr [edi + 0x160]
005d21fa 83c070                   add eax, 0x70
005d21fd 50                       push eax
005d21fe 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d2204 51                       push ecx
005d2205 ff1590104000             call dword ptr [0x401090]
005d220b c785e4feffff706f4500     mov dword ptr [ebp - 0x11c], 0x456f70
005d2215 899ddcfeffff             mov dword ptr [ebp - 0x124], ebx
005d221b 8b1e                     mov ebx, dword ptr [esi]
005d221d 8d95ecfeffff             lea edx, [ebp - 0x114]
005d2223 52                       push edx
005d2224 8d856cffffff             lea eax, [ebp - 0x94]
005d222a 50                       push eax
005d222b 8d8d5cffffff             lea ecx, [ebp - 0xa4]
005d2231 51                       push ecx
005d2232 ff15f0114000             call dword ptr [0x4011f0]
005d2238 50                       push eax
005d2239 8d95dcfeffff             lea edx, [ebp - 0x124]
005d223f 52                       push edx
005d2240 8d854cffffff             lea eax, [ebp - 0xb4]
005d2246 50                       push eax
005d2247 ff15f0114000             call dword ptr [0x4011f0]
005d224d 50                       push eax
005d224e 8d4d98                   lea ecx, [ebp - 0x68]
005d2251 51                       push ecx
005d2252 ff15e8114000             call dword ptr [0x4011e8]
005d2258 50                       push eax
005d2259 56                       push esi
005d225a ff5354                   call dword ptr [ebx + 0x54]
005d225d dbe2                     fnclex 
005d225f 85c0                     test eax, eax
005d2261 7d0f                     jge 0x5d2272
005d2263 6a54                     push 0x54
005d2265 68f0074500               push 0x4507f0
005d226a 56                       push esi
005d226b 50                       push eax
005d226c ff15a0104000             call dword ptr [0x4010a0]
005d2272 8d4d98                   lea ecx, [ebp - 0x68]
005d2275 ff15ec124000             call dword ptr [0x4012ec]
005d227b 8d4d94                   lea ecx, [ebp - 0x6c]
005d227e ff15e8124000             call dword ptr [0x4012e8]
005d2284 8d954cffffff             lea edx, [ebp - 0xb4]
005d228a 52                       push edx
005d228b 8d855cffffff             lea eax, [ebp - 0xa4]
005d2291 50                       push eax
005d2292 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d2298 51                       push ecx
005d2299 8d957cffffff             lea edx, [ebp - 0x84]
005d229f 52                       push edx
005d22a0 6a04                     push 4
005d22a2 ff1548104000             call dword ptr [0x401048]
005d22a8 83c414                   add esp, 0x14
005d22ab e935020000               jmp 0x5d24e5
005d22b0 ff9010030000             call dword ptr [eax + 0x310]
005d22b6 50                       push eax
005d22b7 8d4d94                   lea ecx, [ebp - 0x6c]
005d22ba 51                       push ecx
005d22bb ff15e4104000             call dword ptr [0x4010e4]
005d22c1 8bf0                     mov esi, eax
005d22c3 c785f4feffff5c6f4500     mov dword ptr [ebp - 0x10c], 0x456f5c
005d22cd bb08000000               mov ebx, 8
005d22d2 899decfeffff             mov dword ptr [ebp - 0x114], ebx
005d22d8 c78504ffffffbc224500     mov dword ptr [ebp - 0xfc], 0x4522bc
005d22e2 899dfcfeffff             mov dword ptr [ebp - 0x104], ebx
005d22e8 8d95fcfeffff             lea edx, [ebp - 0x104]
005d22ee 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d22f4 ff1578124000             call dword ptr [0x401278]
005d22fa 6a01                     push 1
005d22fc 6a01                     push 1
005d22fe 8d957cffffff             lea edx, [ebp - 0x84]
005d2304 52                       push edx
005d2305 8b8760010000             mov eax, dword ptr [edi + 0x160]
005d230b 83c070                   add eax, 0x70
005d230e 50                       push eax
005d230f 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d2315 51                       push ecx
005d2316 ff1590104000             call dword ptr [0x401090]
005d231c c785e4feffff806f4500     mov dword ptr [ebp - 0x11c], 0x456f80
005d2326 899ddcfeffff             mov dword ptr [ebp - 0x124], ebx
005d232c 8b1e                     mov ebx, dword ptr [esi]
005d232e 8d95ecfeffff             lea edx, [ebp - 0x114]
005d2334 52                       push edx
005d2335 8d856cffffff             lea eax, [ebp - 0x94]
005d233b 50                       push eax
005d233c 8d8d5cffffff             lea ecx, [ebp - 0xa4]
005d2342 51                       push ecx
005d2343 ff15f0114000             call dword ptr [0x4011f0]
005d2349 50                       push eax
005d234a 8d95dcfeffff             lea edx, [ebp - 0x124]
005d2350 52                       push edx
005d2351 8d854cffffff             lea eax, [ebp - 0xb4]
005d2357 50                       push eax
005d2358 ff15f0114000             call dword ptr [0x4011f0]
005d235e 50                       push eax
005d235f 8d4d98                   lea ecx, [ebp - 0x68]
005d2362 51                       push ecx
005d2363 ff15e8114000             call dword ptr [0x4011e8]
005d2369 50                       push eax
005d236a 56                       push esi
005d236b ff5354                   call dword ptr [ebx + 0x54]
005d236e dbe2                     fnclex 
005d2370 85c0                     test eax, eax
005d2372 0f8dfafeffff             jge 0x5d2272
005d2378 e9e6feffff               jmp 0x5d2263
005d237d 8b07                     mov eax, dword ptr [edi]
005d237f 57                       push edi
005d2380 ff9010030000             call dword ptr [eax + 0x310]
005d2386 50                       push eax
005d2387 8d4d94                   lea ecx, [ebp - 0x6c]
005d238a 51                       push ecx
005d238b ff15e4104000             call dword ptr [0x4010e4]
005d2391 8bd8                     mov ebx, eax
005d2393 c785e4feffff946f4500     mov dword ptr [ebp - 0x11c], 0x456f94
005d239d b808000000               mov eax, 8
005d23a2 8985dcfeffff             mov dword ptr [ebp - 0x124], eax
005d23a8 c785f4feffff4c224500     mov dword ptr [ebp - 0x10c], 0x45224c
005d23b2 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
005d23b8 8d95ecfeffff             lea edx, [ebp - 0x114]
005d23be 8d8d4cffffff             lea ecx, [ebp - 0xb4]
005d23c4 ff1578124000             call dword ptr [0x401278]
005d23ca b802000000               mov eax, 2
005d23cf 898504ffffff             mov dword ptr [ebp - 0xfc], eax
005d23d5 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
005d23db 8b870c010000             mov eax, dword ptr [edi + 0x10c]
005d23e1 83c020                   add eax, 0x20
005d23e4 50                       push eax
005d23e5 8d95fcfeffff             lea edx, [ebp - 0x104]
005d23eb 52                       push edx
005d23ec 8d857cffffff             lea eax, [ebp - 0x84]
005d23f2 50                       push eax
005d23f3 ff15d0104000             call dword ptr [0x4010d0]
005d23f9 50                       push eax
005d23fa 8b870c010000             mov eax, dword ptr [edi + 0x10c]
005d2400 83c010                   add eax, 0x10
005d2403 50                       push eax
005d2404 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d240a 51                       push ecx
005d240b ff15c0114000             call dword ptr [0x4011c0]
005d2411 8bd0                     mov edx, eax
005d2413 8d8d5cffffff             lea ecx, [ebp - 0xa4]
005d2419 ffd6                     call esi
005d241b 6a01                     push 1
005d241d 6a01                     push 1
005d241f 8d954cffffff             lea edx, [ebp - 0xb4]
005d2425 52                       push edx
005d2426 8d855cffffff             lea eax, [ebp - 0xa4]
005d242c 50                       push eax
005d242d 8d8d3cffffff             lea ecx, [ebp - 0xc4]
005d2433 51                       push ecx
005d2434 ff1590104000             call dword ptr [0x401090]
005d243a c785d4feffffc46f4500     mov dword ptr [ebp - 0x12c], 0x456fc4
005d2444 c785ccfeffff08000000     mov dword ptr [ebp - 0x134], 8
005d244e 8b33                     mov esi, dword ptr [ebx]
005d2450 8d95dcfeffff             lea edx, [ebp - 0x124]
005d2456 52                       push edx
005d2457 8d853cffffff             lea eax, [ebp - 0xc4]
005d245d 50                       push eax
005d245e 8d8d2cffffff             lea ecx, [ebp - 0xd4]
005d2464 51                       push ecx
005d2465 ff15f0114000             call dword ptr [0x4011f0]
005d246b 50                       push eax
005d246c 8d95ccfeffff             lea edx, [ebp - 0x134]
005d2472 52                       push edx
005d2473 8d851cffffff             lea eax, [ebp - 0xe4]
005d2479 50                       push eax
005d247a ff15f0114000             call dword ptr [0x4011f0]
005d2480 50                       push eax
005d2481 8d4d98                   lea ecx, [ebp - 0x68]
005d2484 51                       push ecx
005d2485 ff15e8114000             call dword ptr [0x4011e8]
005d248b 50                       push eax
005d248c 53                       push ebx
005d248d ff5654                   call dword ptr [esi + 0x54]
005d2490 dbe2                     fnclex 
005d2492 85c0                     test eax, eax
005d2494 7d0f                     jge 0x5d24a5
005d2496 6a54                     push 0x54
005d2498 68f0074500               push 0x4507f0
005d249d 53                       push ebx
005d249e 50                       push eax
005d249f ff15a0104000             call dword ptr [0x4010a0]
005d24a5 8d4d98                   lea ecx, [ebp - 0x68]
005d24a8 ff15ec124000             call dword ptr [0x4012ec]
005d24ae 8d4d94                   lea ecx, [ebp - 0x6c]
005d24b1 ff15e8124000             call dword ptr [0x4012e8]
005d24b7 8d951cffffff             lea edx, [ebp - 0xe4]
005d24bd 52                       push edx
005d24be 8d852cffffff             lea eax, [ebp - 0xd4]
005d24c4 50                       push eax
005d24c5 8d8d3cffffff             lea ecx, [ebp - 0xc4]
005d24cb 51                       push ecx
005d24cc 8d954cffffff             lea edx, [ebp - 0xb4]
005d24d2 52                       push edx
005d24d3 8d855cffffff             lea eax, [ebp - 0xa4]
005d24d9 50                       push eax
005d24da 6a05                     push 5
005d24dc ff1548104000             call dword ptr [0x401048]
005d24e2 83c418                   add esp, 0x18
005d24e5 8b0f                     mov ecx, dword ptr [edi]
005d24e7 57                       push edi
005d24e8 ff9140070000             call dword ptr [ecx + 0x740]
005d24ee bb01000000               mov ebx, 1
005d24f3 33f6                     xor esi, esi
005d24f5 b808000000               mov eax, 8
005d24fa 3bf0                     cmp esi, eax
005d24fc 0f8ff8040000             jg 0x5d29fa
005d2502 8bc6                     mov eax, esi
005d2504 c1e004                   shl eax, 4
005d2507 8b970c010000             mov edx, dword ptr [edi + 0x10c]
005d250d 03d0                     add edx, eax
005d250f 8b8f44010000             mov ecx, dword ptr [edi + 0x144]
005d2515 03c8                     add ecx, eax
005d2517 ff158c124000             call dword ptr [0x40128c]
005d251d 03f3                     add esi, ebx
005d251f ebd4                     jmp 0x5d24f5
005d2521 8b7508                   mov esi, dword ptr [ebp + 8]
005d2524 8b8628010000             mov eax, dword ptr [esi + 0x128]
005d252a 66833800                 cmp word ptr [eax], 0
005d252e 7427                     je 0x5d2557
005d2530 bad86f4500               mov edx, 0x456fd8
005d2535 8d4de0                   lea ecx, [ebp - 0x20]
005d2538 ff152c124000             call dword ptr [0x40122c]
005d253e 8b9644010000             mov edx, dword ptr [esi + 0x144]
005d2544 8b8e0c010000             mov ecx, dword ptr [esi + 0x10c]
005d254a 8b1d8c124000             mov ebx, dword ptr [0x40128c]
005d2550 ffd3                     call ebx
005d2552 e9a3010000               jmp 0x5d26fa
005d2557 6683780200               cmp word ptr [eax + 2], 0
005d255c 742d                     je 0x5d258b
005d255e ba0c704500               mov edx, 0x45700c
005d2563 8d4de0                   lea ecx, [ebp - 0x20]
005d2566 ff152c124000             call dword ptr [0x40122c]
005d256c 8b9644010000             mov edx, dword ptr [esi + 0x144]
005d2572 83c210                   add edx, 0x10
005d2575 8b8e0c010000             mov ecx, dword ptr [esi + 0x10c]
005d257b 83c110                   add ecx, 0x10
005d257e 8b1d8c124000             mov ebx, dword ptr [0x40128c]
005d2584 ffd3                     call ebx
005d2586 e96f010000               jmp 0x5d26fa
005d258b 6683780400               cmp word ptr [eax + 4], 0
005d2590 742d                     je 0x5d25bf
005d2592 badc714500               mov edx, 0x4571dc
005d2597 8d4de0                   lea ecx, [ebp - 0x20]
005d259a ff152c124000             call dword ptr [0x40122c]
005d25a0 8b9644010000             mov edx, dword ptr [esi + 0x144]
005d25a6 83c220                   add edx, 0x20
005d25a9 8b8e0c010000             mov ecx, dword ptr [esi + 0x10c]
005d25af 83c120                   add ecx, 0x20
005d25b2 8b1d8c124000             mov ebx, dword ptr [0x40128c]
005d25b8 ffd3                     call ebx
005d25ba e93b010000               jmp 0x5d26fa
005d25bf 6683780600               cmp word ptr [eax + 6], 0
005d25c4 742d                     je 0x5d25f3
005d25c6 ba38724500               mov edx, 0x457238
005d25cb 8d4de0                   lea ecx, [ebp - 0x20]
005d25ce ff152c124000             call dword ptr [0x40122c]
005d25d4 8b9644010000             mov edx, dword ptr [esi + 0x144]
005d25da 83c230                   add edx, 0x30
005d25dd 8b8e0c010000             mov ecx, dword ptr [esi + 0x10c]
005d25e3 83c130                   add ecx, 0x30
005d25e6 8b1d8c124000             mov ebx, dword ptr [0x40128c]
005d25ec ffd3                     call ebx
005d25ee e907010000               jmp 0x5d26fa
005d25f3 6683780800               cmp word ptr [eax + 8], 0
005d25f8 742d                     je 0x5d2627
005d25fa ba70724500               mov edx, 0x457270
005d25ff 8d4de0                   lea ecx, [ebp - 0x20]
005d2602 ff152c124000             call dword ptr [0x40122c]
005d2608 8b9644010000             mov edx, dword ptr [esi + 0x144]
005d260e 83c240                   add edx, 0x40
005d2611 8b8e0c010000             mov ecx, dword ptr [esi + 0x10c]
005d2617 83c140                   add ecx, 0x40
005d261a 8b1d8c124000             mov ebx, dword ptr [0x40128c]
005d2620 ffd3                     call ebx
005d2622 e9d3000000               jmp 0x5d26fa
005d2627 6683780a00               cmp word ptr [eax + 0xa], 0
005d262c 742d                     je 0x5d265b
005d262e baa8724500               mov edx, 0x4572a8
005d2633 8d4de0                   lea ecx, [ebp - 0x20]
005d2636 ff152c124000             call dword ptr [0x40122c]
005d263c 8b9644010000             mov edx, dword ptr [esi + 0x144]
005d2642 83c250                   add edx, 0x50
005d2645 8b8e0c010000             mov ecx, dword ptr [esi + 0x10c]
005d264b 83c150                   add ecx, 0x50
005d264e 8b1d8c124000             mov ebx, dword ptr [0x40128c]
005d2654 ffd3                     call ebx
005d2656 e99f000000               jmp 0x5d26fa
005d265b 6683780c00               cmp word ptr [eax + 0xc], 0
005d2660 742a                     je 0x5d268c
005d2662 bae0724500               mov edx, 0x4572e0
005d2667 8d4de0                   lea ecx, [ebp - 0x20]
005d266a ff152c124000             call dword ptr [0x40122c]
005d2670 8b9644010000             mov edx, dword ptr [esi + 0x144]
005d2676 83c260                   add edx, 0x60
005d2679 8b8e0c010000             mov ecx, dword ptr [esi + 0x10c]
005d267f 83c160                   add ecx, 0x60
005d2682 8b1d8c124000             mov ebx, dword ptr [0x40128c]
005d2688 ffd3                     call ebx
005d268a eb6e                     jmp 0x5d26fa
005d268c 6683780e00               cmp word ptr [eax + 0xe], 0
005d2691 742a                     je 0x5d26bd
005d2693 ba14734500               mov edx, 0x457314
005d2698 8d4de0                   lea ecx, [ebp - 0x20]
005d269b ff152c124000             call dword ptr [0x40122c]
005d26a1 8b9644010000             mov edx, dword ptr [esi + 0x144]
005d26a7 83c270                   add edx, 0x70
005d26aa 8b8e0c010000             mov ecx, dword ptr [esi + 0x10c]
005d26b0 83c170                   add ecx, 0x70
005d26b3 8b1d8c124000             mov ebx, dword ptr [0x40128c]
005d26b9 ffd3                     call ebx
005d26bb eb3d                     jmp 0x5d26fa
005d26bd 6683781000               cmp word ptr [eax + 0x10], 0
005d26c2 7430                     je 0x5d26f4
005d26c4 ba4c734500               mov edx, 0x45734c
005d26c9 8d4de0                   lea ecx, [ebp - 0x20]
005d26cc ff152c124000             call dword ptr [0x40122c]
005d26d2 8b9644010000             mov edx, dword ptr [esi + 0x144]
005d26d8 81c280000000             add edx, 0x80
005d26de 8b8e0c010000             mov ecx, dword ptr [esi + 0x10c]
005d26e4 81c180000000             add ecx, 0x80
005d26ea 8b1d8c124000             mov ebx, dword ptr [0x40128c]
005d26f0 ffd3                     call ebx
005d26f2 eb06                     jmp 0x5d26fa
005d26f4 8b1d8c124000             mov ebx, dword ptr [0x40128c]
005d26fa 8b55e0                   mov edx, dword ptr [ebp - 0x20]
005d26fd 52                       push edx
005d26fe 6884734500               push 0x457384
005d2703 ff1584104000             call dword ptr [0x401084]
005d2709 8bd0                     mov edx, eax
005d270b 8d4de0                   lea ecx, [ebp - 0x20]
005d270e ff15a8124000             call dword ptr [0x4012a8]
005d2714 b904000280               mov ecx, 0x80020004
005d2719 898d64ffffff             mov dword ptr [ebp - 0x9c], ecx
005d271f b80a000000               mov eax, 0xa
005d2724 89855cffffff             mov dword ptr [ebp - 0xa4], eax
005d272a 898d74ffffff             mov dword ptr [ebp - 0x8c], ecx
005d2730 89856cffffff             mov dword ptr [ebp - 0x94], eax
005d2736 c785f4feffffcc734500     mov dword ptr [ebp - 0x10c], 0x4573cc
005d2740 c785ecfeffff08000000     mov dword ptr [ebp - 0x114], 8
005d274a 8d95ecfeffff             lea edx, [ebp - 0x114]
005d2750 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d2756 ff1578124000             call dword ptr [0x401278]
005d275c 8d45e0                   lea eax, [ebp - 0x20]
005d275f 898504ffffff             mov dword ptr [ebp - 0xfc], eax
005d2765 c785fcfeffff08400000     mov dword ptr [ebp - 0x104], 0x4008
005d276f 8d8d5cffffff             lea ecx, [ebp - 0xa4]
005d2775 51                       push ecx
005d2776 8d956cffffff             lea edx, [ebp - 0x94]
005d277c 52                       push edx
005d277d 8d857cffffff             lea eax, [ebp - 0x84]
005d2783 50                       push eax
005d2784 6a30                     push 0x30
005d2786 8d8dfcfeffff             lea ecx, [ebp - 0x104]
005d278c 51                       push ecx
005d278d ff15dc104000             call dword ptr [0x4010dc]
005d2793 8d955cffffff             lea edx, [ebp - 0xa4]
005d2799 52                       push edx
005d279a 8d856cffffff             lea eax, [ebp - 0x94]
005d27a0 50                       push eax
005d27a1 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d27a7 51                       push ecx
005d27a8 6a03                     push 3
005d27aa ff1548104000             call dword ptr [0x401048]
005d27b0 83c410                   add esp, 0x10
005d27b3 c78504ffffffffffffff     mov dword ptr [ebp - 0xfc], 0xffffffff
005d27bd c785fcfeffff0b000000     mov dword ptr [ebp - 0x104], 0xb
005d27c7 8d95fcfeffff             lea edx, [ebp - 0x104]
005d27cd b908731801               mov ecx, 0x1187308
005d27d2 ff1518104000             call dword ptr [0x401018]
005d27d8 66837e5800               cmp word ptr [esi + 0x58], 0
005d27dd 8b16                     mov edx, dword ptr [esi]
005d27df 56                       push esi
005d27e0 0f84a5000000             je 0x5d288b
005d27e6 ff9208030000             call dword ptr [edx + 0x308]
005d27ec 50                       push eax
005d27ed 8d4590                   lea eax, [ebp - 0x70]
005d27f0 50                       push eax
005d27f1 ff15e4104000             call dword ptr [0x4010e4]
005d27f7 8bf8                     mov edi, eax
005d27f9 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
005d27ff 8b0e                     mov ecx, dword ptr [esi]
005d2801 8d5594                   lea edx, [ebp - 0x6c]
005d2804 52                       push edx
005d2805 56                       push esi
005d2806 ff91e8010000             call dword ptr [ecx + 0x1e8]
005d280c dbe2                     fnclex 
005d280e 85c0                     test eax, eax
005d2810 7d12                     jge 0x5d2824
005d2812 68e8010000               push 0x1e8
005d2817 68e46b4500               push 0x456be4
005d281c 56                       push esi
005d281d 50                       push eax
005d281e ff15a0104000             call dword ptr [0x4010a0]
005d2824 8b3f                     mov edi, dword ptr [edi]
005d2826 8d458c                   lea eax, [ebp - 0x74]
005d2829 50                       push eax
005d282a 6a00                     push 0
005d282c 68c4714500               push 0x4571c4
005d2831 8b4d94                   mov ecx, dword ptr [ebp - 0x6c]
005d2834 51                       push ecx
005d2835 8d957cffffff             lea edx, [ebp - 0x84]
005d283b 52                       push edx
005d283c ff1598124000             call dword ptr [0x401298]
005d2842 83c410                   add esp, 0x10
005d2845 50                       push eax
005d2846 ff15f8114000             call dword ptr [0x4011f8]
005d284c 50                       push eax
005d284d 8bc7                     mov eax, edi
005d284f 8bbdbcfeffff             mov edi, dword ptr [ebp - 0x144]
005d2855 57                       push edi
005d2856 ff5040                   call dword ptr [eax + 0x40]
005d2859 dbe2                     fnclex 
005d285b 85c0                     test eax, eax
005d285d 7d0f                     jge 0x5d286e
005d285f 6a40                     push 0x40
005d2861 6868214500               push 0x452168
005d2866 57                       push edi
005d2867 50                       push eax
005d2868 ff15a0104000             call dword ptr [0x4010a0]
005d286e 8b458c                   mov eax, dword ptr [ebp - 0x74]
005d2871 8bf8                     mov edi, eax
005d2873 8b08                     mov ecx, dword ptr [eax]
005d2875 50                       push eax
005d2876 ff9124010000             call dword ptr [ecx + 0x124]
005d287c dbe2                     fnclex 
005d287e 85c0                     test eax, eax
005d2880 0f8ddc000000             jge 0x5d2962
005d2886 e9c5000000               jmp 0x5d2950
005d288b ff9208030000             call dword ptr [edx + 0x308]
005d2891 50                       push eax
005d2892 8d4590                   lea eax, [ebp - 0x70]
005d2895 50                       push eax
005d2896 ff15e4104000             call dword ptr [0x4010e4]
005d289c 8bf8                     mov edi, eax
005d289e 89bdbcfeffff             mov dword ptr [ebp - 0x144], edi
005d28a4 8b0e                     mov ecx, dword ptr [esi]
005d28a6 8d5594                   lea edx, [ebp - 0x6c]
005d28a9 52                       push edx
005d28aa 56                       push esi
005d28ab ff91e8010000             call dword ptr [ecx + 0x1e8]
005d28b1 dbe2                     fnclex 
005d28b3 85c0                     test eax, eax
005d28b5 7d12                     jge 0x5d28c9
005d28b7 68e8010000               push 0x1e8
005d28bc 68e46b4500               push 0x456be4
005d28c1 56                       push esi
005d28c2 50                       push eax
005d28c3 ff15a0104000             call dword ptr [0x4010a0]
005d28c9 c78504ffffff01000000     mov dword ptr [ebp - 0xfc], 1
005d28d3 c785fcfeffff02000000     mov dword ptr [ebp - 0x104], 2
005d28dd 8b3f                     mov edi, dword ptr [edi]
005d28df 8d458c                   lea eax, [ebp - 0x74]
005d28e2 50                       push eax
005d28e3 6a00                     push 0
005d28e5 68c4714500               push 0x4571c4
005d28ea 8b4d94                   mov ecx, dword ptr [ebp - 0x6c]
005d28ed 51                       push ecx
005d28ee 8d957cffffff             lea edx, [ebp - 0x84]
005d28f4 52                       push edx
005d28f5 ff1598124000             call dword ptr [0x401298]
005d28fb 83c410                   add esp, 0x10
005d28fe 50                       push eax
005d28ff 8d85fcfeffff             lea eax, [ebp - 0x104]
005d2905 50                       push eax
005d2906 8d8d6cffffff             lea ecx, [ebp - 0x94]
005d290c 51                       push ecx
005d290d ff1504104000             call dword ptr [0x401004]
005d2913 50                       push eax
005d2914 ff15f8114000             call dword ptr [0x4011f8]
005d291a 50                       push eax
005d291b 8bd7                     mov edx, edi
005d291d 8bbdbcfeffff             mov edi, dword ptr [ebp - 0x144]
005d2923 57                       push edi
005d2924 ff5240                   call dword ptr [edx + 0x40]
005d2927 dbe2                     fnclex 
005d2929 85c0                     test eax, eax
005d292b 7d0f                     jge 0x5d293c
005d292d 6a40                     push 0x40
005d292f 6868214500               push 0x452168
005d2934 57                       push edi
005d2935 50                       push eax
005d2936 ff15a0104000             call dword ptr [0x4010a0]
005d293c 8b458c                   mov eax, dword ptr [ebp - 0x74]
005d293f 8bf8                     mov edi, eax
005d2941 8b08                     mov ecx, dword ptr [eax]
005d2943 50                       push eax
005d2944 ff9124010000             call dword ptr [ecx + 0x124]
005d294a dbe2                     fnclex 
005d294c 85c0                     test eax, eax
005d294e 7d12                     jge 0x5d2962
005d2950 6824010000               push 0x124
005d2955 6878214500               push 0x452178
005d295a 57                       push edi
005d295b 50                       push eax
005d295c ff15a0104000             call dword ptr [0x4010a0]
005d2962 8d558c                   lea edx, [ebp - 0x74]
005d2965 52                       push edx
005d2966 8d4590                   lea eax, [ebp - 0x70]
005d2969 50                       push eax
005d296a 8d4d94                   lea ecx, [ebp - 0x6c]
005d296d 51                       push ecx
005d296e 6a03                     push 3
005d2970 ff1560104000             call dword ptr [0x401060]
005d2976 83c410                   add esp, 0x10
005d2979 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d297f ff1524104000             call dword ptr [0x401024]
005d2985 33ff                     xor edi, edi
005d2987 66897e58                 mov word ptr [esi + 0x58], di
005d298b c78598feffff08000000     mov dword ptr [ebp - 0x168], 8
005d2995 3bbd98feffff             cmp edi, dword ptr [ebp - 0x168]
005d299b 7f20                     jg 0x5d29bd
005d299d 8bc7                     mov eax, edi
005d299f c1e004                   shl eax, 4
005d29a2 8b9644010000             mov edx, dword ptr [esi + 0x144]
005d29a8 03d0                     add edx, eax
005d29aa 8b8e0c010000             mov ecx, dword ptr [esi + 0x10c]
005d29b0 03c8                     add ecx, eax
005d29b2 ffd3                     call ebx
005d29b4 b801000000               mov eax, 1
005d29b9 03f8                     add edi, eax
005d29bb ebd8                     jmp 0x5d2995
005d29bd c78594feffff01000000     mov dword ptr [ebp - 0x16c], 1
005d29c7 33ff                     xor edi, edi
005d29c9 b807000000               mov eax, 7
005d29ce 3bf8                     cmp edi, eax
005d29d0 7f1f                     jg 0x5d29f1
005d29d2 8bc7                     mov eax, edi
005d29d4 c1e004                   shl eax, 4
005d29d7 8b9698010000             mov edx, dword ptr [esi + 0x198]
005d29dd 03d0                     add edx, eax
005d29df 8b8e60010000             mov ecx, dword ptr [esi + 0x160]
005d29e5 03c8                     add ecx, eax
005d29e7 ffd3                     call ebx
005d29e9 03bd94feffff             add edi, dword ptr [ebp - 0x16c]
005d29ef ebd8                     jmp 0x5d29c9
005d29f1 8b16                     mov edx, dword ptr [esi]
005d29f3 56                       push esi
005d29f4 ff923c070000             call dword ptr [edx + 0x73c]
005d29fa ff15d4104000             call dword ptr [0x4010d4]
005d2a00 9b                       wait 
005d2a01 688d2a5d00               push 0x5d2a8d
005d2a06 eb61                     jmp 0x5d2a69
005d2a08 8d4d98                   lea ecx, [ebp - 0x68]
005d2a0b ff15ec124000             call dword ptr [0x4012ec]
005d2a11 8d458c                   lea eax, [ebp - 0x74]
005d2a14 50                       push eax
005d2a15 8d4d90                   lea ecx, [ebp - 0x70]
005d2a18 51                       push ecx
005d2a19 8d5594                   lea edx, [ebp - 0x6c]
005d2a1c 52                       push edx
005d2a1d 6a03                     push 3
005d2a1f ff1560104000             call dword ptr [0x401060]
005d2a25 8d850cffffff             lea eax, [ebp - 0xf4]
005d2a2b 50                       push eax
005d2a2c 8d8d1cffffff             lea ecx, [ebp - 0xe4]
005d2a32 51                       push ecx
005d2a33 8d952cffffff             lea edx, [ebp - 0xd4]
005d2a39 52                       push edx
005d2a3a 8d853cffffff             lea eax, [ebp - 0xc4]
005d2a40 50                       push eax
005d2a41 8d8d4cffffff             lea ecx, [ebp - 0xb4]
005d2a47 51                       push ecx
005d2a48 8d955cffffff             lea edx, [ebp - 0xa4]
005d2a4e 52                       push edx
005d2a4f 8d856cffffff             lea eax, [ebp - 0x94]
005d2a55 50                       push eax
005d2a56 8d8d7cffffff             lea ecx, [ebp - 0x84]
005d2a5c 51                       push ecx
005d2a5d 6a08                     push 8
005d2a5f ff1548104000             call dword ptr [0x401048]
005d2a65 83c434                   add esp, 0x34
005d2a68 c3                       ret 
005d2a69 8d4de0                   lea ecx, [ebp - 0x20]
005d2a6c ff15ec124000             call dword ptr [0x4012ec]
005d2a72 8d4dcc                   lea ecx, [ebp - 0x34]
005d2a75 8b3524104000             mov esi, dword ptr [0x401024]
005d2a7b ffd6                     call esi
005d2a7d 8d4dbc                   lea ecx, [ebp - 0x44]
005d2a80 ffd6                     call esi
005d2a82 8d4dac                   lea ecx, [ebp - 0x54]
005d2a85 ffd6                     call esi
005d2a87 8d4d9c                   lea ecx, [ebp - 0x64]
005d2a8a ffd6                     call esi
005d2a8c c3                       ret 
005d2a8d 33c0                     xor eax, eax
005d2a8f 8b4de4                   mov ecx, dword ptr [ebp - 0x1c]
005d2a92 64890d00000000           mov dword ptr fs:[0], ecx
005d2a99 5f                       pop edi
005d2a9a 5e                       pop esi
005d2a9b 5b                       pop ebx
005d2a9c 8be5                     mov esp, ebp
005d2a9e 5d                       pop ebp
005d2a9f c20400                   ret 4
005d2aa2 90                       nop 
005d2aa3 90                       nop 
005d2aa4 90                       nop 
005d2aa5 90                       nop 
005d2aa6 90                       nop 
005d2aa7 90                       nop 
005d2aa8 90                       nop 
005d2aa9 90                       nop 
005d2aaa 90                       nop 
005d2aab 90                       nop 
005d2aac 90                       nop 
005d2aad 90                       nop 
005d2aae 90                       nop 
005d2aaf 90                       nop 
005d2ab0 55                       push ebp
005d2ab1 8bec                     mov ebp, esp
005d2ab3 83ec0c                   sub esp, 0xc
005d2ab6 6886714100               push 0x417186
005d2abb 64a100000000             mov eax, dword ptr fs:[0]
005d2ac1 50                       push eax
005d2ac2 64892500000000           mov dword ptr fs:[0], esp
005d2ac9 81ecbc000000             sub esp, 0xbc
005d2acf 53                       push ebx
005d2ad0 56                       push esi
005d2ad1 57                       push edi
005d2ad2 8965f4                   mov dword ptr [ebp - 0xc], esp
005d2ad5 c745f850284000           mov dword ptr [ebp - 8], 0x402850
005d2adc 8b7508                   mov esi, dword ptr [ebp + 8]
005d2adf 8bc6                     mov eax, esi
005d2ae1 83e001                   and eax, 1
005d2ae4 8945fc                   mov dword ptr [ebp - 4], eax
005d2ae7 83e6fe                   and esi, 0xfffffffe
005d2aea 56                       push esi
005d2aeb 897508                   mov dword ptr [ebp + 8], esi
005d2aee 8b0e                     mov ecx, dword ptr [esi]
005d2af0 ff5104                   call dword ptr [ecx + 4]
005d2af3 33c0                     xor eax, eax
005d2af5 6639465a                 cmp word ptr [esi + 0x5a], ax
005d2af9 8945e8                   mov dword ptr [ebp - 0x18], eax
005d2afc 8945e4                   mov dword ptr [ebp - 0x1c], eax
005d2aff 8945d4                   mov dword ptr [ebp - 0x2c], eax
005d2b02 8945c4                   mov dword ptr [ebp - 0x3c], eax
005d2b05 8945b4                   mov dword ptr [ebp - 0x4c], eax
005d2b08 8945a4                   mov dword ptr [ebp - 0x5c], eax
005d2b0b 894594                   mov dword ptr [ebp - 0x6c], eax
005d2b0e 894584                   mov dword ptr [ebp - 0x7c], eax
005d2b11 898574ffffff             mov dword ptr [ebp - 0x8c], eax
005d2b17 898564ffffff             mov dword ptr [ebp - 0x9c], eax
005d2b1d 898560ffffff             mov dword ptr [ebp - 0xa0], eax
005d2b23 89855cffffff             mov dword ptr [ebp - 0xa4], eax
005d2b29 0f8564250000             jne 0x5d5093
005d2b2f 8b550c                   mov edx, dword ptr [ebp + 0xc]
005d2b32 83c9ff                   or ecx, 0xffffffff
005d2b35 66894e44                 mov word ptr [esi + 0x44], cx
005d2b39 668b02                   mov ax, word ptr [edx]
005d2b3c 898538ffffff             mov dword ptr [ebp - 0xc8], eax
005d2b42 0fbfc0                   movsx eax, ax
005d2b45 83f808                   cmp eax, 8
005d2b48 0f8745250000             ja 0x5d5093
005d2b4e ff2485f4505d00           jmp dword ptr [eax*4 + 0x5d50f4]
005d2b55 ba44224500               mov edx, 0x452244
005d2b5a 8d8e80000000             lea ecx, [esi + 0x80]
005d2b60 ff152c124000             call dword ptr [0x40122c]
005d2b66 8b06                     mov eax, dword ptr [esi]
005d2b68 56                       push esi
005d2b69 ff9024030000             call dword ptr [eax + 0x324]
005d2b6f 8d4de8                   lea ecx, [ebp - 0x18]
005d2b72 50                       push eax
005d2b73 51                       push ecx
005d2b74 ff15e4104000             call dword ptr [0x4010e4]
005d2b7a 8b8d38ffffff             mov ecx, dword ptr [ebp - 0xc8]
005d2b80 8bf8                     mov edi, eax
005d2b82 8d45e4                   lea eax, [ebp - 0x1c]
005d2b85 8b17                     mov edx, dword ptr [edi]
005d2b87 50                       push eax
005d2b88 51                       push ecx
005d2b89 57                       push edi
005d2b8a ff5240                   call dword ptr [edx + 0x40]
005d2b8d 85c0                     test eax, eax
005d2b8f dbe2                     fnclex 
005d2b91 7d13                     jge 0x5d2ba6
005d2b93 8b1da0104000             mov ebx, dword ptr [0x4010a0]
005d2b99 6a40                     push 0x40
005d2b9b 6868214500               push 0x452168
005d2ba0 57                       push edi
005d2ba1 50                       push eax
005d2ba2 ffd3                     call ebx
005d2ba4 eb06                     jmp 0x5d2bac
005d2ba6 8b1da0104000             mov ebx, dword ptr [0x4010a0]
005d2bac 8b45e4                   mov eax, dword ptr [ebp - 0x1c]
005d2baf 8d8d5cffffff             lea ecx, [ebp - 0xa4]
005d2bb5 51                       push ecx
005d2bb6 50                       push eax
005d2bb7 8b10                     mov edx, dword ptr [eax]
005d2bb9 8bf8                     mov edi, eax
005d2bbb ff5268                   call dword ptr [edx + 0x68]
005d2bbe 85c0                     test eax, eax
005d2bc0 dbe2                     fnclex 
005d2bc2 7d0b                     jge 0x5d2bcf
005d2bc4 6a68                     push 0x68
005d2bc6 68f0074500               push 0x4507f0
005d2bcb 57                       push edi
005d2bcc 50                       push eax
005d2bcd ffd3                     call ebx
005d2bcf 8b855cffffff             mov eax, dword ptr [ebp - 0xa4]
005d2bd5 33d2                     xor edx, edx
005d2bd7 3dff00ff00               cmp eax, 0xff00ff
005d2bdc 8d45e4                   lea eax, [ebp - 0x1c]
005d2bdf 0f94c2                   sete dl
005d2be2 8d4de8                   lea ecx, [ebp - 0x18]
005d2be5 50                       push eax
005d2be6 f7da                     neg edx
005d2be8 51                       push ecx
005d2be9 6a02                     push 2
005d2beb 8bfa                     mov edi, edx
005d2bed ff1560104000             call dword ptr [0x401060]
005d2bf3 83c40c                   add esp, 0xc
005d2bf6 6685ff                   test di, di
005d2bf9 746c                     je 0x5d2c67
005d2bfb 8b16                     mov edx, dword ptr [esi]
005d2bfd 56                       push esi
005d2bfe ff9224030000             call dword ptr [edx + 0x324]
005d2c04 50                       push eax
005d2c05 8d45e8                   lea eax, [ebp - 0x18]
005d2c08 50                       push eax
005d2c09 ff15e4104000             call dword ptr [0x4010e4]
005d2c0f 8bf8                     mov edi, eax
005d2c11 8b8538ffffff             mov eax, dword ptr [ebp - 0xc8]
005d2c17 8d55e4                   lea edx, [ebp - 0x1c]
005d2c1a 8b0f                     mov ecx, dword ptr [edi]
005d2c1c 52                       push edx
005d2c1d 50                       push eax
005d2c1e 57                       push edi
005d2c1f ff5140                   call dword ptr [ecx + 0x40]
005d2c22 85c0                     test eax, eax
005d2c24 dbe2                     fnclex 
005d2c26 7d0b                     jge 0x5d2c33
005d2c28 6a40                     push 0x40
005d2c2a 6868214500               push 0x452168
005d2c2f 57                       push edi
005d2c30 50                       push eax
005d2c31 ffd3                     call ebx
005d2c33 8b45e4                   mov eax, dword ptr [ebp - 0x1c]
005d2c36 68ff000000               push 0xff
005d2c3b 50                       push eax
005d2c3c 8bf8                     mov edi, eax
005d2c3e 8b08                     mov ecx, dword ptr [eax]
005d2c40 ff516c                   call dword ptr [ecx + 0x6c]
005d2c43 85c0                     test eax, eax
005d2c45 dbe2                     fnclex 
005d2c47 7d0b                     jge 0x5d2c54
005d2c49 6a6c                     push 0x6c
005d2c4b 68f0074500               push 0x4507f0
005d2c50 57                       push edi
005d2c51 50                       push eax
005d2c52 ffd3                     call ebx
005d2c54 8d55e4                   lea edx, [ebp - 0x1c]
005d2c57 8d45e8                   lea eax, [ebp - 0x18]
005d2c5a 52                       push edx
005d2c5b 50                       push eax
005d2c5c 6a02                     push 2
005d2c5e ff1560104000             call dword ptr [0x401060]
005d2c64 83c40c                   add esp, 0xc
005d2c67 0fbf8538ffffff           movsx eax, word ptr [ebp - 0xc8]
005d2c6e 8b8e0c010000             mov ecx, dword ptr [esi + 0x10c]
005d2c74 898534ffffff             mov dword ptr [ebp - 0xcc], eax
005d2c7a c1e004                   shl eax, 4
005d2c7d 898530ffffff             mov dword ptr [ebp - 0xd0], eax
005d2c83 03c1                     add eax, ecx
005d2c85 8d4d84                   lea ecx, [ebp - 0x7c]
005d2c88 50                       push eax
005d2c89 51                       push ecx
005d2c8a c7458c9a999999           mov dword ptr [ebp - 0x74], 0x9999999a
005d2c91 c745909999b93f           mov dword ptr [ebp - 0x70], 0x3fb99999
005d2c98 c7458405800000           mov dword ptr [ebp - 0x7c], 0x8005
005d2c9f ff150c114000             call dword ptr [0x40110c]
005d2ca5 6685c0                   test ax, ax
005d2ca8 7450                     je 0x5d2cfa
005d2caa 8b16                     mov edx, dword ptr [esi]
005d2cac 56                       push esi
005d2cad ff9208030000             call dword ptr [edx + 0x308]
005d2cb3 50                       push eax
005d2cb4 8d45e8                   lea eax, [ebp - 0x18]
005d2cb7 50                       push eax
005d2cb8 ff15e4104000             call dword ptr [0x4010e4]
005d2cbe 8bf8                     mov edi, eax
005d2cc0 8b8538ffffff             mov eax, dword ptr [ebp - 0xc8]
005d2cc6 8d55e4                   lea edx, [ebp - 0x1c]
005d2cc9 8b0f                     mov ecx, dword ptr [edi]
005d2ccb 52                       push edx
005d2ccc 50                       push eax
005d2ccd 57                       push edi
005d2cce ff5140                   call dword ptr [ecx + 0x40]
005d2cd1 85c0                     test eax, eax
005d2cd3 dbe2                     fnclex 
005d2cd5 7d0b                     jge 0x5d2ce2
005d2cd7 6a40                     push 0x40
005d2cd9 6868214500               push 0x452168
005d2cde 57                       push edi
005d2cdf 50                       push eax
005d2ce0 ffd3                     call ebx
005d2ce2 8b45e4                   mov eax, dword ptr [ebp - 0x1c]
005d2ce5 6a00                     push 0
005d2ce7 50                       push eax
005d2ce8 8bf8                     mov edi, eax
005d2cea 8b08                     mov ecx, dword ptr [eax]
005d2cec ff919c000000             call dword ptr [ecx + 0x9c]
005d2cf2 85c0                     test eax, eax
005d2cf4 dbe2                     fnclex 
005d2cf6 7d5e                     jge 0x5d2d56
005d2cf8 eb4e                     jmp 0x5d2d48
005d2cfa 8b0e                     mov ecx, dword ptr [esi]
005d2cfc 56                       push esi
005d2cfd ff9108030000             call dword ptr [ecx + 0x308]
005d2d03 8d55e8                   lea edx, [ebp - 0x18]
005d2d06 50                       push eax
005d2d07 52                       push edx
005d2d08 ff15e4104000             call dword ptr [0x4010e4]
005d2d0e 8b9538ffffff             mov edx, dword ptr [ebp - 0xc8]
005d2d14 8bf8                     mov edi, eax
005d2d16 8d4de4                   lea ecx, [ebp - 0x1c]
005d2d19 8b07                     mov eax, dword ptr [edi]
005d2d1b 51                       push ecx
005d2d1c 52                       push edx
005d2d1d 57                       push edi
005d2d1e ff5040                   call dword ptr [eax + 0x40]
005d2d21 85c0                     test eax, eax
005d2d23 dbe2                     fnclex 
005d2d25 7d0b                     jge 0x5d2d32
005d2d27 6a40                     push 0x40
005d2d29 6868214500               push 0x452168
005d2d2e 57                       push edi
005d2d2f 50                       push eax
005d2d30 ffd3                     call ebx
005d2d32 8b45e4                   mov eax, dword ptr [ebp - 0x1c]
005d2d35 6aff                     push -1
005d2d37 50                       push eax
005d2d38 8bf8                     mov edi, eax
005d2d3a 8b08                     mov ecx, dword ptr [eax]
005d2d3c ff919c000000             call dword ptr [ecx + 0x9c]
005d2d42 85c0                     test eax, eax
005d2d44 dbe2                     fnclex 
005d2d46 7d0e                     jge 0x5d2d56
005d2d48 689c000000               push 0x9c
005d2d4d 6878214500               push 0x452178
005d2d52 57                       push edi
005d2d53 50                       push eax
005d2d54 ffd3                     call ebx
005d2d56 8d55e4                   lea edx, [ebp - 0x1c]
005d2d59 8d45e8                   lea eax, [ebp - 0x18]
005d2d5c 52                       push edx
005d2d5d 50                       push eax
005d2d5e 6a02                     push 2
005d2d60 ff1560104000             call dword ptr [0x401060]
005d2d66 8b8530ffffff             mov eax, dword ptr [ebp - 0xd0]
005d2d6c 8b8e0c010000             mov ecx, dword ptr [esi + 0x10c]
005d2d72 83c40c                   add esp, 0xc
005d2d75 03c1                     add eax, ecx
005d2d77 8d4d84                   lea ecx, [ebp - 0x7c]
005d2d7a c7458c713d0ad7           mov dword ptr [ebp - 0x74], 0xd70a3d71
005d2d81 50                       push eax
005d2d82 51                       push ecx
005d2d83 c74590ff69f840           mov dword ptr [ebp - 0x70], 0x40f869ff
005d2d8a c7458405800000           mov dword ptr [ebp - 0x7c], 0x8005
005d2d91 ff1500104000             call dword ptr [0x401000]
005d2d97 6685c0                   test ax, ax
005d2d9a 7453                     je 0x5d2def
005d2d9c 8b16                     mov edx, dword ptr [esi]
005d2d9e 56                       push esi
005d2d9f ff9208030000             call dword ptr [edx + 0x308]
005d2da5 50                       push eax
005d2da6 8d45e8                   lea eax, [ebp - 0x18]
005d2da9 50                       push eax
005d2daa ff15e4104000             call dword ptr [0x4010e4]
005d2db0 8bf8                     mov edi, eax
005d2db2 8b8538ffffff             mov eax, dword ptr [ebp - 0xc8]
005d2db8 8d55e4                   lea edx, [ebp - 0x1c]
005d2dbb 8b0f                     mov ecx, dword ptr [edi]
005d2dbd 52                       push edx
005d2dbe 50                       push eax
005d2dbf 57                       push edi
005d2dc0 ff5140                   call dword ptr [ecx + 0x40]
005d2dc3 85c0                     test eax, eax
005d2dc5 dbe2                     fnclex 
005d2dc7 7d0b                     jge 0x5d2dd4
005d2dc9 6a40                     push 0x40
005d2dcb 6868214500               push 0x452168
005d2dd0 57                       push edi
005d2dd1 50                       push eax
005d2dd2 ffd3                     call ebx
005d2dd4 8b45e4                   mov eax, dword ptr [ebp - 0x1c]
005d2dd7 680f270000               push 0x270f
005d2ddc 50                       push eax
005d2ddd 8bf8                     mov edi, eax
005d2ddf 8b08                     mov ecx, dword ptr [eax]
005d2de1 ff91a4000000             call dword ptr [ecx + 0xa4]
005d2de7 85c0                     test eax, eax
005d2de9 dbe2                     fnclex 
005d2deb 7d61                     jge 0x5d2e4e
005d2ded eb51                     jmp 0x5d2e40
005d2def 8b0e                     mov ecx, dword ptr [esi]
005d2df1 56                       push esi
005d2df2 ff9108030000             call dword ptr [ecx + 0x308]
005d2df8 8d55e8                   lea edx, [ebp - 0x18]
005d2dfb 50                       push eax
005d2dfc 52                       push edx
005d2dfd ff15e4104000             call dword ptr [0x4010e4]
005d2e03 8b9538ffffff             mov edx, dword ptr [ebp - 0xc8]
005d2e09 8bf8                     mov edi, eax
005d2e0b 8d4de4                   lea ecx, [ebp - 0x1c]
005d2e0e 8b07                     mov eax, dword ptr [edi]
005d2e10 51                       push ecx
005d2e11 52                       push edx
005d2e12 57                       push edi
005d2e13 ff5040                   call dword ptr [eax + 0x40]
005d2e16 85c0                     test eax, eax
005d2e18 dbe2                     fnclex 
005d2e1a 7d0b                     jge 0x5d2e27
005d2e1c 6a40                     push 0x40
005d2e1e 6868214500               push 0x452168
005d2e23 57                       push edi
005d2e24 50                       push eax
005d2e25 ffd3                     call ebx
005d2e27 8b45e4                   mov eax, dword ptr [ebp - 0x1c]
005d2e2a 6811270000               push 0x2711
005d2e2f 50                       push eax
005d2e30 8bf8                     mov edi, eax
005d2e32 8b08                     mov ecx, dword ptr [eax]
005d2e34 ff91a4000000             call dword ptr [ecx + 0xa4]
005d2e3a 85c0                     test eax, eax
005d2e3c dbe2                     fnclex 
005d2e3e 7d0e                     jge 0x5d2e4e
005d2e40 68a4000000               push 0xa4
005d2e45 6878214500               push 0x452178
005d2e4a 57                       push edi
005d2e4b 50                       push eax
005d2e4c ffd3                     call ebx
005d2e4e 8d55e4                   lea edx, [ebp - 0x1c]
005d2e51 8d45e8                   lea eax, [ebp - 0x18]
005d2e54 52                       push edx
005d2e55 50                       push eax
005d2e56 6a02                     push 2
005d2e58 ff1560104000             call dword ptr [0x401060]
005d2e5e 8b8d38ffffff             mov ecx, dword ptr [ebp - 0xc8]
005d2e64 8b16                     mov edx, dword ptr [esi]
005d2e66 83c40c                   add esp, 0xc
005d2e69 8d8560ffffff             lea eax, [ebp - 0xa0]
005d2e6f 898d60ffffff             mov dword ptr [ebp - 0xa0], ecx
005d2e75 50                       push eax
005d2e76 56                       push esi
005d2e77 ff9220070000             call dword ptr [edx + 0x720]
005d2e7d 85c0                     test eax, eax
005d2e7f 7d0e                     jge 0x5d2e8f
005d2e81 6820070000               push 0x720
005d2e86 68146c4500               push 0x456c14
005d2e8b 56                       push esi
005d2e8c 50                       push eax
005d2e8d ffd3                     call ebx
005d2e8f 8b0e                     mov ecx, dword ptr [esi]
005d2e91 56                       push esi
005d2e92 ff9108030000             call dword ptr [ecx + 0x308]
005d2e98 8d55e8                   lea edx, [ebp - 0x18]
005d2e9b 50                       push eax
005d2e9c 52                       push edx
005d2e9d ff15e4104000             call dword ptr [0x4010e4]
005d2ea3 8b9538ffffff             mov edx, dword ptr [ebp - 0xc8]
005d2ea9 8bf8                     mov edi, eax
005d2eab 8d4de4                   lea ecx, [ebp - 0x1c]
005d2eae 8b07                     mov eax, dword ptr [edi]
005d2eb0 51                       push ecx
005d2eb1 52                       push edx
005d2eb2 57                       push edi
005d2eb3 ff5040                   call dword ptr [eax + 0x40]
005d2eb6 85c0                     test eax, eax
005d2eb8 dbe2                     fnclex 
005d2eba 7d0b                     jge 0x5d2ec7
005d2ebc 6a40                     push 0x40
005d2ebe 6868214500               push 0x452168
005d2ec3 57                       push edi
005d2ec4 50                       push eax
005d2ec5 ffd3                     call ebx
005d2ec7 8b45e4                   mov eax, dword ptr [ebp - 0x1c]
005d2eca 8d9560ffffff             lea edx, [ebp - 0xa0]
005d2ed0 52                       push edx
005d2ed1 50                       push eax
005d2ed2 8b08                     mov ecx, dword ptr [eax]
005d2ed4 8bf8                     mov edi, eax
005d2ed6 ff91b8000000             call dword ptr [ecx + 0xb8]
005d2edc 85c0                     test eax, eax
005d2ede dbe2                     fnclex 
005d2ee0 7d0e                     jge 0x5d2ef0
005d2ee2 68b8000000               push 0xb8
005d2ee7 6878214500               push 0x452178
005d2eec 57                       push edi
005d2eed 50                       push eax
005d2eee ffd3                     call ebx
005d2ef0 33c0                     xor eax, eax
005d2ef2 8d4de4                   lea ecx, [ebp - 0x1c]
005d2ef5 66398560ffffff           cmp word ptr [ebp - 0xa0], ax
005d2efc 8d55e8                   lea edx, [ebp - 0x18]
005d2eff 51                       push ecx
005d2f00 52                       push edx
005d2f01 0f9cc0                   setl al
005d2f04 f7d8                     neg eax
005d2f06 6a02                     push 2
005d2f08 8bf8                     mov edi, eax
005d2f0a ff1560104000             call dword ptr [0x401060]
005d2f10 83c40c                   add esp, 0xc
005d2f13 6685ff                   test di, di
005d2f16 0f849f000000             je 0x5d2fbb
005d2f1c 8dbef8010000             lea edi, [esi + 0x1f8]
005d2f22 8d4584                   lea eax, [ebp - 0x7c]
005d2f25 57                       push edi
005d2f26 8d4dd4                   lea ecx, [ebp - 0x2c]
005d2f29 50                       push eax
005d2f2a 51                       push ecx
005d2f2b c7458ce8030000           mov dword ptr [ebp - 0x74], 0x3e8
005d2f32 c7458402000000           mov dword ptr [ebp - 0x7c], 2
005d2f39 ff1504104000             call dword ptr [0x401004]
005d2f3f 8bd0                     mov edx, eax
005d2f41 8bcf                     mov ecx, edi
005d2f43 ff1518104000             call dword ptr [0x401018]
005d2f49 8b16                     mov edx, dword ptr [esi]
005d2f4b 56                       push esi
005d2f4c ff9208030000             call dword ptr [edx + 0x308]
005d2f52 50                       push eax
005d2f53 8d45e8                   lea eax, [ebp - 0x18]
005d2f56 50                       push eax
005d2f57 ff15e4104000             call dword ptr [0x4010e4]
005d2f5d 8bf8                     mov edi, eax
005d2f5f 8b8538ffffff             mov eax, dword ptr [ebp - 0xc8]
005d2f65 8d55e4                   lea edx, [ebp - 0x1c]
005d2f68 8b0f                     mov ecx, dword ptr [edi]
005d2f6a 52                       push edx
005d2f6b 50                       push eax
005d2f6c 57                       push edi
005d2f6d ff5140                   call dword ptr [ecx + 0x40]
005d2f70 85c0                     test eax, eax
005d2f72 dbe2                     fnclex 
005d2f74 7d0b                     jge 0x5d2f81
005d2f76 6a40                     push 0x40
005d2f78 6868214500               push 0x452168
005d2f7d 57                       push edi
005d2f7e 50                       push eax
005d2f7f ffd3                     call ebx
005d2f81 8b45e4                   mov eax, dword ptr [ebp - 0x1c]
005d2f84 680f270000               push 0x270f
005d2f89 50                       push eax
005d2f8a 8bf8                     mov edi, eax
005d2f8c 8b08                     mov ecx, dword ptr [eax]
005d2f8e ff91bc000000             call dword ptr [ecx + 0xbc]
005d2f94 85c0                     test eax, eax
005d2f96 dbe2                     fnclex 
005d2f98 7d0e                     jge 0x5d2fa8
005d2f9a 68bc000000               push 0xbc
005d2f9f 6878214500               push 0x452178
005d2fa4 57                       push edi
005d2fa5 50                       push eax
005d2fa6 ffd3                     call ebx
005d2fa8 8d55e4                   lea edx, [ebp - 0x1c]
005d2fab 8d45e8                   lea eax, [ebp - 0x18]
005d2fae 52                       push edx
005d2faf 50                       push eax
005d2fb0 6a02                     push 2
005d2fb2 ff1560104000             call dword ptr [0x401060]
005d2fb8 83c40c                   add esp, 0xc
005d2fbb 8b0e                     mov ecx, dword ptr [esi]
005d2fbd 56                       push esi
005d2fbe ff9108030000             call dword ptr [ecx + 0x308]
005d2fc4 8d55e8                   lea edx, [ebp - 0x18]
005d2fc7 50                       push eax
005d2fc8 52                       push edx
005d2fc9 ff15e4104000             call dword ptr [0x4010e4]
005d2fcf 8b9538ffffff             mov edx, dword ptr [ebp - 0xc8]
005d2fd5 8bf8                     mov edi, eax
005d2fd7 8d4de4                   lea ecx, [ebp - 0x1c]
005d2fda 8b07                     mov eax, dword ptr [edi]
005d2fdc 51                       push ecx
005d2fdd 52                       push edx
005d2fde 57                       push edi
005d2fdf ff5040                   call dword ptr [eax + 0x40]
005d2fe2 85c0                     test eax, eax
005d2fe4 dbe2                     fnclex 
005d2fe6 7d0b                     jge 0x5d2ff3
005d2fe8 6a40                     push 0x40
005d2fea 6868214500               push 0x452168
005d2fef 57                       push edi
005d2ff0 50                       push eax
005d2ff1 ffd3                     call ebx
005d2ff3 8b45e4                   mov eax, dword ptr [ebp - 0x1c]
005d2ff6 8d9560ffffff             lea edx, [ebp - 0xa0]
005d2ffc 52                       push edx
005d2ffd 50                       push eax
005d2ffe 8b08                     mov ecx, dword ptr [eax]
