
__vbaCopyBytes export=0x734ff777 IAT=0x40107c
734ff777: 8b4c2404               mov ecx, dword ptr [esp + 4]
734ff77b: 56                     push esi
734ff77c: 8b742410               mov esi, dword ptr [esp + 0x10]
734ff780: 57                     push edi
734ff781: 8b7c2410               mov edi, dword ptr [esp + 0x10]
734ff785: 8bc1                   mov eax, ecx
734ff787: 8bd7                   mov edx, edi
734ff789: c1e902                 shr ecx, 2
734ff78c: f3a5                   rep movsd dword ptr es:[edi], dword ptr [esi]
734ff78e: 8bc8                   mov ecx, eax
734ff790: 8bc2                   mov eax, edx
734ff792: 83e103                 and ecx, 3
734ff795: f3a4                   rep movsb byte ptr es:[edi], byte ptr [esi]
734ff797: 5f                     pop edi
734ff798: 5e                     pop esi
734ff799: c20c00                 ret 0xc

__vbaAryLock export=0x7350163d IAT=0x40126c
7350163d: 56                     push esi
7350163e: 8b74240c               mov esi, dword ptr [esp + 0xc]
73501642: 85f6                   test esi, esi
73501644: 7507                   jne 0x7350164d
73501646: 6a09                   push 9
73501648: e80c3df4ff             call 0x73445359
7350164d: 56                     push esi
7350164e: ff15801a4273           call dword ptr [0x73421a80]
73501654: 8b442408               mov eax, dword ptr [esp + 8]
73501658: 8930                   mov dword ptr [eax], esi
7350165a: 8bc6                   mov eax, esi
7350165c: 5e                     pop esi
7350165d: c20800                 ret 8

__vbaAryUnlock export=0x73501660 IAT=0x4012d0
73501660: 56                     push esi
73501661: 8b742408               mov esi, dword ptr [esp + 8]
73501665: 8b06                   mov eax, dword ptr [esi]
73501667: 85c0                   test eax, eax
73501669: 740a                   je 0x73501675
7350166b: 50                     push eax
7350166c: ff15841a4273           call dword ptr [0x73421a84]
73501672: 832600                 and dword ptr [esi], 0
73501675: 5e                     pop esi
73501676: c20400                 ret 4

__vbaRedimPreserve export=0x735012aa IAT=0x401170
735012aa: 55                     push ebp
735012ab: 8bec                   mov ebp, esp
735012ad: ff7510                 push dword ptr [ebp + 0x10]
735012b0: 8d451c                 lea eax, [ebp + 0x1c]
735012b3: f6450820               test byte ptr [ebp + 8], 0x20
735012b7: 50                     push eax
735012b8: ff7518                 push dword ptr [ebp + 0x18]
735012bb: 7417                   je 0x735012d4
735012bd: 8b4514                 mov eax, dword ptr [ebp + 0x14]
735012c0: ff30                   push dword ptr [eax]
735012c2: ff750c                 push dword ptr [ebp + 0xc]
735012c5: ff7508                 push dword ptr [ebp + 8]
735012c8: e8f2f8ffff             call 0x73500bbf
735012cd: 8b4510                 mov eax, dword ptr [ebp + 0x10]
735012d0: 8b00                   mov eax, dword ptr [eax]
735012d2: 5d                     pop ebp
735012d3: c3                     ret 

0x735012d4 export=0x735012d4 IAT=0x0
735012d4: ff7514                 push dword ptr [ebp + 0x14]
735012d7: ebe9                   jmp 0x735012c2
