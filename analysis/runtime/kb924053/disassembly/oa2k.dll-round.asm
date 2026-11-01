; oa2k.dll 2.40.4531.0 VarR8Round RVA0x81553 imageBase0x779b0000 linear-to-next-export 85 bytes
77a31553 55                             push ebp
77a31554 8bec                           mov ebp, esp
77a31556 8b4d10                         mov ecx, dword ptr [ebp + 0x10]
77a31559 85c9                           test ecx, ecx
77a3155b 7c42                           jl 0x77a3159f
77a3155d 83f916                         cmp ecx, 0x16
77a31560 7f3d                           jg 0x77a3159f
77a31562 dd4508                         fld qword ptr [ebp + 8]
77a31565 d9c0                           fld st(0)
77a31567 d9e1                           fabs 
77a31569 dc1da8129c77                   fcomp qword ptr [0x779c12a8]
77a3156f dfe0                           fnstsw ax
77a31571 9e                             sahf 
77a31572 731e                           jae 0x77a31592
77a31574 dc0ccd9006a477                 fmul qword ptr [ecx*8 + 0x77a40690]
77a3157b 8d04cd9006a477                 lea eax, [ecx*8 + 0x77a40690]
77a31582 dd5d08                         fstp qword ptr [ebp + 8]
77a31585 dd4508                         fld qword ptr [ebp + 8]
77a31588 d9fc                           frndint 
77a3158a dd5d08                         fstp qword ptr [ebp + 8]
77a3158d dd4508                         fld qword ptr [ebp + 8]
77a31590 dc30                           fdiv qword ptr [eax]
77a31592 8b4514                         mov eax, dword ptr [ebp + 0x14]
77a31595 d9c0                           fld st(0)
77a31597 dd18                           fstp qword ptr [eax]
77a31599 33c0                           xor eax, eax
77a3159b ddd8                           fstp st(0)
77a3159d eb05                           jmp 0x77a315a4
77a3159f b857000780                     mov eax, 0x80070057
77a315a4 5d                             pop ebp
77a315a5 c21000                         ret 0x10

; oa2k.dll 2.40.4531.0 VarRound RVA0x812f7 imageBase0x779b0000 linear-to-next-export 431 bytes
77a312f7 55                             push ebp
77a312f8 8bec                           mov ebp, esp
77a312fa 83ec18                         sub esp, 0x18
77a312fd 837d0c00                       cmp dword ptr [ebp + 0xc], 0
77a31301 53                             push ebx
77a31302 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
77a31305 56                             push esi
77a31306 57                             push edi
77a31307 7d0a                           jge 0x77a31313
77a31309 bf57000780                     mov edi, 0x80070057
77a3130e e93f010000                     jmp 0x77a31452
77a31313 8b7508                         mov esi, dword ptr [ebp + 8]
77a31316 0fb706                         movzx eax, word ptr [esi]
77a31319 83f811                         cmp eax, 0x11
77a3131c 894508                         mov dword ptr [ebp + 8], eax
77a3131f 0f8707010000                   ja 0x77a3142c
77a31325 ff24855e14a377                 jmp dword ptr [eax*4 + 0x77a3145e]
77a3132c 8d45e8                         lea eax, [ebp - 0x18]
77a3132f 50                             push eax
77a31330 6800040000                     push 0x400
77a31335 ff7608                         push dword ptr [esi + 8]
77a31338 e8a3c8faff                     call 0x779ddbe0
77a3133d 8bf8                           mov edi, eax
77a3133f 85ff                           test edi, edi
77a31341 0f8c0b010000                   jl 0x77a31452
77a31347 0fb745e8                       movzx eax, word ptr [ebp - 0x18]
77a3134b 8d75e8                         lea esi, [ebp - 0x18]
77a3134e ebc9                           jmp 0x77a31319
77a31350 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
77a31353 c7450802000000                 mov dword ptr [ebp + 8], 2
77a3135a 83630800                       and dword ptr [ebx + 8], 0
77a3135e e9b7000000                     jmp 0x77a3141a
77a31363 c7450802000000                 mov dword ptr [ebp + 8], 2
77a3136a 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
77a3136d 8b4608                         mov eax, dword ptr [esi + 8]
77a31370 894308                         mov dword ptr [ebx + 8], eax
77a31373 e9a2000000                     jmp 0x77a3141a
77a31378 8d45f8                         lea eax, [ebp - 8]
77a3137b d94608                         fld dword ptr [esi + 8]
77a3137e 50                             push eax
77a3137f ff750c                         push dword ptr [ebp + 0xc]
77a31382 51                             push ecx
77a31383 51                             push ecx
77a31384 dd1c24                         fstp qword ptr [esp]
77a31387 e8c7010000                     call 0x77a31553 ; VarR8Round
77a3138c 8bf8                           mov edi, eax
77a3138e 85ff                           test edi, edi
77a31390 0f8cbc000000                   jl 0x77a31452
77a31396 dd45f8                         fld qword ptr [ebp - 8]
77a31399 8b5d10                         mov ebx, dword ptr [ebp + 0x10]
77a3139c d95b08                         fstp dword ptr [ebx + 8]
77a3139f eb79                           jmp 0x77a3141a
77a313a1 8d45f8                         lea eax, [ebp - 8]
77a313a4 50                             push eax
77a313a5 6a00                           push 0
77a313a7 6800040000                     push 0x400
77a313ac ff7608                         push dword ptr [esi + 8]
77a313af e8bcd6faff                     call 0x779dea70
77a313b4 8bf8                           mov edi, eax
77a313b6 8d45e8                         lea eax, [ebp - 0x18]
77a313b9 3bf0                           cmp esi, eax
77a313bb 7508                           jne 0x77a313c5
77a313bd ff75f0                         push dword ptr [ebp - 0x10]
77a313c0 e85b80faff                     call 0x779d9420
77a313c5 85ff                           test edi, edi
77a313c7 0f8c85000000                   jl 0x77a31452
77a313cd dd45f8                         fld qword ptr [ebp - 8]
77a313d0 8d4308                         lea eax, [ebx + 8]
77a313d3 c7450805000000                 mov dword ptr [ebp + 8], 5
77a313da 50                             push eax
77a313db ff750c                         push dword ptr [ebp + 0xc]
77a313de eb0a                           jmp 0x77a313ea
77a313e0 dd4608                         fld qword ptr [esi + 8]
77a313e3 8d4308                         lea eax, [ebx + 8]
77a313e6 50                             push eax
77a313e7 ff750c                         push dword ptr [ebp + 0xc]
77a313ea 51                             push ecx
77a313eb 51                             push ecx
77a313ec dd1c24                         fstp qword ptr [esp]
77a313ef e85f010000                     call 0x77a31553 ; VarR8Round
77a313f4 eb1e                           jmp 0x77a31414
77a313f6 8d4308                         lea eax, [ebx + 8]
77a313f9 50                             push eax
77a313fa ff750c                         push dword ptr [ebp + 0xc]
77a313fd ff760c                         push dword ptr [esi + 0xc]
77a31400 ff7608                         push dword ptr [esi + 8]
77a31403 e89e000000                     call 0x77a314a6 ; VarCyRound
77a31408 eb0a                           jmp 0x77a31414
77a3140a 53                             push ebx
77a3140b ff750c                         push dword ptr [ebp + 0xc]
77a3140e 56                             push esi
77a3140f e83b470000                     call 0x77a35b4f ; VarDecRound
77a31414 8bf8                           mov edi, eax
77a31416 85ff                           test edi, edi
77a31418 7c38                           jl 0x77a31452
77a3141a 668b4508                       mov ax, word ptr [ebp + 8]
77a3141e 668903                         mov word ptr [ebx], ax
77a31421 33c0                           xor eax, eax
77a31423 eb32                           jmp 0x77a31457
77a31425 b805000280                     mov eax, 0x80020005
77a3142a eb2b                           jmp 0x77a31457
77a3142c f6450920                       test byte ptr [ebp + 9], 0x20
77a31430 750b                           jne 0x77a3143d
77a31432 837d0824                       cmp dword ptr [ebp + 8], 0x24
77a31436 bf08000280                     mov edi, 0x80020008
77a3143b 7505                           jne 0x77a31442
77a3143d bf05000280                     mov edi, 0x80020005
77a31442 8d45e8                         lea eax, [ebp - 0x18]
77a31445 3bf0                           cmp esi, eax
77a31447 7509                           jne 0x77a31452
77a31449 8d45e8                         lea eax, [ebp - 0x18]
77a3144c 50                             push eax
77a3144d e8aea3faff                     call 0x779db800
77a31452 832300                         and dword ptr [ebx], 0
77a31455 8bc7                           mov eax, edi
77a31457 5f                             pop edi
77a31458 5e                             pop esi
77a31459 5b                             pop ebx
77a3145a c9                             leave 
77a3145b c20c00                         ret 0xc
77a3145e 50                             push eax
77a3145f 13a3771a14a3                   adc esp, dword ptr [ebx - 0x5cebe589]
77a31465 776a                           ja 0x77a314d1
77a31467 13a3776a13a3                   adc esp, dword ptr [ebx - 0x5cec9589]
77a3146d 7778                           ja 0x77a314e7
77a3146f 13a377e013a3                   adc esp, dword ptr [ebx - 0x5cec1f89]
77a31475 77f6                           ja 0x77a3146d
77a31477 13a377e013a3                   adc esp, dword ptr [ebx - 0x5cec1f89]
77a3147d 77a1                           ja 0x77a31420
77a3147f 13a3772c13a3                   adc esp, dword ptr [ebx - 0x5cecd389]
77a31485 7725                           ja 0x77a314ac
77a31487 14a3                           adc al, 0xa3
77a31489 7763                           ja 0x77a314ee
77a3148b 13a3772c14a3                   adc esp, dword ptr [ebx - 0x5cebd389]
77a31491 7725                           ja 0x77a314b8
77a31493 14a3                           adc al, 0xa3
77a31495 770a                           ja 0x77a314a1
77a31497 14a3                           adc al, 0xa3
77a31499 772c                           ja 0x77a314c7
77a3149b 14a3                           adc al, 0xa3
77a3149d 772c                           ja 0x77a314cb
77a3149f 14a3                           adc al, 0xa3
77a314a1 776a                           ja 0x77a3150d

