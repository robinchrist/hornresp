
__vbaVarInt export=0x73529008 IAT=0x401220
73529008: ff742404               push dword ptr [esp + 4]
7352900c: ff74240c               push dword ptr [esp + 0xc]
73529010: ff1550fe5273           call dword ptr [0x7352fe50]
73529016: 85c0                   test eax, eax
73529018: 7d0c                   jge 0x73529026
7352901a: 50                     push eax
7352901b: e8d7b9f1ff             call 0x734449f7
73529020: 50                     push eax
73529021: e833c3f1ff             call 0x73445359
73529026: 8b442404               mov eax, dword ptr [esp + 4]
7352902a: c20800                 ret 8

__vbaVarForInit export=0x7352a985 IAT=0x4010cc
7352a985: 55                     push ebp
7352a986: 8bec                   mov ebp, esp
7352a988: ff7514                 push dword ptr [ebp + 0x14]
7352a98b: ff7508                 push dword ptr [ebp + 8]
7352a98e: ff7518                 push dword ptr [ebp + 0x18]
7352a991: ff751c                 push dword ptr [ebp + 0x1c]
7352a994: ff7510                 push dword ptr [ebp + 0x10]
7352a997: ff750c                 push dword ptr [ebp + 0xc]
7352a99a: e852faffff             call 0x7352a3f1
7352a99f: 6a11                   push 0x11
7352a9a1: ff7508                 push dword ptr [ebp + 8]
7352a9a4: ff7510                 push dword ptr [ebp + 0x10]
7352a9a7: ff750c                 push dword ptr [ebp + 0xc]
7352a9aa: e88afcffff             call 0x7352a639
7352a9af: 5d                     pop ebp
7352a9b0: c21800                 ret 0x18

__vbaVarForNext export=0x7352a9b3 IAT=0x4012d8
7352a9b3: 6a00                   push 0
7352a9b5: ff742408               push dword ptr [esp + 8]
7352a9b9: ff742414               push dword ptr [esp + 0x14]
7352a9bd: ff742414               push dword ptr [esp + 0x14]
7352a9c1: e873fcffff             call 0x7352a639
7352a9c6: c20c00                 ret 0xc
