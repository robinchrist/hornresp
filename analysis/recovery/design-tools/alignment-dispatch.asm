01180D30 55 push    ebp
01180D31 8bec mov     ebp, esp
01180D33 83ec08 sub     esp, 8
01180D36 6886714100 push    offset __vbaExceptHandler
01180D3B 64a100000000 mov     eax, large fs:0
01180D41 50 push    eax
01180D42 64892500000000 mov     large fs:0, esp
01180D49 81ecf8010000 sub     esp, 1F8h
01180D4F 53 push    ebx
01180D50 56 push    esi
01180D51 57 push    edi
01180D52 8965f8 mov     [ebp+var_8], esp
01180D55 c745fcf8704100 mov     [ebp+var_4], offset dword_4170F8
01180D5C a1b4901801 mov     eax, dword_11890B4
01180D61 33db xor     ebx, ebx
01180D63 3bc3 cmp     eax, ebx
01180D65 895de0 mov     [ebp+var_20], ebx
01180D68 895dd0 mov     [ebp+var_30], ebx
01180D6B 895dc0 mov     [ebp+var_40], ebx
01180D6E 895db0 mov     [ebp+var_50], ebx
01180D71 895da0 mov     [ebp+var_60], ebx
01180D74 895d90 mov     [ebp+right], ebx
01180D77 895d80 mov     [ebp+raw_slot_0], ebx
01180D7A 899d70ffffff mov     [ebp+var_90], ebx
01180D80 899d60ffffff mov     [ebp+var_A0], ebx
01180D86 899d50ffffff mov     [ebp+var_B0], ebx
01180D8C 899d40ffffff mov     [ebp+raw_slot_3], ebx
01180D92 899d30ffffff mov     [ebp+var_D0], ebx
01180D98 899d20ffffff mov     [ebp+raw_slot_2], ebx
01180D9E 899d1cffffff mov     [ebp+string], ebx
01180DA4 899d18ffffff mov     [ebp+var_E8], ebx
01180DAA 899d14ffffff mov     [ebp+var_EC], ebx
01180DB0 899d10ffffff mov     [ebp+object], ebx
01180DB6 899d0cffffff mov     [ebp+var_F4], ebx
01180DBC 899d08ffffff mov     [ebp+var_F8], ebx
01180DC2 899df8feffff mov     [ebp+out], ebx
01180DC8 899de8feffff mov     [ebp+left], ebx
01180DCE 899dd8feffff mov     [ebp+var_128], ebx
01180DD4 899dc8feffff mov     [ebp+var_138], ebx
01180DDA 899db8feffff mov     [ebp+var_148], ebx
01180DE0 899da8feffff mov     [ebp+var_158], ebx
01180DE6 899d98feffff mov     [ebp+var_168], ebx
01180DEC 899d88feffff mov     [ebp+var_178], ebx
01180DF2 899d78feffff mov     [ebp+source], ebx
01180DF8 899d68feffff mov     [ebp+first], ebx
01180DFE 899d58feffff mov     [ebp+value], ebx
01180E04 899d48feffff mov     [ebp+var_1B8], ebx
01180E0A 899d38feffff mov     [ebp+var_1C8], ebx
01180E10 899d08feffff mov     [ebp+second], ebx
01180E16 891d748f1801 mov     dword_1188F74, ebx
01180E1C 7515 jnz     short loc_1180E33
01180E1E 68b4901801 push    offset dword_11890B4; instance
01180E23 687c044300 push    offset dword_43047C; object_info
01180E28 ff1518124000 call    ds:__imp___vbaNew2; MSVBVM60
01180E2E a1b4901801 mov     eax, dword_11890B4
01180E33 8b08 mov     ecx, [eax]
01180E35 50 push    eax
01180E36 ff9134030000 call    dword ptr [ecx+334h]
01180E3C 8b3de4104000 mov     edi, ds:__imp___vbaObjSet; MSVBVM60
01180E42 8d9514ffffff lea     edx, [ebp+var_EC]
01180E48 50 push    eax; object
01180E49 52 push    edx; out
01180E4A ffd7 call    edi ; __imp___vbaObjSet; MSVBVM60
01180E4C 8bf0 mov     esi, eax
01180E4E 8d8d10ffffff lea     ecx, [ebp+object]
01180E54 51 push    ecx
01180E55 6a1c push    1Ch
01180E57 8b06 mov     eax, [esi]
01180E59 56 push    esi
01180E5A ff5040 call    dword ptr [eax+40h]
01180E5D 3bc3 cmp     eax, ebx
01180E5F dbe2 fnclex
01180E61 7d0f jge     short loc_1180E72
01180E63 6a40 push    40h ; '@'; method_offset
01180E65 6868214500 push    offset dword_452168; iid
01180E6A 56 push    esi; object
01180E6B 50 push    eax; status
01180E6C ff15a0104000 call    ds:__imp___vbaHresultCheckObj; MSVBVM60
01180E72 8b8510ffffff mov     eax, [ebp+object]
01180E78 8d8d1cffffff lea     ecx, [ebp+string]
01180E7E 51 push    ecx
01180E7F 50 push    eax
01180E80 8b10 mov     edx, [eax]
01180E82 8bf0 mov     esi, eax
01180E84 ff92a0000000 call    dword ptr [edx+0A0h]
01180E8A 3bc3 cmp     eax, ebx
01180E8C dbe2 fnclex
01180E8E 7d12 jge     short loc_1180EA2
01180E90 68a0000000 push    0A0h; method_offset
01180E95 68dc324500 push    offset dword_4532DC; iid
01180E9A 56 push    esi; object
01180E9B 50 push    eax; status
01180E9C ff15a0104000 call    ds:__imp___vbaHresultCheckObj; MSVBVM60
01180EA2 8b951cffffff mov     edx, [ebp+string]
01180EA8 52 push    edx; string
01180EA9 ff1514124000 call    ds:__imp___vbaR8Str; MSVBVM60
01180EAF 8b3518104000 mov     esi, ds:__imp___vbaVarMove; MSVBVM60
01180EB5 8d9578feffff lea     edx, [ebp+source]; source
01180EBB dd9d80feffff fstp    [ebp+var_180]
01180EC1 b95c901801 mov     ecx, offset unk_118905C; out
01180EC6 c78578feffff05000000 mov     [ebp+source], 5
01180ED0 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01180ED2 8d8d1cffffff lea     ecx, [ebp+string]; string
01180ED8 ff15ec124000 call    ds:__imp___vbaFreeStr; MSVBVM60
01180EDE 8d8510ffffff lea     eax, [ebp+object]
01180EE4 8d8d14ffffff lea     ecx, [ebp+var_EC]
01180EEA 50 push    eax
01180EEB 51 push    ecx
01180EEC 6a02 push    2; count
01180EEE ff1560104000 call    ds:__imp___vbaFreeObjList; MSVBVM60
01180EF4 a1b4901801 mov     eax, dword_11890B4
01180EF9 83c40c add     esp, 0Ch
01180EFC 3bc3 cmp     eax, ebx
01180EFE 7515 jnz     short loc_1180F15
01180F00 68b4901801 push    offset dword_11890B4; instance
01180F05 687c044300 push    offset dword_43047C; object_info
01180F0A ff1518124000 call    ds:__imp___vbaNew2; MSVBVM60
01180F10 a1b4901801 mov     eax, dword_11890B4
01180F15 8b10 mov     edx, [eax]
01180F17 50 push    eax
01180F18 ff9234030000 call    dword ptr [edx+334h]
01180F1E 50 push    eax; object
01180F1F 8d8514ffffff lea     eax, [ebp+var_EC]
01180F25 50 push    eax; out
01180F26 ffd7 call    edi ; __imp___vbaObjSet; MSVBVM60
01180F28 8bf8 mov     edi, eax
01180F2A 8d9510ffffff lea     edx, [ebp+object]
01180F30 52 push    edx
01180F31 6a1f push    1Fh
01180F33 8b0f mov     ecx, [edi]
01180F35 57 push    edi
01180F36 ff5140 call    dword ptr [ecx+40h]
01180F39 3bc3 cmp     eax, ebx
01180F3B dbe2 fnclex
01180F3D 7d0f jge     short loc_1180F4E
01180F3F 6a40 push    40h ; '@'; method_offset
01180F41 6868214500 push    offset dword_452168; iid
01180F46 57 push    edi; object
01180F47 50 push    eax; status
01180F48 ff15a0104000 call    ds:__imp___vbaHresultCheckObj; MSVBVM60
01180F4E 8b8510ffffff mov     eax, [ebp+object]
01180F54 8d951cffffff lea     edx, [ebp+string]
01180F5A 52 push    edx
01180F5B 50 push    eax
01180F5C 8b08 mov     ecx, [eax]
01180F5E 8bf8 mov     edi, eax
01180F60 ff91a0000000 call    dword ptr [ecx+0A0h]
01180F66 3bc3 cmp     eax, ebx
01180F68 dbe2 fnclex
01180F6A 7d12 jge     short loc_1180F7E
01180F6C 68a0000000 push    0A0h; method_offset
01180F71 68dc324500 push    offset dword_4532DC; iid
01180F76 57 push    edi; object
01180F77 50 push    eax; status
01180F78 ff15a0104000 call    ds:__imp___vbaHresultCheckObj; MSVBVM60
01180F7E 8b851cffffff mov     eax, [ebp+string]
01180F84 50 push    eax; string
01180F85 ff1514124000 call    ds:__imp___vbaR8Str; MSVBVM60
01180F8B dd9d80feffff fstp    [ebp+var_180]
01180F91 8d9578feffff lea     edx, [ebp+source]; source
01180F97 b9bc8f1801 mov     ecx, offset unk_1188FBC; out
01180F9C c78578feffff05000000 mov     [ebp+source], 5
01180FA6 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01180FA8 8d8d1cffffff lea     ecx, [ebp+string]; string
01180FAE ff15ec124000 call    ds:__imp___vbaFreeStr; MSVBVM60
01180FB4 8d8d10ffffff lea     ecx, [ebp+object]
01180FBA 8d9514ffffff lea     edx, [ebp+var_EC]
01180FC0 51 push    ecx
01180FC1 52 push    edx
01180FC2 6a02 push    2; count
01180FC4 ff1560104000 call    ds:__imp___vbaFreeObjList; MSVBVM60
01180FCA a1788f1801 mov     eax, dword_1188F78
01180FCF 83c40c add     esp, 0Ch
01180FD2 48 dec     eax
01180FD3 0f8496030000 jz      loc_118136F
01180FD9 48 dec     eax
01180FDA 0f8518050000 jnz     loc_11814F8
01180FE0 a1708f1801 mov     eax, dword_1188F70
01180FE5 8b3d44114000 mov     edi, ds:__imp___vbaStrCmp; MSVBVM60
01180FEB 50 push    eax; second
01180FEC 68802a4800 push    offset aB4; "B4"
01180FF1 ffd7 call    edi ; __imp___vbaStrCmp; MSVBVM60
01180FF3 f7d8 neg     eax
01180FF5 1bc0 sbb     eax, eax
01180FF7 8d8d58feffff lea     ecx, [ebp+value]
01180FFD 40 inc     eax
01180FFE 51 push    ecx; left
01180FFF f7d8 neg     eax
01181001 66898560feffff mov     word ptr [ebp+var_1A0], ax
01181008 b805800000 mov     eax, 8005h
0118100D 898578feffff mov     [ebp+source], eax
01181013 898568feffff mov     [ebp+first], eax
01181019 8d9578feffff lea     edx, [ebp+source]
0118101F 68fc8f1801 push    offset unk_1188FFC; second
01181024 8d85f8feffff lea     eax, [ebp+out]
0118102A 52 push    edx; first
0118102B 50 push    eax; out
0118102C c78558feffff0b000000 mov     [ebp+value], 0Bh
01181036 c78580fefffff6285c8f mov     dword ptr [ebp+var_180], 8F5C28F6h
01181040 c78584feffffc2f5d83f mov     dword ptr [ebp+var_180+4], 3FD8F5C2h
0118104A c78570feffff14ae47e1 mov     dword ptr [ebp+var_190], 0E147AE14h
01181054 c78574feffff7a14de3f mov     dword ptr [ebp+var_190+4], 3FDE147Ah
0118105E ff153c124000 call    ds:__imp___vbaVarCmpLt; MSVBVM60
01181064 50 push    eax; second
01181065 8d8d68feffff lea     ecx, [ebp+first]
0118106B 68fc8f1801 push    offset unk_1188FFC; second
01181070 8d95e8feffff lea     edx, [ebp+left]
01181076 51 push    ecx; first
01181077 52 push    edx; out
01181078 ff151c114000 call    ds:__imp___vbaVarCmpGt; MSVBVM60
0118107E 50 push    eax; first
0118107F 8d85d8feffff lea     eax, [ebp+var_128]
01181085 50 push    eax; out
01181086 ff156c114000 call    ds:__imp___vbaVarOr; MSVBVM60
0118108C 8d8dc8feffff lea     ecx, [ebp+var_138]
01181092 50 push    eax; right
01181093 51 push    ecx; out
01181094 ff1598114000 call    ds:__imp___vbaVarAnd; MSVBVM60
0118109A 50 push    eax; source
0118109B ff1508114000 call    ds:__imp___vbaBoolVarNull; MSVBVM60
011810A1 8b1d24104000 mov     ebx, ds:__imp___vbaFreeVar; MSVBVM60
011810A7 8d8d58feffff lea     ecx, [ebp+value]; value
011810AD 6689852cfeffff mov     word ptr [ebp+var_1D4], ax
011810B4 ffd3 call    ebx ; __imp___vbaFreeVar; MSVBVM60
011810B6 6683bd2cfeffff00 cmp     word ptr [ebp+var_1D4], 0
011810BE 740a jz      short loc_11810CA
011810C0 c705748f180103000000 mov     dword_1188F74, 3
011810CA 8b15708f1801 mov     edx, dword_1188F70
011810D0 52 push    edx; second
011810D1 688c2a4800 push    offset off_482A8C; first
011810D6 ffd7 call    edi ; __imp___vbaStrCmp; MSVBVM60
011810D8 f7d8 neg     eax
011810DA 1bc0 sbb     eax, eax
011810DC 8d8d78feffff lea     ecx, [ebp+source]
011810E2 40 inc     eax
011810E3 8d95f8feffff lea     edx, [ebp+out]
011810E9 f7d8 neg     eax
011810EB 66898560feffff mov     word ptr [ebp+var_1A0], ax
011810F2 b805800000 mov     eax, 8005h
011810F7 898578feffff mov     [ebp+source], eax
011810FD 898568feffff mov     [ebp+first], eax
01181103 8d8558feffff lea     eax, [ebp+value]
01181109 c78558feffff0b000000 mov     [ebp+value], 0Bh
01181113 50 push    eax; left
01181114 68fc8f1801 push    offset unk_1188FFC; second
01181119 51 push    ecx; first
0118111A 52 push    edx; out
0118111B c78580feffff9a999999 mov     dword ptr [ebp+var_180], 9999999Ah
01181125 c78584feffff9999c93f mov     dword ptr [ebp+var_180+4], 3FC99999h
0118112F c78570feffff66666666 mov     dword ptr [ebp+var_190], 66666666h
01181139 c78574feffff6666e63f mov     dword ptr [ebp+var_190+4], 3FE66666h
01181143 ff153c124000 call    ds:__imp___vbaVarCmpLt; MSVBVM60
01181149 50 push    eax; second
0118114A 8d8568feffff lea     eax, [ebp+first]
01181150 68fc8f1801 push    offset unk_1188FFC; second
01181155 8d8de8feffff lea     ecx, [ebp+left]
0118115B 50 push    eax; first
0118115C 51 push    ecx; out
0118115D ff151c114000 call    ds:__imp___vbaVarCmpGt; MSVBVM60
01181163 8d95d8feffff lea     edx, [ebp+var_128]
01181169 50 push    eax; first
0118116A 52 push    edx; out
0118116B ff156c114000 call    ds:__imp___vbaVarOr; MSVBVM60
01181171 50 push    eax; right
01181172 8d85c8feffff lea     eax, [ebp+var_138]
01181178 50 push    eax; out
01181179 ff1598114000 call    ds:__imp___vbaVarAnd; MSVBVM60
0118117F 50 push    eax; source
01181180 ff1508114000 call    ds:__imp___vbaBoolVarNull; MSVBVM60
01181186 8d8d58feffff lea     ecx, [ebp+value]; value
0118118C 6689852cfeffff mov     word ptr [ebp+var_1D4], ax
01181193 ffd3 call    ebx ; __imp___vbaFreeVar; MSVBVM60
01181195 6683bd2cfeffff00 cmp     word ptr [ebp+var_1D4], 0
0118119D 740a jz      short loc_11811A9
0118119F c705748f180104000000 mov     dword_1188F74, 4
011811A9 8b0d708f1801 mov     ecx, dword_1188F70
011811AF 51 push    ecx; second
011811B0 68982a4800 push    offset off_482A98; first
011811B5 ffd7 call    edi ; __imp___vbaStrCmp; MSVBVM60
011811B7 f7d8 neg     eax
011811B9 1bc0 sbb     eax, eax
011811BB 8d9558feffff lea     edx, [ebp+value]
011811C1 40 inc     eax
011811C2 52 push    edx; left
011811C3 f7d8 neg     eax
011811C5 66898560feffff mov     word ptr [ebp+var_1A0], ax
011811CC b805800000 mov     eax, 8005h
011811D1 898578feffff mov     [ebp+source], eax
011811D7 898568feffff mov     [ebp+first], eax
011811DD 8d8578feffff lea     eax, [ebp+source]
011811E3 68fc8f1801 push    offset unk_1188FFC; second
011811E8 8d8df8feffff lea     ecx, [ebp+out]
011811EE 50 push    eax; first
011811EF 51 push    ecx; out
011811F0 c78558feffff0b000000 mov     [ebp+value], 0Bh
011811FA c78580feffff9a999999 mov     dword ptr [ebp+var_180], 9999999Ah
01181204 c78584feffff9999b93f mov     dword ptr [ebp+var_180+4], 3FB99999h
0118120E c78570feffffec51b81e mov     dword ptr [ebp+var_190], 1EB851ECh
01181218 c78574feffff85ebe13f mov     dword ptr [ebp+var_190+4], 3FE1EB85h
01181222 ff153c124000 call    ds:__imp___vbaVarCmpLt; MSVBVM60
01181228 50 push    eax; second
01181229 8d9568feffff lea     edx, [ebp+first]
0118122F 68fc8f1801 push    offset unk_1188FFC; second
01181234 8d85e8feffff lea     eax, [ebp+left]
0118123A 52 push    edx; first
0118123B 50 push    eax; out
0118123C ff151c114000 call    ds:__imp___vbaVarCmpGt; MSVBVM60
01181242 8d8dd8feffff lea     ecx, [ebp+var_128]
01181248 50 push    eax; first
01181249 51 push    ecx; out
0118124A ff156c114000 call    ds:__imp___vbaVarOr; MSVBVM60
01181250 8d95c8feffff lea     edx, [ebp+var_138]
01181256 50 push    eax; right
01181257 52 push    edx; out
01181258 ff1598114000 call    ds:__imp___vbaVarAnd; MSVBVM60
0118125E 50 push    eax; source
0118125F ff1508114000 call    ds:__imp___vbaBoolVarNull; MSVBVM60
01181265 8d8d58feffff lea     ecx, [ebp+value]; value
0118126B 6689852cfeffff mov     word ptr [ebp+var_1D4], ax
01181272 ffd3 call    ebx ; __imp___vbaFreeVar; MSVBVM60
01181274 6683bd2cfeffff00 cmp     word ptr [ebp+var_1D4], 0
0118127C 740a jz      short loc_1181288
0118127E c705748f180105000000 mov     dword_1188F74, 5
01181288 a1708f1801 mov     eax, dword_1188F70
0118128D 50 push    eax; second
0118128E 680cc74500 push    offset aC4_0; "C4"
01181293 ffd7 call    edi ; __imp___vbaStrCmp; MSVBVM60
01181295 f7d8 neg     eax
01181297 1bc0 sbb     eax, eax
01181299 8d8d58feffff lea     ecx, [ebp+value]
0118129F 40 inc     eax
011812A0 51 push    ecx; left
011812A1 f7d8 neg     eax
011812A3 66898560feffff mov     word ptr [ebp+var_1A0], ax
011812AA b805800000 mov     eax, 8005h
011812AF 898578feffff mov     [ebp+source], eax
011812B5 898568feffff mov     [ebp+first], eax
011812BB 8d9578feffff lea     edx, [ebp+source]
011812C1 68fc8f1801 push    offset unk_1188FFC; second
011812C6 8d85f8feffff lea     eax, [ebp+out]
011812CC 52 push    edx; first
011812CD 50 push    eax; out
011812CE c78558feffff0b000000 mov     [ebp+value], 0Bh
011812D8 c78580feffff00000000 mov     dword ptr [ebp+var_180], 0
011812E2 c78584feffff0000d03f mov     dword ptr [ebp+var_180+4], 3FD00000h
011812EC c78570feffff66666666 mov     dword ptr [ebp+var_190], 66666666h
011812F6 c78574feffff6666e63f mov     dword ptr [ebp+var_190+4], 3FE66666h
01181300 ff153c124000 call    ds:__imp___vbaVarCmpLt; MSVBVM60
01181306 50 push    eax; second
01181307 8d8d68feffff lea     ecx, [ebp+first]
0118130D 68fc8f1801 push    offset unk_1188FFC; second
01181312 8d95e8feffff lea     edx, [ebp+left]
01181318 51 push    ecx; first
01181319 52 push    edx; out
0118131A ff151c114000 call    ds:__imp___vbaVarCmpGt; MSVBVM60
01181320 50 push    eax; first
01181321 8d85d8feffff lea     eax, [ebp+var_128]
01181327 50 push    eax; out
01181328 ff156c114000 call    ds:__imp___vbaVarOr; MSVBVM60
0118132E 8d8dc8feffff lea     ecx, [ebp+var_138]
01181334 50 push    eax; right
01181335 51 push    ecx; out
01181336 ff1598114000 call    ds:__imp___vbaVarAnd; MSVBVM60
0118133C 50 push    eax; source
0118133D ff1508114000 call    ds:__imp___vbaBoolVarNull; MSVBVM60
01181343 8d8d58feffff lea     ecx, [ebp+value]; value
01181349 6689852cfeffff mov     word ptr [ebp+var_1D4], ax
01181350 ffd3 call    ebx ; __imp___vbaFreeVar; MSVBVM60
01181352 6683bd2cfeffff00 cmp     word ptr [ebp+var_1D4], 0
0118135A 0f84a4010000 jz      loc_1181504
01181360 c705748f180106000000 mov     dword_1188F74, 6
0118136A e995010000 jmp     loc_1181504
0118136F 8b15708f1801 mov     edx, dword_1188F70
01181375 8b3d44114000 mov     edi, ds:__imp___vbaStrCmp; MSVBVM60
0118137B 52 push    edx; second
0118137C 6858634500 push    offset dword_456358; first
01181381 ffd7 call    edi ; __imp___vbaStrCmp; MSVBVM60
01181383 f7d8 neg     eax
01181385 1bc0 sbb     eax, eax
01181387 8d8d78feffff lea     ecx, [ebp+source]
0118138D 40 inc     eax
0118138E 8d95f8feffff lea     edx, [ebp+out]
01181394 f7d8 neg     eax
01181396 66898560feffff mov     word ptr [ebp+var_1A0], ax
0118139D b805800000 mov     eax, 8005h
011813A2 898578feffff mov     [ebp+source], eax
011813A8 898568feffff mov     [ebp+first], eax
011813AE 8d8558feffff lea     eax, [ebp+value]
011813B4 c78558feffff0b000000 mov     [ebp+value], 0Bh
011813BE 50 push    eax; left
011813BF 68fc8f1801 push    offset unk_1188FFC; second
011813C4 51 push    ecx; first
011813C5 52 push    edx; out
011813C6 c78580feffff9a999999 mov     dword ptr [ebp+var_180], 9999999Ah
011813D0 c78584feffff9999b93f mov     dword ptr [ebp+var_180+4], 3FB99999h
011813DA c78570feffff66666666 mov     dword ptr [ebp+var_190], 66666666h
011813E4 c78574feffff6666e63f mov     dword ptr [ebp+var_190+4], 3FE66666h
011813EE ff153c124000 call    ds:__imp___vbaVarCmpLt; MSVBVM60
011813F4 50 push    eax; second
011813F5 8d8568feffff lea     eax, [ebp+first]
011813FB 68fc8f1801 push    offset unk_1188FFC; second
01181400 8d8de8feffff lea     ecx, [ebp+left]
01181406 50 push    eax; first
01181407 51 push    ecx; out
01181408 ff151c114000 call    ds:__imp___vbaVarCmpGt; MSVBVM60
0118140E 8d95d8feffff lea     edx, [ebp+var_128]
01181414 50 push    eax; first
01181415 52 push    edx; out
01181416 ff156c114000 call    ds:__imp___vbaVarOr; MSVBVM60
0118141C 50 push    eax; right
0118141D 8d85c8feffff lea     eax, [ebp+var_138]
01181423 50 push    eax; out
01181424 ff1598114000 call    ds:__imp___vbaVarAnd; MSVBVM60
0118142A 50 push    eax; source
0118142B ff1508114000 call    ds:__imp___vbaBoolVarNull; MSVBVM60
01181431 8b1d24104000 mov     ebx, ds:__imp___vbaFreeVar; MSVBVM60
01181437 8d8d58feffff lea     ecx, [ebp+value]; value
0118143D 6689852cfeffff mov     word ptr [ebp+var_1D4], ax
01181444 ffd3 call    ebx ; __imp___vbaFreeVar; MSVBVM60
01181446 6683bd2cfeffff00 cmp     word ptr [ebp+var_1D4], 0
0118144E 740a jz      short loc_118145A
01181450 c705748f180101000000 mov     dword_1188F74, 1
0118145A 8b0d708f1801 mov     ecx, dword_1188F70
01181460 51 push    ecx; second
01181461 686ccf4500 push    offset dword_45CF6C; first
01181466 ffd7 call    edi ; __imp___vbaStrCmp; MSVBVM60
01181468 f7d8 neg     eax
0118146A 1bc0 sbb     eax, eax
0118146C 8d9568feffff lea     edx, [ebp+first]
01181472 40 inc     eax
01181473 52 push    edx; left
01181474 f7d8 neg     eax
01181476 66898570feffff mov     word ptr [ebp+var_190], ax
0118147D 8d8578feffff lea     eax, [ebp+source]
01181483 68dc8f1801 push    offset unk_1188FDC; second
01181488 8d8df8feffff lea     ecx, [ebp+out]
0118148E 50 push    eax; first
0118148F 51 push    ecx; out
01181490 c78568feffff0b000000 mov     [ebp+first], 0Bh
0118149A c78580fefffff6285c8f mov     dword ptr [ebp+var_180], 8F5C28F6h
011814A4 c78584feffffc2f5e83f mov     dword ptr [ebp+var_180+4], 3FE8F5C2h
011814AE c78578feffff05800000 mov     [ebp+source], 8005h
011814B8 ff151c114000 call    ds:__imp___vbaVarCmpGt; MSVBVM60
011814BE 8d95e8feffff lea     edx, [ebp+left]
011814C4 50 push    eax; right
011814C5 52 push    edx; out
011814C6 ff1598114000 call    ds:__imp___vbaVarAnd; MSVBVM60
011814CC 50 push    eax; source
011814CD ff1508114000 call    ds:__imp___vbaBoolVarNull; MSVBVM60
011814D3 8d8d68feffff lea     ecx, [ebp+first]; value
011814D9 6689852cfeffff mov     word ptr [ebp+var_1D4], ax
011814E0 ffd3 call    ebx ; __imp___vbaFreeVar; MSVBVM60
011814E2 6683bd2cfeffff00 cmp     word ptr [ebp+var_1D4], 0
011814EA 7418 jz      short loc_1181504
011814EC c705748f180102000000 mov     dword_1188F74, 2
011814F6 eb0c jmp     short loc_1181504
011814F8 8b3d44114000 mov     edi, ds:__imp___vbaStrCmp; MSVBVM60
011814FE 8b1d24104000 mov     ebx, ds:__imp___vbaFreeVar; MSVBVM60
01181504 a1748f1801 mov     eax, dword_1188F74
01181509 85c0 test    eax, eax
0118150B 0f8f47110000 jg      loc_1182658
01181511 a1788f1801 mov     eax, dword_1188F78
01181516 48 dec     eax
01181517 0f84440c0000 jz      loc_1182161
0118151D 48 dec     eax
0118151E 0f8534110000 jnz     loc_1182658
01181524 a1708f1801 mov     eax, dword_1188F70
01181529 50 push    eax; second
0118152A 6858634500 push    offset dword_456358; first
0118152F ffd7 call    edi ; __imp___vbaStrCmp; MSVBVM60
01181531 85c0 test    eax, eax
01181533 0f8502010000 jnz     loc_118163B
01181539 8b3da0114000 mov     edi, ds:__imp___vbaVarMul; MSVBVM60
0118153F 8d8d78feffff lea     ecx, [ebp+source]
01181545 51 push    ecx; left
01181546 8d95f8feffff lea     edx, [ebp+out]
0118154C bb05000000 mov     ebx, 5
01181551 684c901801 push    offset unk_118904C; right
01181556 52 push    edx; out
01181557 c78580feffff14000000 mov     dword ptr [ebp+var_180], 14h
01181561 c78578feffff02000000 mov     [ebp+source], 2
0118156B c78570feffff66666666 mov     dword ptr [ebp+var_190], 66666666h
01181575 c78574feffff66660a40 mov     dword ptr [ebp+var_190+4], 400A6666h
0118157F 899d68feffff mov     [ebp+first], ebx
01181585 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
01181587 50 push    eax; left
01181588 8d8568feffff lea     eax, [ebp+first]
0118158E 68fc8f1801 push    offset unk_1188FFC; left
01181593 8d8de8feffff lea     ecx, [ebp+left]
01181599 50 push    eax; right
0118159A 51 push    ecx; out
0118159B ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
011815A1 8d95d8feffff lea     edx, [ebp+var_128]
011815A7 50 push    eax; right
011815A8 52 push    edx; out
011815A9 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
011815AB 8bd0 mov     edx, eax; source
011815AD 8d8dc8feffff lea     ecx, [ebp+var_138]; out
011815B3 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
011815B5 8d85c8feffff lea     eax, [ebp+var_138]
011815BB 6a02 push    2; decimal_places
011815BD 8d8db8feffff lea     ecx, [ebp+var_148]
011815C3 50 push    eax; value
011815C4 51 push    ecx; out
011815C5 ff15c8114000 call    ds:__imp_rtcRound
011815CB 8d95b8feffff lea     edx, [ebp+var_148]; source
011815D1 8d4d90 lea     ecx, [ebp+right]; out
011815D4 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
011815D6 8d8dc8feffff lea     ecx, [ebp+var_138]; value
011815DC ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
011815E2 688c8f1801 push    offset unk_1188F8C
011815E7 8d5590 lea     edx, [ebp+right]
011815EA 684c901801 push    offset unk_118904C; left
011815EF 8d85f8feffff lea     eax, [ebp+out]
011815F5 899d78feffff mov     [ebp+source], ebx
011815FB 8b1dc0114000 mov     ebx, ds:__imp___vbaVarDiv; MSVBVM60
01181601 52 push    edx; right
01181602 50 push    eax; out
01181603 c78580feffffd7a3703d mov     dword ptr [ebp+var_180], 3D70A3D7h
0118160D c78584feffff0ad7d33f mov     dword ptr [ebp+var_180+4], 3FD3D70Ah
01181617 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
01181619 8d8d78feffff lea     ecx, [ebp+source]
0118161F 50 push    eax; left
01181620 8d95e8feffff lea     edx, [ebp+left]
01181626 51 push    ecx; right
01181627 52 push    edx; out
01181628 ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
0118162E 50 push    eax
0118162F 8d85d8feffff lea     eax, [ebp+var_128]
01181635 50 push    eax
01181636 e933010000 jmp     loc_118176E
0118163B 8b15708f1801 mov     edx, dword_1188F70; source
01181641 8d8d08feffff lea     ecx, [ebp+second]; out
01181647 ff152c124000 call    ds:__imp___vbaStrCopy; MSVBVM60
0118164D 8b8d08feffff mov     ecx, [ebp+second]
01181653 51 push    ecx; second
01181654 68802a4800 push    offset aB4; "B4"
01181659 ffd7 call    edi ; __imp___vbaStrCmp; MSVBVM60
0118165B 85c0 test    eax, eax
0118165D 7522 jnz     short loc_1181681
0118165F 8d9540ffffff lea     edx, [ebp+raw_slot_3]
01181665 8d8520ffffff lea     eax, [ebp+raw_slot_2]
0118166B 52 push    edx; raw_slot_3
0118166C 50 push    eax; raw_slot_2
0118166D 681c781801 push    offset unk_118781C; raw_slot_1
01181672 68fc8f1801 push    offset unk_1188FFC; raw_slot_0
01181677 e8642e0000 call    sub_11844E0
0118167C e982000000 jmp     loc_1181703
01181681 8b8d08feffff mov     ecx, [ebp+second]
01181687 51 push    ecx; second
01181688 688c2a4800 push    offset off_482A8C; first
0118168D ffd7 call    edi ; __imp___vbaStrCmp; MSVBVM60
0118168F 85c0 test    eax, eax
01181691 751a jnz     short loc_11816AD
01181693 8d9540ffffff lea     edx, [ebp+raw_slot_3]
01181699 8d8520ffffff lea     eax, [ebp+raw_slot_2]
0118169F 52 push    edx; raw_slot_2
011816A0 50 push    eax; raw_slot_1
011816A1 68fc8f1801 push    offset unk_1188FFC; raw_slot_0
011816A6 e81597ffff call    sub_117ADC0
011816AB eb56 jmp     short loc_1181703
011816AD 8b8d08feffff mov     ecx, [ebp+second]
011816B3 51 push    ecx; second
011816B4 68982a4800 push    offset off_482A98; first
011816B9 ffd7 call    edi ; __imp___vbaStrCmp; MSVBVM60
011816BB 85c0 test    eax, eax
011816BD 751a jnz     short loc_11816D9
011816BF 8d9540ffffff lea     edx, [ebp+raw_slot_3]
011816C5 8d8520ffffff lea     eax, [ebp+raw_slot_2]
011816CB 52 push    edx; raw_slot_2
011816CC 50 push    eax; raw_slot_1
011816CD 68fc8f1801 push    offset unk_1188FFC; raw_slot_0
011816D2 e8a9b3ffff call    sub_117CA80
011816D7 eb2a jmp     short loc_1181703
011816D9 8b8d08feffff mov     ecx, [ebp+second]
011816DF 51 push    ecx; second
011816E0 680cc74500 push    offset aC4_0; "C4"
011816E5 ffd7 call    edi ; __imp___vbaStrCmp; MSVBVM60
011816E7 85c0 test    eax, eax
011816E9 7518 jnz     short loc_1181703
011816EB 8d9540ffffff lea     edx, [ebp+raw_slot_3]
011816F1 8d8520ffffff lea     eax, [ebp+raw_slot_2]
011816F7 52 push    edx; raw_slot_2
011816F8 50 push    eax; raw_slot_1
011816F9 68fc8f1801 push    offset unk_1188FFC; raw_slot_0
011816FE e81dd0ffff call    sub_117E720
01181703 8b1dc0114000 mov     ebx, ds:__imp___vbaVarDiv; MSVBVM60
01181709 8d8d40ffffff lea     ecx, [ebp+raw_slot_3]
0118170F 684c901801 push    offset unk_118904C; left
01181714 8d95f8feffff lea     edx, [ebp+out]
0118171A 51 push    ecx; right
0118171B 52 push    edx; out
0118171C ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
0118171E 8bd0 mov     edx, eax; source
01181720 8d8de8feffff lea     ecx, [ebp+left]; out
01181726 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181728 8d85e8feffff lea     eax, [ebp+left]
0118172E 6a02 push    2; decimal_places
01181730 8d8dd8feffff lea     ecx, [ebp+var_128]
01181736 50 push    eax; value
01181737 51 push    ecx; out
01181738 ff15c8114000 call    ds:__imp_rtcRound
0118173E 8d95d8feffff lea     edx, [ebp+var_128]; source
01181744 8d4d90 lea     ecx, [ebp+right]; out
01181747 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181749 8d8de8feffff lea     ecx, [ebp+left]; value
0118174F ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
01181755 8b3da0114000 mov     edi, ds:__imp___vbaVarMul; MSVBVM60
0118175B 8d9520ffffff lea     edx, [ebp+raw_slot_2]
01181761 52 push    edx; left
01181762 8d85f8feffff lea     eax, [ebp+out]
01181768 688c8f1801 push    offset unk_1188F8C; right
0118176D 50 push    eax; out
0118176E ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
01181770 8bd0 mov     edx, eax; source
01181772 8d8d70ffffff lea     ecx, [ebp+var_90]; out
01181778 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0118177A 8d4d90 lea     ecx, [ebp+right]
0118177D 8d9578feffff lea     edx, [ebp+source]
01181783 51 push    ecx; left
01181784 8d85f8feffff lea     eax, [ebp+out]
0118178A 52 push    edx; right
0118178B 50 push    eax; out
0118178C c78580feffffe8030000 mov     dword ptr [ebp+var_180], 3E8h
01181796 c78578feffff02000000 mov     [ebp+source], 2
011817A0 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
011817A2 8bd0 mov     edx, eax; source
011817A4 8d4dc0 lea     ecx, [ebp+var_40]; out
011817A7 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
011817A9 a1b4901801 mov     eax, dword_11890B4
011817AE 85c0 test    eax, eax
011817B0 7515 jnz     short loc_11817C7
011817B2 68b4901801 push    offset dword_11890B4; instance
011817B7 687c044300 push    offset dword_43047C; object_info
011817BC ff1518124000 call    ds:__imp___vbaNew2; MSVBVM60
011817C2 a1b4901801 mov     eax, dword_11890B4
011817C7 8b08 mov     ecx, [eax]
011817C9 50 push    eax
011817CA ff9148030000 call    dword ptr [ecx+348h]
011817D0 8d9514ffffff lea     edx, [ebp+var_EC]
011817D6 50 push    eax; object
011817D7 52 push    edx; out
011817D8 ff15e4104000 call    ds:__imp___vbaObjSet; MSVBVM60
011817DE 8b08 mov     ecx, [eax]
011817E0 8d9510ffffff lea     edx, [ebp+object]
011817E6 52 push    edx
011817E7 6a1d push    1Dh
011817E9 50 push    eax
011817EA 89852cfeffff mov     [ebp+var_1D4], eax
011817F0 ff5140 call    dword ptr [ecx+40h]
011817F3 85c0 test    eax, eax
011817F5 dbe2 fnclex
011817F7 7d15 jge     short loc_118180E
011817F9 8b8d2cfeffff mov     ecx, [ebp+var_1D4]
011817FF 6a40 push    40h ; '@'; method_offset
01181801 6868214500 push    offset dword_452168; iid
01181806 51 push    ecx; object
01181807 50 push    eax; status
01181808 ff15a0104000 call    ds:__imp___vbaHresultCheckObj; MSVBVM60
0118180E 8b8510ffffff mov     eax, [ebp+object]
01181814 8d8d1cffffff lea     ecx, [ebp+string]
0118181A 51 push    ecx
0118181B 50 push    eax
0118181C 8b10 mov     edx, [eax]
0118181E 898524feffff mov     [ebp+var_1DC], eax
01181824 ff5250 call    dword ptr [edx+50h]
01181827 85c0 test    eax, eax
01181829 dbe2 fnclex
0118182B 7d15 jge     short loc_1181842
0118182D 8b9524feffff mov     edx, [ebp+var_1DC]
01181833 6a50 push    50h ; 'P'; method_offset
01181835 68f0074500 push    offset dword_4507F0; iid
0118183A 52 push    edx; object
0118183B 50 push    eax; status
0118183C ff15a0104000 call    ds:__imp___vbaHresultCheckObj; MSVBVM60
01181842 a1b4901801 mov     eax, dword_11890B4
01181847 85c0 test    eax, eax
01181849 7515 jnz     short loc_1181860
0118184B 68b4901801 push    offset dword_11890B4; instance
01181850 687c044300 push    offset dword_43047C; object_info
01181855 ff1518124000 call    ds:__imp___vbaNew2; MSVBVM60
0118185B a1b4901801 mov     eax, dword_11890B4
01181860 8b08 mov     ecx, [eax]
01181862 50 push    eax
01181863 ff9134030000 call    dword ptr [ecx+334h]
01181869 8d950cffffff lea     edx, [ebp+var_F4]
0118186F 50 push    eax; object
01181870 52 push    edx; out
01181871 ff15e4104000 call    ds:__imp___vbaObjSet; MSVBVM60
01181877 8b08 mov     ecx, [eax]
01181879 8d9508ffffff lea     edx, [ebp+var_F8]
0118187F 52 push    edx
01181880 6a1d push    1Dh
01181882 50 push    eax
01181883 89851cfeffff mov     [ebp+var_1E4], eax
01181889 ff5140 call    dword ptr [ecx+40h]
0118188C 85c0 test    eax, eax
0118188E dbe2 fnclex
01181890 7d15 jge     short loc_11818A7
01181892 8b8d1cfeffff mov     ecx, [ebp+var_1E4]
01181898 6a40 push    40h ; '@'; method_offset
0118189A 6868214500 push    offset dword_452168; iid
0118189F 51 push    ecx; object
011818A0 50 push    eax; status
011818A1 ff15a0104000 call    ds:__imp___vbaHresultCheckObj; MSVBVM60
011818A7 8b8508ffffff mov     eax, [ebp+var_F8]
011818AD 8d8d18ffffff lea     ecx, [ebp+var_E8]
011818B3 51 push    ecx
011818B4 50 push    eax
011818B5 8b10 mov     edx, [eax]
011818B7 898514feffff mov     [ebp+var_1EC], eax
011818BD ff92a0000000 call    dword ptr [edx+0A0h]
011818C3 85c0 test    eax, eax
011818C5 dbe2 fnclex
011818C7 7d18 jge     short loc_11818E1
011818C9 8b9514feffff mov     edx, [ebp+var_1EC]
011818CF 68a0000000 push    0A0h; method_offset
011818D4 68dc324500 push    offset dword_4532DC; iid
011818D9 52 push    edx; object
011818DA 50 push    eax; status
011818DB ff15a0104000 call    ds:__imp___vbaHresultCheckObj; MSVBVM60
011818E1 8b8518ffffff mov     eax, [ebp+var_E8]
011818E7 50 push    eax; string
011818E8 ff1514124000 call    ds:__imp___vbaR8Str; MSVBVM60
011818EE dc1d78144000 fcomp   ds:dbl_401478
011818F4 c785f8fdffff01000000 mov     [ebp+var_208], 1
011818FE dfe0 fnstsw  ax
01181900 f6c441 test    ah, 41h
01181903 740a jz      short loc_118190F
01181905 c785f8fdffff00000000 mov     [ebp+var_208], 0
0118190F 8b8d1cffffff mov     ecx, [ebp+string]
01181915 51 push    ecx; second
01181916 6894574500 push    offset off_455794; first
0118191B ff1544114000 call    ds:__imp___vbaStrCmp; MSVBVM60
01181921 8b8df8fdffff mov     ecx, [ebp+var_208]
01181927 8d9518ffffff lea     edx, [ebp+var_E8]
0118192D f7d8 neg     eax
0118192F 1bc0 sbb     eax, eax
01181931 52 push    edx
01181932 40 inc     eax
01181933 f7d8 neg     eax
01181935 f7d9 neg     ecx
01181937 23c1 and     eax, ecx
01181939 89850cfeffff mov     [ebp+var_1F4], eax
0118193F 8d851cffffff lea     eax, [ebp+string]
01181945 50 push    eax
01181946 6a02 push    2; count
01181948 ff1538124000 call    ds:__imp___vbaFreeStrList; MSVBVM60
0118194E 8d8d08ffffff lea     ecx, [ebp+var_F8]
01181954 8d950cffffff lea     edx, [ebp+var_F4]
0118195A 51 push    ecx
0118195B 8d8510ffffff lea     eax, [ebp+object]
01181961 52 push    edx
01181962 8d8d14ffffff lea     ecx, [ebp+var_EC]
01181968 50 push    eax
01181969 51 push    ecx
0118196A 6a04 push    4; count
0118196C ff1560104000 call    ds:__imp___vbaFreeObjList; MSVBVM60
01181972 83c420 add     esp, 20h
01181975 6683bd0cfeffff00 cmp     word ptr [ebp+var_1F4], 0
0118197D 0f84f3000000 jz      loc_1181A76
01181983 a1b4901801 mov     eax, dword_11890B4
01181988 85c0 test    eax, eax
0118198A 7515 jnz     short loc_11819A1
0118198C 68b4901801 push    offset dword_11890B4; instance
01181991 687c044300 push    offset dword_43047C; object_info
01181996 ff1518124000 call    ds:__imp___vbaNew2; MSVBVM60
0118199C a1b4901801 mov     eax, dword_11890B4
011819A1 8b10 mov     edx, [eax]
011819A3 50 push    eax
011819A4 ff9234030000 call    dword ptr [edx+334h]
011819AA 50 push    eax; object
011819AB 8d8514ffffff lea     eax, [ebp+var_EC]
011819B1 50 push    eax; out
011819B2 ff15e4104000 call    ds:__imp___vbaObjSet; MSVBVM60
011819B8 8b08 mov     ecx, [eax]
011819BA 8d9510ffffff lea     edx, [ebp+object]
011819C0 52 push    edx
011819C1 6a1d push    1Dh
011819C3 50 push    eax
011819C4 89852cfeffff mov     [ebp+var_1D4], eax
011819CA ff5140 call    dword ptr [ecx+40h]
011819CD 85c0 test    eax, eax
011819CF dbe2 fnclex
011819D1 7d15 jge     short loc_11819E8
011819D3 8b8d2cfeffff mov     ecx, [ebp+var_1D4]
011819D9 6a40 push    40h ; '@'; method_offset
011819DB 6868214500 push    offset dword_452168; iid
011819E0 51 push    ecx; object
011819E1 50 push    eax; status
011819E2 ff15a0104000 call    ds:__imp___vbaHresultCheckObj; MSVBVM60
011819E8 8b8510ffffff mov     eax, [ebp+object]
011819EE 8d8d1cffffff lea     ecx, [ebp+string]
011819F4 51 push    ecx
011819F5 50 push    eax
011819F6 8b10 mov     edx, [eax]
011819F8 898524feffff mov     [ebp+var_1DC], eax
011819FE ff92a0000000 call    dword ptr [edx+0A0h]
01181A04 85c0 test    eax, eax
01181A06 dbe2 fnclex
01181A08 7d18 jge     short loc_1181A22
01181A0A 8b9524feffff mov     edx, [ebp+var_1DC]
01181A10 68a0000000 push    0A0h; method_offset
01181A15 68dc324500 push    offset dword_4532DC; iid
01181A1A 52 push    edx; object
01181A1B 50 push    eax; status
01181A1C ff15a0104000 call    ds:__imp___vbaHresultCheckObj; MSVBVM60
01181A22 8b851cffffff mov     eax, [ebp+string]
01181A28 50 push    eax; string
01181A29 ff1514124000 call    ds:__imp___vbaR8Str; MSVBVM60
01181A2F dd9d80feffff fstp    [ebp+var_180]
01181A35 8d9578feffff lea     edx, [ebp+source]; source
01181A3B b9408f1801 mov     ecx, offset unk_1188F40; out
01181A40 c78578feffff05000000 mov     [ebp+source], 5
01181A4A ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181A4C 8d8d1cffffff lea     ecx, [ebp+string]; string
01181A52 ff15ec124000 call    ds:__imp___vbaFreeStr; MSVBVM60
01181A58 8d8d10ffffff lea     ecx, [ebp+object]
01181A5E 8d9514ffffff lea     edx, [ebp+var_EC]
01181A64 51 push    ecx
01181A65 52 push    edx
01181A66 6a02 push    2; count
01181A68 ff1560104000 call    ds:__imp___vbaFreeObjList; MSVBVM60
01181A6E 83c40c add     esp, 0Ch
01181A71 e984000000 jmp     loc_1181AFA
01181A76 b802000000 mov     eax, 2
01181A7B 683c901801 push    offset unk_118903C; left
01181A80 898578feffff mov     [ebp+source], eax
01181A86 898568feffff mov     [ebp+first], eax
01181A8C 8d8578feffff lea     eax, [ebp+source]
01181A92 8d8df8feffff lea     ecx, [ebp+out]
01181A98 50 push    eax; right
01181A99 51 push    ecx; out
01181A9A c78580feffff10270000 mov     dword ptr [ebp+var_180], 2710h
01181AA4 c78570feffff04000000 mov     dword ptr [ebp+var_190], 4
01181AAE ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
01181AB0 50 push    eax; left
01181AB1 8d9568feffff lea     edx, [ebp+first]
01181AB7 8d85e8feffff lea     eax, [ebp+left]
01181ABD 52 push    edx; right
01181ABE 50 push    eax; out
01181ABF ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
01181AC1 8bd0 mov     edx, eax; source
01181AC3 8d8dd8feffff lea     ecx, [ebp+var_128]; out
01181AC9 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181ACB 8d8dd8feffff lea     ecx, [ebp+var_128]
01181AD1 6a02 push    2; decimal_places
01181AD3 8d95c8feffff lea     edx, [ebp+var_138]
01181AD9 51 push    ecx; value
01181ADA 52 push    edx; out
01181ADB ff15c8114000 call    ds:__imp_rtcRound
01181AE1 8d95c8feffff lea     edx, [ebp+var_138]; source
01181AE7 b9408f1801 mov     ecx, offset unk_1188F40; out
01181AEC ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181AEE 8d8dd8feffff lea     ecx, [ebp+var_128]; value
01181AF4 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
01181AFA a160771801 mov     eax, dword ptr base
01181AFF 8b0d64771801 mov     ecx, dword ptr base+4
01181B05 898560feffff mov     dword ptr [ebp+var_1A0], eax
01181B0B 8d9558feffff lea     edx, [ebp+value]
01181B11 68408f1801 push    offset unk_1188F40; left
01181B16 8d85a8feffff lea     eax, [ebp+var_158]
01181B1C 52 push    edx; right
01181B1D 50 push    eax; out
01181B1E 898d64feffff mov     dword ptr [ebp+var_1A0+4], ecx
01181B24 c78558feffff05000000 mov     [ebp+value], 5
01181B2E ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
01181B30 50 push    eax; source
01181B31 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
01181B37 d9fa fsqrt
01181B39 b905000000 mov     ecx, 5
01181B3E b802000000 mov     eax, 2
01181B43 898d78feffff mov     [ebp+source], ecx
01181B49 898d48feffff mov     [ebp+var_1B8], ecx
01181B4F 8d8d78feffff lea     ecx, [ebp+source]
01181B55 898570feffff mov     dword ptr [ebp+var_190], eax
01181B5B 898568feffff mov     [ebp+first], eax
01181B61 6824701801 push    offset unk_1187024; left
01181B66 8d9570ffffff lea     edx, [ebp+var_90]
01181B6C 51 push    ecx; left
01181B6D 8d85f8feffff lea     eax, [ebp+out]
01181B73 52 push    edx; right
01181B74 50 push    eax; out
01181B75 dd0560771801 fld     base
01181B7B dcc0 fadd    st, st
01181B7D dd9d80feffff fstp    [ebp+var_180]
01181B83 dc0d18534100 fmul    ds:dbl_415318
01181B89 dd9d50feffff fstp    [ebp+var_1B0]
01181B8F ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
01181B91 8d8de8feffff lea     ecx, [ebp+left]
01181B97 50 push    eax; right
01181B98 51 push    ecx; out
01181B99 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
01181B9B 50 push    eax; left
01181B9C 8d9568feffff lea     edx, [ebp+first]
01181BA2 8d85d8feffff lea     eax, [ebp+var_128]
01181BA8 52 push    edx; right
01181BA9 50 push    eax; out
01181BAA ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
01181BB0 50 push    eax; left
01181BB1 8d8dc8feffff lea     ecx, [ebp+var_138]
01181BB7 68408f1801 push    offset unk_1188F40; right
01181BBC 51 push    ecx; out
01181BBD ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
01181BBF 50 push    eax; left
01181BC0 8d55c0 lea     edx, [ebp+var_40]
01181BC3 8d85b8feffff lea     eax, [ebp+var_148]
01181BC9 52 push    edx; right
01181BCA 50 push    eax; out
01181BCB ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
01181BCD 8d8d48feffff lea     ecx, [ebp+var_1B8]
01181BD3 50 push    eax; left
01181BD4 8d9598feffff lea     edx, [ebp+var_168]
01181BDA 51 push    ecx; right
01181BDB 52 push    edx; out
01181BDC ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
01181BE2 8bd0 mov     edx, eax; source
01181BE4 b9ac8f1801 mov     ecx, offset unk_1188FAC; out
01181BE9 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181BEB dd05d0144000 fld     ds:dbl_4014D0
01181BF1 833d0070180100 cmp     dword_1187000, 0
01181BF8 7508 jnz     short loc_1181C02
01181BFA dc35b0154000 fdiv    ds:dbl_4015B0
01181C00 eb11 jmp     short loc_1181C13
01181C02 ff35b4154000 push    dword ptr ds:dbl_4015B0+4
01181C08 ff35b0154000 push    dword ptr ds:dbl_4015B0; denominator
01181C0E e8915529ff call    _adj_fdiv_m64
01181C13 8b0d60771801 mov     ecx, dword ptr base
01181C19 8b1564771801 mov     edx, dword ptr base+4
01181C1F 898d70feffff mov     dword ptr [ebp+var_190], ecx
01181C25 b905000000 mov     ecx, 5
01181C2A 898d68feffff mov     [ebp+first], ecx
01181C30 898d58feffff mov     [ebp+value], ecx
01181C36 b802000000 mov     eax, 2
01181C3B b964000000 mov     ecx, 64h ; 'd'
01181C40 c78580feffff04000000 mov     dword ptr [ebp+var_180], 4
01181C4A 898578feffff mov     [ebp+source], eax
01181C50 899574feffff mov     dword ptr [ebp+var_190+4], edx
01181C56 898d50feffff mov     dword ptr [ebp+var_1B0], ecx
01181C5C dd9d60feffff fstp    [ebp+var_1A0]
01181C62 898548feffff mov     [ebp+var_1B8], eax
01181C68 898538feffff mov     [ebp+var_1C8], eax
01181C6E 898d40feffff mov     [ebp+var_1C0], ecx
01181C74 8d45c0 lea     eax, [ebp+var_40]
01181C77 8d8d78feffff lea     ecx, [ebp+source]
01181C7D 50 push    eax; left
01181C7E 8d95f8feffff lea     edx, [ebp+out]
01181C84 51 push    ecx; right
01181C85 52 push    edx; out
01181C86 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
01181C88 50 push    eax; left
01181C89 8d8568feffff lea     eax, [ebp+first]
01181C8F 8d8de8feffff lea     ecx, [ebp+left]
01181C95 50 push    eax; right
01181C96 51 push    ecx; out
01181C97 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
01181C99 50 push    eax; left
01181C9A 8d9558feffff lea     edx, [ebp+value]
01181CA0 8d85d8feffff lea     eax, [ebp+var_128]
01181CA6 52 push    edx; right
01181CA7 50 push    eax; out
01181CA8 ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
01181CAE 8d8d48feffff lea     ecx, [ebp+var_1B8]
01181CB4 50 push    eax; left
01181CB5 8d95c8feffff lea     edx, [ebp+var_138]
01181CBB 51 push    ecx; right
01181CBC 52 push    edx; out
01181CBD ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
01181CBF 50 push    eax; value
01181CC0 8d85b8feffff lea     eax, [ebp+var_148]
01181CC6 50 push    eax; out
01181CC7 ff1520124000 call    ds:__imp___vbaVarInt; MSVBVM60
01181CCD 8d8d38feffff lea     ecx, [ebp+var_1C8]
01181CD3 50 push    eax; left
01181CD4 8d95a8feffff lea     edx, [ebp+var_158]
01181CDA 51 push    ecx; right
01181CDB 52 push    edx; out
01181CDC ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
01181CDE 8bd0 mov     edx, eax; source
01181CE0 8d8d98feffff lea     ecx, [ebp+var_168]; out
01181CE6 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181CE8 8d8598feffff lea     eax, [ebp+var_168]
01181CEE 6a02 push    2; decimal_places
01181CF0 8d8d88feffff lea     ecx, [ebp+var_178]
01181CF6 50 push    eax; value
01181CF7 51 push    ecx; out
01181CF8 ff15c8114000 call    ds:__imp_rtcRound
01181CFE 8d9588feffff lea     edx, [ebp+var_178]; source
01181D04 8d4db0 lea     ecx, [ebp+var_50]; out
01181D07 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181D09 8d8d98feffff lea     ecx, [ebp+var_168]; value
01181D0F ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
01181D15 b802000000 mov     eax, 2
01181D1A b964000000 mov     ecx, 64h ; 'd'
01181D1F 8d55c0 lea     edx, [ebp+var_40]
01181D22 898578feffff mov     [ebp+source], eax
01181D28 898568feffff mov     [ebp+first], eax
01181D2E 898558feffff mov     [ebp+value], eax
01181D34 898d70feffff mov     dword ptr [ebp+var_190], ecx
01181D3A 898d60feffff mov     dword ptr [ebp+var_1A0], ecx
01181D40 52 push    edx; left
01181D41 8d8578feffff lea     eax, [ebp+source]
01181D47 683c901801 push    offset unk_118903C; left
01181D4C 8d8df8feffff lea     ecx, [ebp+out]
01181D52 50 push    eax; right
01181D53 51 push    ecx; out
01181D54 c78580feffff10270000 mov     dword ptr [ebp+var_180], 2710h
01181D5E ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
01181D60 8d95e8feffff lea     edx, [ebp+left]
01181D66 50 push    eax; right
01181D67 52 push    edx; out
01181D68 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
01181D6A 50 push    eax; left
01181D6B 8d8568feffff lea     eax, [ebp+first]
01181D71 8d8dd8feffff lea     ecx, [ebp+var_128]
01181D77 50 push    eax; right
01181D78 51 push    ecx; out
01181D79 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
01181D7B 8d95c8feffff lea     edx, [ebp+var_138]
01181D81 50 push    eax; value
01181D82 52 push    edx; out
01181D83 ff1520124000 call    ds:__imp___vbaVarInt; MSVBVM60
01181D89 50 push    eax; left
01181D8A 8d8558feffff lea     eax, [ebp+value]
01181D90 8d8db8feffff lea     ecx, [ebp+var_148]
01181D96 50 push    eax; right
01181D97 51 push    ecx; out
01181D98 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
01181D9A 8bd0 mov     edx, eax; source
01181D9C 8d8da8feffff lea     ecx, [ebp+var_158]; out
01181DA2 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181DA4 8d95a8feffff lea     edx, [ebp+var_158]
01181DAA 6a02 push    2; decimal_places
01181DAC 8d8598feffff lea     eax, [ebp+var_168]
01181DB2 52 push    edx; value
01181DB3 50 push    eax; out
01181DB4 ff15c8114000 call    ds:__imp_rtcRound
01181DBA 8d9598feffff lea     edx, [ebp+var_168]; source
01181DC0 8d4da0 lea     ecx, [ebp+var_60]; out
01181DC3 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181DC5 8d8da8feffff lea     ecx, [ebp+var_158]; value
01181DCB ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
01181DD1 8d4db0 lea     ecx, [ebp+var_50]
01181DD4 8d55a0 lea     edx, [ebp+var_60]
01181DD7 51 push    ecx; left
01181DD8 52 push    edx; right
01181DD9 ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
01181DDF 6685c0 test    ax, ax
01181DE2 8d55b0 lea     edx, [ebp+var_50]
01181DE5 7503 jnz     short loc_1181DEA
01181DE7 8d55a0 lea     edx, [ebp+var_60]; source
01181DEA 8d8d50ffffff lea     ecx, [ebp+var_B0]; out
01181DF0 ff158c124000 call    ds:__imp___vbaVarCopy; MSVBVM60
01181DF6 8d8550ffffff lea     eax, [ebp+var_B0]
01181DFC 8d8d78feffff lea     ecx, [ebp+source]
01181E02 50 push    eax; left
01181E03 51 push    ecx; right
01181E04 c78580feffff7b14ae47 mov     dword ptr [ebp+var_180], 47AE147Bh
01181E0E c78584feffffe17a843f mov     dword ptr [ebp+var_180+4], 3F847AE1h
01181E18 c78578feffff05800000 mov     [ebp+source], 8005h
01181E22 ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
01181E28 6685c0 test    ax, ax
01181E2B 7416 jz      short loc_1181E43
01181E2D c78580feffff7b14ae47 mov     dword ptr [ebp+var_180], 47AE147Bh
01181E37 c78584feffffe17a843f mov     dword ptr [ebp+var_180+4], 3F847AE1h
01181E41 eb4b jmp     short loc_1181E8E
01181E43 8d9550ffffff lea     edx, [ebp+var_B0]
01181E49 8d8578feffff lea     eax, [ebp+source]
01181E4F 52 push    edx; left
01181E50 50 push    eax; right
01181E51 c78580feffff713d0ad7 mov     dword ptr [ebp+var_180], 0D70A3D71h
01181E5B c78584feffffff69f840 mov     dword ptr [ebp+var_180+4], 40F869FFh
01181E65 c78578feffff05800000 mov     [ebp+source], 8005h
01181E6F ff1500104000 call    ds:__imp___vbaVarTstGt; MSVBVM60
01181E75 6685c0 test    ax, ax
01181E78 742c jz      short loc_1181EA6
01181E7A c78580feffff713d0ad7 mov     dword ptr [ebp+var_180], 0D70A3D71h
01181E84 c78584feffffff69f840 mov     dword ptr [ebp+var_180+4], 40F869FFh
01181E8E 8d9578feffff lea     edx, [ebp+source]; source
01181E94 8d8d50ffffff lea     ecx, [ebp+var_B0]; out
01181E9A c78578feffff05000000 mov     [ebp+source], 5
01181EA4 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181EA6 8d4dc0 lea     ecx, [ebp+var_40]
01181EA9 8d9550ffffff lea     edx, [ebp+var_B0]
01181EAF 51 push    ecx; left
01181EB0 8d85f8feffff lea     eax, [ebp+out]
01181EB6 52 push    edx; right
01181EB7 50 push    eax; out
01181EB8 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
01181EBA 8bd0 mov     edx, eax; source
01181EBC 8d4dd0 lea     ecx, [ebp+var_30]; out
01181EBF ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181EC1 8d4dc0 lea     ecx, [ebp+var_40]
01181EC4 b802000000 mov     eax, 2
01181EC9 51 push    ecx; left
01181ECA 898580feffff mov     dword ptr [ebp+var_180], eax
01181ED0 898578feffff mov     [ebp+source], eax
01181ED6 6844701801 push    offset unk_1187044; left
01181EDB 8d9578feffff lea     edx, [ebp+source]
01181EE1 6824701801 push    offset unk_1187024; left
01181EE6 8d85f8feffff lea     eax, [ebp+out]
01181EEC 52 push    edx; right
01181EED 50 push    eax; out
01181EEE ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
01181EF4 8d8de8feffff lea     ecx, [ebp+left]
01181EFA 50 push    eax; right
01181EFB 51 push    ecx; out
01181EFC ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
01181EFE 8d95d8feffff lea     edx, [ebp+var_128]
01181F04 50 push    eax; right
01181F05 52 push    edx; out
01181F06 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
01181F08 8bd0 mov     edx, eax; source
01181F0A b97c711801 mov     ecx, offset unk_118717C; out
01181F0F ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181F11 8d5590 lea     edx, [ebp+right]; source
01181F14 b95c901801 mov     ecx, offset unk_118905C; out
01181F19 ff158c124000 call    ds:__imp___vbaVarCopy; MSVBVM60
01181F1F 8d55d0 lea     edx, [ebp+var_30]; source
01181F22 b9508f1801 mov     ecx, offset unk_1188F50; out
01181F27 ff158c124000 call    ds:__imp___vbaVarCopy; MSVBVM60
01181F2D 8d9550ffffff lea     edx, [ebp+var_B0]; source
01181F33 b9bc8f1801 mov     ecx, offset unk_1188FBC; out
01181F38 ff158c124000 call    ds:__imp___vbaVarCopy; MSVBVM60
01181F3E 8d9578feffff lea     edx, [ebp+source]; source
01181F44 8d4db0 lea     ecx, [ebp+var_50]; out
01181F47 c78580feffff00000000 mov     dword ptr [ebp+var_180], 0
01181F51 c78578feffff02000000 mov     [ebp+source], 2
01181F5B ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181F5D b802000000 mov     eax, 2
01181F62 8d8df8feffff lea     ecx, [ebp+out]
01181F68 898580feffff mov     dword ptr [ebp+var_180], eax
01181F6E 898578feffff mov     [ebp+source], eax
01181F74 8d8578feffff lea     eax, [ebp+source]
01181F7A 50 push    eax; left
01181F7B 68ac8f1801 push    offset unk_1188FAC; right
01181F80 51 push    ecx; out
01181F81 ffd7 call    edi ; __imp___vbaVarMul; MSVBVM60
01181F83 8bd0 mov     edx, eax; source
01181F85 8d4da0 lea     ecx, [ebp+var_60]; out
01181F88 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181F8A 8b3d0c114000 mov     edi, ds:__imp___vbaVarTstLt; MSVBVM60
01181F90 b802000000 mov     eax, 2
01181F95 8d55b0 lea     edx, [ebp+var_50]
01181F98 898580feffff mov     dword ptr [ebp+var_180], eax
01181F9E 898578feffff mov     [ebp+source], eax
01181FA4 8d45a0 lea     eax, [ebp+var_60]
01181FA7 52 push    edx; left
01181FA8 8d8df8feffff lea     ecx, [ebp+out]
01181FAE 50 push    eax; right
01181FAF 51 push    ecx; out
01181FB0 ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
01181FB6 50 push    eax; left
01181FB7 8d9578feffff lea     edx, [ebp+source]
01181FBD 8d85e8feffff lea     eax, [ebp+left]
01181FC3 52 push    edx; right
01181FC4 50 push    eax; out
01181FC5 ffd3 call    ebx ; __imp___vbaVarDiv; MSVBVM60
01181FC7 8bd0 mov     edx, eax; source
01181FC9 b9ac8f1801 mov     ecx, offset unk_1188FAC; out
01181FCE ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01181FD0 8d8df8feffff lea     ecx, [ebp+out]; value
01181FD6 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
01181FDC 8d4d80 lea     ecx, [ebp+raw_slot_0]
01181FDF 51 push    ecx; raw_slot_0
01181FE0 e87b070000 call    sub_1182760
01181FE5 8d9570ffffff lea     edx, [ebp+var_90]
01181FEB 8d4580 lea     eax, [ebp+raw_slot_0]
01181FEE 52 push    edx; left
01181FEF 8d8df8feffff lea     ecx, [ebp+out]
01181FF5 50 push    eax; right
01181FF6 51 push    ecx; out
01181FF7 c78580feffff00000000 mov     dword ptr [ebp+var_180], 0
01182001 c78578feffff02800000 mov     [ebp+source], 8002h
0118200B ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
01182011 8d9578feffff lea     edx, [ebp+source]
01182017 50 push    eax; left
01182018 52 push    edx; right
01182019 ffd7 call    edi ; __imp___vbaVarTstLt; MSVBVM60
0118201B 6685c0 test    ax, ax
0118201E baac8f1801 mov     edx, offset unk_1188FAC; source
01182023 8d4db0 lea     ecx, [ebp+var_50]
01182026 7503 jnz     short loc_118202B
01182028 8d4da0 lea     ecx, [ebp+var_60]; out
0118202B ff158c124000 call    ds:__imp___vbaVarCopy; MSVBVM60
01182031 8d45b0 lea     eax, [ebp+var_50]
01182034 8d4da0 lea     ecx, [ebp+var_60]
01182037 50 push    eax; left
01182038 8d95f8feffff lea     edx, [ebp+out]
0118203E 51 push    ecx; right
0118203F 52 push    edx; out
01182040 c78580fefffffca9f1d2 mov     dword ptr [ebp+var_180], 0D2F1A9FCh
0118204A c78584feffff4d62503f mov     dword ptr [ebp+var_180+4], 3F50624Dh
01182054 c78578feffff05800000 mov     [ebp+source], 8005h
0118205E ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
01182064 50 push    eax; source
01182065 8d85e8feffff lea     eax, [ebp+left]
0118206B 50 push    eax; out
0118206C ff153c114000 call    ds:__imp___vbaVarAbs; MSVBVM60
01182072 8d8d78feffff lea     ecx, [ebp+source]
01182078 50 push    eax; left
01182079 51 push    ecx; right
0118207A ffd7 call    edi ; __imp___vbaVarTstLt; MSVBVM60
0118207C 6685c0 test    ax, ax
0118207F 0f840bffffff jz      loc_1181F90
01182085 bb02000000 mov     ebx, 2
0118208A 8d95f8feffff lea     edx, [ebp+out]
01182090 53 push    ebx; decimal_places
01182091 68ac8f1801 push    offset unk_1188FAC; value
01182096 52 push    edx; out
01182097 ff15c8114000 call    ds:__imp_rtcRound
0118209D 8d95f8feffff lea     edx, [ebp+out]; source
011820A3 b9ac8f1801 mov     ecx, offset unk_1188FAC; out
011820A8 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
011820AA 8d8578feffff lea     eax, [ebp+source]
011820B0 68ac8f1801 push    offset unk_1188FAC; left
011820B5 50 push    eax; right
011820B6 c78580feffff9a999999 mov     dword ptr [ebp+var_180], 9999999Ah
011820C0 c78584feffff9999b93f mov     dword ptr [ebp+var_180+4], 3FB99999h
011820CA c78578feffff05800000 mov     [ebp+source], 8005h
011820D4 ffd7 call    edi ; __imp___vbaVarTstLt; MSVBVM60
011820D6 6685c0 test    ax, ax
011820D9 742b jz      short loc_1182106
011820DB 8d9578feffff lea     edx, [ebp+source]; source
011820E1 b9ac8f1801 mov     ecx, offset unk_1188FAC; out
011820E6 c78580feffff9a999999 mov     dword ptr [ebp+var_180], 9999999Ah
011820F0 c78584feffff9999b93f mov     dword ptr [ebp+var_180+4], 3FB99999h
011820FA c78578feffff05000000 mov     [ebp+source], 5
01182104 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182106 8b0d708f1801 mov     ecx, dword_1188F70
0118210C 51 push    ecx; second
0118210D 68802a4800 push    offset aB4; "B4"
01182112 ff1544114000 call    ds:__imp___vbaStrCmp; MSVBVM60
01182118 85c0 test    eax, eax
0118211A 741d jz      short loc_1182139
0118211C 8d9578feffff lea     edx, [ebp+source]; source
01182122 b91c781801 mov     ecx, offset unk_118781C; out
01182127 c78580feffff07000000 mov     dword ptr [ebp+var_180], 7
01182131 899d78feffff mov     [ebp+source], ebx
01182137 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182139 8d9578feffff lea     edx, [ebp+source]; source
0118213F b92c771801 mov     ecx, offset unk_118772C; out
01182144 c78580feffff00000000 mov     dword ptr [ebp+var_180], 0
0118214E 899d78feffff mov     [ebp+source], ebx
01182154 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182156 9b wait
01182157 6844271801 push    offset loc_1182744
0118215C e97d050000 jmp     loc_11826DE
01182161 8b15708f1801 mov     edx, dword_1188F70
01182167 52 push    edx; second
01182168 6858634500 push    offset dword_456358; first
0118216D ffd7 call    edi ; __imp___vbaStrCmp; MSVBVM60
0118216F dd0550144000 fld     ds:dbl_401450
01182175 d9fa fsqrt
01182177 85c0 test    eax, eax
01182179 dd05d0144000 fld     ds:dbl_4014D0
0118217F 9c pushf
01182180 833d0070180100 cmp     dword_1187000, 0
01182187 7504 jnz     short loc_118218D
01182189 d8f1 fdiv    st, st(1)
0118218B eb09 jmp     short loc_1182196
0118218D 50 push    eax
0118218E b008 mov     al, 8
01182190 e8155029ff call    _adj_fdiv_r
01182195 58 pop     eax
01182196 9d popf
01182197 dd9d80feffff fstp    [ebp+var_180]
0118219D ddd8 fstp    st
0118219F 756f jnz     short loc_1182210
011821A1 8b3dc0114000 mov     edi, ds:__imp___vbaVarDiv; MSVBVM60
011821A7 b802000000 mov     eax, 2
011821AC 898570feffff mov     dword ptr [ebp+var_190], eax
011821B2 898568feffff mov     [ebp+first], eax
011821B8 898558feffff mov     [ebp+value], eax
011821BE 8d8578feffff lea     eax, [ebp+source]
011821C4 50 push    eax; left
011821C5 8d8df8feffff lea     ecx, [ebp+out]
011821CB 68fc8f1801 push    offset unk_1188FFC; right
011821D0 51 push    ecx; out
011821D1 c78578feffff05000000 mov     [ebp+source], 5
011821DB c78560feffff01000000 mov     dword ptr [ebp+var_1A0], 1
011821E5 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
011821E7 50 push    eax; left
011821E8 8d9568feffff lea     edx, [ebp+first]
011821EE 8d85e8feffff lea     eax, [ebp+left]
011821F4 52 push    edx; right
011821F5 50 push    eax; out
011821F6 ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
011821FC 8d8d58feffff lea     ecx, [ebp+value]
01182202 50 push    eax
01182203 8d95d8feffff lea     edx, [ebp+var_128]
01182209 51 push    ecx
0118220A 52 push    edx
0118220B e9e3000000 jmp     loc_11822F3
01182210 bf05000000 mov     edi, 5
01182215 8d9578feffff lea     edx, [ebp+source]; source
0118221B 8d8d30ffffff lea     ecx, [ebp+var_D0]; out
01182221 89bd78feffff mov     [ebp+source], edi
01182227 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182229 8d9578feffff lea     edx, [ebp+source]; source
0118222F 8d4de0 lea     ecx, [ebp+var_20]; out
01182232 c78580feffff00000000 mov     dword ptr [ebp+var_180], 0
0118223C c78584feffff00001e40 mov     dword ptr [ebp+var_180+4], 401E0000h
01182246 89bd78feffff mov     [ebp+source], edi
0118224C ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0118224E 8d45e0 lea     eax, [ebp+var_20]
01182251 8d8d30ffffff lea     ecx, [ebp+var_D0]
01182257 50 push    eax; left
01182258 8d95f8feffff lea     edx, [ebp+out]
0118225E 51 push    ecx; right
0118225F 52 push    edx; out
01182260 ff15a0114000 call    ds:__imp___vbaVarMul; MSVBVM60
01182266 50 push    eax; left
01182267 8d45e0 lea     eax, [ebp+var_20]
0118226A 8d8d30ffffff lea     ecx, [ebp+var_D0]
01182270 50 push    eax; left
01182271 8d95e8feffff lea     edx, [ebp+left]
01182277 51 push    ecx; right
01182278 52 push    edx; out
01182279 ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
0118227F 8b3dc0114000 mov     edi, ds:__imp___vbaVarDiv; MSVBVM60
01182285 50 push    eax; right
01182286 8d85d8feffff lea     eax, [ebp+var_128]
0118228C 50 push    eax; out
0118228D ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
0118228F 8bd0 mov     edx, eax; source
01182291 8d8d60ffffff lea     ecx, [ebp+var_A0]; out
01182297 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182299 8d8d60ffffff lea     ecx, [ebp+var_A0]
0118229F 8d95f8feffff lea     edx, [ebp+out]
011822A5 51 push    ecx; left
011822A6 b802000000 mov     eax, 2
011822AB 68dc8f1801 push    offset unk_1188FDC; right
011822B0 52 push    edx; out
011822B1 898580feffff mov     dword ptr [ebp+var_180], eax
011822B7 898578feffff mov     [ebp+source], eax
011822BD c78570feffff01000000 mov     dword ptr [ebp+var_190], 1
011822C7 898568feffff mov     [ebp+first], eax
011822CD ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
011822CF 50 push    eax; left
011822D0 8d8578feffff lea     eax, [ebp+source]
011822D6 8d8de8feffff lea     ecx, [ebp+left]
011822DC 50 push    eax; right
011822DD 51 push    ecx; out
011822DE ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
011822E4 50 push    eax; left
011822E5 8d9568feffff lea     edx, [ebp+first]
011822EB 8d85d8feffff lea     eax, [ebp+var_128]
011822F1 52 push    edx; right
011822F2 50 push    eax; out
011822F3 ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
011822F9 8bd0 mov     edx, eax; source
011822FB 8d8d40ffffff lea     ecx, [ebp+raw_slot_3]; out
01182301 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182303 8d8d40ffffff lea     ecx, [ebp+raw_slot_3]
01182309 684c901801 push    offset unk_118904C; left
0118230E 8d95f8feffff lea     edx, [ebp+out]
01182314 51 push    ecx; right
01182315 52 push    edx; out
01182316 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182318 8bd0 mov     edx, eax; source
0118231A 8d8de8feffff lea     ecx, [ebp+left]; out
01182320 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182322 8d85e8feffff lea     eax, [ebp+left]
01182328 6a02 push    2; decimal_places
0118232A 8d8dd8feffff lea     ecx, [ebp+var_128]
01182330 50 push    eax; value
01182331 51 push    ecx; out
01182332 ff15c8114000 call    ds:__imp_rtcRound
01182338 8d95d8feffff lea     edx, [ebp+var_128]; source
0118233E 8d4d90 lea     ecx, [ebp+right]; out
01182341 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182343 8d8de8feffff lea     ecx, [ebp+left]; value
01182349 ffd3 call    ebx ; __imp___vbaFreeVar; MSVBVM60
0118234B 8d5590 lea     edx, [ebp+right]
0118234E 8d8578feffff lea     eax, [ebp+source]
01182354 52 push    edx; left
01182355 8d8df8feffff lea     ecx, [ebp+out]
0118235B 50 push    eax; right
0118235C 51 push    ecx; out
0118235D c78580feffffe8030000 mov     dword ptr [ebp+var_180], 3E8h
01182367 c78578feffff02000000 mov     [ebp+source], 2
01182371 ff15a0114000 call    ds:__imp___vbaVarMul; MSVBVM60
01182377 8bd0 mov     edx, eax; source
01182379 8d4dc0 lea     ecx, [ebp+var_40]; out
0118237C ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0118237E dd05d0144000 fld     ds:dbl_4014D0
01182384 833d0070180100 cmp     dword_1187000, 0
0118238B 7508 jnz     short loc_1182395
0118238D dc35b0154000 fdiv    ds:dbl_4015B0
01182393 eb11 jmp     short loc_11823A6
01182395 ff35b4154000 push    dword ptr ds:dbl_4015B0+4
0118239B ff35b0154000 push    dword ptr ds:dbl_4015B0; denominator
011823A1 e8fe4d29ff call    _adj_fdiv_m64
011823A6 8b0d64771801 mov     ecx, dword ptr base+4
011823AC 8b1560771801 mov     edx, dword ptr base
011823B2 898d74feffff mov     dword ptr [ebp+var_190+4], ecx
011823B8 b905000000 mov     ecx, 5
011823BD b802000000 mov     eax, 2
011823C2 898d68feffff mov     [ebp+first], ecx
011823C8 898d58feffff mov     [ebp+value], ecx
011823CE 899570feffff mov     dword ptr [ebp+var_190], edx
011823D4 b964000000 mov     ecx, 64h ; 'd'
011823D9 898578feffff mov     [ebp+source], eax
011823DF 898548feffff mov     [ebp+var_1B8], eax
011823E5 898538feffff mov     [ebp+var_1C8], eax
011823EB 8d55c0 lea     edx, [ebp+var_40]
011823EE 898d50feffff mov     dword ptr [ebp+var_1B0], ecx
011823F4 898d40feffff mov     [ebp+var_1C0], ecx
011823FA 8d8578feffff lea     eax, [ebp+source]
01182400 52 push    edx; left
01182401 8d8df8feffff lea     ecx, [ebp+out]
01182407 50 push    eax; right
01182408 51 push    ecx; out
01182409 c78580feffff04000000 mov     dword ptr [ebp+var_180], 4
01182413 dd9d60feffff fstp    [ebp+var_1A0]
01182419 ff15a0114000 call    ds:__imp___vbaVarMul; MSVBVM60
0118241F 50 push    eax; left
01182420 8d9568feffff lea     edx, [ebp+first]
01182426 8d85e8feffff lea     eax, [ebp+left]
0118242C 52 push    edx; right
0118242D 50 push    eax; out
0118242E ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182430 8d8d58feffff lea     ecx, [ebp+value]
01182436 50 push    eax; left
01182437 8d95d8feffff lea     edx, [ebp+var_128]
0118243D 51 push    ecx; right
0118243E 52 push    edx; out
0118243F ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
01182445 50 push    eax; left
01182446 8d8548feffff lea     eax, [ebp+var_1B8]
0118244C 8d8dc8feffff lea     ecx, [ebp+var_138]
01182452 50 push    eax; right
01182453 51 push    ecx; out
01182454 ff15a0114000 call    ds:__imp___vbaVarMul; MSVBVM60
0118245A 50 push    eax; value
0118245B 8d95b8feffff lea     edx, [ebp+var_148]
01182461 52 push    edx; out
01182462 ff1520124000 call    ds:__imp___vbaVarInt; MSVBVM60
01182468 50 push    eax; left
01182469 8d8538feffff lea     eax, [ebp+var_1C8]
0118246F 8d8da8feffff lea     ecx, [ebp+var_158]
01182475 50 push    eax; right
01182476 51 push    ecx; out
01182477 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182479 8bd0 mov     edx, eax; source
0118247B 8d8d98feffff lea     ecx, [ebp+var_168]; out
01182481 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182483 8d9598feffff lea     edx, [ebp+var_168]
01182489 6a02 push    2; decimal_places
0118248B 8d8588feffff lea     eax, [ebp+var_178]
01182491 52 push    edx; value
01182492 50 push    eax; out
01182493 ff15c8114000 call    ds:__imp_rtcRound
01182499 8d9588feffff lea     edx, [ebp+var_178]; source
0118249F 8d4db0 lea     ecx, [ebp+var_50]; out
011824A2 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
011824A4 8d8d98feffff lea     ecx, [ebp+var_168]; value
011824AA ffd3 call    ebx ; __imp___vbaFreeVar; MSVBVM60
011824AC b964000000 mov     ecx, 64h ; 'd'
011824B1 b802000000 mov     eax, 2
011824B6 898d70feffff mov     dword ptr [ebp+var_190], ecx
011824BC 898d60feffff mov     dword ptr [ebp+var_1A0], ecx
011824C2 8d4dc0 lea     ecx, [ebp+var_40]
011824C5 898578feffff mov     [ebp+source], eax
011824CB 898568feffff mov     [ebp+first], eax
011824D1 898558feffff mov     [ebp+value], eax
011824D7 51 push    ecx; left
011824D8 8d9578feffff lea     edx, [ebp+source]
011824DE 683c901801 push    offset unk_118903C; left
011824E3 8d85f8feffff lea     eax, [ebp+out]
011824E9 52 push    edx; right
011824EA 50 push    eax; out
011824EB c78580feffff10270000 mov     dword ptr [ebp+var_180], 2710h
011824F5 ff15a0114000 call    ds:__imp___vbaVarMul; MSVBVM60
011824FB 8d8de8feffff lea     ecx, [ebp+left]
01182501 50 push    eax; right
01182502 51 push    ecx; out
01182503 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182505 50 push    eax; left
01182506 8d9568feffff lea     edx, [ebp+first]
0118250C 8d85d8feffff lea     eax, [ebp+var_128]
01182512 52 push    edx; right
01182513 50 push    eax; out
01182514 ff15a0114000 call    ds:__imp___vbaVarMul; MSVBVM60
0118251A 8d8dc8feffff lea     ecx, [ebp+var_138]
01182520 50 push    eax; value
01182521 51 push    ecx; out
01182522 ff1520124000 call    ds:__imp___vbaVarInt; MSVBVM60
01182528 50 push    eax; left
01182529 8d9558feffff lea     edx, [ebp+value]
0118252F 8d85b8feffff lea     eax, [ebp+var_148]
01182535 52 push    edx; right
01182536 50 push    eax; out
01182537 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182539 8bd0 mov     edx, eax; source
0118253B 8d8da8feffff lea     ecx, [ebp+var_158]; out
01182541 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182543 8d8da8feffff lea     ecx, [ebp+var_158]
01182549 6a02 push    2; decimal_places
0118254B 8d9598feffff lea     edx, [ebp+var_168]
01182551 51 push    ecx; value
01182552 52 push    edx; out
01182553 ff15c8114000 call    ds:__imp_rtcRound
01182559 8d9598feffff lea     edx, [ebp+var_168]; source
0118255F 8d4da0 lea     ecx, [ebp+var_60]; out
01182562 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182564 8d8da8feffff lea     ecx, [ebp+var_158]; value
0118256A ffd3 call    ebx ; __imp___vbaFreeVar; MSVBVM60
0118256C 8b3d0c114000 mov     edi, ds:__imp___vbaVarTstLt; MSVBVM60
01182572 8d45b0 lea     eax, [ebp+var_50]
01182575 8d4da0 lea     ecx, [ebp+var_60]
01182578 50 push    eax; left
01182579 51 push    ecx; right
0118257A ffd7 call    edi ; __imp___vbaVarTstLt; MSVBVM60
0118257C 6685c0 test    ax, ax
0118257F 8d55b0 lea     edx, [ebp+var_50]
01182582 7503 jnz     short loc_1182587
01182584 8d55a0 lea     edx, [ebp+var_60]; source
01182587 8b1d8c124000 mov     ebx, ds:__imp___vbaVarCopy; MSVBVM60
0118258D 8d8d50ffffff lea     ecx, [ebp+var_B0]; out
01182593 ffd3 call    ebx ; __imp___vbaVarCopy; MSVBVM60
01182595 8d9550ffffff lea     edx, [ebp+var_B0]
0118259B 8d8578feffff lea     eax, [ebp+source]
011825A1 52 push    edx; left
011825A2 50 push    eax; right
011825A3 c78580feffff7b14ae47 mov     dword ptr [ebp+var_180], 47AE147Bh
011825AD c78584feffffe17a843f mov     dword ptr [ebp+var_180+4], 3F847AE1h
011825B7 c78578feffff05800000 mov     [ebp+source], 8005h
011825C1 ffd7 call    edi ; __imp___vbaVarTstLt; MSVBVM60
011825C3 6685c0 test    ax, ax
011825C6 7416 jz      short loc_11825DE
011825C8 c78580feffff7b14ae47 mov     dword ptr [ebp+var_180], 47AE147Bh
011825D2 c78584feffffe17a843f mov     dword ptr [ebp+var_180+4], 3F847AE1h
011825DC eb4b jmp     short loc_1182629
011825DE 8d8d50ffffff lea     ecx, [ebp+var_B0]
011825E4 8d9578feffff lea     edx, [ebp+source]
011825EA 51 push    ecx; left
011825EB 52 push    edx; right
011825EC c78580feffff713d0ad7 mov     dword ptr [ebp+var_180], 0D70A3D71h
011825F6 c78584feffffff69f840 mov     dword ptr [ebp+var_180+4], 40F869FFh
01182600 c78578feffff05800000 mov     [ebp+source], 8005h
0118260A ff1500104000 call    ds:__imp___vbaVarTstGt; MSVBVM60
01182610 6685c0 test    ax, ax
01182613 742c jz      short loc_1182641
01182615 c78580feffff713d0ad7 mov     dword ptr [ebp+var_180], 0D70A3D71h
0118261F c78584feffffff69f840 mov     dword ptr [ebp+var_180+4], 40F869FFh
01182629 8d9578feffff lea     edx, [ebp+source]; source
0118262F 8d8d50ffffff lea     ecx, [ebp+var_B0]; out
01182635 c78578feffff05000000 mov     [ebp+source], 5
0118263F ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182641 8d5590 lea     edx, [ebp+right]; source
01182644 b95c901801 mov     ecx, offset unk_118905C; out
01182649 ffd3 call    ebx ; __imp___vbaVarCopy; MSVBVM60
0118264B 8d9550ffffff lea     edx, [ebp+var_B0]; source
01182651 b9bc8f1801 mov     ecx, offset unk_1188FBC; out
01182656 ffd3 call    ebx ; __imp___vbaVarCopy; MSVBVM60
01182658 9b wait
01182659 6844271801 push    offset loc_1182744
0118265E eb7e jmp     short loc_11826DE
01182660 8d8518ffffff lea     eax, [ebp+var_E8]
01182666 8d8d1cffffff lea     ecx, [ebp+string]
0118266C 50 push    eax
0118266D 51 push    ecx
0118266E 6a02 push    2; count
01182670 ff1538124000 call    ds:__imp___vbaFreeStrList; MSVBVM60
01182676 8d9508ffffff lea     edx, [ebp+var_F8]
0118267C 8d850cffffff lea     eax, [ebp+var_F4]
01182682 52 push    edx
01182683 8d8d10ffffff lea     ecx, [ebp+object]
01182689 50 push    eax
0118268A 8d9514ffffff lea     edx, [ebp+var_EC]
01182690 51 push    ecx
01182691 52 push    edx
01182692 6a04 push    4; count
01182694 ff1560104000 call    ds:__imp___vbaFreeObjList; MSVBVM60
0118269A 8d8588feffff lea     eax, [ebp+var_178]
011826A0 8d8d98feffff lea     ecx, [ebp+var_168]
011826A6 50 push    eax
011826A7 8d95a8feffff lea     edx, [ebp+var_158]
011826AD 51 push    ecx
011826AE 8d85b8feffff lea     eax, [ebp+var_148]
011826B4 52 push    edx
011826B5 8d8dc8feffff lea     ecx, [ebp+var_138]
011826BB 50 push    eax
011826BC 8d95d8feffff lea     edx, [ebp+var_128]
011826C2 51 push    ecx
011826C3 8d85e8feffff lea     eax, [ebp+left]
011826C9 52 push    edx
011826CA 8d8df8feffff lea     ecx, [ebp+out]
011826D0 50 push    eax
011826D1 51 push    ecx
011826D2 6a08 push    8; count
011826D4 ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
011826DA 83c444 add     esp, 44h
011826DD c3 retn
011826DE 8d8d08feffff lea     ecx, [ebp+second]; string
011826E4 ff15ec124000 call    ds:__imp___vbaFreeStr; MSVBVM60
011826EA 8b3524104000 mov     esi, ds:__imp___vbaFreeVar; MSVBVM60
011826F0 8d4de0 lea     ecx, [ebp+var_20]; value
011826F3 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
011826F5 8d4dd0 lea     ecx, [ebp+var_30]; value
011826F8 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
011826FA 8d4dc0 lea     ecx, [ebp+var_40]; value
011826FD ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
011826FF 8d4db0 lea     ecx, [ebp+var_50]; value
01182702 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
01182704 8d4da0 lea     ecx, [ebp+var_60]; value
01182707 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
01182709 8d4d90 lea     ecx, [ebp+right]; value
0118270C ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
0118270E 8d4d80 lea     ecx, [ebp+raw_slot_0]; value
01182711 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
01182713 8d8d70ffffff lea     ecx, [ebp+var_90]; value
01182719 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
0118271B 8d8d60ffffff lea     ecx, [ebp+var_A0]; value
01182721 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
01182723 8d8d50ffffff lea     ecx, [ebp+var_B0]; value
01182729 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
0118272B 8d8d40ffffff lea     ecx, [ebp+raw_slot_3]; value
01182731 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
01182733 8d8d30ffffff lea     ecx, [ebp+var_D0]; value
01182739 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
0118273B 8d8d20ffffff lea     ecx, [ebp+raw_slot_2]; value
01182741 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
01182743 c3 retn
01182744 8b4df0 mov     ecx, [ebp+var_10]
01182747 5f pop     edi
01182748 5e pop     esi
01182749 64890d00000000 mov     large fs:0, ecx
01182750 5b pop     ebx
01182751 8be5 mov     esp, ebp
01182753 5d pop     ebp
01182754 c3 retn
01182760 55 push    ebp
01182761 8bec mov     ebp, esp
01182763 83ec14 sub     esp, 14h
01182766 6886714100 push    offset __vbaExceptHandler
0118276B 64a100000000 mov     eax, large fs:0
01182771 50 push    eax
01182772 64892500000000 mov     large fs:0, esp
01182779 81ec90010000 sub     esp, 190h
0118277F 53 push    ebx
01182780 56 push    esi
01182781 57 push    edi
01182782 8965ec mov     [ebp+var_14], esp
01182785 c745f008714100 mov     [ebp+var_10], offset dword_417108
0118278C 33db xor     ebx, ebx
0118278E 895df4 mov     [ebp+var_C], ebx
01182791 895df8 mov     [ebp+var_8], ebx
01182794 895dd4 mov     [ebp+var_2C], ebx
01182797 895dc4 mov     [ebp+first], ebx
0118279A 895db4 mov     [ebp+var_4C], ebx
0118279D 895da4 mov     [ebp+var_5C], ebx
011827A0 895d94 mov     [ebp+raw_slot_1], ebx
011827A3 895d80 mov     [ebp+second], ebx
011827A6 899d70ffffff mov     [ebp+var_90], ebx
011827AC 899d60ffffff mov     [ebp+var_A0], ebx
011827B2 899d50ffffff mov     [ebp+var_B0], ebx
011827B8 899d40ffffff mov     [ebp+raw_slot_0], ebx
011827BE 899d30ffffff mov     [ebp+var_D0], ebx
011827C4 899d20ffffff mov     [ebp+var_E0], ebx
011827CA 899d10ffffff mov     [ebp+right], ebx
011827D0 899d00ffffff mov     [ebp+var_100], ebx
011827D6 899df0feffff mov     [ebp+out], ebx
011827DC 899de0feffff mov     [ebp+var_120], ebx
011827E2 899dd0feffff mov     [ebp+var_130], ebx
011827E8 899dc0feffff mov     [ebp+var_140], ebx
011827EE 899db0feffff mov     [ebp+var_150], ebx
011827F4 899da0feffff mov     [ebp+source], ebx
011827FA 899d90feffff mov     [ebp+left], ebx
01182800 899d80feffff mov     [ebp+value], ebx
01182806 899d70feffff mov     [ebp+scratch], ebx
0118280C 899da8feffff mov     dword ptr [ebp+var_158], ebx
01182812 be02000000 mov     esi, 2
01182817 89b5a0feffff mov     [ebp+source], esi
0118281D 8d95a0feffff lea     edx, [ebp+source]; source
01182823 8b4d08 mov     ecx, [ebp+arg_0]; out
01182826 ff1520114000 call    ds:__imp___vbaVargVarMove; MSVBVM60
0118282C 899da8feffff mov     dword ptr [ebp+var_158], ebx
01182832 89b5a0feffff mov     [ebp+source], esi
01182838 8d95a0feffff lea     edx, [ebp+source]; source
0118283E b9dc721801 mov     ecx, offset unk_11872DC; out
01182843 8b3518104000 mov     esi, ds:__imp___vbaVarMove; MSVBVM60
01182849 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0118284B a160771801 mov     eax, dword ptr base
01182850 8b0d64771801 mov     ecx, dword ptr base+4
01182856 8985a8feffff mov     dword ptr [ebp+var_158], eax
0118285C 898dacfeffff mov     dword ptr [ebp+var_158+4], ecx
01182862 c785a0feffff05000000 mov     [ebp+source], 5
0118286C 68408f1801 push    offset unk_1188F40; left
01182871 8d95a0feffff lea     edx, [ebp+source]
01182877 52 push    edx; right
01182878 8d85f0feffff lea     eax, [ebp+out]
0118287E 50 push    eax; out
0118287F 8b3dc0114000 mov     edi, ds:__imp___vbaVarDiv; MSVBVM60
01182885 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182887 50 push    eax; source
01182888 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
0118288E d9fa fsqrt
01182890 dd9d98feffff fstp    [ebp+var_168]
01182896 c78590feffff05000000 mov     [ebp+left], 5
011828A0 8d9590feffff lea     edx, [ebp+left]; source
011828A6 8d8d00ffffff lea     ecx, [ebp+var_100]; out
011828AC ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
011828AE 668b0d32751801 mov     cx, word_1187532
011828B5 66898d98feffff mov     word ptr [ebp+var_168], cx
011828BC c78590feffff0b000000 mov     [ebp+left], 0Bh
011828C6 899da8feffff mov     dword ptr [ebp+var_158], ebx
011828CC c785a0feffff02800000 mov     [ebp+source], 8002h
011828D6 8d9590feffff lea     edx, [ebp+left]
011828DC 52 push    edx; left
011828DD 689c8f1801 push    offset unk_1188F9C; second
011828E2 8d85a0feffff lea     eax, [ebp+source]
011828E8 50 push    eax; first
011828E9 8d8df0feffff lea     ecx, [ebp+out]
011828EF 51 push    ecx; out
011828F0 ff151c114000 call    ds:__imp___vbaVarCmpGt; MSVBVM60
011828F6 50 push    eax; right
011828F7 8d95e0feffff lea     edx, [ebp+var_120]
011828FD 52 push    edx; out
011828FE ff1598114000 call    ds:__imp___vbaVarAnd; MSVBVM60
01182904 50 push    eax; source
01182905 ff1508114000 call    ds:__imp___vbaBoolVarNull; MSVBVM60
0118290B 898564feffff mov     [ebp+var_19C], eax
01182911 8d8d90feffff lea     ecx, [ebp+left]; value
01182917 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
0118291D 66399d64feffff cmp     word ptr [ebp+var_19C], bx
01182924 7477 jz      short loc_118299D
01182926 c785a8feffffe8030000 mov     dword ptr [ebp+var_158], 3E8h
01182930 c785a0feffff02000000 mov     [ebp+source], 2
0118293A 689c8f1801 push    offset unk_1188F9C; left
0118293F 8d85a0feffff lea     eax, [ebp+source]
01182945 50 push    eax; right
01182946 8d8df0feffff lea     ecx, [ebp+out]
0118294C 51 push    ecx; out
0118294D 8b1da0114000 mov     ebx, ds:__imp___vbaVarMul; MSVBVM60
01182953 ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
01182955 50 push    eax; left
01182956 680c901801 push    offset unk_118900C; right
0118295B 8d95e0feffff lea     edx, [ebp+var_120]
01182961 52 push    edx; out
01182962 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182964 50 push    eax; source
01182965 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
0118296B d9ed fldln2
0118296D d9c9 fxch    st(1)
0118296F d9f1 fyl2x
01182971 dc0df01d4000 fmul    ds:dbl_401DF0
01182977 dc2de81d4000 fsubr   ds:dbl_401DE8
0118297D dd9d98feffff fstp    [ebp+var_168]
01182983 c78590feffff05000000 mov     [ebp+left], 5
0118298D 8d9590feffff lea     edx, [ebp+left]; source
01182993 8d8d40ffffff lea     ecx, [ebp+raw_slot_0]; out
01182999 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0118299B eb28 jmp     short loc_11829C5
0118299D c785a8feffff01000000 mov     dword ptr [ebp+var_158], 1
011829A7 c785a0feffff02000000 mov     [ebp+source], 2
011829B1 8d95a0feffff lea     edx, [ebp+source]; source
011829B7 8d8d40ffffff lea     ecx, [ebp+raw_slot_0]; out
011829BD ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
011829BF 8b1da0114000 mov     ebx, ds:__imp___vbaVarMul; MSVBVM60
011829C5 c785a8feffff00000000 mov     dword ptr [ebp+var_158], 0
011829CF c785acfeffff0000e03f mov     dword ptr [ebp+var_158+4], 3FE00000h
011829D9 c785a0feffff05800000 mov     [ebp+source], 8005h
011829E3 8d8540ffffff lea     eax, [ebp+raw_slot_0]
011829E9 50 push    eax; left
011829EA 8d8da0feffff lea     ecx, [ebp+source]
011829F0 51 push    ecx; right
011829F1 ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
011829F7 6685c0 test    ax, ax
011829FA 742c jz      short loc_1182A28
011829FC c785a8feffff00000000 mov     dword ptr [ebp+var_158], 0
01182A06 c785acfeffff0000e03f mov     dword ptr [ebp+var_158+4], 3FE00000h
01182A10 c785a0feffff05000000 mov     [ebp+source], 5
01182A1A 8d95a0feffff lea     edx, [ebp+source]; source
01182A20 8d8d40ffffff lea     ecx, [ebp+raw_slot_0]; out
01182A26 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182A28 c785a8feffff01000000 mov     dword ptr [ebp+var_158], 1
01182A32 c785a0feffff02800000 mov     [ebp+source], 8002h
01182A3C 8d9540ffffff lea     edx, [ebp+raw_slot_0]
01182A42 52 push    edx; left
01182A43 8d85a0feffff lea     eax, [ebp+source]
01182A49 50 push    eax; right
01182A4A ff1500104000 call    ds:__imp___vbaVarTstGt; MSVBVM60
01182A50 6685c0 test    ax, ax
01182A53 7422 jz      short loc_1182A77
01182A55 c785a8feffff01000000 mov     dword ptr [ebp+var_158], 1
01182A5F c785a0feffff02000000 mov     [ebp+source], 2
01182A69 8d95a0feffff lea     edx, [ebp+source]; source
01182A6F 8d8d40ffffff lea     ecx, [ebp+raw_slot_0]; out
01182A75 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182A77 6a01 push    1
01182A79 ff15e0104000 call    ds:__imp___vbaOnError; MSVBVM60
01182A7F c785a8feffff00000000 mov     dword ptr [ebp+var_158], 0
01182A89 c785a0feffff02800000 mov     [ebp+source], 8002h
01182A93 68308f1801 push    offset unk_1188F30; left
01182A98 8d8da0feffff lea     ecx, [ebp+source]
01182A9E 51 push    ecx; right
01182A9F ff1550114000 call    ds:__imp___vbaVarTstEq; MSVBVM60
01182AA5 6685c0 test    ax, ax
01182AA8 7424 jz      short loc_1182ACE
01182AAA c785a8feffff04000000 mov     dword ptr [ebp+var_158], 4
01182AB4 c785a0feffff02000000 mov     [ebp+source], 2
01182ABE 8d95a0feffff lea     edx, [ebp+source]; source
01182AC4 8d8d10ffffff lea     ecx, [ebp+right]; out
01182ACA ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182ACC eb11 jmp     short loc_1182ADF
01182ACE ba308f1801 mov     edx, offset unk_1188F30; source
01182AD3 8d8d10ffffff lea     ecx, [ebp+right]; out
01182AD9 ff158c124000 call    ds:__imp___vbaVarCopy; MSVBVM60
01182ADF b802000000 mov     eax, 2
01182AE4 8985a8feffff mov     dword ptr [ebp+var_158], eax
01182AEA 8985a0feffff mov     [ebp+source], eax
01182AF0 8d95a0feffff lea     edx, [ebp+source]
01182AF6 52 push    edx; left
01182AF7 8d8510ffffff lea     eax, [ebp+right]
01182AFD 50 push    eax; right
01182AFE 8d8df0feffff lea     ecx, [ebp+out]
01182B04 51 push    ecx; out
01182B05 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182B07 50 push    eax; source
01182B08 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
01182B0E d9fa fsqrt
01182B10 dd0560771801 fld     base
01182B16 dc0db0154000 fmul    ds:dbl_4015B0
01182B1C 833d0070180100 cmp     dword_1187000, 0
01182B23 7508 jnz     short loc_1182B2D
01182B25 dc3d48194000 fdivr   ds:dbl_401948
01182B2B eb11 jmp     short loc_1182B3E
01182B2D ff354c194000 push    dword ptr ds:dbl_401948+4
01182B33 ff3548194000 push    dword ptr ds:dbl_401948; numerator
01182B39 e8844629ff call    _adj_fdivr_m64
01182B3E d8c9 fmul    st, st(1)
01182B40 dd9d98feffff fstp    [ebp+var_168]
01182B46 ddd8 fstp    st
01182B48 c78590feffff05000000 mov     [ebp+left], 5
01182B52 8d9590feffff lea     edx, [ebp+left]
01182B58 52 push    edx; left
01182B59 8d8500ffffff lea     eax, [ebp+var_100]
01182B5F 50 push    eax; right
01182B60 8d8de0feffff lea     ecx, [ebp+var_120]
01182B66 51 push    ecx; out
01182B67 ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
01182B69 8bd0 mov     edx, eax; source
01182B6B 8d4db4 lea     ecx, [ebp+var_4C]; out
01182B6E ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182B70 b802000000 mov     eax, 2
01182B75 8985a8feffff mov     dword ptr [ebp+var_158], eax
01182B7B 8985a0feffff mov     [ebp+source], eax
01182B81 8d95a0feffff lea     edx, [ebp+source]
01182B87 52 push    edx; left
01182B88 8d8510ffffff lea     eax, [ebp+right]
01182B8E 50 push    eax; right
01182B8F 8d8df0feffff lea     ecx, [ebp+out]
01182B95 51 push    ecx; out
01182B96 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182B98 50 push    eax; source
01182B99 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
01182B9F d9fa fsqrt
01182BA1 dd0560771801 fld     base
01182BA7 dc0df81d4000 fmul    ds:dbl_401DF8
01182BAD d8c9 fmul    st, st(1)
01182BAF dd9d98feffff fstp    [ebp+var_168]
01182BB5 ddd8 fstp    st
01182BB7 c78590feffff05000000 mov     [ebp+left], 5
01182BC1 8d9590feffff lea     edx, [ebp+left]
01182BC7 52 push    edx; left
01182BC8 8d8500ffffff lea     eax, [ebp+var_100]
01182BCE 50 push    eax; right
01182BCF 8d8de0feffff lea     ecx, [ebp+var_120]
01182BD5 51 push    ecx; out
01182BD6 ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
01182BD8 8bd0 mov     edx, eax; source
01182BDA 8d4da4 lea     ecx, [ebp+var_5C]; out
01182BDD ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182BDF c785a8feffff04000000 mov     dword ptr [ebp+var_158], 4
01182BE9 c785a0feffff02000000 mov     [ebp+source], 2
01182BF3 6824701801 push    offset unk_1187024; left
01182BF8 68ac8f1801 push    offset unk_1188FAC; left
01182BFD 8d55b4 lea     edx, [ebp+var_4C]
01182C00 52 push    edx; right
01182C01 8d85f0feffff lea     eax, [ebp+out]
01182C07 50 push    eax; out
01182C08 ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
01182C0E 50 push    eax; left
01182C0F 8d4da4 lea     ecx, [ebp+var_5C]
01182C12 51 push    ecx; right
01182C13 8d95e0feffff lea     edx, [ebp+var_120]
01182C19 52 push    edx; out
01182C1A ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
01182C20 50 push    eax; right
01182C21 8d85d0feffff lea     eax, [ebp+var_130]
01182C27 50 push    eax; out
01182C28 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182C2A 50 push    eax; left
01182C2B 8d8da0feffff lea     ecx, [ebp+source]
01182C31 51 push    ecx; right
01182C32 8d95c0feffff lea     edx, [ebp+var_140]
01182C38 52 push    edx; out
01182C39 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182C3B 8bd0 mov     edx, eax; source
01182C3D 8d4dc4 lea     ecx, [ebp+first]; out
01182C40 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182C42 8d85e0feffff lea     eax, [ebp+var_120]
01182C48 50 push    eax
01182C49 8d8df0feffff lea     ecx, [ebp+out]
01182C4F 51 push    ecx
01182C50 6a02 push    2; count
01182C52 ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
01182C58 83c40c add     esp, 0Ch
01182C5B 68ac8f1801 push    offset unk_1188FAC; left
01182C60 8d55a4 lea     edx, [ebp+var_5C]
01182C63 52 push    edx; right
01182C64 8d85f0feffff lea     eax, [ebp+out]
01182C6A 50 push    eax; out
01182C6B ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
01182C71 8bd0 mov     edx, eax; source
01182C73 8d4d94 lea     ecx, [ebp+raw_slot_1]; out
01182C76 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182C78 c785a8feffffe8030000 mov     dword ptr [ebp+var_158], 3E8h
01182C82 b802000000 mov     eax, 2
01182C87 8985a0feffff mov     [ebp+source], eax
01182C8D 898598feffff mov     dword ptr [ebp+var_168], eax
01182C93 898590feffff mov     [ebp+left], eax
01182C99 685c901801 push    offset unk_118905C; left
01182C9E 8d8da0feffff lea     ecx, [ebp+source]
01182CA4 51 push    ecx; right
01182CA5 8d95f0feffff lea     edx, [ebp+out]
01182CAB 52 push    edx; out
01182CAC ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
01182CAE 50 push    eax; left
01182CAF 6844701801 push    offset unk_1187044; left
01182CB4 6824701801 push    offset unk_1187024; left
01182CB9 8d8590feffff lea     eax, [ebp+left]
01182CBF 50 push    eax; right
01182CC0 8d8de0feffff lea     ecx, [ebp+var_120]
01182CC6 51 push    ecx; out
01182CC7 ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
01182CCD 50 push    eax; right
01182CCE 8d95d0feffff lea     edx, [ebp+var_130]
01182CD4 52 push    edx; out
01182CD5 ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
01182CD7 50 push    eax; right
01182CD8 8d85c0feffff lea     eax, [ebp+var_140]
01182CDE 50 push    eax; out
01182CDF ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182CE1 8bd0 mov     edx, eax; source
01182CE3 8d4d80 lea     ecx, [ebp+second]; out
01182CE6 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182CE8 6844701801 push    offset unk_1187044; left
01182CED 68ac8f1801 push    offset unk_1188FAC; left
01182CF2 8d4db4 lea     ecx, [ebp+var_4C]
01182CF5 51 push    ecx; right
01182CF6 8d95f0feffff lea     edx, [ebp+out]
01182CFC 52 push    edx; out
01182CFD ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
01182D03 50 push    eax; left
01182D04 8d45a4 lea     eax, [ebp+var_5C]
01182D07 50 push    eax; right
01182D08 8d8de0feffff lea     ecx, [ebp+var_120]
01182D0E 51 push    ecx; out
01182D0F ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
01182D15 50 push    eax; right
01182D16 8d95d0feffff lea     edx, [ebp+var_130]
01182D1C 52 push    edx; out
01182D1D ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
01182D1F 50 push    eax; left
01182D20 68408f1801 push    offset unk_1188F40; right
01182D25 8d85c0feffff lea     eax, [ebp+var_140]
01182D2B 50 push    eax; out
01182D2C ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182D2E 8bd0 mov     edx, eax; source
01182D30 8d8d70ffffff lea     ecx, [ebp+var_90]; out
01182D36 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182D38 8d8de0feffff lea     ecx, [ebp+var_120]
01182D3E 51 push    ecx
01182D3F 8d95f0feffff lea     edx, [ebp+out]
01182D45 52 push    edx
01182D46 6a02 push    2; count
01182D48 ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
01182D4E 83c40c add     esp, 0Ch
01182D51 8d8570ffffff lea     eax, [ebp+var_90]
01182D57 50 push    eax; left
01182D58 8d4d80 lea     ecx, [ebp+second]
01182D5B 51 push    ecx; right
01182D5C 8d95f0feffff lea     edx, [ebp+out]
01182D62 52 push    edx; out
01182D63 ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
01182D65 50 push    eax; source
01182D66 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
01182D6C d9fa fsqrt
01182D6E dd0560771801 fld     base
01182D74 dcc0 fadd    st, st
01182D76 d8c9 fmul    st, st(1)
01182D78 833d0070180100 cmp     dword_1187000, 0
01182D7F 7508 jnz     short loc_1182D89
01182D81 dc3dd0144000 fdivr   ds:dbl_4014D0
01182D87 eb11 jmp     short loc_1182D9A
01182D89 ff35d4144000 push    dword ptr ds:dbl_4014D0+4
01182D8F ff35d0144000 push    dword ptr ds:dbl_4014D0; numerator
01182D95 e8284429ff call    _adj_fdivr_m64
01182D9A dd9da8feffff fstp    [ebp+var_158]
01182DA0 ddd8 fstp    st
01182DA2 c785a0feffff05000000 mov     [ebp+source], 5
01182DAC 8d95a0feffff lea     edx, [ebp+source]; source
01182DB2 8d8d50ffffff lea     ecx, [ebp+var_B0]; out
01182DB8 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182DBA c7459000000000 mov     [ebp+var_70], 0
01182DC1 ff4590 inc     [ebp+var_70]
01182DC4 dd0560771801 fld     base
01182DCA dcc0 fadd    st, st
01182DCC dd9da8feffff fstp    [ebp+var_158]
01182DD2 c785a0feffff05000000 mov     [ebp+source], 5
01182DDC 8d85a0feffff lea     eax, [ebp+source]
01182DE2 50 push    eax; left
01182DE3 8d8d50ffffff lea     ecx, [ebp+var_B0]
01182DE9 51 push    ecx; right
01182DEA 8d95f0feffff lea     edx, [ebp+out]
01182DF0 52 push    edx; out
01182DF1 ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
01182DF3 8bd0 mov     edx, eax; source
01182DF5 b9dc7a1801 mov     ecx, offset unk_1187ADC; out
01182DFA ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182DFC 68dc7a1801 push    offset unk_1187ADC; left
01182E01 6824701801 push    offset unk_1187024; right
01182E06 8d85f0feffff lea     eax, [ebp+out]
01182E0C 50 push    eax; out
01182E0D ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182E0F 8bd0 mov     edx, eax; source
01182E11 b9a8741801 mov     ecx, offset unk_11874A8; out
01182E16 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182E18 c785a8feffff02000000 mov     dword ptr [ebp+var_158], 2
01182E22 c785a0feffff02800000 mov     [ebp+source], 8002h
01182E2C 8b0d90791801 mov     ecx, left
01182E32 83c110 add     ecx, 10h
01182E35 51 push    ecx; left
01182E36 8d95a0feffff lea     edx, [ebp+source]
01182E3C 52 push    edx; right
01182E3D ff1550114000 call    ds:__imp___vbaVarTstEq; MSVBVM60
01182E43 6685c0 test    ax, ax
01182E46 0f8446010000 jz      loc_1182F92
01182E4C 68a8741801 push    offset unk_11874A8; left
01182E51 68bc8f1801 push    offset unk_1188FBC; right
01182E56 8d85f0feffff lea     eax, [ebp+out]
01182E5C 50 push    eax; out
01182E5D ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
01182E5F 8bd0 mov     edx, eax; source
01182E61 8d8d60ffffff lea     ecx, [ebp+var_A0]; out
01182E67 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182E69 8d8d60ffffff lea     ecx, [ebp+var_A0]
01182E6F 51 push    ecx; source
01182E70 ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
01182E76 833d0070180100 cmp     dword_1187000, 0
01182E7D 7504 jnz     short loc_1182E83
01182E7F d9f2 fptan
01182E81 eb05 jmp     short loc_1182E88
01182E83 e8524329ff call    _adj_fptan
01182E88 ddd8 fstp    st
01182E8A dd9da8feffff fstp    [ebp+var_158]
01182E90 c785a0feffff05000000 mov     [ebp+source], 5
01182E9A 8d95a0feffff lea     edx, [ebp+source]; source
01182EA0 8d4dd4 lea     ecx, [ebp+var_2C]; out
01182EA3 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182EA5 c785a8feffff00000000 mov     dword ptr [ebp+var_158], 0
01182EAF c785a0feffff02800000 mov     [ebp+source], 8002h
01182EB9 8d55d4 lea     edx, [ebp+var_2C]
01182EBC 52 push    edx; left
01182EBD 8d85a0feffff lea     eax, [ebp+source]
01182EC3 50 push    eax; right
01182EC4 ff1550114000 call    ds:__imp___vbaVarTstEq; MSVBVM60
01182ECA 6685c0 test    ax, ax
01182ECD 742f jz      short loc_1182EFE
01182ECF 68000042c0 push    0C0420000h
01182ED4 6a00 push    0; exponent
01182ED6 6800002440 push    40240000h
01182EDB 6a00 push    0; base
01182EDD ff1548124000 call    ds:__imp___vbaPowerR8; MSVBVM60
01182EE3 dd9da8feffff fstp    [ebp+var_158]
01182EE9 c785a0feffff05000000 mov     [ebp+source], 5
01182EF3 8d95a0feffff lea     edx, [ebp+source]; source
01182EF9 8d4dd4 lea     ecx, [ebp+var_2C]; out
01182EFC ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182EFE 6844701801 push    offset unk_1187044; source
01182F03 8d8df0feffff lea     ecx, [ebp+out]
01182F09 51 push    ecx; out
01182F0A ff15c0124000 call    ds:__imp___vbaVarNeg; MSVBVM60
01182F10 50 push    eax; left
01182F11 6824701801 push    offset unk_1187024; right
01182F16 8d95e0feffff lea     edx, [ebp+var_120]
01182F1C 52 push    edx; out
01182F1D ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
01182F1F 50 push    eax; left
01182F20 68508f1801 push    offset unk_1188F50; left
01182F25 8d45d4 lea     eax, [ebp+var_2C]
01182F28 50 push    eax; right
01182F29 8d8dd0feffff lea     ecx, [ebp+var_130]
01182F2F 51 push    ecx; out
01182F30 ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
01182F32 50 push    eax; right
01182F33 8d95c0feffff lea     edx, [ebp+var_140]
01182F39 52 push    edx; out
01182F3A ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182F3C 8bd0 mov     edx, eax; source
01182F3E b9c07b1801 mov     ecx, offset unk_1187BC0; out
01182F43 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182F45 c785a8feffff01000000 mov     dword ptr [ebp+var_158], 1
01182F4F c785a0feffff02000000 mov     [ebp+source], 2
01182F59 8d85a0feffff lea     eax, [ebp+source]
01182F5F 50 push    eax; left
01182F60 68dc7a1801 push    offset unk_1187ADC; left
01182F65 68c07b1801 push    offset unk_1187BC0; right
01182F6A 8d8df0feffff lea     ecx, [ebp+out]
01182F70 51 push    ecx; out
01182F71 ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
01182F73 50 push    eax; right
01182F74 8d95e0feffff lea     edx, [ebp+var_120]
01182F7A 52 push    edx; out
01182F7B ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182F7D 50 push    eax; source
01182F7E 8d85d0feffff lea     eax, [ebp+var_130]
01182F84 50 push    eax; out
01182F85 ff153c114000 call    ds:__imp___vbaVarAbs; MSVBVM60
01182F8B 8bd0 mov     edx, eax; source
01182F8D 8d4d80 lea     ecx, [ebp+second]; out
01182F90 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182F92 8d8d10ffffff lea     ecx, [ebp+right]
01182F98 51 push    ecx; raw_slot_1
01182F99 68408f1801 push    offset unk_1188F40; raw_slot_0
01182F9E e81d49f5ff call    sub_10D78C0
01182FA3 8d5594 lea     edx, [ebp+raw_slot_1]
01182FA6 52 push    edx; raw_slot_1
01182FA7 68408f1801 push    offset unk_1188F40; raw_slot_0
01182FAC e83fd2f3ff call    sub_10C01F0
01182FB1 68c07b1801 push    offset unk_1187BC0; left
01182FB6 68dc7a1801 push    offset unk_1187ADC; right
01182FBB 8d85f0feffff lea     eax, [ebp+out]
01182FC1 50 push    eax; out
01182FC2 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01182FC4 50 push    eax; source
01182FC5 8d8de0feffff lea     ecx, [ebp+var_120]
01182FCB 51 push    ecx; out
01182FCC ff153c114000 call    ds:__imp___vbaVarAbs; MSVBVM60
01182FD2 8bd0 mov     edx, eax; source
01182FD4 8d8d70ffffff lea     ecx, [ebp+var_90]; out
01182FDA ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01182FDC 33c0 xor     eax, eax
01182FDE 8985a8feffff mov     dword ptr [ebp+var_158], eax
01182FE4 b902800000 mov     ecx, 8002h
01182FE9 898da0feffff mov     [ebp+source], ecx
01182FEF 898598feffff mov     dword ptr [ebp+var_168], eax
01182FF5 898d90feffff mov     [ebp+left], ecx
01182FFB 8d5580 lea     edx, [ebp+second]
01182FFE 52 push    edx; second
01182FFF 8d85a0feffff lea     eax, [ebp+source]
01183005 50 push    eax; first
01183006 8d8df0feffff lea     ecx, [ebp+out]
0118300C 51 push    ecx; out
0118300D ff151c114000 call    ds:__imp___vbaVarCmpGt; MSVBVM60
01183013 50 push    eax; left
01183014 8d9570ffffff lea     edx, [ebp+var_90]
0118301A 52 push    edx; second
0118301B 8d8590feffff lea     eax, [ebp+left]
01183021 50 push    eax; first
01183022 8d8de0feffff lea     ecx, [ebp+var_120]
01183028 51 push    ecx; out
01183029 ff151c114000 call    ds:__imp___vbaVarCmpGt; MSVBVM60
0118302F 50 push    eax; right
01183030 8d95d0feffff lea     edx, [ebp+var_130]
01183036 52 push    edx; out
01183037 ff1598114000 call    ds:__imp___vbaVarAnd; MSVBVM60
0118303D 50 push    eax; source
0118303E ff1508114000 call    ds:__imp___vbaBoolVarNull; MSVBVM60
01183044 6685c0 test    ax, ax
01183047 0f84aa050000 jz      loc_11835F7
0118304D c785a8feffff02000000 mov     dword ptr [ebp+var_158], 2
01183057 c785a0feffff02800000 mov     [ebp+source], 8002h
01183061 a190791801 mov     eax, left
01183066 83c010 add     eax, 10h
01183069 50 push    eax; left
0118306A 8d8da0feffff lea     ecx, [ebp+source]
01183070 51 push    ecx; right
01183071 ff1550114000 call    ds:__imp___vbaVarTstEq; MSVBVM60
01183077 6685c0 test    ax, ax
0118307A 7421 jz      short loc_118309D
0118307C c785a8feffff00000000 mov     dword ptr [ebp+var_158], 0
01183086 c785a0feffff02000000 mov     [ebp+source], 2
01183090 8d95a0feffff lea     edx, [ebp+source]; source
01183096 b93c781801 mov     ecx, offset unk_118783C; out
0118309B ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0118309D c785a8feffff01000000 mov     dword ptr [ebp+var_158], 1
011830A7 b802000000 mov     eax, 2
011830AC 8985a0feffff mov     [ebp+source], eax
011830B2 898598feffff mov     dword ptr [ebp+var_168], eax
011830B8 898590feffff mov     [ebp+left], eax
011830BE 8d95a0feffff lea     edx, [ebp+source]
011830C4 52 push    edx; left
011830C5 8d8570ffffff lea     eax, [ebp+var_90]
011830CB 50 push    eax; left
011830CC 8d4d80 lea     ecx, [ebp+second]
011830CF 51 push    ecx; right
011830D0 8d95f0feffff lea     edx, [ebp+out]
011830D6 52 push    edx; out
011830D7 ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
011830D9 50 push    eax; right
011830DA 8d85e0feffff lea     eax, [ebp+var_120]
011830E0 50 push    eax; out
011830E1 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
011830E3 50 push    eax; left
011830E4 683c781801 push    offset unk_118783C; left
011830E9 8d8d70ffffff lea     ecx, [ebp+var_90]
011830EF 51 push    ecx; right
011830F0 8d95d0feffff lea     edx, [ebp+var_130]
011830F6 52 push    edx; out
011830F7 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
011830F9 50 push    eax; left
011830FA 8d8590feffff lea     eax, [ebp+left]
01183100 50 push    eax; right
01183101 8d8dc0feffff lea     ecx, [ebp+var_140]
01183107 51 push    ecx; out
01183108 ff15d0104000 call    ds:__imp___vbaVarPow; MSVBVM60
0118310E 50 push    eax; right
0118310F 8d95b0feffff lea     edx, [ebp+var_150]
01183115 52 push    edx; out
01183116 ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
0118311C 50 push    eax; source
0118311D ff154c124000 call    ds:__imp___vbaR8Var; MSVBVM60
01183123 d9fa fsqrt
01183125 dd0560771801 fld     base
0118312B dcc0 fadd    st, st
0118312D 833d0070180100 cmp     dword_1187000, 0
01183134 7504 jnz     short loc_118313A
01183136 def9 fdivp   st(1), st
01183138 eb09 jmp     short loc_1183143
0118313A 50 push    eax
0118313B b00d mov     al, 0Dh
0118313D e8684029ff call    _adj_fdiv_r
01183142 58 pop     eax
01183143 dd9d88feffff fstp    [ebp+var_178]
01183149 c78580feffff05000000 mov     [ebp+value], 5
01183153 8d9580feffff lea     edx, [ebp+value]; source
01183159 8b4d08 mov     ecx, [ebp+arg_0]; out
0118315C ff1520114000 call    ds:__imp___vbaVargVarMove; MSVBVM60
01183162 33c0 xor     eax, eax
01183164 837d901e cmp     [ebp+var_70], 1Eh
01183168 0f9fc0 setnle  al
0118316B f7d8 neg     eax
0118316D 66898588feffff mov     word ptr [ebp+var_178], ax
01183174 c78580feffff0b000000 mov     [ebp+value], 0Bh
0118317E c785a8feffff01000000 mov     dword ptr [ebp+var_158], 1
01183188 c785a0feffff02800000 mov     [ebp+source], 8002h
01183192 8d8d80feffff lea     ecx, [ebp+value]
01183198 51 push    ecx; second
01183199 8b5508 mov     edx, [ebp+arg_0]; source
0118319C 8d8d90feffff lea     ecx, [ebp+left]; scratch
011831A2 ff1520104000 call    ds:__imp___vbaVarVargNofree; MSVBVM60
011831A8 50 push    eax; second
011831A9 8d95a0feffff lea     edx, [ebp+source]
011831AF 52 push    edx; first
011831B0 8d85f0feffff lea     eax, [ebp+out]
011831B6 50 push    eax; out
011831B7 ff153c124000 call    ds:__imp___vbaVarCmpLt; MSVBVM60
011831BD 50 push    eax; first
011831BE 8d8de0feffff lea     ecx, [ebp+var_120]
011831C4 51 push    ecx; out
011831C5 ff156c114000 call    ds:__imp___vbaVarOr; MSVBVM60
011831CB 50 push    eax; second
011831CC 8b5508 mov     edx, [ebp+arg_0]; source
011831CF 8d8d70feffff lea     ecx, [ebp+scratch]; scratch
011831D5 ff1520104000 call    ds:__imp___vbaVarVargNofree; MSVBVM60
011831DB 50 push    eax; second
011831DC 8d55c4 lea     edx, [ebp+first]
011831DF 52 push    edx; first
011831E0 8d85d0feffff lea     eax, [ebp+var_130]
011831E6 50 push    eax; out
011831E7 ff151c114000 call    ds:__imp___vbaVarCmpGt; MSVBVM60
011831ED 50 push    eax; first
011831EE 8d8dc0feffff lea     ecx, [ebp+var_140]
011831F4 51 push    ecx; out
011831F5 ff156c114000 call    ds:__imp___vbaVarOr; MSVBVM60
011831FB 50 push    eax; source
011831FC ff1508114000 call    ds:__imp___vbaBoolVarNull; MSVBVM60
01183202 898564feffff mov     [ebp+var_19C], eax
01183208 8d8d80feffff lea     ecx, [ebp+value]; value
0118320E ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
01183214 6683bd64feffff00 cmp     word ptr [ebp+var_19C], 0
0118321C 0f85c8000000 jnz     loc_11832EA
01183222 c78598fefffffca9f1d2 mov     dword ptr [ebp+var_168], 0D2F1A9FCh
0118322C c7859cfeffff4d62503f mov     dword ptr [ebp+var_168+4], 3F50624Dh
01183236 c78590feffff05800000 mov     [ebp+left], 8005h
01183240 8b5508 mov     edx, [ebp+arg_0]; source
01183243 8d8da0feffff lea     ecx, [ebp+source]; scratch
01183249 ff1520104000 call    ds:__imp___vbaVarVargNofree; MSVBVM60
0118324F 50 push    eax; left
01183250 8d9550ffffff lea     edx, [ebp+var_B0]
01183256 52 push    edx; right
01183257 8d85f0feffff lea     eax, [ebp+out]
0118325D 50 push    eax; out
0118325E ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
01183264 50 push    eax; source
01183265 8d8de0feffff lea     ecx, [ebp+var_120]
0118326B 51 push    ecx; out
0118326C ff153c114000 call    ds:__imp___vbaVarAbs; MSVBVM60
01183272 50 push    eax; left
01183273 8d9590feffff lea     edx, [ebp+left]
01183279 52 push    edx; right
0118327A ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
01183280 6685c0 test    ax, ax
01183283 0f85be000000 jnz     loc_1183347
01183289 b802000000 mov     eax, 2
0118328E 898598feffff mov     dword ptr [ebp+var_168], eax
01183294 898590feffff mov     [ebp+left], eax
0118329A 8d8550ffffff lea     eax, [ebp+var_B0]
011832A0 50 push    eax; left
011832A1 8b5508 mov     edx, [ebp+arg_0]; source
011832A4 8d8da0feffff lea     ecx, [ebp+source]; scratch
011832AA ff1520104000 call    ds:__imp___vbaVarVargNofree; MSVBVM60
011832B0 50 push    eax; right
011832B1 8d8df0feffff lea     ecx, [ebp+out]
011832B7 51 push    ecx; out
011832B8 ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
011832BE 50 push    eax; left
011832BF 8d9590feffff lea     edx, [ebp+left]
011832C5 52 push    edx; right
011832C6 8d85e0feffff lea     eax, [ebp+var_120]
011832CC 50 push    eax; out
011832CD ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
011832CF 8bd0 mov     edx, eax; source
011832D1 8d8d50ffffff lea     ecx, [ebp+var_B0]; out
011832D7 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
011832D9 8d8df0feffff lea     ecx, [ebp+out]; value
011832DF ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
011832E5 e9d7faffff jmp     loc_1182DC1
011832EA c785a8feffff00000000 mov     dword ptr [ebp+var_158], 0
011832F4 bf02000000 mov     edi, 2
011832F9 89bda0feffff mov     [ebp+source], edi
011832FF 8d95a0feffff lea     edx, [ebp+source]; source
01183305 8b4d08 mov     ecx, [ebp+arg_0]; out
01183308 ff1520114000 call    ds:__imp___vbaVargVarMove; MSVBVM60
0118330E c785a8feffff00000000 mov     dword ptr [ebp+var_158], 0
01183318 89bda0feffff mov     [ebp+source], edi
0118331E 8d95a0feffff lea     edx, [ebp+source]; source
01183324 b9dc721801 mov     ecx, offset unk_11872DC; out
01183329 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0118332B 68ff7f0000 push    7FFFh
01183330 ff1588104000 call    ds:__imp___vbaError; MSVBVM60
01183336 ff15d4104000 call    ds:__imp___vbaExitProc; MSVBVM60
0118333C 9b wait
0118333D 68d6361801 push    offset loc_11836D6
01183342 e92a030000 jmp     loc_1183671
01183347 6a02 push    2; decimal_places
01183349 8d4da4 lea     ecx, [ebp+var_5C]
0118334C 51 push    ecx; value
0118334D 8d95f0feffff lea     edx, [ebp+out]
01183353 52 push    edx; out
01183354 ff15c8114000 call    ds:__imp_rtcRound
0118335A 8d95f0feffff lea     edx, [ebp+out]; source
01183360 b9dc721801 mov     ecx, offset unk_11872DC; out
01183365 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01183367 c785a8feffff01000000 mov     dword ptr [ebp+var_158], 1
01183371 c785a0feffff02000000 mov     [ebp+source], 2
0118337B 8d95a0feffff lea     edx, [ebp+source]; source
01183381 8d8d30ffffff lea     ecx, [ebp+var_D0]; out
01183387 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01183389 6a01 push    1; decimal_places
0118338B 8b4508 mov     eax, [ebp+arg_0]
0118338E 50 push    eax; value
0118338F 8d8df0feffff lea     ecx, [ebp+out]
01183395 51 push    ecx; out
01183396 ff15c8114000 call    ds:__imp_rtcRound
0118339C c785a8feffff9a999999 mov     dword ptr [ebp+var_158], 9999999Ah
011833A6 c785acfeffff9999b93f mov     dword ptr [ebp+var_158+4], 3FB99999h
011833B0 c785a0feffff05000000 mov     [ebp+source], 5
011833BA 8d95f0feffff lea     edx, [ebp+out]
011833C0 52 push    edx; left
011833C1 8d85a0feffff lea     eax, [ebp+source]
011833C7 50 push    eax; right
011833C8 8d8de0feffff lea     ecx, [ebp+var_120]
011833CE 51 push    ecx; out
011833CF ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
011833D5 8bd0 mov     edx, eax; source
011833D7 8d8d50ffffff lea     ecx, [ebp+var_B0]; out
011833DD ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
011833DF 8d8df0feffff lea     ecx, [ebp+out]; value
011833E5 ff1524104000 call    ds:__imp___vbaFreeVar; MSVBVM60
011833EB c785a8feffff9a999999 mov     dword ptr [ebp+var_158], 9999999Ah
011833F5 c785acfeffff9999b93f mov     dword ptr [ebp+var_158+4], 3FB99999h
011833FF c785a0feffff05000000 mov     [ebp+source], 5
01183409 8d9550ffffff lea     edx, [ebp+var_B0]
0118340F 52 push    edx; left
01183410 8d85a0feffff lea     eax, [ebp+source]
01183416 50 push    eax; right
01183417 8d8df0feffff lea     ecx, [ebp+out]
0118341D 51 push    ecx; out
0118341E ff1570124000 call    ds:__imp___vbaVarAdd; MSVBVM60
01183424 8bd0 mov     edx, eax; source
01183426 8d8d50ffffff lea     ecx, [ebp+var_B0]; out
0118342C ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0118342E dd0560771801 fld     base
01183434 dcc0 fadd    st, st
01183436 dd9da8feffff fstp    [ebp+var_158]
0118343C c785a0feffff05000000 mov     [ebp+source], 5
01183446 8d95a0feffff lea     edx, [ebp+source]
0118344C 52 push    edx; left
0118344D 8d8550ffffff lea     eax, [ebp+var_B0]
01183453 50 push    eax; right
01183454 8d8df0feffff lea     ecx, [ebp+out]
0118345A 51 push    ecx; out
0118345B ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
0118345D 8bd0 mov     edx, eax; source
0118345F b9dc7a1801 mov     ecx, offset unk_1187ADC; out
01183464 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01183466 68dc7a1801 push    offset unk_1187ADC; left
0118346B 6824701801 push    offset unk_1187024; right
01183470 8d95f0feffff lea     edx, [ebp+out]
01183476 52 push    edx; out
01183477 ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01183479 8bd0 mov     edx, eax; source
0118347B b9a8741801 mov     ecx, offset unk_11874A8; out
01183480 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01183482 68a4771801 push    offset unk_11877A4; raw_slot_1
01183487 8d8540ffffff lea     eax, [ebp+raw_slot_0]
0118348D 50 push    eax; raw_slot_0
0118348E e85d020000 call    sub_11836F0
01183493 68a4771801 push    offset unk_11877A4; left
01183498 8d8d30ffffff lea     ecx, [ebp+var_D0]
0118349E 51 push    ecx; right
0118349F ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
011834A5 6685c0 test    ax, ax
011834A8 7428 jz      short loc_11834D2
011834AA baa4771801 mov     edx, offset unk_11877A4; source
011834AF 8d8d30ffffff lea     ecx, [ebp+var_D0]; out
011834B5 ff158c124000 call    ds:__imp___vbaVarCopy; MSVBVM60
011834BB 8d9550ffffff lea     edx, [ebp+var_B0]; source
011834C1 8d8d20ffffff lea     ecx, [ebp+var_E0]; out
011834C7 ff158c124000 call    ds:__imp___vbaVarCopy; MSVBVM60
011834CD e919ffffff jmp     loc_11833EB
011834D2 6a01 push    1; decimal_places
011834D4 8b5508 mov     edx, [ebp+arg_0]
011834D7 52 push    edx; value
011834D8 8d85f0feffff lea     eax, [ebp+out]
011834DE 50 push    eax; out
011834DF ff15c8114000 call    ds:__imp_rtcRound
011834E5 8d95f0feffff lea     edx, [ebp+out]; source
011834EB 8d8d50ffffff lea     ecx, [ebp+var_B0]; out
011834F1 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
011834F3 c785a8feffff9a999999 mov     dword ptr [ebp+var_158], 9999999Ah
011834FD c785acfeffff9999b93f mov     dword ptr [ebp+var_158+4], 3FB99999h
01183507 c785a0feffff05000000 mov     [ebp+source], 5
01183511 8d8d50ffffff lea     ecx, [ebp+var_B0]
01183517 51 push    ecx; left
01183518 8d95a0feffff lea     edx, [ebp+source]
0118351E 52 push    edx; right
0118351F 8d85f0feffff lea     eax, [ebp+out]
01183525 50 push    eax; out
01183526 ff1504104000 call    ds:__imp___vbaVarSub; MSVBVM60
0118352C 8bd0 mov     edx, eax; source
0118352E 8d8d50ffffff lea     ecx, [ebp+var_B0]; out
01183534 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
01183536 dd0560771801 fld     base
0118353C dcc0 fadd    st, st
0118353E dd9da8feffff fstp    [ebp+var_158]
01183544 c785a0feffff05000000 mov     [ebp+source], 5
0118354E 8d8da0feffff lea     ecx, [ebp+source]
01183554 51 push    ecx; left
01183555 8d9550ffffff lea     edx, [ebp+var_B0]
0118355B 52 push    edx; right
0118355C 8d85f0feffff lea     eax, [ebp+out]
01183562 50 push    eax; out
01183563 ffd3 call    ebx ; __imp___vbaVarMul; MSVBVM60
01183565 8bd0 mov     edx, eax; source
01183567 b9dc7a1801 mov     ecx, offset unk_1187ADC; out
0118356C ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0118356E 68dc7a1801 push    offset unk_1187ADC; left
01183573 6824701801 push    offset unk_1187024; right
01183578 8d8df0feffff lea     ecx, [ebp+out]
0118357E 51 push    ecx; out
0118357F ffd7 call    edi ; __imp___vbaVarDiv; MSVBVM60
01183581 8bd0 mov     edx, eax; source
01183583 b9a8741801 mov     ecx, offset unk_11874A8; out
01183588 ffd6 call    esi ; __imp___vbaVarMove; MSVBVM60
0118358A 68a4771801 push    offset unk_11877A4; raw_slot_1
0118358F 8d9540ffffff lea     edx, [ebp+raw_slot_0]
01183595 52 push    edx; raw_slot_0
01183596 e855010000 call    sub_11836F0
0118359B 68a4771801 push    offset unk_11877A4; left
011835A0 8d8530ffffff lea     eax, [ebp+var_D0]
011835A6 50 push    eax; right
011835A7 ff150c114000 call    ds:__imp___vbaVarTstLt; MSVBVM60
011835AD 6685c0 test    ax, ax
011835B0 7428 jz      short loc_11835DA
011835B2 baa4771801 mov     edx, offset unk_11877A4; source
011835B7 8d8d30ffffff lea     ecx, [ebp+var_D0]; out
011835BD ff158c124000 call    ds:__imp___vbaVarCopy; MSVBVM60
011835C3 8d9550ffffff lea     edx, [ebp+var_B0]; source
011835C9 8d8d20ffffff lea     ecx, [ebp+var_E0]; out
011835CF ff158c124000 call    ds:__imp___vbaVarCopy; MSVBVM60
011835D5 e919ffffff jmp     loc_11834F3
011835DA 8d9520ffffff lea     edx, [ebp+var_E0]; source
011835E0 8b4d08 mov     ecx, [ebp+arg_0]; out
011835E3 ff15a8104000 call    ds:__imp___vbaVargVarCopy; MSVBVM60
011835E9 ff15d4104000 call    ds:__imp___vbaExitProc; MSVBVM60
011835EF 9b wait
011835F0 68d6361801 push    offset loc_11836D6
011835F5 eb7a jmp     short loc_1183671
011835F7 33ff xor     edi, edi
011835F9 89bda8feffff mov     dword ptr [ebp+var_158], edi
011835FF bb02000000 mov     ebx, 2
01183604 899da0feffff mov     [ebp+source], ebx
0118360A 8d95a0feffff lea     edx, [ebp+source]; source
01183610 8b4d08 mov     ecx, [ebp+arg_0]; out
01183613 ff1520114000 call    ds:__imp___vbaVargVarMove; MSVBVM60
01183619 89bda8feffff mov     dword ptr [ebp+var_158], edi
0118361F 899da0feffff mov     [ebp+source], ebx
01183625 e9f4fcffff jmp     loc_118331E
0118362A c705748f180107000000 mov     dword_1188F74, 7
01183634 ff15d4104000 call    ds:__imp___vbaExitProc; MSVBVM60
0118363A 9b wait
0118363B 68d6361801 push    offset loc_11836D6
01183640 eb2f jmp     short loc_1183671
01183642 8d8db0feffff lea     ecx, [ebp+var_150]
01183648 51 push    ecx
01183649 8d95c0feffff lea     edx, [ebp+var_140]
0118364F 52 push    edx
01183650 8d85d0feffff lea     eax, [ebp+var_130]
01183656 50 push    eax
01183657 8d8de0feffff lea     ecx, [ebp+var_120]
0118365D 51 push    ecx
0118365E 8d95f0feffff lea     edx, [ebp+out]
01183664 52 push    edx
01183665 6a05 push    5; count
01183667 ff1548104000 call    ds:__imp___vbaFreeVarList; MSVBVM60
0118366D 83c418 add     esp, 18h
01183670 c3 retn
01183671 8d4dd4 lea     ecx, [ebp+var_2C]; value
01183674 8b3524104000 mov     esi, ds:__imp___vbaFreeVar; MSVBVM60
0118367A ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
0118367C 8d4dc4 lea     ecx, [ebp+first]; value
0118367F ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
01183681 8d4db4 lea     ecx, [ebp+var_4C]; value
01183684 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
01183686 8d4da4 lea     ecx, [ebp+var_5C]; value
01183689 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
0118368B 8d4d94 lea     ecx, [ebp+raw_slot_1]; value
0118368E ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
01183690 8d4d80 lea     ecx, [ebp+second]; value
01183693 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
01183695 8d8d70ffffff lea     ecx, [ebp+var_90]; value
0118369B ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
0118369D 8d8d60ffffff lea     ecx, [ebp+var_A0]; value
011836A3 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
011836A5 8d8d50ffffff lea     ecx, [ebp+var_B0]; value
011836AB ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
011836AD 8d8d40ffffff lea     ecx, [ebp+raw_slot_0]; value
011836B3 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
011836B5 8d8d30ffffff lea     ecx, [ebp+var_D0]; value
011836BB ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
011836BD 8d8d20ffffff lea     ecx, [ebp+var_E0]; value
011836C3 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
011836C5 8d8d10ffffff lea     ecx, [ebp+right]; value
011836CB ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
011836CD 8d8d00ffffff lea     ecx, [ebp+var_100]; value
011836D3 ffd6 call    esi ; __imp___vbaFreeVar; MSVBVM60
011836D5 c3 retn
011836D6 8b4de4 mov     ecx, [ebp+var_1C]
011836D9 64890d00000000 mov     large fs:0, ecx
011836E0 5f pop     edi
011836E1 5e pop     esi
011836E2 5b pop     ebx
011836E3 8be5 mov     esp, ebp
011836E5 5d pop     ebp
011836E6 c20400 retn    4
