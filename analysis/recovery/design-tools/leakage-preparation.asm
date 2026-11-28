00A1EFAA ff15e0104000 call    ds:__imp___vbaOnError; MSVBVM60
00A1EFB0 33c9 xor     ecx, ecx
00A1EFB2 898d68feffff mov     dword ptr [ebp+var_198], ecx
00A1EFB8 b802800000 mov     eax, 8002h
00A1EFBD 898560feffff mov     [ebp+source], eax
00A1EFC3 898d58feffff mov     dword ptr [ebp+var_1A8], ecx
00A1EFC9 898550feffff mov     [ebp+scratch], eax
00A1EFCF 6834751801 push    offset unk_1187534; left
00A1EFD4 8d9560feffff lea     edx, [ebp+source]
00A1EFDA 52 push    edx; right
00A1EFDB 8d85e0feffff lea     eax, [ebp+var_120]
00A1EFE1 50 push    eax; out
00A1EFE2 ff1564124000 call    ds:__imp___vbaVarCmpEq; MSVBVM60
00A1EFE8 50 push    eax; second
00A1EFE9 8d8dfcfeffff lea     ecx, [ebp+var_104]
00A1EFEF 51 push    ecx; left
00A1EFF0 8d9550feffff lea     edx, [ebp+scratch]
00A1EFF6 52 push    edx; right
00A1EFF7 8d85d0feffff lea     eax, [ebp+var_130]
00A1EFFD 50 push    eax; out
00A1EFFE ff1564124000 call    ds:__imp___vbaVarCmpEq; MSVBVM60
00A1F004 50 push    eax; first
00A1F005 8d8dc0feffff lea     ecx, [ebp+var_140]
00A1F00B 51 push    ecx; out
00A1F00C ff156c114000 call    ds:__imp___vbaVarOr; MSVBVM60
00A1F012 50 push    eax; source
00A1F013 ff1508114000 call    ds:__imp___vbaBoolVarNull; MSVBVM60
00A1F019 6685c0 test    ax, ax
00A1F01C 0f85920d0000 jnz     loc_A1FDB4
00A1F022 c78568feffff00000000 mov     dword ptr [ebp+var_198], 0
00A1F02C c78560feffff02800000 mov     [ebp+source], 8002h
00A1F036 6894701801 push    offset unk_1187094; left
00A1F03B 8d9560feffff lea     edx, [ebp+source]
00A1F041 52 push    edx; right
00A1F042 ff1550114000 call    ds:__imp___vbaVarTstEq; MSVBVM60
00A1F048 6685c0 test    ax, ax
00A1F04B 7424 jz      short loc_A1F071
00A1F04D c78568feffff04000000 mov     dword ptr [ebp+var_198], 4
00A1F057 c78560feffff02000000 mov     [ebp+source], 2
00A1F061 8d9560feffff lea     edx, [ebp+source]; source
00A1F067 8d8d0cffffff lea     ecx, [ebp+raw_slot_1]; out
00A1F06D ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F06F eb11 jmp     short loc_A1F082
00A1F071 ba94701801 mov     edx, offset unk_1187094; source
00A1F076 8d8d0cffffff lea     ecx, [ebp+raw_slot_1]; out
00A1F07C ff158c124000 call    ds:__imp___vbaVarCopy; MSVBVM60
00A1F082 b802000000 mov     eax, 2
00A1F087 898568feffff mov     dword ptr [ebp+var_198], eax
00A1F08D 898560feffff mov     [ebp+source], eax
00A1F093 8d8560feffff lea     eax, [ebp+source]
00A1F099 50 push    eax; left
00A1F09A 8d8d0cffffff lea     ecx, [ebp+raw_slot_1]
00A1F0A0 51 push    ecx; right
00A1F0A1 8d95e0feffff lea     edx, [ebp+var_120]
00A1F0A7 52 push    edx; out
00A1F0A8 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1F0AA 50 push    eax; source
00A1F0AB ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
00A1F0B1 d9fa fsqrt
00A1F0B3 dd0560771801 fld     base
00A1F0B9 dc0db0154000 fmul    ds:dbl_4015B0
00A1F0BF 833d0070180100 cmp     dword_1187000, 0
00A1F0C6 7508 jnz     short loc_A1F0D0
00A1F0C8 dc3d48194000 fdivr   ds:dbl_401948
00A1F0CE eb11 jmp     short loc_A1F0E1
00A1F0D0 ff354c194000 push    dword ptr ds:dbl_401948+4
00A1F0D6 ff3548194000 push    dword ptr ds:dbl_401948; numerator
00A1F0DC e8e1809fff call    _adj_fdivr_m64
00A1F0E1 d8c9 fmul    st, st(1)
00A1F0E3 dd9d58feffff fstp    [ebp+var_1A8]
00A1F0E9 ddd8 fstp    st
00A1F0EB c78550feffff05000000 mov     [ebp+scratch], 5
00A1F0F5 8d8550feffff lea     eax, [ebp+scratch]
00A1F0FB 50 push    eax; left
00A1F0FC 8d8dfcfeffff lea     ecx, [ebp+var_104]
00A1F102 51 push    ecx; right
00A1F103 8d95d0feffff lea     edx, [ebp+var_130]
00A1F109 52 push    edx; out
00A1F10A ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00A1F10C 8bd0 mov     edx, eax; source
00A1F10E 8d4da4 lea     ecx, [ebp+var_5C]; out
00A1F111 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F113 66833dac72180100 cmp     word ptr dword_11872AC, 0
00A1F11B 746c jz      short loc_A1F189
00A1F11D b802000000 mov     eax, 2
00A1F122 898568feffff mov     dword ptr [ebp+var_198], eax
00A1F128 898560feffff mov     [ebp+source], eax
00A1F12E 8d8560feffff lea     eax, [ebp+source]
00A1F134 50 push    eax; left
00A1F135 8d8d0cffffff lea     ecx, [ebp+raw_slot_1]
00A1F13B 51 push    ecx; right
00A1F13C 8d95e0feffff lea     edx, [ebp+var_120]
00A1F142 52 push    edx; out
00A1F143 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1F145 50 push    eax; source
00A1F146 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
00A1F14C d9fa fsqrt
00A1F14E dd0560771801 fld     base
00A1F154 dc0df81d4000 fmul    ds:dbl_401DF8
00A1F15A d8c9 fmul    st, st(1)
00A1F15C dd9d58feffff fstp    [ebp+var_1A8]
00A1F162 ddd8 fstp    st
00A1F164 c78550feffff05000000 mov     [ebp+scratch], 5
00A1F16E 8d8550feffff lea     eax, [ebp+scratch]
00A1F174 50 push    eax; left
00A1F175 8d8dfcfeffff lea     ecx, [ebp+var_104]
00A1F17B 51 push    ecx; right
00A1F17C 8d95d0feffff lea     edx, [ebp+var_130]
00A1F182 52 push    edx; out
00A1F183 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00A1F185 8bd0 mov     edx, eax
00A1F187 eb1a jmp     short loc_A1F1A3
00A1F189 c78568feffff00000000 mov     dword ptr [ebp+var_198], 0
00A1F193 c78560feffff02000000 mov     [ebp+source], 2
00A1F19D 8d9560feffff lea     edx, [ebp+source]; source
00A1F1A3 8d4d94 lea     ecx, [ebp+var_6C]; out
00A1F1A6 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F1A8 6a02 push    2; decimal_places
00A1F1AA 8d4594 lea     eax, [ebp+var_6C]
00A1F1AD 50 push    eax; value
00A1F1AE 8d8de0feffff lea     ecx, [ebp+var_120]
00A1F1B4 51 push    ecx; out
00A1F1B5 ff15c8114000 call    ds:__imp_rtcRound
00A1F1BB 8d95e0feffff lea     edx, [ebp+var_120]; source
00A1F1C1 b9dc721801 mov     ecx, offset unk_11872DC; out
00A1F1C6 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F1C8 33c9 xor     ecx, ecx
00A1F1CA 898d68feffff mov     dword ptr [ebp+var_198], ecx
00A1F1D0 b802800000 mov     eax, 8002h
00A1F1D5 898560feffff mov     [ebp+source], eax
00A1F1DB 898d58feffff mov     dword ptr [ebp+var_1A8], ecx
00A1F1E1 898550feffff mov     [ebp+scratch], eax
00A1F1E7 68b87a1801 push    offset unk_1187AB8; left
00A1F1EC 8d9560feffff lea     edx, [ebp+source]
00A1F1F2 52 push    edx; right
00A1F1F3 8d85e0feffff lea     eax, [ebp+var_120]
00A1F1F9 50 push    eax; out
00A1F1FA ff1564124000 call    ds:__imp___vbaVarCmpEq; MSVBVM60
00A1F200 50 push    eax; second
00A1F201 6854751801 push    offset unk_1187554; left
00A1F206 8d8d50feffff lea     ecx, [ebp+scratch]
00A1F20C 51 push    ecx; right
00A1F20D 8d95d0feffff lea     edx, [ebp+var_130]
00A1F213 52 push    edx; out
00A1F214 ff1564124000 call    ds:__imp___vbaVarCmpEq; MSVBVM60
00A1F21A 50 push    eax; first
00A1F21B 8d85c0feffff lea     eax, [ebp+var_140]
00A1F221 50 push    eax; out
00A1F222 ff156c114000 call    ds:__imp___vbaVarOr; MSVBVM60
00A1F228 50 push    eax; source
00A1F229 ff1508114000 call    ds:__imp___vbaBoolVarNull; MSVBVM60
00A1F22F 6685c0 test    ax, ax
00A1F232 0f857c0b0000 jnz     loc_A1FDB4
00A1F238 68b87a1801 push    offset unk_1187AB8; left
00A1F23D 6854751801 push    offset unk_1187554; right
00A1F242 8d8de0feffff lea     ecx, [ebp+var_120]
00A1F248 51 push    ecx; out
00A1F249 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1F24B 8bd0 mov     edx, eax; source
00A1F24D b900711801 mov     ecx, offset unk_1187100; out
00A1F252 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F254 c78568feffff04000000 mov     dword ptr [ebp+var_198], 4
00A1F25E c78560feffff02000000 mov     [ebp+source], 2
00A1F268 6824701801 push    offset unk_1187024; left
00A1F26D 6834751801 push    offset unk_1187534; left
00A1F272 8d55a4 lea     edx, [ebp+var_5C]
00A1F275 52 push    edx; right
00A1F276 8d85e0feffff lea     eax, [ebp+var_120]
00A1F27C 50 push    eax; out
00A1F27D ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
00A1F283 50 push    eax; left
00A1F284 8d4d94 lea     ecx, [ebp+var_6C]
00A1F287 51 push    ecx; right
00A1F288 8d95d0feffff lea     edx, [ebp+var_130]
00A1F28E 52 push    edx; out
00A1F28F ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
00A1F295 50 push    eax; right
00A1F296 8d85c0feffff lea     eax, [ebp+var_140]
00A1F29C 50 push    eax; out
00A1F29D ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1F29F 50 push    eax; left
00A1F2A0 8d8d60feffff lea     ecx, [ebp+source]
00A1F2A6 51 push    ecx; right
00A1F2A7 8d95b0feffff lea     edx, [ebp+var_150]
00A1F2AD 52 push    edx; out
00A1F2AE ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1F2B0 8bd0 mov     edx, eax; source
00A1F2B2 8d4db4 lea     ecx, [ebp+first]; out
00A1F2B5 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F2B7 8d85d0feffff lea     eax, [ebp+var_130]
00A1F2BD 50 push    eax
00A1F2BE 8d8de0feffff lea     ecx, [ebp+var_120]
00A1F2C4 51 push    ecx
00A1F2C5 6a02 push    2; count
00A1F2C7 ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
00A1F2CD 83c40c add     esp, 0Ch
00A1F2D0 6834751801 push    offset unk_1187534; left
00A1F2D5 8d5594 lea     edx, [ebp+var_6C]
00A1F2D8 52 push    edx; right
00A1F2D9 8d85e0feffff lea     eax, [ebp+var_120]
00A1F2DF 50 push    eax; out
00A1F2E0 ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
00A1F2E6 8bd0 mov     edx, eax; source
00A1F2E8 8d4d84 lea     ecx, [ebp+var_7C]; out
00A1F2EB ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F2ED b802000000 mov     eax, 2
00A1F2F2 898568feffff mov     dword ptr [ebp+var_198], eax
00A1F2F8 898560feffff mov     [ebp+source], eax
00A1F2FE 68b87a1801 push    offset unk_1187AB8; left
00A1F303 6844701801 push    offset unk_1187044; left
00A1F308 6824701801 push    offset unk_1187024; left
00A1F30D 8d8d60feffff lea     ecx, [ebp+source]
00A1F313 51 push    ecx; right
00A1F314 8d95e0feffff lea     edx, [ebp+var_120]
00A1F31A 52 push    edx; out
00A1F31B ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
00A1F321 50 push    eax; right
00A1F322 8d85d0feffff lea     eax, [ebp+var_130]
00A1F328 50 push    eax; out
00A1F329 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00A1F32B 50 push    eax; right
00A1F32C 8d8dc0feffff lea     ecx, [ebp+var_140]
00A1F332 51 push    ecx; out
00A1F333 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1F335 8bd0 mov     edx, eax; source
00A1F337 8d8d70ffffff lea     ecx, [ebp+var_90]; out
00A1F33D ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F33F 6844701801 push    offset unk_1187044; left
00A1F344 6834751801 push    offset unk_1187534; left
00A1F349 8d55a4 lea     edx, [ebp+var_5C]
00A1F34C 52 push    edx; right
00A1F34D 8d85e0feffff lea     eax, [ebp+var_120]
00A1F353 50 push    eax; out
00A1F354 ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
00A1F35A 50 push    eax; left
00A1F35B 8d4d94 lea     ecx, [ebp+var_6C]
00A1F35E 51 push    ecx; right
00A1F35F 8d95d0feffff lea     edx, [ebp+var_130]
00A1F365 52 push    edx; out
00A1F366 ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
00A1F36C 50 push    eax; right
00A1F36D 8d85c0feffff lea     eax, [ebp+var_140]
00A1F373 50 push    eax; out
00A1F374 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00A1F376 50 push    eax; left
00A1F377 68c0701801 push    offset unk_11870C0; right
00A1F37C 8d8db0feffff lea     ecx, [ebp+var_150]
00A1F382 51 push    ecx; out
00A1F383 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1F385 8bd0 mov     edx, eax; source
00A1F387 8d8d60ffffff lea     ecx, [ebp+var_A0]; out
00A1F38D ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F38F 8d95d0feffff lea     edx, [ebp+var_130]
00A1F395 52 push    edx
00A1F396 8d85e0feffff lea     eax, [ebp+var_120]
00A1F39C 50 push    eax
00A1F39D 6a02 push    2; count
00A1F39F ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
00A1F3A5 83c40c add     esp, 0Ch
00A1F3A8 8d8d60ffffff lea     ecx, [ebp+var_A0]
00A1F3AE 51 push    ecx; left
00A1F3AF 8d9570ffffff lea     edx, [ebp+var_90]
00A1F3B5 52 push    edx; right
00A1F3B6 8d85e0feffff lea     eax, [ebp+var_120]
00A1F3BC 50 push    eax; out
00A1F3BD ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00A1F3BF 50 push    eax; source
00A1F3C0 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
00A1F3C6 d9fa fsqrt
00A1F3C8 dd0560771801 fld     base
00A1F3CE dcc0 fadd    st, st
00A1F3D0 d8c9 fmul    st, st(1)
00A1F3D2 833d0070180100 cmp     dword_1187000, 0
00A1F3D9 7508 jnz     short loc_A1F3E3
00A1F3DB dc3dd0144000 fdivr   ds:dbl_4014D0
00A1F3E1 eb11 jmp     short loc_A1F3F4
00A1F3E3 ff35d4144000 push    dword ptr ds:dbl_4014D0+4
00A1F3E9 ff35d0144000 push    dword ptr ds:dbl_4014D0; numerator
00A1F3EF e8ce7d9fff call    _adj_fdivr_m64
00A1F3F4 dd9d68feffff fstp    [ebp+var_198]
00A1F3FA ddd8 fstp    st
00A1F3FC c78560feffff05000000 mov     [ebp+source], 5
00A1F406 8d9560feffff lea     edx, [ebp+source]; source
00A1F40C 8d4dc4 lea     ecx, [ebp+var_3C]; out
00A1F40F ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F411 c7458000000000 mov     [ebp+var_80], 0
00A1F418 ff4580 inc     [ebp+var_80]
00A1F41B dd0560771801 fld     base
00A1F421 dcc0 fadd    st, st
00A1F423 dd9d68feffff fstp    [ebp+var_198]
00A1F429 c78560feffff05000000 mov     [ebp+source], 5
00A1F433 8d8d60feffff lea     ecx, [ebp+source]
00A1F439 51 push    ecx; left
00A1F43A 8d55c4 lea     edx, [ebp+var_3C]
00A1F43D 52 push    edx; right
00A1F43E 8d85e0feffff lea     eax, [ebp+var_120]
00A1F444 50 push    eax; out
00A1F445 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00A1F447 8bd0 mov     edx, eax; source
00A1F449 b9dc7a1801 mov     ecx, offset unk_1187ADC; out
00A1F44E ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F450 68dc7a1801 push    offset unk_1187ADC; left
00A1F455 6824701801 push    offset unk_1187024; right
00A1F45A 8d8de0feffff lea     ecx, [ebp+var_120]
00A1F460 51 push    ecx; out
00A1F461 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1F463 8bd0 mov     edx, eax; source
00A1F465 b9a8741801 mov     ecx, offset unk_11874A8; out
00A1F46A ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F46C c78568feffff01000000 mov     dword ptr [ebp+var_198], 1
00A1F476 b802800000 mov     eax, 8002h
00A1F47B 898560feffff mov     [ebp+source], eax
00A1F481 b902000000 mov     ecx, 2
00A1F486 898d48feffff mov     dword ptr [ebp+var_1B8], ecx
00A1F48C 898540feffff mov     [ebp+right], eax
00A1F492 898d38feffff mov     [ebp+var_1C8], ecx
00A1F498 898530feffff mov     [ebp+var_1D0], eax
00A1F49E 668b1576751801 mov     dx, word ptr dword_1187574+2
00A1F4A5 66f7d2 not     dx
00A1F4A8 66899518feffff mov     [ebp+var_1E8], dx
00A1F4AF c78510feffff0b000000 mov     [ebp+value], 0Bh
00A1F4B9 8b550c mov     edx, [ebp+arg_4]; source
00A1F4BC 8d8d50feffff lea     ecx, [ebp+scratch]; scratch
00A1F4C2 ff1520104000 call    ds:__imp___vbaVarVargNofree; MSVBVM60
00A1F4C8 50 push    eax; left
00A1F4C9 8d8560feffff lea     eax, [ebp+source]
00A1F4CF 50 push    eax; right
00A1F4D0 8d8de0feffff lea     ecx, [ebp+var_120]
00A1F4D6 51 push    ecx; out
00A1F4D7 ff1564124000 call    ds:__imp___vbaVarCmpEq; MSVBVM60
00A1F4DD 50 push    eax; left
00A1F4DE 8b1590791801 mov     edx, left
00A1F4E4 83c210 add     edx, 10h
00A1F4E7 52 push    edx; left
00A1F4E8 8d8540feffff lea     eax, [ebp+right]
00A1F4EE 50 push    eax; right
00A1F4EF 8d8dd0feffff lea     ecx, [ebp+var_130]
00A1F4F5 51 push    ecx; out
00A1F4F6 ff1564124000 call    ds:__imp___vbaVarCmpEq; MSVBVM60
00A1F4FC 50 push    eax; right
00A1F4FD 8d95c0feffff lea     edx, [ebp+var_140]
00A1F503 52 push    edx; out
00A1F504 ff1598114000 call    ds:__imp___vbaVarAnd; MSVBVM60
00A1F50A 50 push    eax; second
00A1F50B 8b550c mov     edx, [ebp+arg_4]; source
00A1F50E 8d8d20feffff lea     ecx, [ebp+var_1E0]; scratch
00A1F514 ff1520104000 call    ds:__imp___vbaVarVargNofree; MSVBVM60
00A1F51A 50 push    eax; left
00A1F51B 8d8530feffff lea     eax, [ebp+var_1D0]
00A1F521 50 push    eax; right
00A1F522 8d8db0feffff lea     ecx, [ebp+var_150]
00A1F528 51 push    ecx; out
00A1F529 ff1564124000 call    ds:__imp___vbaVarCmpEq; MSVBVM60
00A1F52F 50 push    eax; left
00A1F530 8d9510feffff lea     edx, [ebp+value]
00A1F536 52 push    edx; right
00A1F537 8d85a0feffff lea     eax, [ebp+var_160]
00A1F53D 50 push    eax; out
00A1F53E ff1598114000 call    ds:__imp___vbaVarAnd; MSVBVM60
00A1F544 50 push    eax; first
00A1F545 8d8d90feffff lea     ecx, [ebp+var_170]
00A1F54B 51 push    ecx; out
00A1F54C ff156c114000 call    ds:__imp___vbaVarOr; MSVBVM60
00A1F552 50 push    eax; source
00A1F553 ff1508114000 call    ds:__imp___vbaBoolVarNull; MSVBVM60
00A1F559 898504feffff mov     [ebp+object], eax
00A1F55F 8d8d10feffff lea     ecx, [ebp+value]; value
00A1F565 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
00A1F56B 6683bd04feffff00 cmp     word ptr [ebp+object], 0
00A1F573 0f8449010000 jz      loc_A1F6C2
00A1F579 68a8741801 push    offset unk_11874A8; left
00A1F57E 6854751801 push    offset unk_1187554; right
00A1F583 8d95e0feffff lea     edx, [ebp+var_120]
00A1F589 52 push    edx; out
00A1F58A ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00A1F58C 8bd0 mov     edx, eax; source
00A1F58E 8d8d50ffffff lea     ecx, [ebp+var_B0]; out
00A1F594 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F596 8d8550ffffff lea     eax, [ebp+var_B0]
00A1F59C 50 push    eax; source
00A1F59D ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
00A1F5A3 833d0070180100 cmp     dword_1187000, 0
00A1F5AA 7504 jnz     short loc_A1F5B0
00A1F5AC d9f2 fptan
00A1F5AE eb05 jmp     short loc_A1F5B5
00A1F5B0 e8257c9fff call    _adj_fptan
00A1F5B5 ddd8 fstp    st
00A1F5B7 dd9d68feffff fstp    [ebp+var_198]
00A1F5BD c78560feffff05000000 mov     [ebp+source], 5
00A1F5C7 8d9560feffff lea     edx, [ebp+source]; source
00A1F5CD 8d4dd4 lea     ecx, [ebp+var_2C]; out
00A1F5D0 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F5D2 c78568feffff00000000 mov     dword ptr [ebp+var_198], 0
00A1F5DC c78560feffff02800000 mov     [ebp+source], 8002h
00A1F5E6 8d4dd4 lea     ecx, [ebp+var_2C]
00A1F5E9 51 push    ecx; left
00A1F5EA 8d9560feffff lea     edx, [ebp+source]
00A1F5F0 52 push    edx; right
00A1F5F1 ff1550114000 call    ds:__imp___vbaVarTstEq; MSVBVM60
00A1F5F7 6685c0 test    ax, ax
00A1F5FA 742f jz      short loc_A1F62B
00A1F5FC 68000042c0 push    0C0420000h
00A1F601 6a00 push    0; exponent
00A1F603 6800002440 push    40240000h
00A1F608 6a00 push    0; base
00A1F60A ff1548124000 call    ds:__imp___vbaPowerR8; MSVBVM60
00A1F610 dd9d68feffff fstp    [ebp+var_198]
00A1F616 c78560feffff05000000 mov     [ebp+source], 5
00A1F620 8d9560feffff lea     edx, [ebp+source]; source
00A1F626 8d4dd4 lea     ecx, [ebp+var_2C]; out
00A1F629 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F62B 6844701801 push    offset unk_1187044; source
00A1F630 8d85e0feffff lea     eax, [ebp+var_120]
00A1F636 50 push    eax; out
00A1F637 ff15c0124000 call    ds:__imp___vbaVarNeg; MSVBVM60
00A1F63D 50 push    eax; left
00A1F63E 6824701801 push    offset unk_1187024; right
00A1F643 8d8dd0feffff lea     ecx, [ebp+var_130]
00A1F649 51 push    ecx; out
00A1F64A ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00A1F64C 50 push    eax; left
00A1F64D 6800711801 push    offset unk_1187100; left
00A1F652 8d55d4 lea     edx, [ebp+var_2C]
00A1F655 52 push    edx; right
00A1F656 8d85c0feffff lea     eax, [ebp+var_140]
00A1F65C 50 push    eax; out
00A1F65D ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00A1F65F 50 push    eax; right
00A1F660 8d8db0feffff lea     ecx, [ebp+var_150]
00A1F666 51 push    ecx; out
00A1F667 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1F669 8bd0 mov     edx, eax; source
00A1F66B b9c07b1801 mov     ecx, offset unk_1187BC0; out
00A1F670 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F672 c78568feffff01000000 mov     dword ptr [ebp+var_198], 1
00A1F67C c78560feffff02000000 mov     [ebp+source], 2
00A1F686 8d9560feffff lea     edx, [ebp+source]
00A1F68C 52 push    edx; left
00A1F68D 68dc7a1801 push    offset unk_1187ADC; left
00A1F692 68c07b1801 push    offset unk_1187BC0; right
00A1F697 8d85e0feffff lea     eax, [ebp+var_120]
00A1F69D 50 push    eax; out
00A1F69E ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00A1F6A0 50 push    eax; right
00A1F6A1 8d8dd0feffff lea     ecx, [ebp+var_130]
00A1F6A7 51 push    ecx; out
00A1F6A8 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1F6AA 50 push    eax; source
00A1F6AB 8d95c0feffff lea     edx, [ebp+var_140]
00A1F6B1 52 push    edx; out
00A1F6B2 ff153c114000 call    ds:__imp___vbaVarAbs; MSVBVM60
00A1F6B8 8bd0 mov     edx, eax; source
00A1F6BA 8d8d70ffffff lea     ecx, [ebp+var_90]; out
00A1F6C0 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F6C2 8d850cffffff lea     eax, [ebp+raw_slot_1]
00A1F6C8 50 push    eax; raw_slot_1
00A1F6C9 68c0701801 push    offset unk_11870C0; raw_slot_0
00A1F6CE e8ed816b00 call    sub_10D78C0
00A1F6D3 8d4d84 lea     ecx, [ebp+var_7C]
00A1F6D6 51 push    ecx; raw_slot_1
00A1F6D7 68c0701801 push    offset unk_11870C0; raw_slot_0
00A1F6DC e80f0b6a00 call    sub_10C01F0
00A1F6E1 68c07b1801 push    offset unk_1187BC0; left
00A1F6E6 68dc7a1801 push    offset unk_1187ADC; right
00A1F6EB 8d95e0feffff lea     edx, [ebp+var_120]
00A1F6F1 52 push    edx; out
00A1F6F2 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1F6F4 50 push    eax; source
00A1F6F5 8d85d0feffff lea     eax, [ebp+var_130]
00A1F6FB 50 push    eax; out
00A1F6FC ff153c114000 call    ds:__imp___vbaVarAbs; MSVBVM60
00A1F702 8bd0 mov     edx, eax; source
00A1F704 8d8d60ffffff lea     ecx, [ebp+var_A0]; out
00A1F70A ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F70C 33c9 xor     ecx, ecx
00A1F70E 898d68feffff mov     dword ptr [ebp+var_198], ecx
00A1F714 b802800000 mov     eax, 8002h
00A1F719 898560feffff mov     [ebp+source], eax
00A1F71F 898d58feffff mov     dword ptr [ebp+var_1A8], ecx
00A1F725 898550feffff mov     [ebp+scratch], eax
00A1F72B 8d8d70ffffff lea     ecx, [ebp+var_90]
00A1F731 51 push    ecx; second
00A1F732 8d9560feffff lea     edx, [ebp+source]
00A1F738 52 push    edx; first
00A1F739 8d85e0feffff lea     eax, [ebp+var_120]
00A1F73F 50 push    eax; out
00A1F740 ff151c114000 call    ds:__imp___vbaVarCmpGt; MSVBVM60
00A1F746 50 push    eax; left
00A1F747 8d8d60ffffff lea     ecx, [ebp+var_A0]
00A1F74D 51 push    ecx; second
00A1F74E 8d9550feffff lea     edx, [ebp+scratch]
00A1F754 52 push    edx; first
00A1F755 8d85d0feffff lea     eax, [ebp+var_130]
00A1F75B 50 push    eax; out
00A1F75C ff151c114000 call    ds:__imp___vbaVarCmpGt; MSVBVM60
00A1F762 50 push    eax; right
00A1F763 8d8dc0feffff lea     ecx, [ebp+var_140]
00A1F769 51 push    ecx; out
00A1F76A ff1598114000 call    ds:__imp___vbaVarAnd; MSVBVM60
00A1F770 50 push    eax; source
00A1F771 ff1508114000 call    ds:__imp___vbaBoolVarNull; MSVBVM60
00A1F777 6685c0 test    ax, ax
00A1F77A 0f847c020000 jz      loc_A1F9FC
00A1F780 c78568feffff02000000 mov     dword ptr [ebp+var_198], 2
00A1F78A c78560feffff02800000 mov     [ebp+source], 8002h
00A1F794 8b1590791801 mov     edx, left
00A1F79A 83c210 add     edx, 10h
00A1F79D 52 push    edx; left
00A1F79E 8d8560feffff lea     eax, [ebp+source]
00A1F7A4 50 push    eax; right
00A1F7A5 ff1550114000 call    ds:__imp___vbaVarTstEq; MSVBVM60
00A1F7AB 6685c0 test    ax, ax
00A1F7AE 7421 jz      short loc_A1F7D1
00A1F7B0 c78568feffff00000000 mov     dword ptr [ebp+var_198], 0
00A1F7BA c78560feffff02000000 mov     [ebp+source], 2
00A1F7C4 8d9560feffff lea     edx, [ebp+source]; source
00A1F7CA b93c781801 mov     ecx, offset unk_118783C; out
00A1F7CF ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F7D1 c78568feffff01000000 mov     dword ptr [ebp+var_198], 1
00A1F7DB b802000000 mov     eax, 2
00A1F7E0 898560feffff mov     [ebp+source], eax
00A1F7E6 898558feffff mov     dword ptr [ebp+var_1A8], eax
00A1F7EC 898550feffff mov     [ebp+scratch], eax
00A1F7F2 8d8d60feffff lea     ecx, [ebp+source]
00A1F7F8 51 push    ecx; left
00A1F7F9 8d9560ffffff lea     edx, [ebp+var_A0]
00A1F7FF 52 push    edx; left
00A1F800 8d8570ffffff lea     eax, [ebp+var_90]
00A1F806 50 push    eax; right
00A1F807 8d8de0feffff lea     ecx, [ebp+var_120]
00A1F80D 51 push    ecx; out
00A1F80E ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00A1F810 50 push    eax; right
00A1F811 8d95d0feffff lea     edx, [ebp+var_130]
00A1F817 52 push    edx; out
00A1F818 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1F81A 50 push    eax; left
00A1F81B 683c781801 push    offset unk_118783C; left
00A1F820 8d8560ffffff lea     eax, [ebp+var_A0]
00A1F826 50 push    eax; right
00A1F827 8d8dc0feffff lea     ecx, [ebp+var_140]
00A1F82D 51 push    ecx; out
00A1F82E ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1F830 50 push    eax; left
00A1F831 8d9550feffff lea     edx, [ebp+scratch]
00A1F837 52 push    edx; right
00A1F838 8d85b0feffff lea     eax, [ebp+var_150]
00A1F83E 50 push    eax; out
00A1F83F ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
00A1F845 50 push    eax; right
00A1F846 8d8da0feffff lea     ecx, [ebp+var_160]
00A1F84C 51 push    ecx; out
00A1F84D ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
00A1F853 50 push    eax; source
00A1F854 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
00A1F85A d9fa fsqrt
00A1F85C dd0560771801 fld     base
00A1F862 dcc0 fadd    st, st
00A1F864 833d0070180100 cmp     dword_1187000, 0
00A1F86B 7504 jnz     short loc_A1F871
00A1F86D def9 fdivp   st(1), st
00A1F86F eb09 jmp     short loc_A1F87A
00A1F871 50 push    eax
00A1F872 b00d mov     al, 0Dh
00A1F874 e831799fff call    _adj_fdiv_r
00A1F879 58 pop     eax
00A1F87A dd9d48feffff fstp    [ebp+var_1B8]
00A1F880 c78540feffff05000000 mov     [ebp+right], 5
00A1F88A 8d9540feffff lea     edx, [ebp+right]; source
00A1F890 8d8d3cffffff lea     ecx, [ebp+var_C4]; out
00A1F896 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F898 33d2 xor     edx, edx
00A1F89A 837d801e cmp     [ebp+var_80], 1Eh
00A1F89E 0f9fc2 setnle  dl
00A1F8A1 f7da neg     edx
00A1F8A3 66899558feffff mov     word ptr [ebp+var_1A8], dx
00A1F8AA c78550feffff0b000000 mov     [ebp+scratch], 0Bh
00A1F8B4 c78568feffff01000000 mov     dword ptr [ebp+var_198], 1
00A1F8BE c78560feffff02800000 mov     [ebp+source], 8002h
00A1F8C8 c78548fefffffca9f1d2 mov     dword ptr [ebp+var_1B8], 0D2F1A9FCh
00A1F8D2 c7854cfeffff4d62503f mov     dword ptr [ebp+var_1B8+4], 3F50624Dh
00A1F8DC c78540feffff05800000 mov     [ebp+right], 8005h
00A1F8E6 8d8550feffff lea     eax, [ebp+scratch]
00A1F8EC 50 push    eax; second
00A1F8ED 8d8d3cffffff lea     ecx, [ebp+var_C4]
00A1F8F3 51 push    ecx; second
00A1F8F4 8d9560feffff lea     edx, [ebp+source]
00A1F8FA 52 push    edx; first
00A1F8FB 8d85e0feffff lea     eax, [ebp+var_120]
00A1F901 50 push    eax; out
00A1F902 ff153c124000 call    ds:__imp___vbaVarCmpLt; MSVBVM60
00A1F908 50 push    eax; first
00A1F909 8d8dd0feffff lea     ecx, [ebp+var_130]
00A1F90F 51 push    ecx; out
00A1F910 ff156c114000 call    ds:__imp___vbaVarOr; MSVBVM60
00A1F916 50 push    eax; second
00A1F917 8d953cffffff lea     edx, [ebp+var_C4]
00A1F91D 52 push    edx; second
00A1F91E 8d45b4 lea     eax, [ebp+first]
00A1F921 50 push    eax; first
00A1F922 8d8dc0feffff lea     ecx, [ebp+var_140]
00A1F928 51 push    ecx; out
00A1F929 ff151c114000 call    ds:__imp___vbaVarCmpGt; MSVBVM60
00A1F92F 50 push    eax; first
00A1F930 8d95b0feffff lea     edx, [ebp+var_150]
00A1F936 52 push    edx; out
00A1F937 ff156c114000 call    ds:__imp___vbaVarOr; MSVBVM60
00A1F93D 50 push    eax; second
00A1F93E 8d853cffffff lea     eax, [ebp+var_C4]
00A1F944 50 push    eax; left
00A1F945 8d4dc4 lea     ecx, [ebp+var_3C]
00A1F948 51 push    ecx; right
00A1F949 8d95a0feffff lea     edx, [ebp+var_160]
00A1F94F 52 push    edx; out
00A1F950 ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
00A1F956 50 push    eax; source
00A1F957 8d8590feffff lea     eax, [ebp+var_170]
00A1F95D 50 push    eax; out
00A1F95E ff153c114000 call    ds:__imp___vbaVarAbs; MSVBVM60
00A1F964 50 push    eax; second
00A1F965 8d8d40feffff lea     ecx, [ebp+right]
00A1F96B 51 push    ecx; first
00A1F96C 8d9580feffff lea     edx, [ebp+var_180]
00A1F972 52 push    edx; out
00A1F973 ff153c124000 call    ds:__imp___vbaVarCmpLt; MSVBVM60
00A1F979 50 push    eax; first
00A1F97A 8d8570feffff lea     eax, [ebp+var_190]
00A1F980 50 push    eax; out
00A1F981 ff156c114000 call    ds:__imp___vbaVarOr; MSVBVM60
00A1F987 50 push    eax; source
00A1F988 ff1508114000 call    ds:__imp___vbaBoolVarNull; MSVBVM60
00A1F98E 898504feffff mov     [ebp+object], eax
00A1F994 8d8d50feffff lea     ecx, [ebp+scratch]; value
00A1F99A ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
00A1F9A0 6683bd04feffff00 cmp     word ptr [ebp+object], 0
00A1F9A8 7552 jnz     short loc_A1F9FC
00A1F9AA b802000000 mov     eax, 2
00A1F9AF 898568feffff mov     dword ptr [ebp+var_198], eax
00A1F9B5 898560feffff mov     [ebp+source], eax
00A1F9BB 8d8d3cffffff lea     ecx, [ebp+var_C4]
00A1F9C1 51 push    ecx; left
00A1F9C2 8d55c4 lea     edx, [ebp+var_3C]
00A1F9C5 52 push    edx; right
00A1F9C6 8d85e0feffff lea     eax, [ebp+var_120]
00A1F9CC 50 push    eax; out
00A1F9CD ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
00A1F9D3 50 push    eax; left
00A1F9D4 8d8d60feffff lea     ecx, [ebp+source]
00A1F9DA 51 push    ecx; right
00A1F9DB 8d95d0feffff lea     edx, [ebp+var_130]
00A1F9E1 52 push    edx; out
00A1F9E2 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1F9E4 8bd0 mov     edx, eax; source
00A1F9E6 8d4dc4 lea     ecx, [ebp+var_3C]; out
00A1F9E9 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1F9EB 8d8de0feffff lea     ecx, [ebp+var_120]; value
00A1F9F1 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
00A1F9F7 e91cfaffff jmp     loc_A1F418
00A1F9FC 6a01 push    1; decimal_places
00A1F9FE 8d853cffffff lea     eax, [ebp+var_C4]
00A1FA04 50 push    eax; value
00A1FA05 8d8de0feffff lea     ecx, [ebp+var_120]
00A1FA0B 51 push    ecx; out
00A1FA0C ff15c8114000 call    ds:__imp_rtcRound
00A1FA12 8d95e0feffff lea     edx, [ebp+var_120]; source
00A1FA18 8d4dc4 lea     ecx, [ebp+var_3C]; out
00A1FA1B ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1FA1D 66833d8a72180100 cmp     word_118728A, 0
00A1FA25 0f84a6000000 jz      loc_A1FAD1
00A1FA2B c78568feffff9a999999 mov     dword ptr [ebp+var_198], 9999999Ah
00A1FA35 c7856cfeffff99193440 mov     dword ptr [ebp+var_198+4], 40341999h
00A1FA3F c78560feffff05800000 mov     [ebp+source], 8005h
00A1FA49 681c781801 push    offset unk_118781C; left
00A1FA4E 8d9560feffff lea     edx, [ebp+source]
00A1FA54 52 push    edx; right
00A1FA55 ff1550114000 call    ds:__imp___vbaVarTstEq; MSVBVM60
00A1FA5B 6685c0 test    ax, ax
00A1FA5E 741c jz      short loc_A1FA7C
00A1FA60 c78568feffff00000000 mov     dword ptr [ebp+var_198], 0
00A1FA6A c78560feffff02000000 mov     [ebp+source], 2
00A1FA74 8d9560feffff lea     edx, [ebp+source]
00A1FA7A eb4e jmp     short loc_A1FACA
00A1FA7C dd0560771801 fld     base
00A1FA82 dcc0 fadd    st, st
00A1FA84 dd9d68feffff fstp    [ebp+var_198]
00A1FA8A c78560feffff05000000 mov     [ebp+source], 5
00A1FA94 681c781801 push    offset unk_118781C; left
00A1FA99 8d8560feffff lea     eax, [ebp+source]
00A1FA9F 50 push    eax; left
00A1FAA0 8d4dc4 lea     ecx, [ebp+var_3C]
00A1FAA3 51 push    ecx; right
00A1FAA4 8d95e0feffff lea     edx, [ebp+var_120]
00A1FAAA 52 push    edx; out
00A1FAAB ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00A1FAAD 50 push    eax; left
00A1FAAE 8d8570ffffff lea     eax, [ebp+var_90]
00A1FAB4 50 push    eax; right
00A1FAB5 8d8dd0feffff lea     ecx, [ebp+var_130]
00A1FABB 51 push    ecx; out
00A1FABC ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
00A1FABE 50 push    eax; right
00A1FABF 8d95c0feffff lea     edx, [ebp+var_140]
00A1FAC5 52 push    edx; out
00A1FAC6 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
00A1FAC8 8bd0 mov     edx, eax; source
00A1FACA b95c781801 mov     ecx, offset unk_118785C; out
00A1FACF ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
00A1FAD1 8b4508 mov     eax, [ebp+raw_slot_0]
00A1FAD4 8b08 mov     ecx, [eax]
00A1FAD6 8d951cffffff lea     edx, [ebp+var_E4]
00A1FADC 52 push    edx
00A1FADD 8d55c4 lea     edx, [ebp+var_3C]
00A1FAE0 52 push    edx
00A1FAE1 8d952cffffff lea     edx, [ebp+left]
00A1FAE7 52 push    edx
00A1FAE8 8b550c mov     edx, [ebp+arg_4]
00A1FAEB 52 push    edx
00A1FAEC 50 push    eax
00A1FAED ff91c80a0000 call    dword ptr [ecx+0AC8h]
00A1FAF3 33db xor     ebx, ebx
00A1FAF5 8b7d08 mov     edi, [ebp+raw_slot_0]
00A1FAF8 43 inc     ebx
00A1FAF9 895d80 mov     [ebp+var_80], ebx
00A1FAFC db4580 fild    [ebp+var_80]
00A1FAFF dc0db8194000 fmul    ds:dbl_4019B8
00A1FB05 dd9d68feffff fstp    [ebp+var_198]
00A1FB0B c78560feffff05000000 mov     [ebp+source], 5
