
__vbaRedim export=0x7350127b IAT=0x401184
7350127b: 55                     push ebp
7350127c: 8bec                   mov ebp, esp
7350127e: ff7510                 push dword ptr [ebp + 0x10]
73501281: 8d451c                 lea eax, [ebp + 0x1c]
73501284: f6450820               test byte ptr [ebp + 8], 0x20
73501288: 50                     push eax
73501289: ff7518                 push dword ptr [ebp + 0x18]
7350128c: 7417                   je 0x735012a5
7350128e: 8b4514                 mov eax, dword ptr [ebp + 0x14]
73501291: ff30                   push dword ptr [eax]
73501293: ff750c                 push dword ptr [ebp + 0xc]
73501296: ff7508                 push dword ptr [ebp + 8]
73501299: e80cf7ffff             call 0x735009aa
7350129e: 8b4510                 mov eax, dword ptr [ebp + 0x10]
735012a1: 8b00                   mov eax, dword ptr [eax]
735012a3: 5d                     pop ebp
735012a4: c3                     ret 

0x735012a5 export=0x735012a5 IAT=0x0
735012a5: ff7514                 push dword ptr [ebp + 0x14]
735012a8: ebe9                   jmp 0x73501293
