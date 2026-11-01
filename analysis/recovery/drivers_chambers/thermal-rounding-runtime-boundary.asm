; Supplied Msvbvm60.dll static evidence, not executed runtime rounding.
; GetModuleHandleA IAT=0x73421064; GetProcAddress IAT=0x734211e4.
; 0x7343a15c = oleaut32.dll; 0x73439e78 = VarRound.
; Both import names independently confirmed by objdump -x.

7342f8d1 56                       push esi
7342f8d2 57                       push edi
7342f8d3 685ca14373               push 0x7343a15c
7342f8d8 ff1564104273             call dword ptr [0x73421064]
7342f8de 8bf8                     mov edi, eax
7342f8e0 85ff                     test edi, edi
7342f8e2 0f847a040000             je 0x7342fd62
7342f8e8 8b35e4114273             mov esi, dword ptr [0x734211e4]

7342fcef 68789e4373               push 0x73439e78
7342fcf4 57                       push edi
7342fcf5 ffd6                     call esi
7342fcf7 85c0                     test eax, eax
7342fcf9 a35cfe5273               mov dword ptr [0x7352fe5c], eax
7342fcfe 7462                     je 0x7342fd62

73502ffd 55                       push ebp
73502ffe 8bec                     mov ebp, esp
73503000 83ec10                   sub esp, 0x10
73503003 8b450c                   mov eax, dword ptr [ebp + 0xc]
73503006 56                       push esi
73503007 57                       push edi
73503008 f6400140                 test byte ptr [eax + 1], 0x40
7350300c 740d                     je 0x7350301b
7350300e 50                       push eax
7350300f 8d45f0                   lea eax, [ebp - 0x10]
73503012 50                       push eax
73503013 e8c6d10100               call 0x735201de
73503018 8d45f0                   lea eax, [ebp - 0x10]
7350301b 8d4df0                   lea ecx, [ebp - 0x10]
7350301e 51                       push ecx
7350301f ff7510                   push dword ptr [ebp + 0x10]
73503022 50                       push eax
73503023 ff155cfe5273             call dword ptr [0x7352fe5c]
73503029 85c0                     test eax, eax
7350302b 7d08                     jge 0x73503035
7350302d 6a00                     push 0
7350302f 50                       push eax
73503030 e89ea2f3ff               call 0x7343d2d3
73503035 8b4508                   mov eax, dword ptr [ebp + 8]
73503038 8d75f0                   lea esi, [ebp - 0x10]
7350303b 8bf8                     mov edi, eax
7350303d a5                       movsd dword ptr es:[edi], dword ptr [esi]
7350303e a5                       movsd dword ptr es:[edi], dword ptr [esi]
7350303f a5                       movsd dword ptr es:[edi], dword ptr [esi]
73503040 a5                       movsd dword ptr es:[edi], dword ptr [esi]
73503041 5f                       pop edi
73503042 5e                       pop esi
73503043 c9                       leave 
73503044 c20c00                   ret 0xc
