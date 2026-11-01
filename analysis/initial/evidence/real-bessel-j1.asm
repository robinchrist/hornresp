010b0fa0  55                       push     ebp
010b0fa1  8bec                     mov      ebp, esp
010b0fa3  83ec0c                   sub      esp, 0xc
010b0fa6  6886714100               push     0x417186
010b0fab  64a100000000             mov      eax, dword ptr fs:[0]
010b0fb1  50                       push     eax
010b0fb2  64892500000000           mov      dword ptr fs:[0], esp
010b0fb9  81ec98010000             sub      esp, 0x198
010b0fbf  53                       push     ebx
010b0fc0  56                       push     esi
010b0fc1  57                       push     edi
010b0fc2  8965f4                   mov      dword ptr [ebp - 0xc], esp
010b0fc5  c745f8585b4100           mov      dword ptr [ebp - 8], 0x415b58
010b0fcc  8b5d0c                   mov      ebx, dword ptr [ebp + 0xc]
010b0fcf  8b3520104000             mov      esi, dword ptr [0x401020]
010b0fd5  33c0                     xor      eax, eax
010b0fd7  8bd3                     mov      edx, ebx
010b0fd9  8d8dbcfeffff             lea      ecx, [ebp - 0x144]
010b0fdf  8945dc                   mov      dword ptr [ebp - 0x24], eax
010b0fe2  8945cc                   mov      dword ptr [ebp - 0x34], eax
010b0fe5  8945bc                   mov      dword ptr [ebp - 0x44], eax
010b0fe8  8945ac                   mov      dword ptr [ebp - 0x54], eax
010b0feb  89459c                   mov      dword ptr [ebp - 0x64], eax
010b0fee  89458c                   mov      dword ptr [ebp - 0x74], eax
010b0ff1  89857cffffff             mov      dword ptr [ebp - 0x84], eax
010b0ff7  89856cffffff             mov      dword ptr [ebp - 0x94], eax
010b0ffd  89855cffffff             mov      dword ptr [ebp - 0xa4], eax
010b1003  89854cffffff             mov      dword ptr [ebp - 0xb4], eax
010b1009  89853cffffff             mov      dword ptr [ebp - 0xc4], eax
010b100f  89852cffffff             mov      dword ptr [ebp - 0xd4], eax
010b1015  89851cffffff             mov      dword ptr [ebp - 0xe4], eax
010b101b  89850cffffff             mov      dword ptr [ebp - 0xf4], eax
010b1021  8985fcfeffff             mov      dword ptr [ebp - 0x104], eax
010b1027  8985ecfeffff             mov      dword ptr [ebp - 0x114], eax
010b102d  8985dcfeffff             mov      dword ptr [ebp - 0x124], eax
010b1033  8985ccfeffff             mov      dword ptr [ebp - 0x134], eax
010b1039  8985bcfeffff             mov      dword ptr [ebp - 0x144], eax
010b103f  89859cfeffff             mov      dword ptr [ebp - 0x164], eax
010b1045  89858cfeffff             mov      dword ptr [ebp - 0x174], eax
010b104b  89857cfeffff             mov      dword ptr [ebp - 0x184], eax
010b1051  89856cfeffff             mov      dword ptr [ebp - 0x194], eax
010b1057  89855cfeffff             mov      dword ptr [ebp - 0x1a4], eax
010b105d  c785b4feffff08000000     mov      dword ptr [ebp - 0x14c], 8
010b1067  c785acfeffff02800000     mov      dword ptr [ebp - 0x154], 0x8002
010b1071  ffd6                     call     esi
010b1073  8b3d3c114000             mov      edi, dword ptr [0x40113c]
010b1079  50                       push     eax
010b107a  8d856cffffff             lea      eax, [ebp - 0x94]
010b1080  50                       push     eax
010b1081  ffd7                     call     edi
010b1083  8d8dacfeffff             lea      ecx, [ebp - 0x154]
010b1089  50                       push     eax
010b108a  51                       push     ecx
010b108b  ff150c114000             call     dword ptr [0x40110c]
010b1091  6685c0                   test     ax, ax
010b1094  8bd3                     mov      edx, ebx
010b1096  8d8dbcfeffff             lea      ecx, [ebp - 0x144]
010b109c  0f8432030000             je       0x10b13d4
010b10a2  ffd6                     call     esi
010b10a4  50                       push     eax
010b10a5  8bd3                     mov      edx, ebx
010b10a7  8d8dacfeffff             lea      ecx, [ebp - 0x154]
010b10ad  ffd6                     call     esi
010b10af  8b35a0114000             mov      esi, dword ptr [0x4011a0]
010b10b5  8d956cffffff             lea      edx, [ebp - 0x94]
010b10bb  50                       push     eax
010b10bc  52                       push     edx
010b10bd  ffd6                     call     esi
010b10bf  8bd0                     mov      edx, eax
010b10c1  8d4d9c                   lea      ecx, [ebp - 0x64]
010b10c4  ff1518104000             call     dword ptr [0x401018]
010b10ca  bf05000000               mov      edi, 5
010b10cf  8bd3                     mov      edx, ebx
010b10d1  8d8d5cfeffff             lea      ecx, [ebp - 0x1a4]
010b10d7  c78574feffff0000d8dd     mov      dword ptr [ebp - 0x18c], 0xddd80000
010b10e1  c78578feffff25d93042     mov      dword ptr [ebp - 0x188], 0x4230d925
010b10eb  89bd6cfeffff             mov      dword ptr [ebp - 0x194], edi
010b10f1  c78584feffff000030b2     mov      dword ptr [ebp - 0x17c], 0xb2300000
010b10fb  c78588feffff5069fdc1     mov      dword ptr [ebp - 0x178], 0xc1fd6950
010b1105  89bd7cfeffff             mov      dword ptr [ebp - 0x184], edi
010b110b  c78594feffff3333336a     mov      dword ptr [ebp - 0x16c], 0x6a333333
010b1115  c78598feffff5de5ac41     mov      dword ptr [ebp - 0x168], 0x41ace55d
010b111f  89bd8cfeffff             mov      dword ptr [ebp - 0x174], edi
010b1125  c785a4feffffe92631b8     mov      dword ptr [ebp - 0x15c], 0xb83126e9
010b112f  c785a8feffffe1ad46c1     mov      dword ptr [ebp - 0x158], 0xc146ade1
010b1139  89bd9cfeffff             mov      dword ptr [ebp - 0x164], edi
010b113f  c785b4feffff8638d6c5     mov      dword ptr [ebp - 0x14c], 0xc5d63886
010b1149  c785b8feffff3dacce40     mov      dword ptr [ebp - 0x148], 0x40ceac3d
010b1153  89bdacfeffff             mov      dword ptr [ebp - 0x154], edi
010b1159  c785c4feffffa01607c0     mov      dword ptr [ebp - 0x13c], 0xc00716a0
010b1163  c785c8feffff0d293e40     mov      dword ptr [ebp - 0x138], 0x403e290d
010b116d  89bdbcfeffff             mov      dword ptr [ebp - 0x144], edi
010b1173  ff1520104000             call     dword ptr [0x401020]
010b1179  50                       push     eax
010b117a  8d856cfeffff             lea      eax, [ebp - 0x194]
010b1180  8d4d9c                   lea      ecx, [ebp - 0x64]
010b1183  50                       push     eax
010b1184  8d957cfeffff             lea      edx, [ebp - 0x184]
010b118a  51                       push     ecx
010b118b  8d459c                   lea      eax, [ebp - 0x64]
010b118e  52                       push     edx
010b118f  8d8d8cfeffff             lea      ecx, [ebp - 0x174]
010b1195  50                       push     eax
010b1196  8d559c                   lea      edx, [ebp - 0x64]
010b1199  51                       push     ecx
010b119a  8d859cfeffff             lea      eax, [ebp - 0x164]
010b11a0  52                       push     edx
010b11a1  8d4d9c                   lea      ecx, [ebp - 0x64]
010b11a4  50                       push     eax
010b11a5  8d95acfeffff             lea      edx, [ebp - 0x154]
010b11ab  51                       push     ecx
010b11ac  8d459c                   lea      eax, [ebp - 0x64]
010b11af  52                       push     edx
010b11b0  8d8dbcfeffff             lea      ecx, [ebp - 0x144]
010b11b6  50                       push     eax
010b11b7  8d956cffffff             lea      edx, [ebp - 0x94]
010b11bd  51                       push     ecx
010b11be  52                       push     edx
010b11bf  ffd6                     call     esi
010b11c1  50                       push     eax
010b11c2  8d855cffffff             lea      eax, [ebp - 0xa4]
010b11c8  50                       push     eax
010b11c9  ff1504104000             call     dword ptr [0x401004]
010b11cf  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
010b11d5  50                       push     eax
010b11d6  51                       push     ecx
010b11d7  ffd6                     call     esi
010b11d9  8b1d70124000             mov      ebx, dword ptr [0x401270]
010b11df  8d953cffffff             lea      edx, [ebp - 0xc4]
010b11e5  50                       push     eax
010b11e6  52                       push     edx
010b11e7  ffd3                     call     ebx
010b11e9  50                       push     eax
010b11ea  8d852cffffff             lea      eax, [ebp - 0xd4]
010b11f0  50                       push     eax
010b11f1  ffd6                     call     esi
010b11f3  8d8d1cffffff             lea      ecx, [ebp - 0xe4]
010b11f9  50                       push     eax
010b11fa  51                       push     ecx
010b11fb  ffd3                     call     ebx
010b11fd  8d950cffffff             lea      edx, [ebp - 0xf4]
010b1203  50                       push     eax
010b1204  52                       push     edx
010b1205  ffd6                     call     esi
010b1207  50                       push     eax
010b1208  8d85fcfeffff             lea      eax, [ebp - 0x104]
010b120e  50                       push     eax
010b120f  ffd3                     call     ebx
010b1211  8d8decfeffff             lea      ecx, [ebp - 0x114]
010b1217  50                       push     eax
010b1218  51                       push     ecx
010b1219  ffd6                     call     esi
010b121b  8d95dcfeffff             lea      edx, [ebp - 0x124]
010b1221  50                       push     eax
010b1222  52                       push     edx
010b1223  ffd3                     call     ebx
010b1225  50                       push     eax
010b1226  8d85ccfeffff             lea      eax, [ebp - 0x134]
010b122c  50                       push     eax
010b122d  ffd6                     call     esi
010b122f  8bd0                     mov      edx, eax
010b1231  8d4d8c                   lea      ecx, [ebp - 0x74]
010b1234  ff1518104000             call     dword ptr [0x401018]
010b123a  8d8ddcfeffff             lea      ecx, [ebp - 0x124]
010b1240  8d95fcfeffff             lea      edx, [ebp - 0x104]
010b1246  51                       push     ecx
010b1247  8d851cffffff             lea      eax, [ebp - 0xe4]
010b124d  52                       push     edx
010b124e  8d8d3cffffff             lea      ecx, [ebp - 0xc4]
010b1254  50                       push     eax
010b1255  51                       push     ecx
010b1256  6a04                     push     4
010b1258  ff1548104000             call     dword ptr [0x401048]
010b125e  83c414                   add      esp, 0x14
010b1261  8d957cfeffff             lea      edx, [ebp - 0x184]
010b1267  8d459c                   lea      eax, [ebp - 0x64]
010b126a  8d8d8cfeffff             lea      ecx, [ebp - 0x174]
010b1270  52                       push     edx
010b1271  50                       push     eax
010b1272  8d559c                   lea      edx, [ebp - 0x64]
010b1275  51                       push     ecx
010b1276  8d859cfeffff             lea      eax, [ebp - 0x164]
010b127c  52                       push     edx
010b127d  8d4d9c                   lea      ecx, [ebp - 0x64]
010b1280  50                       push     eax
010b1281  8d95acfeffff             lea      edx, [ebp - 0x154]
010b1287  51                       push     ecx
010b1288  8d459c                   lea      eax, [ebp - 0x64]
010b128b  52                       push     edx
010b128c  8d8dbcfeffff             lea      ecx, [ebp - 0x144]
010b1292  50                       push     eax
010b1293  8d559c                   lea      edx, [ebp - 0x64]
010b1296  51                       push     ecx
010b1297  8d856cffffff             lea      eax, [ebp - 0x94]
010b129d  52                       push     edx
010b129e  50                       push     eax
010b129f  c78584feffff0000cddd     mov      dword ptr [ebp - 0x17c], 0xddcd0000
010b12a9  c78588feffff25d94042     mov      dword ptr [ebp - 0x178], 0x4240d925
010b12b3  89bd7cfeffff             mov      dword ptr [ebp - 0x184], edi
010b12b9  c78594feffff00004031     mov      dword ptr [ebp - 0x16c], 0x31400000
010b12c3  c78598feffffec23e141     mov      dword ptr [ebp - 0x168], 0x41e123ec
010b12cd  89bd8cfeffff             mov      dword ptr [ebp - 0x174], edi
010b12d3  c785a4feffff3d0ad78b     mov      dword ptr [ebp - 0x15c], 0x8bd70a3d
010b12dd  c785a8fefffff0b87141     mov      dword ptr [ebp - 0x158], 0x4171b8f0
010b12e7  89bd9cfeffff             mov      dword ptr [ebp - 0x164], edi
010b12ed  c785b4feffffc7116bf1     mov      dword ptr [ebp - 0x14c], 0xf16b11c7
010b12f7  c785b8feffff7647f840     mov      dword ptr [ebp - 0x148], 0x40f84776
010b1301  89bdacfeffff             mov      dword ptr [ebp - 0x154], edi
010b1307  c785c4feffff2afae879     mov      dword ptr [ebp - 0x13c], 0x79e8fa2a
010b1311  c785c8fefffffc8f7740     mov      dword ptr [ebp - 0x138], 0x40778ffc
010b131b  89bdbcfeffff             mov      dword ptr [ebp - 0x144], edi
010b1321  ffd3                     call     ebx
010b1323  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
010b1329  50                       push     eax
010b132a  51                       push     ecx
010b132b  ffd6                     call     esi
010b132d  8d954cffffff             lea      edx, [ebp - 0xb4]
010b1333  50                       push     eax
010b1334  52                       push     edx
010b1335  ffd3                     call     ebx
010b1337  50                       push     eax
010b1338  8d853cffffff             lea      eax, [ebp - 0xc4]
010b133e  50                       push     eax
010b133f  ffd6                     call     esi
010b1341  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
010b1347  50                       push     eax
010b1348  51                       push     ecx
010b1349  ffd3                     call     ebx
010b134b  8d951cffffff             lea      edx, [ebp - 0xe4]
010b1351  50                       push     eax
010b1352  52                       push     edx
010b1353  ffd6                     call     esi
010b1355  50                       push     eax
010b1356  8d850cffffff             lea      eax, [ebp - 0xf4]
010b135c  50                       push     eax
010b135d  ffd3                     call     ebx
010b135f  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
010b1365  50                       push     eax
010b1366  51                       push     ecx
010b1367  ffd6                     call     esi
010b1369  8d95ecfeffff             lea      edx, [ebp - 0x114]
010b136f  50                       push     eax
010b1370  52                       push     edx
010b1371  ffd3                     call     ebx
010b1373  8b3518104000             mov      esi, dword ptr [0x401018]
010b1379  8bd0                     mov      edx, eax
010b137b  8d8d7cffffff             lea      ecx, [ebp - 0x84]
010b1381  ffd6                     call     esi
010b1383  8d850cffffff             lea      eax, [ebp - 0xf4]
010b1389  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
010b138f  50                       push     eax
010b1390  8d954cffffff             lea      edx, [ebp - 0xb4]
010b1396  51                       push     ecx
010b1397  8d856cffffff             lea      eax, [ebp - 0x94]
010b139d  52                       push     edx
010b139e  50                       push     eax
010b139f  6a04                     push     4
010b13a1  ff1548104000             call     dword ptr [0x401048]
010b13a7  83c414                   add      esp, 0x14
010b13aa  8d4d8c                   lea      ecx, [ebp - 0x74]
010b13ad  8d957cffffff             lea      edx, [ebp - 0x84]
010b13b3  8d856cffffff             lea      eax, [ebp - 0x94]
010b13b9  51                       push     ecx
010b13ba  52                       push     edx
010b13bb  50                       push     eax
010b13bc  ff15c0114000             call     dword ptr [0x4011c0]
010b13c2  8bd0                     mov      edx, eax
010b13c4  8d4dac                   lea      ecx, [ebp - 0x54]
010b13c7  ffd6                     call     esi
010b13c9  9b                       wait     
010b13ca  689b180b01               push     0x10b189b
010b13cf  e99f040000               jmp      0x10b1873
010b13d4  ffd6                     call     esi
010b13d6  8d8d6cffffff             lea      ecx, [ebp - 0x94]
010b13dc  50                       push     eax
010b13dd  51                       push     ecx
010b13de  ffd7                     call     edi
010b13e0  8b1d18104000             mov      ebx, dword ptr [0x401018]
010b13e6  8bd0                     mov      edx, eax
010b13e8  8d4dcc                   lea      ecx, [ebp - 0x34]
010b13eb  ffd3                     call     ebx
010b13ed  8d95bcfeffff             lea      edx, [ebp - 0x144]
010b13f3  8d45cc                   lea      eax, [ebp - 0x34]
010b13f6  52                       push     edx
010b13f7  8d8d6cffffff             lea      ecx, [ebp - 0x94]
010b13fd  50                       push     eax
010b13fe  51                       push     ecx
010b13ff  c785c4feffff08000000     mov      dword ptr [ebp - 0x13c], 8
010b1409  c785bcfeffff02000000     mov      dword ptr [ebp - 0x144], 2
010b1413  ff15c0114000             call     dword ptr [0x4011c0]
010b1419  8bd0                     mov      edx, eax
010b141b  8d4ddc                   lea      ecx, [ebp - 0x24]
010b141e  ffd3                     call     ebx
010b1420  8b35a0114000             mov      esi, dword ptr [0x4011a0]
010b1426  8d55dc                   lea      edx, [ebp - 0x24]
010b1429  8d45dc                   lea      eax, [ebp - 0x24]
010b142c  52                       push     edx
010b142d  8d8d6cffffff             lea      ecx, [ebp - 0x94]
010b1433  50                       push     eax
010b1434  51                       push     ecx
010b1435  ffd6                     call     esi
010b1437  8bd0                     mov      edx, eax
010b1439  8d4d9c                   lea      ecx, [ebp - 0x64]
010b143c  ffd3                     call     ebx
010b143e  8d55cc                   lea      edx, [ebp - 0x34]
010b1441  8d85bcfeffff             lea      eax, [ebp - 0x144]
010b1447  52                       push     edx
010b1448  8d8d6cffffff             lea      ecx, [ebp - 0x94]
010b144e  bf05000000               mov      edi, 5
010b1453  50                       push     eax
010b1454  51                       push     ecx
010b1455  c785c4feffff08e24e7f     mov      dword ptr [ebp - 0x13c], 0x7f4ee208
010b145f  c785c8feffff7cd90240     mov      dword ptr [ebp - 0x138], 0x4002d97c
010b1469  89bdbcfeffff             mov      dword ptr [ebp - 0x144], edi
010b146f  ff1504104000             call     dword ptr [0x401004]
010b1475  8bd0                     mov      edx, eax
010b1477  8d4dbc                   lea      ecx, [ebp - 0x44]
010b147a  ffd3                     call     ebx
010b147c  8d957cfeffff             lea      edx, [ebp - 0x184]
010b1482  8d459c                   lea      eax, [ebp - 0x64]
010b1485  52                       push     edx
010b1486  8d8d8cfeffff             lea      ecx, [ebp - 0x174]
010b148c  50                       push     eax
010b148d  8d559c                   lea      edx, [ebp - 0x64]
010b1490  51                       push     ecx
010b1491  8d859cfeffff             lea      eax, [ebp - 0x164]
010b1497  52                       push     edx
010b1498  8d4d9c                   lea      ecx, [ebp - 0x64]
010b149b  50                       push     eax
010b149c  8d95acfeffff             lea      edx, [ebp - 0x154]
010b14a2  51                       push     ecx
010b14a3  8d459c                   lea      eax, [ebp - 0x64]
010b14a6  52                       push     edx
010b14a7  8d8dbcfeffff             lea      ecx, [ebp - 0x144]
010b14ad  50                       push     eax
010b14ae  8d956cffffff             lea      edx, [ebp - 0x94]
010b14b4  51                       push     ecx
010b14b5  52                       push     edx
010b14b6  c78584feffff01000000     mov      dword ptr [ebp - 0x17c], 1
010b14c0  c7857cfeffff02000000     mov      dword ptr [ebp - 0x184], 2
010b14ca  c78594fefffffd8282f7     mov      dword ptr [ebp - 0x16c], 0xf78282fd
010b14d4  c78598fefffffaff5d3f     mov      dword ptr [ebp - 0x168], 0x3f5dfffa
010b14de  89bd8cfeffff             mov      dword ptr [ebp - 0x174], edi
010b14e4  c785a4feffffd35cd1a2     mov      dword ptr [ebp - 0x15c], 0xa2d15cd3
010b14ee  c785a8feffffa06f02bf     mov      dword ptr [ebp - 0x158], 0xbf026fa0
010b14f8  89bd9cfeffff             mov      dword ptr [ebp - 0x164], edi
010b14fe  c785b4feffff150edf00     mov      dword ptr [ebp - 0x14c], 0xdf0e15
010b1508  c785b8feffff7c9dc43e     mov      dword ptr [ebp - 0x148], 0x3ec49d7c
010b1512  89bdacfeffff             mov      dword ptr [ebp - 0x154], edi
010b1518  c785c4feffff148d4d63     mov      dword ptr [ebp - 0x13c], 0x634d8d14
010b1522  c785c8fefffff520903e     mov      dword ptr [ebp - 0x138], 0x3e9020f5
010b152c  89bdbcfeffff             mov      dword ptr [ebp - 0x144], edi
010b1532  ffd6                     call     esi
010b1534  50                       push     eax
010b1535  8d855cffffff             lea      eax, [ebp - 0xa4]
010b153b  50                       push     eax
010b153c  ff1504104000             call     dword ptr [0x401004]
010b1542  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
010b1548  50                       push     eax
010b1549  51                       push     ecx
010b154a  ffd6                     call     esi
010b154c  8d953cffffff             lea      edx, [ebp - 0xc4]
010b1552  50                       push     eax
010b1553  52                       push     edx
010b1554  ff1570124000             call     dword ptr [0x401270]
010b155a  50                       push     eax
010b155b  8d852cffffff             lea      eax, [ebp - 0xd4]
010b1561  50                       push     eax
010b1562  ffd6                     call     esi
010b1564  8d8d1cffffff             lea      ecx, [ebp - 0xe4]
010b156a  50                       push     eax
010b156b  51                       push     ecx
010b156c  ff1570124000             call     dword ptr [0x401270]
010b1572  8d950cffffff             lea      edx, [ebp - 0xf4]
010b1578  50                       push     eax
010b1579  52                       push     edx
010b157a  ffd6                     call     esi
010b157c  50                       push     eax
010b157d  8d85fcfeffff             lea      eax, [ebp - 0x104]
010b1583  50                       push     eax
010b1584  ff1570124000             call     dword ptr [0x401270]
010b158a  8bd0                     mov      edx, eax
010b158c  8d4d8c                   lea      ecx, [ebp - 0x74]
010b158f  ffd3                     call     ebx
010b1591  8d8d1cffffff             lea      ecx, [ebp - 0xe4]
010b1597  8d953cffffff             lea      edx, [ebp - 0xc4]
010b159d  51                       push     ecx
010b159e  52                       push     edx
010b159f  6a02                     push     2
010b15a1  ff1548104000             call     dword ptr [0x401048]
010b15a7  83c40c                   add      esp, 0xc
010b15aa  8d857cfeffff             lea      eax, [ebp - 0x184]
010b15b0  8d4d9c                   lea      ecx, [ebp - 0x64]
010b15b3  8d958cfeffff             lea      edx, [ebp - 0x174]
010b15b9  50                       push     eax
010b15ba  51                       push     ecx
010b15bb  8d459c                   lea      eax, [ebp - 0x64]
010b15be  52                       push     edx
010b15bf  8d8d9cfeffff             lea      ecx, [ebp - 0x164]
010b15c5  50                       push     eax
010b15c6  8d559c                   lea      edx, [ebp - 0x64]
010b15c9  51                       push     ecx
010b15ca  8d85acfeffff             lea      eax, [ebp - 0x154]
010b15d0  52                       push     edx
010b15d1  8d4d9c                   lea      ecx, [ebp - 0x64]
010b15d4  50                       push     eax
010b15d5  8d95bcfeffff             lea      edx, [ebp - 0x144]
010b15db  51                       push     ecx
010b15dc  8d856cffffff             lea      eax, [ebp - 0x94]
010b15e2  52                       push     edx
010b15e3  50                       push     eax
010b15e4  c78584feffff810c92ff     mov      dword ptr [ebp - 0x17c], 0xff920c81
010b15ee  c78588feffffffffa73f     mov      dword ptr [ebp - 0x178], 0x3fa7ffff
010b15f8  89bd7cfeffff             mov      dword ptr [ebp - 0x184], edi
010b15fe  c78594feffff8043575c     mov      dword ptr [ebp - 0x16c], 0x5c574380
010b1608  c78598feffffea3f2abf     mov      dword ptr [ebp - 0x168], 0xbf2a3fea
010b1612  89bd8cfeffff             mov      dword ptr [ebp - 0x174], edi
010b1618  c785a4feffff43a6d814     mov      dword ptr [ebp - 0x15c], 0x14d8a643
010b1622  c785a8feffff21b8e13e     mov      dword ptr [ebp - 0x158], 0x3ee1b821
010b162c  89bd9cfeffff             mov      dword ptr [ebp - 0x164], edi
010b1632  c785b4fefffff17838f1     mov      dword ptr [ebp - 0x14c], 0xf13878f1
010b163c  c785b8feffffcf9aadbe     mov      dword ptr [ebp - 0x148], 0xbead9acf
010b1646  89bdacfeffff             mov      dword ptr [ebp - 0x154], edi
010b164c  c785c4feffff228143d5     mov      dword ptr [ebp - 0x13c], 0xd5438122
010b1656  c785c8feffffa7657c3e     mov      dword ptr [ebp - 0x138], 0x3e7c65a7
010b1660  89bdbcfeffff             mov      dword ptr [ebp - 0x144], edi
010b1666  ffd6                     call     esi
010b1668  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
010b166e  50                       push     eax
010b166f  51                       push     ecx
010b1670  ff1570124000             call     dword ptr [0x401270]
010b1676  8d954cffffff             lea      edx, [ebp - 0xb4]
010b167c  50                       push     eax
010b167d  52                       push     edx
010b167e  ffd6                     call     esi
010b1680  50                       push     eax
010b1681  8d853cffffff             lea      eax, [ebp - 0xc4]
010b1687  50                       push     eax
010b1688  ff1570124000             call     dword ptr [0x401270]
010b168e  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
010b1694  50                       push     eax
010b1695  51                       push     ecx
010b1696  ffd6                     call     esi
010b1698  8d951cffffff             lea      edx, [ebp - 0xe4]
010b169e  50                       push     eax
010b169f  52                       push     edx
010b16a0  ff1570124000             call     dword ptr [0x401270]
010b16a6  50                       push     eax
010b16a7  8d850cffffff             lea      eax, [ebp - 0xf4]
010b16ad  50                       push     eax
010b16ae  ffd6                     call     esi
010b16b0  8d8dfcfeffff             lea      ecx, [ebp - 0x104]
010b16b6  50                       push     eax
010b16b7  51                       push     ecx
010b16b8  ff1570124000             call     dword ptr [0x401270]
010b16be  8bd0                     mov      edx, eax
010b16c0  8d8d7cffffff             lea      ecx, [ebp - 0x84]
010b16c6  ffd3                     call     ebx
010b16c8  8d951cffffff             lea      edx, [ebp - 0xe4]
010b16ce  8d853cffffff             lea      eax, [ebp - 0xc4]
010b16d4  52                       push     edx
010b16d5  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
010b16db  50                       push     eax
010b16dc  51                       push     ecx
010b16dd  6a03                     push     3
010b16df  ff1548104000             call     dword ptr [0x401048]
010b16e5  83c410                   add      esp, 0x10
010b16e8  8d95bcfeffff             lea      edx, [ebp - 0x144]
010b16ee  8d45cc                   lea      eax, [ebp - 0x34]
010b16f1  8d8d6cffffff             lea      ecx, [ebp - 0x94]
010b16f7  52                       push     edx
010b16f8  50                       push     eax
010b16f9  51                       push     ecx
010b16fa  c785c4feffff6443976d     mov      dword ptr [ebp - 0x13c], 0x6d974364
010b1704  c785c8feffff305fe43f     mov      dword ptr [ebp - 0x138], 0x3fe45f30
010b170e  89bdbcfeffff             mov      dword ptr [ebp - 0x144], edi
010b1714  ff15c0114000             call     dword ptr [0x4011c0]
010b171a  50                       push     eax
010b171b  ff154c124000             call     dword ptr [0x40124c]
010b1721  d9fa                     fsqrt    
010b1723  8d55bc                   lea      edx, [ebp - 0x44]
010b1726  89bd8cfeffff             mov      dword ptr [ebp - 0x174], edi
010b172c  52                       push     edx
010b172d  dd9d94feffff             fstp     qword ptr [ebp - 0x16c]
010b1733  ff154c124000             call     dword ptr [0x40124c]
010b1739  d9ff                     fcos     
010b173b  8d45bc                   lea      eax, [ebp - 0x44]
010b173e  89bdacfeffff             mov      dword ptr [ebp - 0x154], edi
010b1744  50                       push     eax
010b1745  dd9db4feffff             fstp     qword ptr [ebp - 0x14c]
010b174b  ff154c124000             call     dword ptr [0x40124c]
010b1751  d9fe                     fsin     
010b1753  8b550c                   mov      edx, dword ptr [ebp + 0xc]
010b1756  8d8d7cfeffff             lea      ecx, [ebp - 0x184]
010b175c  89bd9cfeffff             mov      dword ptr [ebp - 0x164], edi
010b1762  dd9da4feffff             fstp     qword ptr [ebp - 0x15c]
010b1768  ff1520104000             call     dword ptr [0x401020]
010b176e  50                       push     eax
010b176f  ff154c124000             call     dword ptr [0x40124c]
010b1775  83ec08                   sub      esp, 8
010b1778  dd1c24                   fstp     qword ptr [esp]
010b177b  ff1564104000             call     dword ptr [0x401064]
010b1781  8d8d8cfeffff             lea      ecx, [ebp - 0x174]
010b1787  66898574feffff           mov      word ptr [ebp - 0x18c], ax
010b178e  8d95acfeffff             lea      edx, [ebp - 0x154]
010b1794  51                       push     ecx
010b1795  8d458c                   lea      eax, [ebp - 0x74]
010b1798  52                       push     edx
010b1799  8d8d5cffffff             lea      ecx, [ebp - 0xa4]
010b179f  50                       push     eax
010b17a0  51                       push     ecx
010b17a1  c7856cfeffff02000000     mov      dword ptr [ebp - 0x194], 2
010b17ab  ffd6                     call     esi
010b17ad  50                       push     eax
010b17ae  8d55dc                   lea      edx, [ebp - 0x24]
010b17b1  8d859cfeffff             lea      eax, [ebp - 0x164]
010b17b7  52                       push     edx
010b17b8  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
010b17be  50                       push     eax
010b17bf  51                       push     ecx
010b17c0  ffd6                     call     esi
010b17c2  50                       push     eax
010b17c3  8d957cffffff             lea      edx, [ebp - 0x84]
010b17c9  8d853cffffff             lea      eax, [ebp - 0xc4]
010b17cf  52                       push     edx
010b17d0  50                       push     eax
010b17d1  ffd6                     call     esi
010b17d3  8d8d2cffffff             lea      ecx, [ebp - 0xd4]
010b17d9  50                       push     eax
010b17da  51                       push     ecx
010b17db  ff1504104000             call     dword ptr [0x401004]
010b17e1  8d951cffffff             lea      edx, [ebp - 0xe4]
010b17e7  50                       push     eax
010b17e8  52                       push     edx
010b17e9  ffd6                     call     esi
010b17eb  50                       push     eax
010b17ec  8d856cfeffff             lea      eax, [ebp - 0x194]
010b17f2  8d8d0cffffff             lea      ecx, [ebp - 0xf4]
010b17f8  50                       push     eax
010b17f9  51                       push     ecx
010b17fa  ffd6                     call     esi
010b17fc  8bd0                     mov      edx, eax
010b17fe  8d4dac                   lea      ecx, [ebp - 0x54]
010b1801  ffd3                     call     ebx
010b1803  9b                       wait     
010b1804  689b180b01               push     0x10b189b
010b1809  eb68                     jmp      0x10b1873
010b180b  f645fc04                 test     byte ptr [ebp - 4], 4
010b180f  7409                     je       0x10b181a
010b1811  8d4dac                   lea      ecx, [ebp - 0x54]
010b1814  ff1524104000             call     dword ptr [0x401024]
010b181a  8d95ccfeffff             lea      edx, [ebp - 0x134]
010b1820  8d85dcfeffff             lea      eax, [ebp - 0x124]
010b1826  52                       push     edx
010b1827  8d8decfeffff             lea      ecx, [ebp - 0x114]
010b182d  50                       push     eax
010b182e  8d95fcfeffff             lea      edx, [ebp - 0x104]
010b1834  51                       push     ecx
010b1835  8d850cffffff             lea      eax, [ebp - 0xf4]
010b183b  52                       push     edx
010b183c  8d8d1cffffff             lea      ecx, [ebp - 0xe4]
010b1842  50                       push     eax
010b1843  8d952cffffff             lea      edx, [ebp - 0xd4]
010b1849  51                       push     ecx
010b184a  8d853cffffff             lea      eax, [ebp - 0xc4]
010b1850  52                       push     edx
010b1851  8d8d4cffffff             lea      ecx, [ebp - 0xb4]
010b1857  50                       push     eax
010b1858  8d955cffffff             lea      edx, [ebp - 0xa4]
010b185e  51                       push     ecx
010b185f  8d856cffffff             lea      eax, [ebp - 0x94]
010b1865  52                       push     edx
010b1866  50                       push     eax
010b1867  6a0b                     push     0xb
010b1869  ff1548104000             call     dword ptr [0x401048]
010b186f  83c430                   add      esp, 0x30
010b1872  c3                       ret      
010b1873  8b3524104000             mov      esi, dword ptr [0x401024]
010b1879  8d4ddc                   lea      ecx, [ebp - 0x24]
010b187c  ffd6                     call     esi
010b187e  8d4dcc                   lea      ecx, [ebp - 0x34]
010b1881  ffd6                     call     esi
010b1883  8d4dbc                   lea      ecx, [ebp - 0x44]
010b1886  ffd6                     call     esi
010b1888  8d4d9c                   lea      ecx, [ebp - 0x64]
010b188b  ffd6                     call     esi
010b188d  8d4d8c                   lea      ecx, [ebp - 0x74]
010b1890  ffd6                     call     esi
010b1892  8d8d7cffffff             lea      ecx, [ebp - 0x84]
010b1898  ffd6                     call     esi
010b189a  c3                       ret      
010b189b  8b4508                   mov      eax, dword ptr [ebp + 8]
010b189e  8b55ac                   mov      edx, dword ptr [ebp - 0x54]
010b18a1  8bc8                     mov      ecx, eax
010b18a3  5f                       pop      edi
010b18a4  5e                       pop      esi
010b18a5  5b                       pop      ebx
010b18a6  8911                     mov      dword ptr [ecx], edx
010b18a8  8b55b0                   mov      edx, dword ptr [ebp - 0x50]
010b18ab  895104                   mov      dword ptr [ecx + 4], edx
010b18ae  8b55b4                   mov      edx, dword ptr [ebp - 0x4c]
010b18b1  895108                   mov      dword ptr [ecx + 8], edx
010b18b4  8b55b8                   mov      edx, dword ptr [ebp - 0x48]
010b18b7  89510c                   mov      dword ptr [ecx + 0xc], edx
010b18ba  8b4dec                   mov      ecx, dword ptr [ebp - 0x14]
010b18bd  64890d00000000           mov      dword ptr fs:[0], ecx
010b18c4  8be5                     mov      esp, ebp
010b18c6  5d                       pop      ebp
010b18c7  c20800                   ret      8
