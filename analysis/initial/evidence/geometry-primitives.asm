
0x10b0970
010b0970: 55                       push ebp
010b0971: 8bec                     mov ebp, esp
010b0973: 83e4f8                   and esp, 0xfffffff8
010b0976: 83ec20                   sub esp, 0x20
010b0979: 56                       push esi
010b097a: 57                       push edi
010b097b: b908000000               mov ecx, 8
010b0980: 33c0                     xor eax, eax
010b0982: 8d7c2408                 lea edi, [esp + 8]
010b0986: f3ab                     rep stosd dword ptr es:[edi], eax
010b0988: 8b4d10                   mov ecx, dword ptr [ebp + 0x10]
010b098b: 8b450c                   mov eax, dword ptr [ebp + 0xc]
010b098e: dd4108                   fld qword ptr [ecx + 8]
010b0991: dc4808                   fmul qword ptr [eax + 8]
010b0994: dd00                     fld qword ptr [eax]
010b0996: dc09                     fmul qword ptr [ecx]
010b0998: dec1                     faddp st(1)
010b099a: dd4110                   fld qword ptr [ecx + 0x10]
010b099d: dc4810                   fmul qword ptr [eax + 0x10]
010b09a0: dec1                     faddp st(1)
010b09a2: dd4118                   fld qword ptr [ecx + 0x18]
010b09a5: dc4818                   fmul qword ptr [eax + 0x18]
010b09a8: dec1                     faddp st(1)
010b09aa: dd5c2408                 fstp qword ptr [esp + 8]
010b09ae: dd4120                   fld qword ptr [ecx + 0x20]
010b09b1: dc08                     fmul qword ptr [eax]
010b09b3: dd4128                   fld qword ptr [ecx + 0x28]
010b09b6: dc4808                   fmul qword ptr [eax + 8]
010b09b9: dec1                     faddp st(1)
010b09bb: dd4130                   fld qword ptr [ecx + 0x30]
010b09be: dc4810                   fmul qword ptr [eax + 0x10]
010b09c1: dec1                     faddp st(1)
010b09c3: dd4138                   fld qword ptr [ecx + 0x38]
010b09c6: dc4818                   fmul qword ptr [eax + 0x18]
010b09c9: dec1                     faddp st(1)
010b09cb: dd5c2410                 fstp qword ptr [esp + 0x10]
010b09cf: dd4140                   fld qword ptr [ecx + 0x40]
010b09d2: dc08                     fmul qword ptr [eax]
010b09d4: dd4148                   fld qword ptr [ecx + 0x48]
010b09d7: dc4808                   fmul qword ptr [eax + 8]
010b09da: dec1                     faddp st(1)
010b09dc: dd4150                   fld qword ptr [ecx + 0x50]
010b09df: dc4810                   fmul qword ptr [eax + 0x10]
010b09e2: dec1                     faddp st(1)
010b09e4: dd4158                   fld qword ptr [ecx + 0x58]
010b09e7: dc4818                   fmul qword ptr [eax + 0x18]
010b09ea: dec1                     faddp st(1)
010b09ec: dd5c2418                 fstp qword ptr [esp + 0x18]
010b09f0: dd4160                   fld qword ptr [ecx + 0x60]
010b09f3: dc08                     fmul qword ptr [eax]
010b09f5: dd4168                   fld qword ptr [ecx + 0x68]
010b09f8: dc4808                   fmul qword ptr [eax + 8]
010b09fb: dec1                     faddp st(1)
010b09fd: dd4170                   fld qword ptr [ecx + 0x70]
010b0a00: dc4810                   fmul qword ptr [eax + 0x10]
010b0a03: dec1                     faddp st(1)
010b0a05: dd4178                   fld qword ptr [ecx + 0x78]
010b0a08: dc4818                   fmul qword ptr [eax + 0x18]
010b0a0b: 8b4508                   mov eax, dword ptr [ebp + 8]
010b0a0e: b908000000               mov ecx, 8
010b0a13: dec1                     faddp st(1)
010b0a15: 8d742408                 lea esi, [esp + 8]
010b0a19: 8bf8                     mov edi, eax
010b0a1b: dd5c2420                 fstp qword ptr [esp + 0x20]
010b0a1f: f3a5                     rep movsd dword ptr es:[edi], dword ptr [esi]
010b0a21: 5f                       pop edi
010b0a22: 5e                       pop esi
010b0a23: 8be5                     mov esp, ebp
010b0a25: 5d                       pop ebp
010b0a26: c20c00                   ret 0xc

0x10b0a30
010b0a30: 55                       push ebp
010b0a31: 8bec                     mov ebp, esp
010b0a33: 83e4f8                   and esp, 0xfffffff8
010b0a36: 81ec88000000             sub esp, 0x88
010b0a3c: 56                       push esi
010b0a3d: 8b7510                   mov esi, dword ptr [ebp + 0x10]
010b0a40: 57                       push edi
010b0a41: b920000000               mov ecx, 0x20
010b0a46: 33c0                     xor eax, eax
010b0a48: 8d7c2410                 lea edi, [esp + 0x10]
010b0a4c: f3ab                     rep stosd dword ptr es:[edi], eax
010b0a4e: 56                       push esi
010b0a4f: e85c010000               call 0x10b0bb0
010b0a54: d9ff                     fcos 
010b0a56: 56                       push esi
010b0a57: dd5c2414                 fstp qword ptr [esp + 0x14]
010b0a5b: e850010000               call 0x10b0bb0
010b0a60: d9fe                     fsin 
010b0a62: 8b7d0c                   mov edi, dword ptr [ebp + 0xc]
010b0a65: 57                       push edi
010b0a66: dd5c240c                 fstp qword ptr [esp + 0xc]
010b0a6a: e841010000               call 0x10b0bb0
010b0a6f: d9fe                     fsin 
010b0a71: 56                       push esi
010b0a72: dc4c240c                 fmul qword ptr [esp + 0xc]
010b0a76: dd5c241c                 fstp qword ptr [esp + 0x1c]
010b0a7a: e831010000               call 0x10b0bb0
010b0a7f: d9fe                     fsin 
010b0a81: 57                       push edi
010b0a82: dd5c240c                 fstp qword ptr [esp + 0xc]
010b0a86: e825010000               call 0x10b0bb0
010b0a8b: d9ff                     fcos 
010b0a8d: 57                       push edi
010b0a8e: c744242c00000000         mov dword ptr [esp + 0x2c], 0
010b0a96: c744243000000000         mov dword ptr [esp + 0x30], 0
010b0a9e: c744243400000000         mov dword ptr [esp + 0x34], 0
010b0aa6: c744243800000000         mov dword ptr [esp + 0x38], 0
010b0aae: dd44240c                 fld qword ptr [esp + 0xc]
010b0ab2: dc0d50574100             fmul qword ptr [0x415750]
010b0ab8: dec9                     fmulp st(1)
010b0aba: dd5c2424                 fstp qword ptr [esp + 0x24]
010b0abe: e8ed000000               call 0x10b0bb0
010b0ac3: d9ff                     fcos 
010b0ac5: 57                       push edi
010b0ac6: dd5c243c                 fstp qword ptr [esp + 0x3c]
010b0aca: e8e1000000               call 0x10b0bb0
010b0acf: d9fe                     fsin 
010b0ad1: 56                       push esi
010b0ad2: c744244c00000000         mov dword ptr [esp + 0x4c], 0
010b0ada: c744245000000000         mov dword ptr [esp + 0x50], 0
010b0ae2: dd5c2444                 fstp qword ptr [esp + 0x44]
010b0ae6: e8c5000000               call 0x10b0bb0
010b0aeb: d9fe                     fsin 
010b0aed: 57                       push edi
010b0aee: dd5c2454                 fstp qword ptr [esp + 0x54]
010b0af2: e8b9000000               call 0x10b0bb0
010b0af7: d9fe                     fsin 
010b0af9: 56                       push esi
010b0afa: dd5c240c                 fstp qword ptr [esp + 0xc]
010b0afe: e8ad000000               call 0x10b0bb0
010b0b03: d9ff                     fcos 
010b0b05: 57                       push edi
010b0b06: dd44240c                 fld qword ptr [esp + 0xc]
010b0b0a: dc0d50574100             fmul qword ptr [0x415750]
010b0b10: dec9                     fmulp st(1)
010b0b12: dd5c245c                 fstp qword ptr [esp + 0x5c]
010b0b16: e895000000               call 0x10b0bb0
010b0b1b: d9ff                     fcos 
010b0b1d: 56                       push esi
010b0b1e: dd5c240c                 fstp qword ptr [esp + 0xc]
010b0b22: e889000000               call 0x10b0bb0
010b0b27: d9ff                     fcos 
010b0b29: c744246800000000         mov dword ptr [esp + 0x68], 0
010b0b31: c744246c00000000         mov dword ptr [esp + 0x6c], 0
010b0b39: c744247000000000         mov dword ptr [esp + 0x70], 0
010b0b41: c744247400000000         mov dword ptr [esp + 0x74], 0
010b0b49: c744247800000000         mov dword ptr [esp + 0x78], 0
010b0b51: dc4c2408                 fmul qword ptr [esp + 8]
010b0b55: dd5c2460                 fstp qword ptr [esp + 0x60]
010b0b59: 8b4508                   mov eax, dword ptr [ebp + 8]
010b0b5c: b920000000               mov ecx, 0x20
010b0b61: 8d742410                 lea esi, [esp + 0x10]
010b0b65: 8bf8                     mov edi, eax
010b0b67: c744247c00000000         mov dword ptr [esp + 0x7c], 0
010b0b6f: c784248000000000000000   mov dword ptr [esp + 0x80], 0
010b0b7a: c784248400000000000000   mov dword ptr [esp + 0x84], 0
010b0b85: c784248800000000000000   mov dword ptr [esp + 0x88], 0
010b0b90: c784248c0000000000f03f   mov dword ptr [esp + 0x8c], 0x3ff00000
010b0b9b: f3a5                     rep movsd dword ptr es:[edi], dword ptr [esi]
010b0b9d: 5f                       pop edi
010b0b9e: 5e                       pop esi
010b0b9f: 8be5                     mov esp, ebp
010b0ba1: 5d                       pop ebp
010b0ba2: c20c00                   ret 0xc

0x10b0bb0
010b0bb0: dd05d0144000             fld qword ptr [0x4014d0]
010b0bb6: d9e8                     fld1 
010b0bb8: 8b442404                 mov eax, dword ptr [esp + 4]
010b0bbc: 833d0070180100           cmp dword ptr [0x1187000], 0
010b0bc3: 7504                     jne 0x10b0bc9
010b0bc5: d9f3                     fpatan 
010b0bc7: eb05                     jmp 0x10b0bce
010b0bc9: e8fa6536ff               call 0x4171c8
010b0bce: 833d0070180100           cmp dword ptr [0x1187000], 0
010b0bd5: 7508                     jne 0x10b0bdf
010b0bd7: dc35985d4000             fdiv qword ptr [0x405d98]
010b0bdd: eb11                     jmp 0x10b0bf0
010b0bdf: ff359c5d4000             push dword ptr [0x405d9c]
010b0be5: ff35985d4000             push dword ptr [0x405d98]
010b0beb: e8b46536ff               call 0x4171a4
010b0bf0: dc08                     fmul qword ptr [eax]
010b0bf2: c20400                   ret 4
