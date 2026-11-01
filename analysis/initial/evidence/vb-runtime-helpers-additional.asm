
__vbaFreeVar 0x7352009e
0x7352009e: push esi
0x7352009f: mov esi, ecx
0x735200a1: mov cx, word ptr [esi]
0x735200a4: cmp cx, 8
0x735200a8: jb 0x735200fc
0x735200aa: test ch, 0x40
0x735200ad: jne 0x735200fc
0x735200af: mov eax, ecx
0x735200b1: and eax, 0xffff
0x735200b6: and ah, 0x7f
0x735200b9: cmp eax, 0x11
0x735200bc: ja 0x73527387
0x735200c2: xor edx, edx
0x735200c4: mov dl, byte ptr [eax + 0x73522758]
0x735200ca: jmp dword ptr [edx*4 + 0x73522738]
0x735200d1: mov eax, dword ptr [esi + 8]
0x735200d4: test eax, eax
0x735200d6: je 0x735200fc
0x735200d8: push eax
0x735200d9: call dword ptr [0x734219e0]
0x735200df: mov dword ptr [esi], 0
0x735200e5: pop esi
0x735200e6: ret 
0x735200e7: mov eax, dword ptr [esi + 8]
0x735200ea: test eax, eax
0x735200ec: je 0x735200fc
0x735200ee: mov ecx, dword ptr [eax]
0x735200f0: push eax
0x735200f1: call dword ptr [ecx + 8]
0x735200f4: mov dword ptr [esi], 0
0x735200fa: pop esi
0x735200fb: ret 
0x735200fc: mov dword ptr [esi], 0
0x73520102: pop esi
0x73520103: ret 
0x73520104: push dword ptr [esp + 0xc]
0x73520108: push dword ptr [esp + 0xc]
0x7352010c: push 0
0x7352010e: call 0x73520017
0x73520113: mov ecx, eax
0x73520115: mov eax, dword ptr [esp + 4]
0x73520119: cmp ecx, 2
0x7352011c: je 0x7352795e
0x73520122: mov cx, word ptr [ecx*4 + 0x7344fc58]
0x7352012a: mov word ptr [eax], 0xb
0x7352012f: mov word ptr [eax + 8], cx
0x73520133: ret 0xc
0x73520136: push dword ptr [esp + 4]
0x7352013a: push dword ptr [esp + 0xc]
0x7352013e: push dword ptr [esp + 0x14]
0x73520142: call dword ptr [0x7352fe18]
0x73520148: test eax, eax
0x7352014a: jl 0x73527806
0x73520150: mov eax, dword ptr [esp + 4]
0x73520154: ret 0xc
0x73520157: mov ecx, dword ptr [esp + 4]
0x7352015b: xor eax, eax
0x7352015d: mov ax, word ptr [ecx]
0x73520160: cmp eax, 0x11
0x73520163: ja 0x73520180
0x73520165: xor edx, edx
0x73520167: mov dl, byte ptr [eax + 0x735227a0]
0x7352016d: jmp dword ptr [edx*4 + 0x7352276c]
0x73520174: mov ax, word ptr [ecx + 8]

__vbaFreeVarList 0x73520073
0x73520073: mov ecx, dword ptr [esp + 8]
0x73520077: push esi
0x73520078: lea esi, [esp + 0x10]
0x7352007c: call 0x7352009e
0x73520081: mov eax, dword ptr [esp + 8]
0x73520085: cmp eax, 1
0x73520088: jbe 0x7352009c
0x7352008a: push edi
0x7352008b: lea edi, [eax - 1]
0x7352008e: mov ecx, dword ptr [esi]
0x73520090: add esi, 4
0x73520093: call 0x7352009e
0x73520098: dec edi
0x73520099: jne 0x7352008e
0x7352009b: pop edi
0x7352009c: pop esi
0x7352009d: ret 
0x7352009e: push esi
0x7352009f: mov esi, ecx
0x735200a1: mov cx, word ptr [esi]
0x735200a4: cmp cx, 8
0x735200a8: jb 0x735200fc
0x735200aa: test ch, 0x40
0x735200ad: jne 0x735200fc
0x735200af: mov eax, ecx
0x735200b1: and eax, 0xffff
0x735200b6: and ah, 0x7f
0x735200b9: cmp eax, 0x11
0x735200bc: ja 0x73527387
0x735200c2: xor edx, edx
0x735200c4: mov dl, byte ptr [eax + 0x73522758]
0x735200ca: jmp dword ptr [edx*4 + 0x73522738]
0x735200d1: mov eax, dword ptr [esi + 8]
0x735200d4: test eax, eax
0x735200d6: je 0x735200fc
0x735200d8: push eax
0x735200d9: call dword ptr [0x734219e0]
0x735200df: mov dword ptr [esi], 0
0x735200e5: pop esi
0x735200e6: ret 
0x735200e7: mov eax, dword ptr [esi + 8]
0x735200ea: test eax, eax
0x735200ec: je 0x735200fc
0x735200ee: mov ecx, dword ptr [eax]
0x735200f0: push eax
0x735200f1: call dword ptr [ecx + 8]
0x735200f4: mov dword ptr [esi], 0
0x735200fa: pop esi
0x735200fb: ret 
0x735200fc: mov dword ptr [esi], 0
0x73520102: pop esi
0x73520103: ret 
0x73520104: push dword ptr [esp + 0xc]
0x73520108: push dword ptr [esp + 0xc]
0x7352010c: push 0
0x7352010e: call 0x73520017
0x73520113: mov ecx, eax
0x73520115: mov eax, dword ptr [esp + 4]
0x73520119: cmp ecx, 2
0x7352011c: je 0x7352795e
0x73520122: mov cx, word ptr [ecx*4 + 0x7344fc58]
0x7352012a: mov word ptr [eax], 0xb
0x7352012f: mov word ptr [eax + 8], cx
0x73520133: ret 0xc
0x73520136: push dword ptr [esp + 4]
0x7352013a: push dword ptr [esp + 0xc]
0x7352013e: push dword ptr [esp + 0x14]
0x73520142: call dword ptr [0x7352fe18]
0x73520148: test eax, eax

__vbaI4Var 0x73508771
0x73508771: mov ecx, 0x73508964
0x73508776: jmp 0x73508744
0x73508778: mov ecx, 0x7350891c
0x7350877d: jmp 0x73508744
0x7350877f: mov ecx, 0x735088d4
0x73508784: jmp 0x73508744
0x73508786: mov ecx, 0x7350888c
0x7350878b: jmp 0x73508744
0x7350878d: mov ecx, 0x735087fc
0x73508792: jmp 0x73508744
0x73508794: mov ecx, 0x73508844
0x73508799: jmp 0x73508744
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
0x7350883b: jae 0x7350885d
0x7350883d: mov edx, dword ptr [eax + 0x73]
0x73508840: inc edx
0x73508841: mov edx, dword ptr [eax + 0x73]
0x73508844: mov edx, dword ptr ds:[eax + 0x73]
0x73508848: test eax, 0x4b735087

__vbaPowerR8 0x73505767
0x73505767: push ebp
0x73505768: mov ebp, esp
0x7350576a: fld qword ptr [0x73450700]
0x73505770: fld qword ptr [ebp + 8]
0x73505773: fcomp st(1)
0x73505775: fnstsw ax
0x73505777: sahf 
0x73505778: jne 0x73505790
0x7350577a: fld qword ptr [ebp + 0x10]
0x7350577d: fcomp st(1)
0x7350577f: fnstsw ax
0x73505781: sahf 
0x73505782: jne 0x73505790
0x73505784: fstp st(0)
0x73505786: fld qword ptr [0x73450718]
0x7350578c: pop ebp
0x7350578d: ret 0x10
0x73505790: fld qword ptr [ebp + 8]
0x73505793: fcomp st(1)
0x73505795: fnstsw ax
0x73505797: sahf 
0x73505798: jne 0x735057a4
0x7350579a: fld qword ptr [ebp + 0x10]
0x7350579d: fcomp st(1)
0x7350579f: fnstsw ax
0x735057a1: sahf 
0x735057a2: jb 0x735057ce
0x735057a4: fld qword ptr [ebp + 8]
0x735057a7: fcomp st(1)
0x735057a9: fnstsw ax
0x735057ab: sahf 
0x735057ac: fstp st(0)
0x735057ae: jae 0x735057d2
0x735057b0: fld qword ptr [ebp + 0x10]
0x735057b3: push ecx
0x735057b4: push ecx
0x735057b5: fstp qword ptr [esp]
0x735057b8: call 0x73510307
0x735057bd: fcomp qword ptr [ebp + 0x10]
0x735057c0: pop ecx
0x735057c1: pop ecx
0x735057c2: fnstsw ax
0x735057c4: sahf 
0x735057c5: je 0x735057d2
0x735057c7: push 5
0x735057c9: call 0x73445359
0x735057ce: fstp st(0)
0x735057d0: jmp 0x735057c7
0x735057d2: call 0x734368b8
0x735057d7: fld qword ptr [ebp + 8]
0x735057da: fld qword ptr [ebp + 0x10]
0x735057dd: and dword ptr [eax], 0
0x735057e0: call 0x73510400
0x735057e5: fst qword ptr [ebp + 0x10]
0x735057e8: push ecx
0x735057e9: push ecx
0x735057ea: fstp qword ptr [esp]
0x735057ed: call 0x73510256
0x735057f2: pop ecx
0x735057f3: test eax, eax
0x735057f5: pop ecx
0x735057f6: je 0x73505821
0x735057f8: call 0x734368b8
0x735057fd: cmp dword ptr [eax], 0x22
0x73505800: jne 0x73505810
0x73505802: fld qword ptr [ebp + 0x10]
0x73505805: fcomp qword ptr [0x73450700]
0x7350580b: fnstsw ax
0x7350580d: sahf 
0x7350580e: jne 0x73505821
0x73505810: call 0x734368b8
0x73505815: cmp dword ptr [eax], 0x21
0x73505818: jne 0x73505825
0x7350581a: push 5
0x7350581c: call 0x73445359
0x73505821: push 6
0x73505823: jmp 0x7350581c
0x73505825: fld qword ptr [ebp + 0x10]
0x73505828: jmp 0x7350578c
0x7350582d: push ebp
0x7350582e: mov ebp, esp
0x73505830: sub esp, 0x10
0x73505833: mov eax, dword ptr [ebp + 0xc]
0x73505836: push esi
0x73505837: push edi
0x73505838: cmp word ptr [eax], 1
0x7350583c: je 0x7350585f
0x7350583e: push eax

__vbaVarCopy 0x7352043c
0x7352043c: push ecx
0x7352043d: mov eax, dword ptr [0x7352feb0]
0x73520442: push ebx
0x73520443: push ebp
0x73520444: push esi
0x73520445: push edi
0x73520446: mov ebx, edx
0x73520448: mov esi, ecx
0x7352044a: push eax
0x7352044b: call dword ptr [0x734210ac]
0x73520451: mov bp, word ptr [ebx]
0x73520454: lea edi, [eax + 0x50]
0x73520457: mov ax, word ptr [esi]
0x7352045a: cmp bp, 8
0x7352045e: jb 0x7352746c
0x73520464: mov ecx, ebp
0x73520466: and ecx, 0xffff
0x7352046c: cmp ecx, 0x11
0x7352046f: ja 0x73527544
0x73520475: xor edx, edx
0x73520477: mov dl, byte ptr [ecx + 0x73522840]
0x7352047d: jmp dword ptr [edx*4 + 0x73522818]
0x73520484: cmp ebx, esi
0x73520486: je 0x735204be
0x73520488: mov ecx, esi
0x7352048a: call 0x7352009e
0x7352048f: mov ebx, dword ptr [ebx + 8]
0x73520492: mov word ptr [esi], 8
0x73520497: test ebx, ebx
0x73520499: mov dword ptr [esi + 8], 0
0x735204a0: je 0x735204be
0x735204a2: je 0x735274f3
0x735204a8: mov eax, dword ptr [ebx - 4]
0x735204ab: push eax
0x735204ac: push ebx
0x735204ad: call dword ptr [0x734219ec]
0x735204b3: test eax, eax
0x735204b5: mov dword ptr [esi + 8], eax
0x735204b8: je 0x735274fa
0x735204be: mov eax, esi
0x735204c0: pop edi
0x735204c1: pop esi
0x735204c2: pop ebp
0x735204c3: pop ebx
0x735204c4: pop ecx
0x735204c5: ret 
0x735204c6: pop eax
0x735204c7: pop ecx
0x735204c8: cmp ecx, dword ptr fs:[0]
0x735204cf: je 0x735204d9
0x735204d1: push ecx
0x735204d2: push ecx
0x735204d3: call 0x735204ee
0x735204d8: pop ecx
0x735204d9: pop eax
0x735204da: mov ebx, dword ptr [ecx + 0x1c]
0x735204dd: mov esi, dword ptr [ecx + 0x14]
0x735204e0: mov edi, dword ptr [ecx + 0x18]
0x735204e3: mov esp, dword ptr [ecx + 0xc]
0x735204e6: mov ebp, dword ptr [ecx + 0x10]
0x735204e9: mov edx, dword ptr [ecx + 8]
0x735204ec: jmp edx
0x735204ee: push ebp
0x735204ef: mov ebp, esp
0x735204f1: push ebx
0x735204f2: push esi
0x735204f3: push edi
0x735204f4: push 0
0x735204f6: push 0
0x735204f8: push 0x73520505
0x735204fd: push dword ptr [ebp + 8]
0x73520500: call 0x73444cee
0x73520505: pop edi
0x73520506: pop esi
0x73520507: pop ebx
0x73520508: leave 
0x73520509: ret 4
0x7352050c: push ebp
0x7352050d: mov ebp, esp
0x7352050f: push ebx
0x73520510: push esi
0x73520511: mov esi, dword ptr [ebp + 8]
0x73520514: push edi
0x73520515: mov edi, dword ptr [esi + 0x18]

__vbaVarPow 0x73528f70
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
0x73528f92: mov eax, dword ptr [esp + 4]
0x73528f96: ret 0xc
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
0x73529039: call dword ptr [0x7352fe14]
0x7352903f: test eax, eax
0x73529041: jge 0x7352904f
0x73529043: push eax
0x73529044: call 0x734449f7
0x73529049: push eax

__vbaVarTstEq 0x7352abe6
0x7352abe6: push dword ptr [esp + 8]
0x7352abea: push dword ptr [esp + 8]
0x7352abee: push 0
0x7352abf0: call 0x73520017
0x7352abf5: mov eax, dword ptr [eax*4 + 0x7344fc44]
0x7352abfc: ret 8
0x7352abff: push dword ptr [esp + 8]
0x7352ac03: push dword ptr [esp + 8]
0x7352ac07: push 0
0x7352ac09: call 0x73520017
0x7352ac0e: mov eax, dword ptr [eax*4 + 0x7344fc64]
0x7352ac15: ret 8
0x7352ac18: push dword ptr [esp + 8]
0x7352ac1c: push dword ptr [esp + 8]
0x7352ac20: push 0
0x7352ac22: call 0x73520017
0x7352ac27: mov eax, dword ptr [eax*4 + 0x7344fc50]
0x7352ac2e: ret 8
0x7352ac31: push dword ptr [esp + 8]
0x7352ac35: push dword ptr [esp + 8]
0x7352ac39: push 0
0x7352ac3b: call 0x73520017
0x7352ac40: mov eax, dword ptr [eax*4 + 0x7344fc68]
0x7352ac47: ret 8
0x7352ac4a: push dword ptr [esp + 8]
0x7352ac4e: push dword ptr [esp + 8]
0x7352ac52: push 0
0x7352ac54: call 0x73520017
0x7352ac59: mov eax, dword ptr [eax*4 + 0x7344fc48]
0x7352ac60: ret 8
0x7352ac63: push dword ptr [esp + 8]
0x7352ac67: push dword ptr [esp + 8]
0x7352ac6b: push 1
0x7352ac6d: call 0x73520017
0x7352ac72: mov eax, dword ptr [eax*4 + 0x7344fc44]
0x7352ac79: ret 8
0x7352ac7c: push dword ptr [esp + 8]
0x7352ac80: push dword ptr [esp + 8]
0x7352ac84: push 1
0x7352ac86: call 0x73520017
0x7352ac8b: mov eax, dword ptr [eax*4 + 0x7344fc58]
0x7352ac92: ret 8
0x7352ac95: push dword ptr [esp + 8]
0x7352ac99: push dword ptr [esp + 8]
0x7352ac9d: push 1
0x7352ac9f: call 0x73520017
0x7352aca4: mov eax, dword ptr [eax*4 + 0x7344fc64]
0x7352acab: ret 8
0x7352acae: push dword ptr [esp + 8]
0x7352acb2: push dword ptr [esp + 8]
0x7352acb6: push 1
0x7352acb8: call 0x73520017

__vbaVargVarCopy 0x73528bac
0x73528bac: push esi
0x73528bad: mov esi, ecx
0x73528baf: push 0
0x73528bb1: push esi
0x73528bb2: push edx
0x73528bb3: call 0x73528494
0x73528bb8: mov eax, esi
0x73528bba: pop esi
0x73528bbb: ret 
0x73528bbc: push esi
0x73528bbd: mov esi, dword ptr [esp + 8]
0x73528bc1: cmp word ptr [esi], 0x400c
0x73528bc6: jne 0x73528bcb
0x73528bc8: mov esi, dword ptr [esi + 8]
0x73528bcb: mov ax, word ptr [esi]
0x73528bce: cmp ax, 0x4009
0x73528bd2: je 0x73528c0e
0x73528bd4: cmp ax, 0x400d
0x73528bd8: je 0x73528c0e
0x73528bda: test ah, 0x40
0x73528bdd: jne 0x73528c07
0x73528bdf: mov ecx, esi
0x73528be1: call 0x7352009e
0x73528be6: lea eax, [esi + 8]
0x73528be9: push 1
0x73528beb: push eax
0x73528bec: mov word ptr [esi], 9
0x73528bf1: mov dword ptr [eax], 0
0x73528bf7: mov eax, dword ptr [esp + 0x14]
0x73528bfb: push eax
0x73528bfc: call 0x7351ff74
0x73528c01: mov eax, esi
0x73528c03: pop esi
0x73528c04: ret 8
0x73528c07: push 0xd
0x73528c09: call 0x73445359
0x73528c0e: mov ecx, dword ptr [esi + 8]
0x73528c11: mov edx, dword ptr [esp + 0xc]
0x73528c15: push 1
0x73528c17: push ecx
0x73528c18: push edx
0x73528c19: call 0x7351ff74
0x73528c1e: mov eax, esi
0x73528c20: pop esi
0x73528c21: ret 8
0x73528c24: push esi
0x73528c25: mov esi, dword ptr [esp + 8]
0x73528c29: cmp word ptr [esi], 0x400c
0x73528c2e: jne 0x73528c33
0x73528c30: mov esi, dword ptr [esi + 8]
0x73528c33: mov ax, word ptr [esi]
0x73528c36: cmp ax, 0x4009
0x73528c3a: je 0x73528c76
0x73528c3c: cmp ax, 0x400d
0x73528c40: je 0x73528c76
0x73528c42: test ah, 0x40
0x73528c45: jne 0x73528c6f
0x73528c47: mov ecx, esi
0x73528c49: call 0x7352009e
0x73528c4e: lea eax, [esi + 8]
0x73528c51: push 0
0x73528c53: push eax
0x73528c54: mov word ptr [esi], 9
0x73528c59: mov dword ptr [eax], 0
0x73528c5f: mov eax, dword ptr [esp + 0x14]
0x73528c63: push eax
0x73528c64: call 0x7351ff74
0x73528c69: mov eax, esi
0x73528c6b: pop esi
0x73528c6c: ret 8
0x73528c6f: push 0xd
0x73528c71: call 0x73445359
0x73528c76: mov ecx, dword ptr [esi + 8]
0x73528c79: mov edx, dword ptr [esp + 0xc]
0x73528c7d: push 0
0x73528c7f: push ecx
0x73528c80: push edx
0x73528c81: call 0x7351ff74
0x73528c86: mov eax, esi

__vbaVargVarMove 0x73528b9c
0x73528b9c: push esi
0x73528b9d: mov esi, ecx
0x73528b9f: push 1
0x73528ba1: push esi
0x73528ba2: push edx
0x73528ba3: call 0x73528494
0x73528ba8: mov eax, esi
0x73528baa: pop esi
0x73528bab: ret 
0x73528bac: push esi
0x73528bad: mov esi, ecx
0x73528baf: push 0
0x73528bb1: push esi
0x73528bb2: push edx
0x73528bb3: call 0x73528494
0x73528bb8: mov eax, esi
0x73528bba: pop esi
0x73528bbb: ret 
0x73528bbc: push esi
0x73528bbd: mov esi, dword ptr [esp + 8]
0x73528bc1: cmp word ptr [esi], 0x400c
0x73528bc6: jne 0x73528bcb
0x73528bc8: mov esi, dword ptr [esi + 8]
0x73528bcb: mov ax, word ptr [esi]
0x73528bce: cmp ax, 0x4009
0x73528bd2: je 0x73528c0e
0x73528bd4: cmp ax, 0x400d
0x73528bd8: je 0x73528c0e
0x73528bda: test ah, 0x40
0x73528bdd: jne 0x73528c07
0x73528bdf: mov ecx, esi
0x73528be1: call 0x7352009e
0x73528be6: lea eax, [esi + 8]
0x73528be9: push 1
0x73528beb: push eax
0x73528bec: mov word ptr [esi], 9
0x73528bf1: mov dword ptr [eax], 0
0x73528bf7: mov eax, dword ptr [esp + 0x14]
0x73528bfb: push eax
0x73528bfc: call 0x7351ff74
0x73528c01: mov eax, esi
0x73528c03: pop esi
0x73528c04: ret 8
0x73528c07: push 0xd
0x73528c09: call 0x73445359
0x73528c0e: mov ecx, dword ptr [esi + 8]
0x73528c11: mov edx, dword ptr [esp + 0xc]
0x73528c15: push 1
0x73528c17: push ecx
0x73528c18: push edx
0x73528c19: call 0x7351ff74
0x73528c1e: mov eax, esi
0x73528c20: pop esi
0x73528c21: ret 8
0x73528c24: push esi
0x73528c25: mov esi, dword ptr [esp + 8]
0x73528c29: cmp word ptr [esi], 0x400c
0x73528c2e: jne 0x73528c33
0x73528c30: mov esi, dword ptr [esi + 8]
0x73528c33: mov ax, word ptr [esi]
0x73528c36: cmp ax, 0x4009
0x73528c3a: je 0x73528c76
0x73528c3c: cmp ax, 0x400d
0x73528c40: je 0x73528c76
0x73528c42: test ah, 0x40
0x73528c45: jne 0x73528c6f
0x73528c47: mov ecx, esi
0x73528c49: call 0x7352009e
0x73528c4e: lea eax, [esi + 8]
0x73528c51: push 0
0x73528c53: push eax
0x73528c54: mov word ptr [esi], 9
0x73528c59: mov dword ptr [eax], 0
0x73528c5f: mov eax, dword ptr [esp + 0x14]
0x73528c63: push eax
0x73528c64: call 0x7351ff74
0x73528c69: mov eax, esi
0x73528c6b: pop esi
0x73528c6c: ret 8
0x73528c6f: push 0xd
0x73528c71: call 0x73445359
