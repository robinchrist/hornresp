
__vbaAryConstruct2 0x73501612
0x73501612: push ebp
0x73501613: mov ebp, esp
0x73501615: mov eax, dword ptr [ebp + 0xc]
0x73501618: test byte ptr [eax + 2], 0x20
0x7350161c: je 0x73501638
0x7350161e: mov ecx, dword ptr [ebp + 0x10]
0x73501621: push dword ptr [ecx]
0x73501623: push eax
0x73501624: push dword ptr [ebp + 8]
0x73501627: call 0x73501459
0x7350162c: push 0
0x7350162e: push eax
0x7350162f: call 0x7343d2d3
0x73501634: pop ebp
0x73501635: ret 0xc

__vbaAryDestruct 0x7350116f
0x7350116f: push esi
0x73501170: mov esi, dword ptr [esp + 0xc]
0x73501174: mov eax, dword ptr [esi]
0x73501176: test eax, eax
0x73501178: je 0x735011b7
0x7350117a: mov cx, word ptr [eax + 2]
0x7350117e: test cl, 5
0x73501181: jne 0x735011bb
0x73501183: push esi
0x73501184: push dword ptr [esp + 0xc]
0x73501188: call 0x7350106e
0x7350118d: mov eax, dword ptr [esi]
0x7350118f: test eax, eax
0x73501191: je 0x735011b7
0x73501193: cmp dword ptr [eax + 0xc], 0
0x73501197: je 0x735011b7
0x73501199: and word ptr [eax + 2], 0xffed
0x7350119f: push eax
0x735011a0: call dword ptr [0x73421a4c]
0x735011a6: mov esi, dword ptr [esi]
0x735011a8: test byte ptr [esi + 2], 0x20
0x735011ac: je 0x735011b7
0x735011ae: push 0
0x735011b0: push esi
0x735011b1: call dword ptr [0x7352fde0]
0x735011b7: pop esi
0x735011b8: ret 8

__vbaBoolVarNull 0x73520157
0x73520157: mov ecx, dword ptr [esp + 4]
0x7352015b: xor eax, eax
0x7352015d: mov ax, word ptr [ecx]
0x73520160: cmp eax, 0x11
0x73520163: ja 0x73520180
0x73520165: xor edx, edx
0x73520167: mov dl, byte ptr [eax + 0x735227a0]
0x7352016d: jmp dword ptr [edx*4 + 0x7352276c]
0x73520174: mov ax, word ptr [ecx + 8]
0x73520178: neg ax
0x7352017b: sbb eax, eax
0x7352017d: ret 4

__vbaVarAnd 0x73520136
0x73520136: push dword ptr [esp + 4]
0x7352013a: push dword ptr [esp + 0xc]
0x7352013e: push dword ptr [esp + 0x14]
0x73520142: call dword ptr [0x7352fe18]
0x73520148: test eax, eax
0x7352014a: jl 0x73527806
0x73520150: mov eax, dword ptr [esp + 4]
0x73520154: ret 0xc

__vbaVarCmpEq 0x7352acf9
0x7352acf9: push dword ptr [esp + 0xc]
0x7352acfd: push dword ptr [esp + 0xc]
0x7352ad01: push 0
0x7352ad03: call 0x73520017
0x7352ad08: mov ecx, eax
0x7352ad0a: mov eax, dword ptr [esp + 4]
0x7352ad0e: cmp ecx, 2
0x7352ad11: jne 0x7352ad1b
0x7352ad13: mov word ptr [eax], 1
0x7352ad18: ret 0xc

__vbaVarTstGe 0x7352abff
0x7352abff: push dword ptr [esp + 8]
0x7352ac03: push dword ptr [esp + 8]
0x7352ac07: push 0
0x7352ac09: call 0x73520017
0x7352ac0e: mov eax, dword ptr [eax*4 + 0x7344fc64]
0x7352ac15: ret 8

__vbaVarTstLe 0x7352ac31
0x7352ac31: push dword ptr [esp + 8]
0x7352ac35: push dword ptr [esp + 8]
0x7352ac39: push 0
0x7352ac3b: call 0x73520017
0x7352ac40: mov eax, dword ptr [eax*4 + 0x7344fc68]
0x7352ac47: ret 8
