008216D8 dd0560771801 fld     base
008216DE dcc0 fadd    st, st
008216E0 dd9d78fcffff fstp    [ebp+var_388]
008216E6 c78570fcffff05000000 mov     [ebp+right], 5
008216F0 8d9570fcffff lea     edx, [ebp+right]
008216F6 52 push    edx; left
008216F7 8d852cfdffff lea     eax, [ebp+var_2D4]
008216FD 50 push    eax; right
008216FE 8d8d00fdffff lea     ecx, [ebp+source]
00821704 51 push    ecx; out
00821705 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821707 8bd0 mov     edx, eax; source
00821709 8d8d5cfdffff lea     ecx, [ebp+var_2A4]; out
0082170F ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821711 dd0560771801 fld     base
00821717 dcc0 fadd    st, st
00821719 dd9d78fcffff fstp    [ebp+var_388]
0082171F c78570fcffff05000000 mov     [ebp+right], 5
00821729 8d9570fcffff lea     edx, [ebp+right]
0082172F 52 push    edx; left
00821730 8d854cfeffff lea     eax, [ebp+var_1B4]
00821736 50 push    eax; right
00821737 8d8d00fdffff lea     ecx, [ebp+source]
0082173D 51 push    ecx; out
0082173E ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821740 8bd0 mov     edx, eax; source
00821742 8d8d7cfeffff lea     ecx, [ebp+var_184]; out
00821748 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0082174A 8d955cfdffff lea     edx, [ebp+var_2A4]
00821750 52 push    edx; left
00821751 8d857cfeffff lea     eax, [ebp+var_184]
00821757 50 push    eax; right
00821758 8d8d00fdffff lea     ecx, [ebp+source]
0082175E 51 push    ecx; out
0082175F ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821761 50 push    eax; source
00821762 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
00821768 d9fa fsqrt
0082176A dd9d78fcffff fstp    [ebp+var_388]
00821770 c78570fcffff05000000 mov     [ebp+right], 5
0082177A 8d9570fcffff lea     edx, [ebp+right]; source
00821780 8d4d80 lea     ecx, [ebp+var_80]; out
00821783 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821785 8d5580 lea     edx, [ebp+var_80]
00821788 52 push    edx; left
00821789 8d855cfdffff lea     eax, [ebp+var_2A4]
0082178F 50 push    eax; left
00821790 8d8d7cfeffff lea     ecx, [ebp+var_184]
00821796 51 push    ecx; right
00821797 8d9500fdffff lea     edx, [ebp+source]
0082179D 52 push    edx; out
0082179E ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
008217A4 50 push    eax; right
008217A5 8d85f0fcffff lea     eax, [ebp+help_file]
008217AB 50 push    eax; out
008217AC ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
008217B2 8bd0 mov     edx, eax; source
008217B4 8d8d7cfdffff lea     ecx, [ebp+var_284]; out
008217BA ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
008217BC 8d8d00fdffff lea     ecx, [ebp+source]; value
008217C2 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
008217C8 b802000000 mov     eax, 2
008217CD 898578fcffff mov     dword ptr [ebp+var_388], eax
008217D3 898570fcffff mov     [ebp+right], eax
008217D9 6834701801 push    offset unk_1187034; left
008217DE 8d8dfcfeffff lea     ecx, [ebp+var_104]
008217E4 51 push    ecx; right
008217E5 8d9500fdffff lea     edx, [ebp+source]
008217EB 52 push    edx; out
008217EC ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
008217EE 50 push    eax; left
008217EF 8d8570fcffff lea     eax, [ebp+right]
008217F5 50 push    eax; left
008217F6 8d8d7cfdffff lea     ecx, [ebp+var_284]
008217FC 51 push    ecx; right
008217FD 8d95f0fcffff lea     edx, [ebp+help_file]
00821803 52 push    edx; out
00821804 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821806 50 push    eax; left
00821807 8d4580 lea     eax, [ebp+var_80]
0082180A 50 push    eax; right
0082180B 8d8de0fcffff lea     ecx, [ebp+first]
00821811 51 push    ecx; out
00821812 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821814 50 push    eax; right
00821815 8d95d0fcffff lea     edx, [ebp+context]
0082181B 52 push    edx; out
0082181C ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821822 8bd0 mov     edx, eax; source
00821824 8d8d40ffffff lea     ecx, [ebp+var_C0]; out
0082182A ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0082182C b802000000 mov     eax, 2
00821831 898578fcffff mov     dword ptr [ebp+var_388], eax
00821837 898570fcffff mov     [ebp+right], eax
0082183D 8d8560ffffff lea     eax, [ebp+var_A0]
00821843 50 push    eax; left
00821844 8d8d70fcffff lea     ecx, [ebp+right]
0082184A 51 push    ecx; right
0082184B 8d9500fdffff lea     edx, [ebp+source]
00821851 52 push    edx; out
00821852 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821854 50 push    eax; left
00821855 8d857cfdffff lea     eax, [ebp+var_284]
0082185B 50 push    eax; right
0082185C 8d8df0fcffff lea     ecx, [ebp+help_file]
00821862 51 push    ecx; out
00821863 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821865 50 push    eax; left
00821866 8d5580 lea     edx, [ebp+var_80]
00821869 52 push    edx; right
0082186A 8d85e0fcffff lea     eax, [ebp+first]
00821870 50 push    eax; out
00821871 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821873 50 push    eax; left
00821874 6834701801 push    offset unk_1187034; right
00821879 8d8dd0fcffff lea     ecx, [ebp+context]
0082187F 51 push    ecx; out
00821880 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821886 8bd0 mov     edx, eax; source
00821888 8d8dbcfeffff lea     ecx, [ebp+var_144]; out
0082188E ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821890 8d9540ffffff lea     edx, [ebp+var_C0]
00821896 52 push    edx; left
00821897 8d8560ffffff lea     eax, [ebp+var_A0]
0082189D 50 push    eax; left
0082189E 8d8d40ffffff lea     ecx, [ebp+var_C0]
008218A4 51 push    ecx; right
008218A5 8d9500fdffff lea     edx, [ebp+source]
008218AB 52 push    edx; out
008218AC ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
008218B2 50 push    eax; source
008218B3 8d85f0fcffff lea     eax, [ebp+help_file]
008218B9 50 push    eax; out
008218BA ff153c114000 call    ds:__imp___vbaVarAbs; MSVBVM60
008218C0 50 push    eax; right
008218C1 8d8de0fcffff lea     ecx, [ebp+first]
008218C7 51 push    ecx; out
008218C8 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
008218CE 8bd0 mov     edx, eax; source
008218D0 8d8d9cfdffff lea     ecx, [ebp+var_264]; out
008218D6 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
008218D8 8d959cfdffff lea     edx, [ebp+var_264]
008218DE 52 push    edx; left
008218DF 8d8560ffffff lea     eax, [ebp+var_A0]
008218E5 50 push    eax; right
008218E6 8d8d00fdffff lea     ecx, [ebp+source]
008218EC 51 push    ecx; out
008218ED ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
008218EF 8bd0 mov     edx, eax; source
008218F1 8d8d3cfeffff lea     ecx, [ebp+var_1C4]; out
008218F7 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
008218F9 b802000000 mov     eax, 2
008218FE 898578fcffff mov     dword ptr [ebp+var_388], eax
00821904 898570fcffff mov     [ebp+right], eax
0082190A 898568fcffff mov     dword ptr [ebp+var_398], eax
00821910 898560fcffff mov     [ebp+value], eax
00821916 8d953cfeffff lea     edx, [ebp+var_1C4]
0082191C 52 push    edx; left
0082191D 6854701801 push    offset unk_1187054; left
00821922 6834701801 push    offset unk_1187034; left
00821927 8d8570fcffff lea     eax, [ebp+right]
0082192D 50 push    eax; right
0082192E 8d8d00fdffff lea     ecx, [ebp+source]
00821934 51 push    ecx; out
00821935 ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
0082193B 50 push    eax; right
0082193C 8d95f0fcffff lea     edx, [ebp+help_file]
00821942 52 push    edx; out
00821943 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821945 50 push    eax; left
00821946 8d85ecfeffff lea     eax, [ebp+raw_slot_0]
0082194C 50 push    eax; left
0082194D 8d8d60fcffff lea     ecx, [ebp+value]
00821953 51 push    ecx; right
00821954 8d95e0fcffff lea     edx, [ebp+first]
0082195A 52 push    edx; out
0082195B ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
00821961 50 push    eax; right
00821962 8d85d0fcffff lea     eax, [ebp+context]
00821968 50 push    eax; out
00821969 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
0082196B 50 push    eax; right
0082196C 8d8dc0fcffff lea     ecx, [ebp+var_340]
00821972 51 push    ecx; out
00821973 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821979 8bd0 mov     edx, eax; source
0082197B 8d8d1cfdffff lea     ecx, [ebp+var_2E4]; out
00821981 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821983 c78578fcffff01000000 mov     dword ptr [ebp+var_388], 1
0082198D c78570fcffff02000000 mov     [ebp+right], 2
00821997 8d95fcfeffff lea     edx, [ebp+var_104]
0082199D 52 push    edx; left
0082199E 8d8570fcffff lea     eax, [ebp+right]
008219A4 50 push    eax; left
008219A5 8d8d9cfdffff lea     ecx, [ebp+var_264]
008219AB 51 push    ecx; right
008219AC 8d9500fdffff lea     edx, [ebp+source]
008219B2 52 push    edx; out
008219B3 ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
008219B9 50 push    eax; right
008219BA 8d85f0fcffff lea     eax, [ebp+help_file]
008219C0 50 push    eax; out
008219C1 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
008219C3 50 push    eax; left
008219C4 6834701801 push    offset unk_1187034; right
008219C9 8d8de0fcffff lea     ecx, [ebp+first]
008219CF 51 push    ecx; out
008219D0 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
008219D2 50 push    eax; left
008219D3 8d5580 lea     edx, [ebp+var_80]
008219D6 52 push    edx; left
008219D7 8d853cfeffff lea     eax, [ebp+var_1C4]
008219DD 50 push    eax; right
008219DE 8d8dd0fcffff lea     ecx, [ebp+context]
008219E4 51 push    ecx; out
008219E5 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
008219E7 50 push    eax; right
008219E8 8d95c0fcffff lea     edx, [ebp+var_340]
008219EE 52 push    edx; out
008219EF ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
008219F5 8bd0 mov     edx, eax; source
008219F7 8d8decfdffff lea     ecx, [ebp+var_214]; out
008219FD ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
008219FF 8d8d00fdffff lea     ecx, [ebp+source]; value
00821A05 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
00821A0B c78578fcffff0a000000 mov     dword ptr [ebp+var_388], 0Ah
00821A15 c78570fcffff02000000 mov     [ebp+right], 2
00821A1F 8d9570fcffff lea     edx, [ebp+right]; source
00821A25 8d8d9cfeffff lea     ecx, [ebp+var_164]; out
00821A2B ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821A2D c78578fcffff01000000 mov     dword ptr [ebp+var_388], 1
00821A37 c78570fcffff02000000 mov     [ebp+right], 2
00821A41 8d8570fcffff lea     eax, [ebp+right]
00821A47 50 push    eax; left
00821A48 8d8d9cfdffff lea     ecx, [ebp+var_264]
00821A4E 51 push    ecx; right
00821A4F 8d9500fdffff lea     edx, [ebp+source]
00821A55 52 push    edx; out
00821A56 ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
00821A5C 50 push    eax; source
00821A5D ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
00821A63 d9fa fsqrt
00821A65 dd9d68fcffff fstp    [ebp+var_398]
00821A6B c78560fcffff05000000 mov     [ebp+value], 5
00821A75 8d859cfeffff lea     eax, [ebp+var_164]
00821A7B 50 push    eax; left
00821A7C 8d8d60fcffff lea     ecx, [ebp+value]
00821A82 51 push    ecx; right
00821A83 8d95f0fcffff lea     edx, [ebp+help_file]
00821A89 52 push    edx; out
00821A8A ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821A90 8bd0 mov     edx, eax; source
00821A92 8d4dd4 lea     ecx, [ebp+var_2C]; out
00821A95 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821A97 8d8d00fdffff lea     ecx, [ebp+source]; value
00821A9D ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
00821AA3 c78578fcffff01000000 mov     dword ptr [ebp+var_388], 1
00821AAD c78570fcffff02000000 mov     [ebp+right], 2
00821AB7 8d8570fcffff lea     eax, [ebp+right]
00821ABD 50 push    eax; left
00821ABE 8d8d9cfdffff lea     ecx, [ebp+var_264]
00821AC4 51 push    ecx; right
00821AC5 8d9500fdffff lea     edx, [ebp+source]
00821ACB 52 push    edx; out
00821ACC ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
00821AD2 50 push    eax; source
00821AD3 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
00821AD9 d9fa fsqrt
00821ADB dd9d68fcffff fstp    [ebp+var_398]
00821AE1 c78560fcffff05000000 mov     [ebp+value], 5
00821AEB 8d4580 lea     eax, [ebp+var_80]
00821AEE 50 push    eax; left
00821AEF 8d8d60fcffff lea     ecx, [ebp+value]
00821AF5 51 push    ecx; right
00821AF6 8d95f0fcffff lea     edx, [ebp+help_file]
00821AFC 52 push    edx; out
00821AFD ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821B03 8bd0 mov     edx, eax; source
00821B05 8d8d0cffffff lea     ecx, [ebp+var_F4]; out
00821B0B ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821B0D 8d8d00fdffff lea     ecx, [ebp+source]; value
00821B13 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
00821B19 c78578fcffff01000000 mov     dword ptr [ebp+var_388], 1
00821B23 c78570fcffff02000000 mov     [ebp+right], 2
00821B2D 8d8570fcffff lea     eax, [ebp+right]
00821B33 50 push    eax; left
00821B34 8d8d0cffffff lea     ecx, [ebp+var_F4]
00821B3A 51 push    ecx; left
00821B3B 8d951cfdffff lea     edx, [ebp+var_2E4]
00821B41 52 push    edx; right
00821B42 8d8500fdffff lea     eax, [ebp+source]
00821B48 50 push    eax; out
00821B49 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821B4B 50 push    eax; left
00821B4C 8d4dd4 lea     ecx, [ebp+var_2C]
00821B4F 51 push    ecx; right
00821B50 8d95f0fcffff lea     edx, [ebp+help_file]
00821B56 52 push    edx; out
00821B57 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821B59 50 push    eax; right
00821B5A 8d85e0fcffff lea     eax, [ebp+first]
00821B60 50 push    eax; out
00821B61 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821B67 8bd0 mov     edx, eax; source
00821B69 8d8d8cfdffff lea     ecx, [ebp+var_274]; out
00821B6F ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821B71 b901000000 mov     ecx, 1
00821B76 898d48fcffff mov     [ebp+var_3B8], ecx
00821B7C b802000000 mov     eax, 2
00821B81 898540fcffff mov     [ebp+var_3C0], eax
00821B87 898d78fcffff mov     dword ptr [ebp+var_388], ecx
00821B8D 898570fcffff mov     [ebp+right], eax
00821B93 898d68fcffff mov     dword ptr [ebp+var_398], ecx
00821B99 898560fcffff mov     [ebp+value], eax
00821B9F 898d58fcffff mov     dword ptr [ebp+var_3A8], ecx
00821BA5 898550fcffff mov     [ebp+var_3B0], eax
00821BAB 8d8d40fcffff lea     ecx, [ebp+var_3C0]
00821BB1 51 push    ecx; left
00821BB2 8d9570fcffff lea     edx, [ebp+right]
00821BB8 52 push    edx; left
00821BB9 8d857cfdffff lea     eax, [ebp+var_284]
00821BBF 50 push    eax; right
00821BC0 8d8d00fdffff lea     ecx, [ebp+source]
00821BC6 51 push    ecx; out
00821BC7 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821BCD 50 push    eax; left
00821BCE 8d9560fcffff lea     edx, [ebp+value]
00821BD4 52 push    edx; left
00821BD5 8d859cfeffff lea     eax, [ebp+var_164]
00821BDB 50 push    eax; right
00821BDC 8d8df0fcffff lea     ecx, [ebp+help_file]
00821BE2 51 push    ecx; out
00821BE3 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821BE9 50 push    eax; right
00821BEA 8d95e0fcffff lea     edx, [ebp+first]
00821BF0 52 push    edx; out
00821BF1 ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
00821BF7 50 push    eax; left
00821BF8 8d8550fcffff lea     eax, [ebp+var_3B0]
00821BFE 50 push    eax; left
00821BFF 8d8decfdffff lea     ecx, [ebp+var_214]
00821C05 51 push    ecx; right
00821C06 8d95d0fcffff lea     edx, [ebp+context]
00821C0C 52 push    edx; out
00821C0D ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821C13 50 push    eax; right
00821C14 8d85c0fcffff lea     eax, [ebp+var_340]
00821C1A 50 push    eax; out
00821C1B ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
00821C21 50 push    eax; right
00821C22 8d8db0fcffff lea     ecx, [ebp+var_350]
00821C28 51 push    ecx; out
00821C29 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821C2F 8bd0 mov     edx, eax; source
00821C31 8d8d4cfdffff lea     ecx, [ebp+var_2B4]; out
00821C37 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821C39 c78578fcffff01000000 mov     dword ptr [ebp+var_388], 1
00821C43 c78570fcffff02000000 mov     [ebp+right], 2
00821C4D 8d9570fcffff lea     edx, [ebp+right]
00821C53 52 push    edx; left
00821C54 8d859cfdffff lea     eax, [ebp+var_264]
00821C5A 50 push    eax; right
00821C5B 8d8d00fdffff lea     ecx, [ebp+source]
00821C61 51 push    ecx; out
00821C62 ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
00821C68 50 push    eax; source
00821C69 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
00821C6F d9fa fsqrt
00821C71 dd9d68fcffff fstp    [ebp+var_398]
00821C77 c78560fcffff05000000 mov     [ebp+value], 5
00821C81 8d954cfdffff lea     edx, [ebp+var_2B4]
00821C87 52 push    edx; left
00821C88 8d8560fcffff lea     eax, [ebp+value]
00821C8E 50 push    eax; right
00821C8F 8d8df0fcffff lea     ecx, [ebp+help_file]
00821C95 51 push    ecx; out
00821C96 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821C9C 8bd0 mov     edx, eax; source
00821C9E 8d8d6cfeffff lea     ecx, [ebp+var_194]; out
00821CA4 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821CA6 8d8d00fdffff lea     ecx, [ebp+source]; value
00821CAC ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
00821CB2 c78568fcffff01000000 mov     dword ptr [ebp+var_398], 1
00821CBC b802000000 mov     eax, 2
00821CC1 898560fcffff mov     [ebp+value], eax
00821CC7 898578fcffff mov     dword ptr [ebp+var_388], eax
00821CCD 898570fcffff mov     [ebp+right], eax
00821CD3 8d9560fcffff lea     edx, [ebp+value]
00821CD9 52 push    edx; left
00821CDA 8d850cffffff lea     eax, [ebp+var_F4]
00821CE0 50 push    eax; left
00821CE1 8d8d70fcffff lea     ecx, [ebp+right]
00821CE7 51 push    ecx; right
00821CE8 8d9500fdffff lea     edx, [ebp+source]
00821CEE 52 push    edx; out
00821CEF ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
00821CF5 50 push    eax; left
00821CF6 8d851cfdffff lea     eax, [ebp+var_2E4]
00821CFC 50 push    eax; right
00821CFD 8d8df0fcffff lea     ecx, [ebp+help_file]
00821D03 51 push    ecx; out
00821D04 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821D06 50 push    eax; right
00821D07 8d95e0fcffff lea     edx, [ebp+first]
00821D0D 52 push    edx; out
00821D0E ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821D14 8bd0 mov     edx, eax; source
00821D16 8d8d3cfdffff lea     ecx, [ebp+var_2C4]; out
00821D1C ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821D1E 8d850cffffff lea     eax, [ebp+var_F4]
00821D24 50 push    eax; left
00821D25 6834701801 push    offset unk_1187034; right
00821D2A 8d8d00fdffff lea     ecx, [ebp+source]
00821D30 51 push    ecx; out
00821D31 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821D37 8bd0 mov     edx, eax; source
00821D39 b9a8741801 mov     ecx, offset unk_11874A8; out
00821D3E ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821D40 b802000000 mov     eax, 2
00821D45 898508fdffff mov     [ebp+var_2F8], eax
00821D4B 898500fdffff mov     [ebp+source], eax
00821D51 8d9500fdffff lea     edx, [ebp+source]
00821D57 52 push    edx; raw_slot_1
00821D58 8d85ecfeffff lea     eax, [ebp+raw_slot_0]
00821D5E 50 push    eax; raw_slot_0
00821D5F e85c5b8b00 call    sub_10D78C0
00821D64 8d8d00fdffff lea     ecx, [ebp+source]; value
00821D6A ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
00821D70 8d8decfeffff lea     ecx, [ebp+raw_slot_0]
00821D76 51 push    ecx; left
00821D77 6844701801 push    offset unk_1187044; left
00821D7C 6824701801 push    offset unk_1187024; right
00821D81 8d9500fdffff lea     edx, [ebp+source]
00821D87 52 push    edx; out
00821D88 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821D8A 50 push    eax; right
00821D8B 8d85f0fcffff lea     eax, [ebp+help_file]
00821D91 50 push    eax; out
00821D92 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821D98 50 push    eax; left
00821D99 68c07b1801 push    offset unk_1187BC0; right
00821D9E 8d8de0fcffff lea     ecx, [ebp+first]
00821DA4 51 push    ecx; out
00821DA5 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821DA7 8bd0 mov     edx, eax; source
00821DA9 b9c07b1801 mov     ecx, offset unk_1187BC0; out
00821DAE ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821DB0 8d953cfdffff lea     edx, [ebp+var_2C4]
00821DB6 52 push    edx; left
00821DB7 68c07b1801 push    offset unk_1187BC0; left
00821DBC 6854701801 push    offset unk_1187054; right
00821DC1 8d8500fdffff lea     eax, [ebp+source]
00821DC7 50 push    eax; out
00821DC8 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821DCA 50 push    eax; left
00821DCB 6834701801 push    offset unk_1187034; right
00821DD0 8d8df0fcffff lea     ecx, [ebp+help_file]
00821DD6 51 push    ecx; out
00821DD7 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821DD9 50 push    eax; left
00821DDA 8d95ecfeffff lea     edx, [ebp+raw_slot_0]
00821DE0 52 push    edx; right
00821DE1 8d85e0fcffff lea     eax, [ebp+first]
00821DE7 50 push    eax; out
00821DE8 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821DEA 50 push    eax; left
00821DEB 8d8d0cffffff lea     ecx, [ebp+var_F4]
00821DF1 51 push    ecx; right
00821DF2 8d95d0fcffff lea     edx, [ebp+context]
00821DF8 52 push    edx; out
00821DF9 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821DFF 50 push    eax; right
00821E00 8d85c0fcffff lea     eax, [ebp+var_340]
00821E06 50 push    eax; out
00821E07 ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
00821E0D 8bd0 mov     edx, eax; source
00821E0F 8d8d6cfdffff lea     ecx, [ebp+var_294]; out
00821E15 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821E17 8d8d70ffffff lea     ecx, [ebp+left]
00821E1D 51 push    ecx; left
00821E1E 8d950cffffff lea     edx, [ebp+var_F4]
00821E24 52 push    edx; left
00821E25 8d851cfdffff lea     eax, [ebp+var_2E4]
00821E2B 50 push    eax; right
00821E2C 8d8d00fdffff lea     ecx, [ebp+source]
00821E32 51 push    ecx; out
00821E33 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821E35 50 push    eax; left
00821E36 8d956cfeffff lea     edx, [ebp+var_194]
00821E3C 52 push    edx; right
00821E3D 8d85f0fcffff lea     eax, [ebp+help_file]
00821E43 50 push    eax; out
00821E44 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821E46 50 push    eax; right
00821E47 8d8de0fcffff lea     ecx, [ebp+first]
00821E4D 51 push    ecx; out
00821E4E ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821E54 50 push    eax; source
00821E55 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
00821E5B d9fa fsqrt
00821E5D dd9d78fcffff fstp    [ebp+var_388]
00821E63 c78570fcffff05000000 mov     [ebp+right], 5
00821E6D 8d9570fcffff lea     edx, [ebp+right]; source
00821E73 8d8d1cffffff lea     ecx, [ebp+var_E4]; out
00821E79 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821E7B dd0550144000 fld     ds:dbl_401450
00821E81 d9fa fsqrt
00821E83 dcc0 fadd    st, st
00821E85 dc05b0154000 fadd    ds:dbl_4015B0
00821E8B 833d0070180100 cmp     dword_1187000, 0
00821E92 7508 jnz     short loc_821E9C
00821E94 dc3da8154000 fdivr   ds:dbl_4015A8
00821E9A eb11 jmp     short loc_821EAD
00821E9C ff35ac154000 push    dword ptr ds:dbl_4015A8+4
00821EA2 ff35a8154000 push    dword ptr ds:dbl_4015A8; numerator
00821EA8 e81553bfff call    _adj_fdivr_m64
00821EAD dd9d78fcffff fstp    [ebp+var_388]
00821EB3 c78570fcffff05000000 mov     [ebp+right], 5
00821EBD 8d9570fcffff lea     edx, [ebp+right]; source
00821EC3 8d8dacfdffff lea     ecx, [ebp+var_254]; out
00821EC9 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821ECB b802000000 mov     eax, 2
00821ED0 898578fcffff mov     dword ptr [ebp+var_388], eax
00821ED6 898570fcffff mov     [ebp+right], eax
00821EDC 8d95acfdffff lea     edx, [ebp+var_254]
00821EE2 52 push    edx; left
00821EE3 8d857cfdffff lea     eax, [ebp+var_284]
00821EE9 50 push    eax; left
00821EEA 8d8d70fcffff lea     ecx, [ebp+right]
00821EF0 51 push    ecx; right
00821EF1 8d9500fdffff lea     edx, [ebp+source]
00821EF7 52 push    edx; out
00821EF8 ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
00821EFE 50 push    eax; right
00821EFF 8d85f0fcffff lea     eax, [ebp+help_file]
00821F05 50 push    eax; out
00821F06 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821F08 50 push    eax; left
00821F09 8d8d40ffffff lea     ecx, [ebp+var_C0]
00821F0F 51 push    ecx; right
00821F10 8d95e0fcffff lea     edx, [ebp+first]
00821F16 52 push    edx; out
00821F17 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821F19 8bd0 mov     edx, eax; source
00821F1B 8d8dccfeffff lea     ecx, [ebp+var_134]; out
00821F21 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821F23 c78578fcffff01000000 mov     dword ptr [ebp+var_388], 1
00821F2D c78570fcffff02000000 mov     [ebp+right], 2
00821F37 8d855cfdffff lea     eax, [ebp+var_2A4]
00821F3D 50 push    eax; left
00821F3E 8d8d3cfeffff lea     ecx, [ebp+var_1C4]
00821F44 51 push    ecx; right
00821F45 8d9500fdffff lea     edx, [ebp+source]
00821F4B 52 push    edx; out
00821F4C ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821F4E 50 push    eax; left
00821F4F 6834701801 push    offset unk_1187034; left
00821F54 8d85fcfeffff lea     eax, [ebp+var_104]
00821F5A 50 push    eax; right
00821F5B 8d8df0fcffff lea     ecx, [ebp+help_file]
00821F61 51 push    ecx; out
00821F62 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821F64 50 push    eax; left
00821F65 8d9570fcffff lea     edx, [ebp+right]
00821F6B 52 push    edx; left
00821F6C 8d859cfdffff lea     eax, [ebp+var_264]
00821F72 50 push    eax; right
00821F73 8d8de0fcffff lea     ecx, [ebp+first]
00821F79 51 push    ecx; out
00821F7A ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
00821F80 50 push    eax; right
00821F81 8d95d0fcffff lea     edx, [ebp+context]
00821F87 52 push    edx; out
00821F88 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00821F8A 50 push    eax; right
00821F8B 8d85c0fcffff lea     eax, [ebp+var_340]
00821F91 50 push    eax; out
00821F92 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00821F98 8bd0 mov     edx, eax; source
00821F9A 8d8dfcfdffff lea     ecx, [ebp+var_204]; out
00821FA0 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00821FA2 8d8de0fcffff lea     ecx, [ebp+first]; value
00821FA8 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
00821FAE dd0560771801 fld     base
00821FB4 dcc0 fadd    st, st
00821FB6 dd9d78fcffff fstp    [ebp+var_388]
00821FBC c78570fcffff05000000 mov     [ebp+right], 5
00821FC6 b802000000 mov     eax, 2
00821FCB 898568fcffff mov     dword ptr [ebp+var_398], eax
00821FD1 898560fcffff mov     [ebp+value], eax
00821FD7 8b0d60771801 mov     ecx, dword ptr base
00821FDD 8b1564771801 mov     edx, dword ptr base+4
00821FE3 898d58fcffff mov     dword ptr [ebp+var_3A8], ecx
00821FE9 89955cfcffff mov     dword ptr [ebp+var_3A8+4], edx
00821FEF c78550fcffff05000000 mov     [ebp+var_3B0], 5
00821FF9 c78548fcffff04000000 mov     [ebp+var_3B8], 4
00822003 898540fcffff mov     [ebp+var_3C0], eax
00822009 6834701801 push    offset unk_1187034; left
0082200E 8d8570fcffff lea     eax, [ebp+right]
00822014 50 push    eax; left
00822015 8d8d2cfdffff lea     ecx, [ebp+var_2D4]
0082201B 51 push    ecx; right
0082201C 8d9500fdffff lea     edx, [ebp+source]
00822022 52 push    edx; out
00822023 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00822025 50 push    eax; right
00822026 8d85f0fcffff lea     eax, [ebp+help_file]
0082202C 50 push    eax; out
0082202D ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00822033 50 push    eax; left
00822034 8d8d60fcffff lea     ecx, [ebp+value]
0082203A 51 push    ecx; right
0082203B 8d95e0fcffff lea     edx, [ebp+first]
00822041 52 push    edx; out
00822042 ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
00822048 50 push    eax; left
00822049 8d8550fcffff lea     eax, [ebp+var_3B0]
0082204F 50 push    eax; right
00822050 8d8dd0fcffff lea     ecx, [ebp+context]
00822056 51 push    ecx; out
00822057 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00822059 50 push    eax; left
0082205A 8d9540fcffff lea     edx, [ebp+var_3C0]
00822060 52 push    edx; left
00822061 8d85ccfdffff lea     eax, [ebp+var_234]
00822067 50 push    eax; right
00822068 8d8dc0fcffff lea     ecx, [ebp+var_340]
0082206E 51 push    ecx; out
0082206F ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00822075 50 push    eax; right
00822076 8d95b0fcffff lea     edx, [ebp+var_350]
0082207C 52 push    edx; out
0082207D ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00822083 8bd0 mov     edx, eax; source
00822085 8d4da0 lea     ecx, [ebp+var_60]; out
00822088 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0082208A c78578fcffff01000000 mov     dword ptr [ebp+var_388], 1
00822094 c78570fcffff02000000 mov     [ebp+right], 2
0082209E 8d8570fcffff lea     eax, [ebp+right]
008220A4 50 push    eax; left
008220A5 8d8dfcfdffff lea     ecx, [ebp+var_204]
008220AB 51 push    ecx; right
008220AC 8d9500fdffff lea     edx, [ebp+source]
008220B2 52 push    edx; out
008220B3 ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
008220B9 8bd0 mov     edx, eax; source
008220BB 8d8ddcfdffff lea     ecx, [ebp+var_224]; out
008220C1 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
008220C3 c78578fcffff04000000 mov     dword ptr [ebp+var_388], 4
008220CD c78570fcffff02000000 mov     [ebp+right], 2
008220D7 8d8570fcffff lea     eax, [ebp+right]
008220DD 50 push    eax; left
008220DE 8d4da0 lea     ecx, [ebp+var_60]
008220E1 51 push    ecx; right
008220E2 8d9500fdffff lea     edx, [ebp+source]
008220E8 52 push    edx; out
008220E9 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
008220EB 50 push    eax; left
008220EC 8d85fcfeffff lea     eax, [ebp+var_104]
008220F2 50 push    eax; right
008220F3 8d8df0fcffff lea     ecx, [ebp+help_file]
008220F9 51 push    ecx; out
008220FA ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00822100 50 push    eax; source
00822101 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
00822107 d9fa fsqrt
00822109 d9e0 fchs
0082210B dd9d68fcffff fstp    [ebp+var_398]
00822111 c78560fcffff05000000 mov     [ebp+value], 5
0082211B 8d9560fcffff lea     edx, [ebp+value]; source
00822121 8d4db4 lea     ecx, [ebp+var_4C]; out
00822124 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00822126 c78578fcffff01000000 mov     dword ptr [ebp+var_388], 1
00822130 c78570fcffff02000000 mov     [ebp+right], 2
0082213A 8d9570fcffff lea     edx, [ebp+right]
00822140 52 push    edx; left
00822141 8d85fcfdffff lea     eax, [ebp+var_204]
00822147 50 push    eax; right
00822148 8d8d00fdffff lea     ecx, [ebp+source]
0082214E 51 push    ecx; out
0082214F ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
00822155 8bd0 mov     edx, eax; source
00822157 8d8d2cffffff lea     ecx, [ebp+var_D4]; out
0082215D ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0082215F dd0560771801 fld     base
00822165 dcc0 fadd    st, st
00822167 dd9d78fcffff fstp    [ebp+var_388]
0082216D c78570fcffff05000000 mov     [ebp+right], 5
00822177 c78568fcffff64000000 mov     dword ptr [ebp+var_398], 64h ; 'd'
00822181 c78560fcffff02000000 mov     [ebp+value], 2
0082218B 8d9570fcffff lea     edx, [ebp+right]
00822191 52 push    edx; left
00822192 8d852cfdffff lea     eax, [ebp+var_2D4]
00822198 50 push    eax; right
00822199 8d8d00fdffff lea     ecx, [ebp+source]
0082219F 51 push    ecx; out
008221A0 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
008221A2 50 push    eax; left
008221A3 6834701801 push    offset unk_1187034; left
008221A8 8d9560fcffff lea     edx, [ebp+value]
008221AE 52 push    edx; right
008221AF 8d85f0fcffff lea     eax, [ebp+help_file]
008221B5 50 push    eax; out
008221B6 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
008221B8 50 push    eax; right
008221B9 8d8de0fcffff lea     ecx, [ebp+first]
008221BF 51 push    ecx; out
008221C0 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
008221C6 8bd0 mov     edx, eax; source
008221C8 8d8d50ffffff lea     ecx, [ebp+var_B0]; out
008221CE ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
008221D0 b802000000 mov     eax, 2
008221D5 898578fcffff mov     dword ptr [ebp+var_388], eax
008221DB 898570fcffff mov     [ebp+right], eax
008221E1 c78568fcffff04000000 mov     dword ptr [ebp+var_398], 4
008221EB 898560fcffff mov     [ebp+value], eax
008221F1 8d55b4 lea     edx, [ebp+var_4C]
008221F4 52 push    edx; left
008221F5 8d8570fcffff lea     eax, [ebp+right]
008221FB 50 push    eax; right
008221FC 8d8df0fcffff lea     ecx, [ebp+help_file]
00822202 51 push    ecx; out
00822203 ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
00822209 50 push    eax; left
0082220A 8d9560fcffff lea     edx, [ebp+value]
00822210 52 push    edx; left
00822211 8d85dcfdffff lea     eax, [ebp+var_224]
00822217 50 push    eax; right
00822218 8d8de0fcffff lea     ecx, [ebp+first]
0082221E 51 push    ecx; out
0082221F ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00822221 50 push    eax; left
00822222 8d952cffffff lea     edx, [ebp+var_D4]
00822228 52 push    edx; right
00822229 8d85d0fcffff lea     eax, [ebp+context]
0082222F 50 push    eax; out
00822230 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00822232 50 push    eax; right
00822233 8d8dc0fcffff lea     ecx, [ebp+var_340]
00822239 51 push    ecx; out
0082223A ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
00822240 50 push    eax; source
00822241 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
00822247 d9fa fsqrt
00822249 dd9d58fcffff fstp    [ebp+var_3A8]
0082224F c78550fcffff05000000 mov     [ebp+var_3B0], 5
00822259 b802000000 mov     eax, 2
0082225E 898548fcffff mov     [ebp+var_3B8], eax
00822264 898540fcffff mov     [ebp+var_3C0], eax
0082226A 8d55b4 lea     edx, [ebp+var_4C]
0082226D 52 push    edx; source
0082226E 8d8500fdffff lea     eax, [ebp+source]
00822274 50 push    eax; out
00822275 ff15c0124000 call    ds:__imp___vbaVarNeg; MSVBVM60
0082227B 50 push    eax; left
0082227C 8d8d50fcffff lea     ecx, [ebp+var_3B0]
00822282 51 push    ecx; right
00822283 8d95b0fcffff lea     edx, [ebp+var_350]
00822289 52 push    edx; out
0082228A ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
00822290 50 push    eax; left
00822291 8d8540fcffff lea     eax, [ebp+var_3C0]
00822297 50 push    eax; left
00822298 8d8ddcfdffff lea     ecx, [ebp+var_224]
0082229E 51 push    ecx; right
0082229F 8d95a0fcffff lea     edx, [ebp+var_360]
008222A5 52 push    edx; out
008222A6 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
008222A8 50 push    eax; right
008222A9 8d8590fcffff lea     eax, [ebp+format]
008222AF 50 push    eax; out
008222B0 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
008222B6 50 push    eax; source
008222B7 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
008222BD d9ed fldln2
008222BF d9c9 fxch    st(1)
008222C1 d9f1 fyl2x
008222C3 dd9d38fcffff fstp    [ebp+var_3C8]
008222C9 c78530fcffff05000000 mov     [ebp+var_3D0], 5
008222D3 8d9530fcffff lea     edx, [ebp+var_3D0]; source
008222D9 8d4dc4 lea     ecx, [ebp+var_3C]; out
008222DC ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
008222DE 8d8db0fcffff lea     ecx, [ebp+var_350]; value
008222E4 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
008222EA 8d4dc4 lea     ecx, [ebp+var_3C]
008222ED 51 push    ecx; left
008222EE 8d9550ffffff lea     edx, [ebp+var_B0]
008222F4 52 push    edx; right
008222F5 8d8500fdffff lea     eax, [ebp+source]
008222FB 50 push    eax; out
008222FC ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00822302 8bd0 mov     edx, eax; source
00822304 b9f0741801 mov     ecx, offset unk_11874F0; out
00822309 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0082230B c78568fcffffbc224500 mov     dword ptr [ebp+var_398], offset a000; "0.00"
00822315 c78560fcffff08000000 mov     [ebp+value], 8
0082231F 8d9560fcffff lea     edx, [ebp+value]; value
00822325 8d8de0fcffff lea     ecx, [ebp+first]; out
0082232B ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
0082232D c78578fcffff10270000 mov     dword ptr [ebp+var_388], 2710h
00822337 c78570fcffff02000000 mov     [ebp+right], 2
00822341 8d4da0 lea     ecx, [ebp+var_60]
00822344 51 push    ecx; left
00822345 8d9570fcffff lea     edx, [ebp+right]
0082234B 52 push    edx; right
0082234C 8d8500fdffff lea     eax, [ebp+source]
00822352 50 push    eax; out
00822353 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00822355 8bd0 mov     edx, eax; source
00822357 8d8df0fcffff lea     ecx, [ebp+help_file]; out
0082235D ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0082235F 6a01 push    1; first_week
00822361 6a01 push    1; first_day
00822363 8d8de0fcffff lea     ecx, [ebp+first]
00822369 51 push    ecx; format
0082236A 8d95f0fcffff lea     edx, [ebp+help_file]
00822370 52 push    edx; value
00822371 8d85d0fcffff lea     eax, [ebp+context]
00822377 50 push    eax; out
00822378 ff1590104000 call    ds:__imp_rtcVarFromFormatVar
0082237E 8d95d0fcffff lea     edx, [ebp+context]; source
00822384 8d4da0 lea     ecx, [ebp+var_60]; out
00822387 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00822389 8d8de0fcffff lea     ecx, [ebp+first]
0082238F 51 push    ecx
00822390 8d95f0fcffff lea     edx, [ebp+help_file]
00822396 52 push    edx
00822397 6a02 push    2; count
00822399 ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
0082239F 83c40c add     esp, 0Ch
008223A2 c78578fcffff713d0ad7 mov     dword ptr [ebp+var_388], 0D70A3D71h
008223AC c7857cfcffffff69f840 mov     dword ptr [ebp+var_388+4], 40F869FFh
008223B6 c78570fcffff05800000 mov     [ebp+right], 8005h
008223C0 8d45a0 lea     eax, [ebp+var_60]
008223C3 50 push    eax; left
008223C4 8d8d70fcffff lea     ecx, [ebp+right]
008223CA 51 push    ecx; right
008223CB ff1500104000 call    ds:__imp___vbaVarTstGt; MSVBVM60
008223D1 6685c0 test    ax, ax
008223D4 7455 jz      short loc_82242B
008223D6 c78578fcffff4c224500 mov     dword ptr [ebp+var_388], offset a00; "0.0"
008223E0 c78570fcffff08000000 mov     [ebp+right], 8
008223EA 8d9570fcffff lea     edx, [ebp+right]; value
008223F0 8d8d00fdffff lea     ecx, [ebp+source]; out
008223F6 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
008223F8 6a01 push    1; first_week
008223FA 6a01 push    1; first_day
008223FC 8d9500fdffff lea     edx, [ebp+source]
00822402 52 push    edx; format
00822403 8d45a0 lea     eax, [ebp+var_60]
00822406 50 push    eax; value
00822407 8d8df0fcffff lea     ecx, [ebp+help_file]
0082240D 51 push    ecx; out
0082240E ff1590104000 call    ds:__imp_rtcVarFromFormatVar
00822414 8d95f0fcffff lea     edx, [ebp+help_file]; source
0082241A 8d4da0 lea     ecx, [ebp+var_60]; out
0082241D ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0082241F 8d8d00fdffff lea     ecx, [ebp+source]; value
00822425 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
0082242B c78578fcffff7b14ae47 mov     dword ptr [ebp+var_388], 47AE147Bh
00822435 c7857cfcffffe17a843f mov     dword ptr [ebp+var_388+4], 3F847AE1h
0082243F c78570fcffff05800000 mov     [ebp+right], 8005h
00822449 8d55a0 lea     edx, [ebp+var_60]
0082244C 52 push    edx; left
0082244D 8d8570fcffff lea     eax, [ebp+right]
00822453 50 push    eax; right
00822454 ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
0082245A 6685c0 test    ax, ax
0082245D 0f846c010000 jz      loc_8225CF
00822463 c78558fcffff44934600 mov     dword ptr [ebp+var_3A8], offset off_469344
0082246D b808000000 mov     eax, 8
00822472 898550fcffff mov     [ebp+var_3B0], eax
00822478 c78568fcffffbc224500 mov     dword ptr [ebp+var_398], offset a000; "0.00"
00822482 898560fcffff mov     [ebp+value], eax
00822488 8d9560fcffff lea     edx, [ebp+value]; value
0082248E 8d8df0fcffff lea     ecx, [ebp+help_file]; out
00822494 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00822496 c78508fdffff7b14ae47 mov     [ebp+var_2F8], 47AE147Bh
008224A0 c7850cfdffffe17a843f mov     [ebp+var_2F4], 3F847AE1h
008224AA c78500fdffff05000000 mov     [ebp+source], 5
008224B4 6a01 push    1; first_week
008224B6 6a01 push    1; first_day
008224B8 8d8df0fcffff lea     ecx, [ebp+help_file]
008224BE 51 push    ecx; format
008224BF 8d9500fdffff lea     edx, [ebp+source]
008224C5 52 push    edx; value
008224C6 8d85e0fcffff lea     eax, [ebp+first]
008224CC 50 push    eax; out
008224CD ff1590104000 call    ds:__imp_rtcVarFromFormatVar
008224D3 8d8d50fcffff lea     ecx, [ebp+var_3B0]
008224D9 51 push    ecx; second
008224DA 8d95e0fcffff lea     edx, [ebp+first]
008224E0 52 push    edx; first
008224E1 8d85d0fcffff lea     eax, [ebp+context]
008224E7 50 push    eax; out
008224E8 ff15f0114000 call    ds:__imp___vbaVarCat; MSVBVM60
008224EE 8bd0 mov     edx, eax; source
008224F0 8d4d90 lea     ecx, [ebp+second]; out
008224F3 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
008224F5 8d8de0fcffff lea     ecx, [ebp+first]
008224FB 51 push    ecx
008224FC 8d95f0fcffff lea     edx, [ebp+help_file]
00822502 52 push    edx
00822503 8d8500fdffff lea     eax, [ebp+source]
00822509 50 push    eax
0082250A 6a03 push    3; count
0082250C ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
00822512 83c410 add     esp, 10h
00822515 b904000280 mov     ecx, 80020004h
0082251A 898dd8fcffff mov     [ebp+var_328], ecx
00822520 b80a000000 mov     eax, 0Ah
00822525 8985d0fcffff mov     [ebp+context], eax
0082252B 898de8fcffff mov     [ebp+var_318], ecx
00822531 8985e0fcffff mov     [ebp+first], eax
00822537 c78568fcffff14384500 mov     dword ptr [ebp+var_398], offset off_453814
00822541 c78560fcffff08000000 mov     [ebp+value], 8
0082254B 8d9560fcffff lea     edx, [ebp+value]; value
00822551 8d8df0fcffff lea     ecx, [ebp+help_file]; out
00822557 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00822559 c78578fcffffdc074500 mov     dword ptr [ebp+var_388], offset dword_4507DC
00822563 c78570fcffff08000000 mov     [ebp+right], 8
0082256D 8d8dd0fcffff lea     ecx, [ebp+context]
00822573 51 push    ecx; context
00822574 8d95e0fcffff lea     edx, [ebp+first]
0082257A 52 push    edx; help_file
0082257B 8d85f0fcffff lea     eax, [ebp+help_file]
00822581 50 push    eax; title
00822582 6a30 push    30h ; '0'; style
00822584 8d4d90 lea     ecx, [ebp+second]
00822587 51 push    ecx; second
00822588 8d9570fcffff lea     edx, [ebp+right]
0082258E 52 push    edx; first
0082258F 8d8500fdffff lea     eax, [ebp+source]
00822595 50 push    eax; out
00822596 ff15f0114000 call    ds:__imp___vbaVarCat; MSVBVM60
0082259C 50 push    eax; prompt
0082259D ff15dc104000 call    ds:__imp_rtcMsgBox
008225A3 8d8dd0fcffff lea     ecx, [ebp+context]
008225A9 51 push    ecx
008225AA 8d95e0fcffff lea     edx, [ebp+first]
008225B0 52 push    edx
008225B1 8d85f0fcffff lea     eax, [ebp+help_file]
008225B7 50 push    eax
008225B8 8d8d00fdffff lea     ecx, [ebp+source]
008225BE 51 push    ecx
008225BF 6a04 push    4; count
008225C1 ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
008225C7 83c414 add     esp, 14h
008225CA e97de5ffff jmp     loc_820B4C
008225CF c78578fcffffcdcccccc mov     dword ptr [ebp+var_388], 0CCCCCCCDh
008225D9 c7857cfcffff7f842e41 mov     dword ptr [ebp+var_388+4], 412E847Fh
008225E3 c78570fcffff05800000 mov     [ebp+right], 8005h
008225ED 8d55a0 lea     edx, [ebp+var_60]
008225F0 52 push    edx; left
008225F1 8d8570fcffff lea     eax, [ebp+right]
008225F7 50 push    eax; right
008225F8 ff1500104000 call    ds:__imp___vbaVarTstGt; MSVBVM60
008225FE 6685c0 test    ax, ax
00822601 744c jz      short loc_82264F
00822603 c78558fcffff48884600 mov     dword ptr [ebp+var_3A8], offset off_468848
0082260D b808000000 mov     eax, 8
00822612 898550fcffff mov     [ebp+var_3B0], eax
00822618 c78568fcffff4c224500 mov     dword ptr [ebp+var_398], offset a00; "0.0"
00822622 898560fcffff mov     [ebp+value], eax
00822628 8d9560fcffff lea     edx, [ebp+value]; value
0082262E 8d8df0fcffff lea     ecx, [ebp+help_file]; out
00822634 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00822636 c78508fdffffcdcccccc mov     [ebp+var_2F8], 0CCCCCCCDh
00822640 c7850cfdffff7f842e41 mov     [ebp+var_2F4], 412E847Fh
0082264A e95bfeffff jmp     loc_8224AA
0082264F c78578fcffffbc224500 mov     dword ptr [ebp+var_388], offset a000; "0.00"
00822659 c78570fcffff08000000 mov     [ebp+right], 8
00822663 8d9570fcffff lea     edx, [ebp+right]; value
00822669 8d8d00fdffff lea     ecx, [ebp+source]; out
0082266F ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00822671 6a01 push    1; first_week
00822673 6a01 push    1; first_day
00822675 8d9500fdffff lea     edx, [ebp+source]
0082267B 52 push    edx; format
0082267C 68f0741801 push    offset unk_11874F0; value
00822681 8d85f0fcffff lea     eax, [ebp+help_file]
00822687 50 push    eax; out
00822688 ff1590104000 call    ds:__imp_rtcVarFromFormatVar
0082268E 8d95f0fcffff lea     edx, [ebp+help_file]; source
00822694 b9f0741801 mov     ecx, offset unk_11874F0; out
00822699 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0082269B 8d8d00fdffff lea     ecx, [ebp+source]; value
008226A1 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
008226A7 c78578fcffff7b14ae47 mov     dword ptr [ebp+var_388], 47AE147Bh
008226B1 c7857cfcffffe17a843f mov     dword ptr [ebp+var_388+4], 3F847AE1h
008226BB c78570fcffff05800000 mov     [ebp+right], 8005h
008226C5 68f0741801 push    offset unk_11874F0; left
008226CA 8d8d70fcffff lea     ecx, [ebp+right]
008226D0 51 push    ecx; right
008226D1 ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
008226D7 6685c0 test    ax, ax
008226DA 744c jz      short loc_822728
008226DC c78558fcfffff4934600 mov     dword ptr [ebp+var_3A8], offset off_4693F4
008226E6 b808000000 mov     eax, 8
008226EB 898550fcffff mov     [ebp+var_3B0], eax
008226F1 c78568fcffffbc224500 mov     dword ptr [ebp+var_398], offset a000; "0.00"
008226FB 898560fcffff mov     [ebp+value], eax
00822701 8d9560fcffff lea     edx, [ebp+value]; value
00822707 8d8df0fcffff lea     ecx, [ebp+help_file]; out
0082270D ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
0082270F c78508fdffff7b14ae47 mov     [ebp+var_2F8], 47AE147Bh
00822719 c7850cfdffffe17a843f mov     [ebp+var_2F4], 3F847AE1h
00822723 e909120000 jmp     loc_823931
00822728 c78578fcffff713d0ad7 mov     dword ptr [ebp+var_388], 0D70A3D71h
00822732 c7857cfcffffff69f840 mov     dword ptr [ebp+var_388+4], 40F869FFh
0082273C c78570fcffff05800000 mov     [ebp+right], 8005h
00822746 68f0741801 push    offset unk_11874F0; left
0082274B 8d8570fcffff lea     eax, [ebp+right]
00822751 50 push    eax; right
00822752 ff1500104000 call    ds:__imp___vbaVarTstGt; MSVBVM60
00822758 6685c0 test    ax, ax
0082275B 740f jz      short loc_82276C
0082275D c78558fcffff54944600 mov     dword ptr [ebp+var_3A8], offset off_469454
00822767 e915010000 jmp     loc_822881
0082276C c78578fcffffbc224500 mov     dword ptr [ebp+var_388], offset a000; "0.00"
00822776 c78570fcffff08000000 mov     [ebp+right], 8
00822780 8d9570fcffff lea     edx, [ebp+right]; value
00822786 8d8d00fdffff lea     ecx, [ebp+source]; out
0082278C ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
0082278E 6a01 push    1; first_week
00822790 6a01 push    1; first_day
00822792 8d9500fdffff lea     edx, [ebp+source]
00822798 52 push    edx; format
00822799 8d85fcfdffff lea     eax, [ebp+var_204]
0082279F 50 push    eax; value
008227A0 8d8df0fcffff lea     ecx, [ebp+help_file]
008227A6 51 push    ecx; out
008227A7 ff1590104000 call    ds:__imp_rtcVarFromFormatVar
008227AD 8d95f0fcffff lea     edx, [ebp+help_file]; source
008227B3 8d8dfcfdffff lea     ecx, [ebp+var_204]; out
008227B9 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
008227BB 8d8d00fdffff lea     ecx, [ebp+source]; value
008227C1 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
008227C7 c78578fcffff00000000 mov     dword ptr [ebp+var_388], 0
008227D1 c78570fcffff02800000 mov     [ebp+right], 8002h
008227DB 8d95fcfdffff lea     edx, [ebp+var_204]
008227E1 52 push    edx; left
008227E2 8d8570fcffff lea     eax, [ebp+right]
008227E8 50 push    eax; right
008227E9 ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
008227EF 6685c0 test    ax, ax
008227F2 744c jz      short loc_822840
008227F4 c78558fcffffb8944600 mov     dword ptr [ebp+var_3A8], offset off_4694B8
008227FE b808000000 mov     eax, 8
00822803 898550fcffff mov     [ebp+var_3B0], eax
00822809 c78568fcffffbc224500 mov     dword ptr [ebp+var_398], offset a000; "0.00"
00822813 898560fcffff mov     [ebp+value], eax
00822819 8d9560fcffff lea     edx, [ebp+value]; value
0082281F 8d8df0fcffff lea     ecx, [ebp+help_file]; out
00822825 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00822827 c78508fdffff00000000 mov     [ebp+var_2F8], 0
00822831 c78500fdffff02000000 mov     [ebp+source], 2
0082283B e974fcffff jmp     loc_8224B4
00822840 c78578fcffff713d0ad7 mov     dword ptr [ebp+var_388], 0D70A3D71h
0082284A c7857cfcffffff69f840 mov     dword ptr [ebp+var_388+4], 40F869FFh
00822854 c78570fcffff05800000 mov     [ebp+right], 8005h
0082285E 8d95fcfdffff lea     edx, [ebp+var_204]
00822864 52 push    edx; left
00822865 8d8570fcffff lea     eax, [ebp+right]
0082286B 50 push    eax; right
0082286C ff1500104000 call    ds:__imp___vbaVarTstGt; MSVBVM60
00822872 6685c0 test    ax, ax
00822875 744c jz      short loc_8228C3
00822877 c78558fcffff14954600 mov     dword ptr [ebp+var_3A8], offset off_469514
00822881 b808000000 mov     eax, 8
00822886 898550fcffff mov     [ebp+var_3B0], eax
0082288C c78568fcffffbc224500 mov     dword ptr [ebp+var_398], offset a000; "0.00"
00822896 898560fcffff mov     [ebp+value], eax
0082289C 8d9560fcffff lea     edx, [ebp+value]; value
008228A2 8d8df0fcffff lea     ecx, [ebp+help_file]; out
008228A8 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
008228AA c78508fdffff713d0ad7 mov     [ebp+var_2F8], 0D70A3D71h
008228B4 c7850cfdffffff69f840 mov     [ebp+var_2F4], 40F869FFh
008228BE e9e7fbffff jmp     loc_8224AA
008228C3 8d951cffffff lea     edx, [ebp+var_E4]
008228C9 52 push    edx; left
008228CA 6860791801 push    offset unk_1187960; right
008228CF 8d8500fdffff lea     eax, [ebp+source]
008228D5 50 push    eax; out
008228D6 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
008228DC 8bd0 mov     edx, eax; source
008228DE 8d8d1cffffff lea     ecx, [ebp+var_E4]; out
008228E4 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
008228E6 c78578fcffffbc224500 mov     dword ptr [ebp+var_388], offset a000; "0.00"
008228F0 c78570fcffff08000000 mov     [ebp+right], 8
008228FA 8d9570fcffff lea     edx, [ebp+right]; value
00822900 8d8d00fdffff lea     ecx, [ebp+source]; out
00822906 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00822908 6a01 push    1; first_week
0082290A 6a01 push    1; first_day
0082290C 8d8d00fdffff lea     ecx, [ebp+source]
00822912 51 push    ecx; format
00822913 8d951cffffff lea     edx, [ebp+var_E4]
00822919 52 push    edx; value
0082291A 8d85f0fcffff lea     eax, [ebp+help_file]
00822920 50 push    eax; out
00822921 ff1590104000 call    ds:__imp_rtcVarFromFormatVar
00822927 8d95f0fcffff lea     edx, [ebp+help_file]; source
0082292D 8d8d1cffffff lea     ecx, [ebp+var_E4]; out
00822933 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00822935 8d8d00fdffff lea     ecx, [ebp+source]; value
0082293B ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
00822941 c78578fcffff7b14ae47 mov     dword ptr [ebp+var_388], 47AE147Bh
0082294B c7857cfcffffe17a843f mov     dword ptr [ebp+var_388+4], 3F847AE1h
00822955 c78570fcffff05800000 mov     [ebp+right], 8005h
0082295F 8d8d1cffffff lea     ecx, [ebp+var_E4]
00822965 51 push    ecx; left
00822966 8d9570fcffff lea     edx, [ebp+right]
0082296C 52 push    edx; right
0082296D ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
00822973 6685c0 test    ax, ax
00822976 0f846c010000 jz      loc_822AE8
0082297C c78558fcffffa09a4600 mov     dword ptr [ebp+var_3A8], offset off_469AA0
00822986 b808000000 mov     eax, 8
0082298B 898550fcffff mov     [ebp+var_3B0], eax
00822991 c78568fcffffbc224500 mov     dword ptr [ebp+var_398], offset a000; "0.00"
0082299B 898560fcffff mov     [ebp+value], eax
008229A1 8d9560fcffff lea     edx, [ebp+value]; value
008229A7 8d8df0fcffff lea     ecx, [ebp+help_file]; out
008229AD ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
008229AF c78508fdffff7b14ae47 mov     [ebp+var_2F8], 47AE147Bh
008229B9 c7850cfdffffe17a843f mov     [ebp+var_2F4], 3F847AE1h
008229C3 c78500fdffff05000000 mov     [ebp+source], 5
008229CD 6a01 push    1; first_week
008229CF 6a01 push    1; first_day
008229D1 8d85f0fcffff lea     eax, [ebp+help_file]
008229D7 50 push    eax; format
008229D8 8d8d00fdffff lea     ecx, [ebp+source]
008229DE 51 push    ecx; value
008229DF 8d95e0fcffff lea     edx, [ebp+first]
008229E5 52 push    edx; out
008229E6 ff1590104000 call    ds:__imp_rtcVarFromFormatVar
008229EC 8d8550fcffff lea     eax, [ebp+var_3B0]
008229F2 50 push    eax; second
008229F3 8d8de0fcffff lea     ecx, [ebp+first]
008229F9 51 push    ecx; first
008229FA 8d95d0fcffff lea     edx, [ebp+context]
00822A00 52 push    edx; out
00822A01 ff15f0114000 call    ds:__imp___vbaVarCat; MSVBVM60
00822A07 8bd0 mov     edx, eax; source
00822A09 8d4d90 lea     ecx, [ebp+second]; out
00822A0C ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00822A0E 8d85e0fcffff lea     eax, [ebp+first]
00822A14 50 push    eax
00822A15 8d8df0fcffff lea     ecx, [ebp+help_file]
00822A1B 51 push    ecx
00822A1C 8d9500fdffff lea     edx, [ebp+source]
00822A22 52 push    edx
00822A23 6a03 push    3; count
00822A25 ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
00822A2B 83c410 add     esp, 10h
00822A2E b904000280 mov     ecx, 80020004h
00822A33 898dd8fcffff mov     [ebp+var_328], ecx
00822A39 b80a000000 mov     eax, 0Ah
00822A3E 8985d0fcffff mov     [ebp+context], eax
00822A44 898de8fcffff mov     [ebp+var_318], ecx
00822A4A 8985e0fcffff mov     [ebp+first], eax
00822A50 c78568fcffff14384500 mov     dword ptr [ebp+var_398], offset off_453814
00822A5A c78560fcffff08000000 mov     [ebp+value], 8
00822A64 8d9560fcffff lea     edx, [ebp+value]; value
00822A6A 8d8df0fcffff lea     ecx, [ebp+help_file]; out
00822A70 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00822A72 c78578fcffffdc074500 mov     dword ptr [ebp+var_388], offset dword_4507DC
00822A7C c78570fcffff08000000 mov     [ebp+right], 8
00822A86 8d85d0fcffff lea     eax, [ebp+context]
00822A8C 50 push    eax; context
00822A8D 8d8de0fcffff lea     ecx, [ebp+first]
00822A93 51 push    ecx; help_file
00822A94 8d95f0fcffff lea     edx, [ebp+help_file]
00822A9A 52 push    edx; title
00822A9B 6a30 push    30h ; '0'; style
00822A9D 8d4590 lea     eax, [ebp+second]
00822AA0 50 push    eax; second
00822AA1 8d8d70fcffff lea     ecx, [ebp+right]
00822AA7 51 push    ecx; first
00822AA8 8d9500fdffff lea     edx, [ebp+source]
00822AAE 52 push    edx; out
00822AAF ff15f0114000 call    ds:__imp___vbaVarCat; MSVBVM60
00822AB5 50 push    eax; prompt
00822AB6 ff15dc104000 call    ds:__imp_rtcMsgBox
00822ABC 8d85d0fcffff lea     eax, [ebp+context]
00822AC2 50 push    eax
00822AC3 8d8de0fcffff lea     ecx, [ebp+first]
00822AC9 51 push    ecx
00822ACA 8d95f0fcffff lea     edx, [ebp+help_file]
00822AD0 52 push    edx
00822AD1 8d8500fdffff lea     eax, [ebp+source]
00822AD7 50 push    eax
00822AD8 6a04 push    4; count
00822ADA ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
00822AE0 83c414 add     esp, 14h
00822AE3 e964e0ffff jmp     loc_820B4C
00822AE8 c78578fcffff713d0ad7 mov     dword ptr [ebp+var_388], 0D70A3D71h
00822AF2 c7857cfcffffff69f840 mov     dword ptr [ebp+var_388+4], 40F869FFh
00822AFC c78570fcffff05800000 mov     [ebp+right], 8005h
00822B06 8d8d1cffffff lea     ecx, [ebp+var_E4]
00822B0C 51 push    ecx; left
00822B0D 8d9570fcffff lea     edx, [ebp+right]
00822B13 52 push    edx; right
00822B14 ff1500104000 call    ds:__imp___vbaVarTstGt; MSVBVM60
00822B1A 6685c0 test    ax, ax
00822B1D 740f jz      short loc_822B2E
00822B1F c78558fcfffffc9a4600 mov     dword ptr [ebp+var_3A8], offset off_469AFC
00822B29 e9a3020000 jmp     loc_822DD1
00822B2E 8d8d1cfdffff lea     ecx, [ebp+var_2E4]
00822B34 51 push    ecx; left
00822B35 6860791801 push    offset unk_1187960; right
00822B3A 8d9500fdffff lea     edx, [ebp+source]
00822B40 52 push    edx; out
00822B41 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00822B43 50 push    eax; left
00822B44 6804771801 push    offset unk_1187704; right
00822B49 8d85f0fcffff lea     eax, [ebp+help_file]
00822B4F 50 push    eax; out
00822B50 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00822B52 8bd0 mov     edx, eax; source
00822B54 8d8d1cfdffff lea     ecx, [ebp+var_2E4]; out
00822B5A ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00822B5C c78578fcfffff0324500 mov     dword ptr [ebp+var_388], offset a000e00; "0.00E+00"
00822B66 c78570fcffff08000000 mov     [ebp+right], 8
00822B70 8d9570fcffff lea     edx, [ebp+right]; value
00822B76 8d8d00fdffff lea     ecx, [ebp+source]; out
00822B7C ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00822B7E 6a01 push    1; first_week
00822B80 6a01 push    1; first_day
00822B82 8d8d00fdffff lea     ecx, [ebp+source]
00822B88 51 push    ecx; format
00822B89 8d951cfdffff lea     edx, [ebp+var_2E4]
00822B8F 52 push    edx; value
00822B90 8d85f0fcffff lea     eax, [ebp+help_file]
00822B96 50 push    eax; out
00822B97 ff1590104000 call    ds:__imp_rtcVarFromFormatVar
00822B9D 8d95f0fcffff lea     edx, [ebp+help_file]; source
00822BA3 8d8d1cfdffff lea     ecx, [ebp+var_2E4]; out
00822BA9 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00822BAB 8d8d00fdffff lea     ecx, [ebp+source]; value
00822BB1 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
00822BB7 c78578fcffff73a4c732 mov     dword ptr [ebp+var_388], 32C7A473h
00822BC1 c7857cfcffffc3d9952b mov     dword ptr [ebp+var_388+4], 2B95D9C3h
00822BCB c78570fcffff05800000 mov     [ebp+right], 8005h
00822BD5 8d8d1cfdffff lea     ecx, [ebp+var_2E4]
00822BDB 51 push    ecx; left
00822BDC 8d9570fcffff lea     edx, [ebp+right]
00822BE2 52 push    edx; right
00822BE3 ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
00822BE9 6685c0 test    ax, ax
00822BEC 744c jz      short loc_822C3A
00822BEE c78558fcffff8c9b4600 mov     dword ptr [ebp+var_3A8], offset off_469B8C
00822BF8 b808000000 mov     eax, 8
00822BFD 898550fcffff mov     [ebp+var_3B0], eax
00822C03 c78568fcfffff0324500 mov     dword ptr [ebp+var_398], offset a000e00; "0.00E+00"
00822C0D 898560fcffff mov     [ebp+value], eax
00822C13 8d9560fcffff lea     edx, [ebp+value]; value
00822C19 8d8df0fcffff lea     ecx, [ebp+help_file]; out
00822C1F ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00822C21 c78508fdffff73a4c732 mov     [ebp+var_2F8], 32C7A473h
00822C2B c7850cfdffffc3d9952b mov     [ebp+var_2F4], 2B95D9C3h
00822C35 e989fdffff jmp     loc_8229C3
00822C3A c78578fcffffa1513da3 mov     dword ptr [ebp+var_388], 0A33D51A1h
00822C44 c7857cfcfffffe44b254 mov     dword ptr [ebp+var_388+4], 54B244FEh
00822C4E c78570fcffff05800000 mov     [ebp+right], 8005h
00822C58 8d8d1cfdffff lea     ecx, [ebp+var_2E4]
00822C5E 51 push    ecx; left
00822C5F 8d9570fcffff lea     edx, [ebp+right]
00822C65 52 push    edx; right
00822C66 ff1500104000 call    ds:__imp___vbaVarTstGt; MSVBVM60
00822C6C 6685c0 test    ax, ax
00822C6F 744c jz      short loc_822CBD
00822C71 c78558fcffffec9b4600 mov     dword ptr [ebp+var_3A8], offset off_469BEC
00822C7B b808000000 mov     eax, 8
00822C80 898550fcffff mov     [ebp+var_3B0], eax
00822C86 c78568fcfffff0324500 mov     dword ptr [ebp+var_398], offset a000e00; "0.00E+00"
00822C90 898560fcffff mov     [ebp+value], eax
00822C96 8d9560fcffff lea     edx, [ebp+value]; value
00822C9C 8d8df0fcffff lea     ecx, [ebp+help_file]; out
00822CA2 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00822CA4 c78508fdffffa1513da3 mov     [ebp+var_2F8], 0A33D51A1h
00822CAE c7850cfdfffffe44b254 mov     [ebp+var_2F4], 54B244FEh
00822CB8 e906fdffff jmp     loc_8229C3
00822CBD 8d8d8cfdffff lea     ecx, [ebp+var_274]
00822CC3 51 push    ecx; left
00822CC4 6860791801 push    offset unk_1187960; left
00822CC9 6804771801 push    offset unk_1187704; right
00822CCE 8d9500fdffff lea     edx, [ebp+source]
00822CD4 52 push    edx; out
00822CD5 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00822CD7 50 push    eax; right
00822CD8 8d85f0fcffff lea     eax, [ebp+help_file]
00822CDE 50 push    eax; out
00822CDF ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00822CE5 8bd0 mov     edx, eax; source
00822CE7 8d8d8cfdffff lea     ecx, [ebp+var_274]; out
00822CED ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00822CEF c78578fcffffbc224500 mov     dword ptr [ebp+var_388], offset a000; "0.00"
00822CF9 c78570fcffff08000000 mov     [ebp+right], 8
00822D03 8d9570fcffff lea     edx, [ebp+right]; value
00822D09 8d8d00fdffff lea     ecx, [ebp+source]; out
00822D0F ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00822D11 6a01 push    1; first_week
00822D13 6a01 push    1; first_day
00822D15 8d8d00fdffff lea     ecx, [ebp+source]
00822D1B 51 push    ecx; format
00822D1C 8d958cfdffff lea     edx, [ebp+var_274]
00822D22 52 push    edx; value
00822D23 8d85f0fcffff lea     eax, [ebp+help_file]
00822D29 50 push    eax; out
00822D2A ff1590104000 call    ds:__imp_rtcVarFromFormatVar
00822D30 8d95f0fcffff lea     edx, [ebp+help_file]; source
00822D36 8d8d8cfdffff lea     ecx, [ebp+var_274]; out
00822D3C ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00822D3E 8d8d00fdffff lea     ecx, [ebp+source]; value
00822D44 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
00822D4A c78578fcffff7b14ae47 mov     dword ptr [ebp+var_388], 47AE147Bh
00822D54 c7857cfcffffe17a843f mov     dword ptr [ebp+var_388+4], 3F847AE1h
00822D5E c78570fcffff05800000 mov     [ebp+right], 8005h
00822D68 8d8d8cfdffff lea     ecx, [ebp+var_274]
00822D6E 51 push    ecx; left
00822D6F 8d9570fcffff lea     edx, [ebp+right]
00822D75 52 push    edx; right
00822D76 ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
00822D7C 6685c0 test    ax, ax
00822D7F 740f jz      short loc_822D90
00822D81 c78558fcffff509c4600 mov     dword ptr [ebp+var_3A8], offset off_469C50
00822D8B e9f6fbffff jmp     loc_822986
00822D90 c78578fcffff713d0ad7 mov     dword ptr [ebp+var_388], 0D70A3D71h
00822D9A c7857cfcffffff69f840 mov     dword ptr [ebp+var_388+4], 40F869FFh
00822DA4 c78570fcffff05800000 mov     [ebp+right], 8005h
00822DAE 8d8d8cfdffff lea     ecx, [ebp+var_274]
00822DB4 51 push    ecx; left
00822DB5 8d9570fcffff lea     edx, [ebp+right]
00822DBB 52 push    edx; right
00822DBC ff1500104000 call    ds:__imp___vbaVarTstGt; MSVBVM60
00822DC2 6685c0 test    ax, ax
00822DC5 744c jz      short loc_822E13
00822DC7 c78558fcffffb09c4600 mov     dword ptr [ebp+var_3A8], offset off_469CB0
00822DD1 b808000000 mov     eax, 8
00822DD6 898550fcffff mov     [ebp+var_3B0], eax
00822DDC c78568fcffffbc224500 mov     dword ptr [ebp+var_398], offset a000; "0.00"
00822DE6 898560fcffff mov     [ebp+value], eax
00822DEC 8d9560fcffff lea     edx, [ebp+value]; value
00822DF2 8d8df0fcffff lea     ecx, [ebp+help_file]; out
00822DF8 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00822DFA c78508fdffff713d0ad7 mov     [ebp+var_2F8], 0D70A3D71h
00822E04 c7850cfdffffff69f840 mov     [ebp+var_2F4], 40F869FFh
00822E0E e9b0fbffff jmp     loc_8229C3
00822E13 8d8d6cfdffff lea     ecx, [ebp+var_294]
00822E19 51 push    ecx; left
00822E1A 6860791801 push    offset unk_1187960; left
00822E1F 6804771801 push    offset unk_1187704; right
00822E24 8d9500fdffff lea     edx, [ebp+source]
00822E2A 52 push    edx; out
00822E2B ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00822E2D 50 push    eax; right
00822E2E 8d85f0fcffff lea     eax, [ebp+help_file]
00822E34 50 push    eax; out
00822E35 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00822E3B 8bd0 mov     edx, eax; source
00822E3D 8d8d6cfdffff lea     ecx, [ebp+var_294]; out
00822E43 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00822E45 c78568fcffffbc224500 mov     dword ptr [ebp+var_398], offset a000; "0.00"
00822E4F c78560fcffff08000000 mov     [ebp+value], 8
00822E59 8d9560fcffff lea     edx, [ebp+value]; value
00822E5F 8d8de0fcffff lea     ecx, [ebp+first]; out
00822E65 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00822E67 c78578fcffffe8030000 mov     dword ptr [ebp+var_388], 3E8h
00822E71 c78570fcffff02000000 mov     [ebp+right], 2
00822E7B 8d8d6cfdffff lea     ecx, [ebp+var_294]
00822E81 51 push    ecx; left
00822E82 8d9570fcffff lea     edx, [ebp+right]
00822E88 52 push    edx; right
00822E89 8d8500fdffff lea     eax, [ebp+source]
00822E8F 50 push    eax; out
00822E90 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00822E92 8bd0 mov     edx, eax; source
00822E94 8d8df0fcffff lea     ecx, [ebp+help_file]; out
00822E9A ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00822E9C 6a01 push    1; first_week
00822E9E 6a01 push    1; first_day
00822EA0 8d8de0fcffff lea     ecx, [ebp+first]
00822EA6 51 push    ecx; format
00822EA7 8d95f0fcffff lea     edx, [ebp+help_file]
00822EAD 52 push    edx; value
00822EAE 8d85d0fcffff lea     eax, [ebp+context]
00822EB4 50 push    eax; out
00822EB5 ff1590104000 call    ds:__imp_rtcVarFromFormatVar
00822EBB 8d95d0fcffff lea     edx, [ebp+context]; source
00822EC1 8d8d6cfdffff lea     ecx, [ebp+var_294]; out
00822EC7 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00822EC9 8d8de0fcffff lea     ecx, [ebp+first]
00822ECF 51 push    ecx
00822ED0 8d95f0fcffff lea     edx, [ebp+help_file]
00822ED6 52 push    edx
00822ED7 6a02 push    2; count
00822ED9 ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
00822EDF 83c40c add     esp, 0Ch
00822EE2 c78578fcffff7b14ae47 mov     dword ptr [ebp+var_388], 47AE147Bh
00822EEC c7857cfcffffe17a843f mov     dword ptr [ebp+var_388+4], 3F847AE1h
00822EF6 c78570fcffff05800000 mov     [ebp+right], 8005h
00822F00 8d856cfdffff lea     eax, [ebp+var_294]
00822F06 50 push    eax; left
00822F07 8d8d70fcffff lea     ecx, [ebp+right]
00822F0D 51 push    ecx; right
00822F0E ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
00822F14 6685c0 test    ax, ax
00822F17 740f jz      short loc_822F28
00822F19 c78558fcffff149d4600 mov     dword ptr [ebp+var_3A8], offset off_469D14
00822F23 e9bef7ffff jmp     loc_8226E6
00822F28 c78578fcffff713d0ad7 mov     dword ptr [ebp+var_388], 0D70A3D71h
00822F32 c7857cfcffffff69f840 mov     dword ptr [ebp+var_388+4], 40F869FFh
00822F3C c78570fcffff05800000 mov     [ebp+right], 8005h
00822F46 8d856cfdffff lea     eax, [ebp+var_294]
00822F4C 50 push    eax; left
00822F4D 8d8d70fcffff lea     ecx, [ebp+right]
00822F53 51 push    ecx; right
00822F54 ff1500104000 call    ds:__imp___vbaVarTstGt; MSVBVM60
00822F5A 6685c0 test    ax, ax
00822F5D 740f jz      short loc_822F6E
00822F5F c78558fcffff789d4600 mov     dword ptr [ebp+var_3A8], offset off_469D78
00822F69 e986090000 jmp     loc_8238F4
00822F6E c78568fcffffbc224500 mov     dword ptr [ebp+var_398], offset a000; "0.00"
00822F78 c78560fcffff08000000 mov     [ebp+value], 8
00822F82 8d9560fcffff lea     edx, [ebp+value]; value
00822F88 8d8de0fcffff lea     ecx, [ebp+first]; out
00822F8E ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00822F90 6800001840 push    40180000h
00822F95 6a00 push    0; exponent
00822F97 6800002440 push    40240000h
00822F9C 6a00 push    0; base
00822F9E ff1548124000 call    ds:__imp___vbaPowerR8; MSVBVM60
00822FA4 dd9d78fcffff fstp    [ebp+var_388]
00822FAA c78570fcffff05000000 mov     [ebp+right], 5
00822FB4 8d85ccfeffff lea     eax, [ebp+var_134]
00822FBA 50 push    eax; left
00822FBB 8d8d70fcffff lea     ecx, [ebp+right]
00822FC1 51 push    ecx; right
00822FC2 8d9500fdffff lea     edx, [ebp+source]
00822FC8 52 push    edx; out
00822FC9 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00822FCB 8bd0 mov     edx, eax; source
00822FCD 8d8df0fcffff lea     ecx, [ebp+help_file]; out
00822FD3 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00822FD5 6a01 push    1; first_week
00822FD7 6a01 push    1; first_day
00822FD9 8d85e0fcffff lea     eax, [ebp+first]
00822FDF 50 push    eax; format
00822FE0 8d8df0fcffff lea     ecx, [ebp+help_file]
00822FE6 51 push    ecx; value
00822FE7 8d95d0fcffff lea     edx, [ebp+context]
00822FED 52 push    edx; out
00822FEE ff1590104000 call    ds:__imp_rtcVarFromFormatVar
00822FF4 8d95d0fcffff lea     edx, [ebp+context]; source
00822FFA 8d8dccfeffff lea     ecx, [ebp+var_134]; out
00823000 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00823002 8d85e0fcffff lea     eax, [ebp+first]
00823008 50 push    eax
00823009 8d8df0fcffff lea     ecx, [ebp+help_file]
0082300F 51 push    ecx
00823010 6a02 push    2; count
00823012 ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
00823018 83c40c add     esp, 0Ch
0082301B c78578fcffff713d0ad7 mov     dword ptr [ebp+var_388], 0D70A3D71h
00823025 c7857cfcffffff69f840 mov     dword ptr [ebp+var_388+4], 40F869FFh
0082302F c78570fcffff05800000 mov     [ebp+right], 8005h
00823039 8d95ccfeffff lea     edx, [ebp+var_134]
0082303F 52 push    edx; left
00823040 8d8570fcffff lea     eax, [ebp+right]
00823046 50 push    eax; right
00823047 ff1500104000 call    ds:__imp___vbaVarTstGt; MSVBVM60
0082304D 6685c0 test    ax, ax
00823050 745b jz      short loc_8230AD
00823052 c78578fcffff4c224500 mov     dword ptr [ebp+var_388], offset a00; "0.0"
0082305C c78570fcffff08000000 mov     [ebp+right], 8
00823066 8d9570fcffff lea     edx, [ebp+right]; value
0082306C 8d8d00fdffff lea     ecx, [ebp+source]; out
00823072 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00823074 6a01 push    1; first_week
00823076 6a01 push    1; first_day
00823078 8d8d00fdffff lea     ecx, [ebp+source]
0082307E 51 push    ecx; format
0082307F 8d95ccfeffff lea     edx, [ebp+var_134]
00823085 52 push    edx; value
00823086 8d85f0fcffff lea     eax, [ebp+help_file]
0082308C 50 push    eax; out
0082308D ff1590104000 call    ds:__imp_rtcVarFromFormatVar
00823093 8d95f0fcffff lea     edx, [ebp+help_file]; source
00823099 8d8dccfeffff lea     ecx, [ebp+var_134]; out
0082309F ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
008230A1 8d8d00fdffff lea     ecx, [ebp+source]; value
008230A7 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
008230AD c78578fcffff7b14ae47 mov     dword ptr [ebp+var_388], 47AE147Bh
008230B7 c7857cfcffffe17a843f mov     dword ptr [ebp+var_388+4], 3F847AE1h
008230C1 c78570fcffff05800000 mov     [ebp+right], 8005h
008230CB 8d8dccfeffff lea     ecx, [ebp+var_134]
008230D1 51 push    ecx; left
008230D2 8d9570fcffff lea     edx, [ebp+right]
008230D8 52 push    edx; right
008230D9 ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
008230DF 6685c0 test    ax, ax
008230E2 0f8480000000 jz      loc_823168
008230E8 c78568fcffffbc224500 mov     dword ptr [ebp+var_398], offset a000; "0.00"
008230F2 c78560fcffff08000000 mov     [ebp+value], 8
008230FC 8d9560fcffff lea     edx, [ebp+value]; value
00823102 8d8df0fcffff lea     ecx, [ebp+help_file]; out
00823108 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
0082310A c78508fdffff7b14ae47 mov     [ebp+var_2F8], 47AE147Bh
00823114 c7850cfdffffe17a843f mov     [ebp+var_2F4], 3F847AE1h
0082311E c78500fdffff05000000 mov     [ebp+source], 5
00823128 6a01 push    1; first_week
0082312A 6a01 push    1; first_day
0082312C 8d85f0fcffff lea     eax, [ebp+help_file]
00823132 50 push    eax; format
00823133 8d8d00fdffff lea     ecx, [ebp+source]
00823139 51 push    ecx; value
0082313A 8d95e0fcffff lea     edx, [ebp+first]
00823140 52 push    edx; out
00823141 ff1590104000 call    ds:__imp_rtcVarFromFormatVar
00823147 8d95e0fcffff lea     edx, [ebp+first]; source
0082314D 8d8dccfeffff lea     ecx, [ebp+var_134]; out
00823153 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00823155 8d85f0fcffff lea     eax, [ebp+help_file]
0082315B 50 push    eax
0082315C 8d8d00fdffff lea     ecx, [ebp+source]
00823162 51 push    ecx
00823163 e9b6000000 jmp     loc_82321E
00823168 c78578fcffffcdcccccc mov     dword ptr [ebp+var_388], 0CCCCCCCDh
00823172 c7857cfcffff7f842e41 mov     dword ptr [ebp+var_388+4], 412E847Fh
0082317C c78570fcffff05800000 mov     [ebp+right], 8005h
00823186 8d95ccfeffff lea     edx, [ebp+var_134]
0082318C 52 push    edx; left
0082318D 8d8570fcffff lea     eax, [ebp+right]
00823193 50 push    eax; right
00823194 ff1500104000 call    ds:__imp___vbaVarTstGt; MSVBVM60
0082319A 6685c0 test    ax, ax
0082319D 0f8486000000 jz      loc_823229
008231A3 c78568fcffff4c224500 mov     dword ptr [ebp+var_398], offset a00; "0.0"
008231AD c78560fcffff08000000 mov     [ebp+value], 8
008231B7 8d9560fcffff lea     edx, [ebp+value]; value
008231BD 8d8df0fcffff lea     ecx, [ebp+help_file]; out
008231C3 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
008231C5 c78508fdffffcdcccccc mov     [ebp+var_2F8], 0CCCCCCCDh
008231CF c7850cfdffff7f842e41 mov     [ebp+var_2F4], 412E847Fh
008231D9 c78500fdffff05000000 mov     [ebp+source], 5
008231E3 6a01 push    1; first_week
008231E5 6a01 push    1; first_day
008231E7 8d8df0fcffff lea     ecx, [ebp+help_file]
008231ED 51 push    ecx; format
008231EE 8d9500fdffff lea     edx, [ebp+source]
008231F4 52 push    edx; value
008231F5 8d85e0fcffff lea     eax, [ebp+first]
008231FB 50 push    eax; out
008231FC ff1590104000 call    ds:__imp_rtcVarFromFormatVar
00823202 8d95e0fcffff lea     edx, [ebp+first]; source
00823208 8d8dccfeffff lea     ecx, [ebp+var_134]; out
0082320E ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00823210 8d8df0fcffff lea     ecx, [ebp+help_file]
00823216 51 push    ecx
00823217 8d9500fdffff lea     edx, [ebp+source]
0082321D 52 push    edx
0082321E 6a02 push    2; count
00823220 ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
00823226 83c40c add     esp, 0Ch
00823229 c78578fcffffe8030000 mov     dword ptr [ebp+var_388], 3E8h
00823233 c78570fcffff02000000 mov     [ebp+right], 2
0082323D 8d8560ffffff lea     eax, [ebp+var_A0]
00823243 50 push    eax; left
00823244 8d8d70fcffff lea     ecx, [ebp+right]
0082324A 51 push    ecx; right
0082324B 8d9500fdffff lea     edx, [ebp+source]
00823251 52 push    edx; out
00823252 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00823254 8bd0 mov     edx, eax; source
00823256 8d8d60ffffff lea     ecx, [ebp+var_A0]; out
0082325C ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0082325E c78528fcffffbc224500 mov     [ebp+var_3D8], offset a000; "0.00"
00823268 c78520fcffff08000000 mov     [ebp+var_3E0], 8
00823272 8d9520fcffff lea     edx, [ebp+var_3E0]; value
00823278 8d8d90fcffff lea     ecx, [ebp+format]; out
0082327E ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00823280 c78578fcffffa00f0000 mov     dword ptr [ebp+var_388], 0FA0h
0082328A b802000000 mov     eax, 2
0082328F 898570fcffff mov     [ebp+right], eax
00823295 8b0d60771801 mov     ecx, dword ptr base
0082329B 8b1564771801 mov     edx, dword ptr base+4
008232A1 898d68fcffff mov     dword ptr [ebp+var_398], ecx
008232A7 89956cfcffff mov     dword ptr [ebp+var_398+4], edx
008232AD b905000000 mov     ecx, 5
008232B2 898d60fcffff mov     [ebp+value], ecx
008232B8 dd05d0144000 fld     ds:dbl_4014D0
008232BE 833d0070180100 cmp     dword_1187000, 0
008232C5 7508 jnz     short loc_8232CF
008232C7 dc35b0154000 fdiv    ds:dbl_4015B0
008232CD eb11 jmp     short loc_8232E0
008232CF ff35b4154000 push    dword ptr ds:dbl_4015B0+4
008232D5 ff35b0154000 push    dword ptr ds:dbl_4015B0; denominator
008232DB e8c43ebfff call    _adj_fdiv_m64
008232E0 dd9d58fcffff fstp    [ebp+var_3A8]
008232E6 898d50fcffff mov     [ebp+var_3B0], ecx
008232EC b964000000 mov     ecx, 64h ; 'd'
008232F1 898d48fcffff mov     [ebp+var_3B8], ecx
008232F7 898540fcffff mov     [ebp+var_3C0], eax
008232FD 898d38fcffff mov     dword ptr [ebp+var_3C8], ecx
00823303 898530fcffff mov     [ebp+var_3D0], eax
00823309 8d8560ffffff lea     eax, [ebp+var_A0]
0082330F 50 push    eax; left
00823310 8d8d70fcffff lea     ecx, [ebp+right]
00823316 51 push    ecx; right
00823317 8d9500fdffff lea     edx, [ebp+source]
0082331D 52 push    edx; out
0082331E ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00823320 50 push    eax; left
00823321 8d8560fcffff lea     eax, [ebp+value]
00823327 50 push    eax; right
00823328 8d8df0fcffff lea     ecx, [ebp+help_file]
0082332E 51 push    ecx; out
0082332F ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00823335 50 push    eax; left
00823336 8d9550fcffff lea     edx, [ebp+var_3B0]
0082333C 52 push    edx; right
0082333D 8d85e0fcffff lea     eax, [ebp+first]
00823343 50 push    eax; out
00823344 ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
0082334A 50 push    eax; left
0082334B 8d8d40fcffff lea     ecx, [ebp+var_3C0]
00823351 51 push    ecx; right
00823352 8d95d0fcffff lea     edx, [ebp+context]
00823358 52 push    edx; out
00823359 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
0082335B 50 push    eax; value
0082335C 8d85c0fcffff lea     eax, [ebp+var_340]
00823362 50 push    eax; out
00823363 ff1520124000 call    ds:__imp___vbaVarInt; MSVBVM60
00823369 50 push    eax; left
0082336A 8d8d30fcffff lea     ecx, [ebp+var_3D0]
00823370 51 push    ecx; right
00823371 8d95b0fcffff lea     edx, [ebp+var_350]
00823377 52 push    edx; out
00823378 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
0082337E 8bd0 mov     edx, eax; source
00823380 8d8da0fcffff lea     ecx, [ebp+var_360]; out
00823386 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00823388 6a01 push    1; first_week
0082338A 6a01 push    1; first_day
0082338C 8d8590fcffff lea     eax, [ebp+format]
00823392 50 push    eax; format
00823393 8d8da0fcffff lea     ecx, [ebp+var_360]
00823399 51 push    ecx; value
0082339A 8d9580fcffff lea     edx, [ebp+var_380]
008233A0 52 push    edx; out
008233A1 ff1590104000 call    ds:__imp_rtcVarFromFormatVar
008233A7 8d9580fcffff lea     edx, [ebp+var_380]; source
008233AD 8d8d5cfeffff lea     ecx, [ebp+var_1A4]; out
008233B3 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
008233B5 8d8590fcffff lea     eax, [ebp+format]
008233BB 50 push    eax
008233BC 8d8da0fcffff lea     ecx, [ebp+var_360]
008233C2 51 push    ecx
008233C3 6a02 push    2; count
008233C5 ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
008233CB 83c40c add     esp, 0Ch
008233CE c78538fcffffbc224500 mov     dword ptr [ebp+var_3C8], offset a000; "0.00"
008233D8 c78530fcffff08000000 mov     [ebp+var_3D0], 8
008233E2 8d9530fcffff lea     edx, [ebp+var_3D0]; value
008233E8 8d8d90fcffff lea     ecx, [ebp+format]; out
008233EE ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
008233F0 c78578fcffffe8030000 mov     dword ptr [ebp+var_388], 3E8h
008233FA c78570fcffff02000000 mov     [ebp+right], 2
00823404 6800001040 push    40100000h
00823409 6a00 push    0; exponent
0082340B 6800002440 push    40240000h
00823410 6a00 push    0; base
00823412 ff1548124000 call    ds:__imp___vbaPowerR8; MSVBVM60
00823418 dd9d68fcffff fstp    [ebp+var_398]
0082341E c78560fcffff05000000 mov     [ebp+value], 5
00823428 b964000000 mov     ecx, 64h ; 'd'
0082342D 898d58fcffff mov     dword ptr [ebp+var_3A8], ecx
00823433 b802000000 mov     eax, 2
00823438 898550fcffff mov     [ebp+var_3B0], eax
0082343E 898d48fcffff mov     [ebp+var_3B8], ecx
00823444 898540fcffff mov     [ebp+var_3C0], eax
0082344A 8d9560ffffff lea     edx, [ebp+var_A0]
00823450 52 push    edx; left
00823451 8d8570fcffff lea     eax, [ebp+right]
00823457 50 push    eax; right
00823458 8d8d00fdffff lea     ecx, [ebp+source]
0082345E 51 push    ecx; out
0082345F ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00823461 50 push    eax; left
00823462 8d95ecfeffff lea     edx, [ebp+raw_slot_0]
00823468 52 push    edx; left
00823469 8d8560fcffff lea     eax, [ebp+value]
0082346F 50 push    eax; right
00823470 8d8df0fcffff lea     ecx, [ebp+help_file]
00823476 51 push    ecx; out
00823477 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00823479 50 push    eax; right
0082347A 8d95e0fcffff lea     edx, [ebp+first]
00823480 52 push    edx; out
00823481 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
00823487 50 push    eax; left
00823488 8d8550fcffff lea     eax, [ebp+var_3B0]
0082348E 50 push    eax; right
0082348F 8d8dd0fcffff lea     ecx, [ebp+context]
00823495 51 push    ecx; out
00823496 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00823498 50 push    eax; value
00823499 8d95c0fcffff lea     edx, [ebp+var_340]
0082349F 52 push    edx; out
008234A0 ff1520124000 call    ds:__imp___vbaVarInt; MSVBVM60
008234A6 50 push    eax; left
008234A7 8d8540fcffff lea     eax, [ebp+var_3C0]
008234AD 50 push    eax; right
008234AE 8d8db0fcffff lea     ecx, [ebp+var_350]
008234B4 51 push    ecx; out
008234B5 ff15c0114000 call    ds:__imp___vbaVarDiv; MSVBVM60
008234BB 8bd0 mov     edx, eax; source
008234BD 8d8da0fcffff lea     ecx, [ebp+var_360]; out
008234C3 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
008234C5 6a01 push    1; first_week
008234C7 6a01 push    1; first_day
008234C9 8d9590fcffff lea     edx, [ebp+format]
008234CF 52 push    edx; format
008234D0 8d85a0fcffff lea     eax, [ebp+var_360]
008234D6 50 push    eax; value
008234D7 8d8d80fcffff lea     ecx, [ebp+var_380]
008234DD 51 push    ecx; out
008234DE ff1590104000 call    ds:__imp_rtcVarFromFormatVar
008234E4 8d9580fcffff lea     edx, [ebp+var_380]; source
008234EA 8d8d1cfeffff lea     ecx, [ebp+var_1E4]; out
008234F0 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
008234F2 8d9590fcffff lea     edx, [ebp+format]
008234F8 52 push    edx
008234F9 8d85a0fcffff lea     eax, [ebp+var_360]
008234FF 50 push    eax
00823500 6a02 push    2; count
00823502 ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
00823508 83c40c add     esp, 0Ch
0082350B 8d8d5cfeffff lea     ecx, [ebp+var_1A4]
00823511 51 push    ecx; source
00823512 ff15c4114000 call    ds:__imp___vbaR8ErrVar; MSVBVM60
00823518 dd9dbcfbffff fstp    [ebp+var_444]
0082351E 8d951cfeffff lea     edx, [ebp+var_1E4]
00823524 52 push    edx; source
00823525 ff15c4114000 call    ds:__imp___vbaR8ErrVar; MSVBVM60
0082352B dc9dbcfbffff fcomp   [ebp+var_444]
00823531 dfe0 fnstsw  ax
00823533 f6c441 test    ah, 41h
00823536 8d955cfeffff lea     edx, [ebp+var_1A4]
0082353C 7406 jz      short loc_823544
0082353E 8d951cfeffff lea     edx, [ebp+var_1E4]; source
00823544 b954751801 mov     ecx, offset unk_1187554; out
00823549 ff158c124000 call    ds:__imp___vbaVarCopy; MSVBVM60
0082354F c78578fcffff7b14ae47 mov     dword ptr [ebp+var_388], 47AE147Bh
00823559 c7857cfcffffe17a843f mov     dword ptr [ebp+var_388+4], 3F847AE1h
00823563 c78570fcffff05800000 mov     [ebp+right], 8005h
0082356D 6854751801 push    offset unk_1187554; left
00823572 8d8570fcffff lea     eax, [ebp+right]
00823578 50 push    eax; right
00823579 ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
0082357F 6685c0 test    ax, ax
00823582 7438 jz      short loc_8235BC
00823584 c78568fcffffbc224500 mov     dword ptr [ebp+var_398], offset a000; "0.00"
0082358E c78560fcffff08000000 mov     [ebp+value], 8
00823598 8d9560fcffff lea     edx, [ebp+value]; value
0082359E 8d8df0fcffff lea     ecx, [ebp+help_file]; out
008235A4 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
008235A6 c78508fdffff7b14ae47 mov     [ebp+var_2F8], 47AE147Bh
008235B0 c7850cfdffffe17a843f mov     [ebp+var_2F4], 3F847AE1h
008235BA eb6f jmp     short loc_82362B
008235BC c78578fcffff713d0ad7 mov     dword ptr [ebp+var_388], 0D70A3D71h
008235C6 c7857cfcffffff69f840 mov     dword ptr [ebp+var_388+4], 40F869FFh
008235D0 c78570fcffff05800000 mov     [ebp+right], 8005h
008235DA 6854751801 push    offset unk_1187554; left
008235DF 8d8570fcffff lea     eax, [ebp+right]
008235E5 50 push    eax; right
008235E6 ff1500104000 call    ds:__imp___vbaVarTstGt; MSVBVM60
008235EC 6685c0 test    ax, ax
008235EF 0f8485000000 jz      loc_82367A
008235F5 c78568fcffffbc224500 mov     dword ptr [ebp+var_398], offset a000; "0.00"
008235FF c78560fcffff08000000 mov     [ebp+value], 8
00823609 8d9560fcffff lea     edx, [ebp+value]; value
0082360F 8d8df0fcffff lea     ecx, [ebp+help_file]; out
00823615 ffd3 call    ebx ; __imp___vbaVarDup; MSVBVM60
00823617 c78508fdffff713d0ad7 mov     [ebp+var_2F8], 0D70A3D71h
00823621 c7850cfdffffff69f840 mov     [ebp+var_2F4], 40F869FFh
0082362B c78500fdffff05000000 mov     [ebp+source], 5
00823635 6a01 push    1; first_week
00823637 6a01 push    1; first_day
00823639 8d8df0fcffff lea     ecx, [ebp+help_file]
0082363F 51 push    ecx; format
00823640 8d9500fdffff lea     edx, [ebp+source]
00823646 52 push    edx; value
00823647 8d85e0fcffff lea     eax, [ebp+first]
0082364D 50 push    eax; out
0082364E ff1590104000 call    ds:__imp_rtcVarFromFormatVar
00823654 8d95e0fcffff lea     edx, [ebp+first]; source
0082365A b954751801 mov     ecx, offset unk_1187554; out
0082365F ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00823661 8d8df0fcffff lea     ecx, [ebp+help_file]
00823667 51 push    ecx
00823668 8d9500fdffff lea     edx, [ebp+source]
0082366E 52 push    edx
0082366F 6a02 push    2; count
00823671 ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
00823677 83c40c add     esp, 0Ch
