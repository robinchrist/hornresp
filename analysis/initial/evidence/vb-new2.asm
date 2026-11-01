
__vbaNew2 export=0x7343bf34 IAT=0x401218
7343bf34: 55                     push ebp
7343bf35: 8bec                   mov ebp, esp
7343bf37: 83ec20                 sub esp, 0x20
7343bf3a: 57                     push edi
7343bf3b: 6a08                   push 8
7343bf3d: 59                     pop ecx
7343bf3e: 33c0                   xor eax, eax
7343bf40: 8d7de0                 lea edi, [ebp - 0x20]
7343bf43: f3ab                   rep stosd dword ptr es:[edi], eax
7343bf45: 8d45e0                 lea eax, [ebp - 0x20]
7343bf48: 50                     push eax
7343bf49: ff750c                 push dword ptr [ebp + 0xc]
7343bf4c: ff7508                 push dword ptr [ebp + 8]
7343bf4f: e80f000000             call 0x7343bf63
7343bf54: 8d4de0                 lea ecx, [ebp - 0x20]
7343bf57: 51                     push ecx
7343bf58: 50                     push eax
7343bf59: e875130000             call 0x7343d2d3
7343bf5e: 5f                     pop edi
7343bf5f: c9                     leave 
7343bf60: c20800                 ret 8
