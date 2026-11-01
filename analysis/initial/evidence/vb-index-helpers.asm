
__vbaVarIndexStore export=0x73501423 IAT=0x401054
73501423: 6a00                   push 0
73501425: 6a04                   push 4
73501427: ff742410               push dword ptr [esp + 0x10]
7350142b: 8d442418               lea eax, [esp + 0x18]
7350142f: 50                     push eax
73501430: ff742414               push dword ptr [esp + 0x14]
73501434: e8328a0200             call 0x73529e6b
73501439: 8b442404               mov eax, dword ptr [esp + 4]
7350143d: c3                     ret 

__vbaVarIndexLoad export=0x735013ac IAT=0x4010f4
735013ac: 55                     push ebp
735013ad: 8bec                   mov ebp, esp
735013af: 6a00                   push 0
735013b1: 8d4514                 lea eax, [ebp + 0x14]
735013b4: ff7508                 push dword ptr [ebp + 8]
735013b7: ff7510                 push dword ptr [ebp + 0x10]
735013ba: 50                     push eax
735013bb: ff750c                 push dword ptr [ebp + 0xc]
735013be: e847870200             call 0x73529b0a
735013c3: 8b4508                 mov eax, dword ptr [ebp + 8]
735013c6: 5d                     pop ebp
735013c7: c3                     ret 

__vbaVarIndexLoadRefLock export=0x735013f5 IAT=0x4010c0
735013f5: 55                     push ebp
735013f6: 8bec                   mov ebp, esp
735013f8: 56                     push esi
735013f9: 8b7508                 mov esi, dword ptr [ebp + 8]
735013fc: 57                     push edi
735013fd: 8d7d18                 lea edi, [ebp + 0x18]
73501400: 66833e00               cmp word ptr [esi], 0
73501404: 7407                   je 0x7350140d
73501406: 8bce                   mov ecx, esi
73501408: e891ec0100             call 0x7352009e
7350140d: 6a00                   push 0
7350140f: ff7510                 push dword ptr [ebp + 0x10]
73501412: 56                     push esi
73501413: ff7514                 push dword ptr [ebp + 0x14]
73501416: 57                     push edi
73501417: ff750c                 push dword ptr [ebp + 0xc]
7350141a: e85a890200             call 0x73529d79
7350141f: 5f                     pop edi
73501420: 5e                     pop esi
73501421: 5d                     pop ebp
73501422: c3                     ret 
