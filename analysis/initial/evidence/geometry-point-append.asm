00ff4660: 55                       push ebp
00ff4661: 8bec                     mov ebp, esp
00ff4663: 83ec08                   sub esp, 8
00ff4666: 6886714100               push 0x417186
00ff466b: 64a100000000             mov eax, dword ptr fs:[0]
00ff4671: 50                       push eax
00ff4672: 64892500000000           mov dword ptr fs:[0], esp
00ff4679: 81eca8000000             sub esp, 0xa8
00ff467f: 53                       push ebx
00ff4680: 56                       push esi
00ff4681: 57                       push edi
00ff4682: 8965f8                   mov dword ptr [ebp - 8], esp
00ff4685: c745fc00544100           mov dword ptr [ebp - 4], 0x415400
00ff468c: 8b7508                   mov esi, dword ptr [ebp + 8]
00ff468f: b920000000               mov ecx, 0x20
00ff4694: 33c0                     xor eax, eax
00ff4696: 8dbd6cffffff             lea edi, [ebp - 0x94]
00ff469c: 8b5638                   mov edx, dword ptr [esi + 0x38]
00ff469f: 6a00                     push 0
00ff46a1: f3ab                     rep stosd dword ptr es:[edi], eax
00ff46a3: b908000000               mov ecx, 8
00ff46a8: 8dbd4cffffff             lea edi, [ebp - 0xb4]
00ff46ae: 42                       inc edx
00ff46af: 8d9ef4010000             lea ebx, [esi + 0x1f4]
00ff46b5: f3ab                     rep stosd dword ptr es:[edi], eax
00ff46b7: 8bc2                     mov eax, edx
00ff46b9: c745ec00000000           mov dword ptr [ebp - 0x14], 0
00ff46c0: 40                       inc eax
00ff46c1: 895638                   mov dword ptr [esi + 0x38], edx
00ff46c4: 50                       push eax
00ff46c5: 6a01                     push 1
00ff46c7: 6a00                     push 0
00ff46c9: 53                       push ebx
00ff46ca: 6a20                     push 0x20
00ff46cc: 6a00                     push 0
00ff46ce: ff1570114000             call dword ptr [0x401170]
00ff46d4: 8b4638                   mov eax, dword ptr [esi + 0x38]
00ff46d7: 6a00                     push 0
00ff46d9: 40                       inc eax
00ff46da: 8dbef0010000             lea edi, [esi + 0x1f0]
00ff46e0: 50                       push eax
00ff46e1: 6a01                     push 1
00ff46e3: 6a00                     push 0
00ff46e5: 57                       push edi
00ff46e6: 6a20                     push 0x20
00ff46e8: 6a00                     push 0
00ff46ea: ff1570114000             call dword ptr [0x401170]
00ff46f0: 83c438                   add esp, 0x38
00ff46f3: 8d8e94000000             lea ecx, [esi + 0x94]
00ff46f9: 8d968c000000             lea edx, [esi + 0x8c]
00ff46ff: 8d856cffffff             lea eax, [ebp - 0x94]
00ff4705: 51                       push ecx
00ff4706: 52                       push edx
00ff4707: 50                       push eax
00ff4708: e823c30b00               call 0x10b0a30
00ff470d: 8d8d6cffffff             lea ecx, [ebp - 0x94]
00ff4713: 8d862c010000             lea eax, [esi + 0x12c]
00ff4719: 51                       push ecx
00ff471a: 50                       push eax
00ff471b: 6880000000               push 0x80
00ff4720: ff157c104000             call dword ptr [0x40107c]
00ff4726: 8b07                     mov eax, dword ptr [edi]
00ff4728: 8b5638                   mov edx, dword ptr [esi + 0x38]
00ff472b: dd4514                   fld qword ptr [ebp + 0x14]
00ff472e: 8b4814                   mov ecx, dword ptr [eax + 0x14]
00ff4731: 2bd1                     sub edx, ecx
00ff4733: 8b480c                   mov ecx, dword ptr [eax + 0xc]
00ff4736: 8b450c                   mov eax, dword ptr [ebp + 0xc]
00ff4739: c1e205                   shl edx, 5
00ff473c: 03d1                     add edx, ecx
00ff473e: 8b4d10                   mov ecx, dword ptr [ebp + 0x10]
00ff4741: d9e0                     fchs 
00ff4743: 8902                     mov dword ptr [edx], eax
00ff4745: 894a04                   mov dword ptr [edx + 4], ecx
00ff4748: 8b07                     mov eax, dword ptr [edi]
00ff474a: 8b5638                   mov edx, dword ptr [esi + 0x38]
00ff474d: 8b4814                   mov ecx, dword ptr [eax + 0x14]
00ff4750: 8b400c                   mov eax, dword ptr [eax + 0xc]
00ff4753: 2bd1                     sub edx, ecx
00ff4755: c1e205                   shl edx, 5
00ff4758: dd5c0208                 fstp qword ptr [edx + eax + 8]
00ff475c: 8b07                     mov eax, dword ptr [edi]
00ff475e: 8b4e38                   mov ecx, dword ptr [esi + 0x38]
00ff4761: dd451c                   fld qword ptr [ebp + 0x1c]
00ff4764: 8b5014                   mov edx, dword ptr [eax + 0x14]
00ff4767: 2bca                     sub ecx, edx
00ff4769: 8b500c                   mov edx, dword ptr [eax + 0xc]
00ff476c: c1e105                   shl ecx, 5
00ff476f: dd5c1110                 fstp qword ptr [ecx + edx + 0x10]
00ff4773: 8b07                     mov eax, dword ptr [edi]
00ff4775: 8b4e38                   mov ecx, dword ptr [esi + 0x38]
00ff4778: 8b5014                   mov edx, dword ptr [eax + 0x14]
00ff477b: 2bca                     sub ecx, edx
00ff477d: 8b500c                   mov edx, dword ptr [eax + 0xc]
00ff4780: c1e105                   shl ecx, 5
00ff4783: c744111800000000         mov dword ptr [ecx + edx + 0x18], 0
00ff478b: c744111c0000f03f         mov dword ptr [ecx + edx + 0x1c], 0x3ff00000
00ff4793: 8b07                     mov eax, dword ptr [edi]
00ff4795: 8d4dec                   lea ecx, [ebp - 0x14]
00ff4798: 50                       push eax
00ff4799: 51                       push ecx
00ff479a: ff156c124000             call dword ptr [0x40126c]
00ff47a0: 8b5638                   mov edx, dword ptr [esi + 0x38]
00ff47a3: 8d862c010000             lea eax, [esi + 0x12c]
00ff47a9: 50                       push eax
00ff47aa: 8b45ec                   mov eax, dword ptr [ebp - 0x14]
00ff47ad: 8b4814                   mov ecx, dword ptr [eax + 0x14]
00ff47b0: 2bd1                     sub edx, ecx
00ff47b2: 8b480c                   mov ecx, dword ptr [eax + 0xc]
00ff47b5: c1e205                   shl edx, 5
00ff47b8: 03d1                     add edx, ecx
00ff47ba: 8d854cffffff             lea eax, [ebp - 0xb4]
00ff47c0: 52                       push edx
00ff47c1: 50                       push eax
00ff47c2: e8a9c10b00               call 0x10b0970
00ff47c7: 8d4dec                   lea ecx, [ebp - 0x14]
00ff47ca: 51                       push ecx
00ff47cb: ff15d0124000             call dword ptr [0x4012d0]
00ff47d1: 8b1b                     mov ebx, dword ptr [ebx]
00ff47d3: 8b4638                   mov eax, dword ptr [esi + 0x38]
00ff47d6: 8d954cffffff             lea edx, [ebp - 0xb4]
00ff47dc: 8b4b14                   mov ecx, dword ptr [ebx + 0x14]
00ff47df: 8b730c                   mov esi, dword ptr [ebx + 0xc]
00ff47e2: 2bc1                     sub eax, ecx
00ff47e4: 52                       push edx
00ff47e5: c1e005                   shl eax, 5
00ff47e8: 03c6                     add eax, esi
00ff47ea: 50                       push eax
00ff47eb: 6a20                     push 0x20
00ff47ed: ff157c104000             call dword ptr [0x40107c]
00ff47f3: 9b                       wait 
00ff47f4: 680748ff00               push 0xff4807
00ff47f9: eb0b                     jmp 0xff4806
00ff47fb: 8d4dec                   lea ecx, [ebp - 0x14]
00ff47fe: 51                       push ecx
00ff47ff: ff15d0124000             call dword ptr [0x4012d0]
00ff4805: c3                       ret 
00ff4806: c3                       ret 
00ff4807: 8b4df0                   mov ecx, dword ptr [ebp - 0x10]
00ff480a: 5f                       pop edi
00ff480b: 5e                       pop esi
00ff480c: 33c0                     xor eax, eax
00ff480e: 64890d00000000           mov dword ptr fs:[0], ecx
00ff4815: 5b                       pop ebx
00ff4816: 8be5                     mov esp, ebp
00ff4818: 5d                       pop ebp
00ff4819: c21c00                   ret 0x1c
