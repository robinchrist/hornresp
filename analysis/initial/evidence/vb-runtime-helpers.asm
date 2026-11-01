
__vbaR8Var 0x7350879b
0x7350879b: mov ecx, 0x735087b4
0x735087a0: jmp 0x73508744
0x735087a2: push 0xd
0x735087a4: call 0x73445359
0x735087a9: push 0x5e
0x735087ab: call 0x73445359
0x735087b0: jmp dword ptr [ecx + 0x20]
0x735087b3: add byte ptr [esi], bh
0x735087b5: mov edx, dword ptr [eax + 0x73]
0x735087b8: test eax, 0x4b735087
0x735087bd: mov edx, dword ptr [eax + 0x73]
0x735087c0: push eax
0x735087c1: mov edx, dword ptr [eax + 0x73]
0x735087c4: insb byte ptr es:[edi], dx
0x735087c5: mov edx, dword ptr [eax + 0x73]
0x735087c8: jno 0x73508755
0x735087ca: push eax
0x735087cb: jae 0x73508843
0x735087cd: mov edx, dword ptr [eax + 0x73]
0x735087d0: jno 0x7350875d
0x735087d2: push eax
0x735087d3: jae 0x735087f5
0x735087d5: mov edx, dword ptr [eax + 0x73]
0x735087d8: and byte ptr [ebx - 0x785d8cb0], cl
0x735087de: push eax
0x735087df: jae 0x7350882c
0x735087e1: mov edx, dword ptr [eax + 0x73]
0x735087e4: mov byte ptr [0xa2735087], al
0x735087e9: xchg dword ptr [eax + 0x73], edx
0x735087ec: and byte ptr [ebx - 0x74df8cb0], cl
0x735087f2: push eax
0x735087f3: jae 0x73508815
0x735087f5: mov edx, dword ptr [eax + 0x73]
0x735087f8: inc edx
0x735087f9: mov edx, dword ptr [eax + 0x73]
0x735087fc: mov edx, dword ptr ds:[eax + 0x73]
0x73508800: test eax, 0x4b735087
0x73508805: mov edx, dword ptr [eax + 0x73]
0x73508808: push eax
0x73508809: mov edx, dword ptr [eax + 0x73]
0x7350880c: insb byte ptr es:[edi], dx
0x7350880d: mov edx, dword ptr [eax + 0x73]
0x73508810: jno 0x7350879d
0x73508812: push eax
0x73508813: jae 0x73508796
0x73508815: mov edx, dword ptr [eax + 0x73]
0x73508818: jno 0x735087a5
0x7350881a: push eax
0x7350881b: jae 0x7350883d
0x7350881d: mov edx, dword ptr [eax + 0x73]
0x73508820: xor al, 0x8b
0x73508822: push eax
0x73508823: jae 0x73508859
0x73508825: mov edx, dword ptr [eax + 0x73]
0x73508828: dec ebx
0x73508829: mov edx, dword ptr [eax + 0x73]
0x7350882c: mov byte ptr [0xa2735087], al
0x73508831: xchg dword ptr [eax + 0x73], edx
0x73508834: and byte ptr [ebx - 0x74df8cb0], cl
0x7350883a: push eax

__vbaVarAdd 0x7352902d
0x7352902d: push dword ptr [esp + 4]
0x73529031: push dword ptr [esp + 0xc]
0x73529035: push dword ptr [esp + 0x14]
0x73529039: call dword ptr [0x7352fe14]
0x7352903f: test eax, eax
0x73529041: jge 0x7352904f
0x73529043: push eax
0x73529044: call 0x734449f7
0x73529049: push eax
0x7352904a: call 0x73445359
0x7352904f: mov eax, dword ptr [esp + 4]
0x73529053: ret 0xc
0x73529056: push dword ptr [esp + 4]
0x7352905a: push dword ptr [esp + 0xc]
0x7352905e: push dword ptr [esp + 0x14]
0x73529062: call dword ptr [0x7352fe40]
0x73529068: test eax, eax
0x7352906a: jge 0x73529078
0x7352906c: push eax
0x7352906d: call 0x734449f7
0x73529072: push eax
0x73529073: call 0x73445359
0x73529078: mov eax, dword ptr [esp + 4]
0x7352907c: ret 0xc
0x7352907f: push ebp
0x73529080: mov ebp, esp
0x73529082: sub esp, 0x4c
0x73529085: push ebx
0x73529086: push esi
0x73529087: push edi
0x73529088: call 0x73446456
0x7352908d: cmp dword ptr [ebp + 8], 0
0x73529091: mov dword ptr [ebp - 4], eax
0x73529094: jne 0x7352909d
0x73529096: push 0x5b
0x73529098: call 0x73445359
0x7352909d: movsx esi, word ptr [ebp + 0x14]
0x735290a1: push 8
0x735290a3: xor eax, eax
0x735290a5: pop ecx
0x735290a6: lea edi, [ebp - 0x4c]
0x735290a9: rep stosd dword ptr es:[edi], eax
0x735290ab: mov eax, dword ptr [ebp + 0x10]
0x735290ae: mov edi, 0x7343ae48
0x735290b3: mov dword ptr [ebp - 0x1c], eax
0x735290b6: lea eax, [esi + 1]
0x735290b9: mov dword ptr [ebp - 0x14], eax
0x735290bc: lea eax, [ebp - 8]
0x735290bf: mov dword ptr [ebp - 0x18], eax
0x735290c2: lea eax, [ebp - 0xc]
0x735290c5: push eax
0x735290c6: lea eax, [ebp - 0x4c]
0x735290c9: push eax
0x735290ca: lea eax, [ebp - 0x1c]

__vbaVarDiv 0x73528ef5
0x73528ef5: push dword ptr [esp + 4]
0x73528ef9: push dword ptr [esp + 0xc]
0x73528efd: push dword ptr [esp + 0x14]
0x73528f01: call dword ptr [0x7352fe20]
0x73528f07: test eax, eax
0x73528f09: jge 0x73528f17
0x73528f0b: push eax
0x73528f0c: call 0x734449f7
0x73528f11: push eax
0x73528f12: call 0x73445359
0x73528f17: mov eax, dword ptr [esp + 4]
0x73528f1b: ret 0xc
0x73528f1e: push dword ptr [esp + 4]
0x73528f22: push dword ptr [esp + 0xc]
0x73528f26: push dword ptr [esp + 0x14]
0x73528f2a: call dword ptr [0x7352fe28]
0x73528f30: test eax, eax
0x73528f32: jge 0x73528f40
0x73528f34: push eax
0x73528f35: call 0x734449f7
0x73528f3a: push eax
0x73528f3b: call 0x73445359
0x73528f40: mov eax, dword ptr [esp + 4]
0x73528f44: ret 0xc
0x73528f47: push dword ptr [esp + 4]
0x73528f4b: push dword ptr [esp + 0xc]
0x73528f4f: push dword ptr [esp + 0x14]
0x73528f53: call dword ptr [0x7352fe30]
0x73528f59: test eax, eax
0x73528f5b: jge 0x73528f69
0x73528f5d: push eax
0x73528f5e: call 0x734449f7
0x73528f63: push eax
0x73528f64: call 0x73445359
0x73528f69: mov eax, dword ptr [esp + 4]
0x73528f6d: ret 0xc
0x73528f70: push dword ptr [esp + 4]
0x73528f74: push dword ptr [esp + 0xc]
0x73528f78: push dword ptr [esp + 0x14]
0x73528f7c: call dword ptr [0x7352fe3c]
0x73528f82: test eax, eax
0x73528f84: jge 0x73528f92
0x73528f86: push eax
0x73528f87: call 0x734449f7
0x73528f8c: push eax
0x73528f8d: call 0x73445359

__vbaVarMove 0x7352886e
0x7352886e: push esi
0x7352886f: mov esi, ecx
0x73528871: push edi
0x73528872: mov edi, edx
0x73528874: mov ax, word ptr [esi]
0x73528877: cmp ax, 8
0x7352887b: jb 0x7352889f
0x7352887d: and eax, 0xffff
0x73528882: add eax, -8
0x73528885: cmp eax, 9
0x73528888: ja 0x735288e4
0x7352888a: jmp dword ptr [eax*4 + 0x73528910]
0x73528891: mov eax, dword ptr [esi + 8]
0x73528894: test eax, eax
0x73528896: je 0x7352889f
0x73528898: push eax
0x73528899: call dword ptr [0x734219e0]
0x7352889f: mov eax, dword ptr [edi]
0x735288a1: cmp ax, 9
0x735288a5: jne 0x735288ed
0x735288a7: mov edx, dword ptr [edi + 8]
0x735288aa: push esi
0x735288ab: push 3
0x735288ad: push 0
0x735288af: push 0
0x735288b1: push 0
0x735288b3: push 0
0x735288b5: push edx
0x735288b6: mov dword ptr [esi], 0
0x735288bc: call 0x734ff20f
0x735288c1: mov eax, dword ptr [edi + 8]
0x735288c4: push eax
0x735288c5: mov ecx, dword ptr [eax]
0x735288c7: call dword ptr [ecx + 8]
0x735288ca: mov dword ptr [edi], 0
0x735288d0: mov eax, esi
0x735288d2: pop edi
0x735288d3: pop esi
0x735288d4: ret 
0x735288d5: mov eax, dword ptr [esi + 8]
0x735288d8: test eax, eax
0x735288da: je 0x7352889f
0x735288dc: mov ecx, dword ptr [eax]
0x735288de: push eax
0x735288df: call dword ptr [ecx + 8]
0x735288e2: jmp 0x7352889f
0x735288e4: mov ecx, esi
0x735288e6: call 0x7352009e
0x735288eb: jmp 0x7352889f
0x735288ed: mov edx, dword ptr [edi + 4]
0x735288f0: mov ecx, dword ptr [edi + 0xc]
0x735288f3: mov dword ptr [esi], eax
0x735288f5: mov eax, dword ptr [edi + 8]
0x735288f8: mov dword ptr [esi + 8], eax
0x735288fb: mov dword ptr [edi], 0
0x73528901: mov dword ptr [esi + 4], edx
0x73528904: mov dword ptr [esi + 0xc], ecx
0x73528907: mov eax, esi
0x73528909: pop edi
0x7352890a: pop esi
0x7352890b: ret 
0x7352890c: add byte ptr [eax], al

__vbaVarMul 0x73528ecc
0x73528ecc: push dword ptr [esp + 4]
0x73528ed0: push dword ptr [esp + 0xc]
0x73528ed4: push dword ptr [esp + 0x14]
0x73528ed8: call dword ptr [0x7352fe34]
0x73528ede: test eax, eax
0x73528ee0: jge 0x73528eee
0x73528ee2: push eax
0x73528ee3: call 0x734449f7
0x73528ee8: push eax
0x73528ee9: call 0x73445359
0x73528eee: mov eax, dword ptr [esp + 4]
0x73528ef2: ret 0xc
0x73528ef5: push dword ptr [esp + 4]
0x73528ef9: push dword ptr [esp + 0xc]
0x73528efd: push dword ptr [esp + 0x14]
0x73528f01: call dword ptr [0x7352fe20]
0x73528f07: test eax, eax
0x73528f09: jge 0x73528f17
0x73528f0b: push eax
0x73528f0c: call 0x734449f7
0x73528f11: push eax
0x73528f12: call 0x73445359
0x73528f17: mov eax, dword ptr [esp + 4]
0x73528f1b: ret 0xc
0x73528f1e: push dword ptr [esp + 4]
0x73528f22: push dword ptr [esp + 0xc]
0x73528f26: push dword ptr [esp + 0x14]
0x73528f2a: call dword ptr [0x7352fe28]
0x73528f30: test eax, eax
0x73528f32: jge 0x73528f40
0x73528f34: push eax
0x73528f35: call 0x734449f7
0x73528f3a: push eax
0x73528f3b: call 0x73445359
0x73528f40: mov eax, dword ptr [esp + 4]
0x73528f44: ret 0xc
0x73528f47: push dword ptr [esp + 4]
0x73528f4b: push dword ptr [esp + 0xc]
0x73528f4f: push dword ptr [esp + 0x14]
0x73528f53: call dword ptr [0x7352fe30]
0x73528f59: test eax, eax
0x73528f5b: jge 0x73528f69
0x73528f5d: push eax
0x73528f5e: call 0x734449f7
0x73528f63: push eax
0x73528f64: call 0x73445359

__vbaVarNeg 0x73528f99
0x73528f99: push dword ptr [esp + 4]
0x73528f9d: push dword ptr [esp + 0xc]
0x73528fa1: call dword ptr [0x7352fe54]
0x73528fa7: test eax, eax
0x73528fa9: jge 0x73528fb7
0x73528fab: push eax
0x73528fac: call 0x734449f7
0x73528fb1: push eax
0x73528fb2: call 0x73445359
0x73528fb7: mov eax, dword ptr [esp + 4]
0x73528fbb: ret 8
0x73528fbe: push dword ptr [esp + 4]
0x73528fc2: push dword ptr [esp + 0xc]
0x73528fc6: call dword ptr [0x7352fe48]
0x73528fcc: test eax, eax
0x73528fce: jge 0x73528fdc
0x73528fd0: push eax
0x73528fd1: call 0x734449f7
0x73528fd6: push eax
0x73528fd7: call 0x73445359
0x73528fdc: mov eax, dword ptr [esp + 4]
0x73528fe0: ret 8
0x73528fe3: push dword ptr [esp + 4]
0x73528fe7: push dword ptr [esp + 0xc]
0x73528feb: call dword ptr [0x7352fe4c]
0x73528ff1: test eax, eax
0x73528ff3: jge 0x73529001
0x73528ff5: push eax
0x73528ff6: call 0x734449f7
0x73528ffb: push eax
0x73528ffc: call 0x73445359
0x73529001: mov eax, dword ptr [esp + 4]
0x73529005: ret 8
0x73529008: push dword ptr [esp + 4]
0x7352900c: push dword ptr [esp + 0xc]
0x73529010: call dword ptr [0x7352fe50]
0x73529016: test eax, eax
0x73529018: jge 0x73529026
0x7352901a: push eax
0x7352901b: call 0x734449f7
0x73529020: push eax
0x73529021: call 0x73445359
0x73529026: mov eax, dword ptr [esp + 4]
0x7352902a: ret 8
0x7352902d: push dword ptr [esp + 4]
0x73529031: push dword ptr [esp + 0xc]
0x73529035: push dword ptr [esp + 0x14]

__vbaVarSub 0x73529056
0x73529056: push dword ptr [esp + 4]
0x7352905a: push dword ptr [esp + 0xc]
0x7352905e: push dword ptr [esp + 0x14]
0x73529062: call dword ptr [0x7352fe40]
0x73529068: test eax, eax
0x7352906a: jge 0x73529078
0x7352906c: push eax
0x7352906d: call 0x734449f7
0x73529072: push eax
0x73529073: call 0x73445359
0x73529078: mov eax, dword ptr [esp + 4]
0x7352907c: ret 0xc
0x7352907f: push ebp
0x73529080: mov ebp, esp
0x73529082: sub esp, 0x4c
0x73529085: push ebx
0x73529086: push esi
0x73529087: push edi
0x73529088: call 0x73446456
0x7352908d: cmp dword ptr [ebp + 8], 0
0x73529091: mov dword ptr [ebp - 4], eax
0x73529094: jne 0x7352909d
0x73529096: push 0x5b
0x73529098: call 0x73445359
0x7352909d: movsx esi, word ptr [ebp + 0x14]
0x735290a1: push 8
0x735290a3: xor eax, eax
0x735290a5: pop ecx
0x735290a6: lea edi, [ebp - 0x4c]
0x735290a9: rep stosd dword ptr es:[edi], eax
0x735290ab: mov eax, dword ptr [ebp + 0x10]
0x735290ae: mov edi, 0x7343ae48
0x735290b3: mov dword ptr [ebp - 0x1c], eax
0x735290b6: lea eax, [esi + 1]
0x735290b9: mov dword ptr [ebp - 0x14], eax
0x735290bc: lea eax, [ebp - 8]
0x735290bf: mov dword ptr [ebp - 0x18], eax
0x735290c2: lea eax, [ebp - 0xc]
0x735290c5: push eax
0x735290c6: lea eax, [ebp - 0x4c]
0x735290c9: push eax
0x735290ca: lea eax, [ebp - 0x1c]
0x735290cd: push 0
0x735290cf: push eax
0x735290d0: push 4
0x735290d2: mov dword ptr [ebp - 8], 0xfffffffd
0x735290d9: push dword ptr [ebp - 4]
0x735290dc: mov dword ptr [ebp - 0x10], 1
0x735290e3: push edi
0x735290e4: push dword ptr [ebp + 0xc]
0x735290e7: push dword ptr [ebp + 8]
0x735290ea: call 0x73446697
0x735290ef: mov ebx, eax
0x735290f1: test ebx, ebx

__vbaVarVargNofree 0x73528af9
0x73528af9: push esi
0x73528afa: mov eax, edx
0x73528afc: mov esi, ecx
0x73528afe: mov cx, word ptr [eax]
0x73528b01: test ch, 0x40
0x73528b04: je 0x73528b1b
0x73528b06: cmp cx, 0x400c
0x73528b0b: jne 0x73528b12
0x73528b0d: mov eax, dword ptr [eax + 8]
0x73528b10: pop esi
0x73528b11: ret 
0x73528b12: push eax
0x73528b13: push esi
0x73528b14: call 0x735201de
0x73528b19: mov eax, esi
0x73528b1b: pop esi
0x73528b1c: ret 
0x73528b1d: mov eax, ecx
0x73528b1f: cmp word ptr [eax], 0x400c
0x73528b24: jne 0x73528b29
0x73528b26: mov eax, dword ptr [eax + 8]
0x73528b29: ret 
0x73528b2a: sub esp, 0x10
0x73528b2d: mov eax, ecx
0x73528b2f: push ebx
0x73528b30: push esi
0x73528b31: push edi
0x73528b32: mov edx, dword ptr [eax]
0x73528b34: test dh, 0x40
0x73528b37: mov edi, dword ptr [eax + 4]
0x73528b3a: mov dword ptr [esp + 0xc], edx
0x73528b3e: mov esi, dword ptr [eax + 8]
0x73528b41: mov ebx, dword ptr [eax + 0xc]
0x73528b44: jne 0x73528b53
0x73528b46: mov word ptr [esp + 0xc], 0x400c
0x73528b4d: mov edx, dword ptr [esp + 0xc]
0x73528b51: mov esi, ecx
0x73528b53: mov eax, dword ptr [esp + 0x20]
0x73528b57: mov ecx, eax
0x73528b59: mov dword ptr [ecx], edx
0x73528b5b: mov dword ptr [ecx + 4], edi
0x73528b5e: pop edi
0x73528b5f: mov dword ptr [ecx + 8], esi
0x73528b62: pop esi
0x73528b63: mov dword ptr [ecx + 0xc], ebx
0x73528b66: pop ebx
0x73528b67: add esp, 0x10
0x73528b6a: ret 4
0x73528b6d: mov eax, ecx
0x73528b6f: push esi
0x73528b70: mov ecx, edx
0x73528b72: push edi
0x73528b73: mov esi, eax
0x73528b75: mov edi, dword ptr [ecx]
0x73528b77: mov dword ptr [esi], edi
0x73528b79: mov edi, dword ptr [ecx + 4]
0x73528b7c: mov dword ptr [esi + 4], edi
0x73528b7f: mov edi, dword ptr [ecx + 8]
0x73528b82: mov dword ptr [esi + 8], edi
0x73528b85: mov ecx, dword ptr [ecx + 0xc]
0x73528b88: mov dword ptr [esi + 0xc], ecx
0x73528b8b: test byte ptr [eax + 1], 0x40
0x73528b8f: jne 0x73528b99
0x73528b91: mov dword ptr [eax + 8], edx
0x73528b94: mov word ptr [eax], 0x400c
