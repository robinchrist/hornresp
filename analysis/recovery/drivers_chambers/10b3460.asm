010b3460 55                       push ebp
010b3461 8bec                     mov ebp, esp
010b3463 83ec08                   sub esp, 8
010b3466 6886714100               push 0x417186
010b346b 64a100000000             mov eax, dword ptr fs:[0]
010b3471 50                       push eax
010b3472 64892500000000           mov dword ptr fs:[0], esp
010b3479 81ec1c020000             sub esp, 0x21c
010b347f 53                       push ebx
010b3480 56                       push esi
010b3481 57                       push edi
010b3482 8965f8                   mov dword ptr [ebp - 8], esp
010b3485 c745fcb05b4100           mov dword ptr [ebp - 4], 0x415bb0
010b348c 8b5d08                   mov ebx, dword ptr [ebp + 8]
010b348f 8b3520104000             mov esi, dword ptr [0x401020]
010b3495 33c0                     xor eax, eax
010b3497 8bd3                     mov edx, ebx
010b3499 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b349f 8945e0                   mov dword ptr [ebp - 0x20], eax
010b34a2 8945c8                   mov dword ptr [ebp - 0x38], eax
010b34a5 8945ac                   mov dword ptr [ebp - 0x54], eax
010b34a8 89459c                   mov dword ptr [ebp - 0x64], eax
010b34ab 89458c                   mov dword ptr [ebp - 0x74], eax
010b34ae 89857cffffff             mov dword ptr [ebp - 0x84], eax
010b34b4 89856cffffff             mov dword ptr [ebp - 0x94], eax
010b34ba 898568ffffff             mov dword ptr [ebp - 0x98], eax
010b34c0 898558ffffff             mov dword ptr [ebp - 0xa8], eax
010b34c6 898548ffffff             mov dword ptr [ebp - 0xb8], eax
010b34cc 898538ffffff             mov dword ptr [ebp - 0xc8], eax
010b34d2 898528ffffff             mov dword ptr [ebp - 0xd8], eax
010b34d8 898524ffffff             mov dword ptr [ebp - 0xdc], eax
010b34de 898520ffffff             mov dword ptr [ebp - 0xe0], eax
010b34e4 89851cffffff             mov dword ptr [ebp - 0xe4], eax
010b34ea 89850cffffff             mov dword ptr [ebp - 0xf4], eax
010b34f0 8985fcfeffff             mov dword ptr [ebp - 0x104], eax
010b34f6 8985ecfeffff             mov dword ptr [ebp - 0x114], eax
010b34fc 8985dcfeffff             mov dword ptr [ebp - 0x124], eax
010b3502 8985ccfeffff             mov dword ptr [ebp - 0x134], eax
010b3508 8985bcfeffff             mov dword ptr [ebp - 0x144], eax
010b350e 8985acfeffff             mov dword ptr [ebp - 0x154], eax
010b3514 89859cfeffff             mov dword ptr [ebp - 0x164], eax
010b351a 89858cfeffff             mov dword ptr [ebp - 0x174], eax
010b3520 89857cfeffff             mov dword ptr [ebp - 0x184], eax
010b3526 89856cfeffff             mov dword ptr [ebp - 0x194], eax
010b352c 89855cfeffff             mov dword ptr [ebp - 0x1a4], eax
010b3532 89854cfeffff             mov dword ptr [ebp - 0x1b4], eax
010b3538 89853cfeffff             mov dword ptr [ebp - 0x1c4], eax
010b353e 89852cfeffff             mov dword ptr [ebp - 0x1d4], eax
010b3544 89850cfeffff             mov dword ptr [ebp - 0x1f4], eax
010b354a 898508feffff             mov dword ptr [ebp - 0x1f8], eax
010b3550 8945bc                   mov dword ptr [ebp - 0x44], eax
010b3553 ffd6                     call esi
010b3555 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010b3558 8b3da8104000             mov edi, dword ptr [0x4010a8]
010b355e 8bd0                     mov edx, eax
010b3560 ffd7                     call edi
010b3562 8b550c                   mov edx, dword ptr [ebp + 0xc]
010b3565 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b356b ffd6                     call esi
010b356d 8b4d24                   mov ecx, dword ptr [ebp + 0x24]
010b3570 8bd0                     mov edx, eax
010b3572 ffd7                     call edi
010b3574 8bd3                     mov edx, ebx
010b3576 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b357c ffd6                     call esi
010b357e 8b4d30                   mov ecx, dword ptr [ebp + 0x30]
010b3581 8bd0                     mov edx, eax
010b3583 ffd7                     call edi
010b3585 8b550c                   mov edx, dword ptr [ebp + 0xc]
010b3588 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b358e ffd6                     call esi
010b3590 8b4d34                   mov ecx, dword ptr [ebp + 0x34]
010b3593 8bd0                     mov edx, eax
010b3595 ffd7                     call edi
010b3597 8b5520                   mov edx, dword ptr [ebp + 0x20]
010b359a 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b35a0 ffd6                     call esi
010b35a2 8b5510                   mov edx, dword ptr [ebp + 0x10]
010b35a5 50                       push eax
010b35a6 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b35ac ffd6                     call esi
010b35ae 8b3da0114000             mov edi, dword ptr [0x4011a0]
010b35b4 50                       push eax
010b35b5 8d850cffffff             lea eax, [ebp - 0xf4]
010b35bb 50                       push eax
010b35bc ffd7                     call edi
010b35be 8b5524                   mov edx, dword ptr [ebp + 0x24]
010b35c1 50                       push eax
010b35c2 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b35c8 ffd6                     call esi
010b35ca 8b5514                   mov edx, dword ptr [ebp + 0x14]
010b35cd 50                       push eax
010b35ce 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b35d4 ffd6                     call esi
010b35d6 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b35dc 50                       push eax
010b35dd 51                       push ecx
010b35de ffd7                     call edi
010b35e0 8d95ecfeffff             lea edx, [ebp - 0x114]
010b35e6 50                       push eax
010b35e7 52                       push edx
010b35e8 ff1504104000             call dword ptr [0x401004]
010b35ee 8b4d28                   mov ecx, dword ptr [ebp + 0x28]
010b35f1 8b1d20114000             mov ebx, dword ptr [0x401120]
010b35f7 8bd0                     mov edx, eax
010b35f9 ffd3                     call ebx
010b35fb 8b5524                   mov edx, dword ptr [ebp + 0x24]
010b35fe 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b3604 ffd6                     call esi
010b3606 8b5510                   mov edx, dword ptr [ebp + 0x10]
010b3609 50                       push eax
010b360a 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b3610 ffd6                     call esi
010b3612 50                       push eax
010b3613 8d850cffffff             lea eax, [ebp - 0xf4]
010b3619 50                       push eax
010b361a ffd7                     call edi
010b361c 8b5520                   mov edx, dword ptr [ebp + 0x20]
010b361f 50                       push eax
010b3620 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b3626 ffd6                     call esi
010b3628 8b5514                   mov edx, dword ptr [ebp + 0x14]
010b362b 50                       push eax
010b362c 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b3632 ffd6                     call esi
010b3634 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b363a 50                       push eax
010b363b 51                       push ecx
010b363c ffd7                     call edi
010b363e 8d95ecfeffff             lea edx, [ebp - 0x114]
010b3644 50                       push eax
010b3645 52                       push edx
010b3646 ff1570124000             call dword ptr [0x401270]
010b364c 8b4d2c                   mov ecx, dword ptr [ebp + 0x2c]
010b364f 8bd0                     mov edx, eax
010b3651 ffd3                     call ebx
010b3653 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b3656 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b365c ffd6                     call esi
010b365e 8b5518                   mov edx, dword ptr [ebp + 0x18]
010b3661 50                       push eax
010b3662 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b3668 ffd6                     call esi
010b366a 50                       push eax
010b366b 8d850cffffff             lea eax, [ebp - 0xf4]
010b3671 50                       push eax
010b3672 ffd7                     call edi
010b3674 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b3677 50                       push eax
010b3678 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b367e ffd6                     call esi
010b3680 8b551c                   mov edx, dword ptr [ebp + 0x1c]
010b3683 50                       push eax
010b3684 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b368a ffd6                     call esi
010b368c 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b3692 50                       push eax
010b3693 51                       push ecx
010b3694 ffd7                     call edi
010b3696 8d95ecfeffff             lea edx, [ebp - 0x114]
010b369c 50                       push eax
010b369d 52                       push edx
010b369e ff1504104000             call dword ptr [0x401004]
010b36a4 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b36a7 8bd0                     mov edx, eax
010b36a9 ffd3                     call ebx
010b36ab 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b36ae 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b36b4 ffd6                     call esi
010b36b6 50                       push eax
010b36b7 8b5518                   mov edx, dword ptr [ebp + 0x18]
010b36ba 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b36c0 ffd6                     call esi
010b36c2 50                       push eax
010b36c3 8d850cffffff             lea eax, [ebp - 0xf4]
010b36c9 50                       push eax
010b36ca ffd7                     call edi
010b36cc 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b36cf 50                       push eax
010b36d0 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b36d6 ffd6                     call esi
010b36d8 8b551c                   mov edx, dword ptr [ebp + 0x1c]
010b36db 50                       push eax
010b36dc 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b36e2 ffd6                     call esi
010b36e4 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b36ea 50                       push eax
010b36eb 51                       push ecx
010b36ec ffd7                     call edi
010b36ee 8d95ecfeffff             lea edx, [ebp - 0x114]
010b36f4 50                       push eax
010b36f5 52                       push edx
010b36f6 ff1570124000             call dword ptr [0x401270]
010b36fc 8b4d3c                   mov ecx, dword ptr [ebp + 0x3c]
010b36ff 8bd0                     mov edx, eax
010b3701 ffd3                     call ebx
010b3703 8b5528                   mov edx, dword ptr [ebp + 0x28]
010b3706 bf02000000               mov edi, 2
010b370b 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b3711 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b3717 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b371d 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b3723 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b3729 ffd6                     call esi
010b372b 8b1dd0104000             mov ebx, dword ptr [0x4010d0]
010b3731 50                       push eax
010b3732 8d858cfeffff             lea eax, [ebp - 0x174]
010b3738 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010b373e 50                       push eax
010b373f 51                       push ecx
010b3740 ffd3                     call ebx
010b3742 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010b3745 50                       push eax
010b3746 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b374c ffd6                     call esi
010b374e 50                       push eax
010b374f 8d956cfeffff             lea edx, [ebp - 0x194]
010b3755 8d85fcfeffff             lea eax, [ebp - 0x104]
010b375b 52                       push edx
010b375c 50                       push eax
010b375d ffd3                     call ebx
010b375f 8d8decfeffff             lea ecx, [ebp - 0x114]
010b3765 50                       push eax
010b3766 51                       push ecx
010b3767 ff1570124000             call dword ptr [0x401270]
010b376d 50                       push eax
010b376e ff154c124000             call dword ptr [0x40124c]
010b3774 d9fa                     fsqrt 
010b3776 8b0d84871801             mov ecx, dword ptr [0x1188784]
010b377c 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b3782 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b378c dd0550144000             fld qword ptr [0x401450]
010b3792 d9fa                     fsqrt 
010b3794 d8c9                     fmul st(1)
010b3796 833d0070180100           cmp dword ptr [0x1187000], 0
010b379d 7508                     jne 0x10b37a7
010b379f dc35b0134000             fdiv qword ptr [0x4013b0]
010b37a5 eb11                     jmp 0x10b37b8
010b37a7 ff35b4134000             push dword ptr [0x4013b4]
010b37ad ff35b0134000             push dword ptr [0x4013b0]
010b37b3 e8ec3936ff               call 0x4171a4
010b37b8 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b37be ddd8                     fstp st(0)
010b37c0 ff1518104000             call dword ptr [0x401018]
010b37c6 8d8decfeffff             lea ecx, [ebp - 0x114]
010b37cc ff1524104000             call dword ptr [0x401024]
010b37d2 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b37d5 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b37db 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b37e1 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b37e7 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b37ed 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b37f3 ffd6                     call esi
010b37f5 50                       push eax
010b37f6 8d958cfeffff             lea edx, [ebp - 0x174]
010b37fc 8d850cffffff             lea eax, [ebp - 0xf4]
010b3802 52                       push edx
010b3803 50                       push eax
010b3804 ffd3                     call ebx
010b3806 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b3809 50                       push eax
010b380a 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b3810 ffd6                     call esi
010b3812 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b3818 50                       push eax
010b3819 8d95fcfeffff             lea edx, [ebp - 0x104]
010b381f 51                       push ecx
010b3820 52                       push edx
010b3821 ffd3                     call ebx
010b3823 50                       push eax
010b3824 8d85ecfeffff             lea eax, [ebp - 0x114]
010b382a 50                       push eax
010b382b ff1570124000             call dword ptr [0x401270]
010b3831 50                       push eax
010b3832 ff154c124000             call dword ptr [0x40124c]
010b3838 d9fa                     fsqrt 
010b383a 8b0d84871801             mov ecx, dword ptr [0x1188784]
010b3840 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b3846 83c110                   add ecx, 0x10
010b3849 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b3853 dd0550144000             fld qword ptr [0x401450]
010b3859 d9fa                     fsqrt 
010b385b d8c9                     fmul st(1)
010b385d 833d0070180100           cmp dword ptr [0x1187000], 0
010b3864 7508                     jne 0x10b386e
010b3866 dc35b0134000             fdiv qword ptr [0x4013b0]
010b386c eb11                     jmp 0x10b387f
010b386e ff35b4134000             push dword ptr [0x4013b4]
010b3874 ff35b0134000             push dword ptr [0x4013b0]
010b387a e8253936ff               call 0x4171a4
010b387f dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b3885 ddd8                     fstp st(0)
010b3887 ff1518104000             call dword ptr [0x401018]
010b388d 8d8decfeffff             lea ecx, [ebp - 0x114]
010b3893 ff1524104000             call dword ptr [0x401024]
010b3899 8b5528                   mov edx, dword ptr [ebp + 0x28]
010b389c 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b38a2 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b38a8 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b38ae 89bd44feffff             mov dword ptr [ebp - 0x1bc], edi
010b38b4 89bd3cfeffff             mov dword ptr [ebp - 0x1c4], edi
010b38ba ffd6                     call esi
010b38bc 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b38bf 50                       push eax
010b38c0 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b38c6 ffd6                     call esi
010b38c8 8d950cffffff             lea edx, [ebp - 0xf4]
010b38ce 50                       push eax
010b38cf 52                       push edx
010b38d0 ff1570124000             call dword ptr [0x401270]
010b38d6 50                       push eax
010b38d7 8d856cfeffff             lea eax, [ebp - 0x194]
010b38dd 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b38e3 50                       push eax
010b38e4 51                       push ecx
010b38e5 ffd3                     call ebx
010b38e7 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010b38ea 50                       push eax
010b38eb 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b38f1 ffd6                     call esi
010b38f3 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b38f6 50                       push eax
010b38f7 8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010b38fd ffd6                     call esi
010b38ff 8d95ecfeffff             lea edx, [ebp - 0x114]
010b3905 50                       push eax
010b3906 52                       push edx
010b3907 ff1570124000             call dword ptr [0x401270]
010b390d 50                       push eax
010b390e 8d853cfeffff             lea eax, [ebp - 0x1c4]
010b3914 8d8ddcfeffff             lea ecx, [ebp - 0x124]
010b391a 50                       push eax
010b391b 51                       push ecx
010b391c ffd3                     call ebx
010b391e 8d95ccfeffff             lea edx, [ebp - 0x134]
010b3924 50                       push eax
010b3925 52                       push edx
010b3926 ff1570124000             call dword ptr [0x401270]
010b392c 50                       push eax
010b392d ff154c124000             call dword ptr [0x40124c]
010b3933 d9fa                     fsqrt 
010b3935 a184871801               mov eax, dword ptr [0x1188784]
010b393a 8d952cfeffff             lea edx, [ebp - 0x1d4]
010b3940 c7852cfeffff05000000     mov dword ptr [ebp - 0x1d4], 5
010b394a 8d4820                   lea ecx, [eax + 0x20]
010b394d dd0550144000             fld qword ptr [0x401450]
010b3953 d9fa                     fsqrt 
010b3955 d8c9                     fmul st(1)
010b3957 833d0070180100           cmp dword ptr [0x1187000], 0
010b395e 7508                     jne 0x10b3968
010b3960 dc35b0134000             fdiv qword ptr [0x4013b0]
010b3966 eb11                     jmp 0x10b3979
010b3968 ff35b4134000             push dword ptr [0x4013b4]
010b396e ff35b0134000             push dword ptr [0x4013b0]
010b3974 e82b3836ff               call 0x4171a4
010b3979 dd9d34feffff             fstp qword ptr [ebp - 0x1cc]
010b397f ddd8                     fstp st(0)
010b3981 ff1518104000             call dword ptr [0x401018]
010b3987 8d8dccfeffff             lea ecx, [ebp - 0x134]
010b398d 8d95ecfeffff             lea edx, [ebp - 0x114]
010b3993 51                       push ecx
010b3994 8d850cffffff             lea eax, [ebp - 0xf4]
010b399a 52                       push edx
010b399b 50                       push eax
010b399c 6a03                     push 3
010b399e ff1548104000             call dword ptr [0x401048]
010b39a4 dd0550144000             fld qword ptr [0x401450]
010b39aa d9fa                     fsqrt 
010b39ac 8b5520                   mov edx, dword ptr [ebp + 0x20]
010b39af 83c410                   add esp, 0x10
010b39b2 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b39b8 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b39c2 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b39c8 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b39ce 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b39d4 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b39da dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b39e0 ffd6                     call esi
010b39e2 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b39e8 50                       push eax
010b39e9 8d950cffffff             lea edx, [ebp - 0xf4]
010b39ef 51                       push ecx
010b39f0 52                       push edx
010b39f1 ffd3                     call ebx
010b39f3 8b5524                   mov edx, dword ptr [ebp + 0x24]
010b39f6 50                       push eax
010b39f7 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b39fd ffd6                     call esi
010b39ff 50                       push eax
010b3a00 8d856cfeffff             lea eax, [ebp - 0x194]
010b3a06 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b3a0c 50                       push eax
010b3a0d 51                       push ecx
010b3a0e ffd3                     call ebx
010b3a10 8d95ecfeffff             lea edx, [ebp - 0x114]
010b3a16 50                       push eax
010b3a17 52                       push edx
010b3a18 ff1570124000             call dword ptr [0x401270]
010b3a1e 50                       push eax
010b3a1f ff154c124000             call dword ptr [0x40124c]
010b3a25 d9fa                     fsqrt 
010b3a27 8d853cfeffff             lea eax, [ebp - 0x1c4]
010b3a2d 8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010b3a33 50                       push eax
010b3a34 51                       push ecx
010b3a35 8d95dcfeffff             lea edx, [ebp - 0x124]
010b3a3b 6850791801               push 0x1187950
010b3a40 52                       push edx
010b3a41 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b3a4b c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b3a55 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b3a5b dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b3a61 ff15c0114000             call dword ptr [0x4011c0]
010b3a67 50                       push eax
010b3a68 8d85ccfeffff             lea eax, [ebp - 0x134]
010b3a6e 50                       push eax
010b3a6f ff15a0114000             call dword ptr [0x4011a0]
010b3a75 8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010b3a7b 50                       push eax
010b3a7c 8d95bcfeffff             lea edx, [ebp - 0x144]
010b3a82 51                       push ecx
010b3a83 52                       push edx
010b3a84 ff15c0114000             call dword ptr [0x4011c0]
010b3a8a 8bd0                     mov edx, eax
010b3a8c b990871801               mov ecx, 0x1188790
010b3a91 ff1518104000             call dword ptr [0x401018]
010b3a97 8d8decfeffff             lea ecx, [ebp - 0x114]
010b3a9d ff1524104000             call dword ptr [0x401024]
010b3aa3 68dc7a1801               push 0x1187adc
010b3aa8 8d850cffffff             lea eax, [ebp - 0xf4]
010b3aae 6890871801               push 0x1188790
010b3ab3 50                       push eax
010b3ab4 ff15a0114000             call dword ptr [0x4011a0]
010b3aba 8bd0                     mov edx, eax
010b3abc b964871801               mov ecx, 0x1188764
010b3ac1 ff1518104000             call dword ptr [0x401018]
010b3ac7 8b0ddc781801             mov ecx, dword ptr [0x11878dc]
010b3acd 51                       push ecx
010b3ace 68fc7e4500               push 0x457efc
010b3ad3 ff1544114000             call dword ptr [0x401144]
010b3ad9 85c0                     test eax, eax
010b3adb 0f856c280000             jne 0x10b634d
010b3ae1 66390510841801           cmp word ptr [0x1188410], ax
010b3ae8 750d                     jne 0x10b3af7
010b3aea 66390512841801           cmp word ptr [0x1188412], ax
010b3af1 0f84af070000             je 0x10b42a6
010b3af7 66833de473180100         cmp word ptr [0x11873e4], 0
010b3aff 0f85a1070000             jne 0x10b42a6
010b3b05 a1b4901801               mov eax, dword ptr [0x11890b4]
010b3b0a 85c0                     test eax, eax
010b3b0c 7515                     jne 0x10b3b23
010b3b0e 68b4901801               push 0x11890b4
010b3b13 687c044300               push 0x43047c
010b3b18 ff1518124000             call dword ptr [0x401218]
010b3b1e a1b4901801               mov eax, dword ptr [0x11890b4]
010b3b23 8b10                     mov edx, dword ptr [eax]
010b3b25 50                       push eax
010b3b26 ff9234030000             call dword ptr [edx + 0x334]
010b3b2c 50                       push eax
010b3b2d 8d8520ffffff             lea eax, [ebp - 0xe0]
010b3b33 50                       push eax
010b3b34 ff15e4104000             call dword ptr [0x4010e4]
010b3b3a 8b08                     mov ecx, dword ptr [eax]
010b3b3c 8d951cffffff             lea edx, [ebp - 0xe4]
010b3b42 52                       push edx
010b3b43 6a10                     push 0x10
010b3b45 50                       push eax
010b3b46 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b3b4c ff5140                   call dword ptr [ecx + 0x40]
010b3b4f 85c0                     test eax, eax
010b3b51 dbe2                     fnclex 
010b3b53 7d15                     jge 0x10b3b6a
010b3b55 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b3b5b 6a40                     push 0x40
010b3b5d 6868214500               push 0x452168
010b3b62 51                       push ecx
010b3b63 50                       push eax
010b3b64 ff15a0104000             call dword ptr [0x4010a0]
010b3b6a 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b3b70 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b3b76 51                       push ecx
010b3b77 50                       push eax
010b3b78 8b10                     mov edx, dword ptr [eax]
010b3b7a 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b3b80 ff92a0000000             call dword ptr [edx + 0xa0]
010b3b86 85c0                     test eax, eax
010b3b88 dbe2                     fnclex 
010b3b8a 7d18                     jge 0x10b3ba4
010b3b8c 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b3b92 68a0000000               push 0xa0
010b3b97 68dc324500               push 0x4532dc
010b3b9c 52                       push edx
010b3b9d 50                       push eax
010b3b9e ff15a0104000             call dword ptr [0x4010a0]
010b3ba4 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b3baa 50                       push eax
010b3bab ff1514124000             call dword ptr [0x401214]
010b3bb1 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b3bb7 8d958cfeffff             lea edx, [ebp - 0x174]
010b3bbd 8d4d9c                   lea ecx, [ebp - 0x64]
010b3bc0 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b3bca ff1518104000             call dword ptr [0x401018]
010b3bd0 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b3bd6 ff15ec124000             call dword ptr [0x4012ec]
010b3bdc 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b3be2 8d9520ffffff             lea edx, [ebp - 0xe0]
010b3be8 51                       push ecx
010b3be9 52                       push edx
010b3bea 57                       push edi
010b3beb ff1560104000             call dword ptr [0x401060]
010b3bf1 a1b4901801               mov eax, dword ptr [0x11890b4]
010b3bf6 83c40c                   add esp, 0xc
010b3bf9 85c0                     test eax, eax
010b3bfb 7515                     jne 0x10b3c12
010b3bfd 68b4901801               push 0x11890b4
010b3c02 687c044300               push 0x43047c
010b3c07 ff1518124000             call dword ptr [0x401218]
010b3c0d a1b4901801               mov eax, dword ptr [0x11890b4]
010b3c12 8b08                     mov ecx, dword ptr [eax]
010b3c14 50                       push eax
010b3c15 ff9134030000             call dword ptr [ecx + 0x334]
010b3c1b 8d9520ffffff             lea edx, [ebp - 0xe0]
010b3c21 50                       push eax
010b3c22 52                       push edx
010b3c23 ff15e4104000             call dword ptr [0x4010e4]
010b3c29 8b08                     mov ecx, dword ptr [eax]
010b3c2b 8d951cffffff             lea edx, [ebp - 0xe4]
010b3c31 52                       push edx
010b3c32 6a11                     push 0x11
010b3c34 50                       push eax
010b3c35 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b3c3b ff5140                   call dword ptr [ecx + 0x40]
010b3c3e 85c0                     test eax, eax
010b3c40 dbe2                     fnclex 
010b3c42 7d15                     jge 0x10b3c59
010b3c44 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b3c4a 6a40                     push 0x40
010b3c4c 6868214500               push 0x452168
010b3c51 51                       push ecx
010b3c52 50                       push eax
010b3c53 ff15a0104000             call dword ptr [0x4010a0]
010b3c59 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b3c5f 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b3c65 51                       push ecx
010b3c66 50                       push eax
010b3c67 8b10                     mov edx, dword ptr [eax]
010b3c69 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b3c6f ff92a0000000             call dword ptr [edx + 0xa0]
010b3c75 85c0                     test eax, eax
010b3c77 dbe2                     fnclex 
010b3c79 7d18                     jge 0x10b3c93
010b3c7b 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b3c81 68a0000000               push 0xa0
010b3c86 68dc324500               push 0x4532dc
010b3c8b 52                       push edx
010b3c8c 50                       push eax
010b3c8d ff15a0104000             call dword ptr [0x4010a0]
010b3c93 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b3c99 50                       push eax
010b3c9a ff1514124000             call dword ptr [0x401214]
010b3ca0 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b3ca6 8d958cfeffff             lea edx, [ebp - 0x174]
010b3cac 8d8d7cffffff             lea ecx, [ebp - 0x84]
010b3cb2 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b3cbc ff1518104000             call dword ptr [0x401018]
010b3cc2 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b3cc8 ff15ec124000             call dword ptr [0x4012ec]
010b3cce 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b3cd4 8d9520ffffff             lea edx, [ebp - 0xe0]
010b3cda 51                       push ecx
010b3cdb 52                       push edx
010b3cdc 57                       push edi
010b3cdd ff1560104000             call dword ptr [0x401060]
010b3ce3 a1b4901801               mov eax, dword ptr [0x11890b4]
010b3ce8 83c40c                   add esp, 0xc
010b3ceb 85c0                     test eax, eax
010b3ced 7515                     jne 0x10b3d04
010b3cef 68b4901801               push 0x11890b4
010b3cf4 687c044300               push 0x43047c
010b3cf9 ff1518124000             call dword ptr [0x401218]
010b3cff a1b4901801               mov eax, dword ptr [0x11890b4]
010b3d04 8b08                     mov ecx, dword ptr [eax]
010b3d06 50                       push eax
010b3d07 ff9134030000             call dword ptr [ecx + 0x334]
010b3d0d 8d9520ffffff             lea edx, [ebp - 0xe0]
010b3d13 50                       push eax
010b3d14 52                       push edx
010b3d15 ff15e4104000             call dword ptr [0x4010e4]
010b3d1b 8b08                     mov ecx, dword ptr [eax]
010b3d1d 8d951cffffff             lea edx, [ebp - 0xe4]
010b3d23 52                       push edx
010b3d24 6a12                     push 0x12
010b3d26 50                       push eax
010b3d27 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b3d2d ff5140                   call dword ptr [ecx + 0x40]
010b3d30 85c0                     test eax, eax
010b3d32 dbe2                     fnclex 
010b3d34 7d15                     jge 0x10b3d4b
010b3d36 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b3d3c 6a40                     push 0x40
010b3d3e 6868214500               push 0x452168
010b3d43 51                       push ecx
010b3d44 50                       push eax
010b3d45 ff15a0104000             call dword ptr [0x4010a0]
010b3d4b 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b3d51 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b3d57 51                       push ecx
010b3d58 50                       push eax
010b3d59 8b10                     mov edx, dword ptr [eax]
010b3d5b 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b3d61 ff92a0000000             call dword ptr [edx + 0xa0]
010b3d67 85c0                     test eax, eax
010b3d69 dbe2                     fnclex 
010b3d6b 7d18                     jge 0x10b3d85
010b3d6d 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b3d73 68a0000000               push 0xa0
010b3d78 68dc324500               push 0x4532dc
010b3d7d 52                       push edx
010b3d7e 50                       push eax
010b3d7f ff15a0104000             call dword ptr [0x4010a0]
010b3d85 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b3d8b 50                       push eax
010b3d8c ff1514124000             call dword ptr [0x401214]
010b3d92 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b3d98 8d958cfeffff             lea edx, [ebp - 0x174]
010b3d9e 8d4de0                   lea ecx, [ebp - 0x20]
010b3da1 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b3dab ff1518104000             call dword ptr [0x401018]
010b3db1 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b3db7 ff15ec124000             call dword ptr [0x4012ec]
010b3dbd 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b3dc3 8d9520ffffff             lea edx, [ebp - 0xe0]
010b3dc9 51                       push ecx
010b3dca 52                       push edx
010b3dcb 57                       push edi
010b3dcc ff1560104000             call dword ptr [0x401060]
010b3dd2 dd0550144000             fld qword ptr [0x401450]
010b3dd8 d9fa                     fsqrt 
010b3dda 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b3ddd 83c40c                   add esp, 0xc
010b3de0 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b3de6 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b3df0 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b3df6 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b3dfc 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b3e02 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b3e08 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b3e0e ffd6                     call esi
010b3e10 50                       push eax
010b3e11 8d858cfeffff             lea eax, [ebp - 0x174]
010b3e17 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010b3e1d 50                       push eax
010b3e1e 51                       push ecx
010b3e1f ffd3                     call ebx
010b3e21 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b3e24 50                       push eax
010b3e25 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b3e2b ffd6                     call esi
010b3e2d 50                       push eax
010b3e2e 8d956cfeffff             lea edx, [ebp - 0x194]
010b3e34 8d85fcfeffff             lea eax, [ebp - 0x104]
010b3e3a 52                       push edx
010b3e3b 50                       push eax
010b3e3c ffd3                     call ebx
010b3e3e 8d8decfeffff             lea ecx, [ebp - 0x114]
010b3e44 50                       push eax
010b3e45 51                       push ecx
010b3e46 ff1570124000             call dword ptr [0x401270]
010b3e4c 50                       push eax
010b3e4d ff154c124000             call dword ptr [0x40124c]
010b3e53 d9fa                     fsqrt 
010b3e55 8d953cfeffff             lea edx, [ebp - 0x1c4]
010b3e5b 8d854cfeffff             lea eax, [ebp - 0x1b4]
010b3e61 52                       push edx
010b3e62 8d4d9c                   lea ecx, [ebp - 0x64]
010b3e65 50                       push eax
010b3e66 8d95dcfeffff             lea edx, [ebp - 0x124]
010b3e6c 51                       push ecx
010b3e6d 52                       push edx
010b3e6e c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b3e78 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b3e82 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b3e88 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b3e8e ff15c0114000             call dword ptr [0x4011c0]
010b3e94 50                       push eax
010b3e95 8d85ccfeffff             lea eax, [ebp - 0x134]
010b3e9b 50                       push eax
010b3e9c ff15a0114000             call dword ptr [0x4011a0]
010b3ea2 8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010b3ea8 50                       push eax
010b3ea9 8d95bcfeffff             lea edx, [ebp - 0x144]
010b3eaf 51                       push ecx
010b3eb0 52                       push edx
010b3eb1 ff15c0114000             call dword ptr [0x4011c0]
010b3eb7 8bd0                     mov edx, eax
010b3eb9 a13c871801               mov eax, dword ptr [0x118873c]
010b3ebe 8d4830                   lea ecx, [eax + 0x30]
010b3ec1 ff1518104000             call dword ptr [0x401018]
010b3ec7 8d8decfeffff             lea ecx, [ebp - 0x114]
010b3ecd ff1524104000             call dword ptr [0x401024]
010b3ed3 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b3ed9 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b3edc 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b3ee2 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b3ee8 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b3eee 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b3ef4 ffd6                     call esi
010b3ef6 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b3efc 50                       push eax
010b3efd 8d950cffffff             lea edx, [ebp - 0xf4]
010b3f03 51                       push ecx
010b3f04 52                       push edx
010b3f05 ffd3                     call ebx
010b3f07 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b3f0a 50                       push eax
010b3f0b 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b3f11 ffd6                     call esi
010b3f13 50                       push eax
010b3f14 8d856cfeffff             lea eax, [ebp - 0x194]
010b3f1a 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b3f20 50                       push eax
010b3f21 51                       push ecx
010b3f22 ffd3                     call ebx
010b3f24 8d95ecfeffff             lea edx, [ebp - 0x114]
010b3f2a 50                       push eax
010b3f2b 52                       push edx
010b3f2c ff1570124000             call dword ptr [0x401270]
010b3f32 50                       push eax
010b3f33 ff154c124000             call dword ptr [0x40124c]
010b3f39 d9fa                     fsqrt 
010b3f3b a120871801               mov eax, dword ptr [0x1188720]
010b3f40 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b3f46 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b3f50 8d4830                   lea ecx, [eax + 0x30]
010b3f53 dd0550144000             fld qword ptr [0x401450]
010b3f59 d9fa                     fsqrt 
010b3f5b d8c9                     fmul st(1)
010b3f5d 833d0070180100           cmp dword ptr [0x1187000], 0
010b3f64 7508                     jne 0x10b3f6e
010b3f66 dc35b0134000             fdiv qword ptr [0x4013b0]
010b3f6c eb11                     jmp 0x10b3f7f
010b3f6e ff35b4134000             push dword ptr [0x4013b4]
010b3f74 ff35b0134000             push dword ptr [0x4013b0]
010b3f7a e8253236ff               call 0x4171a4
010b3f7f dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b3f85 ddd8                     fstp st(0)
010b3f87 ff1518104000             call dword ptr [0x401018]
010b3f8d 8d8decfeffff             lea ecx, [ebp - 0x114]
010b3f93 ff1524104000             call dword ptr [0x401024]
010b3f99 a1b4901801               mov eax, dword ptr [0x11890b4]
010b3f9e 85c0                     test eax, eax
010b3fa0 7515                     jne 0x10b3fb7
010b3fa2 68b4901801               push 0x11890b4
010b3fa7 687c044300               push 0x43047c
010b3fac ff1518124000             call dword ptr [0x401218]
010b3fb2 a1b4901801               mov eax, dword ptr [0x11890b4]
010b3fb7 8b08                     mov ecx, dword ptr [eax]
010b3fb9 50                       push eax
010b3fba ff9148030000             call dword ptr [ecx + 0x348]
010b3fc0 8d9520ffffff             lea edx, [ebp - 0xe0]
010b3fc6 50                       push eax
010b3fc7 52                       push edx
010b3fc8 ff15e4104000             call dword ptr [0x4010e4]
010b3fce 8b08                     mov ecx, dword ptr [eax]
010b3fd0 8d951cffffff             lea edx, [ebp - 0xe4]
010b3fd6 52                       push edx
010b3fd7 6a12                     push 0x12
010b3fd9 50                       push eax
010b3fda 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b3fe0 ff5140                   call dword ptr [ecx + 0x40]
010b3fe3 85c0                     test eax, eax
010b3fe5 dbe2                     fnclex 
010b3fe7 7d15                     jge 0x10b3ffe
010b3fe9 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b3fef 6a40                     push 0x40
010b3ff1 6868214500               push 0x452168
010b3ff6 51                       push ecx
010b3ff7 50                       push eax
010b3ff8 ff15a0104000             call dword ptr [0x4010a0]
010b3ffe 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b4004 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b400a 51                       push ecx
010b400b 50                       push eax
010b400c 8b10                     mov edx, dword ptr [eax]
010b400e 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b4014 ff5250                   call dword ptr [edx + 0x50]
010b4017 85c0                     test eax, eax
010b4019 dbe2                     fnclex 
010b401b 7d15                     jge 0x10b4032
010b401d 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b4023 6a50                     push 0x50
010b4025 68f0074500               push 0x4507f0
010b402a 52                       push edx
010b402b 50                       push eax
010b402c ff15a0104000             call dword ptr [0x4010a0]
010b4032 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b4038 50                       push eax
010b4039 68a0224500               push 0x4522a0
010b403e ff1544114000             call dword ptr [0x401144]
010b4044 f7d8                     neg eax
010b4046 1bc0                     sbb eax, eax
010b4048 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b404e 40                       inc eax
010b404f f7d8                     neg eax
010b4051 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b4057 ff15ec124000             call dword ptr [0x4012ec]
010b405d 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b4063 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4069 51                       push ecx
010b406a 52                       push edx
010b406b 57                       push edi
010b406c ff1560104000             call dword ptr [0x401060]
010b4072 83c40c                   add esp, 0xc
010b4075 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b407d 7429                     je 0x10b40a8
010b407f 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b4082 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b4085 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b4088 50                       push eax
010b4089 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b408c 51                       push ecx
010b408d 52                       push edx
010b408e 8d4de0                   lea ecx, [ebp - 0x20]
010b4091 50                       push eax
010b4092 8d957cffffff             lea edx, [ebp - 0x84]
010b4098 51                       push ecx
010b4099 8d459c                   lea eax, [ebp - 0x64]
010b409c 52                       push edx
010b409d 50                       push eax
010b409e e81d300200               call 0x10d70c0
010b40a3 e9ec510000               jmp 0x10b9294
010b40a8 a1b4901801               mov eax, dword ptr [0x11890b4]
010b40ad 85c0                     test eax, eax
010b40af 7515                     jne 0x10b40c6
010b40b1 68b4901801               push 0x11890b4
010b40b6 687c044300               push 0x43047c
010b40bb ff1518124000             call dword ptr [0x401218]
010b40c1 a1b4901801               mov eax, dword ptr [0x11890b4]
010b40c6 8b08                     mov ecx, dword ptr [eax]
010b40c8 50                       push eax
010b40c9 ff9148030000             call dword ptr [ecx + 0x348]
010b40cf 8d9520ffffff             lea edx, [ebp - 0xe0]
010b40d5 50                       push eax
010b40d6 52                       push edx
010b40d7 ff15e4104000             call dword ptr [0x4010e4]
010b40dd 8b08                     mov ecx, dword ptr [eax]
010b40df 8d951cffffff             lea edx, [ebp - 0xe4]
010b40e5 52                       push edx
010b40e6 6a12                     push 0x12
010b40e8 50                       push eax
010b40e9 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b40ef ff5140                   call dword ptr [ecx + 0x40]
010b40f2 85c0                     test eax, eax
010b40f4 dbe2                     fnclex 
010b40f6 7d15                     jge 0x10b410d
010b40f8 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b40fe 6a40                     push 0x40
010b4100 6868214500               push 0x452168
010b4105 51                       push ecx
010b4106 50                       push eax
010b4107 ff15a0104000             call dword ptr [0x4010a0]
010b410d 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b4113 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4119 51                       push ecx
010b411a 50                       push eax
010b411b 8b10                     mov edx, dword ptr [eax]
010b411d 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b4123 ff5250                   call dword ptr [edx + 0x50]
010b4126 85c0                     test eax, eax
010b4128 dbe2                     fnclex 
010b412a 7d15                     jge 0x10b4141
010b412c 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b4132 6a50                     push 0x50
010b4134 68f0074500               push 0x4507f0
010b4139 52                       push edx
010b413a 50                       push eax
010b413b ff15a0104000             call dword ptr [0x4010a0]
010b4141 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b4147 50                       push eax
010b4148 68ec864500               push 0x4586ec
010b414d ff1544114000             call dword ptr [0x401144]
010b4153 f7d8                     neg eax
010b4155 1bc0                     sbb eax, eax
010b4157 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b415d 40                       inc eax
010b415e f7d8                     neg eax
010b4160 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b4166 ff15ec124000             call dword ptr [0x4012ec]
010b416c 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b4172 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4178 51                       push ecx
010b4179 52                       push edx
010b417a 57                       push edi
010b417b ff1560104000             call dword ptr [0x401060]
010b4181 83c40c                   add esp, 0xc
010b4184 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b418c 7429                     je 0x10b41b7
010b418e 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b4191 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b4194 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b4197 50                       push eax
010b4198 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b419b 51                       push ecx
010b419c 52                       push edx
010b419d 8d4de0                   lea ecx, [ebp - 0x20]
010b41a0 50                       push eax
010b41a1 8d957cffffff             lea edx, [ebp - 0x84]
010b41a7 51                       push ecx
010b41a8 8d459c                   lea eax, [ebp - 0x64]
010b41ab 52                       push edx
010b41ac 50                       push eax
010b41ad e80e330200               call 0x10d74c0
010b41b2 e9dd500000               jmp 0x10b9294
010b41b7 a1b4901801               mov eax, dword ptr [0x11890b4]
010b41bc 85c0                     test eax, eax
010b41be 7515                     jne 0x10b41d5
010b41c0 68b4901801               push 0x11890b4
010b41c5 687c044300               push 0x43047c
010b41ca ff1518124000             call dword ptr [0x401218]
010b41d0 a1b4901801               mov eax, dword ptr [0x11890b4]
010b41d5 8b08                     mov ecx, dword ptr [eax]
010b41d7 50                       push eax
010b41d8 ff9148030000             call dword ptr [ecx + 0x348]
010b41de 8d9520ffffff             lea edx, [ebp - 0xe0]
010b41e4 50                       push eax
010b41e5 52                       push edx
010b41e6 ff15e4104000             call dword ptr [0x4010e4]
010b41ec 8b08                     mov ecx, dword ptr [eax]
010b41ee 8d951cffffff             lea edx, [ebp - 0xe4]
010b41f4 52                       push edx
010b41f5 6a12                     push 0x12
010b41f7 50                       push eax
010b41f8 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b41fe ff5140                   call dword ptr [ecx + 0x40]
010b4201 85c0                     test eax, eax
010b4203 dbe2                     fnclex 
010b4205 7d15                     jge 0x10b421c
010b4207 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b420d 6a40                     push 0x40
010b420f 6868214500               push 0x452168
010b4214 51                       push ecx
010b4215 50                       push eax
010b4216 ff15a0104000             call dword ptr [0x4010a0]
010b421c 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b4222 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4228 51                       push ecx
010b4229 50                       push eax
010b422a 8b10                     mov edx, dword ptr [eax]
010b422c 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b4232 ff5250                   call dword ptr [edx + 0x50]
010b4235 85c0                     test eax, eax
010b4237 dbe2                     fnclex 
010b4239 7d15                     jge 0x10b4250
010b423b 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b4241 6a50                     push 0x50
010b4243 68f0074500               push 0x4507f0
010b4248 52                       push edx
010b4249 50                       push eax
010b424a ff15a0104000             call dword ptr [0x4010a0]
010b4250 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b4256 50                       push eax
010b4257 6888854500               push 0x458588
010b425c ff1544114000             call dword ptr [0x401144]
010b4262 f7d8                     neg eax
010b4264 1bc0                     sbb eax, eax
010b4266 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b426c 40                       inc eax
010b426d f7d8                     neg eax
010b426f 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b4275 ff15ec124000             call dword ptr [0x4012ec]
010b427b 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b4281 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4287 51                       push ecx
010b4288 52                       push edx
010b4289 57                       push edi
010b428a ff1560104000             call dword ptr [0x401060]
010b4290 83c40c                   add esp, 0xc
010b4293 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b429b 0f84f34f0000             je 0x10b9294
010b42a1 e9ca4f0000               jmp 0x10b9270
010b42a6 66833d1484180100         cmp word ptr [0x1188414], 0
010b42ae 0f84640e0000             je 0x10b5118
010b42b4 a1b4901801               mov eax, dword ptr [0x11890b4]
010b42b9 85c0                     test eax, eax
010b42bb 7515                     jne 0x10b42d2
010b42bd 68b4901801               push 0x11890b4
010b42c2 687c044300               push 0x43047c
010b42c7 ff1518124000             call dword ptr [0x401218]
010b42cd a1b4901801               mov eax, dword ptr [0x11890b4]
010b42d2 8b10                     mov edx, dword ptr [eax]
010b42d4 50                       push eax
010b42d5 ff9234030000             call dword ptr [edx + 0x334]
010b42db 50                       push eax
010b42dc 8d8520ffffff             lea eax, [ebp - 0xe0]
010b42e2 50                       push eax
010b42e3 ff15e4104000             call dword ptr [0x4010e4]
010b42e9 8b08                     mov ecx, dword ptr [eax]
010b42eb 8d951cffffff             lea edx, [ebp - 0xe4]
010b42f1 52                       push edx
010b42f2 6a0c                     push 0xc
010b42f4 50                       push eax
010b42f5 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b42fb ff5140                   call dword ptr [ecx + 0x40]
010b42fe 85c0                     test eax, eax
010b4300 dbe2                     fnclex 
010b4302 7d15                     jge 0x10b4319
010b4304 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b430a 6a40                     push 0x40
010b430c 6868214500               push 0x452168
010b4311 51                       push ecx
010b4312 50                       push eax
010b4313 ff15a0104000             call dword ptr [0x4010a0]
010b4319 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b431f 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4325 51                       push ecx
010b4326 50                       push eax
010b4327 8b10                     mov edx, dword ptr [eax]
010b4329 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b432f ff92a0000000             call dword ptr [edx + 0xa0]
010b4335 85c0                     test eax, eax
010b4337 dbe2                     fnclex 
010b4339 7d18                     jge 0x10b4353
010b433b 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b4341 68a0000000               push 0xa0
010b4346 68dc324500               push 0x4532dc
010b434b 52                       push edx
010b434c 50                       push eax
010b434d ff15a0104000             call dword ptr [0x4010a0]
010b4353 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b4359 50                       push eax
010b435a ff1514124000             call dword ptr [0x401214]
010b4360 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b4366 8d958cfeffff             lea edx, [ebp - 0x174]
010b436c b9dc791801               mov ecx, 0x11879dc
010b4371 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b437b ff1518104000             call dword ptr [0x401018]
010b4381 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4387 ff15ec124000             call dword ptr [0x4012ec]
010b438d 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b4393 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4399 51                       push ecx
010b439a 52                       push edx
010b439b 57                       push edi
010b439c ff1560104000             call dword ptr [0x401060]
010b43a2 a1b4901801               mov eax, dword ptr [0x11890b4]
010b43a7 83c40c                   add esp, 0xc
010b43aa 85c0                     test eax, eax
010b43ac 7515                     jne 0x10b43c3
010b43ae 68b4901801               push 0x11890b4
010b43b3 687c044300               push 0x43047c
010b43b8 ff1518124000             call dword ptr [0x401218]
010b43be a1b4901801               mov eax, dword ptr [0x11890b4]
010b43c3 8b08                     mov ecx, dword ptr [eax]
010b43c5 50                       push eax
010b43c6 ff9134030000             call dword ptr [ecx + 0x334]
010b43cc 8d9520ffffff             lea edx, [ebp - 0xe0]
010b43d2 50                       push eax
010b43d3 52                       push edx
010b43d4 ff15e4104000             call dword ptr [0x4010e4]
010b43da 8b08                     mov ecx, dword ptr [eax]
010b43dc 8d951cffffff             lea edx, [ebp - 0xe4]
010b43e2 52                       push edx
010b43e3 6a0d                     push 0xd
010b43e5 50                       push eax
010b43e6 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b43ec ff5140                   call dword ptr [ecx + 0x40]
010b43ef 85c0                     test eax, eax
010b43f1 dbe2                     fnclex 
010b43f3 7d15                     jge 0x10b440a
010b43f5 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b43fb 6a40                     push 0x40
010b43fd 6868214500               push 0x452168
010b4402 51                       push ecx
010b4403 50                       push eax
010b4404 ff15a0104000             call dword ptr [0x4010a0]
010b440a 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b4410 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4416 51                       push ecx
010b4417 50                       push eax
010b4418 8b10                     mov edx, dword ptr [eax]
010b441a 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b4420 ff92a0000000             call dword ptr [edx + 0xa0]
010b4426 85c0                     test eax, eax
010b4428 dbe2                     fnclex 
010b442a 7d18                     jge 0x10b4444
010b442c 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b4432 68a0000000               push 0xa0
010b4437 68dc324500               push 0x4532dc
010b443c 52                       push edx
010b443d 50                       push eax
010b443e ff15a0104000             call dword ptr [0x4010a0]
010b4444 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b444a 50                       push eax
010b444b ff1514124000             call dword ptr [0x401214]
010b4451 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b4457 8d958cfeffff             lea edx, [ebp - 0x174]
010b445d 8d4dac                   lea ecx, [ebp - 0x54]
010b4460 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b446a ff1518104000             call dword ptr [0x401018]
010b4470 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4476 ff15ec124000             call dword ptr [0x4012ec]
010b447c 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b4482 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4488 51                       push ecx
010b4489 52                       push edx
010b448a 57                       push edi
010b448b ff1560104000             call dword ptr [0x401060]
010b4491 a1b4901801               mov eax, dword ptr [0x11890b4]
010b4496 83c40c                   add esp, 0xc
010b4499 85c0                     test eax, eax
010b449b 7515                     jne 0x10b44b2
010b449d 68b4901801               push 0x11890b4
010b44a2 687c044300               push 0x43047c
010b44a7 ff1518124000             call dword ptr [0x401218]
010b44ad a1b4901801               mov eax, dword ptr [0x11890b4]
010b44b2 8b08                     mov ecx, dword ptr [eax]
010b44b4 50                       push eax
010b44b5 ff9134030000             call dword ptr [ecx + 0x334]
010b44bb 8d9520ffffff             lea edx, [ebp - 0xe0]
010b44c1 50                       push eax
010b44c2 52                       push edx
010b44c3 ff15e4104000             call dword ptr [0x4010e4]
010b44c9 8b08                     mov ecx, dword ptr [eax]
010b44cb 8d951cffffff             lea edx, [ebp - 0xe4]
010b44d1 52                       push edx
010b44d2 6a0e                     push 0xe
010b44d4 50                       push eax
010b44d5 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b44db ff5140                   call dword ptr [ecx + 0x40]
010b44de 85c0                     test eax, eax
010b44e0 dbe2                     fnclex 
010b44e2 7d15                     jge 0x10b44f9
010b44e4 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b44ea 6a40                     push 0x40
010b44ec 6868214500               push 0x452168
010b44f1 51                       push ecx
010b44f2 50                       push eax
010b44f3 ff15a0104000             call dword ptr [0x4010a0]
010b44f9 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b44ff 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4505 51                       push ecx
010b4506 50                       push eax
010b4507 8b10                     mov edx, dword ptr [eax]
010b4509 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b450f ff92a0000000             call dword ptr [edx + 0xa0]
010b4515 85c0                     test eax, eax
010b4517 dbe2                     fnclex 
010b4519 7d18                     jge 0x10b4533
010b451b 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b4521 68a0000000               push 0xa0
010b4526 68dc324500               push 0x4532dc
010b452b 52                       push edx
010b452c 50                       push eax
010b452d ff15a0104000             call dword ptr [0x4010a0]
010b4533 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b4539 50                       push eax
010b453a ff1514124000             call dword ptr [0x401214]
010b4540 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b4546 8d958cfeffff             lea edx, [ebp - 0x174]
010b454c 8d4dc8                   lea ecx, [ebp - 0x38]
010b454f c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b4559 ff1518104000             call dword ptr [0x401018]
010b455f 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4565 ff15ec124000             call dword ptr [0x4012ec]
010b456b 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b4571 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4577 51                       push ecx
010b4578 52                       push edx
010b4579 57                       push edi
010b457a ff1560104000             call dword ptr [0x401060]
010b4580 dd0550144000             fld qword ptr [0x401450]
010b4586 d9fa                     fsqrt 
010b4588 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b458b 83c40c                   add esp, 0xc
010b458e 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b4594 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b459e 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b45a4 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b45aa 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b45b0 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b45b6 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b45bc ffd6                     call esi
010b45be 50                       push eax
010b45bf 8d858cfeffff             lea eax, [ebp - 0x174]
010b45c5 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010b45cb 50                       push eax
010b45cc 51                       push ecx
010b45cd ffd3                     call ebx
010b45cf 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b45d2 50                       push eax
010b45d3 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b45d9 ffd6                     call esi
010b45db 50                       push eax
010b45dc 8d956cfeffff             lea edx, [ebp - 0x194]
010b45e2 8d85fcfeffff             lea eax, [ebp - 0x104]
010b45e8 52                       push edx
010b45e9 50                       push eax
010b45ea ffd3                     call ebx
010b45ec 8d8decfeffff             lea ecx, [ebp - 0x114]
010b45f2 50                       push eax
010b45f3 51                       push ecx
010b45f4 ff1570124000             call dword ptr [0x401270]
010b45fa 50                       push eax
010b45fb ff154c124000             call dword ptr [0x40124c]
010b4601 d9fa                     fsqrt 
010b4603 8d953cfeffff             lea edx, [ebp - 0x1c4]
010b4609 8d854cfeffff             lea eax, [ebp - 0x1b4]
010b460f 52                       push edx
010b4610 50                       push eax
010b4611 8d8ddcfeffff             lea ecx, [ebp - 0x124]
010b4617 68dc791801               push 0x11879dc
010b461c 51                       push ecx
010b461d c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b4627 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b4631 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b4637 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b463d ff15c0114000             call dword ptr [0x4011c0]
010b4643 8d95ccfeffff             lea edx, [ebp - 0x134]
010b4649 50                       push eax
010b464a 52                       push edx
010b464b ff15a0114000             call dword ptr [0x4011a0]
010b4651 50                       push eax
010b4652 8d852cfeffff             lea eax, [ebp - 0x1d4]
010b4658 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010b465e 50                       push eax
010b465f 51                       push ecx
010b4660 ff15c0114000             call dword ptr [0x4011c0]
010b4666 8bd0                     mov edx, eax
010b4668 a13c871801               mov eax, dword ptr [0x118873c]
010b466d 8d4830                   lea ecx, [eax + 0x30]
010b4670 ff1518104000             call dword ptr [0x401018]
010b4676 8d8decfeffff             lea ecx, [ebp - 0x114]
010b467c ff1524104000             call dword ptr [0x401024]
010b4682 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b4688 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b468e 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b4691 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b4697 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b469d 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b46a3 ffd6                     call esi
010b46a5 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b46ab 50                       push eax
010b46ac 8d950cffffff             lea edx, [ebp - 0xf4]
010b46b2 51                       push ecx
010b46b3 52                       push edx
010b46b4 ffd3                     call ebx
010b46b6 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b46b9 50                       push eax
010b46ba 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b46c0 ffd6                     call esi
010b46c2 50                       push eax
010b46c3 8d856cfeffff             lea eax, [ebp - 0x194]
010b46c9 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b46cf 50                       push eax
010b46d0 51                       push ecx
010b46d1 ffd3                     call ebx
010b46d3 8d95ecfeffff             lea edx, [ebp - 0x114]
010b46d9 50                       push eax
010b46da 52                       push edx
010b46db ff1570124000             call dword ptr [0x401270]
010b46e1 50                       push eax
010b46e2 ff154c124000             call dword ptr [0x40124c]
010b46e8 d9fa                     fsqrt 
010b46ea a120871801               mov eax, dword ptr [0x1188720]
010b46ef 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b46f5 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b46ff 8d4830                   lea ecx, [eax + 0x30]
010b4702 dd0550144000             fld qword ptr [0x401450]
010b4708 d9fa                     fsqrt 
010b470a d8c9                     fmul st(1)
010b470c 833d0070180100           cmp dword ptr [0x1187000], 0
010b4713 7508                     jne 0x10b471d
010b4715 dc35b0134000             fdiv qword ptr [0x4013b0]
010b471b eb11                     jmp 0x10b472e
010b471d ff35b4134000             push dword ptr [0x4013b4]
010b4723 ff35b0134000             push dword ptr [0x4013b0]
010b4729 e8762a36ff               call 0x4171a4
010b472e dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b4734 ddd8                     fstp st(0)
010b4736 ff1518104000             call dword ptr [0x401018]
010b473c 8d8decfeffff             lea ecx, [ebp - 0x114]
010b4742 ff1524104000             call dword ptr [0x401024]
010b4748 a1b4901801               mov eax, dword ptr [0x11890b4]
010b474d 85c0                     test eax, eax
010b474f 7515                     jne 0x10b4766
010b4751 68b4901801               push 0x11890b4
010b4756 687c044300               push 0x43047c
010b475b ff1518124000             call dword ptr [0x401218]
010b4761 a1b4901801               mov eax, dword ptr [0x11890b4]
010b4766 8b08                     mov ecx, dword ptr [eax]
010b4768 50                       push eax
010b4769 ff9148030000             call dword ptr [ecx + 0x348]
010b476f 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4775 50                       push eax
010b4776 52                       push edx
010b4777 ff15e4104000             call dword ptr [0x4010e4]
010b477d 8b08                     mov ecx, dword ptr [eax]
010b477f 8d951cffffff             lea edx, [ebp - 0xe4]
010b4785 52                       push edx
010b4786 6a0e                     push 0xe
010b4788 50                       push eax
010b4789 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b478f ff5140                   call dword ptr [ecx + 0x40]
010b4792 85c0                     test eax, eax
010b4794 dbe2                     fnclex 
010b4796 7d15                     jge 0x10b47ad
010b4798 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b479e 6a40                     push 0x40
010b47a0 6868214500               push 0x452168
010b47a5 51                       push ecx
010b47a6 50                       push eax
010b47a7 ff15a0104000             call dword ptr [0x4010a0]
010b47ad 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b47b3 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b47b9 51                       push ecx
010b47ba 50                       push eax
010b47bb 8b10                     mov edx, dword ptr [eax]
010b47bd 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b47c3 ff5250                   call dword ptr [edx + 0x50]
010b47c6 85c0                     test eax, eax
010b47c8 dbe2                     fnclex 
010b47ca 7d15                     jge 0x10b47e1
010b47cc 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b47d2 6a50                     push 0x50
010b47d4 68f0074500               push 0x4507f0
010b47d9 52                       push edx
010b47da 50                       push eax
010b47db ff15a0104000             call dword ptr [0x4010a0]
010b47e1 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b47e7 50                       push eax
010b47e8 68a0224500               push 0x4522a0
010b47ed ff1544114000             call dword ptr [0x401144]
010b47f3 f7d8                     neg eax
010b47f5 1bc0                     sbb eax, eax
010b47f7 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b47fd 40                       inc eax
010b47fe f7d8                     neg eax
010b4800 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b4806 ff15ec124000             call dword ptr [0x4012ec]
010b480c 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b4812 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4818 51                       push ecx
010b4819 52                       push edx
010b481a 57                       push edi
010b481b ff1560104000             call dword ptr [0x401060]
010b4821 83c40c                   add esp, 0xc
010b4824 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b482c 7427                     je 0x10b4855
010b482e 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b4831 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b4834 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b4837 50                       push eax
010b4838 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b483b 51                       push ecx
010b483c 52                       push edx
010b483d 8d4dc8                   lea ecx, [ebp - 0x38]
010b4840 50                       push eax
010b4841 8d55ac                   lea edx, [ebp - 0x54]
010b4844 51                       push ecx
010b4845 52                       push edx
010b4846 68dc791801               push 0x11879dc
010b484b e870280200               call 0x10d70c0
010b4850 e915020000               jmp 0x10b4a6a
010b4855 a1b4901801               mov eax, dword ptr [0x11890b4]
010b485a 85c0                     test eax, eax
010b485c 7515                     jne 0x10b4873
010b485e 68b4901801               push 0x11890b4
010b4863 687c044300               push 0x43047c
010b4868 ff1518124000             call dword ptr [0x401218]
010b486e a1b4901801               mov eax, dword ptr [0x11890b4]
010b4873 8b08                     mov ecx, dword ptr [eax]
010b4875 50                       push eax
010b4876 ff9148030000             call dword ptr [ecx + 0x348]
010b487c 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4882 50                       push eax
010b4883 52                       push edx
010b4884 ff15e4104000             call dword ptr [0x4010e4]
010b488a 8b08                     mov ecx, dword ptr [eax]
010b488c 8d951cffffff             lea edx, [ebp - 0xe4]
010b4892 52                       push edx
010b4893 6a0e                     push 0xe
010b4895 50                       push eax
010b4896 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b489c ff5140                   call dword ptr [ecx + 0x40]
010b489f 85c0                     test eax, eax
010b48a1 dbe2                     fnclex 
010b48a3 7d15                     jge 0x10b48ba
010b48a5 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b48ab 6a40                     push 0x40
010b48ad 6868214500               push 0x452168
010b48b2 51                       push ecx
010b48b3 50                       push eax
010b48b4 ff15a0104000             call dword ptr [0x4010a0]
010b48ba 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b48c0 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b48c6 51                       push ecx
010b48c7 50                       push eax
010b48c8 8b10                     mov edx, dword ptr [eax]
010b48ca 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b48d0 ff5250                   call dword ptr [edx + 0x50]
010b48d3 85c0                     test eax, eax
010b48d5 dbe2                     fnclex 
010b48d7 7d15                     jge 0x10b48ee
010b48d9 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b48df 6a50                     push 0x50
010b48e1 68f0074500               push 0x4507f0
010b48e6 52                       push edx
010b48e7 50                       push eax
010b48e8 ff15a0104000             call dword ptr [0x4010a0]
010b48ee 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b48f4 50                       push eax
010b48f5 68ec864500               push 0x4586ec
010b48fa ff1544114000             call dword ptr [0x401144]
010b4900 f7d8                     neg eax
010b4902 1bc0                     sbb eax, eax
010b4904 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b490a 40                       inc eax
010b490b f7d8                     neg eax
010b490d 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b4913 ff15ec124000             call dword ptr [0x4012ec]
010b4919 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b491f 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4925 51                       push ecx
010b4926 52                       push edx
010b4927 57                       push edi
010b4928 ff1560104000             call dword ptr [0x401060]
010b492e 83c40c                   add esp, 0xc
010b4931 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b4939 7427                     je 0x10b4962
010b493b 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b493e 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b4941 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b4944 50                       push eax
010b4945 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b4948 51                       push ecx
010b4949 52                       push edx
010b494a 8d4dc8                   lea ecx, [ebp - 0x38]
010b494d 50                       push eax
010b494e 8d55ac                   lea edx, [ebp - 0x54]
010b4951 51                       push ecx
010b4952 52                       push edx
010b4953 68dc791801               push 0x11879dc
010b4958 e8632b0200               call 0x10d74c0
010b495d e908010000               jmp 0x10b4a6a
010b4962 a1b4901801               mov eax, dword ptr [0x11890b4]
010b4967 85c0                     test eax, eax
010b4969 7515                     jne 0x10b4980
010b496b 68b4901801               push 0x11890b4
010b4970 687c044300               push 0x43047c
010b4975 ff1518124000             call dword ptr [0x401218]
010b497b a1b4901801               mov eax, dword ptr [0x11890b4]
010b4980 8b08                     mov ecx, dword ptr [eax]
010b4982 50                       push eax
010b4983 ff9148030000             call dword ptr [ecx + 0x348]
010b4989 8d9520ffffff             lea edx, [ebp - 0xe0]
010b498f 50                       push eax
010b4990 52                       push edx
010b4991 ff15e4104000             call dword ptr [0x4010e4]
010b4997 8b08                     mov ecx, dword ptr [eax]
010b4999 8d951cffffff             lea edx, [ebp - 0xe4]
010b499f 52                       push edx
010b49a0 6a0e                     push 0xe
010b49a2 50                       push eax
010b49a3 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b49a9 ff5140                   call dword ptr [ecx + 0x40]
010b49ac 85c0                     test eax, eax
010b49ae dbe2                     fnclex 
010b49b0 7d15                     jge 0x10b49c7
010b49b2 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b49b8 6a40                     push 0x40
010b49ba 6868214500               push 0x452168
010b49bf 51                       push ecx
010b49c0 50                       push eax
010b49c1 ff15a0104000             call dword ptr [0x4010a0]
010b49c7 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b49cd 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b49d3 51                       push ecx
010b49d4 50                       push eax
010b49d5 8b10                     mov edx, dword ptr [eax]
010b49d7 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b49dd ff5250                   call dword ptr [edx + 0x50]
010b49e0 85c0                     test eax, eax
010b49e2 dbe2                     fnclex 
010b49e4 7d15                     jge 0x10b49fb
010b49e6 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b49ec 6a50                     push 0x50
010b49ee 68f0074500               push 0x4507f0
010b49f3 52                       push edx
010b49f4 50                       push eax
010b49f5 ff15a0104000             call dword ptr [0x4010a0]
010b49fb 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b4a01 50                       push eax
010b4a02 6888854500               push 0x458588
010b4a07 ff1544114000             call dword ptr [0x401144]
010b4a0d f7d8                     neg eax
010b4a0f 1bc0                     sbb eax, eax
010b4a11 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4a17 40                       inc eax
010b4a18 f7d8                     neg eax
010b4a1a 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b4a20 ff15ec124000             call dword ptr [0x4012ec]
010b4a26 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b4a2c 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4a32 51                       push ecx
010b4a33 52                       push edx
010b4a34 57                       push edi
010b4a35 ff1560104000             call dword ptr [0x401060]
010b4a3b 83c40c                   add esp, 0xc
010b4a3e 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b4a46 7422                     je 0x10b4a6a
010b4a48 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b4a4b 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b4a4e 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b4a51 50                       push eax
010b4a52 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b4a55 51                       push ecx
010b4a56 52                       push edx
010b4a57 8d4dc8                   lea ecx, [ebp - 0x38]
010b4a5a 50                       push eax
010b4a5b 8d55ac                   lea edx, [ebp - 0x54]
010b4a5e 51                       push ecx
010b4a5f 52                       push edx
010b4a60 68dc791801               push 0x11879dc
010b4a65 e826280400               call 0x10f7290
010b4a6a a1b4901801               mov eax, dword ptr [0x11890b4]
010b4a6f 85c0                     test eax, eax
010b4a71 7515                     jne 0x10b4a88
010b4a73 68b4901801               push 0x11890b4
010b4a78 687c044300               push 0x43047c
010b4a7d ff1518124000             call dword ptr [0x401218]
010b4a83 a1b4901801               mov eax, dword ptr [0x11890b4]
010b4a88 8b08                     mov ecx, dword ptr [eax]
010b4a8a 50                       push eax
010b4a8b ff9134030000             call dword ptr [ecx + 0x334]
010b4a91 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4a97 50                       push eax
010b4a98 52                       push edx
010b4a99 ff15e4104000             call dword ptr [0x4010e4]
010b4a9f 8b08                     mov ecx, dword ptr [eax]
010b4aa1 8d951cffffff             lea edx, [ebp - 0xe4]
010b4aa7 52                       push edx
010b4aa8 6a10                     push 0x10
010b4aaa 50                       push eax
010b4aab 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b4ab1 ff5140                   call dword ptr [ecx + 0x40]
010b4ab4 85c0                     test eax, eax
010b4ab6 dbe2                     fnclex 
010b4ab8 7d15                     jge 0x10b4acf
010b4aba 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b4ac0 6a40                     push 0x40
010b4ac2 6868214500               push 0x452168
010b4ac7 51                       push ecx
010b4ac8 50                       push eax
010b4ac9 ff15a0104000             call dword ptr [0x4010a0]
010b4acf 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b4ad5 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4adb 51                       push ecx
010b4adc 50                       push eax
010b4add 8b10                     mov edx, dword ptr [eax]
010b4adf 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b4ae5 ff92a0000000             call dword ptr [edx + 0xa0]
010b4aeb 85c0                     test eax, eax
010b4aed dbe2                     fnclex 
010b4aef 7d18                     jge 0x10b4b09
010b4af1 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b4af7 68a0000000               push 0xa0
010b4afc 68dc324500               push 0x4532dc
010b4b01 52                       push edx
010b4b02 50                       push eax
010b4b03 ff15a0104000             call dword ptr [0x4010a0]
010b4b09 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b4b0f 50                       push eax
010b4b10 ff1514124000             call dword ptr [0x401214]
010b4b16 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b4b1c 8d958cfeffff             lea edx, [ebp - 0x174]
010b4b22 8d4dac                   lea ecx, [ebp - 0x54]
010b4b25 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b4b2f ff1518104000             call dword ptr [0x401018]
010b4b35 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4b3b ff15ec124000             call dword ptr [0x4012ec]
010b4b41 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b4b47 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4b4d 51                       push ecx
010b4b4e 52                       push edx
010b4b4f 57                       push edi
010b4b50 ff1560104000             call dword ptr [0x401060]
010b4b56 a1b4901801               mov eax, dword ptr [0x11890b4]
010b4b5b 83c40c                   add esp, 0xc
010b4b5e 85c0                     test eax, eax
010b4b60 7515                     jne 0x10b4b77
010b4b62 68b4901801               push 0x11890b4
010b4b67 687c044300               push 0x43047c
010b4b6c ff1518124000             call dword ptr [0x401218]
010b4b72 a1b4901801               mov eax, dword ptr [0x11890b4]
010b4b77 8b08                     mov ecx, dword ptr [eax]
010b4b79 50                       push eax
010b4b7a ff9134030000             call dword ptr [ecx + 0x334]
010b4b80 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4b86 50                       push eax
010b4b87 52                       push edx
010b4b88 ff15e4104000             call dword ptr [0x4010e4]
010b4b8e 8b08                     mov ecx, dword ptr [eax]
010b4b90 8d951cffffff             lea edx, [ebp - 0xe4]
010b4b96 52                       push edx
010b4b97 6a11                     push 0x11
010b4b99 50                       push eax
010b4b9a 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b4ba0 ff5140                   call dword ptr [ecx + 0x40]
010b4ba3 85c0                     test eax, eax
010b4ba5 dbe2                     fnclex 
010b4ba7 7d15                     jge 0x10b4bbe
010b4ba9 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b4baf 6a40                     push 0x40
010b4bb1 6868214500               push 0x452168
010b4bb6 51                       push ecx
010b4bb7 50                       push eax
010b4bb8 ff15a0104000             call dword ptr [0x4010a0]
010b4bbe 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b4bc4 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4bca 51                       push ecx
010b4bcb 50                       push eax
010b4bcc 8b10                     mov edx, dword ptr [eax]
010b4bce 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b4bd4 ff92a0000000             call dword ptr [edx + 0xa0]
010b4bda 85c0                     test eax, eax
010b4bdc dbe2                     fnclex 
010b4bde 7d18                     jge 0x10b4bf8
010b4be0 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b4be6 68a0000000               push 0xa0
010b4beb 68dc324500               push 0x4532dc
010b4bf0 52                       push edx
010b4bf1 50                       push eax
010b4bf2 ff15a0104000             call dword ptr [0x4010a0]
010b4bf8 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b4bfe 50                       push eax
010b4bff ff1514124000             call dword ptr [0x401214]
010b4c05 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b4c0b 8d958cfeffff             lea edx, [ebp - 0x174]
010b4c11 8d4d9c                   lea ecx, [ebp - 0x64]
010b4c14 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b4c1e ff1518104000             call dword ptr [0x401018]
010b4c24 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4c2a ff15ec124000             call dword ptr [0x4012ec]
010b4c30 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b4c36 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4c3c 51                       push ecx
010b4c3d 52                       push edx
010b4c3e 57                       push edi
010b4c3f ff1560104000             call dword ptr [0x401060]
010b4c45 a1b4901801               mov eax, dword ptr [0x11890b4]
010b4c4a 83c40c                   add esp, 0xc
010b4c4d 85c0                     test eax, eax
010b4c4f 7515                     jne 0x10b4c66
010b4c51 68b4901801               push 0x11890b4
010b4c56 687c044300               push 0x43047c
010b4c5b ff1518124000             call dword ptr [0x401218]
010b4c61 a1b4901801               mov eax, dword ptr [0x11890b4]
010b4c66 8b08                     mov ecx, dword ptr [eax]
010b4c68 50                       push eax
010b4c69 ff9134030000             call dword ptr [ecx + 0x334]
010b4c6f 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4c75 50                       push eax
010b4c76 52                       push edx
010b4c77 ff15e4104000             call dword ptr [0x4010e4]
010b4c7d 8b08                     mov ecx, dword ptr [eax]
010b4c7f 8d951cffffff             lea edx, [ebp - 0xe4]
010b4c85 52                       push edx
010b4c86 6a12                     push 0x12
010b4c88 50                       push eax
010b4c89 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b4c8f ff5140                   call dword ptr [ecx + 0x40]
010b4c92 85c0                     test eax, eax
010b4c94 dbe2                     fnclex 
010b4c96 7d15                     jge 0x10b4cad
010b4c98 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b4c9e 6a40                     push 0x40
010b4ca0 6868214500               push 0x452168
010b4ca5 51                       push ecx
010b4ca6 50                       push eax
010b4ca7 ff15a0104000             call dword ptr [0x4010a0]
010b4cad 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b4cb3 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4cb9 51                       push ecx
010b4cba 50                       push eax
010b4cbb 8b10                     mov edx, dword ptr [eax]
010b4cbd 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b4cc3 ff92a0000000             call dword ptr [edx + 0xa0]
010b4cc9 85c0                     test eax, eax
010b4ccb dbe2                     fnclex 
010b4ccd 7d18                     jge 0x10b4ce7
010b4ccf 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b4cd5 68a0000000               push 0xa0
010b4cda 68dc324500               push 0x4532dc
010b4cdf 52                       push edx
010b4ce0 50                       push eax
010b4ce1 ff15a0104000             call dword ptr [0x4010a0]
010b4ce7 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b4ced 50                       push eax
010b4cee ff1514124000             call dword ptr [0x401214]
010b4cf4 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b4cfa 8d958cfeffff             lea edx, [ebp - 0x174]
010b4d00 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b4d06 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b4d10 ff1518104000             call dword ptr [0x401018]
010b4d16 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4d1c ff15ec124000             call dword ptr [0x4012ec]
010b4d22 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b4d28 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4d2e 51                       push ecx
010b4d2f 52                       push edx
010b4d30 57                       push edi
010b4d31 ff1560104000             call dword ptr [0x401060]
010b4d37 a1b4901801               mov eax, dword ptr [0x11890b4]
010b4d3c 83c40c                   add esp, 0xc
010b4d3f 85c0                     test eax, eax
010b4d41 7515                     jne 0x10b4d58
010b4d43 68b4901801               push 0x11890b4
010b4d48 687c044300               push 0x43047c
010b4d4d ff1518124000             call dword ptr [0x401218]
010b4d53 a1b4901801               mov eax, dword ptr [0x11890b4]
010b4d58 8b08                     mov ecx, dword ptr [eax]
010b4d5a 50                       push eax
010b4d5b ff9148030000             call dword ptr [ecx + 0x348]
010b4d61 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4d67 50                       push eax
010b4d68 52                       push edx
010b4d69 ff15e4104000             call dword ptr [0x4010e4]
010b4d6f 8b08                     mov ecx, dword ptr [eax]
010b4d71 8d951cffffff             lea edx, [ebp - 0xe4]
010b4d77 52                       push edx
010b4d78 6a12                     push 0x12
010b4d7a 50                       push eax
010b4d7b 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b4d81 ff5140                   call dword ptr [ecx + 0x40]
010b4d84 85c0                     test eax, eax
010b4d86 dbe2                     fnclex 
010b4d88 7d15                     jge 0x10b4d9f
010b4d8a 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b4d90 6a40                     push 0x40
010b4d92 6868214500               push 0x452168
010b4d97 51                       push ecx
010b4d98 50                       push eax
010b4d99 ff15a0104000             call dword ptr [0x4010a0]
010b4d9f 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b4da5 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4dab 51                       push ecx
010b4dac 50                       push eax
010b4dad 8b10                     mov edx, dword ptr [eax]
010b4daf 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b4db5 ff5250                   call dword ptr [edx + 0x50]
010b4db8 85c0                     test eax, eax
010b4dba dbe2                     fnclex 
010b4dbc 7d15                     jge 0x10b4dd3
010b4dbe 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b4dc4 6a50                     push 0x50
010b4dc6 68f0074500               push 0x4507f0
010b4dcb 52                       push edx
010b4dcc 50                       push eax
010b4dcd ff15a0104000             call dword ptr [0x4010a0]
010b4dd3 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b4dd9 50                       push eax
010b4dda 68a0224500               push 0x4522a0
010b4ddf ff1544114000             call dword ptr [0x401144]
010b4de5 f7d8                     neg eax
010b4de7 1bc0                     sbb eax, eax
010b4de9 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4def 40                       inc eax
010b4df0 f7d8                     neg eax
010b4df2 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b4df8 ff15ec124000             call dword ptr [0x4012ec]
010b4dfe 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b4e04 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4e0a 51                       push ecx
010b4e0b 52                       push edx
010b4e0c 57                       push edi
010b4e0d ff1560104000             call dword ptr [0x401060]
010b4e13 83c40c                   add esp, 0xc
010b4e16 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b4e1e 7429                     je 0x10b4e49
010b4e20 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b4e23 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b4e26 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b4e29 50                       push eax
010b4e2a 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b4e2d 51                       push ecx
010b4e2e 52                       push edx
010b4e2f 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b4e35 50                       push eax
010b4e36 8d559c                   lea edx, [ebp - 0x64]
010b4e39 51                       push ecx
010b4e3a 8d45ac                   lea eax, [ebp - 0x54]
010b4e3d 52                       push edx
010b4e3e 50                       push eax
010b4e3f e87c220200               call 0x10d70c0
010b4e44 e919020000               jmp 0x10b5062
010b4e49 a1b4901801               mov eax, dword ptr [0x11890b4]
010b4e4e 85c0                     test eax, eax
010b4e50 7515                     jne 0x10b4e67
010b4e52 68b4901801               push 0x11890b4
010b4e57 687c044300               push 0x43047c
010b4e5c ff1518124000             call dword ptr [0x401218]
010b4e62 a1b4901801               mov eax, dword ptr [0x11890b4]
010b4e67 8b08                     mov ecx, dword ptr [eax]
010b4e69 50                       push eax
010b4e6a ff9148030000             call dword ptr [ecx + 0x348]
010b4e70 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4e76 50                       push eax
010b4e77 52                       push edx
010b4e78 ff15e4104000             call dword ptr [0x4010e4]
010b4e7e 8b08                     mov ecx, dword ptr [eax]
010b4e80 8d951cffffff             lea edx, [ebp - 0xe4]
010b4e86 52                       push edx
010b4e87 6a12                     push 0x12
010b4e89 50                       push eax
010b4e8a 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b4e90 ff5140                   call dword ptr [ecx + 0x40]
010b4e93 85c0                     test eax, eax
010b4e95 dbe2                     fnclex 
010b4e97 7d15                     jge 0x10b4eae
010b4e99 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b4e9f 6a40                     push 0x40
010b4ea1 6868214500               push 0x452168
010b4ea6 51                       push ecx
010b4ea7 50                       push eax
010b4ea8 ff15a0104000             call dword ptr [0x4010a0]
010b4eae 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b4eb4 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4eba 51                       push ecx
010b4ebb 50                       push eax
010b4ebc 8b10                     mov edx, dword ptr [eax]
010b4ebe 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b4ec4 ff5250                   call dword ptr [edx + 0x50]
010b4ec7 85c0                     test eax, eax
010b4ec9 dbe2                     fnclex 
010b4ecb 7d15                     jge 0x10b4ee2
010b4ecd 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b4ed3 6a50                     push 0x50
010b4ed5 68f0074500               push 0x4507f0
010b4eda 52                       push edx
010b4edb 50                       push eax
010b4edc ff15a0104000             call dword ptr [0x4010a0]
010b4ee2 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b4ee8 50                       push eax
010b4ee9 68ec864500               push 0x4586ec
010b4eee ff1544114000             call dword ptr [0x401144]
010b4ef4 f7d8                     neg eax
010b4ef6 1bc0                     sbb eax, eax
010b4ef8 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4efe 40                       inc eax
010b4eff f7d8                     neg eax
010b4f01 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b4f07 ff15ec124000             call dword ptr [0x4012ec]
010b4f0d 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b4f13 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4f19 51                       push ecx
010b4f1a 52                       push edx
010b4f1b 57                       push edi
010b4f1c ff1560104000             call dword ptr [0x401060]
010b4f22 83c40c                   add esp, 0xc
010b4f25 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b4f2d 7429                     je 0x10b4f58
010b4f2f 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b4f32 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b4f35 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b4f38 50                       push eax
010b4f39 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b4f3c 51                       push ecx
010b4f3d 52                       push edx
010b4f3e 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b4f44 50                       push eax
010b4f45 8d559c                   lea edx, [ebp - 0x64]
010b4f48 51                       push ecx
010b4f49 8d45ac                   lea eax, [ebp - 0x54]
010b4f4c 52                       push edx
010b4f4d 50                       push eax
010b4f4e e86d250200               call 0x10d74c0
010b4f53 e90a010000               jmp 0x10b5062
010b4f58 a1b4901801               mov eax, dword ptr [0x11890b4]
010b4f5d 85c0                     test eax, eax
010b4f5f 7515                     jne 0x10b4f76
010b4f61 68b4901801               push 0x11890b4
010b4f66 687c044300               push 0x43047c
010b4f6b ff1518124000             call dword ptr [0x401218]
010b4f71 a1b4901801               mov eax, dword ptr [0x11890b4]
010b4f76 8b08                     mov ecx, dword ptr [eax]
010b4f78 50                       push eax
010b4f79 ff9148030000             call dword ptr [ecx + 0x348]
010b4f7f 8d9520ffffff             lea edx, [ebp - 0xe0]
010b4f85 50                       push eax
010b4f86 52                       push edx
010b4f87 ff15e4104000             call dword ptr [0x4010e4]
010b4f8d 8b08                     mov ecx, dword ptr [eax]
010b4f8f 8d951cffffff             lea edx, [ebp - 0xe4]
010b4f95 52                       push edx
010b4f96 6a12                     push 0x12
010b4f98 50                       push eax
010b4f99 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b4f9f ff5140                   call dword ptr [ecx + 0x40]
010b4fa2 85c0                     test eax, eax
010b4fa4 dbe2                     fnclex 
010b4fa6 7d15                     jge 0x10b4fbd
010b4fa8 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b4fae 6a40                     push 0x40
010b4fb0 6868214500               push 0x452168
010b4fb5 51                       push ecx
010b4fb6 50                       push eax
010b4fb7 ff15a0104000             call dword ptr [0x4010a0]
010b4fbd 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b4fc3 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b4fc9 51                       push ecx
010b4fca 50                       push eax
010b4fcb 8b10                     mov edx, dword ptr [eax]
010b4fcd 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b4fd3 ff5250                   call dword ptr [edx + 0x50]
010b4fd6 85c0                     test eax, eax
010b4fd8 dbe2                     fnclex 
010b4fda 7d15                     jge 0x10b4ff1
010b4fdc 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b4fe2 6a50                     push 0x50
010b4fe4 68f0074500               push 0x4507f0
010b4fe9 52                       push edx
010b4fea 50                       push eax
010b4feb ff15a0104000             call dword ptr [0x4010a0]
010b4ff1 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b4ff7 50                       push eax
010b4ff8 6888854500               push 0x458588
010b4ffd ff1544114000             call dword ptr [0x401144]
010b5003 f7d8                     neg eax
010b5005 1bc0                     sbb eax, eax
010b5007 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b500d 40                       inc eax
010b500e f7d8                     neg eax
010b5010 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b5016 ff15ec124000             call dword ptr [0x4012ec]
010b501c 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b5022 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5028 51                       push ecx
010b5029 52                       push edx
010b502a 57                       push edi
010b502b ff1560104000             call dword ptr [0x401060]
010b5031 83c40c                   add esp, 0xc
010b5034 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b503c 7424                     je 0x10b5062
010b503e 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b5041 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b5044 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b5047 50                       push eax
010b5048 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b504b 51                       push ecx
010b504c 52                       push edx
010b504d 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b5053 50                       push eax
010b5054 8d559c                   lea edx, [ebp - 0x64]
010b5057 51                       push ecx
010b5058 8d45ac                   lea eax, [ebp - 0x54]
010b505b 52                       push edx
010b505c 50                       push eax
010b505d e82e220400               call 0x10f7290
010b5062 dd0550144000             fld qword ptr [0x401450]
010b5068 d9fa                     fsqrt 
010b506a 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b506d 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b5073 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b507d 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b5083 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b5089 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b508f 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b5095 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b509b ffd6                     call esi
010b509d 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b50a3 50                       push eax
010b50a4 8d950cffffff             lea edx, [ebp - 0xf4]
010b50aa 51                       push ecx
010b50ab 52                       push edx
010b50ac ffd3                     call ebx
010b50ae 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b50b1 50                       push eax
010b50b2 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b50b8 ffd6                     call esi
010b50ba 50                       push eax
010b50bb 8d856cfeffff             lea eax, [ebp - 0x194]
010b50c1 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b50c7 50                       push eax
010b50c8 51                       push ecx
010b50c9 ffd3                     call ebx
010b50cb 8d95ecfeffff             lea edx, [ebp - 0x114]
010b50d1 50                       push eax
010b50d2 52                       push edx
010b50d3 ff1570124000             call dword ptr [0x401270]
010b50d9 50                       push eax
010b50da ff154c124000             call dword ptr [0x40124c]
010b50e0 d9fa                     fsqrt 
010b50e2 8d853cfeffff             lea eax, [ebp - 0x1c4]
010b50e8 8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010b50ee 50                       push eax
010b50ef c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b50f9 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b5103 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b5109 51                       push ecx
010b510a 8d559c                   lea edx, [ebp - 0x64]
010b510d dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b5113 e930420000               jmp 0x10b9348
010b5118 66833d1684180100         cmp word ptr [0x1188416], 0
010b5120 0f8439100000             je 0x10b615f
010b5126 a1b4901801               mov eax, dword ptr [0x11890b4]
010b512b 85c0                     test eax, eax
010b512d 7515                     jne 0x10b5144
010b512f 68b4901801               push 0x11890b4
010b5134 687c044300               push 0x43047c
010b5139 ff1518124000             call dword ptr [0x401218]
010b513f a1b4901801               mov eax, dword ptr [0x11890b4]
010b5144 8b10                     mov edx, dword ptr [eax]
010b5146 50                       push eax
010b5147 ff9234030000             call dword ptr [edx + 0x334]
010b514d 50                       push eax
010b514e 8d8520ffffff             lea eax, [ebp - 0xe0]
010b5154 50                       push eax
010b5155 ff15e4104000             call dword ptr [0x4010e4]
010b515b 8b08                     mov ecx, dword ptr [eax]
010b515d 8d951cffffff             lea edx, [ebp - 0xe4]
010b5163 52                       push edx
010b5164 6a0c                     push 0xc
010b5166 50                       push eax
010b5167 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b516d ff5140                   call dword ptr [ecx + 0x40]
010b5170 85c0                     test eax, eax
010b5172 dbe2                     fnclex 
010b5174 7d15                     jge 0x10b518b
010b5176 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b517c 6a40                     push 0x40
010b517e 6868214500               push 0x452168
010b5183 51                       push ecx
010b5184 50                       push eax
010b5185 ff15a0104000             call dword ptr [0x4010a0]
010b518b 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b5191 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5197 51                       push ecx
010b5198 50                       push eax
010b5199 8b10                     mov edx, dword ptr [eax]
010b519b 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b51a1 ff92a0000000             call dword ptr [edx + 0xa0]
010b51a7 85c0                     test eax, eax
010b51a9 dbe2                     fnclex 
010b51ab 7d18                     jge 0x10b51c5
010b51ad 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b51b3 68a0000000               push 0xa0
010b51b8 68dc324500               push 0x4532dc
010b51bd 52                       push edx
010b51be 50                       push eax
010b51bf ff15a0104000             call dword ptr [0x4010a0]
010b51c5 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b51cb 50                       push eax
010b51cc ff1514124000             call dword ptr [0x401214]
010b51d2 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b51d8 8d958cfeffff             lea edx, [ebp - 0x174]
010b51de b9dc791801               mov ecx, 0x11879dc
010b51e3 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b51ed ff1518104000             call dword ptr [0x401018]
010b51f3 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b51f9 ff15ec124000             call dword ptr [0x4012ec]
010b51ff 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b5205 8d9520ffffff             lea edx, [ebp - 0xe0]
010b520b 51                       push ecx
010b520c 52                       push edx
010b520d 57                       push edi
010b520e ff1560104000             call dword ptr [0x401060]
010b5214 a1b4901801               mov eax, dword ptr [0x11890b4]
010b5219 83c40c                   add esp, 0xc
010b521c 85c0                     test eax, eax
010b521e 7515                     jne 0x10b5235
010b5220 68b4901801               push 0x11890b4
010b5225 687c044300               push 0x43047c
010b522a ff1518124000             call dword ptr [0x401218]
010b5230 a1b4901801               mov eax, dword ptr [0x11890b4]
010b5235 8b08                     mov ecx, dword ptr [eax]
010b5237 50                       push eax
010b5238 ff9134030000             call dword ptr [ecx + 0x334]
010b523e 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5244 50                       push eax
010b5245 52                       push edx
010b5246 ff15e4104000             call dword ptr [0x4010e4]
010b524c 8b08                     mov ecx, dword ptr [eax]
010b524e 8d951cffffff             lea edx, [ebp - 0xe4]
010b5254 52                       push edx
010b5255 6a0d                     push 0xd
010b5257 50                       push eax
010b5258 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b525e ff5140                   call dword ptr [ecx + 0x40]
010b5261 85c0                     test eax, eax
010b5263 dbe2                     fnclex 
010b5265 7d15                     jge 0x10b527c
010b5267 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b526d 6a40                     push 0x40
010b526f 6868214500               push 0x452168
010b5274 51                       push ecx
010b5275 50                       push eax
010b5276 ff15a0104000             call dword ptr [0x4010a0]
010b527c 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b5282 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5288 51                       push ecx
010b5289 50                       push eax
010b528a 8b10                     mov edx, dword ptr [eax]
010b528c 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b5292 ff92a0000000             call dword ptr [edx + 0xa0]
010b5298 85c0                     test eax, eax
010b529a dbe2                     fnclex 
010b529c 7d18                     jge 0x10b52b6
010b529e 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b52a4 68a0000000               push 0xa0
010b52a9 68dc324500               push 0x4532dc
010b52ae 52                       push edx
010b52af 50                       push eax
010b52b0 ff15a0104000             call dword ptr [0x4010a0]
010b52b6 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b52bc 50                       push eax
010b52bd ff1514124000             call dword ptr [0x401214]
010b52c3 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b52c9 8d958cfeffff             lea edx, [ebp - 0x174]
010b52cf 8d4dac                   lea ecx, [ebp - 0x54]
010b52d2 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b52dc ff1518104000             call dword ptr [0x401018]
010b52e2 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b52e8 ff15ec124000             call dword ptr [0x4012ec]
010b52ee 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b52f4 8d9520ffffff             lea edx, [ebp - 0xe0]
010b52fa 51                       push ecx
010b52fb 52                       push edx
010b52fc 57                       push edi
010b52fd ff1560104000             call dword ptr [0x401060]
010b5303 a1b4901801               mov eax, dword ptr [0x11890b4]
010b5308 83c40c                   add esp, 0xc
010b530b 85c0                     test eax, eax
010b530d 7515                     jne 0x10b5324
010b530f 68b4901801               push 0x11890b4
010b5314 687c044300               push 0x43047c
010b5319 ff1518124000             call dword ptr [0x401218]
010b531f a1b4901801               mov eax, dword ptr [0x11890b4]
010b5324 8b08                     mov ecx, dword ptr [eax]
010b5326 50                       push eax
010b5327 ff9134030000             call dword ptr [ecx + 0x334]
010b532d 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5333 50                       push eax
010b5334 52                       push edx
010b5335 ff15e4104000             call dword ptr [0x4010e4]
010b533b 8b08                     mov ecx, dword ptr [eax]
010b533d 8d951cffffff             lea edx, [ebp - 0xe4]
010b5343 52                       push edx
010b5344 6a0e                     push 0xe
010b5346 50                       push eax
010b5347 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b534d ff5140                   call dword ptr [ecx + 0x40]
010b5350 85c0                     test eax, eax
010b5352 dbe2                     fnclex 
010b5354 7d15                     jge 0x10b536b
010b5356 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b535c 6a40                     push 0x40
010b535e 6868214500               push 0x452168
010b5363 51                       push ecx
010b5364 50                       push eax
010b5365 ff15a0104000             call dword ptr [0x4010a0]
010b536b 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b5371 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5377 51                       push ecx
010b5378 50                       push eax
010b5379 8b10                     mov edx, dword ptr [eax]
010b537b 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b5381 ff92a0000000             call dword ptr [edx + 0xa0]
010b5387 85c0                     test eax, eax
010b5389 dbe2                     fnclex 
010b538b 7d18                     jge 0x10b53a5
010b538d 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b5393 68a0000000               push 0xa0
010b5398 68dc324500               push 0x4532dc
010b539d 52                       push edx
010b539e 50                       push eax
010b539f ff15a0104000             call dword ptr [0x4010a0]
010b53a5 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b53ab 50                       push eax
010b53ac ff1514124000             call dword ptr [0x401214]
010b53b2 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b53b8 8d958cfeffff             lea edx, [ebp - 0x174]
010b53be 8d4dc8                   lea ecx, [ebp - 0x38]
010b53c1 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b53cb ff1518104000             call dword ptr [0x401018]
010b53d1 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b53d7 ff15ec124000             call dword ptr [0x4012ec]
010b53dd 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b53e3 8d9520ffffff             lea edx, [ebp - 0xe0]
010b53e9 51                       push ecx
010b53ea 52                       push edx
010b53eb 57                       push edi
010b53ec ff1560104000             call dword ptr [0x401060]
010b53f2 83c40c                   add esp, 0xc
010b53f5 6800c05840               push 0x4058c000
010b53fa 6a00                     push 0
010b53fc 6800002440               push 0x40240000
010b5401 6a00                     push 0
010b5403 ff1548124000             call dword ptr [0x401248]
010b5409 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b540f 8d958cfeffff             lea edx, [ebp - 0x174]
010b5415 b93c781801               mov ecx, 0x118783c
010b541a c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b5424 ff1518104000             call dword ptr [0x401018]
010b542a 6800c05840               push 0x4058c000
010b542f 6a00                     push 0
010b5431 6800002440               push 0x40240000
010b5436 6a00                     push 0
010b5438 ff1548124000             call dword ptr [0x401248]
010b543e dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b5444 8d958cfeffff             lea edx, [ebp - 0x174]
010b544a b9c07b1801               mov ecx, 0x1187bc0
010b544f c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b5459 ff1518104000             call dword ptr [0x401018]
010b545f a1b4901801               mov eax, dword ptr [0x11890b4]
010b5464 85c0                     test eax, eax
010b5466 7515                     jne 0x10b547d
010b5468 68b4901801               push 0x11890b4
010b546d 687c044300               push 0x43047c
010b5472 ff1518124000             call dword ptr [0x401218]
010b5478 a1b4901801               mov eax, dword ptr [0x11890b4]
010b547d 8b08                     mov ecx, dword ptr [eax]
010b547f 50                       push eax
010b5480 ff9148030000             call dword ptr [ecx + 0x348]
010b5486 8d9520ffffff             lea edx, [ebp - 0xe0]
010b548c 50                       push eax
010b548d 52                       push edx
010b548e ff15e4104000             call dword ptr [0x4010e4]
010b5494 8b08                     mov ecx, dword ptr [eax]
010b5496 8d951cffffff             lea edx, [ebp - 0xe4]
010b549c 52                       push edx
010b549d 6a0e                     push 0xe
010b549f 50                       push eax
010b54a0 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b54a6 ff5140                   call dword ptr [ecx + 0x40]
010b54a9 85c0                     test eax, eax
010b54ab dbe2                     fnclex 
010b54ad 7d15                     jge 0x10b54c4
010b54af 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b54b5 6a40                     push 0x40
010b54b7 6868214500               push 0x452168
010b54bc 51                       push ecx
010b54bd 50                       push eax
010b54be ff15a0104000             call dword ptr [0x4010a0]
010b54c4 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b54ca 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b54d0 51                       push ecx
010b54d1 50                       push eax
010b54d2 8b10                     mov edx, dword ptr [eax]
010b54d4 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b54da ff5250                   call dword ptr [edx + 0x50]
010b54dd 85c0                     test eax, eax
010b54df dbe2                     fnclex 
010b54e1 7d15                     jge 0x10b54f8
010b54e3 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b54e9 6a50                     push 0x50
010b54eb 68f0074500               push 0x4507f0
010b54f0 52                       push edx
010b54f1 50                       push eax
010b54f2 ff15a0104000             call dword ptr [0x4010a0]
010b54f8 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b54fe 50                       push eax
010b54ff 68a0224500               push 0x4522a0
010b5504 ff1544114000             call dword ptr [0x401144]
010b550a f7d8                     neg eax
010b550c 1bc0                     sbb eax, eax
010b550e 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5514 40                       inc eax
010b5515 f7d8                     neg eax
010b5517 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b551d ff15ec124000             call dword ptr [0x4012ec]
010b5523 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b5529 8d9520ffffff             lea edx, [ebp - 0xe0]
010b552f 51                       push ecx
010b5530 52                       push edx
010b5531 57                       push edi
010b5532 ff1560104000             call dword ptr [0x401060]
010b5538 83c40c                   add esp, 0xc
010b553b 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b5543 7417                     je 0x10b555c
010b5545 8d45c8                   lea eax, [ebp - 0x38]
010b5548 8d4dac                   lea ecx, [ebp - 0x54]
010b554b 50                       push eax
010b554c 68dc791801               push 0x11879dc
010b5551 51                       push ecx
010b5552 e879a70000               call 0x10bfcd0
010b5557 e9f5010000               jmp 0x10b5751
010b555c a1b4901801               mov eax, dword ptr [0x11890b4]
010b5561 85c0                     test eax, eax
010b5563 7515                     jne 0x10b557a
010b5565 68b4901801               push 0x11890b4
010b556a 687c044300               push 0x43047c
010b556f ff1518124000             call dword ptr [0x401218]
010b5575 a1b4901801               mov eax, dword ptr [0x11890b4]
010b557a 8b10                     mov edx, dword ptr [eax]
010b557c 50                       push eax
010b557d ff9248030000             call dword ptr [edx + 0x348]
010b5583 50                       push eax
010b5584 8d8520ffffff             lea eax, [ebp - 0xe0]
010b558a 50                       push eax
010b558b ff15e4104000             call dword ptr [0x4010e4]
010b5591 8b08                     mov ecx, dword ptr [eax]
010b5593 8d951cffffff             lea edx, [ebp - 0xe4]
010b5599 52                       push edx
010b559a 6a0e                     push 0xe
010b559c 50                       push eax
010b559d 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b55a3 ff5140                   call dword ptr [ecx + 0x40]
010b55a6 85c0                     test eax, eax
010b55a8 dbe2                     fnclex 
010b55aa 7d15                     jge 0x10b55c1
010b55ac 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b55b2 6a40                     push 0x40
010b55b4 6868214500               push 0x452168
010b55b9 51                       push ecx
010b55ba 50                       push eax
010b55bb ff15a0104000             call dword ptr [0x4010a0]
010b55c1 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b55c7 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b55cd 51                       push ecx
010b55ce 50                       push eax
010b55cf 8b10                     mov edx, dword ptr [eax]
010b55d1 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b55d7 ff5250                   call dword ptr [edx + 0x50]
010b55da 85c0                     test eax, eax
010b55dc dbe2                     fnclex 
010b55de 7d15                     jge 0x10b55f5
010b55e0 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b55e6 6a50                     push 0x50
010b55e8 68f0074500               push 0x4507f0
010b55ed 52                       push edx
010b55ee 50                       push eax
010b55ef ff15a0104000             call dword ptr [0x4010a0]
010b55f5 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b55fb 50                       push eax
010b55fc 68ec864500               push 0x4586ec
010b5601 ff1544114000             call dword ptr [0x401144]
010b5607 f7d8                     neg eax
010b5609 1bc0                     sbb eax, eax
010b560b 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5611 40                       inc eax
010b5612 f7d8                     neg eax
010b5614 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b561a ff15ec124000             call dword ptr [0x4012ec]
010b5620 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b5626 8d9520ffffff             lea edx, [ebp - 0xe0]
010b562c 51                       push ecx
010b562d 52                       push edx
010b562e 57                       push edi
010b562f ff1560104000             call dword ptr [0x401060]
010b5635 83c40c                   add esp, 0xc
010b5638 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b5640 7417                     je 0x10b5659
010b5642 8d45c8                   lea eax, [ebp - 0x38]
010b5645 8d4dac                   lea ecx, [ebp - 0x54]
010b5648 50                       push eax
010b5649 68dc791801               push 0x11879dc
010b564e 51                       push ecx
010b564f e8fcae0000               call 0x10c0550
010b5654 e9f8000000               jmp 0x10b5751
010b5659 a1b4901801               mov eax, dword ptr [0x11890b4]
010b565e 85c0                     test eax, eax
010b5660 7515                     jne 0x10b5677
010b5662 68b4901801               push 0x11890b4
010b5667 687c044300               push 0x43047c
010b566c ff1518124000             call dword ptr [0x401218]
010b5672 a1b4901801               mov eax, dword ptr [0x11890b4]
010b5677 8b10                     mov edx, dword ptr [eax]
010b5679 50                       push eax
010b567a ff9248030000             call dword ptr [edx + 0x348]
010b5680 50                       push eax
010b5681 8d8520ffffff             lea eax, [ebp - 0xe0]
010b5687 50                       push eax
010b5688 ff15e4104000             call dword ptr [0x4010e4]
010b568e 8b08                     mov ecx, dword ptr [eax]
010b5690 8d951cffffff             lea edx, [ebp - 0xe4]
010b5696 52                       push edx
010b5697 6a0e                     push 0xe
010b5699 50                       push eax
010b569a 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b56a0 ff5140                   call dword ptr [ecx + 0x40]
010b56a3 85c0                     test eax, eax
010b56a5 dbe2                     fnclex 
010b56a7 7d15                     jge 0x10b56be
010b56a9 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b56af 6a40                     push 0x40
010b56b1 6868214500               push 0x452168
010b56b6 51                       push ecx
010b56b7 50                       push eax
010b56b8 ff15a0104000             call dword ptr [0x4010a0]
010b56be 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b56c4 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b56ca 51                       push ecx
010b56cb 50                       push eax
010b56cc 8b10                     mov edx, dword ptr [eax]
010b56ce 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b56d4 ff5250                   call dword ptr [edx + 0x50]
010b56d7 85c0                     test eax, eax
010b56d9 dbe2                     fnclex 
010b56db 7d15                     jge 0x10b56f2
010b56dd 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b56e3 6a50                     push 0x50
010b56e5 68f0074500               push 0x4507f0
010b56ea 52                       push edx
010b56eb 50                       push eax
010b56ec ff15a0104000             call dword ptr [0x4010a0]
010b56f2 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b56f8 50                       push eax
010b56f9 6888854500               push 0x458588
010b56fe ff1544114000             call dword ptr [0x401144]
010b5704 f7d8                     neg eax
010b5706 1bc0                     sbb eax, eax
010b5708 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b570e 40                       inc eax
010b570f f7d8                     neg eax
010b5711 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b5717 ff15ec124000             call dword ptr [0x4012ec]
010b571d 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b5723 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5729 51                       push ecx
010b572a 52                       push edx
010b572b 57                       push edi
010b572c ff1560104000             call dword ptr [0x401060]
010b5732 83c40c                   add esp, 0xc
010b5735 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b573d 7412                     je 0x10b5751
010b573f 8d45c8                   lea eax, [ebp - 0x38]
010b5742 8d4dac                   lea ecx, [ebp - 0x54]
010b5745 50                       push eax
010b5746 68dc791801               push 0x11879dc
010b574b 51                       push ecx
010b574c e88ffe0300               call 0x10f55e0
010b5751 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b5754 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b575a ffd6                     call esi
010b575c 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b575f 50                       push eax
010b5760 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b5766 ffd6                     call esi
010b5768 50                       push eax
010b5769 8d950cffffff             lea edx, [ebp - 0xf4]
010b576f 683c781801               push 0x118783c
010b5774 52                       push edx
010b5775 ff15a0114000             call dword ptr [0x4011a0]
010b577b 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b577e 50                       push eax
010b577f 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b5785 ffd6                     call esi
010b5787 50                       push eax
010b5788 8d85fcfeffff             lea eax, [ebp - 0x104]
010b578e 68c07b1801               push 0x1187bc0
010b5793 50                       push eax
010b5794 ff15a0114000             call dword ptr [0x4011a0]
010b579a 8d8decfeffff             lea ecx, [ebp - 0x114]
010b57a0 50                       push eax
010b57a1 51                       push ecx
010b57a2 ff1570124000             call dword ptr [0x401270]
010b57a8 50                       push eax
010b57a9 683c781801               push 0x118783c
010b57ae 8d95dcfeffff             lea edx, [ebp - 0x124]
010b57b4 683c781801               push 0x118783c
010b57b9 52                       push edx
010b57ba ff15a0114000             call dword ptr [0x4011a0]
010b57c0 50                       push eax
010b57c1 68c07b1801               push 0x1187bc0
010b57c6 8d85ccfeffff             lea eax, [ebp - 0x134]
010b57cc 68c07b1801               push 0x1187bc0
010b57d1 50                       push eax
010b57d2 ff15a0114000             call dword ptr [0x4011a0]
010b57d8 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010b57de 50                       push eax
010b57df 51                       push ecx
010b57e0 ff1570124000             call dword ptr [0x401270]
010b57e6 8d95acfeffff             lea edx, [ebp - 0x154]
010b57ec 50                       push eax
010b57ed 52                       push edx
010b57ee ff15c0114000             call dword ptr [0x4011c0]
010b57f4 50                       push eax
010b57f5 8d859cfeffff             lea eax, [ebp - 0x164]
010b57fb 50                       push eax
010b57fc ff1504104000             call dword ptr [0x401004]
010b5802 8b4d30                   mov ecx, dword ptr [ebp + 0x30]
010b5805 8bd0                     mov edx, eax
010b5807 ff1520114000             call dword ptr [0x401120]
010b580d 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010b5813 8d95ecfeffff             lea edx, [ebp - 0x114]
010b5819 51                       push ecx
010b581a 52                       push edx
010b581b 57                       push edi
010b581c ff1548104000             call dword ptr [0x401048]
010b5822 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b5825 83c40c                   add esp, 0xc
010b5828 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b582e ffd6                     call esi
010b5830 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b5833 50                       push eax
010b5834 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b583a ffd6                     call esi
010b583c 50                       push eax
010b583d 8d850cffffff             lea eax, [ebp - 0xf4]
010b5843 683c781801               push 0x118783c
010b5848 50                       push eax
010b5849 ff15a0114000             call dword ptr [0x4011a0]
010b584f 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b5852 50                       push eax
010b5853 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b5859 ffd6                     call esi
010b585b 50                       push eax
010b585c 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b5862 68c07b1801               push 0x1187bc0
010b5867 51                       push ecx
010b5868 ff15a0114000             call dword ptr [0x4011a0]
010b586e 50                       push eax
010b586f 8d95ecfeffff             lea edx, [ebp - 0x114]
010b5875 52                       push edx
010b5876 ff1504104000             call dword ptr [0x401004]
010b587c 50                       push eax
010b587d 683c781801               push 0x118783c
010b5882 8d85dcfeffff             lea eax, [ebp - 0x124]
010b5888 683c781801               push 0x118783c
010b588d 50                       push eax
010b588e ff15a0114000             call dword ptr [0x4011a0]
010b5894 50                       push eax
010b5895 68c07b1801               push 0x1187bc0
010b589a 8d8dccfeffff             lea ecx, [ebp - 0x134]
010b58a0 68c07b1801               push 0x1187bc0
010b58a5 51                       push ecx
010b58a6 ff15a0114000             call dword ptr [0x4011a0]
010b58ac 8d95bcfeffff             lea edx, [ebp - 0x144]
010b58b2 50                       push eax
010b58b3 52                       push edx
010b58b4 ff1570124000             call dword ptr [0x401270]
010b58ba 50                       push eax
010b58bb 8d85acfeffff             lea eax, [ebp - 0x154]
010b58c1 50                       push eax
010b58c2 ff15c0114000             call dword ptr [0x4011c0]
010b58c8 8d8d9cfeffff             lea ecx, [ebp - 0x164]
010b58ce 50                       push eax
010b58cf 51                       push ecx
010b58d0 ff1504104000             call dword ptr [0x401004]
010b58d6 8b4d34                   mov ecx, dword ptr [ebp + 0x34]
010b58d9 8bd0                     mov edx, eax
010b58db ff1520114000             call dword ptr [0x401120]
010b58e1 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010b58e7 ff1524104000             call dword ptr [0x401024]
010b58ed dd0550144000             fld qword ptr [0x401450]
010b58f3 d9fa                     fsqrt 
010b58f5 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b58f8 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b58fe c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b5908 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b590e 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b5914 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b591a 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b5920 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b5926 ffd6                     call esi
010b5928 50                       push eax
010b5929 8d958cfeffff             lea edx, [ebp - 0x174]
010b592f 8d850cffffff             lea eax, [ebp - 0xf4]
010b5935 52                       push edx
010b5936 50                       push eax
010b5937 ffd3                     call ebx
010b5939 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b593c 50                       push eax
010b593d 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b5943 ffd6                     call esi
010b5945 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b594b 50                       push eax
010b594c 8d95fcfeffff             lea edx, [ebp - 0x104]
010b5952 51                       push ecx
010b5953 52                       push edx
010b5954 ffd3                     call ebx
010b5956 50                       push eax
010b5957 8d85ecfeffff             lea eax, [ebp - 0x114]
010b595d 50                       push eax
010b595e ff1570124000             call dword ptr [0x401270]
010b5964 50                       push eax
010b5965 ff154c124000             call dword ptr [0x40124c]
010b596b d9fa                     fsqrt 
010b596d 8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
010b5973 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b5979 51                       push ecx
010b597a 8d45ac                   lea eax, [ebp - 0x54]
010b597d 52                       push edx
010b597e 8d8ddcfeffff             lea ecx, [ebp - 0x124]
010b5984 50                       push eax
010b5985 51                       push ecx
010b5986 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b5990 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b599a 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b59a0 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b59a6 ff15c0114000             call dword ptr [0x4011c0]
010b59ac 50                       push eax
010b59ad 8d95ccfeffff             lea edx, [ebp - 0x134]
010b59b3 52                       push edx
010b59b4 ff15a0114000             call dword ptr [0x4011a0]
010b59ba 50                       push eax
010b59bb 8d852cfeffff             lea eax, [ebp - 0x1d4]
010b59c1 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010b59c7 50                       push eax
010b59c8 51                       push ecx
010b59c9 ff15c0114000             call dword ptr [0x4011c0]
010b59cf 8bd0                     mov edx, eax
010b59d1 a13c871801               mov eax, dword ptr [0x118873c]
010b59d6 8d4830                   lea ecx, [eax + 0x30]
010b59d9 ff1518104000             call dword ptr [0x401018]
010b59df 8d8decfeffff             lea ecx, [ebp - 0x114]
010b59e5 ff1524104000             call dword ptr [0x401024]
010b59eb 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b59ee 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b59f4 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b59fa 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b5a00 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b5a06 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b5a0c ffd6                     call esi
010b5a0e 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b5a14 50                       push eax
010b5a15 8d950cffffff             lea edx, [ebp - 0xf4]
010b5a1b 51                       push ecx
010b5a1c 52                       push edx
010b5a1d ffd3                     call ebx
010b5a1f 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b5a22 50                       push eax
010b5a23 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b5a29 ffd6                     call esi
010b5a2b 50                       push eax
010b5a2c 8d856cfeffff             lea eax, [ebp - 0x194]
010b5a32 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b5a38 50                       push eax
010b5a39 51                       push ecx
010b5a3a ffd3                     call ebx
010b5a3c 8d95ecfeffff             lea edx, [ebp - 0x114]
010b5a42 50                       push eax
010b5a43 52                       push edx
010b5a44 ff1570124000             call dword ptr [0x401270]
010b5a4a 50                       push eax
010b5a4b ff154c124000             call dword ptr [0x40124c]
010b5a51 d9fa                     fsqrt 
010b5a53 a120871801               mov eax, dword ptr [0x1188720]
010b5a58 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b5a5e c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b5a68 8d4830                   lea ecx, [eax + 0x30]
010b5a6b dd0550144000             fld qword ptr [0x401450]
010b5a71 d9fa                     fsqrt 
010b5a73 d8c9                     fmul st(1)
010b5a75 833d0070180100           cmp dword ptr [0x1187000], 0
010b5a7c 7508                     jne 0x10b5a86
010b5a7e dc35b0134000             fdiv qword ptr [0x4013b0]
010b5a84 eb11                     jmp 0x10b5a97
010b5a86 ff35b4134000             push dword ptr [0x4013b4]
010b5a8c ff35b0134000             push dword ptr [0x4013b0]
010b5a92 e80d1736ff               call 0x4171a4
010b5a97 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b5a9d ddd8                     fstp st(0)
010b5a9f ff1518104000             call dword ptr [0x401018]
010b5aa5 8d8decfeffff             lea ecx, [ebp - 0x114]
010b5aab ff1524104000             call dword ptr [0x401024]
010b5ab1 a1b4901801               mov eax, dword ptr [0x11890b4]
010b5ab6 85c0                     test eax, eax
010b5ab8 7515                     jne 0x10b5acf
010b5aba 68b4901801               push 0x11890b4
010b5abf 687c044300               push 0x43047c
010b5ac4 ff1518124000             call dword ptr [0x401218]
010b5aca a1b4901801               mov eax, dword ptr [0x11890b4]
010b5acf 8b08                     mov ecx, dword ptr [eax]
010b5ad1 50                       push eax
010b5ad2 ff9134030000             call dword ptr [ecx + 0x334]
010b5ad8 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5ade 50                       push eax
010b5adf 52                       push edx
010b5ae0 ff15e4104000             call dword ptr [0x4010e4]
010b5ae6 8b08                     mov ecx, dword ptr [eax]
010b5ae8 8d951cffffff             lea edx, [ebp - 0xe4]
010b5aee 52                       push edx
010b5aef 6a10                     push 0x10
010b5af1 50                       push eax
010b5af2 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b5af8 ff5140                   call dword ptr [ecx + 0x40]
010b5afb 85c0                     test eax, eax
010b5afd dbe2                     fnclex 
010b5aff 7d15                     jge 0x10b5b16
010b5b01 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b5b07 6a40                     push 0x40
010b5b09 6868214500               push 0x452168
010b5b0e 51                       push ecx
010b5b0f 50                       push eax
010b5b10 ff15a0104000             call dword ptr [0x4010a0]
010b5b16 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b5b1c 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5b22 51                       push ecx
010b5b23 50                       push eax
010b5b24 8b10                     mov edx, dword ptr [eax]
010b5b26 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b5b2c ff92a0000000             call dword ptr [edx + 0xa0]
010b5b32 85c0                     test eax, eax
010b5b34 dbe2                     fnclex 
010b5b36 7d18                     jge 0x10b5b50
010b5b38 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b5b3e 68a0000000               push 0xa0
010b5b43 68dc324500               push 0x4532dc
010b5b48 52                       push edx
010b5b49 50                       push eax
010b5b4a ff15a0104000             call dword ptr [0x4010a0]
010b5b50 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b5b56 50                       push eax
010b5b57 ff1514124000             call dword ptr [0x401214]
010b5b5d dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b5b63 8d958cfeffff             lea edx, [ebp - 0x174]
010b5b69 8d4dac                   lea ecx, [ebp - 0x54]
010b5b6c c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b5b76 ff1518104000             call dword ptr [0x401018]
010b5b7c 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5b82 ff15ec124000             call dword ptr [0x4012ec]
010b5b88 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b5b8e 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5b94 51                       push ecx
010b5b95 52                       push edx
010b5b96 57                       push edi
010b5b97 ff1560104000             call dword ptr [0x401060]
010b5b9d a1b4901801               mov eax, dword ptr [0x11890b4]
010b5ba2 83c40c                   add esp, 0xc
010b5ba5 85c0                     test eax, eax
010b5ba7 7515                     jne 0x10b5bbe
010b5ba9 68b4901801               push 0x11890b4
010b5bae 687c044300               push 0x43047c
010b5bb3 ff1518124000             call dword ptr [0x401218]
010b5bb9 a1b4901801               mov eax, dword ptr [0x11890b4]
010b5bbe 8b08                     mov ecx, dword ptr [eax]
010b5bc0 50                       push eax
010b5bc1 ff9134030000             call dword ptr [ecx + 0x334]
010b5bc7 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5bcd 50                       push eax
010b5bce 52                       push edx
010b5bcf ff15e4104000             call dword ptr [0x4010e4]
010b5bd5 8b08                     mov ecx, dword ptr [eax]
010b5bd7 8d951cffffff             lea edx, [ebp - 0xe4]
010b5bdd 52                       push edx
010b5bde 6a11                     push 0x11
010b5be0 50                       push eax
010b5be1 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b5be7 ff5140                   call dword ptr [ecx + 0x40]
010b5bea 85c0                     test eax, eax
010b5bec dbe2                     fnclex 
010b5bee 7d15                     jge 0x10b5c05
010b5bf0 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b5bf6 6a40                     push 0x40
010b5bf8 6868214500               push 0x452168
010b5bfd 51                       push ecx
010b5bfe 50                       push eax
010b5bff ff15a0104000             call dword ptr [0x4010a0]
010b5c05 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b5c0b 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5c11 51                       push ecx
010b5c12 50                       push eax
010b5c13 8b10                     mov edx, dword ptr [eax]
010b5c15 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b5c1b ff92a0000000             call dword ptr [edx + 0xa0]
010b5c21 85c0                     test eax, eax
010b5c23 dbe2                     fnclex 
010b5c25 7d18                     jge 0x10b5c3f
010b5c27 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b5c2d 68a0000000               push 0xa0
010b5c32 68dc324500               push 0x4532dc
010b5c37 52                       push edx
010b5c38 50                       push eax
010b5c39 ff15a0104000             call dword ptr [0x4010a0]
010b5c3f 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b5c45 50                       push eax
010b5c46 ff1514124000             call dword ptr [0x401214]
010b5c4c dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b5c52 8d958cfeffff             lea edx, [ebp - 0x174]
010b5c58 8d4d9c                   lea ecx, [ebp - 0x64]
010b5c5b c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b5c65 ff1518104000             call dword ptr [0x401018]
010b5c6b 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5c71 ff15ec124000             call dword ptr [0x4012ec]
010b5c77 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b5c7d 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5c83 51                       push ecx
010b5c84 52                       push edx
010b5c85 57                       push edi
010b5c86 ff1560104000             call dword ptr [0x401060]
010b5c8c a1b4901801               mov eax, dword ptr [0x11890b4]
010b5c91 83c40c                   add esp, 0xc
010b5c94 85c0                     test eax, eax
010b5c96 7515                     jne 0x10b5cad
010b5c98 68b4901801               push 0x11890b4
010b5c9d 687c044300               push 0x43047c
010b5ca2 ff1518124000             call dword ptr [0x401218]
010b5ca8 a1b4901801               mov eax, dword ptr [0x11890b4]
010b5cad 8b08                     mov ecx, dword ptr [eax]
010b5caf 50                       push eax
010b5cb0 ff9134030000             call dword ptr [ecx + 0x334]
010b5cb6 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5cbc 50                       push eax
010b5cbd 52                       push edx
010b5cbe ff15e4104000             call dword ptr [0x4010e4]
010b5cc4 8b08                     mov ecx, dword ptr [eax]
010b5cc6 8d951cffffff             lea edx, [ebp - 0xe4]
010b5ccc 52                       push edx
010b5ccd 6a12                     push 0x12
010b5ccf 50                       push eax
010b5cd0 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b5cd6 ff5140                   call dword ptr [ecx + 0x40]
010b5cd9 85c0                     test eax, eax
010b5cdb dbe2                     fnclex 
010b5cdd 7d15                     jge 0x10b5cf4
010b5cdf 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b5ce5 6a40                     push 0x40
010b5ce7 6868214500               push 0x452168
010b5cec 51                       push ecx
010b5ced 50                       push eax
010b5cee ff15a0104000             call dword ptr [0x4010a0]
010b5cf4 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b5cfa 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5d00 51                       push ecx
010b5d01 50                       push eax
010b5d02 8b10                     mov edx, dword ptr [eax]
010b5d04 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b5d0a ff92a0000000             call dword ptr [edx + 0xa0]
010b5d10 85c0                     test eax, eax
010b5d12 dbe2                     fnclex 
010b5d14 7d18                     jge 0x10b5d2e
010b5d16 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b5d1c 68a0000000               push 0xa0
010b5d21 68dc324500               push 0x4532dc
010b5d26 52                       push edx
010b5d27 50                       push eax
010b5d28 ff15a0104000             call dword ptr [0x4010a0]
010b5d2e 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b5d34 50                       push eax
010b5d35 ff1514124000             call dword ptr [0x401214]
010b5d3b dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b5d41 8d958cfeffff             lea edx, [ebp - 0x174]
010b5d47 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b5d4d c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b5d57 ff1518104000             call dword ptr [0x401018]
010b5d5d 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5d63 ff15ec124000             call dword ptr [0x4012ec]
010b5d69 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b5d6f 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5d75 51                       push ecx
010b5d76 52                       push edx
010b5d77 57                       push edi
010b5d78 ff1560104000             call dword ptr [0x401060]
010b5d7e a1b4901801               mov eax, dword ptr [0x11890b4]
010b5d83 83c40c                   add esp, 0xc
010b5d86 85c0                     test eax, eax
010b5d88 7515                     jne 0x10b5d9f
010b5d8a 68b4901801               push 0x11890b4
010b5d8f 687c044300               push 0x43047c
010b5d94 ff1518124000             call dword ptr [0x401218]
010b5d9a a1b4901801               mov eax, dword ptr [0x11890b4]
010b5d9f 8b08                     mov ecx, dword ptr [eax]
010b5da1 50                       push eax
010b5da2 ff9148030000             call dword ptr [ecx + 0x348]
010b5da8 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5dae 50                       push eax
010b5daf 52                       push edx
010b5db0 ff15e4104000             call dword ptr [0x4010e4]
010b5db6 8b08                     mov ecx, dword ptr [eax]
010b5db8 8d951cffffff             lea edx, [ebp - 0xe4]
010b5dbe 52                       push edx
010b5dbf 6a12                     push 0x12
010b5dc1 50                       push eax
010b5dc2 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b5dc8 ff5140                   call dword ptr [ecx + 0x40]
010b5dcb 85c0                     test eax, eax
010b5dcd dbe2                     fnclex 
010b5dcf 7d15                     jge 0x10b5de6
010b5dd1 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b5dd7 6a40                     push 0x40
010b5dd9 6868214500               push 0x452168
010b5dde 51                       push ecx
010b5ddf 50                       push eax
010b5de0 ff15a0104000             call dword ptr [0x4010a0]
010b5de6 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b5dec 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5df2 51                       push ecx
010b5df3 50                       push eax
010b5df4 8b10                     mov edx, dword ptr [eax]
010b5df6 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b5dfc ff5250                   call dword ptr [edx + 0x50]
010b5dff 85c0                     test eax, eax
010b5e01 dbe2                     fnclex 
010b5e03 7d15                     jge 0x10b5e1a
010b5e05 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b5e0b 6a50                     push 0x50
010b5e0d 68f0074500               push 0x4507f0
010b5e12 52                       push edx
010b5e13 50                       push eax
010b5e14 ff15a0104000             call dword ptr [0x4010a0]
010b5e1a 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b5e20 50                       push eax
010b5e21 68a0224500               push 0x4522a0
010b5e26 ff1544114000             call dword ptr [0x401144]
010b5e2c f7d8                     neg eax
010b5e2e 1bc0                     sbb eax, eax
010b5e30 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5e36 40                       inc eax
010b5e37 f7d8                     neg eax
010b5e39 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b5e3f ff15ec124000             call dword ptr [0x4012ec]
010b5e45 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b5e4b 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5e51 51                       push ecx
010b5e52 52                       push edx
010b5e53 57                       push edi
010b5e54 ff1560104000             call dword ptr [0x401060]
010b5e5a 83c40c                   add esp, 0xc
010b5e5d 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b5e65 7429                     je 0x10b5e90
010b5e67 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b5e6a 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b5e6d 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b5e70 50                       push eax
010b5e71 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b5e74 51                       push ecx
010b5e75 52                       push edx
010b5e76 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b5e7c 50                       push eax
010b5e7d 8d559c                   lea edx, [ebp - 0x64]
010b5e80 51                       push ecx
010b5e81 8d45ac                   lea eax, [ebp - 0x54]
010b5e84 52                       push edx
010b5e85 50                       push eax
010b5e86 e835120200               call 0x10d70c0
010b5e8b e919020000               jmp 0x10b60a9
010b5e90 a1b4901801               mov eax, dword ptr [0x11890b4]
010b5e95 85c0                     test eax, eax
010b5e97 7515                     jne 0x10b5eae
010b5e99 68b4901801               push 0x11890b4
010b5e9e 687c044300               push 0x43047c
010b5ea3 ff1518124000             call dword ptr [0x401218]
010b5ea9 a1b4901801               mov eax, dword ptr [0x11890b4]
010b5eae 8b08                     mov ecx, dword ptr [eax]
010b5eb0 50                       push eax
010b5eb1 ff9148030000             call dword ptr [ecx + 0x348]
010b5eb7 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5ebd 50                       push eax
010b5ebe 52                       push edx
010b5ebf ff15e4104000             call dword ptr [0x4010e4]
010b5ec5 8b08                     mov ecx, dword ptr [eax]
010b5ec7 8d951cffffff             lea edx, [ebp - 0xe4]
010b5ecd 52                       push edx
010b5ece 6a12                     push 0x12
010b5ed0 50                       push eax
010b5ed1 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b5ed7 ff5140                   call dword ptr [ecx + 0x40]
010b5eda 85c0                     test eax, eax
010b5edc dbe2                     fnclex 
010b5ede 7d15                     jge 0x10b5ef5
010b5ee0 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b5ee6 6a40                     push 0x40
010b5ee8 6868214500               push 0x452168
010b5eed 51                       push ecx
010b5eee 50                       push eax
010b5eef ff15a0104000             call dword ptr [0x4010a0]
010b5ef5 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b5efb 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5f01 51                       push ecx
010b5f02 50                       push eax
010b5f03 8b10                     mov edx, dword ptr [eax]
010b5f05 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b5f0b ff5250                   call dword ptr [edx + 0x50]
010b5f0e 85c0                     test eax, eax
010b5f10 dbe2                     fnclex 
010b5f12 7d15                     jge 0x10b5f29
010b5f14 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b5f1a 6a50                     push 0x50
010b5f1c 68f0074500               push 0x4507f0
010b5f21 52                       push edx
010b5f22 50                       push eax
010b5f23 ff15a0104000             call dword ptr [0x4010a0]
010b5f29 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b5f2f 50                       push eax
010b5f30 68ec864500               push 0x4586ec
010b5f35 ff1544114000             call dword ptr [0x401144]
010b5f3b f7d8                     neg eax
010b5f3d 1bc0                     sbb eax, eax
010b5f3f 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b5f45 40                       inc eax
010b5f46 f7d8                     neg eax
010b5f48 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b5f4e ff15ec124000             call dword ptr [0x4012ec]
010b5f54 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b5f5a 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5f60 51                       push ecx
010b5f61 52                       push edx
010b5f62 57                       push edi
010b5f63 ff1560104000             call dword ptr [0x401060]
010b5f69 83c40c                   add esp, 0xc
010b5f6c 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b5f74 7429                     je 0x10b5f9f
010b5f76 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b5f79 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b5f7c 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b5f7f 50                       push eax
010b5f80 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b5f83 51                       push ecx
010b5f84 52                       push edx
010b5f85 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b5f8b 50                       push eax
010b5f8c 8d559c                   lea edx, [ebp - 0x64]
010b5f8f 51                       push ecx
010b5f90 8d45ac                   lea eax, [ebp - 0x54]
010b5f93 52                       push edx
010b5f94 50                       push eax
010b5f95 e826150200               call 0x10d74c0
010b5f9a e90a010000               jmp 0x10b60a9
010b5f9f a1b4901801               mov eax, dword ptr [0x11890b4]
010b5fa4 85c0                     test eax, eax
010b5fa6 7515                     jne 0x10b5fbd
010b5fa8 68b4901801               push 0x11890b4
010b5fad 687c044300               push 0x43047c
010b5fb2 ff1518124000             call dword ptr [0x401218]
010b5fb8 a1b4901801               mov eax, dword ptr [0x11890b4]
010b5fbd 8b08                     mov ecx, dword ptr [eax]
010b5fbf 50                       push eax
010b5fc0 ff9148030000             call dword ptr [ecx + 0x348]
010b5fc6 8d9520ffffff             lea edx, [ebp - 0xe0]
010b5fcc 50                       push eax
010b5fcd 52                       push edx
010b5fce ff15e4104000             call dword ptr [0x4010e4]
010b5fd4 8b08                     mov ecx, dword ptr [eax]
010b5fd6 8d951cffffff             lea edx, [ebp - 0xe4]
010b5fdc 52                       push edx
010b5fdd 6a12                     push 0x12
010b5fdf 50                       push eax
010b5fe0 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b5fe6 ff5140                   call dword ptr [ecx + 0x40]
010b5fe9 85c0                     test eax, eax
010b5feb dbe2                     fnclex 
010b5fed 7d15                     jge 0x10b6004
010b5fef 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b5ff5 6a40                     push 0x40
010b5ff7 6868214500               push 0x452168
010b5ffc 51                       push ecx
010b5ffd 50                       push eax
010b5ffe ff15a0104000             call dword ptr [0x4010a0]
010b6004 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b600a 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b6010 51                       push ecx
010b6011 50                       push eax
010b6012 8b10                     mov edx, dword ptr [eax]
010b6014 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b601a ff5250                   call dword ptr [edx + 0x50]
010b601d 85c0                     test eax, eax
010b601f dbe2                     fnclex 
010b6021 7d15                     jge 0x10b6038
010b6023 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b6029 6a50                     push 0x50
010b602b 68f0074500               push 0x4507f0
010b6030 52                       push edx
010b6031 50                       push eax
010b6032 ff15a0104000             call dword ptr [0x4010a0]
010b6038 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b603e 50                       push eax
010b603f 6888854500               push 0x458588
010b6044 ff1544114000             call dword ptr [0x401144]
010b604a f7d8                     neg eax
010b604c 1bc0                     sbb eax, eax
010b604e 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b6054 40                       inc eax
010b6055 f7d8                     neg eax
010b6057 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b605d ff15ec124000             call dword ptr [0x4012ec]
010b6063 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b6069 8d9520ffffff             lea edx, [ebp - 0xe0]
010b606f 51                       push ecx
010b6070 52                       push edx
010b6071 57                       push edi
010b6072 ff1560104000             call dword ptr [0x401060]
010b6078 83c40c                   add esp, 0xc
010b607b 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b6083 7424                     je 0x10b60a9
010b6085 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b6088 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b608b 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b608e 50                       push eax
010b608f 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b6092 51                       push ecx
010b6093 52                       push edx
010b6094 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b609a 50                       push eax
010b609b 8d559c                   lea edx, [ebp - 0x64]
010b609e 51                       push ecx
010b609f 8d45ac                   lea eax, [ebp - 0x54]
010b60a2 52                       push edx
010b60a3 50                       push eax
010b60a4 e8e7110400               call 0x10f7290
010b60a9 dd0550144000             fld qword ptr [0x401450]
010b60af d9fa                     fsqrt 
010b60b1 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b60b4 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b60ba c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b60c4 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b60ca 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b60d0 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b60d6 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b60dc dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b60e2 ffd6                     call esi
010b60e4 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b60ea 50                       push eax
010b60eb 8d950cffffff             lea edx, [ebp - 0xf4]
010b60f1 51                       push ecx
010b60f2 52                       push edx
010b60f3 ffd3                     call ebx
010b60f5 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b60f8 50                       push eax
010b60f9 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b60ff ffd6                     call esi
010b6101 50                       push eax
010b6102 8d856cfeffff             lea eax, [ebp - 0x194]
010b6108 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b610e 50                       push eax
010b610f 51                       push ecx
010b6110 ffd3                     call ebx
010b6112 8d95ecfeffff             lea edx, [ebp - 0x114]
010b6118 50                       push eax
010b6119 52                       push edx
010b611a ff1570124000             call dword ptr [0x401270]
010b6120 50                       push eax
010b6121 ff154c124000             call dword ptr [0x40124c]
010b6127 d9fa                     fsqrt 
010b6129 8d853cfeffff             lea eax, [ebp - 0x1c4]
010b612f 8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010b6135 50                       push eax
010b6136 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b6140 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b614a 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b6150 51                       push ecx
010b6151 8d559c                   lea edx, [ebp - 0x64]
010b6154 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b615a e9e9310000               jmp 0x10b9348
010b615f dd0550144000             fld qword ptr [0x401450]
010b6165 d9fa                     fsqrt 
010b6167 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b616a 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b6170 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b617a 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b6180 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b6186 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b618c 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b6192 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b6198 ffd6                     call esi
010b619a 50                       push eax
010b619b 8d958cfeffff             lea edx, [ebp - 0x174]
010b61a1 8d850cffffff             lea eax, [ebp - 0xf4]
010b61a7 52                       push edx
010b61a8 50                       push eax
010b61a9 ffd3                     call ebx
010b61ab 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b61ae 50                       push eax
010b61af 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b61b5 ffd6                     call esi
010b61b7 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b61bd 50                       push eax
010b61be 8d95fcfeffff             lea edx, [ebp - 0x104]
010b61c4 51                       push ecx
010b61c5 52                       push edx
010b61c6 ffd3                     call ebx
010b61c8 50                       push eax
010b61c9 8d85ecfeffff             lea eax, [ebp - 0x114]
010b61cf 50                       push eax
010b61d0 ff1570124000             call dword ptr [0x401270]
010b61d6 50                       push eax
010b61d7 ff154c124000             call dword ptr [0x40124c]
010b61dd d9fa                     fsqrt 
010b61df 8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
010b61e5 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b61eb 51                       push ecx
010b61ec 52                       push edx
010b61ed 8d85dcfeffff             lea eax, [ebp - 0x124]
010b61f3 6850791801               push 0x1187950
010b61f8 50                       push eax
010b61f9 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b6203 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b620d 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b6213 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b6219 ff15c0114000             call dword ptr [0x4011c0]
010b621f 8d8dccfeffff             lea ecx, [ebp - 0x134]
010b6225 50                       push eax
010b6226 51                       push ecx
010b6227 ff15a0114000             call dword ptr [0x4011a0]
010b622d 50                       push eax
010b622e 8d952cfeffff             lea edx, [ebp - 0x1d4]
010b6234 8d85bcfeffff             lea eax, [ebp - 0x144]
010b623a 52                       push edx
010b623b 50                       push eax
010b623c ff15c0114000             call dword ptr [0x4011c0]
010b6242 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010b6248 8bd0                     mov edx, eax
010b624a 83c130                   add ecx, 0x30
010b624d ff1518104000             call dword ptr [0x401018]
010b6253 8d8decfeffff             lea ecx, [ebp - 0x114]
010b6259 ff1524104000             call dword ptr [0x401024]
010b625f 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b6262 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b6268 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b626e 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b6274 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b627a 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b6280 ffd6                     call esi
010b6282 50                       push eax
010b6283 8d958cfeffff             lea edx, [ebp - 0x174]
010b6289 8d850cffffff             lea eax, [ebp - 0xf4]
010b628f 52                       push edx
010b6290 50                       push eax
010b6291 ffd3                     call ebx
010b6293 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b6296 50                       push eax
010b6297 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b629d ffd6                     call esi
010b629f 50                       push eax
010b62a0 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b62a6 8d95fcfeffff             lea edx, [ebp - 0x104]
010b62ac 51                       push ecx
010b62ad 52                       push edx
010b62ae ffd3                     call ebx
010b62b0 50                       push eax
010b62b1 8d85ecfeffff             lea eax, [ebp - 0x114]
010b62b7 50                       push eax
010b62b8 ff1570124000             call dword ptr [0x401270]
010b62be 50                       push eax
010b62bf ff154c124000             call dword ptr [0x40124c]
010b62c5 d9fa                     fsqrt 
010b62c7 8b0d20871801             mov ecx, dword ptr [0x1188720]
010b62cd 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b62d3 83c130                   add ecx, 0x30
010b62d6 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b62e0 dd0550144000             fld qword ptr [0x401450]
010b62e6 d9fa                     fsqrt 
010b62e8 d8c9                     fmul st(1)
010b62ea 833d0070180100           cmp dword ptr [0x1187000], 0
010b62f1 7508                     jne 0x10b62fb
010b62f3 dc35b0134000             fdiv qword ptr [0x4013b0]
010b62f9 eb11                     jmp 0x10b630c
010b62fb ff35b4134000             push dword ptr [0x4013b4]
010b6301 ff35b0134000             push dword ptr [0x4013b0]
010b6307 e8980e36ff               call 0x4171a4
010b630c dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b6312 ddd8                     fstp st(0)
010b6314 ff1518104000             call dword ptr [0x401018]
010b631a 8d8decfeffff             lea ecx, [ebp - 0x114]
010b6320 ff1524104000             call dword ptr [0x401024]
010b6326 a13c871801               mov eax, dword ptr [0x118873c]
010b632b 8d5030                   lea edx, [eax + 0x30]
010b632e 8d4850                   lea ecx, [eax + 0x50]
010b6331 ff158c124000             call dword ptr [0x40128c]
010b6337 a120871801               mov eax, dword ptr [0x1188720]
010b633c 8d5030                   lea edx, [eax + 0x30]
010b633f 8d4850                   lea ecx, [eax + 0x50]
010b6342 ff158c124000             call dword ptr [0x40128c]
010b6348 e910310000               jmp 0x10b945d
010b634d 8b15dc781801             mov edx, dword ptr [0x11878dc]
010b6353 52                       push edx
010b6354 689ccb4500               push 0x45cb9c
010b6359 ff1544114000             call dword ptr [0x401144]
010b635f 85c0                     test eax, eax
010b6361 0f85f6300000             jne 0x10b945d
010b6367 898594feffff             mov dword ptr [ebp - 0x16c], eax
010b636d 8d858cfeffff             lea eax, [ebp - 0x174]
010b6373 685c781801               push 0x118785c
010b6378 50                       push eax
010b6379 c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010b6383 ff1500104000             call dword ptr [0x401000]
010b6389 6685c0                   test ax, ax
010b638c 0f8486000000             je 0x10b6418
010b6392 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b6395 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b639b ffd6                     call esi
010b639d 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b63a0 50                       push eax
010b63a1 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b63a7 ffd6                     call esi
010b63a9 50                       push eax
010b63aa 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010b63b0 685c781801               push 0x118785c
010b63b5 51                       push ecx
010b63b6 ff15c0114000             call dword ptr [0x4011c0]
010b63bc 8d95fcfeffff             lea edx, [ebp - 0x104]
010b63c2 50                       push eax
010b63c3 52                       push edx
010b63c4 ff1504104000             call dword ptr [0x401004]
010b63ca 8b4d30                   mov ecx, dword ptr [ebp + 0x30]
010b63cd 8bd0                     mov edx, eax
010b63cf ff1520114000             call dword ptr [0x401120]
010b63d5 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b63d8 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b63de ffd6                     call esi
010b63e0 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b63e3 50                       push eax
010b63e4 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b63ea ffd6                     call esi
010b63ec 50                       push eax
010b63ed 8d850cffffff             lea eax, [ebp - 0xf4]
010b63f3 685c781801               push 0x118785c
010b63f8 50                       push eax
010b63f9 ff15c0114000             call dword ptr [0x4011c0]
010b63ff 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b6405 50                       push eax
010b6406 51                       push ecx
010b6407 ff1504104000             call dword ptr [0x401004]
010b640d 8b4d34                   mov ecx, dword ptr [ebp + 0x34]
010b6410 8bd0                     mov edx, eax
010b6412 ff1520114000             call dword ptr [0x401120]
010b6418 66833d7675180100         cmp word ptr [0x1187576], 0
010b6420 0f84ae000000             je 0x10b64d4
010b6426 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b6429 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b642f ffd6                     call esi
010b6431 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b6434 50                       push eax
010b6435 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b643b ffd6                     call esi
010b643d 50                       push eax
010b643e 8d950cffffff             lea edx, [ebp - 0xf4]
010b6444 68dc7a1801               push 0x1187adc
010b6449 52                       push edx
010b644a ff15a0114000             call dword ptr [0x4011a0]
010b6450 50                       push eax
010b6451 8d85fcfeffff             lea eax, [ebp - 0x104]
010b6457 687c711801               push 0x118717c
010b645c 50                       push eax
010b645d ff15a0114000             call dword ptr [0x4011a0]
010b6463 8d8decfeffff             lea ecx, [ebp - 0x114]
010b6469 50                       push eax
010b646a 51                       push ecx
010b646b ff1570124000             call dword ptr [0x401270]
010b6471 8b4d30                   mov ecx, dword ptr [ebp + 0x30]
010b6474 8bd0                     mov edx, eax
010b6476 ff1520114000             call dword ptr [0x401120]
010b647c 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b647f 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b6485 ffd6                     call esi
010b6487 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b648a 50                       push eax
010b648b 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b6491 ffd6                     call esi
010b6493 50                       push eax
010b6494 8d950cffffff             lea edx, [ebp - 0xf4]
010b649a 68dc7a1801               push 0x1187adc
010b649f 52                       push edx
010b64a0 ff15a0114000             call dword ptr [0x4011a0]
010b64a6 50                       push eax
010b64a7 8d85fcfeffff             lea eax, [ebp - 0x104]
010b64ad 687c711801               push 0x118717c
010b64b2 50                       push eax
010b64b3 ff15a0114000             call dword ptr [0x4011a0]
010b64b9 8d8decfeffff             lea ecx, [ebp - 0x114]
010b64bf 50                       push eax
010b64c0 51                       push ecx
010b64c1 ff1504104000             call dword ptr [0x401004]
010b64c7 8b4d34                   mov ecx, dword ptr [ebp + 0x34]
010b64ca 8bd0                     mov edx, eax
010b64cc ff1520114000             call dword ptr [0x401120]
010b64d2 eb1f                     jmp 0x10b64f3
010b64d4 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b64d7 8b4538                   mov eax, dword ptr [ebp + 0x38]
010b64da 8b4d34                   mov ecx, dword ptr [ebp + 0x34]
010b64dd 52                       push edx
010b64de 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b64e1 50                       push eax
010b64e2 51                       push ecx
010b64e3 52                       push edx
010b64e4 6854751801               push 0x1187554
010b64e9 6800711801               push 0x1187100
010b64ee e81d650400               call 0x10fca10
010b64f3 66833d1084180100         cmp word ptr [0x1188410], 0
010b64fb 0f85d7250000             jne 0x10b8ad8
010b6501 66833d1284180100         cmp word ptr [0x1188412], 0
010b6509 0f85c9250000             jne 0x10b8ad8
010b650f 66833d1484180100         cmp word ptr [0x1188414], 0
010b6517 0f8428100000             je 0x10b7545
010b651d a1b4901801               mov eax, dword ptr [0x11890b4]
010b6522 85c0                     test eax, eax
010b6524 7515                     jne 0x10b653b
010b6526 68b4901801               push 0x11890b4
010b652b 687c044300               push 0x43047c
010b6530 ff1518124000             call dword ptr [0x401218]
010b6536 a1b4901801               mov eax, dword ptr [0x11890b4]
010b653b 8b08                     mov ecx, dword ptr [eax]
010b653d 50                       push eax
010b653e ff9134030000             call dword ptr [ecx + 0x334]
010b6544 8d9520ffffff             lea edx, [ebp - 0xe0]
010b654a 50                       push eax
010b654b 52                       push edx
010b654c ff15e4104000             call dword ptr [0x4010e4]
010b6552 8b08                     mov ecx, dword ptr [eax]
010b6554 8d951cffffff             lea edx, [ebp - 0xe4]
010b655a 52                       push edx
010b655b 6a0c                     push 0xc
010b655d 50                       push eax
010b655e 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b6564 ff5140                   call dword ptr [ecx + 0x40]
010b6567 85c0                     test eax, eax
010b6569 dbe2                     fnclex 
010b656b 7d15                     jge 0x10b6582
010b656d 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b6573 6a40                     push 0x40
010b6575 6868214500               push 0x452168
010b657a 51                       push ecx
010b657b 50                       push eax
010b657c ff15a0104000             call dword ptr [0x4010a0]
010b6582 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b6588 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b658e 51                       push ecx
010b658f 50                       push eax
010b6590 8b10                     mov edx, dword ptr [eax]
010b6592 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b6598 ff92a0000000             call dword ptr [edx + 0xa0]
010b659e 85c0                     test eax, eax
010b65a0 dbe2                     fnclex 
010b65a2 7d18                     jge 0x10b65bc
010b65a4 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b65aa 68a0000000               push 0xa0
010b65af 68dc324500               push 0x4532dc
010b65b4 52                       push edx
010b65b5 50                       push eax
010b65b6 ff15a0104000             call dword ptr [0x4010a0]
010b65bc 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b65c2 50                       push eax
010b65c3 ff1514124000             call dword ptr [0x401214]
010b65c9 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b65cf 8d958cfeffff             lea edx, [ebp - 0x174]
010b65d5 b9dc791801               mov ecx, 0x11879dc
010b65da c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b65e4 ff1518104000             call dword ptr [0x401018]
010b65ea 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b65f0 ff15ec124000             call dword ptr [0x4012ec]
010b65f6 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b65fc 8d9520ffffff             lea edx, [ebp - 0xe0]
010b6602 51                       push ecx
010b6603 52                       push edx
010b6604 57                       push edi
010b6605 ff1560104000             call dword ptr [0x401060]
010b660b a1b4901801               mov eax, dword ptr [0x11890b4]
010b6610 83c40c                   add esp, 0xc
010b6613 85c0                     test eax, eax
010b6615 7515                     jne 0x10b662c
010b6617 68b4901801               push 0x11890b4
010b661c 687c044300               push 0x43047c
010b6621 ff1518124000             call dword ptr [0x401218]
010b6627 a1b4901801               mov eax, dword ptr [0x11890b4]
010b662c 8b08                     mov ecx, dword ptr [eax]
010b662e 50                       push eax
010b662f ff9134030000             call dword ptr [ecx + 0x334]
010b6635 8d9520ffffff             lea edx, [ebp - 0xe0]
010b663b 50                       push eax
010b663c 52                       push edx
010b663d ff15e4104000             call dword ptr [0x4010e4]
010b6643 8b08                     mov ecx, dword ptr [eax]
010b6645 8d951cffffff             lea edx, [ebp - 0xe4]
010b664b 52                       push edx
010b664c 6a0d                     push 0xd
010b664e 50                       push eax
010b664f 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b6655 ff5140                   call dword ptr [ecx + 0x40]
010b6658 85c0                     test eax, eax
010b665a dbe2                     fnclex 
010b665c 7d15                     jge 0x10b6673
010b665e 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b6664 6a40                     push 0x40
010b6666 6868214500               push 0x452168
010b666b 51                       push ecx
010b666c 50                       push eax
010b666d ff15a0104000             call dword ptr [0x4010a0]
010b6673 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b6679 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b667f 51                       push ecx
010b6680 50                       push eax
010b6681 8b10                     mov edx, dword ptr [eax]
010b6683 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b6689 ff92a0000000             call dword ptr [edx + 0xa0]
010b668f 85c0                     test eax, eax
010b6691 dbe2                     fnclex 
010b6693 7d18                     jge 0x10b66ad
010b6695 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b669b 68a0000000               push 0xa0
010b66a0 68dc324500               push 0x4532dc
010b66a5 52                       push edx
010b66a6 50                       push eax
010b66a7 ff15a0104000             call dword ptr [0x4010a0]
010b66ad 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b66b3 50                       push eax
010b66b4 ff1514124000             call dword ptr [0x401214]
010b66ba dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b66c0 8d958cfeffff             lea edx, [ebp - 0x174]
010b66c6 8d4dac                   lea ecx, [ebp - 0x54]
010b66c9 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b66d3 ff1518104000             call dword ptr [0x401018]
010b66d9 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b66df ff15ec124000             call dword ptr [0x4012ec]
010b66e5 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b66eb 8d9520ffffff             lea edx, [ebp - 0xe0]
010b66f1 51                       push ecx
010b66f2 52                       push edx
010b66f3 57                       push edi
010b66f4 ff1560104000             call dword ptr [0x401060]
010b66fa a1b4901801               mov eax, dword ptr [0x11890b4]
010b66ff 83c40c                   add esp, 0xc
010b6702 85c0                     test eax, eax
010b6704 7515                     jne 0x10b671b
010b6706 68b4901801               push 0x11890b4
010b670b 687c044300               push 0x43047c
010b6710 ff1518124000             call dword ptr [0x401218]
010b6716 a1b4901801               mov eax, dword ptr [0x11890b4]
010b671b 8b08                     mov ecx, dword ptr [eax]
010b671d 50                       push eax
010b671e ff9134030000             call dword ptr [ecx + 0x334]
010b6724 8d9520ffffff             lea edx, [ebp - 0xe0]
010b672a 50                       push eax
010b672b 52                       push edx
010b672c ff15e4104000             call dword ptr [0x4010e4]
010b6732 8b08                     mov ecx, dword ptr [eax]
010b6734 8d951cffffff             lea edx, [ebp - 0xe4]
010b673a 52                       push edx
010b673b 6a0e                     push 0xe
010b673d 50                       push eax
010b673e 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b6744 ff5140                   call dword ptr [ecx + 0x40]
010b6747 85c0                     test eax, eax
010b6749 dbe2                     fnclex 
010b674b 7d15                     jge 0x10b6762
010b674d 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b6753 6a40                     push 0x40
010b6755 6868214500               push 0x452168
010b675a 51                       push ecx
010b675b 50                       push eax
010b675c ff15a0104000             call dword ptr [0x4010a0]
010b6762 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b6768 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b676e 51                       push ecx
010b676f 50                       push eax
010b6770 8b10                     mov edx, dword ptr [eax]
010b6772 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b6778 ff92a0000000             call dword ptr [edx + 0xa0]
010b677e 85c0                     test eax, eax
010b6780 dbe2                     fnclex 
010b6782 7d18                     jge 0x10b679c
010b6784 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b678a 68a0000000               push 0xa0
010b678f 68dc324500               push 0x4532dc
010b6794 52                       push edx
010b6795 50                       push eax
010b6796 ff15a0104000             call dword ptr [0x4010a0]
010b679c 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b67a2 50                       push eax
010b67a3 ff1514124000             call dword ptr [0x401214]
010b67a9 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b67af 8d958cfeffff             lea edx, [ebp - 0x174]
010b67b5 8d4dc8                   lea ecx, [ebp - 0x38]
010b67b8 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b67c2 ff1518104000             call dword ptr [0x401018]
010b67c8 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b67ce ff15ec124000             call dword ptr [0x4012ec]
010b67d4 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b67da 8d9520ffffff             lea edx, [ebp - 0xe0]
010b67e0 51                       push ecx
010b67e1 52                       push edx
010b67e2 57                       push edi
010b67e3 ff1560104000             call dword ptr [0x401060]
010b67e9 dd0550144000             fld qword ptr [0x401450]
010b67ef d9fa                     fsqrt 
010b67f1 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b67f4 83c40c                   add esp, 0xc
010b67f7 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b67fd c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b6807 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b680d 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b6813 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b6819 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b681f dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b6825 ffd6                     call esi
010b6827 50                       push eax
010b6828 8d858cfeffff             lea eax, [ebp - 0x174]
010b682e 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010b6834 50                       push eax
010b6835 51                       push ecx
010b6836 ffd3                     call ebx
010b6838 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b683b 50                       push eax
010b683c 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b6842 ffd6                     call esi
010b6844 50                       push eax
010b6845 8d956cfeffff             lea edx, [ebp - 0x194]
010b684b 8d85fcfeffff             lea eax, [ebp - 0x104]
010b6851 52                       push edx
010b6852 50                       push eax
010b6853 ffd3                     call ebx
010b6855 8d8decfeffff             lea ecx, [ebp - 0x114]
010b685b 50                       push eax
010b685c 51                       push ecx
010b685d ff1570124000             call dword ptr [0x401270]
010b6863 50                       push eax
010b6864 ff154c124000             call dword ptr [0x40124c]
010b686a d9fa                     fsqrt 
010b686c 8d953cfeffff             lea edx, [ebp - 0x1c4]
010b6872 8d854cfeffff             lea eax, [ebp - 0x1b4]
010b6878 52                       push edx
010b6879 50                       push eax
010b687a 8d8ddcfeffff             lea ecx, [ebp - 0x124]
010b6880 68dc791801               push 0x11879dc
010b6885 51                       push ecx
010b6886 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b6890 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b689a 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b68a0 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b68a6 ff15c0114000             call dword ptr [0x4011c0]
010b68ac 8d95ccfeffff             lea edx, [ebp - 0x134]
010b68b2 50                       push eax
010b68b3 52                       push edx
010b68b4 ff15a0114000             call dword ptr [0x4011a0]
010b68ba 50                       push eax
010b68bb 8d852cfeffff             lea eax, [ebp - 0x1d4]
010b68c1 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010b68c7 50                       push eax
010b68c8 51                       push ecx
010b68c9 ff15c0114000             call dword ptr [0x4011c0]
010b68cf 8bd0                     mov edx, eax
010b68d1 a13c871801               mov eax, dword ptr [0x118873c]
010b68d6 8d4830                   lea ecx, [eax + 0x30]
010b68d9 ff1518104000             call dword ptr [0x401018]
010b68df 8d8decfeffff             lea ecx, [ebp - 0x114]
010b68e5 ff1524104000             call dword ptr [0x401024]
010b68eb 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b68f1 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b68f7 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b68fa 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b6900 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b6906 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b690c ffd6                     call esi
010b690e 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b6914 50                       push eax
010b6915 8d950cffffff             lea edx, [ebp - 0xf4]
010b691b 51                       push ecx
010b691c 52                       push edx
010b691d ffd3                     call ebx
010b691f 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b6922 50                       push eax
010b6923 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b6929 ffd6                     call esi
010b692b 50                       push eax
010b692c 8d856cfeffff             lea eax, [ebp - 0x194]
010b6932 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b6938 50                       push eax
010b6939 51                       push ecx
010b693a ffd3                     call ebx
010b693c 8d95ecfeffff             lea edx, [ebp - 0x114]
010b6942 50                       push eax
010b6943 52                       push edx
010b6944 ff1570124000             call dword ptr [0x401270]
010b694a 50                       push eax
010b694b ff154c124000             call dword ptr [0x40124c]
010b6951 d9fa                     fsqrt 
010b6953 a120871801               mov eax, dword ptr [0x1188720]
010b6958 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b695e c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b6968 8d4830                   lea ecx, [eax + 0x30]
010b696b dd0550144000             fld qword ptr [0x401450]
010b6971 d9fa                     fsqrt 
010b6973 d8c9                     fmul st(1)
010b6975 833d0070180100           cmp dword ptr [0x1187000], 0
010b697c 7508                     jne 0x10b6986
010b697e dc35b0134000             fdiv qword ptr [0x4013b0]
010b6984 eb11                     jmp 0x10b6997
010b6986 ff35b4134000             push dword ptr [0x4013b4]
010b698c ff35b0134000             push dword ptr [0x4013b0]
010b6992 e80d0836ff               call 0x4171a4
010b6997 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b699d ddd8                     fstp st(0)
010b699f ff1518104000             call dword ptr [0x401018]
010b69a5 8d8decfeffff             lea ecx, [ebp - 0x114]
010b69ab ff1524104000             call dword ptr [0x401024]
010b69b1 a1b4901801               mov eax, dword ptr [0x11890b4]
010b69b6 85c0                     test eax, eax
010b69b8 7515                     jne 0x10b69cf
010b69ba 68b4901801               push 0x11890b4
010b69bf 687c044300               push 0x43047c
010b69c4 ff1518124000             call dword ptr [0x401218]
010b69ca a1b4901801               mov eax, dword ptr [0x11890b4]
010b69cf 8b08                     mov ecx, dword ptr [eax]
010b69d1 50                       push eax
010b69d2 ff9148030000             call dword ptr [ecx + 0x348]
010b69d8 8d9520ffffff             lea edx, [ebp - 0xe0]
010b69de 50                       push eax
010b69df 52                       push edx
010b69e0 ff15e4104000             call dword ptr [0x4010e4]
010b69e6 8b08                     mov ecx, dword ptr [eax]
010b69e8 8d951cffffff             lea edx, [ebp - 0xe4]
010b69ee 52                       push edx
010b69ef 6a0e                     push 0xe
010b69f1 50                       push eax
010b69f2 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b69f8 ff5140                   call dword ptr [ecx + 0x40]
010b69fb 85c0                     test eax, eax
010b69fd dbe2                     fnclex 
010b69ff 7d15                     jge 0x10b6a16
010b6a01 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b6a07 6a40                     push 0x40
010b6a09 6868214500               push 0x452168
010b6a0e 51                       push ecx
010b6a0f 50                       push eax
010b6a10 ff15a0104000             call dword ptr [0x4010a0]
010b6a16 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b6a1c 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b6a22 51                       push ecx
010b6a23 50                       push eax
010b6a24 8b10                     mov edx, dword ptr [eax]
010b6a26 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b6a2c ff5250                   call dword ptr [edx + 0x50]
010b6a2f 85c0                     test eax, eax
010b6a31 dbe2                     fnclex 
010b6a33 7d15                     jge 0x10b6a4a
010b6a35 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b6a3b 6a50                     push 0x50
010b6a3d 68f0074500               push 0x4507f0
010b6a42 52                       push edx
010b6a43 50                       push eax
010b6a44 ff15a0104000             call dword ptr [0x4010a0]
010b6a4a 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b6a50 50                       push eax
010b6a51 68a0224500               push 0x4522a0
010b6a56 ff1544114000             call dword ptr [0x401144]
010b6a5c f7d8                     neg eax
010b6a5e 1bc0                     sbb eax, eax
010b6a60 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b6a66 40                       inc eax
010b6a67 f7d8                     neg eax
010b6a69 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b6a6f ff15ec124000             call dword ptr [0x4012ec]
010b6a75 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b6a7b 8d9520ffffff             lea edx, [ebp - 0xe0]
010b6a81 51                       push ecx
010b6a82 52                       push edx
010b6a83 57                       push edi
010b6a84 ff1560104000             call dword ptr [0x401060]
010b6a8a 83c40c                   add esp, 0xc
010b6a8d 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b6a95 7427                     je 0x10b6abe
010b6a97 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b6a9a 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b6a9d 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b6aa0 50                       push eax
010b6aa1 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b6aa4 51                       push ecx
010b6aa5 52                       push edx
010b6aa6 8d4dc8                   lea ecx, [ebp - 0x38]
010b6aa9 50                       push eax
010b6aaa 8d55ac                   lea edx, [ebp - 0x54]
010b6aad 51                       push ecx
010b6aae 52                       push edx
010b6aaf 68dc791801               push 0x11879dc
010b6ab4 e807060200               call 0x10d70c0
010b6ab9 e915020000               jmp 0x10b6cd3
010b6abe a1b4901801               mov eax, dword ptr [0x11890b4]
010b6ac3 85c0                     test eax, eax
010b6ac5 7515                     jne 0x10b6adc
010b6ac7 68b4901801               push 0x11890b4
010b6acc 687c044300               push 0x43047c
010b6ad1 ff1518124000             call dword ptr [0x401218]
010b6ad7 a1b4901801               mov eax, dword ptr [0x11890b4]
010b6adc 8b08                     mov ecx, dword ptr [eax]
010b6ade 50                       push eax
010b6adf ff9148030000             call dword ptr [ecx + 0x348]
010b6ae5 8d9520ffffff             lea edx, [ebp - 0xe0]
010b6aeb 50                       push eax
010b6aec 52                       push edx
010b6aed ff15e4104000             call dword ptr [0x4010e4]
010b6af3 8b08                     mov ecx, dword ptr [eax]
010b6af5 8d951cffffff             lea edx, [ebp - 0xe4]
010b6afb 52                       push edx
010b6afc 6a0e                     push 0xe
010b6afe 50                       push eax
010b6aff 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b6b05 ff5140                   call dword ptr [ecx + 0x40]
010b6b08 85c0                     test eax, eax
010b6b0a dbe2                     fnclex 
010b6b0c 7d15                     jge 0x10b6b23
010b6b0e 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b6b14 6a40                     push 0x40
010b6b16 6868214500               push 0x452168
010b6b1b 51                       push ecx
010b6b1c 50                       push eax
010b6b1d ff15a0104000             call dword ptr [0x4010a0]
010b6b23 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b6b29 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b6b2f 51                       push ecx
010b6b30 50                       push eax
010b6b31 8b10                     mov edx, dword ptr [eax]
010b6b33 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b6b39 ff5250                   call dword ptr [edx + 0x50]
010b6b3c 85c0                     test eax, eax
010b6b3e dbe2                     fnclex 
010b6b40 7d15                     jge 0x10b6b57
010b6b42 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b6b48 6a50                     push 0x50
010b6b4a 68f0074500               push 0x4507f0
010b6b4f 52                       push edx
010b6b50 50                       push eax
010b6b51 ff15a0104000             call dword ptr [0x4010a0]
010b6b57 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b6b5d 50                       push eax
010b6b5e 68ec864500               push 0x4586ec
010b6b63 ff1544114000             call dword ptr [0x401144]
010b6b69 f7d8                     neg eax
010b6b6b 1bc0                     sbb eax, eax
010b6b6d 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b6b73 40                       inc eax
010b6b74 f7d8                     neg eax
010b6b76 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b6b7c ff15ec124000             call dword ptr [0x4012ec]
010b6b82 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b6b88 8d9520ffffff             lea edx, [ebp - 0xe0]
010b6b8e 51                       push ecx
010b6b8f 52                       push edx
010b6b90 57                       push edi
010b6b91 ff1560104000             call dword ptr [0x401060]
010b6b97 83c40c                   add esp, 0xc
010b6b9a 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b6ba2 7427                     je 0x10b6bcb
010b6ba4 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b6ba7 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b6baa 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b6bad 50                       push eax
010b6bae 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b6bb1 51                       push ecx
010b6bb2 52                       push edx
010b6bb3 8d4dc8                   lea ecx, [ebp - 0x38]
010b6bb6 50                       push eax
010b6bb7 8d55ac                   lea edx, [ebp - 0x54]
010b6bba 51                       push ecx
010b6bbb 52                       push edx
010b6bbc 68dc791801               push 0x11879dc
010b6bc1 e8fa080200               call 0x10d74c0
010b6bc6 e908010000               jmp 0x10b6cd3
010b6bcb a1b4901801               mov eax, dword ptr [0x11890b4]
010b6bd0 85c0                     test eax, eax
010b6bd2 7515                     jne 0x10b6be9
010b6bd4 68b4901801               push 0x11890b4
010b6bd9 687c044300               push 0x43047c
010b6bde ff1518124000             call dword ptr [0x401218]
010b6be4 a1b4901801               mov eax, dword ptr [0x11890b4]
010b6be9 8b08                     mov ecx, dword ptr [eax]
010b6beb 50                       push eax
010b6bec ff9148030000             call dword ptr [ecx + 0x348]
010b6bf2 8d9520ffffff             lea edx, [ebp - 0xe0]
010b6bf8 50                       push eax
010b6bf9 52                       push edx
010b6bfa ff15e4104000             call dword ptr [0x4010e4]
010b6c00 8b08                     mov ecx, dword ptr [eax]
010b6c02 8d951cffffff             lea edx, [ebp - 0xe4]
010b6c08 52                       push edx
010b6c09 6a0e                     push 0xe
010b6c0b 50                       push eax
010b6c0c 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b6c12 ff5140                   call dword ptr [ecx + 0x40]
010b6c15 85c0                     test eax, eax
010b6c17 dbe2                     fnclex 
010b6c19 7d15                     jge 0x10b6c30
010b6c1b 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b6c21 6a40                     push 0x40
010b6c23 6868214500               push 0x452168
010b6c28 51                       push ecx
010b6c29 50                       push eax
010b6c2a ff15a0104000             call dword ptr [0x4010a0]
010b6c30 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b6c36 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b6c3c 51                       push ecx
010b6c3d 50                       push eax
010b6c3e 8b10                     mov edx, dword ptr [eax]
010b6c40 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b6c46 ff5250                   call dword ptr [edx + 0x50]
010b6c49 85c0                     test eax, eax
010b6c4b dbe2                     fnclex 
010b6c4d 7d15                     jge 0x10b6c64
010b6c4f 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b6c55 6a50                     push 0x50
010b6c57 68f0074500               push 0x4507f0
010b6c5c 52                       push edx
010b6c5d 50                       push eax
010b6c5e ff15a0104000             call dword ptr [0x4010a0]
010b6c64 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b6c6a 50                       push eax
010b6c6b 6888854500               push 0x458588
010b6c70 ff1544114000             call dword ptr [0x401144]
010b6c76 f7d8                     neg eax
010b6c78 1bc0                     sbb eax, eax
010b6c7a 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b6c80 40                       inc eax
010b6c81 f7d8                     neg eax
010b6c83 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b6c89 ff15ec124000             call dword ptr [0x4012ec]
010b6c8f 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b6c95 8d9520ffffff             lea edx, [ebp - 0xe0]
010b6c9b 51                       push ecx
010b6c9c 52                       push edx
010b6c9d 57                       push edi
010b6c9e ff1560104000             call dword ptr [0x401060]
010b6ca4 83c40c                   add esp, 0xc
010b6ca7 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b6caf 7422                     je 0x10b6cd3
010b6cb1 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b6cb4 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b6cb7 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b6cba 50                       push eax
010b6cbb 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b6cbe 51                       push ecx
010b6cbf 52                       push edx
010b6cc0 8d4dc8                   lea ecx, [ebp - 0x38]
010b6cc3 50                       push eax
010b6cc4 8d55ac                   lea edx, [ebp - 0x54]
010b6cc7 51                       push ecx
010b6cc8 52                       push edx
010b6cc9 68dc791801               push 0x11879dc
010b6cce e8bd050400               call 0x10f7290
010b6cd3 dd0550144000             fld qword ptr [0x401450]
010b6cd9 d9fa                     fsqrt 
010b6cdb 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b6cde 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b6ce4 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b6cee 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b6cf4 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b6cfa 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b6d00 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b6d06 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b6d0c ffd6                     call esi
010b6d0e 50                       push eax
010b6d0f 8d858cfeffff             lea eax, [ebp - 0x174]
010b6d15 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010b6d1b 50                       push eax
010b6d1c 51                       push ecx
010b6d1d ffd3                     call ebx
010b6d1f 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b6d22 50                       push eax
010b6d23 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b6d29 ffd6                     call esi
010b6d2b 50                       push eax
010b6d2c 8d956cfeffff             lea edx, [ebp - 0x194]
010b6d32 8d85fcfeffff             lea eax, [ebp - 0x104]
010b6d38 52                       push edx
010b6d39 50                       push eax
010b6d3a ffd3                     call ebx
010b6d3c 8d8decfeffff             lea ecx, [ebp - 0x114]
010b6d42 50                       push eax
010b6d43 51                       push ecx
010b6d44 ff1570124000             call dword ptr [0x401270]
010b6d4a 50                       push eax
010b6d4b ff154c124000             call dword ptr [0x40124c]
010b6d51 d9fa                     fsqrt 
010b6d53 8d953cfeffff             lea edx, [ebp - 0x1c4]
010b6d59 8d854cfeffff             lea eax, [ebp - 0x1b4]
010b6d5f 52                       push edx
010b6d60 8d4dac                   lea ecx, [ebp - 0x54]
010b6d63 50                       push eax
010b6d64 8d95dcfeffff             lea edx, [ebp - 0x124]
010b6d6a 51                       push ecx
010b6d6b 52                       push edx
010b6d6c c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b6d76 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b6d80 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b6d86 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b6d8c ff15c0114000             call dword ptr [0x4011c0]
010b6d92 50                       push eax
010b6d93 8d85ccfeffff             lea eax, [ebp - 0x134]
010b6d99 50                       push eax
010b6d9a ff15a0114000             call dword ptr [0x4011a0]
010b6da0 8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010b6da6 50                       push eax
010b6da7 8d95bcfeffff             lea edx, [ebp - 0x144]
010b6dad 51                       push ecx
010b6dae 52                       push edx
010b6daf ff15c0114000             call dword ptr [0x4011c0]
010b6db5 8bd0                     mov edx, eax
010b6db7 a13c871801               mov eax, dword ptr [0x118873c]
010b6dbc 8d4840                   lea ecx, [eax + 0x40]
010b6dbf ff1518104000             call dword ptr [0x401018]
010b6dc5 8d8decfeffff             lea ecx, [ebp - 0x114]
010b6dcb ff1524104000             call dword ptr [0x401024]
010b6dd1 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b6dd4 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b6dda 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b6de0 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b6de6 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b6dec 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b6df2 ffd6                     call esi
010b6df4 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b6dfa 50                       push eax
010b6dfb 8d950cffffff             lea edx, [ebp - 0xf4]
010b6e01 51                       push ecx
010b6e02 52                       push edx
010b6e03 ffd3                     call ebx
010b6e05 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b6e08 50                       push eax
010b6e09 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b6e0f ffd6                     call esi
010b6e11 50                       push eax
010b6e12 8d856cfeffff             lea eax, [ebp - 0x194]
010b6e18 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b6e1e 50                       push eax
010b6e1f 51                       push ecx
010b6e20 ffd3                     call ebx
010b6e22 8d95ecfeffff             lea edx, [ebp - 0x114]
010b6e28 50                       push eax
010b6e29 52                       push edx
010b6e2a ff1570124000             call dword ptr [0x401270]
010b6e30 50                       push eax
010b6e31 ff154c124000             call dword ptr [0x40124c]
010b6e37 d9fa                     fsqrt 
010b6e39 a120871801               mov eax, dword ptr [0x1188720]
010b6e3e 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b6e44 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b6e4e 8d4840                   lea ecx, [eax + 0x40]
010b6e51 dd0550144000             fld qword ptr [0x401450]
010b6e57 d9fa                     fsqrt 
010b6e59 d8c9                     fmul st(1)
010b6e5b 833d0070180100           cmp dword ptr [0x1187000], 0
010b6e62 7508                     jne 0x10b6e6c
010b6e64 dc35b0134000             fdiv qword ptr [0x4013b0]
010b6e6a eb11                     jmp 0x10b6e7d
010b6e6c ff35b4134000             push dword ptr [0x4013b4]
010b6e72 ff35b0134000             push dword ptr [0x4013b0]
010b6e78 e8270336ff               call 0x4171a4
010b6e7d dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b6e83 ddd8                     fstp st(0)
010b6e85 ff1518104000             call dword ptr [0x401018]
010b6e8b 8d8decfeffff             lea ecx, [ebp - 0x114]
010b6e91 ff1524104000             call dword ptr [0x401024]
010b6e97 a1b4901801               mov eax, dword ptr [0x11890b4]
010b6e9c 85c0                     test eax, eax
010b6e9e 7515                     jne 0x10b6eb5
010b6ea0 68b4901801               push 0x11890b4
010b6ea5 687c044300               push 0x43047c
010b6eaa ff1518124000             call dword ptr [0x401218]
010b6eb0 a1b4901801               mov eax, dword ptr [0x11890b4]
010b6eb5 8b08                     mov ecx, dword ptr [eax]
010b6eb7 50                       push eax
010b6eb8 ff9134030000             call dword ptr [ecx + 0x334]
010b6ebe 8d9520ffffff             lea edx, [ebp - 0xe0]
010b6ec4 50                       push eax
010b6ec5 52                       push edx
010b6ec6 ff15e4104000             call dword ptr [0x4010e4]
010b6ecc 8b08                     mov ecx, dword ptr [eax]
010b6ece 8d951cffffff             lea edx, [ebp - 0xe4]
010b6ed4 52                       push edx
010b6ed5 6a10                     push 0x10
010b6ed7 50                       push eax
010b6ed8 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b6ede ff5140                   call dword ptr [ecx + 0x40]
010b6ee1 85c0                     test eax, eax
010b6ee3 dbe2                     fnclex 
010b6ee5 7d15                     jge 0x10b6efc
010b6ee7 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b6eed 6a40                     push 0x40
010b6eef 6868214500               push 0x452168
010b6ef4 51                       push ecx
010b6ef5 50                       push eax
010b6ef6 ff15a0104000             call dword ptr [0x4010a0]
010b6efc 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b6f02 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b6f08 51                       push ecx
010b6f09 50                       push eax
010b6f0a 8b10                     mov edx, dword ptr [eax]
010b6f0c 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b6f12 ff92a0000000             call dword ptr [edx + 0xa0]
010b6f18 85c0                     test eax, eax
010b6f1a dbe2                     fnclex 
010b6f1c 7d18                     jge 0x10b6f36
010b6f1e 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b6f24 68a0000000               push 0xa0
010b6f29 68dc324500               push 0x4532dc
010b6f2e 52                       push edx
010b6f2f 50                       push eax
010b6f30 ff15a0104000             call dword ptr [0x4010a0]
010b6f36 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b6f3c 50                       push eax
010b6f3d ff1514124000             call dword ptr [0x401214]
010b6f43 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b6f49 8d958cfeffff             lea edx, [ebp - 0x174]
010b6f4f 8d4dac                   lea ecx, [ebp - 0x54]
010b6f52 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b6f5c ff1518104000             call dword ptr [0x401018]
010b6f62 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b6f68 ff15ec124000             call dword ptr [0x4012ec]
010b6f6e 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b6f74 8d9520ffffff             lea edx, [ebp - 0xe0]
010b6f7a 51                       push ecx
010b6f7b 52                       push edx
010b6f7c 57                       push edi
010b6f7d ff1560104000             call dword ptr [0x401060]
010b6f83 a1b4901801               mov eax, dword ptr [0x11890b4]
010b6f88 83c40c                   add esp, 0xc
010b6f8b 85c0                     test eax, eax
010b6f8d 7515                     jne 0x10b6fa4
010b6f8f 68b4901801               push 0x11890b4
010b6f94 687c044300               push 0x43047c
010b6f99 ff1518124000             call dword ptr [0x401218]
010b6f9f a1b4901801               mov eax, dword ptr [0x11890b4]
010b6fa4 8b08                     mov ecx, dword ptr [eax]
010b6fa6 50                       push eax
010b6fa7 ff9134030000             call dword ptr [ecx + 0x334]
010b6fad 8d9520ffffff             lea edx, [ebp - 0xe0]
010b6fb3 50                       push eax
010b6fb4 52                       push edx
010b6fb5 ff15e4104000             call dword ptr [0x4010e4]
010b6fbb 8b08                     mov ecx, dword ptr [eax]
010b6fbd 8d951cffffff             lea edx, [ebp - 0xe4]
010b6fc3 52                       push edx
010b6fc4 6a11                     push 0x11
010b6fc6 50                       push eax
010b6fc7 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b6fcd ff5140                   call dword ptr [ecx + 0x40]
010b6fd0 85c0                     test eax, eax
010b6fd2 dbe2                     fnclex 
010b6fd4 7d15                     jge 0x10b6feb
010b6fd6 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b6fdc 6a40                     push 0x40
010b6fde 6868214500               push 0x452168
010b6fe3 51                       push ecx
010b6fe4 50                       push eax
010b6fe5 ff15a0104000             call dword ptr [0x4010a0]
010b6feb 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b6ff1 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b6ff7 51                       push ecx
010b6ff8 50                       push eax
010b6ff9 8b10                     mov edx, dword ptr [eax]
010b6ffb 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b7001 ff92a0000000             call dword ptr [edx + 0xa0]
010b7007 85c0                     test eax, eax
010b7009 dbe2                     fnclex 
010b700b 7d18                     jge 0x10b7025
010b700d 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b7013 68a0000000               push 0xa0
010b7018 68dc324500               push 0x4532dc
010b701d 52                       push edx
010b701e 50                       push eax
010b701f ff15a0104000             call dword ptr [0x4010a0]
010b7025 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b702b 50                       push eax
010b702c ff1514124000             call dword ptr [0x401214]
010b7032 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b7038 8d958cfeffff             lea edx, [ebp - 0x174]
010b703e 8d4d9c                   lea ecx, [ebp - 0x64]
010b7041 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b704b ff1518104000             call dword ptr [0x401018]
010b7051 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b7057 ff15ec124000             call dword ptr [0x4012ec]
010b705d 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b7063 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7069 51                       push ecx
010b706a 52                       push edx
010b706b 57                       push edi
010b706c ff1560104000             call dword ptr [0x401060]
010b7072 a1b4901801               mov eax, dword ptr [0x11890b4]
010b7077 83c40c                   add esp, 0xc
010b707a 85c0                     test eax, eax
010b707c 7515                     jne 0x10b7093
010b707e 68b4901801               push 0x11890b4
010b7083 687c044300               push 0x43047c
010b7088 ff1518124000             call dword ptr [0x401218]
010b708e a1b4901801               mov eax, dword ptr [0x11890b4]
010b7093 8b08                     mov ecx, dword ptr [eax]
010b7095 50                       push eax
010b7096 ff9134030000             call dword ptr [ecx + 0x334]
010b709c 8d9520ffffff             lea edx, [ebp - 0xe0]
010b70a2 50                       push eax
010b70a3 52                       push edx
010b70a4 ff15e4104000             call dword ptr [0x4010e4]
010b70aa 8b08                     mov ecx, dword ptr [eax]
010b70ac 8d951cffffff             lea edx, [ebp - 0xe4]
010b70b2 52                       push edx
010b70b3 6a12                     push 0x12
010b70b5 50                       push eax
010b70b6 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b70bc ff5140                   call dword ptr [ecx + 0x40]
010b70bf 85c0                     test eax, eax
010b70c1 dbe2                     fnclex 
010b70c3 7d15                     jge 0x10b70da
010b70c5 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b70cb 6a40                     push 0x40
010b70cd 6868214500               push 0x452168
010b70d2 51                       push ecx
010b70d3 50                       push eax
010b70d4 ff15a0104000             call dword ptr [0x4010a0]
010b70da 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b70e0 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b70e6 51                       push ecx
010b70e7 50                       push eax
010b70e8 8b10                     mov edx, dword ptr [eax]
010b70ea 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b70f0 ff92a0000000             call dword ptr [edx + 0xa0]
010b70f6 85c0                     test eax, eax
010b70f8 dbe2                     fnclex 
010b70fa 7d18                     jge 0x10b7114
010b70fc 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b7102 68a0000000               push 0xa0
010b7107 68dc324500               push 0x4532dc
010b710c 52                       push edx
010b710d 50                       push eax
010b710e ff15a0104000             call dword ptr [0x4010a0]
010b7114 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b711a 50                       push eax
010b711b ff1514124000             call dword ptr [0x401214]
010b7121 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b7127 8d958cfeffff             lea edx, [ebp - 0x174]
010b712d 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b7133 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b713d ff1518104000             call dword ptr [0x401018]
010b7143 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b7149 ff15ec124000             call dword ptr [0x4012ec]
010b714f 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b7155 8d9520ffffff             lea edx, [ebp - 0xe0]
010b715b 51                       push ecx
010b715c 52                       push edx
010b715d 57                       push edi
010b715e ff1560104000             call dword ptr [0x401060]
010b7164 a1b4901801               mov eax, dword ptr [0x11890b4]
010b7169 83c40c                   add esp, 0xc
010b716c 85c0                     test eax, eax
010b716e 7515                     jne 0x10b7185
010b7170 68b4901801               push 0x11890b4
010b7175 687c044300               push 0x43047c
010b717a ff1518124000             call dword ptr [0x401218]
010b7180 a1b4901801               mov eax, dword ptr [0x11890b4]
010b7185 8b08                     mov ecx, dword ptr [eax]
010b7187 50                       push eax
010b7188 ff9148030000             call dword ptr [ecx + 0x348]
010b718e 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7194 50                       push eax
010b7195 52                       push edx
010b7196 ff15e4104000             call dword ptr [0x4010e4]
010b719c 8b08                     mov ecx, dword ptr [eax]
010b719e 8d951cffffff             lea edx, [ebp - 0xe4]
010b71a4 52                       push edx
010b71a5 6a12                     push 0x12
010b71a7 50                       push eax
010b71a8 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b71ae ff5140                   call dword ptr [ecx + 0x40]
010b71b1 85c0                     test eax, eax
010b71b3 dbe2                     fnclex 
010b71b5 7d15                     jge 0x10b71cc
010b71b7 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b71bd 6a40                     push 0x40
010b71bf 6868214500               push 0x452168
010b71c4 51                       push ecx
010b71c5 50                       push eax
010b71c6 ff15a0104000             call dword ptr [0x4010a0]
010b71cc 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b71d2 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b71d8 51                       push ecx
010b71d9 50                       push eax
010b71da 8b10                     mov edx, dword ptr [eax]
010b71dc 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b71e2 ff5250                   call dword ptr [edx + 0x50]
010b71e5 85c0                     test eax, eax
010b71e7 dbe2                     fnclex 
010b71e9 7d15                     jge 0x10b7200
010b71eb 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b71f1 6a50                     push 0x50
010b71f3 68f0074500               push 0x4507f0
010b71f8 52                       push edx
010b71f9 50                       push eax
010b71fa ff15a0104000             call dword ptr [0x4010a0]
010b7200 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b7206 50                       push eax
010b7207 68a0224500               push 0x4522a0
010b720c ff1544114000             call dword ptr [0x401144]
010b7212 f7d8                     neg eax
010b7214 1bc0                     sbb eax, eax
010b7216 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b721c 40                       inc eax
010b721d f7d8                     neg eax
010b721f 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b7225 ff15ec124000             call dword ptr [0x4012ec]
010b722b 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b7231 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7237 51                       push ecx
010b7238 52                       push edx
010b7239 57                       push edi
010b723a ff1560104000             call dword ptr [0x401060]
010b7240 83c40c                   add esp, 0xc
010b7243 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b724b 7429                     je 0x10b7276
010b724d 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b7250 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b7253 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b7256 50                       push eax
010b7257 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b725a 51                       push ecx
010b725b 52                       push edx
010b725c 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b7262 50                       push eax
010b7263 8d559c                   lea edx, [ebp - 0x64]
010b7266 51                       push ecx
010b7267 8d45ac                   lea eax, [ebp - 0x54]
010b726a 52                       push edx
010b726b 50                       push eax
010b726c e84ffe0100               call 0x10d70c0
010b7271 e919020000               jmp 0x10b748f
010b7276 a1b4901801               mov eax, dword ptr [0x11890b4]
010b727b 85c0                     test eax, eax
010b727d 7515                     jne 0x10b7294
010b727f 68b4901801               push 0x11890b4
010b7284 687c044300               push 0x43047c
010b7289 ff1518124000             call dword ptr [0x401218]
010b728f a1b4901801               mov eax, dword ptr [0x11890b4]
010b7294 8b08                     mov ecx, dword ptr [eax]
010b7296 50                       push eax
010b7297 ff9148030000             call dword ptr [ecx + 0x348]
010b729d 8d9520ffffff             lea edx, [ebp - 0xe0]
010b72a3 50                       push eax
010b72a4 52                       push edx
010b72a5 ff15e4104000             call dword ptr [0x4010e4]
010b72ab 8b08                     mov ecx, dword ptr [eax]
010b72ad 8d951cffffff             lea edx, [ebp - 0xe4]
010b72b3 52                       push edx
010b72b4 6a12                     push 0x12
010b72b6 50                       push eax
010b72b7 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b72bd ff5140                   call dword ptr [ecx + 0x40]
010b72c0 85c0                     test eax, eax
010b72c2 dbe2                     fnclex 
010b72c4 7d15                     jge 0x10b72db
010b72c6 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b72cc 6a40                     push 0x40
010b72ce 6868214500               push 0x452168
010b72d3 51                       push ecx
010b72d4 50                       push eax
010b72d5 ff15a0104000             call dword ptr [0x4010a0]
010b72db 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b72e1 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b72e7 51                       push ecx
010b72e8 50                       push eax
010b72e9 8b10                     mov edx, dword ptr [eax]
010b72eb 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b72f1 ff5250                   call dword ptr [edx + 0x50]
010b72f4 85c0                     test eax, eax
010b72f6 dbe2                     fnclex 
010b72f8 7d15                     jge 0x10b730f
010b72fa 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b7300 6a50                     push 0x50
010b7302 68f0074500               push 0x4507f0
010b7307 52                       push edx
010b7308 50                       push eax
010b7309 ff15a0104000             call dword ptr [0x4010a0]
010b730f 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b7315 50                       push eax
010b7316 68ec864500               push 0x4586ec
010b731b ff1544114000             call dword ptr [0x401144]
010b7321 f7d8                     neg eax
010b7323 1bc0                     sbb eax, eax
010b7325 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b732b 40                       inc eax
010b732c f7d8                     neg eax
010b732e 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b7334 ff15ec124000             call dword ptr [0x4012ec]
010b733a 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b7340 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7346 51                       push ecx
010b7347 52                       push edx
010b7348 57                       push edi
010b7349 ff1560104000             call dword ptr [0x401060]
010b734f 83c40c                   add esp, 0xc
010b7352 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b735a 7429                     je 0x10b7385
010b735c 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b735f 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b7362 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b7365 50                       push eax
010b7366 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b7369 51                       push ecx
010b736a 52                       push edx
010b736b 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b7371 50                       push eax
010b7372 8d559c                   lea edx, [ebp - 0x64]
010b7375 51                       push ecx
010b7376 8d45ac                   lea eax, [ebp - 0x54]
010b7379 52                       push edx
010b737a 50                       push eax
010b737b e840010200               call 0x10d74c0
010b7380 e90a010000               jmp 0x10b748f
010b7385 a1b4901801               mov eax, dword ptr [0x11890b4]
010b738a 85c0                     test eax, eax
010b738c 7515                     jne 0x10b73a3
010b738e 68b4901801               push 0x11890b4
010b7393 687c044300               push 0x43047c
010b7398 ff1518124000             call dword ptr [0x401218]
010b739e a1b4901801               mov eax, dword ptr [0x11890b4]
010b73a3 8b08                     mov ecx, dword ptr [eax]
010b73a5 50                       push eax
010b73a6 ff9148030000             call dword ptr [ecx + 0x348]
010b73ac 8d9520ffffff             lea edx, [ebp - 0xe0]
010b73b2 50                       push eax
010b73b3 52                       push edx
010b73b4 ff15e4104000             call dword ptr [0x4010e4]
010b73ba 8b08                     mov ecx, dword ptr [eax]
010b73bc 8d951cffffff             lea edx, [ebp - 0xe4]
010b73c2 52                       push edx
010b73c3 6a12                     push 0x12
010b73c5 50                       push eax
010b73c6 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b73cc ff5140                   call dword ptr [ecx + 0x40]
010b73cf 85c0                     test eax, eax
010b73d1 dbe2                     fnclex 
010b73d3 7d15                     jge 0x10b73ea
010b73d5 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b73db 6a40                     push 0x40
010b73dd 6868214500               push 0x452168
010b73e2 51                       push ecx
010b73e3 50                       push eax
010b73e4 ff15a0104000             call dword ptr [0x4010a0]
010b73ea 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b73f0 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b73f6 51                       push ecx
010b73f7 50                       push eax
010b73f8 8b10                     mov edx, dword ptr [eax]
010b73fa 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b7400 ff5250                   call dword ptr [edx + 0x50]
010b7403 85c0                     test eax, eax
010b7405 dbe2                     fnclex 
010b7407 7d15                     jge 0x10b741e
010b7409 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b740f 6a50                     push 0x50
010b7411 68f0074500               push 0x4507f0
010b7416 52                       push edx
010b7417 50                       push eax
010b7418 ff15a0104000             call dword ptr [0x4010a0]
010b741e 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b7424 50                       push eax
010b7425 6888854500               push 0x458588
010b742a ff1544114000             call dword ptr [0x401144]
010b7430 f7d8                     neg eax
010b7432 1bc0                     sbb eax, eax
010b7434 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b743a 40                       inc eax
010b743b f7d8                     neg eax
010b743d 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b7443 ff15ec124000             call dword ptr [0x4012ec]
010b7449 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b744f 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7455 51                       push ecx
010b7456 52                       push edx
010b7457 57                       push edi
010b7458 ff1560104000             call dword ptr [0x401060]
010b745e 83c40c                   add esp, 0xc
010b7461 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b7469 7424                     je 0x10b748f
010b746b 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b746e 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b7471 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b7474 50                       push eax
010b7475 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b7478 51                       push ecx
010b7479 52                       push edx
010b747a 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b7480 50                       push eax
010b7481 8d559c                   lea edx, [ebp - 0x64]
010b7484 51                       push ecx
010b7485 8d45ac                   lea eax, [ebp - 0x54]
010b7488 52                       push edx
010b7489 50                       push eax
010b748a e801fe0300               call 0x10f7290
010b748f dd0550144000             fld qword ptr [0x401450]
010b7495 d9fa                     fsqrt 
010b7497 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b749a 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b74a0 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b74aa 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b74b0 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b74b6 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b74bc 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b74c2 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b74c8 ffd6                     call esi
010b74ca 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b74d0 50                       push eax
010b74d1 8d950cffffff             lea edx, [ebp - 0xf4]
010b74d7 51                       push ecx
010b74d8 52                       push edx
010b74d9 ffd3                     call ebx
010b74db 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b74de 50                       push eax
010b74df 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b74e5 ffd6                     call esi
010b74e7 50                       push eax
010b74e8 8d856cfeffff             lea eax, [ebp - 0x194]
010b74ee 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b74f4 50                       push eax
010b74f5 51                       push ecx
010b74f6 ffd3                     call ebx
010b74f8 8d95ecfeffff             lea edx, [ebp - 0x114]
010b74fe 50                       push eax
010b74ff 52                       push edx
010b7500 ff1570124000             call dword ptr [0x401270]
010b7506 50                       push eax
010b7507 ff154c124000             call dword ptr [0x40124c]
010b750d d9fa                     fsqrt 
010b750f 8d853cfeffff             lea eax, [ebp - 0x1c4]
010b7515 8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010b751b 50                       push eax
010b751c c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b7526 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b7530 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b7536 51                       push ecx
010b7537 8d559c                   lea edx, [ebp - 0x64]
010b753a dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b7540 e9031e0000               jmp 0x10b9348
010b7545 66833d1684180100         cmp word ptr [0x1188416], 0
010b754d 0f8439100000             je 0x10b858c
010b7553 a1b4901801               mov eax, dword ptr [0x11890b4]
010b7558 85c0                     test eax, eax
010b755a 7515                     jne 0x10b7571
010b755c 68b4901801               push 0x11890b4
010b7561 687c044300               push 0x43047c
010b7566 ff1518124000             call dword ptr [0x401218]
010b756c a1b4901801               mov eax, dword ptr [0x11890b4]
010b7571 8b10                     mov edx, dword ptr [eax]
010b7573 50                       push eax
010b7574 ff9234030000             call dword ptr [edx + 0x334]
010b757a 50                       push eax
010b757b 8d8520ffffff             lea eax, [ebp - 0xe0]
010b7581 50                       push eax
010b7582 ff15e4104000             call dword ptr [0x4010e4]
010b7588 8b08                     mov ecx, dword ptr [eax]
010b758a 8d951cffffff             lea edx, [ebp - 0xe4]
010b7590 52                       push edx
010b7591 6a0c                     push 0xc
010b7593 50                       push eax
010b7594 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b759a ff5140                   call dword ptr [ecx + 0x40]
010b759d 85c0                     test eax, eax
010b759f dbe2                     fnclex 
010b75a1 7d15                     jge 0x10b75b8
010b75a3 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b75a9 6a40                     push 0x40
010b75ab 6868214500               push 0x452168
010b75b0 51                       push ecx
010b75b1 50                       push eax
010b75b2 ff15a0104000             call dword ptr [0x4010a0]
010b75b8 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b75be 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b75c4 51                       push ecx
010b75c5 50                       push eax
010b75c6 8b10                     mov edx, dword ptr [eax]
010b75c8 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b75ce ff92a0000000             call dword ptr [edx + 0xa0]
010b75d4 85c0                     test eax, eax
010b75d6 dbe2                     fnclex 
010b75d8 7d18                     jge 0x10b75f2
010b75da 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b75e0 68a0000000               push 0xa0
010b75e5 68dc324500               push 0x4532dc
010b75ea 52                       push edx
010b75eb 50                       push eax
010b75ec ff15a0104000             call dword ptr [0x4010a0]
010b75f2 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b75f8 50                       push eax
010b75f9 ff1514124000             call dword ptr [0x401214]
010b75ff dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b7605 8d958cfeffff             lea edx, [ebp - 0x174]
010b760b b9dc791801               mov ecx, 0x11879dc
010b7610 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b761a ff1518104000             call dword ptr [0x401018]
010b7620 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b7626 ff15ec124000             call dword ptr [0x4012ec]
010b762c 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b7632 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7638 51                       push ecx
010b7639 52                       push edx
010b763a 57                       push edi
010b763b ff1560104000             call dword ptr [0x401060]
010b7641 a1b4901801               mov eax, dword ptr [0x11890b4]
010b7646 83c40c                   add esp, 0xc
010b7649 85c0                     test eax, eax
010b764b 7515                     jne 0x10b7662
010b764d 68b4901801               push 0x11890b4
010b7652 687c044300               push 0x43047c
010b7657 ff1518124000             call dword ptr [0x401218]
010b765d a1b4901801               mov eax, dword ptr [0x11890b4]
010b7662 8b08                     mov ecx, dword ptr [eax]
010b7664 50                       push eax
010b7665 ff9134030000             call dword ptr [ecx + 0x334]
010b766b 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7671 50                       push eax
010b7672 52                       push edx
010b7673 ff15e4104000             call dword ptr [0x4010e4]
010b7679 8b08                     mov ecx, dword ptr [eax]
010b767b 8d951cffffff             lea edx, [ebp - 0xe4]
010b7681 52                       push edx
010b7682 6a0d                     push 0xd
010b7684 50                       push eax
010b7685 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b768b ff5140                   call dword ptr [ecx + 0x40]
010b768e 85c0                     test eax, eax
010b7690 dbe2                     fnclex 
010b7692 7d15                     jge 0x10b76a9
010b7694 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b769a 6a40                     push 0x40
010b769c 6868214500               push 0x452168
010b76a1 51                       push ecx
010b76a2 50                       push eax
010b76a3 ff15a0104000             call dword ptr [0x4010a0]
010b76a9 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b76af 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b76b5 51                       push ecx
010b76b6 50                       push eax
010b76b7 8b10                     mov edx, dword ptr [eax]
010b76b9 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b76bf ff92a0000000             call dword ptr [edx + 0xa0]
010b76c5 85c0                     test eax, eax
010b76c7 dbe2                     fnclex 
010b76c9 7d18                     jge 0x10b76e3
010b76cb 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b76d1 68a0000000               push 0xa0
010b76d6 68dc324500               push 0x4532dc
010b76db 52                       push edx
010b76dc 50                       push eax
010b76dd ff15a0104000             call dword ptr [0x4010a0]
010b76e3 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b76e9 50                       push eax
010b76ea ff1514124000             call dword ptr [0x401214]
010b76f0 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b76f6 8d958cfeffff             lea edx, [ebp - 0x174]
010b76fc 8d4dac                   lea ecx, [ebp - 0x54]
010b76ff c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b7709 ff1518104000             call dword ptr [0x401018]
010b770f 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b7715 ff15ec124000             call dword ptr [0x4012ec]
010b771b 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b7721 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7727 51                       push ecx
010b7728 52                       push edx
010b7729 57                       push edi
010b772a ff1560104000             call dword ptr [0x401060]
010b7730 a1b4901801               mov eax, dword ptr [0x11890b4]
010b7735 83c40c                   add esp, 0xc
010b7738 85c0                     test eax, eax
010b773a 7515                     jne 0x10b7751
010b773c 68b4901801               push 0x11890b4
010b7741 687c044300               push 0x43047c
010b7746 ff1518124000             call dword ptr [0x401218]
010b774c a1b4901801               mov eax, dword ptr [0x11890b4]
010b7751 8b08                     mov ecx, dword ptr [eax]
010b7753 50                       push eax
010b7754 ff9134030000             call dword ptr [ecx + 0x334]
010b775a 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7760 50                       push eax
010b7761 52                       push edx
010b7762 ff15e4104000             call dword ptr [0x4010e4]
010b7768 8b08                     mov ecx, dword ptr [eax]
010b776a 8d951cffffff             lea edx, [ebp - 0xe4]
010b7770 52                       push edx
010b7771 6a0e                     push 0xe
010b7773 50                       push eax
010b7774 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b777a ff5140                   call dword ptr [ecx + 0x40]
010b777d 85c0                     test eax, eax
010b777f dbe2                     fnclex 
010b7781 7d15                     jge 0x10b7798
010b7783 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b7789 6a40                     push 0x40
010b778b 6868214500               push 0x452168
010b7790 51                       push ecx
010b7791 50                       push eax
010b7792 ff15a0104000             call dword ptr [0x4010a0]
010b7798 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b779e 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b77a4 51                       push ecx
010b77a5 50                       push eax
010b77a6 8b10                     mov edx, dword ptr [eax]
010b77a8 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b77ae ff92a0000000             call dword ptr [edx + 0xa0]
010b77b4 85c0                     test eax, eax
010b77b6 dbe2                     fnclex 
010b77b8 7d18                     jge 0x10b77d2
010b77ba 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b77c0 68a0000000               push 0xa0
010b77c5 68dc324500               push 0x4532dc
010b77ca 52                       push edx
010b77cb 50                       push eax
010b77cc ff15a0104000             call dword ptr [0x4010a0]
010b77d2 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b77d8 50                       push eax
010b77d9 ff1514124000             call dword ptr [0x401214]
010b77df dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b77e5 8d958cfeffff             lea edx, [ebp - 0x174]
010b77eb 8d4dc8                   lea ecx, [ebp - 0x38]
010b77ee c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b77f8 ff1518104000             call dword ptr [0x401018]
010b77fe 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b7804 ff15ec124000             call dword ptr [0x4012ec]
010b780a 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b7810 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7816 51                       push ecx
010b7817 52                       push edx
010b7818 57                       push edi
010b7819 ff1560104000             call dword ptr [0x401060]
010b781f dd0550144000             fld qword ptr [0x401450]
010b7825 d9fa                     fsqrt 
010b7827 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b782a 83c40c                   add esp, 0xc
010b782d 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b7833 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b783d 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b7843 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b7849 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b784f 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b7855 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b785b ffd6                     call esi
010b785d 50                       push eax
010b785e 8d858cfeffff             lea eax, [ebp - 0x174]
010b7864 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010b786a 50                       push eax
010b786b 51                       push ecx
010b786c ffd3                     call ebx
010b786e 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b7871 50                       push eax
010b7872 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b7878 ffd6                     call esi
010b787a 50                       push eax
010b787b 8d956cfeffff             lea edx, [ebp - 0x194]
010b7881 8d85fcfeffff             lea eax, [ebp - 0x104]
010b7887 52                       push edx
010b7888 50                       push eax
010b7889 ffd3                     call ebx
010b788b 8d8decfeffff             lea ecx, [ebp - 0x114]
010b7891 50                       push eax
010b7892 51                       push ecx
010b7893 ff1570124000             call dword ptr [0x401270]
010b7899 50                       push eax
010b789a ff154c124000             call dword ptr [0x40124c]
010b78a0 d9fa                     fsqrt 
010b78a2 8d953cfeffff             lea edx, [ebp - 0x1c4]
010b78a8 8d854cfeffff             lea eax, [ebp - 0x1b4]
010b78ae 52                       push edx
010b78af 8d4dac                   lea ecx, [ebp - 0x54]
010b78b2 50                       push eax
010b78b3 8d95dcfeffff             lea edx, [ebp - 0x124]
010b78b9 51                       push ecx
010b78ba 52                       push edx
010b78bb c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b78c5 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b78cf 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b78d5 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b78db ff15c0114000             call dword ptr [0x4011c0]
010b78e1 50                       push eax
010b78e2 8d85ccfeffff             lea eax, [ebp - 0x134]
010b78e8 50                       push eax
010b78e9 ff15a0114000             call dword ptr [0x4011a0]
010b78ef 8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010b78f5 50                       push eax
010b78f6 8d95bcfeffff             lea edx, [ebp - 0x144]
010b78fc 51                       push ecx
010b78fd 52                       push edx
010b78fe ff15c0114000             call dword ptr [0x4011c0]
010b7904 8bd0                     mov edx, eax
010b7906 a13c871801               mov eax, dword ptr [0x118873c]
010b790b 8d4830                   lea ecx, [eax + 0x30]
010b790e ff1518104000             call dword ptr [0x401018]
010b7914 8d8decfeffff             lea ecx, [ebp - 0x114]
010b791a ff1524104000             call dword ptr [0x401024]
010b7920 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b7926 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b7929 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b792f 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b7935 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b793b 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b7941 ffd6                     call esi
010b7943 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b7949 50                       push eax
010b794a 8d950cffffff             lea edx, [ebp - 0xf4]
010b7950 51                       push ecx
010b7951 52                       push edx
010b7952 ffd3                     call ebx
010b7954 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b7957 50                       push eax
010b7958 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b795e ffd6                     call esi
010b7960 50                       push eax
010b7961 8d856cfeffff             lea eax, [ebp - 0x194]
010b7967 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b796d 50                       push eax
010b796e 51                       push ecx
010b796f ffd3                     call ebx
010b7971 8d95ecfeffff             lea edx, [ebp - 0x114]
010b7977 50                       push eax
010b7978 52                       push edx
010b7979 ff1570124000             call dword ptr [0x401270]
010b797f 50                       push eax
010b7980 ff154c124000             call dword ptr [0x40124c]
010b7986 d9fa                     fsqrt 
010b7988 a120871801               mov eax, dword ptr [0x1188720]
010b798d 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b7993 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b799d 8d4830                   lea ecx, [eax + 0x30]
010b79a0 dd0550144000             fld qword ptr [0x401450]
010b79a6 d9fa                     fsqrt 
010b79a8 d8c9                     fmul st(1)
010b79aa 833d0070180100           cmp dword ptr [0x1187000], 0
010b79b1 7508                     jne 0x10b79bb
010b79b3 dc35b0134000             fdiv qword ptr [0x4013b0]
010b79b9 eb11                     jmp 0x10b79cc
010b79bb ff35b4134000             push dword ptr [0x4013b4]
010b79c1 ff35b0134000             push dword ptr [0x4013b0]
010b79c7 e8d8f735ff               call 0x4171a4
010b79cc dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b79d2 ddd8                     fstp st(0)
010b79d4 ff1518104000             call dword ptr [0x401018]
010b79da 8d8decfeffff             lea ecx, [ebp - 0x114]
010b79e0 ff1524104000             call dword ptr [0x401024]
010b79e6 6800c05840               push 0x4058c000
010b79eb 6a00                     push 0
010b79ed 6800002440               push 0x40240000
010b79f2 6a00                     push 0
010b79f4 ff1548124000             call dword ptr [0x401248]
010b79fa dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b7a00 8d958cfeffff             lea edx, [ebp - 0x174]
010b7a06 b93c781801               mov ecx, 0x118783c
010b7a0b c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b7a15 ff1518104000             call dword ptr [0x401018]
010b7a1b 6800c05840               push 0x4058c000
010b7a20 6a00                     push 0
010b7a22 6800002440               push 0x40240000
010b7a27 6a00                     push 0
010b7a29 ff1548124000             call dword ptr [0x401248]
010b7a2f dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b7a35 8d958cfeffff             lea edx, [ebp - 0x174]
010b7a3b b9c07b1801               mov ecx, 0x1187bc0
010b7a40 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b7a4a ff1518104000             call dword ptr [0x401018]
010b7a50 a1b4901801               mov eax, dword ptr [0x11890b4]
010b7a55 85c0                     test eax, eax
010b7a57 7515                     jne 0x10b7a6e
010b7a59 68b4901801               push 0x11890b4
010b7a5e 687c044300               push 0x43047c
010b7a63 ff1518124000             call dword ptr [0x401218]
010b7a69 a1b4901801               mov eax, dword ptr [0x11890b4]
010b7a6e 8b08                     mov ecx, dword ptr [eax]
010b7a70 50                       push eax
010b7a71 ff9148030000             call dword ptr [ecx + 0x348]
010b7a77 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7a7d 50                       push eax
010b7a7e 52                       push edx
010b7a7f ff15e4104000             call dword ptr [0x4010e4]
010b7a85 8b08                     mov ecx, dword ptr [eax]
010b7a87 8d951cffffff             lea edx, [ebp - 0xe4]
010b7a8d 52                       push edx
010b7a8e 6a0e                     push 0xe
010b7a90 50                       push eax
010b7a91 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b7a97 ff5140                   call dword ptr [ecx + 0x40]
010b7a9a 85c0                     test eax, eax
010b7a9c dbe2                     fnclex 
010b7a9e 7d15                     jge 0x10b7ab5
010b7aa0 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b7aa6 6a40                     push 0x40
010b7aa8 6868214500               push 0x452168
010b7aad 51                       push ecx
010b7aae 50                       push eax
010b7aaf ff15a0104000             call dword ptr [0x4010a0]
010b7ab5 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b7abb 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b7ac1 51                       push ecx
010b7ac2 50                       push eax
010b7ac3 8b10                     mov edx, dword ptr [eax]
010b7ac5 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b7acb ff5250                   call dword ptr [edx + 0x50]
010b7ace 85c0                     test eax, eax
010b7ad0 dbe2                     fnclex 
010b7ad2 7d15                     jge 0x10b7ae9
010b7ad4 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b7ada 6a50                     push 0x50
010b7adc 68f0074500               push 0x4507f0
010b7ae1 52                       push edx
010b7ae2 50                       push eax
010b7ae3 ff15a0104000             call dword ptr [0x4010a0]
010b7ae9 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b7aef 50                       push eax
010b7af0 68a0224500               push 0x4522a0
010b7af5 ff1544114000             call dword ptr [0x401144]
010b7afb f7d8                     neg eax
010b7afd 1bc0                     sbb eax, eax
010b7aff 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b7b05 40                       inc eax
010b7b06 f7d8                     neg eax
010b7b08 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b7b0e ff15ec124000             call dword ptr [0x4012ec]
010b7b14 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b7b1a 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7b20 51                       push ecx
010b7b21 52                       push edx
010b7b22 57                       push edi
010b7b23 ff1560104000             call dword ptr [0x401060]
010b7b29 83c40c                   add esp, 0xc
010b7b2c 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b7b34 7417                     je 0x10b7b4d
010b7b36 8d45c8                   lea eax, [ebp - 0x38]
010b7b39 8d4dac                   lea ecx, [ebp - 0x54]
010b7b3c 50                       push eax
010b7b3d 68dc791801               push 0x11879dc
010b7b42 51                       push ecx
010b7b43 e888810000               call 0x10bfcd0
010b7b48 e9f5010000               jmp 0x10b7d42
010b7b4d a1b4901801               mov eax, dword ptr [0x11890b4]
010b7b52 85c0                     test eax, eax
010b7b54 7515                     jne 0x10b7b6b
010b7b56 68b4901801               push 0x11890b4
010b7b5b 687c044300               push 0x43047c
010b7b60 ff1518124000             call dword ptr [0x401218]
010b7b66 a1b4901801               mov eax, dword ptr [0x11890b4]
010b7b6b 8b10                     mov edx, dword ptr [eax]
010b7b6d 50                       push eax
010b7b6e ff9248030000             call dword ptr [edx + 0x348]
010b7b74 50                       push eax
010b7b75 8d8520ffffff             lea eax, [ebp - 0xe0]
010b7b7b 50                       push eax
010b7b7c ff15e4104000             call dword ptr [0x4010e4]
010b7b82 8b08                     mov ecx, dword ptr [eax]
010b7b84 8d951cffffff             lea edx, [ebp - 0xe4]
010b7b8a 52                       push edx
010b7b8b 6a0e                     push 0xe
010b7b8d 50                       push eax
010b7b8e 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b7b94 ff5140                   call dword ptr [ecx + 0x40]
010b7b97 85c0                     test eax, eax
010b7b99 dbe2                     fnclex 
010b7b9b 7d15                     jge 0x10b7bb2
010b7b9d 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b7ba3 6a40                     push 0x40
010b7ba5 6868214500               push 0x452168
010b7baa 51                       push ecx
010b7bab 50                       push eax
010b7bac ff15a0104000             call dword ptr [0x4010a0]
010b7bb2 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b7bb8 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b7bbe 51                       push ecx
010b7bbf 50                       push eax
010b7bc0 8b10                     mov edx, dword ptr [eax]
010b7bc2 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b7bc8 ff5250                   call dword ptr [edx + 0x50]
010b7bcb 85c0                     test eax, eax
010b7bcd dbe2                     fnclex 
010b7bcf 7d15                     jge 0x10b7be6
010b7bd1 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b7bd7 6a50                     push 0x50
010b7bd9 68f0074500               push 0x4507f0
010b7bde 52                       push edx
010b7bdf 50                       push eax
010b7be0 ff15a0104000             call dword ptr [0x4010a0]
010b7be6 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b7bec 50                       push eax
010b7bed 68ec864500               push 0x4586ec
010b7bf2 ff1544114000             call dword ptr [0x401144]
010b7bf8 f7d8                     neg eax
010b7bfa 1bc0                     sbb eax, eax
010b7bfc 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b7c02 40                       inc eax
010b7c03 f7d8                     neg eax
010b7c05 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b7c0b ff15ec124000             call dword ptr [0x4012ec]
010b7c11 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b7c17 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7c1d 51                       push ecx
010b7c1e 52                       push edx
010b7c1f 57                       push edi
010b7c20 ff1560104000             call dword ptr [0x401060]
010b7c26 83c40c                   add esp, 0xc
010b7c29 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b7c31 7417                     je 0x10b7c4a
010b7c33 8d45c8                   lea eax, [ebp - 0x38]
010b7c36 8d4dac                   lea ecx, [ebp - 0x54]
010b7c39 50                       push eax
010b7c3a 68dc791801               push 0x11879dc
010b7c3f 51                       push ecx
010b7c40 e80b890000               call 0x10c0550
010b7c45 e9f8000000               jmp 0x10b7d42
010b7c4a a1b4901801               mov eax, dword ptr [0x11890b4]
010b7c4f 85c0                     test eax, eax
010b7c51 7515                     jne 0x10b7c68
010b7c53 68b4901801               push 0x11890b4
010b7c58 687c044300               push 0x43047c
010b7c5d ff1518124000             call dword ptr [0x401218]
010b7c63 a1b4901801               mov eax, dword ptr [0x11890b4]
010b7c68 8b10                     mov edx, dword ptr [eax]
010b7c6a 50                       push eax
010b7c6b ff9248030000             call dword ptr [edx + 0x348]
010b7c71 50                       push eax
010b7c72 8d8520ffffff             lea eax, [ebp - 0xe0]
010b7c78 50                       push eax
010b7c79 ff15e4104000             call dword ptr [0x4010e4]
010b7c7f 8b08                     mov ecx, dword ptr [eax]
010b7c81 8d951cffffff             lea edx, [ebp - 0xe4]
010b7c87 52                       push edx
010b7c88 6a0e                     push 0xe
010b7c8a 50                       push eax
010b7c8b 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b7c91 ff5140                   call dword ptr [ecx + 0x40]
010b7c94 85c0                     test eax, eax
010b7c96 dbe2                     fnclex 
010b7c98 7d15                     jge 0x10b7caf
010b7c9a 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b7ca0 6a40                     push 0x40
010b7ca2 6868214500               push 0x452168
010b7ca7 51                       push ecx
010b7ca8 50                       push eax
010b7ca9 ff15a0104000             call dword ptr [0x4010a0]
010b7caf 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b7cb5 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b7cbb 51                       push ecx
010b7cbc 50                       push eax
010b7cbd 8b10                     mov edx, dword ptr [eax]
010b7cbf 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b7cc5 ff5250                   call dword ptr [edx + 0x50]
010b7cc8 85c0                     test eax, eax
010b7cca dbe2                     fnclex 
010b7ccc 7d15                     jge 0x10b7ce3
010b7cce 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b7cd4 6a50                     push 0x50
010b7cd6 68f0074500               push 0x4507f0
010b7cdb 52                       push edx
010b7cdc 50                       push eax
010b7cdd ff15a0104000             call dword ptr [0x4010a0]
010b7ce3 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b7ce9 50                       push eax
010b7cea 6888854500               push 0x458588
010b7cef ff1544114000             call dword ptr [0x401144]
010b7cf5 f7d8                     neg eax
010b7cf7 1bc0                     sbb eax, eax
010b7cf9 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b7cff 40                       inc eax
010b7d00 f7d8                     neg eax
010b7d02 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b7d08 ff15ec124000             call dword ptr [0x4012ec]
010b7d0e 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b7d14 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7d1a 51                       push ecx
010b7d1b 52                       push edx
010b7d1c 57                       push edi
010b7d1d ff1560104000             call dword ptr [0x401060]
010b7d23 83c40c                   add esp, 0xc
010b7d26 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b7d2e 7412                     je 0x10b7d42
010b7d30 8d45c8                   lea eax, [ebp - 0x38]
010b7d33 8d4dac                   lea ecx, [ebp - 0x54]
010b7d36 50                       push eax
010b7d37 68dc791801               push 0x11879dc
010b7d3c 51                       push ecx
010b7d3d e89ed80300               call 0x10f55e0
010b7d42 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b7d45 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b7d4b ffd6                     call esi
010b7d4d 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b7d50 50                       push eax
010b7d51 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b7d57 ffd6                     call esi
010b7d59 50                       push eax
010b7d5a 8d950cffffff             lea edx, [ebp - 0xf4]
010b7d60 683c781801               push 0x118783c
010b7d65 52                       push edx
010b7d66 ff15a0114000             call dword ptr [0x4011a0]
010b7d6c 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b7d6f 50                       push eax
010b7d70 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b7d76 ffd6                     call esi
010b7d78 50                       push eax
010b7d79 8d85fcfeffff             lea eax, [ebp - 0x104]
010b7d7f 68c07b1801               push 0x1187bc0
010b7d84 50                       push eax
010b7d85 ff15a0114000             call dword ptr [0x4011a0]
010b7d8b 8d8decfeffff             lea ecx, [ebp - 0x114]
010b7d91 50                       push eax
010b7d92 51                       push ecx
010b7d93 ff1570124000             call dword ptr [0x401270]
010b7d99 50                       push eax
010b7d9a 683c781801               push 0x118783c
010b7d9f 8d95dcfeffff             lea edx, [ebp - 0x124]
010b7da5 683c781801               push 0x118783c
010b7daa 52                       push edx
010b7dab ff15a0114000             call dword ptr [0x4011a0]
010b7db1 50                       push eax
010b7db2 68c07b1801               push 0x1187bc0
010b7db7 8d85ccfeffff             lea eax, [ebp - 0x134]
010b7dbd 68c07b1801               push 0x1187bc0
010b7dc2 50                       push eax
010b7dc3 ff15a0114000             call dword ptr [0x4011a0]
010b7dc9 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010b7dcf 50                       push eax
010b7dd0 51                       push ecx
010b7dd1 ff1570124000             call dword ptr [0x401270]
010b7dd7 8d95acfeffff             lea edx, [ebp - 0x154]
010b7ddd 50                       push eax
010b7dde 52                       push edx
010b7ddf ff15c0114000             call dword ptr [0x4011c0]
010b7de5 50                       push eax
010b7de6 8d859cfeffff             lea eax, [ebp - 0x164]
010b7dec 50                       push eax
010b7ded ff1504104000             call dword ptr [0x401004]
010b7df3 8b4d30                   mov ecx, dword ptr [ebp + 0x30]
010b7df6 8bd0                     mov edx, eax
010b7df8 ff1520114000             call dword ptr [0x401120]
010b7dfe 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010b7e04 8d95ecfeffff             lea edx, [ebp - 0x114]
010b7e0a 51                       push ecx
010b7e0b 52                       push edx
010b7e0c 57                       push edi
010b7e0d ff1548104000             call dword ptr [0x401048]
010b7e13 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b7e16 83c40c                   add esp, 0xc
010b7e19 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b7e1f ffd6                     call esi
010b7e21 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b7e24 50                       push eax
010b7e25 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b7e2b ffd6                     call esi
010b7e2d 50                       push eax
010b7e2e 8d850cffffff             lea eax, [ebp - 0xf4]
010b7e34 683c781801               push 0x118783c
010b7e39 50                       push eax
010b7e3a ff15a0114000             call dword ptr [0x4011a0]
010b7e40 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b7e43 50                       push eax
010b7e44 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b7e4a ffd6                     call esi
010b7e4c 50                       push eax
010b7e4d 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b7e53 68c07b1801               push 0x1187bc0
010b7e58 51                       push ecx
010b7e59 ff15a0114000             call dword ptr [0x4011a0]
010b7e5f 50                       push eax
010b7e60 8d95ecfeffff             lea edx, [ebp - 0x114]
010b7e66 52                       push edx
010b7e67 ff1504104000             call dword ptr [0x401004]
010b7e6d 50                       push eax
010b7e6e 683c781801               push 0x118783c
010b7e73 8d85dcfeffff             lea eax, [ebp - 0x124]
010b7e79 683c781801               push 0x118783c
010b7e7e 50                       push eax
010b7e7f ff15a0114000             call dword ptr [0x4011a0]
010b7e85 50                       push eax
010b7e86 68c07b1801               push 0x1187bc0
010b7e8b 8d8dccfeffff             lea ecx, [ebp - 0x134]
010b7e91 68c07b1801               push 0x1187bc0
010b7e96 51                       push ecx
010b7e97 ff15a0114000             call dword ptr [0x4011a0]
010b7e9d 8d95bcfeffff             lea edx, [ebp - 0x144]
010b7ea3 50                       push eax
010b7ea4 52                       push edx
010b7ea5 ff1570124000             call dword ptr [0x401270]
010b7eab 50                       push eax
010b7eac 8d85acfeffff             lea eax, [ebp - 0x154]
010b7eb2 50                       push eax
010b7eb3 ff15c0114000             call dword ptr [0x4011c0]
010b7eb9 8d8d9cfeffff             lea ecx, [ebp - 0x164]
010b7ebf 50                       push eax
010b7ec0 51                       push ecx
010b7ec1 ff1504104000             call dword ptr [0x401004]
010b7ec7 8b4d34                   mov ecx, dword ptr [ebp + 0x34]
010b7eca 8bd0                     mov edx, eax
010b7ecc ff1520114000             call dword ptr [0x401120]
010b7ed2 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010b7ed8 ff1524104000             call dword ptr [0x401024]
010b7ede a1b4901801               mov eax, dword ptr [0x11890b4]
010b7ee3 85c0                     test eax, eax
010b7ee5 7515                     jne 0x10b7efc
010b7ee7 68b4901801               push 0x11890b4
010b7eec 687c044300               push 0x43047c
010b7ef1 ff1518124000             call dword ptr [0x401218]
010b7ef7 a1b4901801               mov eax, dword ptr [0x11890b4]
010b7efc 8b10                     mov edx, dword ptr [eax]
010b7efe 50                       push eax
010b7eff ff9234030000             call dword ptr [edx + 0x334]
010b7f05 50                       push eax
010b7f06 8d8520ffffff             lea eax, [ebp - 0xe0]
010b7f0c 50                       push eax
010b7f0d ff15e4104000             call dword ptr [0x4010e4]
010b7f13 8b08                     mov ecx, dword ptr [eax]
010b7f15 8d951cffffff             lea edx, [ebp - 0xe4]
010b7f1b 52                       push edx
010b7f1c 6a10                     push 0x10
010b7f1e 50                       push eax
010b7f1f 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b7f25 ff5140                   call dword ptr [ecx + 0x40]
010b7f28 85c0                     test eax, eax
010b7f2a dbe2                     fnclex 
010b7f2c 7d15                     jge 0x10b7f43
010b7f2e 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b7f34 6a40                     push 0x40
010b7f36 6868214500               push 0x452168
010b7f3b 51                       push ecx
010b7f3c 50                       push eax
010b7f3d ff15a0104000             call dword ptr [0x4010a0]
010b7f43 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b7f49 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b7f4f 51                       push ecx
010b7f50 50                       push eax
010b7f51 8b10                     mov edx, dword ptr [eax]
010b7f53 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b7f59 ff92a0000000             call dword ptr [edx + 0xa0]
010b7f5f 85c0                     test eax, eax
010b7f61 dbe2                     fnclex 
010b7f63 7d18                     jge 0x10b7f7d
010b7f65 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b7f6b 68a0000000               push 0xa0
010b7f70 68dc324500               push 0x4532dc
010b7f75 52                       push edx
010b7f76 50                       push eax
010b7f77 ff15a0104000             call dword ptr [0x4010a0]
010b7f7d 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b7f83 50                       push eax
010b7f84 ff1514124000             call dword ptr [0x401214]
010b7f8a dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b7f90 8d958cfeffff             lea edx, [ebp - 0x174]
010b7f96 8d4dac                   lea ecx, [ebp - 0x54]
010b7f99 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b7fa3 ff1518104000             call dword ptr [0x401018]
010b7fa9 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b7faf ff15ec124000             call dword ptr [0x4012ec]
010b7fb5 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b7fbb 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7fc1 51                       push ecx
010b7fc2 52                       push edx
010b7fc3 57                       push edi
010b7fc4 ff1560104000             call dword ptr [0x401060]
010b7fca a1b4901801               mov eax, dword ptr [0x11890b4]
010b7fcf 83c40c                   add esp, 0xc
010b7fd2 85c0                     test eax, eax
010b7fd4 7515                     jne 0x10b7feb
010b7fd6 68b4901801               push 0x11890b4
010b7fdb 687c044300               push 0x43047c
010b7fe0 ff1518124000             call dword ptr [0x401218]
010b7fe6 a1b4901801               mov eax, dword ptr [0x11890b4]
010b7feb 8b08                     mov ecx, dword ptr [eax]
010b7fed 50                       push eax
010b7fee ff9134030000             call dword ptr [ecx + 0x334]
010b7ff4 8d9520ffffff             lea edx, [ebp - 0xe0]
010b7ffa 50                       push eax
010b7ffb 52                       push edx
010b7ffc ff15e4104000             call dword ptr [0x4010e4]
010b8002 8b08                     mov ecx, dword ptr [eax]
010b8004 8d951cffffff             lea edx, [ebp - 0xe4]
010b800a 52                       push edx
010b800b 6a11                     push 0x11
010b800d 50                       push eax
010b800e 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b8014 ff5140                   call dword ptr [ecx + 0x40]
010b8017 85c0                     test eax, eax
010b8019 dbe2                     fnclex 
010b801b 7d15                     jge 0x10b8032
010b801d 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b8023 6a40                     push 0x40
010b8025 6868214500               push 0x452168
010b802a 51                       push ecx
010b802b 50                       push eax
010b802c ff15a0104000             call dword ptr [0x4010a0]
010b8032 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b8038 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b803e 51                       push ecx
010b803f 50                       push eax
010b8040 8b10                     mov edx, dword ptr [eax]
010b8042 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b8048 ff92a0000000             call dword ptr [edx + 0xa0]
010b804e 85c0                     test eax, eax
010b8050 dbe2                     fnclex 
010b8052 7d18                     jge 0x10b806c
010b8054 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b805a 68a0000000               push 0xa0
010b805f 68dc324500               push 0x4532dc
010b8064 52                       push edx
010b8065 50                       push eax
010b8066 ff15a0104000             call dword ptr [0x4010a0]
010b806c 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b8072 50                       push eax
010b8073 ff1514124000             call dword ptr [0x401214]
010b8079 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b807f 8d958cfeffff             lea edx, [ebp - 0x174]
010b8085 8d4d9c                   lea ecx, [ebp - 0x64]
010b8088 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b8092 ff1518104000             call dword ptr [0x401018]
010b8098 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b809e ff15ec124000             call dword ptr [0x4012ec]
010b80a4 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b80aa 8d9520ffffff             lea edx, [ebp - 0xe0]
010b80b0 51                       push ecx
010b80b1 52                       push edx
010b80b2 57                       push edi
010b80b3 ff1560104000             call dword ptr [0x401060]
010b80b9 a1b4901801               mov eax, dword ptr [0x11890b4]
010b80be 83c40c                   add esp, 0xc
010b80c1 85c0                     test eax, eax
010b80c3 7515                     jne 0x10b80da
010b80c5 68b4901801               push 0x11890b4
010b80ca 687c044300               push 0x43047c
010b80cf ff1518124000             call dword ptr [0x401218]
010b80d5 a1b4901801               mov eax, dword ptr [0x11890b4]
010b80da 8b08                     mov ecx, dword ptr [eax]
010b80dc 50                       push eax
010b80dd ff9134030000             call dword ptr [ecx + 0x334]
010b80e3 8d9520ffffff             lea edx, [ebp - 0xe0]
010b80e9 50                       push eax
010b80ea 52                       push edx
010b80eb ff15e4104000             call dword ptr [0x4010e4]
010b80f1 8b08                     mov ecx, dword ptr [eax]
010b80f3 8d951cffffff             lea edx, [ebp - 0xe4]
010b80f9 52                       push edx
010b80fa 6a12                     push 0x12
010b80fc 50                       push eax
010b80fd 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b8103 ff5140                   call dword ptr [ecx + 0x40]
010b8106 85c0                     test eax, eax
010b8108 dbe2                     fnclex 
010b810a 7d15                     jge 0x10b8121
010b810c 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b8112 6a40                     push 0x40
010b8114 6868214500               push 0x452168
010b8119 51                       push ecx
010b811a 50                       push eax
010b811b ff15a0104000             call dword ptr [0x4010a0]
010b8121 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b8127 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b812d 51                       push ecx
010b812e 50                       push eax
010b812f 8b10                     mov edx, dword ptr [eax]
010b8131 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b8137 ff92a0000000             call dword ptr [edx + 0xa0]
010b813d 85c0                     test eax, eax
010b813f dbe2                     fnclex 
010b8141 7d18                     jge 0x10b815b
010b8143 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b8149 68a0000000               push 0xa0
010b814e 68dc324500               push 0x4532dc
010b8153 52                       push edx
010b8154 50                       push eax
010b8155 ff15a0104000             call dword ptr [0x4010a0]
010b815b 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b8161 50                       push eax
010b8162 ff1514124000             call dword ptr [0x401214]
010b8168 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b816e 8d958cfeffff             lea edx, [ebp - 0x174]
010b8174 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b817a c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b8184 ff1518104000             call dword ptr [0x401018]
010b818a 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b8190 ff15ec124000             call dword ptr [0x4012ec]
010b8196 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b819c 8d9520ffffff             lea edx, [ebp - 0xe0]
010b81a2 51                       push ecx
010b81a3 52                       push edx
010b81a4 57                       push edi
010b81a5 ff1560104000             call dword ptr [0x401060]
010b81ab a1b4901801               mov eax, dword ptr [0x11890b4]
010b81b0 83c40c                   add esp, 0xc
010b81b3 85c0                     test eax, eax
010b81b5 7515                     jne 0x10b81cc
010b81b7 68b4901801               push 0x11890b4
010b81bc 687c044300               push 0x43047c
010b81c1 ff1518124000             call dword ptr [0x401218]
010b81c7 a1b4901801               mov eax, dword ptr [0x11890b4]
010b81cc 8b08                     mov ecx, dword ptr [eax]
010b81ce 50                       push eax
010b81cf ff9148030000             call dword ptr [ecx + 0x348]
010b81d5 8d9520ffffff             lea edx, [ebp - 0xe0]
010b81db 50                       push eax
010b81dc 52                       push edx
010b81dd ff15e4104000             call dword ptr [0x4010e4]
010b81e3 8b08                     mov ecx, dword ptr [eax]
010b81e5 8d951cffffff             lea edx, [ebp - 0xe4]
010b81eb 52                       push edx
010b81ec 6a12                     push 0x12
010b81ee 50                       push eax
010b81ef 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b81f5 ff5140                   call dword ptr [ecx + 0x40]
010b81f8 85c0                     test eax, eax
010b81fa dbe2                     fnclex 
010b81fc 7d15                     jge 0x10b8213
010b81fe 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b8204 6a40                     push 0x40
010b8206 6868214500               push 0x452168
010b820b 51                       push ecx
010b820c 50                       push eax
010b820d ff15a0104000             call dword ptr [0x4010a0]
010b8213 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b8219 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b821f 51                       push ecx
010b8220 50                       push eax
010b8221 8b10                     mov edx, dword ptr [eax]
010b8223 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b8229 ff5250                   call dword ptr [edx + 0x50]
010b822c 85c0                     test eax, eax
010b822e dbe2                     fnclex 
010b8230 7d15                     jge 0x10b8247
010b8232 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b8238 6a50                     push 0x50
010b823a 68f0074500               push 0x4507f0
010b823f 52                       push edx
010b8240 50                       push eax
010b8241 ff15a0104000             call dword ptr [0x4010a0]
010b8247 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b824d 50                       push eax
010b824e 68a0224500               push 0x4522a0
010b8253 ff1544114000             call dword ptr [0x401144]
010b8259 f7d8                     neg eax
010b825b 1bc0                     sbb eax, eax
010b825d 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b8263 40                       inc eax
010b8264 f7d8                     neg eax
010b8266 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b826c ff15ec124000             call dword ptr [0x4012ec]
010b8272 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b8278 8d9520ffffff             lea edx, [ebp - 0xe0]
010b827e 51                       push ecx
010b827f 52                       push edx
010b8280 57                       push edi
010b8281 ff1560104000             call dword ptr [0x401060]
010b8287 83c40c                   add esp, 0xc
010b828a 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b8292 7429                     je 0x10b82bd
010b8294 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b8297 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b829a 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b829d 50                       push eax
010b829e 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b82a1 51                       push ecx
010b82a2 52                       push edx
010b82a3 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b82a9 50                       push eax
010b82aa 8d559c                   lea edx, [ebp - 0x64]
010b82ad 51                       push ecx
010b82ae 8d45ac                   lea eax, [ebp - 0x54]
010b82b1 52                       push edx
010b82b2 50                       push eax
010b82b3 e808ee0100               call 0x10d70c0
010b82b8 e919020000               jmp 0x10b84d6
010b82bd a1b4901801               mov eax, dword ptr [0x11890b4]
010b82c2 85c0                     test eax, eax
010b82c4 7515                     jne 0x10b82db
010b82c6 68b4901801               push 0x11890b4
010b82cb 687c044300               push 0x43047c
010b82d0 ff1518124000             call dword ptr [0x401218]
010b82d6 a1b4901801               mov eax, dword ptr [0x11890b4]
010b82db 8b08                     mov ecx, dword ptr [eax]
010b82dd 50                       push eax
010b82de ff9148030000             call dword ptr [ecx + 0x348]
010b82e4 8d9520ffffff             lea edx, [ebp - 0xe0]
010b82ea 50                       push eax
010b82eb 52                       push edx
010b82ec ff15e4104000             call dword ptr [0x4010e4]
010b82f2 8b08                     mov ecx, dword ptr [eax]
010b82f4 8d951cffffff             lea edx, [ebp - 0xe4]
010b82fa 52                       push edx
010b82fb 6a12                     push 0x12
010b82fd 50                       push eax
010b82fe 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b8304 ff5140                   call dword ptr [ecx + 0x40]
010b8307 85c0                     test eax, eax
010b8309 dbe2                     fnclex 
010b830b 7d15                     jge 0x10b8322
010b830d 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b8313 6a40                     push 0x40
010b8315 6868214500               push 0x452168
010b831a 51                       push ecx
010b831b 50                       push eax
010b831c ff15a0104000             call dword ptr [0x4010a0]
010b8322 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b8328 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b832e 51                       push ecx
010b832f 50                       push eax
010b8330 8b10                     mov edx, dword ptr [eax]
010b8332 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b8338 ff5250                   call dword ptr [edx + 0x50]
010b833b 85c0                     test eax, eax
010b833d dbe2                     fnclex 
010b833f 7d15                     jge 0x10b8356
010b8341 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b8347 6a50                     push 0x50
010b8349 68f0074500               push 0x4507f0
010b834e 52                       push edx
010b834f 50                       push eax
010b8350 ff15a0104000             call dword ptr [0x4010a0]
010b8356 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b835c 50                       push eax
010b835d 68ec864500               push 0x4586ec
010b8362 ff1544114000             call dword ptr [0x401144]
010b8368 f7d8                     neg eax
010b836a 1bc0                     sbb eax, eax
010b836c 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b8372 40                       inc eax
010b8373 f7d8                     neg eax
010b8375 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b837b ff15ec124000             call dword ptr [0x4012ec]
010b8381 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b8387 8d9520ffffff             lea edx, [ebp - 0xe0]
010b838d 51                       push ecx
010b838e 52                       push edx
010b838f 57                       push edi
010b8390 ff1560104000             call dword ptr [0x401060]
010b8396 83c40c                   add esp, 0xc
010b8399 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b83a1 7429                     je 0x10b83cc
010b83a3 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b83a6 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b83a9 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b83ac 50                       push eax
010b83ad 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b83b0 51                       push ecx
010b83b1 52                       push edx
010b83b2 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b83b8 50                       push eax
010b83b9 8d559c                   lea edx, [ebp - 0x64]
010b83bc 51                       push ecx
010b83bd 8d45ac                   lea eax, [ebp - 0x54]
010b83c0 52                       push edx
010b83c1 50                       push eax
010b83c2 e8f9f00100               call 0x10d74c0
010b83c7 e90a010000               jmp 0x10b84d6
010b83cc a1b4901801               mov eax, dword ptr [0x11890b4]
010b83d1 85c0                     test eax, eax
010b83d3 7515                     jne 0x10b83ea
010b83d5 68b4901801               push 0x11890b4
010b83da 687c044300               push 0x43047c
010b83df ff1518124000             call dword ptr [0x401218]
010b83e5 a1b4901801               mov eax, dword ptr [0x11890b4]
010b83ea 8b08                     mov ecx, dword ptr [eax]
010b83ec 50                       push eax
010b83ed ff9148030000             call dword ptr [ecx + 0x348]
010b83f3 8d9520ffffff             lea edx, [ebp - 0xe0]
010b83f9 50                       push eax
010b83fa 52                       push edx
010b83fb ff15e4104000             call dword ptr [0x4010e4]
010b8401 8b08                     mov ecx, dword ptr [eax]
010b8403 8d951cffffff             lea edx, [ebp - 0xe4]
010b8409 52                       push edx
010b840a 6a12                     push 0x12
010b840c 50                       push eax
010b840d 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b8413 ff5140                   call dword ptr [ecx + 0x40]
010b8416 85c0                     test eax, eax
010b8418 dbe2                     fnclex 
010b841a 7d15                     jge 0x10b8431
010b841c 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b8422 6a40                     push 0x40
010b8424 6868214500               push 0x452168
010b8429 51                       push ecx
010b842a 50                       push eax
010b842b ff15a0104000             call dword ptr [0x4010a0]
010b8431 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b8437 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b843d 51                       push ecx
010b843e 50                       push eax
010b843f 8b10                     mov edx, dword ptr [eax]
010b8441 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b8447 ff5250                   call dword ptr [edx + 0x50]
010b844a 85c0                     test eax, eax
010b844c dbe2                     fnclex 
010b844e 7d15                     jge 0x10b8465
010b8450 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b8456 6a50                     push 0x50
010b8458 68f0074500               push 0x4507f0
010b845d 52                       push edx
010b845e 50                       push eax
010b845f ff15a0104000             call dword ptr [0x4010a0]
010b8465 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b846b 50                       push eax
010b846c 6888854500               push 0x458588
010b8471 ff1544114000             call dword ptr [0x401144]
010b8477 f7d8                     neg eax
010b8479 1bc0                     sbb eax, eax
010b847b 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b8481 40                       inc eax
010b8482 f7d8                     neg eax
010b8484 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b848a ff15ec124000             call dword ptr [0x4012ec]
010b8490 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b8496 8d9520ffffff             lea edx, [ebp - 0xe0]
010b849c 51                       push ecx
010b849d 52                       push edx
010b849e 57                       push edi
010b849f ff1560104000             call dword ptr [0x401060]
010b84a5 83c40c                   add esp, 0xc
010b84a8 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b84b0 7424                     je 0x10b84d6
010b84b2 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b84b5 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b84b8 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b84bb 50                       push eax
010b84bc 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b84bf 51                       push ecx
010b84c0 52                       push edx
010b84c1 8d8d6cffffff             lea ecx, [ebp - 0x94]
010b84c7 50                       push eax
010b84c8 8d559c                   lea edx, [ebp - 0x64]
010b84cb 51                       push ecx
010b84cc 8d45ac                   lea eax, [ebp - 0x54]
010b84cf 52                       push edx
010b84d0 50                       push eax
010b84d1 e8baed0300               call 0x10f7290
010b84d6 dd0550144000             fld qword ptr [0x401450]
010b84dc d9fa                     fsqrt 
010b84de 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b84e1 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b84e7 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b84f1 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b84f7 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b84fd 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b8503 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b8509 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b850f ffd6                     call esi
010b8511 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b8517 50                       push eax
010b8518 8d950cffffff             lea edx, [ebp - 0xf4]
010b851e 51                       push ecx
010b851f 52                       push edx
010b8520 ffd3                     call ebx
010b8522 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b8525 50                       push eax
010b8526 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b852c ffd6                     call esi
010b852e 50                       push eax
010b852f 8d856cfeffff             lea eax, [ebp - 0x194]
010b8535 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b853b 50                       push eax
010b853c 51                       push ecx
010b853d ffd3                     call ebx
010b853f 8d95ecfeffff             lea edx, [ebp - 0x114]
010b8545 50                       push eax
010b8546 52                       push edx
010b8547 ff1570124000             call dword ptr [0x401270]
010b854d 50                       push eax
010b854e ff154c124000             call dword ptr [0x40124c]
010b8554 d9fa                     fsqrt 
010b8556 8d853cfeffff             lea eax, [ebp - 0x1c4]
010b855c 8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010b8562 50                       push eax
010b8563 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b856d c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b8577 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b857d 51                       push ecx
010b857e 8d559c                   lea edx, [ebp - 0x64]
010b8581 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b8587 e9bc0d0000               jmp 0x10b9348
010b858c dd0550144000             fld qword ptr [0x401450]
010b8592 d9fa                     fsqrt 
010b8594 66833d2877180100         cmp word ptr [0x1187728], 0
010b859c 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b859f c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b85a9 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b85af 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b85b5 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b85bb 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b85c1 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b85c7 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b85cd 0f8481010000             je 0x10b8754
010b85d3 ffd6                     call esi
010b85d5 50                       push eax
010b85d6 8d958cfeffff             lea edx, [ebp - 0x174]
010b85dc 8d850cffffff             lea eax, [ebp - 0xf4]
010b85e2 52                       push edx
010b85e3 50                       push eax
010b85e4 ffd3                     call ebx
010b85e6 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b85e9 50                       push eax
010b85ea 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b85f0 ffd6                     call esi
010b85f2 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b85f8 50                       push eax
010b85f9 8d95fcfeffff             lea edx, [ebp - 0x104]
010b85ff 51                       push ecx
010b8600 52                       push edx
010b8601 ffd3                     call ebx
010b8603 50                       push eax
010b8604 8d85ecfeffff             lea eax, [ebp - 0x114]
010b860a 50                       push eax
010b860b ff1570124000             call dword ptr [0x401270]
010b8611 50                       push eax
010b8612 ff154c124000             call dword ptr [0x40124c]
010b8618 d9fa                     fsqrt 
010b861a 8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
010b8620 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b8626 51                       push ecx
010b8627 52                       push edx
010b8628 8d85dcfeffff             lea eax, [ebp - 0x124]
010b862e 6834851801               push 0x1188534
010b8633 50                       push eax
010b8634 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b863e c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b8648 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b864e dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b8654 ff15c0114000             call dword ptr [0x4011c0]
010b865a 8d8dccfeffff             lea ecx, [ebp - 0x134]
010b8660 50                       push eax
010b8661 51                       push ecx
010b8662 ff15a0114000             call dword ptr [0x4011a0]
010b8668 50                       push eax
010b8669 8d952cfeffff             lea edx, [ebp - 0x1d4]
010b866f 8d85bcfeffff             lea eax, [ebp - 0x144]
010b8675 52                       push edx
010b8676 50                       push eax
010b8677 ff15c0114000             call dword ptr [0x4011c0]
010b867d 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010b8683 8bd0                     mov edx, eax
010b8685 83c130                   add ecx, 0x30
010b8688 ff1518104000             call dword ptr [0x401018]
010b868e 8d8decfeffff             lea ecx, [ebp - 0x114]
010b8694 ff1524104000             call dword ptr [0x401024]
010b869a 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b869d 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b86a3 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b86a9 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b86af 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b86b5 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b86bb ffd6                     call esi
010b86bd 50                       push eax
010b86be 8d958cfeffff             lea edx, [ebp - 0x174]
010b86c4 8d850cffffff             lea eax, [ebp - 0xf4]
010b86ca 52                       push edx
010b86cb 50                       push eax
010b86cc ffd3                     call ebx
010b86ce 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b86d1 50                       push eax
010b86d2 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b86d8 ffd6                     call esi
010b86da 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b86e0 50                       push eax
010b86e1 8d95fcfeffff             lea edx, [ebp - 0x104]
010b86e7 51                       push ecx
010b86e8 52                       push edx
010b86e9 ffd3                     call ebx
010b86eb 50                       push eax
010b86ec 8d85ecfeffff             lea eax, [ebp - 0x114]
010b86f2 50                       push eax
010b86f3 ff1570124000             call dword ptr [0x401270]
010b86f9 50                       push eax
010b86fa ff154c124000             call dword ptr [0x40124c]
010b8700 d9fa                     fsqrt 
010b8702 8b0d20871801             mov ecx, dword ptr [0x1188720]
010b8708 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b8712 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b8718 83c130                   add ecx, 0x30
010b871b dd0550144000             fld qword ptr [0x401450]
010b8721 d9fa                     fsqrt 
010b8723 d8c9                     fmul st(1)
010b8725 833d0070180100           cmp dword ptr [0x1187000], 0
010b872c 7508                     jne 0x10b8736
010b872e dc35b0134000             fdiv qword ptr [0x4013b0]
010b8734 eb11                     jmp 0x10b8747
010b8736 ff35b4134000             push dword ptr [0x4013b4]
010b873c ff35b0134000             push dword ptr [0x4013b0]
010b8742 e85dea35ff               call 0x4171a4
010b8747 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b874d ddd8                     fstp st(0)
010b874f e9f70c0000               jmp 0x10b944b
010b8754 ffd6                     call esi
010b8756 50                       push eax
010b8757 8d958cfeffff             lea edx, [ebp - 0x174]
010b875d 8d850cffffff             lea eax, [ebp - 0xf4]
010b8763 52                       push edx
010b8764 50                       push eax
010b8765 ffd3                     call ebx
010b8767 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b876a 50                       push eax
010b876b 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b8771 ffd6                     call esi
010b8773 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b8779 50                       push eax
010b877a 8d95fcfeffff             lea edx, [ebp - 0x104]
010b8780 51                       push ecx
010b8781 52                       push edx
010b8782 ffd3                     call ebx
010b8784 50                       push eax
010b8785 8d85ecfeffff             lea eax, [ebp - 0x114]
010b878b 50                       push eax
010b878c ff1570124000             call dword ptr [0x401270]
010b8792 50                       push eax
010b8793 ff154c124000             call dword ptr [0x40124c]
010b8799 d9fa                     fsqrt 
010b879b 8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
010b87a1 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b87a7 51                       push ecx
010b87a8 52                       push edx
010b87a9 8d85dcfeffff             lea eax, [ebp - 0x124]
010b87af 68c0701801               push 0x11870c0
010b87b4 50                       push eax
010b87b5 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b87bf c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b87c9 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b87cf dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b87d5 ff15c0114000             call dword ptr [0x4011c0]
010b87db 8d8dccfeffff             lea ecx, [ebp - 0x134]
010b87e1 50                       push eax
010b87e2 51                       push ecx
010b87e3 ff15a0114000             call dword ptr [0x4011a0]
010b87e9 50                       push eax
010b87ea 8d952cfeffff             lea edx, [ebp - 0x1d4]
010b87f0 8d85bcfeffff             lea eax, [ebp - 0x144]
010b87f6 52                       push edx
010b87f7 50                       push eax
010b87f8 ff15c0114000             call dword ptr [0x4011c0]
010b87fe 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010b8804 8bd0                     mov edx, eax
010b8806 83c130                   add ecx, 0x30
010b8809 ff1518104000             call dword ptr [0x401018]
010b880f 8d8decfeffff             lea ecx, [ebp - 0x114]
010b8815 ff1524104000             call dword ptr [0x401024]
010b881b 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b881e 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b8824 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b882a 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b8830 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b8836 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b883c ffd6                     call esi
010b883e 50                       push eax
010b883f 8d958cfeffff             lea edx, [ebp - 0x174]
010b8845 8d850cffffff             lea eax, [ebp - 0xf4]
010b884b 52                       push edx
010b884c 50                       push eax
010b884d ffd3                     call ebx
010b884f 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b8852 50                       push eax
010b8853 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b8859 ffd6                     call esi
010b885b 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b8861 50                       push eax
010b8862 8d95fcfeffff             lea edx, [ebp - 0x104]
010b8868 51                       push ecx
010b8869 52                       push edx
010b886a ffd3                     call ebx
010b886c 50                       push eax
010b886d 8d85ecfeffff             lea eax, [ebp - 0x114]
010b8873 50                       push eax
010b8874 ff1570124000             call dword ptr [0x401270]
010b887a 50                       push eax
010b887b ff154c124000             call dword ptr [0x40124c]
010b8881 d9fa                     fsqrt 
010b8883 8b0d20871801             mov ecx, dword ptr [0x1188720]
010b8889 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b888f 83c130                   add ecx, 0x30
010b8892 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b889c dd0550144000             fld qword ptr [0x401450]
010b88a2 d9fa                     fsqrt 
010b88a4 d8c9                     fmul st(1)
010b88a6 833d0070180100           cmp dword ptr [0x1187000], 0
010b88ad 7508                     jne 0x10b88b7
010b88af dc35b0134000             fdiv qword ptr [0x4013b0]
010b88b5 eb11                     jmp 0x10b88c8
010b88b7 ff35b4134000             push dword ptr [0x4013b4]
010b88bd ff35b0134000             push dword ptr [0x4013b0]
010b88c3 e8dce835ff               call 0x4171a4
010b88c8 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b88ce ddd8                     fstp st(0)
010b88d0 ff1518104000             call dword ptr [0x401018]
010b88d6 8d8decfeffff             lea ecx, [ebp - 0x114]
010b88dc ff1524104000             call dword ptr [0x401024]
010b88e2 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b88e5 8b4538                   mov eax, dword ptr [ebp + 0x38]
010b88e8 8b4d34                   mov ecx, dword ptr [ebp + 0x34]
010b88eb 52                       push edx
010b88ec 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b88ef 50                       push eax
010b88f0 51                       push ecx
010b88f1 52                       push edx
010b88f2 6834751801               push 0x1187534
010b88f7 8d850cffffff             lea eax, [ebp - 0xf4]
010b88fd 68dc721801               push 0x11872dc
010b8902 50                       push eax
010b8903 ff1570124000             call dword ptr [0x401270]
010b8909 50                       push eax
010b890a 68c0701801               push 0x11870c0
010b890f e8fc400400               call 0x10fca10
010b8914 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010b891a ff1524104000             call dword ptr [0x401024]
010b8920 dd0550144000             fld qword ptr [0x401450]
010b8926 d9fa                     fsqrt 
010b8928 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b892b 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b8931 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b893b 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b8941 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b8947 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b894d 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b8953 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b8959 ffd6                     call esi
010b895b 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b8961 50                       push eax
010b8962 8d950cffffff             lea edx, [ebp - 0xf4]
010b8968 51                       push ecx
010b8969 52                       push edx
010b896a ffd3                     call ebx
010b896c 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b896f 50                       push eax
010b8970 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b8976 ffd6                     call esi
010b8978 50                       push eax
010b8979 8d856cfeffff             lea eax, [ebp - 0x194]
010b897f 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b8985 50                       push eax
010b8986 51                       push ecx
010b8987 ffd3                     call ebx
010b8989 8d95ecfeffff             lea edx, [ebp - 0x114]
010b898f 50                       push eax
010b8990 52                       push edx
010b8991 ff1570124000             call dword ptr [0x401270]
010b8997 50                       push eax
010b8998 ff154c124000             call dword ptr [0x40124c]
010b899e d9fa                     fsqrt 
010b89a0 8d853cfeffff             lea eax, [ebp - 0x1c4]
010b89a6 8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010b89ac 50                       push eax
010b89ad 51                       push ecx
010b89ae 8d95dcfeffff             lea edx, [ebp - 0x124]
010b89b4 68c0701801               push 0x11870c0
010b89b9 52                       push edx
010b89ba c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b89c4 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b89ce 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b89d4 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b89da ff15c0114000             call dword ptr [0x4011c0]
010b89e0 50                       push eax
010b89e1 8d85ccfeffff             lea eax, [ebp - 0x134]
010b89e7 50                       push eax
010b89e8 ff15a0114000             call dword ptr [0x4011a0]
010b89ee 8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010b89f4 50                       push eax
010b89f5 8d95bcfeffff             lea edx, [ebp - 0x144]
010b89fb 51                       push ecx
010b89fc 52                       push edx
010b89fd ff15c0114000             call dword ptr [0x4011c0]
010b8a03 8bd0                     mov edx, eax
010b8a05 a13c871801               mov eax, dword ptr [0x118873c]
010b8a0a 8d4850                   lea ecx, [eax + 0x50]
010b8a0d ff1518104000             call dword ptr [0x401018]
010b8a13 8d8decfeffff             lea ecx, [ebp - 0x114]
010b8a19 ff1524104000             call dword ptr [0x401024]
010b8a1f 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b8a22 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b8a28 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b8a2e 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b8a34 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b8a3a 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b8a40 ffd6                     call esi
010b8a42 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b8a48 50                       push eax
010b8a49 8d950cffffff             lea edx, [ebp - 0xf4]
010b8a4f 51                       push ecx
010b8a50 52                       push edx
010b8a51 ffd3                     call ebx
010b8a53 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b8a56 50                       push eax
010b8a57 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b8a5d ffd6                     call esi
010b8a5f 50                       push eax
010b8a60 8d856cfeffff             lea eax, [ebp - 0x194]
010b8a66 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b8a6c 50                       push eax
010b8a6d 51                       push ecx
010b8a6e ffd3                     call ebx
010b8a70 8d95ecfeffff             lea edx, [ebp - 0x114]
010b8a76 50                       push eax
010b8a77 52                       push edx
010b8a78 ff1570124000             call dword ptr [0x401270]
010b8a7e 50                       push eax
010b8a7f ff154c124000             call dword ptr [0x40124c]
010b8a85 d9fa                     fsqrt 
010b8a87 a120871801               mov eax, dword ptr [0x1188720]
010b8a8c c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b8a96 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b8a9c 8d4850                   lea ecx, [eax + 0x50]
010b8a9f dd0550144000             fld qword ptr [0x401450]
010b8aa5 d9fa                     fsqrt 
010b8aa7 d8c9                     fmul st(1)
010b8aa9 833d0070180100           cmp dword ptr [0x1187000], 0
010b8ab0 7508                     jne 0x10b8aba
010b8ab2 dc35b0134000             fdiv qword ptr [0x4013b0]
010b8ab8 eb11                     jmp 0x10b8acb
010b8aba ff35b4134000             push dword ptr [0x4013b4]
010b8ac0 ff35b0134000             push dword ptr [0x4013b0]
010b8ac6 e8d9e635ff               call 0x4171a4
010b8acb dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b8ad1 ddd8                     fstp st(0)
010b8ad3 e973090000               jmp 0x10b944b
010b8ad8 a1b4901801               mov eax, dword ptr [0x11890b4]
010b8add 85c0                     test eax, eax
010b8adf 7515                     jne 0x10b8af6
010b8ae1 68b4901801               push 0x11890b4
010b8ae6 687c044300               push 0x43047c
010b8aeb ff1518124000             call dword ptr [0x401218]
010b8af1 a1b4901801               mov eax, dword ptr [0x11890b4]
010b8af6 8b08                     mov ecx, dword ptr [eax]
010b8af8 50                       push eax
010b8af9 ff9134030000             call dword ptr [ecx + 0x334]
010b8aff 8d9520ffffff             lea edx, [ebp - 0xe0]
010b8b05 50                       push eax
010b8b06 52                       push edx
010b8b07 ff15e4104000             call dword ptr [0x4010e4]
010b8b0d 8b08                     mov ecx, dword ptr [eax]
010b8b0f 8d951cffffff             lea edx, [ebp - 0xe4]
010b8b15 52                       push edx
010b8b16 6a10                     push 0x10
010b8b18 50                       push eax
010b8b19 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b8b1f ff5140                   call dword ptr [ecx + 0x40]
010b8b22 85c0                     test eax, eax
010b8b24 dbe2                     fnclex 
010b8b26 7d15                     jge 0x10b8b3d
010b8b28 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b8b2e 6a40                     push 0x40
010b8b30 6868214500               push 0x452168
010b8b35 51                       push ecx
010b8b36 50                       push eax
010b8b37 ff15a0104000             call dword ptr [0x4010a0]
010b8b3d 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b8b43 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b8b49 51                       push ecx
010b8b4a 50                       push eax
010b8b4b 8b10                     mov edx, dword ptr [eax]
010b8b4d 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b8b53 ff92a0000000             call dword ptr [edx + 0xa0]
010b8b59 85c0                     test eax, eax
010b8b5b dbe2                     fnclex 
010b8b5d 7d18                     jge 0x10b8b77
010b8b5f 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b8b65 68a0000000               push 0xa0
010b8b6a 68dc324500               push 0x4532dc
010b8b6f 52                       push edx
010b8b70 50                       push eax
010b8b71 ff15a0104000             call dword ptr [0x4010a0]
010b8b77 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b8b7d 50                       push eax
010b8b7e ff1514124000             call dword ptr [0x401214]
010b8b84 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b8b8a 8d958cfeffff             lea edx, [ebp - 0x174]
010b8b90 8d4d9c                   lea ecx, [ebp - 0x64]
010b8b93 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b8b9d ff1518104000             call dword ptr [0x401018]
010b8ba3 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b8ba9 ff15ec124000             call dword ptr [0x4012ec]
010b8baf 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b8bb5 8d9520ffffff             lea edx, [ebp - 0xe0]
010b8bbb 51                       push ecx
010b8bbc 52                       push edx
010b8bbd 57                       push edi
010b8bbe ff1560104000             call dword ptr [0x401060]
010b8bc4 a1b4901801               mov eax, dword ptr [0x11890b4]
010b8bc9 83c40c                   add esp, 0xc
010b8bcc 85c0                     test eax, eax
010b8bce 7515                     jne 0x10b8be5
010b8bd0 68b4901801               push 0x11890b4
010b8bd5 687c044300               push 0x43047c
010b8bda ff1518124000             call dword ptr [0x401218]
010b8be0 a1b4901801               mov eax, dword ptr [0x11890b4]
010b8be5 8b08                     mov ecx, dword ptr [eax]
010b8be7 50                       push eax
010b8be8 ff9134030000             call dword ptr [ecx + 0x334]
010b8bee 8d9520ffffff             lea edx, [ebp - 0xe0]
010b8bf4 50                       push eax
010b8bf5 52                       push edx
010b8bf6 ff15e4104000             call dword ptr [0x4010e4]
010b8bfc 8b08                     mov ecx, dword ptr [eax]
010b8bfe 8d951cffffff             lea edx, [ebp - 0xe4]
010b8c04 52                       push edx
010b8c05 6a11                     push 0x11
010b8c07 50                       push eax
010b8c08 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b8c0e ff5140                   call dword ptr [ecx + 0x40]
010b8c11 85c0                     test eax, eax
010b8c13 dbe2                     fnclex 
010b8c15 7d15                     jge 0x10b8c2c
010b8c17 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b8c1d 6a40                     push 0x40
010b8c1f 6868214500               push 0x452168
010b8c24 51                       push ecx
010b8c25 50                       push eax
010b8c26 ff15a0104000             call dword ptr [0x4010a0]
010b8c2c 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b8c32 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b8c38 51                       push ecx
010b8c39 50                       push eax
010b8c3a 8b10                     mov edx, dword ptr [eax]
010b8c3c 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b8c42 ff92a0000000             call dword ptr [edx + 0xa0]
010b8c48 85c0                     test eax, eax
010b8c4a dbe2                     fnclex 
010b8c4c 7d18                     jge 0x10b8c66
010b8c4e 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b8c54 68a0000000               push 0xa0
010b8c59 68dc324500               push 0x4532dc
010b8c5e 52                       push edx
010b8c5f 50                       push eax
010b8c60 ff15a0104000             call dword ptr [0x4010a0]
010b8c66 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b8c6c 50                       push eax
010b8c6d ff1514124000             call dword ptr [0x401214]
010b8c73 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b8c79 8d958cfeffff             lea edx, [ebp - 0x174]
010b8c7f 8d8d7cffffff             lea ecx, [ebp - 0x84]
010b8c85 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b8c8f ff1518104000             call dword ptr [0x401018]
010b8c95 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b8c9b ff15ec124000             call dword ptr [0x4012ec]
010b8ca1 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b8ca7 8d9520ffffff             lea edx, [ebp - 0xe0]
010b8cad 51                       push ecx
010b8cae 52                       push edx
010b8caf 57                       push edi
010b8cb0 ff1560104000             call dword ptr [0x401060]
010b8cb6 a1b4901801               mov eax, dword ptr [0x11890b4]
010b8cbb 83c40c                   add esp, 0xc
010b8cbe 85c0                     test eax, eax
010b8cc0 7515                     jne 0x10b8cd7
010b8cc2 68b4901801               push 0x11890b4
010b8cc7 687c044300               push 0x43047c
010b8ccc ff1518124000             call dword ptr [0x401218]
010b8cd2 a1b4901801               mov eax, dword ptr [0x11890b4]
010b8cd7 8b08                     mov ecx, dword ptr [eax]
010b8cd9 50                       push eax
010b8cda ff9134030000             call dword ptr [ecx + 0x334]
010b8ce0 8d9520ffffff             lea edx, [ebp - 0xe0]
010b8ce6 50                       push eax
010b8ce7 52                       push edx
010b8ce8 ff15e4104000             call dword ptr [0x4010e4]
010b8cee 8b08                     mov ecx, dword ptr [eax]
010b8cf0 8d951cffffff             lea edx, [ebp - 0xe4]
010b8cf6 52                       push edx
010b8cf7 6a12                     push 0x12
010b8cf9 50                       push eax
010b8cfa 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b8d00 ff5140                   call dword ptr [ecx + 0x40]
010b8d03 85c0                     test eax, eax
010b8d05 dbe2                     fnclex 
010b8d07 7d15                     jge 0x10b8d1e
010b8d09 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b8d0f 6a40                     push 0x40
010b8d11 6868214500               push 0x452168
010b8d16 51                       push ecx
010b8d17 50                       push eax
010b8d18 ff15a0104000             call dword ptr [0x4010a0]
010b8d1e 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b8d24 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b8d2a 51                       push ecx
010b8d2b 50                       push eax
010b8d2c 8b10                     mov edx, dword ptr [eax]
010b8d2e 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b8d34 ff92a0000000             call dword ptr [edx + 0xa0]
010b8d3a 85c0                     test eax, eax
010b8d3c dbe2                     fnclex 
010b8d3e 7d18                     jge 0x10b8d58
010b8d40 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b8d46 68a0000000               push 0xa0
010b8d4b 68dc324500               push 0x4532dc
010b8d50 52                       push edx
010b8d51 50                       push eax
010b8d52 ff15a0104000             call dword ptr [0x4010a0]
010b8d58 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b8d5e 50                       push eax
010b8d5f ff1514124000             call dword ptr [0x401214]
010b8d65 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b8d6b 8d958cfeffff             lea edx, [ebp - 0x174]
010b8d71 8d4de0                   lea ecx, [ebp - 0x20]
010b8d74 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b8d7e ff1518104000             call dword ptr [0x401018]
010b8d84 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b8d8a ff15ec124000             call dword ptr [0x4012ec]
010b8d90 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b8d96 8d9520ffffff             lea edx, [ebp - 0xe0]
010b8d9c 51                       push ecx
010b8d9d 52                       push edx
010b8d9e 57                       push edi
010b8d9f ff1560104000             call dword ptr [0x401060]
010b8da5 dd0550144000             fld qword ptr [0x401450]
010b8dab d9fa                     fsqrt 
010b8dad 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b8db0 83c40c                   add esp, 0xc
010b8db3 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b8db9 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b8dc3 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b8dc9 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b8dcf 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b8dd5 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b8ddb dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b8de1 ffd6                     call esi
010b8de3 50                       push eax
010b8de4 8d858cfeffff             lea eax, [ebp - 0x174]
010b8dea 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010b8df0 50                       push eax
010b8df1 51                       push ecx
010b8df2 ffd3                     call ebx
010b8df4 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b8df7 50                       push eax
010b8df8 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b8dfe ffd6                     call esi
010b8e00 50                       push eax
010b8e01 8d956cfeffff             lea edx, [ebp - 0x194]
010b8e07 8d85fcfeffff             lea eax, [ebp - 0x104]
010b8e0d 52                       push edx
010b8e0e 50                       push eax
010b8e0f ffd3                     call ebx
010b8e11 8d8decfeffff             lea ecx, [ebp - 0x114]
010b8e17 50                       push eax
010b8e18 51                       push ecx
010b8e19 ff1570124000             call dword ptr [0x401270]
010b8e1f 50                       push eax
010b8e20 ff154c124000             call dword ptr [0x40124c]
010b8e26 d9fa                     fsqrt 
010b8e28 8d953cfeffff             lea edx, [ebp - 0x1c4]
010b8e2e 8d854cfeffff             lea eax, [ebp - 0x1b4]
010b8e34 52                       push edx
010b8e35 8d4d9c                   lea ecx, [ebp - 0x64]
010b8e38 50                       push eax
010b8e39 8d95dcfeffff             lea edx, [ebp - 0x124]
010b8e3f 51                       push ecx
010b8e40 52                       push edx
010b8e41 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b8e4b c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b8e55 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b8e5b dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b8e61 ff15c0114000             call dword ptr [0x4011c0]
010b8e67 50                       push eax
010b8e68 8d85ccfeffff             lea eax, [ebp - 0x134]
010b8e6e 50                       push eax
010b8e6f ff15a0114000             call dword ptr [0x4011a0]
010b8e75 8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010b8e7b 50                       push eax
010b8e7c 8d95bcfeffff             lea edx, [ebp - 0x144]
010b8e82 51                       push ecx
010b8e83 52                       push edx
010b8e84 ff15c0114000             call dword ptr [0x4011c0]
010b8e8a 8bd0                     mov edx, eax
010b8e8c a13c871801               mov eax, dword ptr [0x118873c]
010b8e91 8d4830                   lea ecx, [eax + 0x30]
010b8e94 ff1518104000             call dword ptr [0x401018]
010b8e9a 8d8decfeffff             lea ecx, [ebp - 0x114]
010b8ea0 ff1524104000             call dword ptr [0x401024]
010b8ea6 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b8eac 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b8eaf 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b8eb5 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b8ebb 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b8ec1 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b8ec7 ffd6                     call esi
010b8ec9 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b8ecf 50                       push eax
010b8ed0 8d950cffffff             lea edx, [ebp - 0xf4]
010b8ed6 51                       push ecx
010b8ed7 52                       push edx
010b8ed8 ffd3                     call ebx
010b8eda 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b8edd 50                       push eax
010b8ede 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b8ee4 ffd6                     call esi
010b8ee6 50                       push eax
010b8ee7 8d856cfeffff             lea eax, [ebp - 0x194]
010b8eed 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b8ef3 50                       push eax
010b8ef4 51                       push ecx
010b8ef5 ffd3                     call ebx
010b8ef7 8d95ecfeffff             lea edx, [ebp - 0x114]
010b8efd 50                       push eax
010b8efe 52                       push edx
010b8eff ff1570124000             call dword ptr [0x401270]
010b8f05 50                       push eax
010b8f06 ff154c124000             call dword ptr [0x40124c]
010b8f0c d9fa                     fsqrt 
010b8f0e a120871801               mov eax, dword ptr [0x1188720]
010b8f13 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b8f19 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b8f23 8d4830                   lea ecx, [eax + 0x30]
010b8f26 dd0550144000             fld qword ptr [0x401450]
010b8f2c d9fa                     fsqrt 
010b8f2e d8c9                     fmul st(1)
010b8f30 833d0070180100           cmp dword ptr [0x1187000], 0
010b8f37 7508                     jne 0x10b8f41
010b8f39 dc35b0134000             fdiv qword ptr [0x4013b0]
010b8f3f eb11                     jmp 0x10b8f52
010b8f41 ff35b4134000             push dword ptr [0x4013b4]
010b8f47 ff35b0134000             push dword ptr [0x4013b0]
010b8f4d e852e235ff               call 0x4171a4
010b8f52 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b8f58 ddd8                     fstp st(0)
010b8f5a ff1518104000             call dword ptr [0x401018]
010b8f60 8d8decfeffff             lea ecx, [ebp - 0x114]
010b8f66 ff1524104000             call dword ptr [0x401024]
010b8f6c a1b4901801               mov eax, dword ptr [0x11890b4]
010b8f71 85c0                     test eax, eax
010b8f73 7515                     jne 0x10b8f8a
010b8f75 68b4901801               push 0x11890b4
010b8f7a 687c044300               push 0x43047c
010b8f7f ff1518124000             call dword ptr [0x401218]
010b8f85 a1b4901801               mov eax, dword ptr [0x11890b4]
010b8f8a 8b08                     mov ecx, dword ptr [eax]
010b8f8c 50                       push eax
010b8f8d ff9148030000             call dword ptr [ecx + 0x348]
010b8f93 8d9520ffffff             lea edx, [ebp - 0xe0]
010b8f99 50                       push eax
010b8f9a 52                       push edx
010b8f9b ff15e4104000             call dword ptr [0x4010e4]
010b8fa1 8b08                     mov ecx, dword ptr [eax]
010b8fa3 8d951cffffff             lea edx, [ebp - 0xe4]
010b8fa9 52                       push edx
010b8faa 6a12                     push 0x12
010b8fac 50                       push eax
010b8fad 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b8fb3 ff5140                   call dword ptr [ecx + 0x40]
010b8fb6 85c0                     test eax, eax
010b8fb8 dbe2                     fnclex 
010b8fba 7d15                     jge 0x10b8fd1
010b8fbc 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b8fc2 6a40                     push 0x40
010b8fc4 6868214500               push 0x452168
010b8fc9 51                       push ecx
010b8fca 50                       push eax
010b8fcb ff15a0104000             call dword ptr [0x4010a0]
010b8fd1 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b8fd7 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b8fdd 51                       push ecx
010b8fde 50                       push eax
010b8fdf 8b10                     mov edx, dword ptr [eax]
010b8fe1 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b8fe7 ff5250                   call dword ptr [edx + 0x50]
010b8fea 85c0                     test eax, eax
010b8fec dbe2                     fnclex 
010b8fee 7d15                     jge 0x10b9005
010b8ff0 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b8ff6 6a50                     push 0x50
010b8ff8 68f0074500               push 0x4507f0
010b8ffd 52                       push edx
010b8ffe 50                       push eax
010b8fff ff15a0104000             call dword ptr [0x4010a0]
010b9005 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b900b 50                       push eax
010b900c 68a0224500               push 0x4522a0
010b9011 ff1544114000             call dword ptr [0x401144]
010b9017 f7d8                     neg eax
010b9019 1bc0                     sbb eax, eax
010b901b 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b9021 40                       inc eax
010b9022 f7d8                     neg eax
010b9024 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b902a ff15ec124000             call dword ptr [0x4012ec]
010b9030 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b9036 8d9520ffffff             lea edx, [ebp - 0xe0]
010b903c 51                       push ecx
010b903d 52                       push edx
010b903e 57                       push edi
010b903f ff1560104000             call dword ptr [0x401060]
010b9045 83c40c                   add esp, 0xc
010b9048 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b9050 7429                     je 0x10b907b
010b9052 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b9055 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b9058 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b905b 50                       push eax
010b905c 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b905f 51                       push ecx
010b9060 52                       push edx
010b9061 8d4de0                   lea ecx, [ebp - 0x20]
010b9064 50                       push eax
010b9065 8d957cffffff             lea edx, [ebp - 0x84]
010b906b 51                       push ecx
010b906c 8d459c                   lea eax, [ebp - 0x64]
010b906f 52                       push edx
010b9070 50                       push eax
010b9071 e84ae00100               call 0x10d70c0
010b9076 e919020000               jmp 0x10b9294
010b907b a1b4901801               mov eax, dword ptr [0x11890b4]
010b9080 85c0                     test eax, eax
010b9082 7515                     jne 0x10b9099
010b9084 68b4901801               push 0x11890b4
010b9089 687c044300               push 0x43047c
010b908e ff1518124000             call dword ptr [0x401218]
010b9094 a1b4901801               mov eax, dword ptr [0x11890b4]
010b9099 8b08                     mov ecx, dword ptr [eax]
010b909b 50                       push eax
010b909c ff9148030000             call dword ptr [ecx + 0x348]
010b90a2 8d9520ffffff             lea edx, [ebp - 0xe0]
010b90a8 50                       push eax
010b90a9 52                       push edx
010b90aa ff15e4104000             call dword ptr [0x4010e4]
010b90b0 8b08                     mov ecx, dword ptr [eax]
010b90b2 8d951cffffff             lea edx, [ebp - 0xe4]
010b90b8 52                       push edx
010b90b9 6a12                     push 0x12
010b90bb 50                       push eax
010b90bc 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b90c2 ff5140                   call dword ptr [ecx + 0x40]
010b90c5 85c0                     test eax, eax
010b90c7 dbe2                     fnclex 
010b90c9 7d15                     jge 0x10b90e0
010b90cb 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b90d1 6a40                     push 0x40
010b90d3 6868214500               push 0x452168
010b90d8 51                       push ecx
010b90d9 50                       push eax
010b90da ff15a0104000             call dword ptr [0x4010a0]
010b90e0 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b90e6 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b90ec 51                       push ecx
010b90ed 50                       push eax
010b90ee 8b10                     mov edx, dword ptr [eax]
010b90f0 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b90f6 ff5250                   call dword ptr [edx + 0x50]
010b90f9 85c0                     test eax, eax
010b90fb dbe2                     fnclex 
010b90fd 7d15                     jge 0x10b9114
010b90ff 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b9105 6a50                     push 0x50
010b9107 68f0074500               push 0x4507f0
010b910c 52                       push edx
010b910d 50                       push eax
010b910e ff15a0104000             call dword ptr [0x4010a0]
010b9114 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b911a 50                       push eax
010b911b 68ec864500               push 0x4586ec
010b9120 ff1544114000             call dword ptr [0x401144]
010b9126 f7d8                     neg eax
010b9128 1bc0                     sbb eax, eax
010b912a 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b9130 40                       inc eax
010b9131 f7d8                     neg eax
010b9133 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b9139 ff15ec124000             call dword ptr [0x4012ec]
010b913f 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b9145 8d9520ffffff             lea edx, [ebp - 0xe0]
010b914b 51                       push ecx
010b914c 52                       push edx
010b914d 57                       push edi
010b914e ff1560104000             call dword ptr [0x401060]
010b9154 83c40c                   add esp, 0xc
010b9157 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b915f 7429                     je 0x10b918a
010b9161 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b9164 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b9167 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b916a 50                       push eax
010b916b 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b916e 51                       push ecx
010b916f 52                       push edx
010b9170 8d4de0                   lea ecx, [ebp - 0x20]
010b9173 50                       push eax
010b9174 8d957cffffff             lea edx, [ebp - 0x84]
010b917a 51                       push ecx
010b917b 8d459c                   lea eax, [ebp - 0x64]
010b917e 52                       push edx
010b917f 50                       push eax
010b9180 e83be30100               call 0x10d74c0
010b9185 e90a010000               jmp 0x10b9294
010b918a a1b4901801               mov eax, dword ptr [0x11890b4]
010b918f 85c0                     test eax, eax
010b9191 7515                     jne 0x10b91a8
010b9193 68b4901801               push 0x11890b4
010b9198 687c044300               push 0x43047c
010b919d ff1518124000             call dword ptr [0x401218]
010b91a3 a1b4901801               mov eax, dword ptr [0x11890b4]
010b91a8 8b08                     mov ecx, dword ptr [eax]
010b91aa 50                       push eax
010b91ab ff9148030000             call dword ptr [ecx + 0x348]
010b91b1 8d9520ffffff             lea edx, [ebp - 0xe0]
010b91b7 50                       push eax
010b91b8 52                       push edx
010b91b9 ff15e4104000             call dword ptr [0x4010e4]
010b91bf 8b08                     mov ecx, dword ptr [eax]
010b91c1 8d951cffffff             lea edx, [ebp - 0xe4]
010b91c7 52                       push edx
010b91c8 6a12                     push 0x12
010b91ca 50                       push eax
010b91cb 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b91d1 ff5140                   call dword ptr [ecx + 0x40]
010b91d4 85c0                     test eax, eax
010b91d6 dbe2                     fnclex 
010b91d8 7d15                     jge 0x10b91ef
010b91da 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b91e0 6a40                     push 0x40
010b91e2 6868214500               push 0x452168
010b91e7 51                       push ecx
010b91e8 50                       push eax
010b91e9 ff15a0104000             call dword ptr [0x4010a0]
010b91ef 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b91f5 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b91fb 51                       push ecx
010b91fc 50                       push eax
010b91fd 8b10                     mov edx, dword ptr [eax]
010b91ff 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b9205 ff5250                   call dword ptr [edx + 0x50]
010b9208 85c0                     test eax, eax
010b920a dbe2                     fnclex 
010b920c 7d15                     jge 0x10b9223
010b920e 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b9214 6a50                     push 0x50
010b9216 68f0074500               push 0x4507f0
010b921b 52                       push edx
010b921c 50                       push eax
010b921d ff15a0104000             call dword ptr [0x4010a0]
010b9223 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b9229 50                       push eax
010b922a 6888854500               push 0x458588
010b922f ff1544114000             call dword ptr [0x401144]
010b9235 f7d8                     neg eax
010b9237 1bc0                     sbb eax, eax
010b9239 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b923f 40                       inc eax
010b9240 f7d8                     neg eax
010b9242 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b9248 ff15ec124000             call dword ptr [0x4012ec]
010b924e 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b9254 8d9520ffffff             lea edx, [ebp - 0xe0]
010b925a 51                       push ecx
010b925b 52                       push edx
010b925c 57                       push edi
010b925d ff1560104000             call dword ptr [0x401060]
010b9263 83c40c                   add esp, 0xc
010b9266 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b926e 7424                     je 0x10b9294
010b9270 8b453c                   mov eax, dword ptr [ebp + 0x3c]
010b9273 8b4d38                   mov ecx, dword ptr [ebp + 0x38]
010b9276 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b9279 50                       push eax
010b927a 8b4530                   mov eax, dword ptr [ebp + 0x30]
010b927d 51                       push ecx
010b927e 52                       push edx
010b927f 8d4de0                   lea ecx, [ebp - 0x20]
010b9282 50                       push eax
010b9283 8d957cffffff             lea edx, [ebp - 0x84]
010b9289 51                       push ecx
010b928a 8d459c                   lea eax, [ebp - 0x64]
010b928d 52                       push edx
010b928e 50                       push eax
010b928f e8fcdf0300               call 0x10f7290
010b9294 dd0550144000             fld qword ptr [0x401450]
010b929a d9fa                     fsqrt 
010b929c 8b5530                   mov edx, dword ptr [ebp + 0x30]
010b929f 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b92a5 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b92af 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b92b5 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b92bb 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b92c1 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b92c7 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b92cd ffd6                     call esi
010b92cf 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b92d5 50                       push eax
010b92d6 8d950cffffff             lea edx, [ebp - 0xf4]
010b92dc 51                       push ecx
010b92dd 52                       push edx
010b92de ffd3                     call ebx
010b92e0 8b5534                   mov edx, dword ptr [ebp + 0x34]
010b92e3 50                       push eax
010b92e4 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b92ea ffd6                     call esi
010b92ec 50                       push eax
010b92ed 8d856cfeffff             lea eax, [ebp - 0x194]
010b92f3 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b92f9 50                       push eax
010b92fa 51                       push ecx
010b92fb ffd3                     call ebx
010b92fd 8d95ecfeffff             lea edx, [ebp - 0x114]
010b9303 50                       push eax
010b9304 52                       push edx
010b9305 ff1570124000             call dword ptr [0x401270]
010b930b 50                       push eax
010b930c ff154c124000             call dword ptr [0x40124c]
010b9312 d9fa                     fsqrt 
010b9314 8d853cfeffff             lea eax, [ebp - 0x1c4]
010b931a 8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010b9320 50                       push eax
010b9321 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b932b c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b9335 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b933b 51                       push ecx
010b933c 8d957cffffff             lea edx, [ebp - 0x84]
010b9342 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b9348 8d85dcfeffff             lea eax, [ebp - 0x124]
010b934e 52                       push edx
010b934f 50                       push eax
010b9350 ff15c0114000             call dword ptr [0x4011c0]
010b9356 8d8dccfeffff             lea ecx, [ebp - 0x134]
010b935c 50                       push eax
010b935d 51                       push ecx
010b935e ff15a0114000             call dword ptr [0x4011a0]
010b9364 50                       push eax
010b9365 8d952cfeffff             lea edx, [ebp - 0x1d4]
010b936b 8d85bcfeffff             lea eax, [ebp - 0x144]
010b9371 52                       push edx
010b9372 50                       push eax
010b9373 ff15c0114000             call dword ptr [0x4011c0]
010b9379 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010b937f 8bd0                     mov edx, eax
010b9381 83c150                   add ecx, 0x50
010b9384 ff1518104000             call dword ptr [0x401018]
010b938a 8d8decfeffff             lea ecx, [ebp - 0x114]
010b9390 ff1524104000             call dword ptr [0x401024]
010b9396 8b5538                   mov edx, dword ptr [ebp + 0x38]
010b9399 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b939f 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b93a5 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b93ab 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b93b1 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b93b7 ffd6                     call esi
010b93b9 50                       push eax
010b93ba 8d958cfeffff             lea edx, [ebp - 0x174]
010b93c0 8d850cffffff             lea eax, [ebp - 0xf4]
010b93c6 52                       push edx
010b93c7 50                       push eax
010b93c8 ffd3                     call ebx
010b93ca 8b553c                   mov edx, dword ptr [ebp + 0x3c]
010b93cd 50                       push eax
010b93ce 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b93d4 ffd6                     call esi
010b93d6 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b93dc 50                       push eax
010b93dd 8d95fcfeffff             lea edx, [ebp - 0x104]
010b93e3 51                       push ecx
010b93e4 52                       push edx
010b93e5 ffd3                     call ebx
010b93e7 50                       push eax
010b93e8 8d85ecfeffff             lea eax, [ebp - 0x114]
010b93ee 50                       push eax
010b93ef ff1570124000             call dword ptr [0x401270]
010b93f5 50                       push eax
010b93f6 ff154c124000             call dword ptr [0x40124c]
010b93fc d9fa                     fsqrt 
010b93fe 8b0d20871801             mov ecx, dword ptr [0x1188720]
010b9404 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b940e 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b9414 83c150                   add ecx, 0x50
010b9417 dd0550144000             fld qword ptr [0x401450]
010b941d d9fa                     fsqrt 
010b941f d8c9                     fmul st(1)
010b9421 833d0070180100           cmp dword ptr [0x1187000], 0
010b9428 7508                     jne 0x10b9432
010b942a dc35b0134000             fdiv qword ptr [0x4013b0]
010b9430 eb11                     jmp 0x10b9443
010b9432 ff35b4134000             push dword ptr [0x4013b4]
010b9438 ff35b0134000             push dword ptr [0x4013b0]
010b943e e861dd35ff               call 0x4171a4
010b9443 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b9449 ddd8                     fstp st(0)
010b944b ff1518104000             call dword ptr [0x401018]
010b9451 8d8decfeffff             lea ecx, [ebp - 0x114]
010b9457 ff1524104000             call dword ptr [0x401024]
010b945d 66833d8a72180100         cmp word ptr [0x118728a], 0
010b9465 0f8599650000             jne 0x10bfa04
010b946b 66833da476180100         cmp word ptr [0x11876a4], 0
010b9473 0f858b650000             jne 0x10bfa04
010b9479 66833de273180100         cmp word ptr [0x11873e2], 0
010b9481 0f857d650000             jne 0x10bfa04
010b9487 8b1528771801             mov edx, dword ptr [0x1187728]
010b948d a1b4901801               mov eax, dword ptr [0x11890b4]
010b9492 f7d2                     not edx
010b9494 85c0                     test eax, eax
010b9496 c78594feffff00000000     mov dword ptr [ebp - 0x16c], 0
010b94a0 c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010b94aa 66899584feffff           mov word ptr [ebp - 0x17c], dx
010b94b1 c7857cfeffff0b000000     mov dword ptr [ebp - 0x184], 0xb
010b94bb 7515                     jne 0x10b94d2
010b94bd 68b4901801               push 0x11890b4
010b94c2 687c044300               push 0x43047c
010b94c7 ff1518124000             call dword ptr [0x401218]
010b94cd a1b4901801               mov eax, dword ptr [0x11890b4]
010b94d2 8b08                     mov ecx, dword ptr [eax]
010b94d4 50                       push eax
010b94d5 ff9148030000             call dword ptr [ecx + 0x348]
010b94db 8d9520ffffff             lea edx, [ebp - 0xe0]
010b94e1 50                       push eax
010b94e2 52                       push edx
010b94e3 ff15e4104000             call dword ptr [0x4010e4]
010b94e9 8b08                     mov ecx, dword ptr [eax]
010b94eb 8d951cffffff             lea edx, [ebp - 0xe4]
010b94f1 52                       push edx
010b94f2 6a20                     push 0x20
010b94f4 50                       push eax
010b94f5 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b94fb ff5140                   call dword ptr [ecx + 0x40]
010b94fe 85c0                     test eax, eax
010b9500 dbe2                     fnclex 
010b9502 7d15                     jge 0x10b9519
010b9504 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b950a 6a40                     push 0x40
010b950c 6868214500               push 0x452168
010b9511 51                       push ecx
010b9512 50                       push eax
010b9513 ff15a0104000             call dword ptr [0x4010a0]
010b9519 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b951f 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b9525 51                       push ecx
010b9526 50                       push eax
010b9527 8b10                     mov edx, dword ptr [eax]
010b9529 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b952f ff5250                   call dword ptr [edx + 0x50]
010b9532 85c0                     test eax, eax
010b9534 dbe2                     fnclex 
010b9536 7d15                     jge 0x10b954d
010b9538 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b953e 6a50                     push 0x50
010b9540 68f0074500               push 0x4507f0
010b9545 52                       push edx
010b9546 50                       push eax
010b9547 ff15a0104000             call dword ptr [0x4010a0]
010b954d 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b9553 50                       push eax
010b9554 68d0614500               push 0x4561d0
010b9559 ff1544114000             call dword ptr [0x401144]
010b955f f7d8                     neg eax
010b9561 1bc0                     sbb eax, eax
010b9563 68cc7a1801               push 0x1187acc
010b9568 f7d8                     neg eax
010b956a 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010b9570 6818711801               push 0x1187118
010b9575 f7d8                     neg eax
010b9577 51                       push ecx
010b9578 66898574feffff           mov word ptr [ebp - 0x18c], ax
010b957f c7856cfeffff0b000000     mov dword ptr [ebp - 0x194], 0xb
010b9589 ff15a0114000             call dword ptr [0x4011a0]
010b958f 50                       push eax
010b9590 8d958cfeffff             lea edx, [ebp - 0x174]
010b9596 8d85fcfeffff             lea eax, [ebp - 0x104]
010b959c 52                       push edx
010b959d 50                       push eax
010b959e ff1580104000             call dword ptr [0x401080]
010b95a4 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b95aa 50                       push eax
010b95ab 8d95ecfeffff             lea edx, [ebp - 0x114]
010b95b1 51                       push ecx
010b95b2 52                       push edx
010b95b3 ff1598114000             call dword ptr [0x401198]
010b95b9 50                       push eax
010b95ba 8d856cfeffff             lea eax, [ebp - 0x194]
010b95c0 8d8ddcfeffff             lea ecx, [ebp - 0x124]
010b95c6 50                       push eax
010b95c7 51                       push ecx
010b95c8 ff1598114000             call dword ptr [0x401198]
010b95ce 50                       push eax
010b95cf ff1508114000             call dword ptr [0x401108]
010b95d5 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b95db 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b95e1 ff15ec124000             call dword ptr [0x4012ec]
010b95e7 8d951cffffff             lea edx, [ebp - 0xe4]
010b95ed 8d8520ffffff             lea eax, [ebp - 0xe0]
010b95f3 52                       push edx
010b95f4 50                       push eax
010b95f5 57                       push edi
010b95f6 ff1560104000             call dword ptr [0x401060]
010b95fc 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b9602 8d957cfeffff             lea edx, [ebp - 0x184]
010b9608 51                       push ecx
010b9609 52                       push edx
010b960a 57                       push edi
010b960b ff1548104000             call dword ptr [0x401048]
010b9611 83c418                   add esp, 0x18
010b9614 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b961c 0f84db000000             je 0x10b96fd
010b9622 66833d7675180100         cmp word ptr [0x1187576], 0
010b962a 0f84ae000000             je 0x10b96de
010b9630 8b5520                   mov edx, dword ptr [ebp + 0x20]
010b9633 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b9639 ffd6                     call esi
010b963b 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010b963e 50                       push eax
010b963f 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b9645 ffd6                     call esi
010b9647 50                       push eax
010b9648 8d850cffffff             lea eax, [ebp - 0xf4]
010b964e 68dc7a1801               push 0x1187adc
010b9653 50                       push eax
010b9654 ff15a0114000             call dword ptr [0x4011a0]
010b965a 50                       push eax
010b965b 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b9661 688c711801               push 0x118718c
010b9666 51                       push ecx
010b9667 ff15a0114000             call dword ptr [0x4011a0]
010b966d 8d95ecfeffff             lea edx, [ebp - 0x114]
010b9673 50                       push eax
010b9674 52                       push edx
010b9675 ff1570124000             call dword ptr [0x401270]
010b967b 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010b967e 8bd0                     mov edx, eax
010b9680 ff1520114000             call dword ptr [0x401120]
010b9686 8b5524                   mov edx, dword ptr [ebp + 0x24]
010b9689 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b968f ffd6                     call esi
010b9691 8b5528                   mov edx, dword ptr [ebp + 0x28]
010b9694 50                       push eax
010b9695 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b969b ffd6                     call esi
010b969d 50                       push eax
010b969e 8d850cffffff             lea eax, [ebp - 0xf4]
010b96a4 68dc7a1801               push 0x1187adc
010b96a9 50                       push eax
010b96aa ff15a0114000             call dword ptr [0x4011a0]
010b96b0 50                       push eax
010b96b1 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b96b7 688c711801               push 0x118718c
010b96bc 51                       push ecx
010b96bd ff15a0114000             call dword ptr [0x4011a0]
010b96c3 8d95ecfeffff             lea edx, [ebp - 0x114]
010b96c9 50                       push eax
010b96ca 52                       push edx
010b96cb ff1504104000             call dword ptr [0x401004]
010b96d1 8b4d24                   mov ecx, dword ptr [ebp + 0x24]
010b96d4 8bd0                     mov edx, eax
010b96d6 ff1520114000             call dword ptr [0x401120]
010b96dc eb1f                     jmp 0x10b96fd
010b96de 8b452c                   mov eax, dword ptr [ebp + 0x2c]
010b96e1 8b4d28                   mov ecx, dword ptr [ebp + 0x28]
010b96e4 8b5524                   mov edx, dword ptr [ebp + 0x24]
010b96e7 50                       push eax
010b96e8 8b4520                   mov eax, dword ptr [ebp + 0x20]
010b96eb 51                       push ecx
010b96ec 52                       push edx
010b96ed 50                       push eax
010b96ee 6864751801               push 0x1187564
010b96f3 6818711801               push 0x1187118
010b96f8 e813330400               call 0x10fca10
010b96fd 66833d1884180100         cmp word ptr [0x1188418], 0
010b9705 0f85563a0000             jne 0x10bd161
010b970b 66833d1284180100         cmp word ptr [0x1188412], 0
010b9713 0f85483a0000             jne 0x10bd161
010b9719 66833d1484180100         cmp word ptr [0x1188414], 0
010b9721 0f853a3a0000             jne 0x10bd161
010b9727 66833d1684180100         cmp word ptr [0x1188416], 0
010b972f 0f852c3a0000             jne 0x10bd161
010b9735 66833d1a84180100         cmp word ptr [0x118841a], 0
010b973d 0f84a3130000             je 0x10baae6
010b9743 68cc7a1801               push 0x1187acc
010b9748 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010b974e 6818711801               push 0x1187118
010b9753 51                       push ecx
010b9754 c78594feffff00000000     mov dword ptr [ebp - 0x16c], 0
010b975e c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010b9768 ff15a0114000             call dword ptr [0x4011a0]
010b976e 8d958cfeffff             lea edx, [ebp - 0x174]
010b9774 50                       push eax
010b9775 52                       push edx
010b9776 ff155c124000             call dword ptr [0x40125c]
010b977c 6685c0                   test ax, ax
010b977f 0f84c1010000             je 0x10b9946
010b9785 dd0550144000             fld qword ptr [0x401450]
010b978b d9fa                     fsqrt 
010b978d 8b5520                   mov edx, dword ptr [ebp + 0x20]
010b9790 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b9796 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b97a0 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b97a6 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b97ac 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b97b2 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b97b8 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b97be ffd6                     call esi
010b97c0 50                       push eax
010b97c1 8d858cfeffff             lea eax, [ebp - 0x174]
010b97c7 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010b97cd 50                       push eax
010b97ce 51                       push ecx
010b97cf ffd3                     call ebx
010b97d1 8b5524                   mov edx, dword ptr [ebp + 0x24]
010b97d4 50                       push eax
010b97d5 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b97db ffd6                     call esi
010b97dd 50                       push eax
010b97de 8d956cfeffff             lea edx, [ebp - 0x194]
010b97e4 8d85fcfeffff             lea eax, [ebp - 0x104]
010b97ea 52                       push edx
010b97eb 50                       push eax
010b97ec ffd3                     call ebx
010b97ee 8d8decfeffff             lea ecx, [ebp - 0x114]
010b97f4 50                       push eax
010b97f5 51                       push ecx
010b97f6 ff1570124000             call dword ptr [0x401270]
010b97fc 50                       push eax
010b97fd ff154c124000             call dword ptr [0x40124c]
010b9803 d9fa                     fsqrt 
010b9805 8d953cfeffff             lea edx, [ebp - 0x1c4]
010b980b 8d854cfeffff             lea eax, [ebp - 0x1b4]
010b9811 52                       push edx
010b9812 50                       push eax
010b9813 8d8ddcfeffff             lea ecx, [ebp - 0x124]
010b9819 6818711801               push 0x1187118
010b981e 51                       push ecx
010b981f c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b9829 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b9833 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b9839 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b983f ff15c0114000             call dword ptr [0x4011c0]
010b9845 8d95ccfeffff             lea edx, [ebp - 0x134]
010b984b 50                       push eax
010b984c 52                       push edx
010b984d ff15a0114000             call dword ptr [0x4011a0]
010b9853 50                       push eax
010b9854 8d852cfeffff             lea eax, [ebp - 0x1d4]
010b985a 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010b9860 50                       push eax
010b9861 51                       push ecx
010b9862 ff15c0114000             call dword ptr [0x4011c0]
010b9868 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010b986e 8bd0                     mov edx, eax
010b9870 ff1518104000             call dword ptr [0x401018]
010b9876 8d8decfeffff             lea ecx, [ebp - 0x114]
010b987c ff1524104000             call dword ptr [0x401024]
010b9882 8b5528                   mov edx, dword ptr [ebp + 0x28]
010b9885 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b988b 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b9891 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b9897 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b989d 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b98a3 ffd6                     call esi
010b98a5 50                       push eax
010b98a6 8d958cfeffff             lea edx, [ebp - 0x174]
010b98ac 8d850cffffff             lea eax, [ebp - 0xf4]
010b98b2 52                       push edx
010b98b3 50                       push eax
010b98b4 ffd3                     call ebx
010b98b6 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010b98b9 50                       push eax
010b98ba 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b98c0 ffd6                     call esi
010b98c2 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b98c8 50                       push eax
010b98c9 51                       push ecx
010b98ca 8d95fcfeffff             lea edx, [ebp - 0x104]
010b98d0 52                       push edx
010b98d1 ffd3                     call ebx
010b98d3 50                       push eax
010b98d4 8d85ecfeffff             lea eax, [ebp - 0x114]
010b98da 50                       push eax
010b98db ff1570124000             call dword ptr [0x401270]
010b98e1 50                       push eax
010b98e2 ff154c124000             call dword ptr [0x40124c]
010b98e8 d9fa                     fsqrt 
010b98ea 8b0d20871801             mov ecx, dword ptr [0x1188720]
010b98f0 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b98f6 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b9900 dd0550144000             fld qword ptr [0x401450]
010b9906 d9fa                     fsqrt 
010b9908 d8c9                     fmul st(1)
010b990a 833d0070180100           cmp dword ptr [0x1187000], 0
010b9911 7508                     jne 0x10b991b
010b9913 dc35b0134000             fdiv qword ptr [0x4013b0]
010b9919 eb11                     jmp 0x10b992c
010b991b ff35b4134000             push dword ptr [0x4013b4]
010b9921 ff35b0134000             push dword ptr [0x4013b0]
010b9927 e878d835ff               call 0x4171a4
010b992c dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b9932 ddd8                     fstp st(0)
010b9934 ff1518104000             call dword ptr [0x401018]
010b993a 8d8decfeffff             lea ecx, [ebp - 0x114]
010b9940 ff1524104000             call dword ptr [0x401024]
010b9946 a1b4901801               mov eax, dword ptr [0x11890b4]
010b994b 85c0                     test eax, eax
010b994d 7515                     jne 0x10b9964
010b994f 68b4901801               push 0x11890b4
010b9954 687c044300               push 0x43047c
010b9959 ff1518124000             call dword ptr [0x401218]
010b995f a1b4901801               mov eax, dword ptr [0x11890b4]
010b9964 8b08                     mov ecx, dword ptr [eax]
010b9966 50                       push eax
010b9967 ff9148030000             call dword ptr [ecx + 0x348]
010b996d 8d9520ffffff             lea edx, [ebp - 0xe0]
010b9973 50                       push eax
010b9974 52                       push edx
010b9975 ff15e4104000             call dword ptr [0x4010e4]
010b997b 8b08                     mov ecx, dword ptr [eax]
010b997d 8d951cffffff             lea edx, [ebp - 0xe4]
010b9983 52                       push edx
010b9984 6a1d                     push 0x1d
010b9986 50                       push eax
010b9987 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b998d ff5140                   call dword ptr [ecx + 0x40]
010b9990 85c0                     test eax, eax
010b9992 dbe2                     fnclex 
010b9994 7d15                     jge 0x10b99ab
010b9996 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b999c 6a40                     push 0x40
010b999e 6868214500               push 0x452168
010b99a3 51                       push ecx
010b99a4 50                       push eax
010b99a5 ff15a0104000             call dword ptr [0x4010a0]
010b99ab 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b99b1 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b99b7 51                       push ecx
010b99b8 50                       push eax
010b99b9 8b10                     mov edx, dword ptr [eax]
010b99bb 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b99c1 ff5250                   call dword ptr [edx + 0x50]
010b99c4 85c0                     test eax, eax
010b99c6 dbe2                     fnclex 
010b99c8 7d15                     jge 0x10b99df
010b99ca 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b99d0 6a50                     push 0x50
010b99d2 68f0074500               push 0x4507f0
010b99d7 52                       push edx
010b99d8 50                       push eax
010b99d9 ff15a0104000             call dword ptr [0x4010a0]
010b99df 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b99e5 50                       push eax
010b99e6 68007d4500               push 0x457d00
010b99eb ff1544114000             call dword ptr [0x401144]
010b99f1 f7d8                     neg eax
010b99f3 1bc0                     sbb eax, eax
010b99f5 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b99fb 40                       inc eax
010b99fc 51                       push ecx
010b99fd 68cc7a1801               push 0x1187acc
010b9a02 8d950cffffff             lea edx, [ebp - 0xf4]
010b9a08 f7d8                     neg eax
010b9a0a 6818711801               push 0x1187118
010b9a0f 52                       push edx
010b9a10 66898584feffff           mov word ptr [ebp - 0x17c], ax
010b9a17 c7857cfeffff0b000000     mov dword ptr [ebp - 0x184], 0xb
010b9a21 c78594feffff00000000     mov dword ptr [ebp - 0x16c], 0
010b9a2b c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010b9a35 ff15a0114000             call dword ptr [0x4011a0]
010b9a3b 50                       push eax
010b9a3c 8d85fcfeffff             lea eax, [ebp - 0x104]
010b9a42 68c0701801               push 0x11870c0
010b9a47 50                       push eax
010b9a48 ff15a0114000             call dword ptr [0x4011a0]
010b9a4e 50                       push eax
010b9a4f 8d8decfeffff             lea ecx, [ebp - 0x114]
010b9a55 6834751801               push 0x1187534
010b9a5a 51                       push ecx
010b9a5b ff15a0114000             call dword ptr [0x4011a0]
010b9a61 50                       push eax
010b9a62 8d958cfeffff             lea edx, [ebp - 0x174]
010b9a68 8d85dcfeffff             lea eax, [ebp - 0x124]
010b9a6e 52                       push edx
010b9a6f 50                       push eax
010b9a70 ff1580104000             call dword ptr [0x401080]
010b9a76 8d8dccfeffff             lea ecx, [ebp - 0x134]
010b9a7c 50                       push eax
010b9a7d 51                       push ecx
010b9a7e ff1598114000             call dword ptr [0x401198]
010b9a84 50                       push eax
010b9a85 ff1508114000             call dword ptr [0x401108]
010b9a8b 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b9a91 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010b9a97 ff15ec124000             call dword ptr [0x4012ec]
010b9a9d 8d951cffffff             lea edx, [ebp - 0xe4]
010b9aa3 8d8520ffffff             lea eax, [ebp - 0xe0]
010b9aa9 52                       push edx
010b9aaa 50                       push eax
010b9aab 57                       push edi
010b9aac ff1560104000             call dword ptr [0x401060]
010b9ab2 83c40c                   add esp, 0xc
010b9ab5 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b9abb ff1524104000             call dword ptr [0x401024]
010b9ac1 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010b9ac9 0f84e0010000             je 0x10b9caf
010b9acf 8b4d2c                   mov ecx, dword ptr [ebp + 0x2c]
010b9ad2 8b5528                   mov edx, dword ptr [ebp + 0x28]
010b9ad5 8b4524                   mov eax, dword ptr [ebp + 0x24]
010b9ad8 51                       push ecx
010b9ad9 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010b9adc 52                       push edx
010b9add 50                       push eax
010b9ade 51                       push ecx
010b9adf 6834751801               push 0x1187534
010b9ae4 68c0701801               push 0x11870c0
010b9ae9 e8222f0400               call 0x10fca10
010b9aee dd0550144000             fld qword ptr [0x401450]
010b9af4 d9fa                     fsqrt 
010b9af6 8b5520                   mov edx, dword ptr [ebp + 0x20]
010b9af9 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b9aff c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010b9b09 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b9b0f 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b9b15 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b9b1b 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b9b21 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010b9b27 ffd6                     call esi
010b9b29 50                       push eax
010b9b2a 8d958cfeffff             lea edx, [ebp - 0x174]
010b9b30 8d850cffffff             lea eax, [ebp - 0xf4]
010b9b36 52                       push edx
010b9b37 50                       push eax
010b9b38 ffd3                     call ebx
010b9b3a 8b5524                   mov edx, dword ptr [ebp + 0x24]
010b9b3d 50                       push eax
010b9b3e 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b9b44 ffd6                     call esi
010b9b46 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010b9b4c 50                       push eax
010b9b4d 8d95fcfeffff             lea edx, [ebp - 0x104]
010b9b53 51                       push ecx
010b9b54 52                       push edx
010b9b55 ffd3                     call ebx
010b9b57 50                       push eax
010b9b58 8d85ecfeffff             lea eax, [ebp - 0x114]
010b9b5e 50                       push eax
010b9b5f ff1570124000             call dword ptr [0x401270]
010b9b65 50                       push eax
010b9b66 ff154c124000             call dword ptr [0x40124c]
010b9b6c d9fa                     fsqrt 
010b9b6e 8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
010b9b74 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b9b7a 51                       push ecx
010b9b7b 52                       push edx
010b9b7c 8d85dcfeffff             lea eax, [ebp - 0x124]
010b9b82 68c0701801               push 0x11870c0
010b9b87 50                       push eax
010b9b88 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b9b92 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010b9b9c 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010b9ba2 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b9ba8 ff15c0114000             call dword ptr [0x4011c0]
010b9bae 8d8dccfeffff             lea ecx, [ebp - 0x134]
010b9bb4 50                       push eax
010b9bb5 51                       push ecx
010b9bb6 ff15a0114000             call dword ptr [0x4011a0]
010b9bbc 50                       push eax
010b9bbd 8d952cfeffff             lea edx, [ebp - 0x1d4]
010b9bc3 8d85bcfeffff             lea eax, [ebp - 0x144]
010b9bc9 52                       push edx
010b9bca 50                       push eax
010b9bcb ff15c0114000             call dword ptr [0x4011c0]
010b9bd1 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010b9bd7 8bd0                     mov edx, eax
010b9bd9 ff1518104000             call dword ptr [0x401018]
010b9bdf 8d8decfeffff             lea ecx, [ebp - 0x114]
010b9be5 ff1524104000             call dword ptr [0x401024]
010b9beb 8b5528                   mov edx, dword ptr [ebp + 0x28]
010b9bee 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010b9bf4 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010b9bfa 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010b9c00 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010b9c06 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010b9c0c ffd6                     call esi
010b9c0e 50                       push eax
010b9c0f 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010b9c15 8d950cffffff             lea edx, [ebp - 0xf4]
010b9c1b 51                       push ecx
010b9c1c 52                       push edx
010b9c1d ffd3                     call ebx
010b9c1f 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010b9c22 50                       push eax
010b9c23 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010b9c29 ffd6                     call esi
010b9c2b 50                       push eax
010b9c2c 8d856cfeffff             lea eax, [ebp - 0x194]
010b9c32 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010b9c38 50                       push eax
010b9c39 51                       push ecx
010b9c3a ffd3                     call ebx
010b9c3c 8d95ecfeffff             lea edx, [ebp - 0x114]
010b9c42 50                       push eax
010b9c43 52                       push edx
010b9c44 ff1570124000             call dword ptr [0x401270]
010b9c4a 50                       push eax
010b9c4b ff154c124000             call dword ptr [0x40124c]
010b9c51 d9fa                     fsqrt 
010b9c53 8b0d20871801             mov ecx, dword ptr [0x1188720]
010b9c59 8d954cfeffff             lea edx, [ebp - 0x1b4]
010b9c5f c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010b9c69 dd0550144000             fld qword ptr [0x401450]
010b9c6f d9fa                     fsqrt 
010b9c71 d8c9                     fmul st(1)
010b9c73 833d0070180100           cmp dword ptr [0x1187000], 0
010b9c7a 7508                     jne 0x10b9c84
010b9c7c dc35b0134000             fdiv qword ptr [0x4013b0]
010b9c82 eb11                     jmp 0x10b9c95
010b9c84 ff35b4134000             push dword ptr [0x4013b4]
010b9c8a ff35b0134000             push dword ptr [0x4013b0]
010b9c90 e80fd535ff               call 0x4171a4
010b9c95 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010b9c9b ddd8                     fstp st(0)
010b9c9d ff1518104000             call dword ptr [0x401018]
010b9ca3 8d8decfeffff             lea ecx, [ebp - 0x114]
010b9ca9 ff1524104000             call dword ptr [0x401024]
010b9caf 6800c05840               push 0x4058c000
010b9cb4 6a00                     push 0
010b9cb6 6800002440               push 0x40240000
010b9cbb 6a00                     push 0
010b9cbd ff1548124000             call dword ptr [0x401248]
010b9cc3 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b9cc9 8d958cfeffff             lea edx, [ebp - 0x174]
010b9ccf b93c781801               mov ecx, 0x118783c
010b9cd4 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b9cde ff1518104000             call dword ptr [0x401018]
010b9ce4 6800c05840               push 0x4058c000
010b9ce9 6a00                     push 0
010b9ceb 6800002440               push 0x40240000
010b9cf0 6a00                     push 0
010b9cf2 ff1548124000             call dword ptr [0x401248]
010b9cf8 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b9cfe 8d958cfeffff             lea edx, [ebp - 0x174]
010b9d04 b9c07b1801               mov ecx, 0x1187bc0
010b9d09 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b9d13 ff1518104000             call dword ptr [0x401018]
010b9d19 a1b4901801               mov eax, dword ptr [0x11890b4]
010b9d1e 85c0                     test eax, eax
010b9d20 7515                     jne 0x10b9d37
010b9d22 68b4901801               push 0x11890b4
010b9d27 687c044300               push 0x43047c
010b9d2c ff1518124000             call dword ptr [0x401218]
010b9d32 a1b4901801               mov eax, dword ptr [0x11890b4]
010b9d37 8b08                     mov ecx, dword ptr [eax]
010b9d39 50                       push eax
010b9d3a ff9134030000             call dword ptr [ecx + 0x334]
010b9d40 8d9520ffffff             lea edx, [ebp - 0xe0]
010b9d46 50                       push eax
010b9d47 52                       push edx
010b9d48 ff15e4104000             call dword ptr [0x4010e4]
010b9d4e 8b08                     mov ecx, dword ptr [eax]
010b9d50 8d951cffffff             lea edx, [ebp - 0xe4]
010b9d56 52                       push edx
010b9d57 6a04                     push 4
010b9d59 50                       push eax
010b9d5a 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b9d60 ff5140                   call dword ptr [ecx + 0x40]
010b9d63 85c0                     test eax, eax
010b9d65 dbe2                     fnclex 
010b9d67 7d15                     jge 0x10b9d7e
010b9d69 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b9d6f 6a40                     push 0x40
010b9d71 6868214500               push 0x452168
010b9d76 51                       push ecx
010b9d77 50                       push eax
010b9d78 ff15a0104000             call dword ptr [0x4010a0]
010b9d7e 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b9d84 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b9d8a 51                       push ecx
010b9d8b 50                       push eax
010b9d8c 8b10                     mov edx, dword ptr [eax]
010b9d8e 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b9d94 ff92a0000000             call dword ptr [edx + 0xa0]
010b9d9a 85c0                     test eax, eax
010b9d9c dbe2                     fnclex 
010b9d9e 7d18                     jge 0x10b9db8
010b9da0 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b9da6 68a0000000               push 0xa0
010b9dab 68dc324500               push 0x4532dc
010b9db0 52                       push edx
010b9db1 50                       push eax
010b9db2 ff15a0104000             call dword ptr [0x4010a0]
010b9db8 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b9dbe 50                       push eax
010b9dbf ff1514124000             call dword ptr [0x401214]
010b9dc5 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b9dcb 8d958cfeffff             lea edx, [ebp - 0x174]
010b9dd1 b9bc791801               mov ecx, 0x11879bc
010b9dd6 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b9de0 ff1518104000             call dword ptr [0x401018]
010b9de6 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b9dec ff15ec124000             call dword ptr [0x4012ec]
010b9df2 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b9df8 8d9520ffffff             lea edx, [ebp - 0xe0]
010b9dfe 51                       push ecx
010b9dff 52                       push edx
010b9e00 57                       push edi
010b9e01 ff1560104000             call dword ptr [0x401060]
010b9e07 a1b4901801               mov eax, dword ptr [0x11890b4]
010b9e0c 83c40c                   add esp, 0xc
010b9e0f 85c0                     test eax, eax
010b9e11 7515                     jne 0x10b9e28
010b9e13 68b4901801               push 0x11890b4
010b9e18 687c044300               push 0x43047c
010b9e1d ff1518124000             call dword ptr [0x401218]
010b9e23 a1b4901801               mov eax, dword ptr [0x11890b4]
010b9e28 8b08                     mov ecx, dword ptr [eax]
010b9e2a 50                       push eax
010b9e2b ff9134030000             call dword ptr [ecx + 0x334]
010b9e31 8d9520ffffff             lea edx, [ebp - 0xe0]
010b9e37 50                       push eax
010b9e38 52                       push edx
010b9e39 ff15e4104000             call dword ptr [0x4010e4]
010b9e3f 8b08                     mov ecx, dword ptr [eax]
010b9e41 8d951cffffff             lea edx, [ebp - 0xe4]
010b9e47 52                       push edx
010b9e48 6a05                     push 5
010b9e4a 50                       push eax
010b9e4b 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b9e51 ff5140                   call dword ptr [ecx + 0x40]
010b9e54 85c0                     test eax, eax
010b9e56 dbe2                     fnclex 
010b9e58 7d15                     jge 0x10b9e6f
010b9e5a 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b9e60 6a40                     push 0x40
010b9e62 6868214500               push 0x452168
010b9e67 51                       push ecx
010b9e68 50                       push eax
010b9e69 ff15a0104000             call dword ptr [0x4010a0]
010b9e6f 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b9e75 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b9e7b 51                       push ecx
010b9e7c 50                       push eax
010b9e7d 8b10                     mov edx, dword ptr [eax]
010b9e7f 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b9e85 ff92a0000000             call dword ptr [edx + 0xa0]
010b9e8b 85c0                     test eax, eax
010b9e8d dbe2                     fnclex 
010b9e8f 7d18                     jge 0x10b9ea9
010b9e91 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b9e97 68a0000000               push 0xa0
010b9e9c 68dc324500               push 0x4532dc
010b9ea1 52                       push edx
010b9ea2 50                       push eax
010b9ea3 ff15a0104000             call dword ptr [0x4010a0]
010b9ea9 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b9eaf 50                       push eax
010b9eb0 ff1514124000             call dword ptr [0x401214]
010b9eb6 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b9ebc 8d958cfeffff             lea edx, [ebp - 0x174]
010b9ec2 b9cc791801               mov ecx, 0x11879cc
010b9ec7 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b9ed1 ff1518104000             call dword ptr [0x401018]
010b9ed7 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b9edd ff15ec124000             call dword ptr [0x4012ec]
010b9ee3 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b9ee9 8d9520ffffff             lea edx, [ebp - 0xe0]
010b9eef 51                       push ecx
010b9ef0 52                       push edx
010b9ef1 57                       push edi
010b9ef2 ff1560104000             call dword ptr [0x401060]
010b9ef8 a1b4901801               mov eax, dword ptr [0x11890b4]
010b9efd 83c40c                   add esp, 0xc
010b9f00 85c0                     test eax, eax
010b9f02 7515                     jne 0x10b9f19
010b9f04 68b4901801               push 0x11890b4
010b9f09 687c044300               push 0x43047c
010b9f0e ff1518124000             call dword ptr [0x401218]
010b9f14 a1b4901801               mov eax, dword ptr [0x11890b4]
010b9f19 8b08                     mov ecx, dword ptr [eax]
010b9f1b 50                       push eax
010b9f1c ff9134030000             call dword ptr [ecx + 0x334]
010b9f22 8d9520ffffff             lea edx, [ebp - 0xe0]
010b9f28 50                       push eax
010b9f29 52                       push edx
010b9f2a ff15e4104000             call dword ptr [0x4010e4]
010b9f30 8b08                     mov ecx, dword ptr [eax]
010b9f32 8d951cffffff             lea edx, [ebp - 0xe4]
010b9f38 52                       push edx
010b9f39 6a06                     push 6
010b9f3b 50                       push eax
010b9f3c 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010b9f42 ff5140                   call dword ptr [ecx + 0x40]
010b9f45 85c0                     test eax, eax
010b9f47 dbe2                     fnclex 
010b9f49 7d15                     jge 0x10b9f60
010b9f4b 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010b9f51 6a40                     push 0x40
010b9f53 6868214500               push 0x452168
010b9f58 51                       push ecx
010b9f59 50                       push eax
010b9f5a ff15a0104000             call dword ptr [0x4010a0]
010b9f60 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010b9f66 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b9f6c 51                       push ecx
010b9f6d 50                       push eax
010b9f6e 8b10                     mov edx, dword ptr [eax]
010b9f70 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010b9f76 ff92a0000000             call dword ptr [edx + 0xa0]
010b9f7c 85c0                     test eax, eax
010b9f7e dbe2                     fnclex 
010b9f80 7d18                     jge 0x10b9f9a
010b9f82 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010b9f88 68a0000000               push 0xa0
010b9f8d 68dc324500               push 0x4532dc
010b9f92 52                       push edx
010b9f93 50                       push eax
010b9f94 ff15a0104000             call dword ptr [0x4010a0]
010b9f9a 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010b9fa0 50                       push eax
010b9fa1 ff1514124000             call dword ptr [0x401214]
010b9fa7 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010b9fad 8d958cfeffff             lea edx, [ebp - 0x174]
010b9fb3 b9f0741801               mov ecx, 0x11874f0
010b9fb8 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010b9fc2 ff1518104000             call dword ptr [0x401018]
010b9fc8 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010b9fce ff15ec124000             call dword ptr [0x4012ec]
010b9fd4 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010b9fda 8d9520ffffff             lea edx, [ebp - 0xe0]
010b9fe0 51                       push ecx
010b9fe1 52                       push edx
010b9fe2 57                       push edi
010b9fe3 ff1560104000             call dword ptr [0x401060]
010b9fe9 a1b4901801               mov eax, dword ptr [0x11890b4]
010b9fee 83c40c                   add esp, 0xc
010b9ff1 85c0                     test eax, eax
010b9ff3 7515                     jne 0x10ba00a
010b9ff5 68b4901801               push 0x11890b4
010b9ffa 687c044300               push 0x43047c
010b9fff ff1518124000             call dword ptr [0x401218]
010ba005 a1b4901801               mov eax, dword ptr [0x11890b4]
010ba00a 8b08                     mov ecx, dword ptr [eax]
010ba00c 50                       push eax
010ba00d ff9148030000             call dword ptr [ecx + 0x348]
010ba013 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba019 50                       push eax
010ba01a 52                       push edx
010ba01b ff15e4104000             call dword ptr [0x4010e4]
010ba021 8b08                     mov ecx, dword ptr [eax]
010ba023 8d951cffffff             lea edx, [ebp - 0xe4]
010ba029 52                       push edx
010ba02a 6a06                     push 6
010ba02c 50                       push eax
010ba02d 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010ba033 ff5140                   call dword ptr [ecx + 0x40]
010ba036 85c0                     test eax, eax
010ba038 dbe2                     fnclex 
010ba03a 7d15                     jge 0x10ba051
010ba03c 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010ba042 6a40                     push 0x40
010ba044 6868214500               push 0x452168
010ba049 51                       push ecx
010ba04a 50                       push eax
010ba04b ff15a0104000             call dword ptr [0x4010a0]
010ba051 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010ba057 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba05d 51                       push ecx
010ba05e 50                       push eax
010ba05f 8b10                     mov edx, dword ptr [eax]
010ba061 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010ba067 ff5250                   call dword ptr [edx + 0x50]
010ba06a 85c0                     test eax, eax
010ba06c dbe2                     fnclex 
010ba06e 7d15                     jge 0x10ba085
010ba070 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010ba076 6a50                     push 0x50
010ba078 68f0074500               push 0x4507f0
010ba07d 52                       push edx
010ba07e 50                       push eax
010ba07f ff15a0104000             call dword ptr [0x4010a0]
010ba085 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010ba08b 50                       push eax
010ba08c 68a0224500               push 0x4522a0
010ba091 ff1544114000             call dword ptr [0x401144]
010ba097 f7d8                     neg eax
010ba099 1bc0                     sbb eax, eax
010ba09b 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba0a1 40                       inc eax
010ba0a2 f7d8                     neg eax
010ba0a4 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010ba0aa ff15ec124000             call dword ptr [0x4012ec]
010ba0b0 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010ba0b6 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba0bc 51                       push ecx
010ba0bd 52                       push edx
010ba0be 57                       push edi
010ba0bf ff1560104000             call dword ptr [0x401060]
010ba0c5 83c40c                   add esp, 0xc
010ba0c8 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010ba0d0 7419                     je 0x10ba0eb
010ba0d2 68f0741801               push 0x11874f0
010ba0d7 68bc791801               push 0x11879bc
010ba0dc 68cc791801               push 0x11879cc
010ba0e1 e8ea5b0000               call 0x10bfcd0
010ba0e6 e9f9010000               jmp 0x10ba2e4
010ba0eb a1b4901801               mov eax, dword ptr [0x11890b4]
010ba0f0 85c0                     test eax, eax
010ba0f2 7515                     jne 0x10ba109
010ba0f4 68b4901801               push 0x11890b4
010ba0f9 687c044300               push 0x43047c
010ba0fe ff1518124000             call dword ptr [0x401218]
010ba104 a1b4901801               mov eax, dword ptr [0x11890b4]
010ba109 8b08                     mov ecx, dword ptr [eax]
010ba10b 50                       push eax
010ba10c ff9148030000             call dword ptr [ecx + 0x348]
010ba112 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba118 50                       push eax
010ba119 52                       push edx
010ba11a ff15e4104000             call dword ptr [0x4010e4]
010ba120 8b08                     mov ecx, dword ptr [eax]
010ba122 8d951cffffff             lea edx, [ebp - 0xe4]
010ba128 52                       push edx
010ba129 6a06                     push 6
010ba12b 50                       push eax
010ba12c 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010ba132 ff5140                   call dword ptr [ecx + 0x40]
010ba135 85c0                     test eax, eax
010ba137 dbe2                     fnclex 
010ba139 7d15                     jge 0x10ba150
010ba13b 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010ba141 6a40                     push 0x40
010ba143 6868214500               push 0x452168
010ba148 51                       push ecx
010ba149 50                       push eax
010ba14a ff15a0104000             call dword ptr [0x4010a0]
010ba150 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010ba156 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba15c 51                       push ecx
010ba15d 50                       push eax
010ba15e 8b10                     mov edx, dword ptr [eax]
010ba160 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010ba166 ff5250                   call dword ptr [edx + 0x50]
010ba169 85c0                     test eax, eax
010ba16b dbe2                     fnclex 
010ba16d 7d15                     jge 0x10ba184
010ba16f 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010ba175 6a50                     push 0x50
010ba177 68f0074500               push 0x4507f0
010ba17c 52                       push edx
010ba17d 50                       push eax
010ba17e ff15a0104000             call dword ptr [0x4010a0]
010ba184 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010ba18a 50                       push eax
010ba18b 68ec864500               push 0x4586ec
010ba190 ff1544114000             call dword ptr [0x401144]
010ba196 f7d8                     neg eax
010ba198 1bc0                     sbb eax, eax
010ba19a 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba1a0 40                       inc eax
010ba1a1 f7d8                     neg eax
010ba1a3 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010ba1a9 ff15ec124000             call dword ptr [0x4012ec]
010ba1af 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010ba1b5 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba1bb 51                       push ecx
010ba1bc 52                       push edx
010ba1bd 57                       push edi
010ba1be ff1560104000             call dword ptr [0x401060]
010ba1c4 83c40c                   add esp, 0xc
010ba1c7 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010ba1cf 7419                     je 0x10ba1ea
010ba1d1 68f0741801               push 0x11874f0
010ba1d6 68bc791801               push 0x11879bc
010ba1db 68cc791801               push 0x11879cc
010ba1e0 e86b630000               call 0x10c0550
010ba1e5 e9fa000000               jmp 0x10ba2e4
010ba1ea a1b4901801               mov eax, dword ptr [0x11890b4]
010ba1ef 85c0                     test eax, eax
010ba1f1 7515                     jne 0x10ba208
010ba1f3 68b4901801               push 0x11890b4
010ba1f8 687c044300               push 0x43047c
010ba1fd ff1518124000             call dword ptr [0x401218]
010ba203 a1b4901801               mov eax, dword ptr [0x11890b4]
010ba208 8b08                     mov ecx, dword ptr [eax]
010ba20a 50                       push eax
010ba20b ff9148030000             call dword ptr [ecx + 0x348]
010ba211 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba217 50                       push eax
010ba218 52                       push edx
010ba219 ff15e4104000             call dword ptr [0x4010e4]
010ba21f 8b08                     mov ecx, dword ptr [eax]
010ba221 8d951cffffff             lea edx, [ebp - 0xe4]
010ba227 52                       push edx
010ba228 6a06                     push 6
010ba22a 50                       push eax
010ba22b 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010ba231 ff5140                   call dword ptr [ecx + 0x40]
010ba234 85c0                     test eax, eax
010ba236 dbe2                     fnclex 
010ba238 7d15                     jge 0x10ba24f
010ba23a 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010ba240 6a40                     push 0x40
010ba242 6868214500               push 0x452168
010ba247 51                       push ecx
010ba248 50                       push eax
010ba249 ff15a0104000             call dword ptr [0x4010a0]
010ba24f 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010ba255 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba25b 51                       push ecx
010ba25c 50                       push eax
010ba25d 8b10                     mov edx, dword ptr [eax]
010ba25f 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010ba265 ff5250                   call dword ptr [edx + 0x50]
010ba268 85c0                     test eax, eax
010ba26a dbe2                     fnclex 
010ba26c 7d15                     jge 0x10ba283
010ba26e 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010ba274 6a50                     push 0x50
010ba276 68f0074500               push 0x4507f0
010ba27b 52                       push edx
010ba27c 50                       push eax
010ba27d ff15a0104000             call dword ptr [0x4010a0]
010ba283 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010ba289 50                       push eax
010ba28a 6888854500               push 0x458588
010ba28f ff1544114000             call dword ptr [0x401144]
010ba295 f7d8                     neg eax
010ba297 1bc0                     sbb eax, eax
010ba299 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba29f 40                       inc eax
010ba2a0 f7d8                     neg eax
010ba2a2 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010ba2a8 ff15ec124000             call dword ptr [0x4012ec]
010ba2ae 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010ba2b4 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba2ba 51                       push ecx
010ba2bb 52                       push edx
010ba2bc 57                       push edi
010ba2bd ff1560104000             call dword ptr [0x401060]
010ba2c3 83c40c                   add esp, 0xc
010ba2c6 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010ba2ce 7414                     je 0x10ba2e4
010ba2d0 68f0741801               push 0x11874f0
010ba2d5 68bc791801               push 0x11879bc
010ba2da 68cc791801               push 0x11879cc
010ba2df e8fcb20300               call 0x10f55e0
010ba2e4 a1b4901801               mov eax, dword ptr [0x11890b4]
010ba2e9 85c0                     test eax, eax
010ba2eb 7515                     jne 0x10ba302
010ba2ed 68b4901801               push 0x11890b4
010ba2f2 687c044300               push 0x43047c
010ba2f7 ff1518124000             call dword ptr [0x401218]
010ba2fd a1b4901801               mov eax, dword ptr [0x11890b4]
010ba302 8b08                     mov ecx, dword ptr [eax]
010ba304 50                       push eax
010ba305 ff9134030000             call dword ptr [ecx + 0x334]
010ba30b 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba311 50                       push eax
010ba312 52                       push edx
010ba313 ff15e4104000             call dword ptr [0x4010e4]
010ba319 8b08                     mov ecx, dword ptr [eax]
010ba31b 8d951cffffff             lea edx, [ebp - 0xe4]
010ba321 52                       push edx
010ba322 6a08                     push 8
010ba324 50                       push eax
010ba325 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010ba32b ff5140                   call dword ptr [ecx + 0x40]
010ba32e 85c0                     test eax, eax
010ba330 dbe2                     fnclex 
010ba332 7d15                     jge 0x10ba349
010ba334 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010ba33a 6a40                     push 0x40
010ba33c 6868214500               push 0x452168
010ba341 51                       push ecx
010ba342 50                       push eax
010ba343 ff15a0104000             call dword ptr [0x4010a0]
010ba349 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010ba34f 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba355 51                       push ecx
010ba356 50                       push eax
010ba357 8b10                     mov edx, dword ptr [eax]
010ba359 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010ba35f ff92a0000000             call dword ptr [edx + 0xa0]
010ba365 85c0                     test eax, eax
010ba367 dbe2                     fnclex 
010ba369 7d18                     jge 0x10ba383
010ba36b 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010ba371 68a0000000               push 0xa0
010ba376 68dc324500               push 0x4532dc
010ba37b 52                       push edx
010ba37c 50                       push eax
010ba37d ff15a0104000             call dword ptr [0x4010a0]
010ba383 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010ba389 50                       push eax
010ba38a ff1514124000             call dword ptr [0x401214]
010ba390 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010ba396 8d958cfeffff             lea edx, [ebp - 0x174]
010ba39c b9bc791801               mov ecx, 0x11879bc
010ba3a1 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010ba3ab ff1518104000             call dword ptr [0x401018]
010ba3b1 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba3b7 ff15ec124000             call dword ptr [0x4012ec]
010ba3bd 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010ba3c3 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba3c9 51                       push ecx
010ba3ca 52                       push edx
010ba3cb 57                       push edi
010ba3cc ff1560104000             call dword ptr [0x401060]
010ba3d2 a1b4901801               mov eax, dword ptr [0x11890b4]
010ba3d7 83c40c                   add esp, 0xc
010ba3da 85c0                     test eax, eax
010ba3dc 7515                     jne 0x10ba3f3
010ba3de 68b4901801               push 0x11890b4
010ba3e3 687c044300               push 0x43047c
010ba3e8 ff1518124000             call dword ptr [0x401218]
010ba3ee a1b4901801               mov eax, dword ptr [0x11890b4]
010ba3f3 8b08                     mov ecx, dword ptr [eax]
010ba3f5 50                       push eax
010ba3f6 ff9134030000             call dword ptr [ecx + 0x334]
010ba3fc 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba402 50                       push eax
010ba403 52                       push edx
010ba404 ff15e4104000             call dword ptr [0x4010e4]
010ba40a 8b08                     mov ecx, dword ptr [eax]
010ba40c 8d951cffffff             lea edx, [ebp - 0xe4]
010ba412 52                       push edx
010ba413 6a09                     push 9
010ba415 50                       push eax
010ba416 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010ba41c ff5140                   call dword ptr [ecx + 0x40]
010ba41f 85c0                     test eax, eax
010ba421 dbe2                     fnclex 
010ba423 7d15                     jge 0x10ba43a
010ba425 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010ba42b 6a40                     push 0x40
010ba42d 6868214500               push 0x452168
010ba432 51                       push ecx
010ba433 50                       push eax
010ba434 ff15a0104000             call dword ptr [0x4010a0]
010ba43a 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010ba440 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba446 51                       push ecx
010ba447 50                       push eax
010ba448 8b10                     mov edx, dword ptr [eax]
010ba44a 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010ba450 ff92a0000000             call dword ptr [edx + 0xa0]
010ba456 85c0                     test eax, eax
010ba458 dbe2                     fnclex 
010ba45a 7d18                     jge 0x10ba474
010ba45c 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010ba462 68a0000000               push 0xa0
010ba467 68dc324500               push 0x4532dc
010ba46c 52                       push edx
010ba46d 50                       push eax
010ba46e ff15a0104000             call dword ptr [0x4010a0]
010ba474 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010ba47a 50                       push eax
010ba47b ff1514124000             call dword ptr [0x401214]
010ba481 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010ba487 8d958cfeffff             lea edx, [ebp - 0x174]
010ba48d b9cc791801               mov ecx, 0x11879cc
010ba492 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010ba49c ff1518104000             call dword ptr [0x401018]
010ba4a2 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba4a8 ff15ec124000             call dword ptr [0x4012ec]
010ba4ae 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010ba4b4 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba4ba 51                       push ecx
010ba4bb 52                       push edx
010ba4bc 57                       push edi
010ba4bd ff1560104000             call dword ptr [0x401060]
010ba4c3 a1b4901801               mov eax, dword ptr [0x11890b4]
010ba4c8 83c40c                   add esp, 0xc
010ba4cb 85c0                     test eax, eax
010ba4cd 7515                     jne 0x10ba4e4
010ba4cf 68b4901801               push 0x11890b4
010ba4d4 687c044300               push 0x43047c
010ba4d9 ff1518124000             call dword ptr [0x401218]
010ba4df a1b4901801               mov eax, dword ptr [0x11890b4]
010ba4e4 8b08                     mov ecx, dword ptr [eax]
010ba4e6 50                       push eax
010ba4e7 ff9134030000             call dword ptr [ecx + 0x334]
010ba4ed 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba4f3 50                       push eax
010ba4f4 52                       push edx
010ba4f5 ff15e4104000             call dword ptr [0x4010e4]
010ba4fb 8b08                     mov ecx, dword ptr [eax]
010ba4fd 8d951cffffff             lea edx, [ebp - 0xe4]
010ba503 52                       push edx
010ba504 6a0a                     push 0xa
010ba506 50                       push eax
010ba507 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010ba50d ff5140                   call dword ptr [ecx + 0x40]
010ba510 85c0                     test eax, eax
010ba512 dbe2                     fnclex 
010ba514 7d15                     jge 0x10ba52b
010ba516 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010ba51c 6a40                     push 0x40
010ba51e 6868214500               push 0x452168
010ba523 51                       push ecx
010ba524 50                       push eax
010ba525 ff15a0104000             call dword ptr [0x4010a0]
010ba52b 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010ba531 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba537 51                       push ecx
010ba538 50                       push eax
010ba539 8b10                     mov edx, dword ptr [eax]
010ba53b 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010ba541 ff92a0000000             call dword ptr [edx + 0xa0]
010ba547 85c0                     test eax, eax
010ba549 dbe2                     fnclex 
010ba54b 7d18                     jge 0x10ba565
010ba54d 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010ba553 68a0000000               push 0xa0
010ba558 68dc324500               push 0x4532dc
010ba55d 52                       push edx
010ba55e 50                       push eax
010ba55f ff15a0104000             call dword ptr [0x4010a0]
010ba565 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010ba56b 50                       push eax
010ba56c ff1514124000             call dword ptr [0x401214]
010ba572 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010ba578 8d958cfeffff             lea edx, [ebp - 0x174]
010ba57e b9f0741801               mov ecx, 0x11874f0
010ba583 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010ba58d ff1518104000             call dword ptr [0x401018]
010ba593 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba599 ff15ec124000             call dword ptr [0x4012ec]
010ba59f 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010ba5a5 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba5ab 51                       push ecx
010ba5ac 52                       push edx
010ba5ad 57                       push edi
010ba5ae ff1560104000             call dword ptr [0x401060]
010ba5b4 a1b4901801               mov eax, dword ptr [0x11890b4]
010ba5b9 83c40c                   add esp, 0xc
010ba5bc 85c0                     test eax, eax
010ba5be 7515                     jne 0x10ba5d5
010ba5c0 68b4901801               push 0x11890b4
010ba5c5 687c044300               push 0x43047c
010ba5ca ff1518124000             call dword ptr [0x401218]
010ba5d0 a1b4901801               mov eax, dword ptr [0x11890b4]
010ba5d5 8b08                     mov ecx, dword ptr [eax]
010ba5d7 50                       push eax
010ba5d8 ff9148030000             call dword ptr [ecx + 0x348]
010ba5de 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba5e4 50                       push eax
010ba5e5 52                       push edx
010ba5e6 ff15e4104000             call dword ptr [0x4010e4]
010ba5ec 8b08                     mov ecx, dword ptr [eax]
010ba5ee 8d951cffffff             lea edx, [ebp - 0xe4]
010ba5f4 52                       push edx
010ba5f5 6a0a                     push 0xa
010ba5f7 50                       push eax
010ba5f8 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010ba5fe ff5140                   call dword ptr [ecx + 0x40]
010ba601 85c0                     test eax, eax
010ba603 dbe2                     fnclex 
010ba605 7d15                     jge 0x10ba61c
010ba607 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010ba60d 6a40                     push 0x40
010ba60f 6868214500               push 0x452168
010ba614 51                       push ecx
010ba615 50                       push eax
010ba616 ff15a0104000             call dword ptr [0x4010a0]
010ba61c 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010ba622 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba628 51                       push ecx
010ba629 50                       push eax
010ba62a 8b10                     mov edx, dword ptr [eax]
010ba62c 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010ba632 ff5250                   call dword ptr [edx + 0x50]
010ba635 85c0                     test eax, eax
010ba637 dbe2                     fnclex 
010ba639 7d15                     jge 0x10ba650
010ba63b 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010ba641 6a50                     push 0x50
010ba643 68f0074500               push 0x4507f0
010ba648 52                       push edx
010ba649 50                       push eax
010ba64a ff15a0104000             call dword ptr [0x4010a0]
010ba650 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010ba656 50                       push eax
010ba657 68a0224500               push 0x4522a0
010ba65c ff1544114000             call dword ptr [0x401144]
010ba662 f7d8                     neg eax
010ba664 1bc0                     sbb eax, eax
010ba666 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba66c 40                       inc eax
010ba66d f7d8                     neg eax
010ba66f 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010ba675 ff15ec124000             call dword ptr [0x4012ec]
010ba67b 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010ba681 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba687 51                       push ecx
010ba688 52                       push edx
010ba689 57                       push edi
010ba68a ff1560104000             call dword ptr [0x401060]
010ba690 83c40c                   add esp, 0xc
010ba693 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010ba69b 7419                     je 0x10ba6b6
010ba69d 68f0741801               push 0x11874f0
010ba6a2 68bc791801               push 0x11879bc
010ba6a7 68cc791801               push 0x11879cc
010ba6ac e81f560000               call 0x10bfcd0
010ba6b1 e9f9010000               jmp 0x10ba8af
010ba6b6 a1b4901801               mov eax, dword ptr [0x11890b4]
010ba6bb 85c0                     test eax, eax
010ba6bd 7515                     jne 0x10ba6d4
010ba6bf 68b4901801               push 0x11890b4
010ba6c4 687c044300               push 0x43047c
010ba6c9 ff1518124000             call dword ptr [0x401218]
010ba6cf a1b4901801               mov eax, dword ptr [0x11890b4]
010ba6d4 8b08                     mov ecx, dword ptr [eax]
010ba6d6 50                       push eax
010ba6d7 ff9148030000             call dword ptr [ecx + 0x348]
010ba6dd 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba6e3 50                       push eax
010ba6e4 52                       push edx
010ba6e5 ff15e4104000             call dword ptr [0x4010e4]
010ba6eb 8b08                     mov ecx, dword ptr [eax]
010ba6ed 8d951cffffff             lea edx, [ebp - 0xe4]
010ba6f3 52                       push edx
010ba6f4 6a0a                     push 0xa
010ba6f6 50                       push eax
010ba6f7 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010ba6fd ff5140                   call dword ptr [ecx + 0x40]
010ba700 85c0                     test eax, eax
010ba702 dbe2                     fnclex 
010ba704 7d15                     jge 0x10ba71b
010ba706 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010ba70c 6a40                     push 0x40
010ba70e 6868214500               push 0x452168
010ba713 51                       push ecx
010ba714 50                       push eax
010ba715 ff15a0104000             call dword ptr [0x4010a0]
010ba71b 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010ba721 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba727 51                       push ecx
010ba728 50                       push eax
010ba729 8b10                     mov edx, dword ptr [eax]
010ba72b 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010ba731 ff5250                   call dword ptr [edx + 0x50]
010ba734 85c0                     test eax, eax
010ba736 dbe2                     fnclex 
010ba738 7d15                     jge 0x10ba74f
010ba73a 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010ba740 6a50                     push 0x50
010ba742 68f0074500               push 0x4507f0
010ba747 52                       push edx
010ba748 50                       push eax
010ba749 ff15a0104000             call dword ptr [0x4010a0]
010ba74f 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010ba755 50                       push eax
010ba756 68ec864500               push 0x4586ec
010ba75b ff1544114000             call dword ptr [0x401144]
010ba761 f7d8                     neg eax
010ba763 1bc0                     sbb eax, eax
010ba765 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba76b 40                       inc eax
010ba76c f7d8                     neg eax
010ba76e 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010ba774 ff15ec124000             call dword ptr [0x4012ec]
010ba77a 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010ba780 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba786 51                       push ecx
010ba787 52                       push edx
010ba788 57                       push edi
010ba789 ff1560104000             call dword ptr [0x401060]
010ba78f 83c40c                   add esp, 0xc
010ba792 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010ba79a 7419                     je 0x10ba7b5
010ba79c 68f0741801               push 0x11874f0
010ba7a1 68bc791801               push 0x11879bc
010ba7a6 68cc791801               push 0x11879cc
010ba7ab e8a05d0000               call 0x10c0550
010ba7b0 e9fa000000               jmp 0x10ba8af
010ba7b5 a1b4901801               mov eax, dword ptr [0x11890b4]
010ba7ba 85c0                     test eax, eax
010ba7bc 7515                     jne 0x10ba7d3
010ba7be 68b4901801               push 0x11890b4
010ba7c3 687c044300               push 0x43047c
010ba7c8 ff1518124000             call dword ptr [0x401218]
010ba7ce a1b4901801               mov eax, dword ptr [0x11890b4]
010ba7d3 8b08                     mov ecx, dword ptr [eax]
010ba7d5 50                       push eax
010ba7d6 ff9148030000             call dword ptr [ecx + 0x348]
010ba7dc 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba7e2 50                       push eax
010ba7e3 52                       push edx
010ba7e4 ff15e4104000             call dword ptr [0x4010e4]
010ba7ea 8b08                     mov ecx, dword ptr [eax]
010ba7ec 8d951cffffff             lea edx, [ebp - 0xe4]
010ba7f2 52                       push edx
010ba7f3 6a0a                     push 0xa
010ba7f5 50                       push eax
010ba7f6 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010ba7fc ff5140                   call dword ptr [ecx + 0x40]
010ba7ff 85c0                     test eax, eax
010ba801 dbe2                     fnclex 
010ba803 7d15                     jge 0x10ba81a
010ba805 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010ba80b 6a40                     push 0x40
010ba80d 6868214500               push 0x452168
010ba812 51                       push ecx
010ba813 50                       push eax
010ba814 ff15a0104000             call dword ptr [0x4010a0]
010ba81a 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010ba820 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba826 51                       push ecx
010ba827 50                       push eax
010ba828 8b10                     mov edx, dword ptr [eax]
010ba82a 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010ba830 ff5250                   call dword ptr [edx + 0x50]
010ba833 85c0                     test eax, eax
010ba835 dbe2                     fnclex 
010ba837 7d15                     jge 0x10ba84e
010ba839 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010ba83f 6a50                     push 0x50
010ba841 68f0074500               push 0x4507f0
010ba846 52                       push edx
010ba847 50                       push eax
010ba848 ff15a0104000             call dword ptr [0x4010a0]
010ba84e 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010ba854 50                       push eax
010ba855 6888854500               push 0x458588
010ba85a ff1544114000             call dword ptr [0x401144]
010ba860 f7d8                     neg eax
010ba862 1bc0                     sbb eax, eax
010ba864 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010ba86a 40                       inc eax
010ba86b f7d8                     neg eax
010ba86d 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010ba873 ff15ec124000             call dword ptr [0x4012ec]
010ba879 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010ba87f 8d9520ffffff             lea edx, [ebp - 0xe0]
010ba885 51                       push ecx
010ba886 52                       push edx
010ba887 57                       push edi
010ba888 ff1560104000             call dword ptr [0x401060]
010ba88e 83c40c                   add esp, 0xc
010ba891 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010ba899 7414                     je 0x10ba8af
010ba89b 68f0741801               push 0x11874f0
010ba8a0 68bc791801               push 0x11879bc
010ba8a5 68cc791801               push 0x11879cc
010ba8aa e831ad0300               call 0x10f55e0
010ba8af 8b5520                   mov edx, dword ptr [ebp + 0x20]
010ba8b2 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010ba8b8 ffd6                     call esi
010ba8ba 8b5528                   mov edx, dword ptr [ebp + 0x28]
010ba8bd 50                       push eax
010ba8be 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010ba8c4 ffd6                     call esi
010ba8c6 50                       push eax
010ba8c7 8d850cffffff             lea eax, [ebp - 0xf4]
010ba8cd 683c781801               push 0x118783c
010ba8d2 50                       push eax
010ba8d3 ff15a0114000             call dword ptr [0x4011a0]
010ba8d9 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010ba8dc 50                       push eax
010ba8dd 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010ba8e3 ffd6                     call esi
010ba8e5 50                       push eax
010ba8e6 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010ba8ec 68c07b1801               push 0x1187bc0
010ba8f1 51                       push ecx
010ba8f2 ff15a0114000             call dword ptr [0x4011a0]
010ba8f8 8d95ecfeffff             lea edx, [ebp - 0x114]
010ba8fe 50                       push eax
010ba8ff 52                       push edx
010ba900 ff1570124000             call dword ptr [0x401270]
010ba906 50                       push eax
010ba907 683c781801               push 0x118783c
010ba90c 8d85dcfeffff             lea eax, [ebp - 0x124]
010ba912 683c781801               push 0x118783c
010ba917 50                       push eax
010ba918 ff15a0114000             call dword ptr [0x4011a0]
010ba91e 50                       push eax
010ba91f 68c07b1801               push 0x1187bc0
010ba924 8d8dccfeffff             lea ecx, [ebp - 0x134]
010ba92a 68c07b1801               push 0x1187bc0
010ba92f 51                       push ecx
010ba930 ff15a0114000             call dword ptr [0x4011a0]
010ba936 8d95bcfeffff             lea edx, [ebp - 0x144]
010ba93c 50                       push eax
010ba93d 52                       push edx
010ba93e ff1570124000             call dword ptr [0x401270]
010ba944 50                       push eax
010ba945 8d85acfeffff             lea eax, [ebp - 0x154]
010ba94b 50                       push eax
010ba94c ff15c0114000             call dword ptr [0x4011c0]
010ba952 8d8d9cfeffff             lea ecx, [ebp - 0x164]
010ba958 50                       push eax
010ba959 51                       push ecx
010ba95a ff1504104000             call dword ptr [0x401004]
010ba960 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010ba963 8bd0                     mov edx, eax
010ba965 ff1520114000             call dword ptr [0x401120]
010ba96b 8d95bcfeffff             lea edx, [ebp - 0x144]
010ba971 8d85ecfeffff             lea eax, [ebp - 0x114]
010ba977 52                       push edx
010ba978 50                       push eax
010ba979 57                       push edi
010ba97a ff1548104000             call dword ptr [0x401048]
010ba980 8b5524                   mov edx, dword ptr [ebp + 0x24]
010ba983 83c40c                   add esp, 0xc
010ba986 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010ba98c ffd6                     call esi
010ba98e 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010ba991 50                       push eax
010ba992 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010ba998 ffd6                     call esi
010ba99a 50                       push eax
010ba99b 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010ba9a1 683c781801               push 0x118783c
010ba9a6 51                       push ecx
010ba9a7 ff15a0114000             call dword ptr [0x4011a0]
010ba9ad 8b5528                   mov edx, dword ptr [ebp + 0x28]
010ba9b0 50                       push eax
010ba9b1 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010ba9b7 ffd6                     call esi
010ba9b9 50                       push eax
010ba9ba 8d95fcfeffff             lea edx, [ebp - 0x104]
010ba9c0 68c07b1801               push 0x1187bc0
010ba9c5 52                       push edx
010ba9c6 ff15a0114000             call dword ptr [0x4011a0]
010ba9cc 50                       push eax
010ba9cd 8d85ecfeffff             lea eax, [ebp - 0x114]
010ba9d3 50                       push eax
010ba9d4 ff1504104000             call dword ptr [0x401004]
010ba9da 50                       push eax
010ba9db 683c781801               push 0x118783c
010ba9e0 8d8ddcfeffff             lea ecx, [ebp - 0x124]
010ba9e6 683c781801               push 0x118783c
010ba9eb 51                       push ecx
010ba9ec ff15a0114000             call dword ptr [0x4011a0]
010ba9f2 50                       push eax
010ba9f3 68c07b1801               push 0x1187bc0
010ba9f8 8d95ccfeffff             lea edx, [ebp - 0x134]
010ba9fe 68c07b1801               push 0x1187bc0
010baa03 52                       push edx
010baa04 ff15a0114000             call dword ptr [0x4011a0]
010baa0a 50                       push eax
010baa0b 8d85bcfeffff             lea eax, [ebp - 0x144]
010baa11 50                       push eax
010baa12 ff1570124000             call dword ptr [0x401270]
010baa18 8d8dacfeffff             lea ecx, [ebp - 0x154]
010baa1e 50                       push eax
010baa1f 51                       push ecx
010baa20 ff15c0114000             call dword ptr [0x4011c0]
010baa26 8d959cfeffff             lea edx, [ebp - 0x164]
010baa2c 50                       push eax
010baa2d 52                       push edx
010baa2e ff1504104000             call dword ptr [0x401004]
010baa34 8b4d24                   mov ecx, dword ptr [ebp + 0x24]
010baa37 8bd0                     mov edx, eax
010baa39 ff1520114000             call dword ptr [0x401120]
010baa3f 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010baa45 ff1524104000             call dword ptr [0x401024]
010baa4b 68cc7a1801               push 0x1187acc
010baa50 8d850cffffff             lea eax, [ebp - 0xf4]
010baa56 6818711801               push 0x1187118
010baa5b 50                       push eax
010baa5c c78594feffff00000000     mov dword ptr [ebp - 0x16c], 0
010baa66 c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010baa70 ff15a0114000             call dword ptr [0x4011a0]
010baa76 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010baa7c 50                       push eax
010baa7d 51                       push ecx
010baa7e ff1550114000             call dword ptr [0x401150]
010baa84 6685c0                   test ax, ax
010baa87 0f842a370000             je 0x10be1b7
010baa8d a1b4901801               mov eax, dword ptr [0x11890b4]
010baa92 85c0                     test eax, eax
010baa94 7515                     jne 0x10baaab
010baa96 68b4901801               push 0x11890b4
010baa9b 687c044300               push 0x43047c
010baaa0 ff1518124000             call dword ptr [0x401218]
010baaa6 a1b4901801               mov eax, dword ptr [0x11890b4]
010baaab 8b10                     mov edx, dword ptr [eax]
010baaad 50                       push eax
010baaae ff9234030000             call dword ptr [edx + 0x334]
010baab4 50                       push eax
010baab5 8d8520ffffff             lea eax, [ebp - 0xe0]
010baabb 50                       push eax
010baabc ff15e4104000             call dword ptr [0x4010e4]
010baac2 8b08                     mov ecx, dword ptr [eax]
010baac4 8d951cffffff             lea edx, [ebp - 0xe4]
010baaca 52                       push edx
010baacb 6a09                     push 9
010baacd 50                       push eax
010baace 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010baad4 ff5140                   call dword ptr [ecx + 0x40]
010baad7 85c0                     test eax, eax
010baad9 dbe2                     fnclex 
010baadb 0f8d55260000             jge 0x10bd136
010baae1 e93b260000               jmp 0x10bd121
010baae6 66833d1c84180100         cmp word ptr [0x118841c], 0
010baaee 68cc7a1801               push 0x1187acc
010baaf3 8d950cffffff             lea edx, [ebp - 0xf4]
010baaf9 6818711801               push 0x1187118
010baafe c78594feffff00000000     mov dword ptr [ebp - 0x16c], 0
010bab08 c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010bab12 52                       push edx
010bab13 0f8449190000             je 0x10bc462
010bab19 ff15a0114000             call dword ptr [0x4011a0]
010bab1f 50                       push eax
010bab20 8d858cfeffff             lea eax, [ebp - 0x174]
010bab26 50                       push eax
010bab27 ff155c124000             call dword ptr [0x40125c]
010bab2d 6685c0                   test ax, ax
010bab30 0f84c1010000             je 0x10bacf7
010bab36 dd0550144000             fld qword ptr [0x401450]
010bab3c d9fa                     fsqrt 
010bab3e 8b5520                   mov edx, dword ptr [ebp + 0x20]
010bab41 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bab47 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010bab51 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010bab57 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010bab5d 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010bab63 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010bab69 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010bab6f ffd6                     call esi
010bab71 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010bab77 50                       push eax
010bab78 8d950cffffff             lea edx, [ebp - 0xf4]
010bab7e 51                       push ecx
010bab7f 52                       push edx
010bab80 ffd3                     call ebx
010bab82 8b5524                   mov edx, dword ptr [ebp + 0x24]
010bab85 50                       push eax
010bab86 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010bab8c ffd6                     call esi
010bab8e 50                       push eax
010bab8f 8d856cfeffff             lea eax, [ebp - 0x194]
010bab95 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010bab9b 50                       push eax
010bab9c 51                       push ecx
010bab9d ffd3                     call ebx
010bab9f 8d95ecfeffff             lea edx, [ebp - 0x114]
010baba5 50                       push eax
010baba6 52                       push edx
010baba7 ff1570124000             call dword ptr [0x401270]
010babad 50                       push eax
010babae ff154c124000             call dword ptr [0x40124c]
010babb4 d9fa                     fsqrt 
010babb6 8d853cfeffff             lea eax, [ebp - 0x1c4]
010babbc 8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010babc2 50                       push eax
010babc3 51                       push ecx
010babc4 8d95dcfeffff             lea edx, [ebp - 0x124]
010babca 6818711801               push 0x1187118
010babcf 52                       push edx
010babd0 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010babda c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010babe4 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010babea dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010babf0 ff15c0114000             call dword ptr [0x4011c0]
010babf6 50                       push eax
010babf7 8d85ccfeffff             lea eax, [ebp - 0x134]
010babfd 50                       push eax
010babfe ff15a0114000             call dword ptr [0x4011a0]
010bac04 8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010bac0a 50                       push eax
010bac0b 8d95bcfeffff             lea edx, [ebp - 0x144]
010bac11 51                       push ecx
010bac12 52                       push edx
010bac13 ff15c0114000             call dword ptr [0x4011c0]
010bac19 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010bac1f 8bd0                     mov edx, eax
010bac21 ff1518104000             call dword ptr [0x401018]
010bac27 8d8decfeffff             lea ecx, [ebp - 0x114]
010bac2d ff1524104000             call dword ptr [0x401024]
010bac33 8b5528                   mov edx, dword ptr [ebp + 0x28]
010bac36 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bac3c 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010bac42 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010bac48 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010bac4e 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010bac54 ffd6                     call esi
010bac56 50                       push eax
010bac57 8d858cfeffff             lea eax, [ebp - 0x174]
010bac5d 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010bac63 50                       push eax
010bac64 51                       push ecx
010bac65 ffd3                     call ebx
010bac67 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010bac6a 50                       push eax
010bac6b 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010bac71 ffd6                     call esi
010bac73 8d956cfeffff             lea edx, [ebp - 0x194]
010bac79 50                       push eax
010bac7a 52                       push edx
010bac7b 8d85fcfeffff             lea eax, [ebp - 0x104]
010bac81 50                       push eax
010bac82 ffd3                     call ebx
010bac84 8d8decfeffff             lea ecx, [ebp - 0x114]
010bac8a 50                       push eax
010bac8b 51                       push ecx
010bac8c ff1570124000             call dword ptr [0x401270]
010bac92 50                       push eax
010bac93 ff154c124000             call dword ptr [0x40124c]
010bac99 d9fa                     fsqrt 
010bac9b 8b0d20871801             mov ecx, dword ptr [0x1188720]
010baca1 8d954cfeffff             lea edx, [ebp - 0x1b4]
010baca7 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010bacb1 dd0550144000             fld qword ptr [0x401450]
010bacb7 d9fa                     fsqrt 
010bacb9 d8c9                     fmul st(1)
010bacbb 833d0070180100           cmp dword ptr [0x1187000], 0
010bacc2 7508                     jne 0x10baccc
010bacc4 dc35b0134000             fdiv qword ptr [0x4013b0]
010bacca eb11                     jmp 0x10bacdd
010baccc ff35b4134000             push dword ptr [0x4013b4]
010bacd2 ff35b0134000             push dword ptr [0x4013b0]
010bacd8 e8c7c435ff               call 0x4171a4
010bacdd dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010bace3 ddd8                     fstp st(0)
010bace5 ff1518104000             call dword ptr [0x401018]
010baceb 8d8decfeffff             lea ecx, [ebp - 0x114]
010bacf1 ff1524104000             call dword ptr [0x401024]
010bacf7 a1b4901801               mov eax, dword ptr [0x11890b4]
010bacfc 85c0                     test eax, eax
010bacfe 7515                     jne 0x10bad15
010bad00 68b4901801               push 0x11890b4
010bad05 687c044300               push 0x43047c
010bad0a ff1518124000             call dword ptr [0x401218]
010bad10 a1b4901801               mov eax, dword ptr [0x11890b4]
010bad15 8b10                     mov edx, dword ptr [eax]
010bad17 50                       push eax
010bad18 ff9248030000             call dword ptr [edx + 0x348]
010bad1e 50                       push eax
010bad1f 8d8520ffffff             lea eax, [ebp - 0xe0]
010bad25 50                       push eax
010bad26 ff15e4104000             call dword ptr [0x4010e4]
010bad2c 8b08                     mov ecx, dword ptr [eax]
010bad2e 8d951cffffff             lea edx, [ebp - 0xe4]
010bad34 52                       push edx
010bad35 6a1d                     push 0x1d
010bad37 50                       push eax
010bad38 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bad3e ff5140                   call dword ptr [ecx + 0x40]
010bad41 85c0                     test eax, eax
010bad43 dbe2                     fnclex 
010bad45 7d15                     jge 0x10bad5c
010bad47 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bad4d 6a40                     push 0x40
010bad4f 6868214500               push 0x452168
010bad54 51                       push ecx
010bad55 50                       push eax
010bad56 ff15a0104000             call dword ptr [0x4010a0]
010bad5c 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bad62 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bad68 51                       push ecx
010bad69 50                       push eax
010bad6a 8b10                     mov edx, dword ptr [eax]
010bad6c 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bad72 ff5250                   call dword ptr [edx + 0x50]
010bad75 85c0                     test eax, eax
010bad77 dbe2                     fnclex 
010bad79 7d15                     jge 0x10bad90
010bad7b 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bad81 6a50                     push 0x50
010bad83 68f0074500               push 0x4507f0
010bad88 52                       push edx
010bad89 50                       push eax
010bad8a ff15a0104000             call dword ptr [0x4010a0]
010bad90 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bad96 50                       push eax
010bad97 68007d4500               push 0x457d00
010bad9c ff1544114000             call dword ptr [0x401144]
010bada2 f7d8                     neg eax
010bada4 1bc0                     sbb eax, eax
010bada6 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010badac 40                       inc eax
010badad 51                       push ecx
010badae 68cc7a1801               push 0x1187acc
010badb3 8d950cffffff             lea edx, [ebp - 0xf4]
010badb9 f7d8                     neg eax
010badbb 6818711801               push 0x1187118
010badc0 52                       push edx
010badc1 66898584feffff           mov word ptr [ebp - 0x17c], ax
010badc8 c7857cfeffff0b000000     mov dword ptr [ebp - 0x184], 0xb
010badd2 c78594feffff00000000     mov dword ptr [ebp - 0x16c], 0
010baddc c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010bade6 ff15a0114000             call dword ptr [0x4011a0]
010badec 50                       push eax
010baded 8d85fcfeffff             lea eax, [ebp - 0x104]
010badf3 68c0701801               push 0x11870c0
010badf8 50                       push eax
010badf9 ff15a0114000             call dword ptr [0x4011a0]
010badff 50                       push eax
010bae00 8d8decfeffff             lea ecx, [ebp - 0x114]
010bae06 6834751801               push 0x1187534
010bae0b 51                       push ecx
010bae0c ff15a0114000             call dword ptr [0x4011a0]
010bae12 50                       push eax
010bae13 8d958cfeffff             lea edx, [ebp - 0x174]
010bae19 8d85dcfeffff             lea eax, [ebp - 0x124]
010bae1f 52                       push edx
010bae20 50                       push eax
010bae21 ff1580104000             call dword ptr [0x401080]
010bae27 8d8dccfeffff             lea ecx, [ebp - 0x134]
010bae2d 50                       push eax
010bae2e 51                       push ecx
010bae2f ff1598114000             call dword ptr [0x401198]
010bae35 50                       push eax
010bae36 ff1508114000             call dword ptr [0x401108]
010bae3c 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bae42 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bae48 ff15ec124000             call dword ptr [0x4012ec]
010bae4e 8d951cffffff             lea edx, [ebp - 0xe4]
010bae54 8d8520ffffff             lea eax, [ebp - 0xe0]
010bae5a 52                       push edx
010bae5b 50                       push eax
010bae5c 57                       push edi
010bae5d ff1560104000             call dword ptr [0x401060]
010bae63 83c40c                   add esp, 0xc
010bae66 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bae6c ff1524104000             call dword ptr [0x401024]
010bae72 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bae7a 0f84e0010000             je 0x10bb060
010bae80 8b4d2c                   mov ecx, dword ptr [ebp + 0x2c]
010bae83 8b5528                   mov edx, dword ptr [ebp + 0x28]
010bae86 8b4524                   mov eax, dword ptr [ebp + 0x24]
010bae89 51                       push ecx
010bae8a 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010bae8d 52                       push edx
010bae8e 50                       push eax
010bae8f 51                       push ecx
010bae90 6834751801               push 0x1187534
010bae95 68c0701801               push 0x11870c0
010bae9a e8711b0400               call 0x10fca10
010bae9f dd0550144000             fld qword ptr [0x401450]
010baea5 d9fa                     fsqrt 
010baea7 8b5520                   mov edx, dword ptr [ebp + 0x20]
010baeaa 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010baeb0 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010baeba 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010baec0 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010baec6 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010baecc 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010baed2 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010baed8 ffd6                     call esi
010baeda 50                       push eax
010baedb 8d958cfeffff             lea edx, [ebp - 0x174]
010baee1 8d850cffffff             lea eax, [ebp - 0xf4]
010baee7 52                       push edx
010baee8 50                       push eax
010baee9 ffd3                     call ebx
010baeeb 8b5524                   mov edx, dword ptr [ebp + 0x24]
010baeee 50                       push eax
010baeef 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010baef5 ffd6                     call esi
010baef7 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010baefd 50                       push eax
010baefe 8d95fcfeffff             lea edx, [ebp - 0x104]
010baf04 51                       push ecx
010baf05 52                       push edx
010baf06 ffd3                     call ebx
010baf08 50                       push eax
010baf09 8d85ecfeffff             lea eax, [ebp - 0x114]
010baf0f 50                       push eax
010baf10 ff1570124000             call dword ptr [0x401270]
010baf16 50                       push eax
010baf17 ff154c124000             call dword ptr [0x40124c]
010baf1d d9fa                     fsqrt 
010baf1f 8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
010baf25 8d954cfeffff             lea edx, [ebp - 0x1b4]
010baf2b 51                       push ecx
010baf2c 52                       push edx
010baf2d 8d85dcfeffff             lea eax, [ebp - 0x124]
010baf33 68c0701801               push 0x11870c0
010baf38 50                       push eax
010baf39 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010baf43 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010baf4d 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010baf53 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010baf59 ff15c0114000             call dword ptr [0x4011c0]
010baf5f 8d8dccfeffff             lea ecx, [ebp - 0x134]
010baf65 50                       push eax
010baf66 51                       push ecx
010baf67 ff15a0114000             call dword ptr [0x4011a0]
010baf6d 50                       push eax
010baf6e 8d952cfeffff             lea edx, [ebp - 0x1d4]
010baf74 8d85bcfeffff             lea eax, [ebp - 0x144]
010baf7a 52                       push edx
010baf7b 50                       push eax
010baf7c ff15c0114000             call dword ptr [0x4011c0]
010baf82 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010baf88 8bd0                     mov edx, eax
010baf8a ff1518104000             call dword ptr [0x401018]
010baf90 8d8decfeffff             lea ecx, [ebp - 0x114]
010baf96 ff1524104000             call dword ptr [0x401024]
010baf9c 8b5528                   mov edx, dword ptr [ebp + 0x28]
010baf9f 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bafa5 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010bafab 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010bafb1 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010bafb7 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010bafbd ffd6                     call esi
010bafbf 50                       push eax
010bafc0 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010bafc6 8d950cffffff             lea edx, [ebp - 0xf4]
010bafcc 51                       push ecx
010bafcd 52                       push edx
010bafce ffd3                     call ebx
010bafd0 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010bafd3 50                       push eax
010bafd4 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010bafda ffd6                     call esi
010bafdc 50                       push eax
010bafdd 8d856cfeffff             lea eax, [ebp - 0x194]
010bafe3 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010bafe9 50                       push eax
010bafea 51                       push ecx
010bafeb ffd3                     call ebx
010bafed 8d95ecfeffff             lea edx, [ebp - 0x114]
010baff3 50                       push eax
010baff4 52                       push edx
010baff5 ff1570124000             call dword ptr [0x401270]
010baffb 50                       push eax
010baffc ff154c124000             call dword ptr [0x40124c]
010bb002 d9fa                     fsqrt 
010bb004 8b0d20871801             mov ecx, dword ptr [0x1188720]
010bb00a 8d954cfeffff             lea edx, [ebp - 0x1b4]
010bb010 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010bb01a dd0550144000             fld qword ptr [0x401450]
010bb020 d9fa                     fsqrt 
010bb022 d8c9                     fmul st(1)
010bb024 833d0070180100           cmp dword ptr [0x1187000], 0
010bb02b 7508                     jne 0x10bb035
010bb02d dc35b0134000             fdiv qword ptr [0x4013b0]
010bb033 eb11                     jmp 0x10bb046
010bb035 ff35b4134000             push dword ptr [0x4013b4]
010bb03b ff35b0134000             push dword ptr [0x4013b0]
010bb041 e85ec135ff               call 0x4171a4
010bb046 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010bb04c ddd8                     fstp st(0)
010bb04e ff1518104000             call dword ptr [0x401018]
010bb054 8d8decfeffff             lea ecx, [ebp - 0x114]
010bb05a ff1524104000             call dword ptr [0x401024]
010bb060 6800c05840               push 0x4058c000
010bb065 6a00                     push 0
010bb067 6800002440               push 0x40240000
010bb06c 6a00                     push 0
010bb06e ff1548124000             call dword ptr [0x401248]
010bb074 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bb07a 8d958cfeffff             lea edx, [ebp - 0x174]
010bb080 b93c781801               mov ecx, 0x118783c
010bb085 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bb08f ff1518104000             call dword ptr [0x401018]
010bb095 6800c05840               push 0x4058c000
010bb09a 6a00                     push 0
010bb09c 6800002440               push 0x40240000
010bb0a1 6a00                     push 0
010bb0a3 ff1548124000             call dword ptr [0x401248]
010bb0a9 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bb0af 8d958cfeffff             lea edx, [ebp - 0x174]
010bb0b5 b9c07b1801               mov ecx, 0x1187bc0
010bb0ba c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bb0c4 ff1518104000             call dword ptr [0x401018]
010bb0ca a1b4901801               mov eax, dword ptr [0x11890b4]
010bb0cf 85c0                     test eax, eax
010bb0d1 7515                     jne 0x10bb0e8
010bb0d3 68b4901801               push 0x11890b4
010bb0d8 687c044300               push 0x43047c
010bb0dd ff1518124000             call dword ptr [0x401218]
010bb0e3 a1b4901801               mov eax, dword ptr [0x11890b4]
010bb0e8 8b08                     mov ecx, dword ptr [eax]
010bb0ea 50                       push eax
010bb0eb ff9134030000             call dword ptr [ecx + 0x334]
010bb0f1 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb0f7 50                       push eax
010bb0f8 52                       push edx
010bb0f9 ff15e4104000             call dword ptr [0x4010e4]
010bb0ff 8b08                     mov ecx, dword ptr [eax]
010bb101 8d951cffffff             lea edx, [ebp - 0xe4]
010bb107 52                       push edx
010bb108 6a04                     push 4
010bb10a 50                       push eax
010bb10b 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bb111 ff5140                   call dword ptr [ecx + 0x40]
010bb114 85c0                     test eax, eax
010bb116 dbe2                     fnclex 
010bb118 7d15                     jge 0x10bb12f
010bb11a 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bb120 6a40                     push 0x40
010bb122 6868214500               push 0x452168
010bb127 51                       push ecx
010bb128 50                       push eax
010bb129 ff15a0104000             call dword ptr [0x4010a0]
010bb12f 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bb135 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb13b 51                       push ecx
010bb13c 50                       push eax
010bb13d 8b10                     mov edx, dword ptr [eax]
010bb13f 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bb145 ff92a0000000             call dword ptr [edx + 0xa0]
010bb14b 85c0                     test eax, eax
010bb14d dbe2                     fnclex 
010bb14f 7d18                     jge 0x10bb169
010bb151 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bb157 68a0000000               push 0xa0
010bb15c 68dc324500               push 0x4532dc
010bb161 52                       push edx
010bb162 50                       push eax
010bb163 ff15a0104000             call dword ptr [0x4010a0]
010bb169 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bb16f 50                       push eax
010bb170 ff1514124000             call dword ptr [0x401214]
010bb176 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bb17c 8d958cfeffff             lea edx, [ebp - 0x174]
010bb182 b9bc791801               mov ecx, 0x11879bc
010bb187 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bb191 ff1518104000             call dword ptr [0x401018]
010bb197 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb19d ff15ec124000             call dword ptr [0x4012ec]
010bb1a3 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bb1a9 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb1af 51                       push ecx
010bb1b0 52                       push edx
010bb1b1 57                       push edi
010bb1b2 ff1560104000             call dword ptr [0x401060]
010bb1b8 a1b4901801               mov eax, dword ptr [0x11890b4]
010bb1bd 83c40c                   add esp, 0xc
010bb1c0 85c0                     test eax, eax
010bb1c2 7515                     jne 0x10bb1d9
010bb1c4 68b4901801               push 0x11890b4
010bb1c9 687c044300               push 0x43047c
010bb1ce ff1518124000             call dword ptr [0x401218]
010bb1d4 a1b4901801               mov eax, dword ptr [0x11890b4]
010bb1d9 8b08                     mov ecx, dword ptr [eax]
010bb1db 50                       push eax
010bb1dc ff9134030000             call dword ptr [ecx + 0x334]
010bb1e2 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb1e8 50                       push eax
010bb1e9 52                       push edx
010bb1ea ff15e4104000             call dword ptr [0x4010e4]
010bb1f0 8b08                     mov ecx, dword ptr [eax]
010bb1f2 8d951cffffff             lea edx, [ebp - 0xe4]
010bb1f8 52                       push edx
010bb1f9 6a05                     push 5
010bb1fb 50                       push eax
010bb1fc 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bb202 ff5140                   call dword ptr [ecx + 0x40]
010bb205 85c0                     test eax, eax
010bb207 dbe2                     fnclex 
010bb209 7d15                     jge 0x10bb220
010bb20b 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bb211 6a40                     push 0x40
010bb213 6868214500               push 0x452168
010bb218 51                       push ecx
010bb219 50                       push eax
010bb21a ff15a0104000             call dword ptr [0x4010a0]
010bb220 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bb226 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb22c 51                       push ecx
010bb22d 50                       push eax
010bb22e 8b10                     mov edx, dword ptr [eax]
010bb230 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bb236 ff92a0000000             call dword ptr [edx + 0xa0]
010bb23c 85c0                     test eax, eax
010bb23e dbe2                     fnclex 
010bb240 7d18                     jge 0x10bb25a
010bb242 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bb248 68a0000000               push 0xa0
010bb24d 68dc324500               push 0x4532dc
010bb252 52                       push edx
010bb253 50                       push eax
010bb254 ff15a0104000             call dword ptr [0x4010a0]
010bb25a 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bb260 50                       push eax
010bb261 ff1514124000             call dword ptr [0x401214]
010bb267 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bb26d 8d958cfeffff             lea edx, [ebp - 0x174]
010bb273 b9cc791801               mov ecx, 0x11879cc
010bb278 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bb282 ff1518104000             call dword ptr [0x401018]
010bb288 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb28e ff15ec124000             call dword ptr [0x4012ec]
010bb294 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bb29a 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb2a0 51                       push ecx
010bb2a1 52                       push edx
010bb2a2 57                       push edi
010bb2a3 ff1560104000             call dword ptr [0x401060]
010bb2a9 a1b4901801               mov eax, dword ptr [0x11890b4]
010bb2ae 83c40c                   add esp, 0xc
010bb2b1 85c0                     test eax, eax
010bb2b3 7515                     jne 0x10bb2ca
010bb2b5 68b4901801               push 0x11890b4
010bb2ba 687c044300               push 0x43047c
010bb2bf ff1518124000             call dword ptr [0x401218]
010bb2c5 a1b4901801               mov eax, dword ptr [0x11890b4]
010bb2ca 8b08                     mov ecx, dword ptr [eax]
010bb2cc 50                       push eax
010bb2cd ff9134030000             call dword ptr [ecx + 0x334]
010bb2d3 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb2d9 50                       push eax
010bb2da 52                       push edx
010bb2db ff15e4104000             call dword ptr [0x4010e4]
010bb2e1 8b08                     mov ecx, dword ptr [eax]
010bb2e3 8d951cffffff             lea edx, [ebp - 0xe4]
010bb2e9 52                       push edx
010bb2ea 6a06                     push 6
010bb2ec 50                       push eax
010bb2ed 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bb2f3 ff5140                   call dword ptr [ecx + 0x40]
010bb2f6 85c0                     test eax, eax
010bb2f8 dbe2                     fnclex 
010bb2fa 7d15                     jge 0x10bb311
010bb2fc 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bb302 6a40                     push 0x40
010bb304 6868214500               push 0x452168
010bb309 51                       push ecx
010bb30a 50                       push eax
010bb30b ff15a0104000             call dword ptr [0x4010a0]
010bb311 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bb317 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb31d 51                       push ecx
010bb31e 50                       push eax
010bb31f 8b10                     mov edx, dword ptr [eax]
010bb321 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bb327 ff92a0000000             call dword ptr [edx + 0xa0]
010bb32d 85c0                     test eax, eax
010bb32f dbe2                     fnclex 
010bb331 7d18                     jge 0x10bb34b
010bb333 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bb339 68a0000000               push 0xa0
010bb33e 68dc324500               push 0x4532dc
010bb343 52                       push edx
010bb344 50                       push eax
010bb345 ff15a0104000             call dword ptr [0x4010a0]
010bb34b 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bb351 50                       push eax
010bb352 ff1514124000             call dword ptr [0x401214]
010bb358 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bb35e 8d958cfeffff             lea edx, [ebp - 0x174]
010bb364 b9f0741801               mov ecx, 0x11874f0
010bb369 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bb373 ff1518104000             call dword ptr [0x401018]
010bb379 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb37f ff15ec124000             call dword ptr [0x4012ec]
010bb385 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bb38b 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb391 51                       push ecx
010bb392 52                       push edx
010bb393 57                       push edi
010bb394 ff1560104000             call dword ptr [0x401060]
010bb39a a1b4901801               mov eax, dword ptr [0x11890b4]
010bb39f 83c40c                   add esp, 0xc
010bb3a2 85c0                     test eax, eax
010bb3a4 7515                     jne 0x10bb3bb
010bb3a6 68b4901801               push 0x11890b4
010bb3ab 687c044300               push 0x43047c
010bb3b0 ff1518124000             call dword ptr [0x401218]
010bb3b6 a1b4901801               mov eax, dword ptr [0x11890b4]
010bb3bb 8b08                     mov ecx, dword ptr [eax]
010bb3bd 50                       push eax
010bb3be ff9148030000             call dword ptr [ecx + 0x348]
010bb3c4 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb3ca 50                       push eax
010bb3cb 52                       push edx
010bb3cc ff15e4104000             call dword ptr [0x4010e4]
010bb3d2 8b08                     mov ecx, dword ptr [eax]
010bb3d4 8d951cffffff             lea edx, [ebp - 0xe4]
010bb3da 52                       push edx
010bb3db 6a06                     push 6
010bb3dd 50                       push eax
010bb3de 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bb3e4 ff5140                   call dword ptr [ecx + 0x40]
010bb3e7 85c0                     test eax, eax
010bb3e9 dbe2                     fnclex 
010bb3eb 7d15                     jge 0x10bb402
010bb3ed 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bb3f3 6a40                     push 0x40
010bb3f5 6868214500               push 0x452168
010bb3fa 51                       push ecx
010bb3fb 50                       push eax
010bb3fc ff15a0104000             call dword ptr [0x4010a0]
010bb402 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bb408 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb40e 51                       push ecx
010bb40f 50                       push eax
010bb410 8b10                     mov edx, dword ptr [eax]
010bb412 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bb418 ff5250                   call dword ptr [edx + 0x50]
010bb41b 85c0                     test eax, eax
010bb41d dbe2                     fnclex 
010bb41f 7d15                     jge 0x10bb436
010bb421 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bb427 6a50                     push 0x50
010bb429 68f0074500               push 0x4507f0
010bb42e 52                       push edx
010bb42f 50                       push eax
010bb430 ff15a0104000             call dword ptr [0x4010a0]
010bb436 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bb43c 50                       push eax
010bb43d 68a0224500               push 0x4522a0
010bb442 ff1544114000             call dword ptr [0x401144]
010bb448 f7d8                     neg eax
010bb44a 1bc0                     sbb eax, eax
010bb44c 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb452 40                       inc eax
010bb453 f7d8                     neg eax
010bb455 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bb45b ff15ec124000             call dword ptr [0x4012ec]
010bb461 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bb467 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb46d 51                       push ecx
010bb46e 52                       push edx
010bb46f 57                       push edi
010bb470 ff1560104000             call dword ptr [0x401060]
010bb476 83c40c                   add esp, 0xc
010bb479 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bb481 7419                     je 0x10bb49c
010bb483 68f0741801               push 0x11874f0
010bb488 68bc791801               push 0x11879bc
010bb48d 68cc791801               push 0x11879cc
010bb492 e839480000               call 0x10bfcd0
010bb497 e9f9010000               jmp 0x10bb695
010bb49c a1b4901801               mov eax, dword ptr [0x11890b4]
010bb4a1 85c0                     test eax, eax
010bb4a3 7515                     jne 0x10bb4ba
010bb4a5 68b4901801               push 0x11890b4
010bb4aa 687c044300               push 0x43047c
010bb4af ff1518124000             call dword ptr [0x401218]
010bb4b5 a1b4901801               mov eax, dword ptr [0x11890b4]
010bb4ba 8b08                     mov ecx, dword ptr [eax]
010bb4bc 50                       push eax
010bb4bd ff9148030000             call dword ptr [ecx + 0x348]
010bb4c3 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb4c9 50                       push eax
010bb4ca 52                       push edx
010bb4cb ff15e4104000             call dword ptr [0x4010e4]
010bb4d1 8b08                     mov ecx, dword ptr [eax]
010bb4d3 8d951cffffff             lea edx, [ebp - 0xe4]
010bb4d9 52                       push edx
010bb4da 6a06                     push 6
010bb4dc 50                       push eax
010bb4dd 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bb4e3 ff5140                   call dword ptr [ecx + 0x40]
010bb4e6 85c0                     test eax, eax
010bb4e8 dbe2                     fnclex 
010bb4ea 7d15                     jge 0x10bb501
010bb4ec 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bb4f2 6a40                     push 0x40
010bb4f4 6868214500               push 0x452168
010bb4f9 51                       push ecx
010bb4fa 50                       push eax
010bb4fb ff15a0104000             call dword ptr [0x4010a0]
010bb501 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bb507 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb50d 51                       push ecx
010bb50e 50                       push eax
010bb50f 8b10                     mov edx, dword ptr [eax]
010bb511 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bb517 ff5250                   call dword ptr [edx + 0x50]
010bb51a 85c0                     test eax, eax
010bb51c dbe2                     fnclex 
010bb51e 7d15                     jge 0x10bb535
010bb520 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bb526 6a50                     push 0x50
010bb528 68f0074500               push 0x4507f0
010bb52d 52                       push edx
010bb52e 50                       push eax
010bb52f ff15a0104000             call dword ptr [0x4010a0]
010bb535 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bb53b 50                       push eax
010bb53c 68ec864500               push 0x4586ec
010bb541 ff1544114000             call dword ptr [0x401144]
010bb547 f7d8                     neg eax
010bb549 1bc0                     sbb eax, eax
010bb54b 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb551 40                       inc eax
010bb552 f7d8                     neg eax
010bb554 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bb55a ff15ec124000             call dword ptr [0x4012ec]
010bb560 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bb566 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb56c 51                       push ecx
010bb56d 52                       push edx
010bb56e 57                       push edi
010bb56f ff1560104000             call dword ptr [0x401060]
010bb575 83c40c                   add esp, 0xc
010bb578 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bb580 7419                     je 0x10bb59b
010bb582 68f0741801               push 0x11874f0
010bb587 68bc791801               push 0x11879bc
010bb58c 68cc791801               push 0x11879cc
010bb591 e8ba4f0000               call 0x10c0550
010bb596 e9fa000000               jmp 0x10bb695
010bb59b a1b4901801               mov eax, dword ptr [0x11890b4]
010bb5a0 85c0                     test eax, eax
010bb5a2 7515                     jne 0x10bb5b9
010bb5a4 68b4901801               push 0x11890b4
010bb5a9 687c044300               push 0x43047c
010bb5ae ff1518124000             call dword ptr [0x401218]
010bb5b4 a1b4901801               mov eax, dword ptr [0x11890b4]
010bb5b9 8b08                     mov ecx, dword ptr [eax]
010bb5bb 50                       push eax
010bb5bc ff9148030000             call dword ptr [ecx + 0x348]
010bb5c2 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb5c8 50                       push eax
010bb5c9 52                       push edx
010bb5ca ff15e4104000             call dword ptr [0x4010e4]
010bb5d0 8b08                     mov ecx, dword ptr [eax]
010bb5d2 8d951cffffff             lea edx, [ebp - 0xe4]
010bb5d8 52                       push edx
010bb5d9 6a06                     push 6
010bb5db 50                       push eax
010bb5dc 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bb5e2 ff5140                   call dword ptr [ecx + 0x40]
010bb5e5 85c0                     test eax, eax
010bb5e7 dbe2                     fnclex 
010bb5e9 7d15                     jge 0x10bb600
010bb5eb 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bb5f1 6a40                     push 0x40
010bb5f3 6868214500               push 0x452168
010bb5f8 51                       push ecx
010bb5f9 50                       push eax
010bb5fa ff15a0104000             call dword ptr [0x4010a0]
010bb600 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bb606 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb60c 51                       push ecx
010bb60d 50                       push eax
010bb60e 8b10                     mov edx, dword ptr [eax]
010bb610 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bb616 ff5250                   call dword ptr [edx + 0x50]
010bb619 85c0                     test eax, eax
010bb61b dbe2                     fnclex 
010bb61d 7d15                     jge 0x10bb634
010bb61f 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bb625 6a50                     push 0x50
010bb627 68f0074500               push 0x4507f0
010bb62c 52                       push edx
010bb62d 50                       push eax
010bb62e ff15a0104000             call dword ptr [0x4010a0]
010bb634 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bb63a 50                       push eax
010bb63b 6888854500               push 0x458588
010bb640 ff1544114000             call dword ptr [0x401144]
010bb646 f7d8                     neg eax
010bb648 1bc0                     sbb eax, eax
010bb64a 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb650 40                       inc eax
010bb651 f7d8                     neg eax
010bb653 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bb659 ff15ec124000             call dword ptr [0x4012ec]
010bb65f 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bb665 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb66b 51                       push ecx
010bb66c 52                       push edx
010bb66d 57                       push edi
010bb66e ff1560104000             call dword ptr [0x401060]
010bb674 83c40c                   add esp, 0xc
010bb677 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bb67f 7414                     je 0x10bb695
010bb681 68f0741801               push 0x11874f0
010bb686 68bc791801               push 0x11879bc
010bb68b 68cc791801               push 0x11879cc
010bb690 e84b9f0300               call 0x10f55e0
010bb695 a1b4901801               mov eax, dword ptr [0x11890b4]
010bb69a 85c0                     test eax, eax
010bb69c 7515                     jne 0x10bb6b3
010bb69e 68b4901801               push 0x11890b4
010bb6a3 687c044300               push 0x43047c
010bb6a8 ff1518124000             call dword ptr [0x401218]
010bb6ae a1b4901801               mov eax, dword ptr [0x11890b4]
010bb6b3 8b08                     mov ecx, dword ptr [eax]
010bb6b5 50                       push eax
010bb6b6 ff9134030000             call dword ptr [ecx + 0x334]
010bb6bc 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb6c2 50                       push eax
010bb6c3 52                       push edx
010bb6c4 ff15e4104000             call dword ptr [0x4010e4]
010bb6ca 8b08                     mov ecx, dword ptr [eax]
010bb6cc 8d951cffffff             lea edx, [ebp - 0xe4]
010bb6d2 52                       push edx
010bb6d3 6a08                     push 8
010bb6d5 50                       push eax
010bb6d6 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bb6dc ff5140                   call dword ptr [ecx + 0x40]
010bb6df 85c0                     test eax, eax
010bb6e1 dbe2                     fnclex 
010bb6e3 7d15                     jge 0x10bb6fa
010bb6e5 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bb6eb 6a40                     push 0x40
010bb6ed 6868214500               push 0x452168
010bb6f2 51                       push ecx
010bb6f3 50                       push eax
010bb6f4 ff15a0104000             call dword ptr [0x4010a0]
010bb6fa 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bb700 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb706 51                       push ecx
010bb707 50                       push eax
010bb708 8b10                     mov edx, dword ptr [eax]
010bb70a 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bb710 ff92a0000000             call dword ptr [edx + 0xa0]
010bb716 85c0                     test eax, eax
010bb718 dbe2                     fnclex 
010bb71a 7d18                     jge 0x10bb734
010bb71c 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bb722 68a0000000               push 0xa0
010bb727 68dc324500               push 0x4532dc
010bb72c 52                       push edx
010bb72d 50                       push eax
010bb72e ff15a0104000             call dword ptr [0x4010a0]
010bb734 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bb73a 50                       push eax
010bb73b ff1514124000             call dword ptr [0x401214]
010bb741 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bb747 8d958cfeffff             lea edx, [ebp - 0x174]
010bb74d b9bc791801               mov ecx, 0x11879bc
010bb752 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bb75c ff1518104000             call dword ptr [0x401018]
010bb762 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb768 ff15ec124000             call dword ptr [0x4012ec]
010bb76e 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bb774 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb77a 51                       push ecx
010bb77b 52                       push edx
010bb77c 57                       push edi
010bb77d ff1560104000             call dword ptr [0x401060]
010bb783 a1b4901801               mov eax, dword ptr [0x11890b4]
010bb788 83c40c                   add esp, 0xc
010bb78b 85c0                     test eax, eax
010bb78d 7515                     jne 0x10bb7a4
010bb78f 68b4901801               push 0x11890b4
010bb794 687c044300               push 0x43047c
010bb799 ff1518124000             call dword ptr [0x401218]
010bb79f a1b4901801               mov eax, dword ptr [0x11890b4]
010bb7a4 8b08                     mov ecx, dword ptr [eax]
010bb7a6 50                       push eax
010bb7a7 ff9134030000             call dword ptr [ecx + 0x334]
010bb7ad 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb7b3 50                       push eax
010bb7b4 52                       push edx
010bb7b5 ff15e4104000             call dword ptr [0x4010e4]
010bb7bb 8b08                     mov ecx, dword ptr [eax]
010bb7bd 8d951cffffff             lea edx, [ebp - 0xe4]
010bb7c3 52                       push edx
010bb7c4 6a09                     push 9
010bb7c6 50                       push eax
010bb7c7 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bb7cd ff5140                   call dword ptr [ecx + 0x40]
010bb7d0 85c0                     test eax, eax
010bb7d2 dbe2                     fnclex 
010bb7d4 7d15                     jge 0x10bb7eb
010bb7d6 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bb7dc 6a40                     push 0x40
010bb7de 6868214500               push 0x452168
010bb7e3 51                       push ecx
010bb7e4 50                       push eax
010bb7e5 ff15a0104000             call dword ptr [0x4010a0]
010bb7eb 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bb7f1 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb7f7 51                       push ecx
010bb7f8 50                       push eax
010bb7f9 8b10                     mov edx, dword ptr [eax]
010bb7fb 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bb801 ff92a0000000             call dword ptr [edx + 0xa0]
010bb807 85c0                     test eax, eax
010bb809 dbe2                     fnclex 
010bb80b 7d18                     jge 0x10bb825
010bb80d 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bb813 68a0000000               push 0xa0
010bb818 68dc324500               push 0x4532dc
010bb81d 52                       push edx
010bb81e 50                       push eax
010bb81f ff15a0104000             call dword ptr [0x4010a0]
010bb825 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bb82b 50                       push eax
010bb82c ff1514124000             call dword ptr [0x401214]
010bb832 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bb838 8d958cfeffff             lea edx, [ebp - 0x174]
010bb83e b9cc791801               mov ecx, 0x11879cc
010bb843 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bb84d ff1518104000             call dword ptr [0x401018]
010bb853 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb859 ff15ec124000             call dword ptr [0x4012ec]
010bb85f 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bb865 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb86b 51                       push ecx
010bb86c 52                       push edx
010bb86d 57                       push edi
010bb86e ff1560104000             call dword ptr [0x401060]
010bb874 a1b4901801               mov eax, dword ptr [0x11890b4]
010bb879 83c40c                   add esp, 0xc
010bb87c 85c0                     test eax, eax
010bb87e 7515                     jne 0x10bb895
010bb880 68b4901801               push 0x11890b4
010bb885 687c044300               push 0x43047c
010bb88a ff1518124000             call dword ptr [0x401218]
010bb890 a1b4901801               mov eax, dword ptr [0x11890b4]
010bb895 8b08                     mov ecx, dword ptr [eax]
010bb897 50                       push eax
010bb898 ff9134030000             call dword ptr [ecx + 0x334]
010bb89e 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb8a4 50                       push eax
010bb8a5 52                       push edx
010bb8a6 ff15e4104000             call dword ptr [0x4010e4]
010bb8ac 8b08                     mov ecx, dword ptr [eax]
010bb8ae 8d951cffffff             lea edx, [ebp - 0xe4]
010bb8b4 52                       push edx
010bb8b5 6a0a                     push 0xa
010bb8b7 50                       push eax
010bb8b8 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bb8be ff5140                   call dword ptr [ecx + 0x40]
010bb8c1 85c0                     test eax, eax
010bb8c3 dbe2                     fnclex 
010bb8c5 7d15                     jge 0x10bb8dc
010bb8c7 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bb8cd 6a40                     push 0x40
010bb8cf 6868214500               push 0x452168
010bb8d4 51                       push ecx
010bb8d5 50                       push eax
010bb8d6 ff15a0104000             call dword ptr [0x4010a0]
010bb8dc 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bb8e2 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb8e8 51                       push ecx
010bb8e9 50                       push eax
010bb8ea 8b10                     mov edx, dword ptr [eax]
010bb8ec 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bb8f2 ff92a0000000             call dword ptr [edx + 0xa0]
010bb8f8 85c0                     test eax, eax
010bb8fa dbe2                     fnclex 
010bb8fc 7d18                     jge 0x10bb916
010bb8fe 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bb904 68a0000000               push 0xa0
010bb909 68dc324500               push 0x4532dc
010bb90e 52                       push edx
010bb90f 50                       push eax
010bb910 ff15a0104000             call dword ptr [0x4010a0]
010bb916 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bb91c 50                       push eax
010bb91d ff1514124000             call dword ptr [0x401214]
010bb923 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bb929 8d958cfeffff             lea edx, [ebp - 0x174]
010bb92f b9f0741801               mov ecx, 0x11874f0
010bb934 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bb93e ff1518104000             call dword ptr [0x401018]
010bb944 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb94a ff15ec124000             call dword ptr [0x4012ec]
010bb950 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bb956 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb95c 51                       push ecx
010bb95d 52                       push edx
010bb95e 57                       push edi
010bb95f ff1560104000             call dword ptr [0x401060]
010bb965 a1b4901801               mov eax, dword ptr [0x11890b4]
010bb96a 83c40c                   add esp, 0xc
010bb96d 85c0                     test eax, eax
010bb96f 7515                     jne 0x10bb986
010bb971 68b4901801               push 0x11890b4
010bb976 687c044300               push 0x43047c
010bb97b ff1518124000             call dword ptr [0x401218]
010bb981 a1b4901801               mov eax, dword ptr [0x11890b4]
010bb986 8b08                     mov ecx, dword ptr [eax]
010bb988 50                       push eax
010bb989 ff9148030000             call dword ptr [ecx + 0x348]
010bb98f 8d9520ffffff             lea edx, [ebp - 0xe0]
010bb995 50                       push eax
010bb996 52                       push edx
010bb997 ff15e4104000             call dword ptr [0x4010e4]
010bb99d 8b08                     mov ecx, dword ptr [eax]
010bb99f 8d951cffffff             lea edx, [ebp - 0xe4]
010bb9a5 52                       push edx
010bb9a6 6a0a                     push 0xa
010bb9a8 50                       push eax
010bb9a9 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bb9af ff5140                   call dword ptr [ecx + 0x40]
010bb9b2 85c0                     test eax, eax
010bb9b4 dbe2                     fnclex 
010bb9b6 7d15                     jge 0x10bb9cd
010bb9b8 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bb9be 6a40                     push 0x40
010bb9c0 6868214500               push 0x452168
010bb9c5 51                       push ecx
010bb9c6 50                       push eax
010bb9c7 ff15a0104000             call dword ptr [0x4010a0]
010bb9cd 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bb9d3 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bb9d9 51                       push ecx
010bb9da 50                       push eax
010bb9db 8b10                     mov edx, dword ptr [eax]
010bb9dd 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bb9e3 ff5250                   call dword ptr [edx + 0x50]
010bb9e6 85c0                     test eax, eax
010bb9e8 dbe2                     fnclex 
010bb9ea 7d15                     jge 0x10bba01
010bb9ec 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bb9f2 6a50                     push 0x50
010bb9f4 68f0074500               push 0x4507f0
010bb9f9 52                       push edx
010bb9fa 50                       push eax
010bb9fb ff15a0104000             call dword ptr [0x4010a0]
010bba01 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bba07 50                       push eax
010bba08 68a0224500               push 0x4522a0
010bba0d ff1544114000             call dword ptr [0x401144]
010bba13 f7d8                     neg eax
010bba15 1bc0                     sbb eax, eax
010bba17 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bba1d 40                       inc eax
010bba1e f7d8                     neg eax
010bba20 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bba26 ff15ec124000             call dword ptr [0x4012ec]
010bba2c 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bba32 8d9520ffffff             lea edx, [ebp - 0xe0]
010bba38 51                       push ecx
010bba39 52                       push edx
010bba3a 57                       push edi
010bba3b ff1560104000             call dword ptr [0x401060]
010bba41 83c40c                   add esp, 0xc
010bba44 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bba4c 7419                     je 0x10bba67
010bba4e 68f0741801               push 0x11874f0
010bba53 68bc791801               push 0x11879bc
010bba58 68cc791801               push 0x11879cc
010bba5d e86e420000               call 0x10bfcd0
010bba62 e9f9010000               jmp 0x10bbc60
010bba67 a1b4901801               mov eax, dword ptr [0x11890b4]
010bba6c 85c0                     test eax, eax
010bba6e 7515                     jne 0x10bba85
010bba70 68b4901801               push 0x11890b4
010bba75 687c044300               push 0x43047c
010bba7a ff1518124000             call dword ptr [0x401218]
010bba80 a1b4901801               mov eax, dword ptr [0x11890b4]
010bba85 8b08                     mov ecx, dword ptr [eax]
010bba87 50                       push eax
010bba88 ff9148030000             call dword ptr [ecx + 0x348]
010bba8e 8d9520ffffff             lea edx, [ebp - 0xe0]
010bba94 50                       push eax
010bba95 52                       push edx
010bba96 ff15e4104000             call dword ptr [0x4010e4]
010bba9c 8b08                     mov ecx, dword ptr [eax]
010bba9e 8d951cffffff             lea edx, [ebp - 0xe4]
010bbaa4 52                       push edx
010bbaa5 6a0a                     push 0xa
010bbaa7 50                       push eax
010bbaa8 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bbaae ff5140                   call dword ptr [ecx + 0x40]
010bbab1 85c0                     test eax, eax
010bbab3 dbe2                     fnclex 
010bbab5 7d15                     jge 0x10bbacc
010bbab7 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bbabd 6a40                     push 0x40
010bbabf 6868214500               push 0x452168
010bbac4 51                       push ecx
010bbac5 50                       push eax
010bbac6 ff15a0104000             call dword ptr [0x4010a0]
010bbacc 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bbad2 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bbad8 51                       push ecx
010bbad9 50                       push eax
010bbada 8b10                     mov edx, dword ptr [eax]
010bbadc 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bbae2 ff5250                   call dword ptr [edx + 0x50]
010bbae5 85c0                     test eax, eax
010bbae7 dbe2                     fnclex 
010bbae9 7d15                     jge 0x10bbb00
010bbaeb 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bbaf1 6a50                     push 0x50
010bbaf3 68f0074500               push 0x4507f0
010bbaf8 52                       push edx
010bbaf9 50                       push eax
010bbafa ff15a0104000             call dword ptr [0x4010a0]
010bbb00 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bbb06 50                       push eax
010bbb07 68ec864500               push 0x4586ec
010bbb0c ff1544114000             call dword ptr [0x401144]
010bbb12 f7d8                     neg eax
010bbb14 1bc0                     sbb eax, eax
010bbb16 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bbb1c 40                       inc eax
010bbb1d f7d8                     neg eax
010bbb1f 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bbb25 ff15ec124000             call dword ptr [0x4012ec]
010bbb2b 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bbb31 8d9520ffffff             lea edx, [ebp - 0xe0]
010bbb37 51                       push ecx
010bbb38 52                       push edx
010bbb39 57                       push edi
010bbb3a ff1560104000             call dword ptr [0x401060]
010bbb40 83c40c                   add esp, 0xc
010bbb43 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bbb4b 7419                     je 0x10bbb66
010bbb4d 68f0741801               push 0x11874f0
010bbb52 68bc791801               push 0x11879bc
010bbb57 68cc791801               push 0x11879cc
010bbb5c e8ef490000               call 0x10c0550
010bbb61 e9fa000000               jmp 0x10bbc60
010bbb66 a1b4901801               mov eax, dword ptr [0x11890b4]
010bbb6b 85c0                     test eax, eax
010bbb6d 7515                     jne 0x10bbb84
010bbb6f 68b4901801               push 0x11890b4
010bbb74 687c044300               push 0x43047c
010bbb79 ff1518124000             call dword ptr [0x401218]
010bbb7f a1b4901801               mov eax, dword ptr [0x11890b4]
010bbb84 8b08                     mov ecx, dword ptr [eax]
010bbb86 50                       push eax
010bbb87 ff9148030000             call dword ptr [ecx + 0x348]
010bbb8d 8d9520ffffff             lea edx, [ebp - 0xe0]
010bbb93 50                       push eax
010bbb94 52                       push edx
010bbb95 ff15e4104000             call dword ptr [0x4010e4]
010bbb9b 8b08                     mov ecx, dword ptr [eax]
010bbb9d 8d951cffffff             lea edx, [ebp - 0xe4]
010bbba3 52                       push edx
010bbba4 6a0a                     push 0xa
010bbba6 50                       push eax
010bbba7 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bbbad ff5140                   call dword ptr [ecx + 0x40]
010bbbb0 85c0                     test eax, eax
010bbbb2 dbe2                     fnclex 
010bbbb4 7d15                     jge 0x10bbbcb
010bbbb6 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bbbbc 6a40                     push 0x40
010bbbbe 6868214500               push 0x452168
010bbbc3 51                       push ecx
010bbbc4 50                       push eax
010bbbc5 ff15a0104000             call dword ptr [0x4010a0]
010bbbcb 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bbbd1 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bbbd7 51                       push ecx
010bbbd8 50                       push eax
010bbbd9 8b10                     mov edx, dword ptr [eax]
010bbbdb 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bbbe1 ff5250                   call dword ptr [edx + 0x50]
010bbbe4 85c0                     test eax, eax
010bbbe6 dbe2                     fnclex 
010bbbe8 7d15                     jge 0x10bbbff
010bbbea 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bbbf0 6a50                     push 0x50
010bbbf2 68f0074500               push 0x4507f0
010bbbf7 52                       push edx
010bbbf8 50                       push eax
010bbbf9 ff15a0104000             call dword ptr [0x4010a0]
010bbbff 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bbc05 50                       push eax
010bbc06 6888854500               push 0x458588
010bbc0b ff1544114000             call dword ptr [0x401144]
010bbc11 f7d8                     neg eax
010bbc13 1bc0                     sbb eax, eax
010bbc15 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bbc1b 40                       inc eax
010bbc1c f7d8                     neg eax
010bbc1e 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bbc24 ff15ec124000             call dword ptr [0x4012ec]
010bbc2a 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bbc30 8d9520ffffff             lea edx, [ebp - 0xe0]
010bbc36 51                       push ecx
010bbc37 52                       push edx
010bbc38 57                       push edi
010bbc39 ff1560104000             call dword ptr [0x401060]
010bbc3f 83c40c                   add esp, 0xc
010bbc42 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bbc4a 7414                     je 0x10bbc60
010bbc4c 68f0741801               push 0x11874f0
010bbc51 68bc791801               push 0x11879bc
010bbc56 68cc791801               push 0x11879cc
010bbc5b e880990300               call 0x10f55e0
010bbc60 a1b4901801               mov eax, dword ptr [0x11890b4]
010bbc65 85c0                     test eax, eax
010bbc67 7515                     jne 0x10bbc7e
010bbc69 68b4901801               push 0x11890b4
010bbc6e 687c044300               push 0x43047c
010bbc73 ff1518124000             call dword ptr [0x401218]
010bbc79 a1b4901801               mov eax, dword ptr [0x11890b4]
010bbc7e 8b08                     mov ecx, dword ptr [eax]
010bbc80 50                       push eax
010bbc81 ff9134030000             call dword ptr [ecx + 0x334]
010bbc87 8d9520ffffff             lea edx, [ebp - 0xe0]
010bbc8d 50                       push eax
010bbc8e 52                       push edx
010bbc8f ff15e4104000             call dword ptr [0x4010e4]
010bbc95 8b08                     mov ecx, dword ptr [eax]
010bbc97 8d951cffffff             lea edx, [ebp - 0xe4]
010bbc9d 52                       push edx
010bbc9e 6a0c                     push 0xc
010bbca0 50                       push eax
010bbca1 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bbca7 ff5140                   call dword ptr [ecx + 0x40]
010bbcaa 85c0                     test eax, eax
010bbcac dbe2                     fnclex 
010bbcae 7d15                     jge 0x10bbcc5
010bbcb0 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bbcb6 6a40                     push 0x40
010bbcb8 6868214500               push 0x452168
010bbcbd 51                       push ecx
010bbcbe 50                       push eax
010bbcbf ff15a0104000             call dword ptr [0x4010a0]
010bbcc5 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bbccb 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bbcd1 51                       push ecx
010bbcd2 50                       push eax
010bbcd3 8b10                     mov edx, dword ptr [eax]
010bbcd5 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bbcdb ff92a0000000             call dword ptr [edx + 0xa0]
010bbce1 85c0                     test eax, eax
010bbce3 dbe2                     fnclex 
010bbce5 7d18                     jge 0x10bbcff
010bbce7 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bbced 68a0000000               push 0xa0
010bbcf2 68dc324500               push 0x4532dc
010bbcf7 52                       push edx
010bbcf8 50                       push eax
010bbcf9 ff15a0104000             call dword ptr [0x4010a0]
010bbcff 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bbd05 50                       push eax
010bbd06 ff1514124000             call dword ptr [0x401214]
010bbd0c dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bbd12 8d958cfeffff             lea edx, [ebp - 0x174]
010bbd18 b9bc791801               mov ecx, 0x11879bc
010bbd1d c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bbd27 ff1518104000             call dword ptr [0x401018]
010bbd2d 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bbd33 ff15ec124000             call dword ptr [0x4012ec]
010bbd39 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bbd3f 8d9520ffffff             lea edx, [ebp - 0xe0]
010bbd45 51                       push ecx
010bbd46 52                       push edx
010bbd47 57                       push edi
010bbd48 ff1560104000             call dword ptr [0x401060]
010bbd4e a1b4901801               mov eax, dword ptr [0x11890b4]
010bbd53 83c40c                   add esp, 0xc
010bbd56 85c0                     test eax, eax
010bbd58 7515                     jne 0x10bbd6f
010bbd5a 68b4901801               push 0x11890b4
010bbd5f 687c044300               push 0x43047c
010bbd64 ff1518124000             call dword ptr [0x401218]
010bbd6a a1b4901801               mov eax, dword ptr [0x11890b4]
010bbd6f 8b08                     mov ecx, dword ptr [eax]
010bbd71 50                       push eax
010bbd72 ff9134030000             call dword ptr [ecx + 0x334]
010bbd78 8d9520ffffff             lea edx, [ebp - 0xe0]
010bbd7e 50                       push eax
010bbd7f 52                       push edx
010bbd80 ff15e4104000             call dword ptr [0x4010e4]
010bbd86 8b08                     mov ecx, dword ptr [eax]
010bbd88 8d951cffffff             lea edx, [ebp - 0xe4]
010bbd8e 52                       push edx
010bbd8f 6a0d                     push 0xd
010bbd91 50                       push eax
010bbd92 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bbd98 ff5140                   call dword ptr [ecx + 0x40]
010bbd9b 85c0                     test eax, eax
010bbd9d dbe2                     fnclex 
010bbd9f 7d15                     jge 0x10bbdb6
010bbda1 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bbda7 6a40                     push 0x40
010bbda9 6868214500               push 0x452168
010bbdae 51                       push ecx
010bbdaf 50                       push eax
010bbdb0 ff15a0104000             call dword ptr [0x4010a0]
010bbdb6 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bbdbc 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bbdc2 51                       push ecx
010bbdc3 50                       push eax
010bbdc4 8b10                     mov edx, dword ptr [eax]
010bbdc6 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bbdcc ff92a0000000             call dword ptr [edx + 0xa0]
010bbdd2 85c0                     test eax, eax
010bbdd4 dbe2                     fnclex 
010bbdd6 7d18                     jge 0x10bbdf0
010bbdd8 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bbdde 68a0000000               push 0xa0
010bbde3 68dc324500               push 0x4532dc
010bbde8 52                       push edx
010bbde9 50                       push eax
010bbdea ff15a0104000             call dword ptr [0x4010a0]
010bbdf0 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bbdf6 50                       push eax
010bbdf7 ff1514124000             call dword ptr [0x401214]
010bbdfd dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bbe03 8d958cfeffff             lea edx, [ebp - 0x174]
010bbe09 b9cc791801               mov ecx, 0x11879cc
010bbe0e c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bbe18 ff1518104000             call dword ptr [0x401018]
010bbe1e 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bbe24 ff15ec124000             call dword ptr [0x4012ec]
010bbe2a 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bbe30 8d9520ffffff             lea edx, [ebp - 0xe0]
010bbe36 51                       push ecx
010bbe37 52                       push edx
010bbe38 57                       push edi
010bbe39 ff1560104000             call dword ptr [0x401060]
010bbe3f a1b4901801               mov eax, dword ptr [0x11890b4]
010bbe44 83c40c                   add esp, 0xc
010bbe47 85c0                     test eax, eax
010bbe49 7515                     jne 0x10bbe60
010bbe4b 68b4901801               push 0x11890b4
010bbe50 687c044300               push 0x43047c
010bbe55 ff1518124000             call dword ptr [0x401218]
010bbe5b a1b4901801               mov eax, dword ptr [0x11890b4]
010bbe60 8b08                     mov ecx, dword ptr [eax]
010bbe62 50                       push eax
010bbe63 ff9134030000             call dword ptr [ecx + 0x334]
010bbe69 8d9520ffffff             lea edx, [ebp - 0xe0]
010bbe6f 50                       push eax
010bbe70 52                       push edx
010bbe71 ff15e4104000             call dword ptr [0x4010e4]
010bbe77 8b08                     mov ecx, dword ptr [eax]
010bbe79 8d951cffffff             lea edx, [ebp - 0xe4]
010bbe7f 52                       push edx
010bbe80 6a0e                     push 0xe
010bbe82 50                       push eax
010bbe83 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bbe89 ff5140                   call dword ptr [ecx + 0x40]
010bbe8c 85c0                     test eax, eax
010bbe8e dbe2                     fnclex 
010bbe90 7d15                     jge 0x10bbea7
010bbe92 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bbe98 6a40                     push 0x40
010bbe9a 6868214500               push 0x452168
010bbe9f 51                       push ecx
010bbea0 50                       push eax
010bbea1 ff15a0104000             call dword ptr [0x4010a0]
010bbea7 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bbead 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bbeb3 51                       push ecx
010bbeb4 50                       push eax
010bbeb5 8b10                     mov edx, dword ptr [eax]
010bbeb7 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bbebd ff92a0000000             call dword ptr [edx + 0xa0]
010bbec3 85c0                     test eax, eax
010bbec5 dbe2                     fnclex 
010bbec7 7d18                     jge 0x10bbee1
010bbec9 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bbecf 68a0000000               push 0xa0
010bbed4 68dc324500               push 0x4532dc
010bbed9 52                       push edx
010bbeda 50                       push eax
010bbedb ff15a0104000             call dword ptr [0x4010a0]
010bbee1 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bbee7 50                       push eax
010bbee8 ff1514124000             call dword ptr [0x401214]
010bbeee dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bbef4 8d958cfeffff             lea edx, [ebp - 0x174]
010bbefa b9f0741801               mov ecx, 0x11874f0
010bbeff c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bbf09 ff1518104000             call dword ptr [0x401018]
010bbf0f 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bbf15 ff15ec124000             call dword ptr [0x4012ec]
010bbf1b 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bbf21 8d9520ffffff             lea edx, [ebp - 0xe0]
010bbf27 51                       push ecx
010bbf28 52                       push edx
010bbf29 57                       push edi
010bbf2a ff1560104000             call dword ptr [0x401060]
010bbf30 a1b4901801               mov eax, dword ptr [0x11890b4]
010bbf35 83c40c                   add esp, 0xc
010bbf38 85c0                     test eax, eax
010bbf3a 7515                     jne 0x10bbf51
010bbf3c 68b4901801               push 0x11890b4
010bbf41 687c044300               push 0x43047c
010bbf46 ff1518124000             call dword ptr [0x401218]
010bbf4c a1b4901801               mov eax, dword ptr [0x11890b4]
010bbf51 8b08                     mov ecx, dword ptr [eax]
010bbf53 50                       push eax
010bbf54 ff9148030000             call dword ptr [ecx + 0x348]
010bbf5a 8d9520ffffff             lea edx, [ebp - 0xe0]
010bbf60 50                       push eax
010bbf61 52                       push edx
010bbf62 ff15e4104000             call dword ptr [0x4010e4]
010bbf68 8b08                     mov ecx, dword ptr [eax]
010bbf6a 8d951cffffff             lea edx, [ebp - 0xe4]
010bbf70 52                       push edx
010bbf71 6a0e                     push 0xe
010bbf73 50                       push eax
010bbf74 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bbf7a ff5140                   call dword ptr [ecx + 0x40]
010bbf7d 85c0                     test eax, eax
010bbf7f dbe2                     fnclex 
010bbf81 7d15                     jge 0x10bbf98
010bbf83 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bbf89 6a40                     push 0x40
010bbf8b 6868214500               push 0x452168
010bbf90 51                       push ecx
010bbf91 50                       push eax
010bbf92 ff15a0104000             call dword ptr [0x4010a0]
010bbf98 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bbf9e 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bbfa4 51                       push ecx
010bbfa5 50                       push eax
010bbfa6 8b10                     mov edx, dword ptr [eax]
010bbfa8 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bbfae ff5250                   call dword ptr [edx + 0x50]
010bbfb1 85c0                     test eax, eax
010bbfb3 dbe2                     fnclex 
010bbfb5 7d15                     jge 0x10bbfcc
010bbfb7 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bbfbd 6a50                     push 0x50
010bbfbf 68f0074500               push 0x4507f0
010bbfc4 52                       push edx
010bbfc5 50                       push eax
010bbfc6 ff15a0104000             call dword ptr [0x4010a0]
010bbfcc 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bbfd2 50                       push eax
010bbfd3 68a0224500               push 0x4522a0
010bbfd8 ff1544114000             call dword ptr [0x401144]
010bbfde f7d8                     neg eax
010bbfe0 1bc0                     sbb eax, eax
010bbfe2 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bbfe8 40                       inc eax
010bbfe9 f7d8                     neg eax
010bbfeb 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bbff1 ff15ec124000             call dword ptr [0x4012ec]
010bbff7 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bbffd 8d9520ffffff             lea edx, [ebp - 0xe0]
010bc003 51                       push ecx
010bc004 52                       push edx
010bc005 57                       push edi
010bc006 ff1560104000             call dword ptr [0x401060]
010bc00c 83c40c                   add esp, 0xc
010bc00f 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bc017 7419                     je 0x10bc032
010bc019 68f0741801               push 0x11874f0
010bc01e 68bc791801               push 0x11879bc
010bc023 68cc791801               push 0x11879cc
010bc028 e8a33c0000               call 0x10bfcd0
010bc02d e9f9010000               jmp 0x10bc22b
010bc032 a1b4901801               mov eax, dword ptr [0x11890b4]
010bc037 85c0                     test eax, eax
010bc039 7515                     jne 0x10bc050
010bc03b 68b4901801               push 0x11890b4
010bc040 687c044300               push 0x43047c
010bc045 ff1518124000             call dword ptr [0x401218]
010bc04b a1b4901801               mov eax, dword ptr [0x11890b4]
010bc050 8b08                     mov ecx, dword ptr [eax]
010bc052 50                       push eax
010bc053 ff9148030000             call dword ptr [ecx + 0x348]
010bc059 8d9520ffffff             lea edx, [ebp - 0xe0]
010bc05f 50                       push eax
010bc060 52                       push edx
010bc061 ff15e4104000             call dword ptr [0x4010e4]
010bc067 8b08                     mov ecx, dword ptr [eax]
010bc069 8d951cffffff             lea edx, [ebp - 0xe4]
010bc06f 52                       push edx
010bc070 6a0e                     push 0xe
010bc072 50                       push eax
010bc073 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bc079 ff5140                   call dword ptr [ecx + 0x40]
010bc07c 85c0                     test eax, eax
010bc07e dbe2                     fnclex 
010bc080 7d15                     jge 0x10bc097
010bc082 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bc088 6a40                     push 0x40
010bc08a 6868214500               push 0x452168
010bc08f 51                       push ecx
010bc090 50                       push eax
010bc091 ff15a0104000             call dword ptr [0x4010a0]
010bc097 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bc09d 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bc0a3 51                       push ecx
010bc0a4 50                       push eax
010bc0a5 8b10                     mov edx, dword ptr [eax]
010bc0a7 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bc0ad ff5250                   call dword ptr [edx + 0x50]
010bc0b0 85c0                     test eax, eax
010bc0b2 dbe2                     fnclex 
010bc0b4 7d15                     jge 0x10bc0cb
010bc0b6 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bc0bc 6a50                     push 0x50
010bc0be 68f0074500               push 0x4507f0
010bc0c3 52                       push edx
010bc0c4 50                       push eax
010bc0c5 ff15a0104000             call dword ptr [0x4010a0]
010bc0cb 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bc0d1 50                       push eax
010bc0d2 68ec864500               push 0x4586ec
010bc0d7 ff1544114000             call dword ptr [0x401144]
010bc0dd f7d8                     neg eax
010bc0df 1bc0                     sbb eax, eax
010bc0e1 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bc0e7 40                       inc eax
010bc0e8 f7d8                     neg eax
010bc0ea 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bc0f0 ff15ec124000             call dword ptr [0x4012ec]
010bc0f6 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bc0fc 8d9520ffffff             lea edx, [ebp - 0xe0]
010bc102 51                       push ecx
010bc103 52                       push edx
010bc104 57                       push edi
010bc105 ff1560104000             call dword ptr [0x401060]
010bc10b 83c40c                   add esp, 0xc
010bc10e 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bc116 7419                     je 0x10bc131
010bc118 68f0741801               push 0x11874f0
010bc11d 68bc791801               push 0x11879bc
010bc122 68cc791801               push 0x11879cc
010bc127 e824440000               call 0x10c0550
010bc12c e9fa000000               jmp 0x10bc22b
010bc131 a1b4901801               mov eax, dword ptr [0x11890b4]
010bc136 85c0                     test eax, eax
010bc138 7515                     jne 0x10bc14f
010bc13a 68b4901801               push 0x11890b4
010bc13f 687c044300               push 0x43047c
010bc144 ff1518124000             call dword ptr [0x401218]
010bc14a a1b4901801               mov eax, dword ptr [0x11890b4]
010bc14f 8b08                     mov ecx, dword ptr [eax]
010bc151 50                       push eax
010bc152 ff9148030000             call dword ptr [ecx + 0x348]
010bc158 8d9520ffffff             lea edx, [ebp - 0xe0]
010bc15e 50                       push eax
010bc15f 52                       push edx
010bc160 ff15e4104000             call dword ptr [0x4010e4]
010bc166 8b08                     mov ecx, dword ptr [eax]
010bc168 8d951cffffff             lea edx, [ebp - 0xe4]
010bc16e 52                       push edx
010bc16f 6a0e                     push 0xe
010bc171 50                       push eax
010bc172 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bc178 ff5140                   call dword ptr [ecx + 0x40]
010bc17b 85c0                     test eax, eax
010bc17d dbe2                     fnclex 
010bc17f 7d15                     jge 0x10bc196
010bc181 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bc187 6a40                     push 0x40
010bc189 6868214500               push 0x452168
010bc18e 51                       push ecx
010bc18f 50                       push eax
010bc190 ff15a0104000             call dword ptr [0x4010a0]
010bc196 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bc19c 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bc1a2 51                       push ecx
010bc1a3 50                       push eax
010bc1a4 8b10                     mov edx, dword ptr [eax]
010bc1a6 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bc1ac ff5250                   call dword ptr [edx + 0x50]
010bc1af 85c0                     test eax, eax
010bc1b1 dbe2                     fnclex 
010bc1b3 7d15                     jge 0x10bc1ca
010bc1b5 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bc1bb 6a50                     push 0x50
010bc1bd 68f0074500               push 0x4507f0
010bc1c2 52                       push edx
010bc1c3 50                       push eax
010bc1c4 ff15a0104000             call dword ptr [0x4010a0]
010bc1ca 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bc1d0 50                       push eax
010bc1d1 6888854500               push 0x458588
010bc1d6 ff1544114000             call dword ptr [0x401144]
010bc1dc f7d8                     neg eax
010bc1de 1bc0                     sbb eax, eax
010bc1e0 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bc1e6 40                       inc eax
010bc1e7 f7d8                     neg eax
010bc1e9 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bc1ef ff15ec124000             call dword ptr [0x4012ec]
010bc1f5 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bc1fb 8d9520ffffff             lea edx, [ebp - 0xe0]
010bc201 51                       push ecx
010bc202 52                       push edx
010bc203 57                       push edi
010bc204 ff1560104000             call dword ptr [0x401060]
010bc20a 83c40c                   add esp, 0xc
010bc20d 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bc215 7414                     je 0x10bc22b
010bc217 68f0741801               push 0x11874f0
010bc21c 68bc791801               push 0x11879bc
010bc221 68cc791801               push 0x11879cc
010bc226 e8b5930300               call 0x10f55e0
010bc22b 8b5520                   mov edx, dword ptr [ebp + 0x20]
010bc22e 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010bc234 ffd6                     call esi
010bc236 8b5528                   mov edx, dword ptr [ebp + 0x28]
010bc239 50                       push eax
010bc23a 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010bc240 ffd6                     call esi
010bc242 50                       push eax
010bc243 8d850cffffff             lea eax, [ebp - 0xf4]
010bc249 683c781801               push 0x118783c
010bc24e 50                       push eax
010bc24f ff15a0114000             call dword ptr [0x4011a0]
010bc255 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010bc258 50                       push eax
010bc259 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bc25f ffd6                     call esi
010bc261 50                       push eax
010bc262 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010bc268 68c07b1801               push 0x1187bc0
010bc26d 51                       push ecx
010bc26e ff15a0114000             call dword ptr [0x4011a0]
010bc274 8d95ecfeffff             lea edx, [ebp - 0x114]
010bc27a 50                       push eax
010bc27b 52                       push edx
010bc27c ff1570124000             call dword ptr [0x401270]
010bc282 50                       push eax
010bc283 683c781801               push 0x118783c
010bc288 8d85dcfeffff             lea eax, [ebp - 0x124]
010bc28e 683c781801               push 0x118783c
010bc293 50                       push eax
010bc294 ff15a0114000             call dword ptr [0x4011a0]
010bc29a 50                       push eax
010bc29b 68c07b1801               push 0x1187bc0
010bc2a0 8d8dccfeffff             lea ecx, [ebp - 0x134]
010bc2a6 68c07b1801               push 0x1187bc0
010bc2ab 51                       push ecx
010bc2ac ff15a0114000             call dword ptr [0x4011a0]
010bc2b2 8d95bcfeffff             lea edx, [ebp - 0x144]
010bc2b8 50                       push eax
010bc2b9 52                       push edx
010bc2ba ff1570124000             call dword ptr [0x401270]
010bc2c0 50                       push eax
010bc2c1 8d85acfeffff             lea eax, [ebp - 0x154]
010bc2c7 50                       push eax
010bc2c8 ff15c0114000             call dword ptr [0x4011c0]
010bc2ce 8d8d9cfeffff             lea ecx, [ebp - 0x164]
010bc2d4 50                       push eax
010bc2d5 51                       push ecx
010bc2d6 ff1504104000             call dword ptr [0x401004]
010bc2dc 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010bc2df 8bd0                     mov edx, eax
010bc2e1 ff1520114000             call dword ptr [0x401120]
010bc2e7 8d95bcfeffff             lea edx, [ebp - 0x144]
010bc2ed 8d85ecfeffff             lea eax, [ebp - 0x114]
010bc2f3 52                       push edx
010bc2f4 50                       push eax
010bc2f5 57                       push edi
010bc2f6 ff1548104000             call dword ptr [0x401048]
010bc2fc 8b5524                   mov edx, dword ptr [ebp + 0x24]
010bc2ff 83c40c                   add esp, 0xc
010bc302 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010bc308 ffd6                     call esi
010bc30a 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010bc30d 50                       push eax
010bc30e 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010bc314 ffd6                     call esi
010bc316 50                       push eax
010bc317 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010bc31d 683c781801               push 0x118783c
010bc322 51                       push ecx
010bc323 ff15a0114000             call dword ptr [0x4011a0]
010bc329 8b5528                   mov edx, dword ptr [ebp + 0x28]
010bc32c 50                       push eax
010bc32d 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bc333 ffd6                     call esi
010bc335 50                       push eax
010bc336 8d95fcfeffff             lea edx, [ebp - 0x104]
010bc33c 68c07b1801               push 0x1187bc0
010bc341 52                       push edx
010bc342 ff15a0114000             call dword ptr [0x4011a0]
010bc348 50                       push eax
010bc349 8d85ecfeffff             lea eax, [ebp - 0x114]
010bc34f 50                       push eax
010bc350 ff1504104000             call dword ptr [0x401004]
010bc356 50                       push eax
010bc357 683c781801               push 0x118783c
010bc35c 8d8ddcfeffff             lea ecx, [ebp - 0x124]
010bc362 683c781801               push 0x118783c
010bc367 51                       push ecx
010bc368 ff15a0114000             call dword ptr [0x4011a0]
010bc36e 50                       push eax
010bc36f 68c07b1801               push 0x1187bc0
010bc374 8d95ccfeffff             lea edx, [ebp - 0x134]
010bc37a 68c07b1801               push 0x1187bc0
010bc37f 52                       push edx
010bc380 ff15a0114000             call dword ptr [0x4011a0]
010bc386 50                       push eax
010bc387 8d85bcfeffff             lea eax, [ebp - 0x144]
010bc38d 50                       push eax
010bc38e ff1570124000             call dword ptr [0x401270]
010bc394 8d8dacfeffff             lea ecx, [ebp - 0x154]
010bc39a 50                       push eax
010bc39b 51                       push ecx
010bc39c ff15c0114000             call dword ptr [0x4011c0]
010bc3a2 8d959cfeffff             lea edx, [ebp - 0x164]
010bc3a8 50                       push eax
010bc3a9 52                       push edx
010bc3aa ff1504104000             call dword ptr [0x401004]
010bc3b0 8b4d24                   mov ecx, dword ptr [ebp + 0x24]
010bc3b3 8bd0                     mov edx, eax
010bc3b5 ff1520114000             call dword ptr [0x401120]
010bc3bb 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010bc3c1 ff1524104000             call dword ptr [0x401024]
010bc3c7 68cc7a1801               push 0x1187acc
010bc3cc 8d850cffffff             lea eax, [ebp - 0xf4]
010bc3d2 6818711801               push 0x1187118
010bc3d7 50                       push eax
010bc3d8 c78594feffff00000000     mov dword ptr [ebp - 0x16c], 0
010bc3e2 c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010bc3ec ff15a0114000             call dword ptr [0x4011a0]
010bc3f2 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010bc3f8 50                       push eax
010bc3f9 51                       push ecx
010bc3fa ff1550114000             call dword ptr [0x401150]
010bc400 6685c0                   test ax, ax
010bc403 0f84ae1d0000             je 0x10be1b7
010bc409 a1b4901801               mov eax, dword ptr [0x11890b4]
010bc40e 85c0                     test eax, eax
010bc410 7515                     jne 0x10bc427
010bc412 68b4901801               push 0x11890b4
010bc417 687c044300               push 0x43047c
010bc41c ff1518124000             call dword ptr [0x401218]
010bc422 a1b4901801               mov eax, dword ptr [0x11890b4]
010bc427 8b10                     mov edx, dword ptr [eax]
010bc429 50                       push eax
010bc42a ff9234030000             call dword ptr [edx + 0x334]
010bc430 50                       push eax
010bc431 8d8520ffffff             lea eax, [ebp - 0xe0]
010bc437 50                       push eax
010bc438 ff15e4104000             call dword ptr [0x4010e4]
010bc43e 8b08                     mov ecx, dword ptr [eax]
010bc440 8d951cffffff             lea edx, [ebp - 0xe4]
010bc446 52                       push edx
010bc447 6a0d                     push 0xd
010bc449 50                       push eax
010bc44a 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bc450 ff5140                   call dword ptr [ecx + 0x40]
010bc453 85c0                     test eax, eax
010bc455 dbe2                     fnclex 
010bc457 0f8dd90c0000             jge 0x10bd136
010bc45d e9bf0c0000               jmp 0x10bd121
010bc462 ff15a0114000             call dword ptr [0x4011a0]
010bc468 50                       push eax
010bc469 8d858cfeffff             lea eax, [ebp - 0x174]
010bc46f 50                       push eax
010bc470 ff155c124000             call dword ptr [0x40125c]
010bc476 6685c0                   test ax, ax
010bc479 0f84b5020000             je 0x10bc734
010bc47f a1b4901801               mov eax, dword ptr [0x11890b4]
010bc484 85c0                     test eax, eax
010bc486 7515                     jne 0x10bc49d
010bc488 68b4901801               push 0x11890b4
010bc48d 687c044300               push 0x43047c
010bc492 ff1518124000             call dword ptr [0x401218]
010bc498 a1b4901801               mov eax, dword ptr [0x11890b4]
010bc49d 8b08                     mov ecx, dword ptr [eax]
010bc49f 50                       push eax
010bc4a0 ff9134030000             call dword ptr [ecx + 0x334]
010bc4a6 8d9520ffffff             lea edx, [ebp - 0xe0]
010bc4ac 50                       push eax
010bc4ad 52                       push edx
010bc4ae ff15e4104000             call dword ptr [0x4010e4]
010bc4b4 8b08                     mov ecx, dword ptr [eax]
010bc4b6 8d951cffffff             lea edx, [ebp - 0xe4]
010bc4bc 52                       push edx
010bc4bd 6a04                     push 4
010bc4bf 50                       push eax
010bc4c0 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bc4c6 ff5140                   call dword ptr [ecx + 0x40]
010bc4c9 85c0                     test eax, eax
010bc4cb dbe2                     fnclex 
010bc4cd 7d15                     jge 0x10bc4e4
010bc4cf 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bc4d5 6a40                     push 0x40
010bc4d7 6868214500               push 0x452168
010bc4dc 51                       push ecx
010bc4dd 50                       push eax
010bc4de ff15a0104000             call dword ptr [0x4010a0]
010bc4e4 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bc4ea 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bc4f0 51                       push ecx
010bc4f1 50                       push eax
010bc4f2 8b10                     mov edx, dword ptr [eax]
010bc4f4 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bc4fa ff92a0000000             call dword ptr [edx + 0xa0]
010bc500 85c0                     test eax, eax
010bc502 dbe2                     fnclex 
010bc504 7d18                     jge 0x10bc51e
010bc506 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bc50c 68a0000000               push 0xa0
010bc511 68dc324500               push 0x4532dc
010bc516 52                       push edx
010bc517 50                       push eax
010bc518 ff15a0104000             call dword ptr [0x4010a0]
010bc51e 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bc524 50                       push eax
010bc525 ff1514124000             call dword ptr [0x401214]
010bc52b dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bc531 8d958cfeffff             lea edx, [ebp - 0x174]
010bc537 8d8d38ffffff             lea ecx, [ebp - 0xc8]
010bc53d c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bc547 ff1518104000             call dword ptr [0x401018]
010bc54d 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bc553 ff15ec124000             call dword ptr [0x4012ec]
010bc559 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bc55f 8d9520ffffff             lea edx, [ebp - 0xe0]
010bc565 51                       push ecx
010bc566 52                       push edx
010bc567 57                       push edi
010bc568 ff1560104000             call dword ptr [0x401060]
010bc56e dd0550144000             fld qword ptr [0x401450]
010bc574 d9fa                     fsqrt 
010bc576 8b5520                   mov edx, dword ptr [ebp + 0x20]
010bc579 83c40c                   add esp, 0xc
010bc57c 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bc582 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010bc58c 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010bc592 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010bc598 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010bc59e 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010bc5a4 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010bc5aa ffd6                     call esi
010bc5ac 50                       push eax
010bc5ad 8d858cfeffff             lea eax, [ebp - 0x174]
010bc5b3 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010bc5b9 50                       push eax
010bc5ba 51                       push ecx
010bc5bb ffd3                     call ebx
010bc5bd 8b5524                   mov edx, dword ptr [ebp + 0x24]
010bc5c0 50                       push eax
010bc5c1 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010bc5c7 ffd6                     call esi
010bc5c9 50                       push eax
010bc5ca 8d956cfeffff             lea edx, [ebp - 0x194]
010bc5d0 8d85fcfeffff             lea eax, [ebp - 0x104]
010bc5d6 52                       push edx
010bc5d7 50                       push eax
010bc5d8 ffd3                     call ebx
010bc5da 8d8decfeffff             lea ecx, [ebp - 0x114]
010bc5e0 50                       push eax
010bc5e1 51                       push ecx
010bc5e2 ff1570124000             call dword ptr [0x401270]
010bc5e8 50                       push eax
010bc5e9 ff154c124000             call dword ptr [0x40124c]
010bc5ef d9fa                     fsqrt 
010bc5f1 8d953cfeffff             lea edx, [ebp - 0x1c4]
010bc5f7 8d854cfeffff             lea eax, [ebp - 0x1b4]
010bc5fd 52                       push edx
010bc5fe 8d8d38ffffff             lea ecx, [ebp - 0xc8]
010bc604 50                       push eax
010bc605 8d95dcfeffff             lea edx, [ebp - 0x124]
010bc60b 51                       push ecx
010bc60c 52                       push edx
010bc60d c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010bc617 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010bc621 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010bc627 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010bc62d ff15c0114000             call dword ptr [0x4011c0]
010bc633 50                       push eax
010bc634 8d85ccfeffff             lea eax, [ebp - 0x134]
010bc63a 50                       push eax
010bc63b ff15a0114000             call dword ptr [0x4011a0]
010bc641 8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010bc647 50                       push eax
010bc648 8d95bcfeffff             lea edx, [ebp - 0x144]
010bc64e 51                       push ecx
010bc64f 52                       push edx
010bc650 ff15c0114000             call dword ptr [0x4011c0]
010bc656 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010bc65c 8bd0                     mov edx, eax
010bc65e ff1518104000             call dword ptr [0x401018]
010bc664 8d8decfeffff             lea ecx, [ebp - 0x114]
010bc66a ff1524104000             call dword ptr [0x401024]
010bc670 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010bc676 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010bc67c 8b5528                   mov edx, dword ptr [ebp + 0x28]
010bc67f 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bc685 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010bc68b 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010bc691 ffd6                     call esi
010bc693 50                       push eax
010bc694 8d858cfeffff             lea eax, [ebp - 0x174]
010bc69a 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010bc6a0 50                       push eax
010bc6a1 51                       push ecx
010bc6a2 ffd3                     call ebx
010bc6a4 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010bc6a7 50                       push eax
010bc6a8 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010bc6ae ffd6                     call esi
010bc6b0 50                       push eax
010bc6b1 8d956cfeffff             lea edx, [ebp - 0x194]
010bc6b7 8d85fcfeffff             lea eax, [ebp - 0x104]
010bc6bd 52                       push edx
010bc6be 50                       push eax
010bc6bf ffd3                     call ebx
010bc6c1 8d8decfeffff             lea ecx, [ebp - 0x114]
010bc6c7 50                       push eax
010bc6c8 51                       push ecx
010bc6c9 ff1570124000             call dword ptr [0x401270]
010bc6cf 50                       push eax
010bc6d0 ff154c124000             call dword ptr [0x40124c]
010bc6d6 d9fa                     fsqrt 
010bc6d8 8b0d20871801             mov ecx, dword ptr [0x1188720]
010bc6de 8d954cfeffff             lea edx, [ebp - 0x1b4]
010bc6e4 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010bc6ee dd0550144000             fld qword ptr [0x401450]
010bc6f4 d9fa                     fsqrt 
010bc6f6 d8c9                     fmul st(1)
010bc6f8 833d0070180100           cmp dword ptr [0x1187000], 0
010bc6ff 7508                     jne 0x10bc709
010bc701 dc35b0134000             fdiv qword ptr [0x4013b0]
010bc707 eb11                     jmp 0x10bc71a
010bc709 ff35b4134000             push dword ptr [0x4013b4]
010bc70f ff35b0134000             push dword ptr [0x4013b0]
010bc715 e88aaa35ff               call 0x4171a4
010bc71a dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010bc720 ddd8                     fstp st(0)
010bc722 ff1518104000             call dword ptr [0x401018]
010bc728 8d8decfeffff             lea ecx, [ebp - 0x114]
010bc72e ff1524104000             call dword ptr [0x401024]
010bc734 a1b4901801               mov eax, dword ptr [0x11890b4]
010bc739 85c0                     test eax, eax
010bc73b 7515                     jne 0x10bc752
010bc73d 68b4901801               push 0x11890b4
010bc742 687c044300               push 0x43047c
010bc747 ff1518124000             call dword ptr [0x401218]
010bc74d a1b4901801               mov eax, dword ptr [0x11890b4]
010bc752 8b10                     mov edx, dword ptr [eax]
010bc754 50                       push eax
010bc755 ff9248030000             call dword ptr [edx + 0x348]
010bc75b 50                       push eax
010bc75c 8d8520ffffff             lea eax, [ebp - 0xe0]
010bc762 50                       push eax
010bc763 ff15e4104000             call dword ptr [0x4010e4]
010bc769 8b08                     mov ecx, dword ptr [eax]
010bc76b 8d951cffffff             lea edx, [ebp - 0xe4]
010bc771 52                       push edx
010bc772 6a1d                     push 0x1d
010bc774 50                       push eax
010bc775 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bc77b ff5140                   call dword ptr [ecx + 0x40]
010bc77e 85c0                     test eax, eax
010bc780 dbe2                     fnclex 
010bc782 7d15                     jge 0x10bc799
010bc784 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bc78a 6a40                     push 0x40
010bc78c 6868214500               push 0x452168
010bc791 51                       push ecx
010bc792 50                       push eax
010bc793 ff15a0104000             call dword ptr [0x4010a0]
010bc799 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bc79f 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bc7a5 51                       push ecx
010bc7a6 50                       push eax
010bc7a7 8b10                     mov edx, dword ptr [eax]
010bc7a9 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bc7af ff5250                   call dword ptr [edx + 0x50]
010bc7b2 85c0                     test eax, eax
010bc7b4 dbe2                     fnclex 
010bc7b6 7d15                     jge 0x10bc7cd
010bc7b8 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bc7be 6a50                     push 0x50
010bc7c0 68f0074500               push 0x4507f0
010bc7c5 52                       push edx
010bc7c6 50                       push eax
010bc7c7 ff15a0104000             call dword ptr [0x4010a0]
010bc7cd 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bc7d3 50                       push eax
010bc7d4 68007d4500               push 0x457d00
010bc7d9 ff1544114000             call dword ptr [0x401144]
010bc7df f7d8                     neg eax
010bc7e1 1bc0                     sbb eax, eax
010bc7e3 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bc7e9 40                       inc eax
010bc7ea 51                       push ecx
010bc7eb 68cc7a1801               push 0x1187acc
010bc7f0 8d950cffffff             lea edx, [ebp - 0xf4]
010bc7f6 f7d8                     neg eax
010bc7f8 6818711801               push 0x1187118
010bc7fd 52                       push edx
010bc7fe 66898584feffff           mov word ptr [ebp - 0x17c], ax
010bc805 c7857cfeffff0b000000     mov dword ptr [ebp - 0x184], 0xb
010bc80f c78594feffff00000000     mov dword ptr [ebp - 0x16c], 0
010bc819 c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010bc823 ff15a0114000             call dword ptr [0x4011a0]
010bc829 50                       push eax
010bc82a 8d85fcfeffff             lea eax, [ebp - 0x104]
010bc830 68c0701801               push 0x11870c0
010bc835 50                       push eax
010bc836 ff15a0114000             call dword ptr [0x4011a0]
010bc83c 50                       push eax
010bc83d 8d8decfeffff             lea ecx, [ebp - 0x114]
010bc843 6834751801               push 0x1187534
010bc848 51                       push ecx
010bc849 ff15a0114000             call dword ptr [0x4011a0]
010bc84f 50                       push eax
010bc850 8d958cfeffff             lea edx, [ebp - 0x174]
010bc856 8d85dcfeffff             lea eax, [ebp - 0x124]
010bc85c 52                       push edx
010bc85d 50                       push eax
010bc85e ff1580104000             call dword ptr [0x401080]
010bc864 8d8dccfeffff             lea ecx, [ebp - 0x134]
010bc86a 50                       push eax
010bc86b 51                       push ecx
010bc86c ff1598114000             call dword ptr [0x401198]
010bc872 50                       push eax
010bc873 ff1508114000             call dword ptr [0x401108]
010bc879 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bc87f 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bc885 ff15ec124000             call dword ptr [0x4012ec]
010bc88b 8d951cffffff             lea edx, [ebp - 0xe4]
010bc891 8d8520ffffff             lea eax, [ebp - 0xe0]
010bc897 52                       push edx
010bc898 50                       push eax
010bc899 57                       push edi
010bc89a ff1560104000             call dword ptr [0x401060]
010bc8a0 83c40c                   add esp, 0xc
010bc8a3 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bc8a9 ff1524104000             call dword ptr [0x401024]
010bc8af 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bc8b7 0f84d2070000             je 0x10bd08f
010bc8bd dd0550144000             fld qword ptr [0x401450]
010bc8c3 d9fa                     fsqrt 
010bc8c5 8b5520                   mov edx, dword ptr [ebp + 0x20]
010bc8c8 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bc8ce c745bcffffffff           mov dword ptr [ebp - 0x44], 0xffffffff
010bc8d5 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010bc8df 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010bc8e5 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010bc8eb 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010bc8f1 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010bc8f7 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010bc8fd ffd6                     call esi
010bc8ff 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010bc905 50                       push eax
010bc906 8d950cffffff             lea edx, [ebp - 0xf4]
010bc90c 51                       push ecx
010bc90d 52                       push edx
010bc90e ffd3                     call ebx
010bc910 8b5524                   mov edx, dword ptr [ebp + 0x24]
010bc913 50                       push eax
010bc914 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010bc91a ffd6                     call esi
010bc91c 50                       push eax
010bc91d 8d856cfeffff             lea eax, [ebp - 0x194]
010bc923 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010bc929 50                       push eax
010bc92a 51                       push ecx
010bc92b ffd3                     call ebx
010bc92d 8d95ecfeffff             lea edx, [ebp - 0x114]
010bc933 50                       push eax
010bc934 52                       push edx
010bc935 ff1570124000             call dword ptr [0x401270]
010bc93b 50                       push eax
010bc93c ff154c124000             call dword ptr [0x40124c]
010bc942 d9fa                     fsqrt 
010bc944 8d853cfeffff             lea eax, [ebp - 0x1c4]
010bc94a 8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010bc950 50                       push eax
010bc951 51                       push ecx
010bc952 8d95dcfeffff             lea edx, [ebp - 0x124]
010bc958 68c0701801               push 0x11870c0
010bc95d 52                       push edx
010bc95e c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010bc968 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010bc972 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010bc978 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010bc97e ff15c0114000             call dword ptr [0x4011c0]
010bc984 50                       push eax
010bc985 8d85ccfeffff             lea eax, [ebp - 0x134]
010bc98b 50                       push eax
010bc98c ff15a0114000             call dword ptr [0x4011a0]
010bc992 8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010bc998 50                       push eax
010bc999 8d95bcfeffff             lea edx, [ebp - 0x144]
010bc99f 51                       push ecx
010bc9a0 52                       push edx
010bc9a1 ff15c0114000             call dword ptr [0x4011c0]
010bc9a7 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010bc9ad 8bd0                     mov edx, eax
010bc9af ff1518104000             call dword ptr [0x401018]
010bc9b5 8d8decfeffff             lea ecx, [ebp - 0x114]
010bc9bb ff1524104000             call dword ptr [0x401024]
010bc9c1 8b5528                   mov edx, dword ptr [ebp + 0x28]
010bc9c4 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bc9ca 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010bc9d0 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010bc9d6 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010bc9dc 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010bc9e2 ffd6                     call esi
010bc9e4 50                       push eax
010bc9e5 8d858cfeffff             lea eax, [ebp - 0x174]
010bc9eb 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010bc9f1 50                       push eax
010bc9f2 51                       push ecx
010bc9f3 ffd3                     call ebx
010bc9f5 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010bc9f8 50                       push eax
010bc9f9 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010bc9ff ffd6                     call esi
010bca01 50                       push eax
010bca02 8d956cfeffff             lea edx, [ebp - 0x194]
010bca08 8d85fcfeffff             lea eax, [ebp - 0x104]
010bca0e 52                       push edx
010bca0f 50                       push eax
010bca10 ffd3                     call ebx
010bca12 8d8decfeffff             lea ecx, [ebp - 0x114]
010bca18 50                       push eax
010bca19 51                       push ecx
010bca1a ff1570124000             call dword ptr [0x401270]
010bca20 50                       push eax
010bca21 ff154c124000             call dword ptr [0x40124c]
010bca27 d9fa                     fsqrt 
010bca29 8b0d20871801             mov ecx, dword ptr [0x1188720]
010bca2f 8d954cfeffff             lea edx, [ebp - 0x1b4]
010bca35 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010bca3f dd0550144000             fld qword ptr [0x401450]
010bca45 d9fa                     fsqrt 
010bca47 d8c9                     fmul st(1)
010bca49 833d0070180100           cmp dword ptr [0x1187000], 0
010bca50 7508                     jne 0x10bca5a
010bca52 dc35b0134000             fdiv qword ptr [0x4013b0]
010bca58 eb11                     jmp 0x10bca6b
010bca5a ff35b4134000             push dword ptr [0x4013b4]
010bca60 ff35b0134000             push dword ptr [0x4013b0]
010bca66 e839a735ff               call 0x4171a4
010bca6b dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010bca71 ddd8                     fstp st(0)
010bca73 ff1518104000             call dword ptr [0x401018]
010bca79 8d8decfeffff             lea ecx, [ebp - 0x114]
010bca7f ff1524104000             call dword ptr [0x401024]
010bca85 a1b4901801               mov eax, dword ptr [0x11890b4]
010bca8a 85c0                     test eax, eax
010bca8c 7515                     jne 0x10bcaa3
010bca8e 68b4901801               push 0x11890b4
010bca93 687c044300               push 0x43047c
010bca98 ff1518124000             call dword ptr [0x401218]
010bca9e a1b4901801               mov eax, dword ptr [0x11890b4]
010bcaa3 8b10                     mov edx, dword ptr [eax]
010bcaa5 50                       push eax
010bcaa6 ff9234030000             call dword ptr [edx + 0x334]
010bcaac 50                       push eax
010bcaad 8d8520ffffff             lea eax, [ebp - 0xe0]
010bcab3 50                       push eax
010bcab4 ff15e4104000             call dword ptr [0x4010e4]
010bcaba 8b08                     mov ecx, dword ptr [eax]
010bcabc 8d951cffffff             lea edx, [ebp - 0xe4]
010bcac2 52                       push edx
010bcac3 6a04                     push 4
010bcac5 50                       push eax
010bcac6 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bcacc ff5140                   call dword ptr [ecx + 0x40]
010bcacf 85c0                     test eax, eax
010bcad1 dbe2                     fnclex 
010bcad3 7d15                     jge 0x10bcaea
010bcad5 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bcadb 6a40                     push 0x40
010bcadd 6868214500               push 0x452168
010bcae2 51                       push ecx
010bcae3 50                       push eax
010bcae4 ff15a0104000             call dword ptr [0x4010a0]
010bcaea 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bcaf0 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bcaf6 51                       push ecx
010bcaf7 50                       push eax
010bcaf8 8b10                     mov edx, dword ptr [eax]
010bcafa 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bcb00 ff92a0000000             call dword ptr [edx + 0xa0]
010bcb06 85c0                     test eax, eax
010bcb08 dbe2                     fnclex 
010bcb0a 7d18                     jge 0x10bcb24
010bcb0c 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bcb12 68a0000000               push 0xa0
010bcb17 68dc324500               push 0x4532dc
010bcb1c 52                       push edx
010bcb1d 50                       push eax
010bcb1e ff15a0104000             call dword ptr [0x4010a0]
010bcb24 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bcb2a 50                       push eax
010bcb2b ff1514124000             call dword ptr [0x401214]
010bcb31 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bcb37 8d958cfeffff             lea edx, [ebp - 0x174]
010bcb3d 8d8d38ffffff             lea ecx, [ebp - 0xc8]
010bcb43 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bcb4d ff1518104000             call dword ptr [0x401018]
010bcb53 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bcb59 ff15ec124000             call dword ptr [0x4012ec]
010bcb5f 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bcb65 8d9520ffffff             lea edx, [ebp - 0xe0]
010bcb6b 51                       push ecx
010bcb6c 52                       push edx
010bcb6d 57                       push edi
010bcb6e ff1560104000             call dword ptr [0x401060]
010bcb74 a1b4901801               mov eax, dword ptr [0x11890b4]
010bcb79 83c40c                   add esp, 0xc
010bcb7c 85c0                     test eax, eax
010bcb7e 7515                     jne 0x10bcb95
010bcb80 68b4901801               push 0x11890b4
010bcb85 687c044300               push 0x43047c
010bcb8a ff1518124000             call dword ptr [0x401218]
010bcb90 a1b4901801               mov eax, dword ptr [0x11890b4]
010bcb95 8b08                     mov ecx, dword ptr [eax]
010bcb97 50                       push eax
010bcb98 ff9148030000             call dword ptr [ecx + 0x348]
010bcb9e 8d9520ffffff             lea edx, [ebp - 0xe0]
010bcba4 50                       push eax
010bcba5 52                       push edx
010bcba6 ff15e4104000             call dword ptr [0x4010e4]
010bcbac 8b08                     mov ecx, dword ptr [eax]
010bcbae 8d951cffffff             lea edx, [ebp - 0xe4]
010bcbb4 52                       push edx
010bcbb5 6a20                     push 0x20
010bcbb7 50                       push eax
010bcbb8 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bcbbe ff5140                   call dword ptr [ecx + 0x40]
010bcbc1 85c0                     test eax, eax
010bcbc3 dbe2                     fnclex 
010bcbc5 7d15                     jge 0x10bcbdc
010bcbc7 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bcbcd 6a40                     push 0x40
010bcbcf 6868214500               push 0x452168
010bcbd4 51                       push ecx
010bcbd5 50                       push eax
010bcbd6 ff15a0104000             call dword ptr [0x4010a0]
010bcbdc 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bcbe2 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bcbe8 51                       push ecx
010bcbe9 50                       push eax
010bcbea 8b10                     mov edx, dword ptr [eax]
010bcbec 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bcbf2 ff5250                   call dword ptr [edx + 0x50]
010bcbf5 85c0                     test eax, eax
010bcbf7 dbe2                     fnclex 
010bcbf9 7d15                     jge 0x10bcc10
010bcbfb 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bcc01 6a50                     push 0x50
010bcc03 68f0074500               push 0x4507f0
010bcc08 52                       push edx
010bcc09 50                       push eax
010bcc0a ff15a0104000             call dword ptr [0x4010a0]
010bcc10 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bcc16 50                       push eax
010bcc17 68f0cf4500               push 0x45cff0
010bcc1c ff1544114000             call dword ptr [0x401144]
010bcc22 f7d8                     neg eax
010bcc24 1bc0                     sbb eax, eax
010bcc26 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bcc2c 40                       inc eax
010bcc2d f7d8                     neg eax
010bcc2f 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bcc35 ff15ec124000             call dword ptr [0x4012ec]
010bcc3b 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bcc41 8d9520ffffff             lea edx, [ebp - 0xe0]
010bcc47 51                       push ecx
010bcc48 52                       push edx
010bcc49 57                       push edi
010bcc4a ff1560104000             call dword ptr [0x401060]
010bcc50 83c40c                   add esp, 0xc
010bcc53 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bcc5b 7424                     je 0x10bcc81
010bcc5d 8b452c                   mov eax, dword ptr [ebp + 0x2c]
010bcc60 8b4d28                   mov ecx, dword ptr [ebp + 0x28]
010bcc63 8b5524                   mov edx, dword ptr [ebp + 0x24]
010bcc66 50                       push eax
010bcc67 8b4520                   mov eax, dword ptr [ebp + 0x20]
010bcc6a 51                       push ecx
010bcc6b 52                       push edx
010bcc6c 50                       push eax
010bcc6d 6834751801               push 0x1187534
010bcc72 68c0701801               push 0x11870c0
010bcc77 e894fd0300               call 0x10fca10
010bcc7c e945020000               jmp 0x10bcec6
010bcc81 a1b4901801               mov eax, dword ptr [0x11890b4]
010bcc86 85c0                     test eax, eax
010bcc88 7515                     jne 0x10bcc9f
010bcc8a 68b4901801               push 0x11890b4
010bcc8f 687c044300               push 0x43047c
010bcc94 ff1518124000             call dword ptr [0x401218]
010bcc9a a1b4901801               mov eax, dword ptr [0x11890b4]
010bcc9f 8b08                     mov ecx, dword ptr [eax]
010bcca1 50                       push eax
010bcca2 ff9148030000             call dword ptr [ecx + 0x348]
010bcca8 8d9520ffffff             lea edx, [ebp - 0xe0]
010bccae 50                       push eax
010bccaf 52                       push edx
010bccb0 ff15e4104000             call dword ptr [0x4010e4]
010bccb6 8b08                     mov ecx, dword ptr [eax]
010bccb8 8d951cffffff             lea edx, [ebp - 0xe4]
010bccbe 52                       push edx
010bccbf 6a20                     push 0x20
010bccc1 50                       push eax
010bccc2 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bccc8 ff5140                   call dword ptr [ecx + 0x40]
010bcccb 85c0                     test eax, eax
010bcccd dbe2                     fnclex 
010bcccf 7d15                     jge 0x10bcce6
010bccd1 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bccd7 6a40                     push 0x40
010bccd9 6868214500               push 0x452168
010bccde 51                       push ecx
010bccdf 50                       push eax
010bcce0 ff15a0104000             call dword ptr [0x4010a0]
010bcce6 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bccec 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bccf2 51                       push ecx
010bccf3 50                       push eax
010bccf4 8b10                     mov edx, dword ptr [eax]
010bccf6 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bccfc ff5250                   call dword ptr [edx + 0x50]
010bccff 85c0                     test eax, eax
010bcd01 dbe2                     fnclex 
010bcd03 7d15                     jge 0x10bcd1a
010bcd05 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bcd0b 6a50                     push 0x50
010bcd0d 68f0074500               push 0x4507f0
010bcd12 52                       push edx
010bcd13 50                       push eax
010bcd14 ff15a0104000             call dword ptr [0x4010a0]
010bcd1a 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bcd20 50                       push eax
010bcd21 68ec864500               push 0x4586ec
010bcd26 ff1544114000             call dword ptr [0x401144]
010bcd2c f7d8                     neg eax
010bcd2e 1bc0                     sbb eax, eax
010bcd30 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bcd36 40                       inc eax
010bcd37 f7d8                     neg eax
010bcd39 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bcd3f ff15ec124000             call dword ptr [0x4012ec]
010bcd45 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bcd4b 8d9520ffffff             lea edx, [ebp - 0xe0]
010bcd51 51                       push ecx
010bcd52 52                       push edx
010bcd53 57                       push edi
010bcd54 ff1560104000             call dword ptr [0x401060]
010bcd5a 83c40c                   add esp, 0xc
010bcd5d 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bcd65 742b                     je 0x10bcd92
010bcd67 8b452c                   mov eax, dword ptr [ebp + 0x2c]
010bcd6a 8b4d28                   mov ecx, dword ptr [ebp + 0x28]
010bcd6d 8b5524                   mov edx, dword ptr [ebp + 0x24]
010bcd70 50                       push eax
010bcd71 8b4520                   mov eax, dword ptr [ebp + 0x20]
010bcd74 51                       push ecx
010bcd75 52                       push edx
010bcd76 50                       push eax
010bcd77 8d8d38ffffff             lea ecx, [ebp - 0xc8]
010bcd7d 6834751801               push 0x1187534
010bcd82 51                       push ecx
010bcd83 68c0701801               push 0x11870c0
010bcd88 e833a70100               call 0x10d74c0
010bcd8d e934010000               jmp 0x10bcec6
010bcd92 a1b4901801               mov eax, dword ptr [0x11890b4]
010bcd97 85c0                     test eax, eax
010bcd99 7515                     jne 0x10bcdb0
010bcd9b 68b4901801               push 0x11890b4
010bcda0 687c044300               push 0x43047c
010bcda5 ff1518124000             call dword ptr [0x401218]
010bcdab a1b4901801               mov eax, dword ptr [0x11890b4]
010bcdb0 8b10                     mov edx, dword ptr [eax]
010bcdb2 50                       push eax
010bcdb3 ff9248030000             call dword ptr [edx + 0x348]
010bcdb9 50                       push eax
010bcdba 8d8520ffffff             lea eax, [ebp - 0xe0]
010bcdc0 50                       push eax
010bcdc1 ff15e4104000             call dword ptr [0x4010e4]
010bcdc7 8b08                     mov ecx, dword ptr [eax]
010bcdc9 8d951cffffff             lea edx, [ebp - 0xe4]
010bcdcf 52                       push edx
010bcdd0 6a20                     push 0x20
010bcdd2 50                       push eax
010bcdd3 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bcdd9 ff5140                   call dword ptr [ecx + 0x40]
010bcddc 85c0                     test eax, eax
010bcdde dbe2                     fnclex 
010bcde0 7d15                     jge 0x10bcdf7
010bcde2 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bcde8 6a40                     push 0x40
010bcdea 6868214500               push 0x452168
010bcdef 51                       push ecx
010bcdf0 50                       push eax
010bcdf1 ff15a0104000             call dword ptr [0x4010a0]
010bcdf7 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bcdfd 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bce03 51                       push ecx
010bce04 50                       push eax
010bce05 8b10                     mov edx, dword ptr [eax]
010bce07 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bce0d ff5250                   call dword ptr [edx + 0x50]
010bce10 85c0                     test eax, eax
010bce12 dbe2                     fnclex 
010bce14 7d15                     jge 0x10bce2b
010bce16 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bce1c 6a50                     push 0x50
010bce1e 68f0074500               push 0x4507f0
010bce23 52                       push edx
010bce24 50                       push eax
010bce25 ff15a0104000             call dword ptr [0x4010a0]
010bce2b 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bce31 50                       push eax
010bce32 6888854500               push 0x458588
010bce37 ff1544114000             call dword ptr [0x401144]
010bce3d f7d8                     neg eax
010bce3f 1bc0                     sbb eax, eax
010bce41 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bce47 40                       inc eax
010bce48 f7d8                     neg eax
010bce4a 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bce50 ff15ec124000             call dword ptr [0x4012ec]
010bce56 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bce5c 8d9520ffffff             lea edx, [ebp - 0xe0]
010bce62 51                       push ecx
010bce63 52                       push edx
010bce64 57                       push edi
010bce65 ff1560104000             call dword ptr [0x401060]
010bce6b 83c40c                   add esp, 0xc
010bce6e 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bce76 7428                     je 0x10bcea0
010bce78 8b452c                   mov eax, dword ptr [ebp + 0x2c]
010bce7b 8b4d28                   mov ecx, dword ptr [ebp + 0x28]
010bce7e 8b5524                   mov edx, dword ptr [ebp + 0x24]
010bce81 50                       push eax
010bce82 8b4520                   mov eax, dword ptr [ebp + 0x20]
010bce85 51                       push ecx
010bce86 52                       push edx
010bce87 50                       push eax
010bce88 8d8d38ffffff             lea ecx, [ebp - 0xc8]
010bce8e 6834751801               push 0x1187534
010bce93 51                       push ecx
010bce94 68c0701801               push 0x11870c0
010bce99 e8f2a30300               call 0x10f7290
010bce9e eb26                     jmp 0x10bcec6
010bcea0 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010bcea3 8b4528                   mov eax, dword ptr [ebp + 0x28]
010bcea6 8b4d24                   mov ecx, dword ptr [ebp + 0x24]
010bcea9 52                       push edx
010bceaa 8b5520                   mov edx, dword ptr [ebp + 0x20]
010bcead 50                       push eax
010bceae 51                       push ecx
010bceaf 52                       push edx
010bceb0 8d8538ffffff             lea eax, [ebp - 0xc8]
010bceb6 6834751801               push 0x1187534
010bcebb 50                       push eax
010bcebc 68c0701801               push 0x11870c0
010bcec1 e8faa10100               call 0x10d70c0
010bcec6 dd0550144000             fld qword ptr [0x401450]
010bcecc d9fa                     fsqrt 
010bcece 8b5520                   mov edx, dword ptr [ebp + 0x20]
010bced1 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bced7 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010bcee1 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010bcee7 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010bceed 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010bcef3 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010bcef9 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010bceff ffd6                     call esi
010bcf01 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010bcf07 50                       push eax
010bcf08 8d950cffffff             lea edx, [ebp - 0xf4]
010bcf0e 51                       push ecx
010bcf0f 52                       push edx
010bcf10 ffd3                     call ebx
010bcf12 8b5524                   mov edx, dword ptr [ebp + 0x24]
010bcf15 50                       push eax
010bcf16 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010bcf1c ffd6                     call esi
010bcf1e 50                       push eax
010bcf1f 8d856cfeffff             lea eax, [ebp - 0x194]
010bcf25 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010bcf2b 50                       push eax
010bcf2c 51                       push ecx
010bcf2d ffd3                     call ebx
010bcf2f 8d95ecfeffff             lea edx, [ebp - 0x114]
010bcf35 50                       push eax
010bcf36 52                       push edx
010bcf37 ff1570124000             call dword ptr [0x401270]
010bcf3d 50                       push eax
010bcf3e ff154c124000             call dword ptr [0x40124c]
010bcf44 d9fa                     fsqrt 
010bcf46 8d853cfeffff             lea eax, [ebp - 0x1c4]
010bcf4c 8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010bcf52 50                       push eax
010bcf53 8d9538ffffff             lea edx, [ebp - 0xc8]
010bcf59 51                       push ecx
010bcf5a 8d85dcfeffff             lea eax, [ebp - 0x124]
010bcf60 52                       push edx
010bcf61 50                       push eax
010bcf62 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010bcf6c c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010bcf76 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010bcf7c dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010bcf82 ff15c0114000             call dword ptr [0x4011c0]
010bcf88 8d8dccfeffff             lea ecx, [ebp - 0x134]
010bcf8e 50                       push eax
010bcf8f 51                       push ecx
010bcf90 ff15a0114000             call dword ptr [0x4011a0]
010bcf96 50                       push eax
010bcf97 8d952cfeffff             lea edx, [ebp - 0x1d4]
010bcf9d 8d85bcfeffff             lea eax, [ebp - 0x144]
010bcfa3 52                       push edx
010bcfa4 50                       push eax
010bcfa5 ff15c0114000             call dword ptr [0x4011c0]
010bcfab 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010bcfb1 8bd0                     mov edx, eax
010bcfb3 83c110                   add ecx, 0x10
010bcfb6 ff1518104000             call dword ptr [0x401018]
010bcfbc 8d8decfeffff             lea ecx, [ebp - 0x114]
010bcfc2 ff1524104000             call dword ptr [0x401024]
010bcfc8 8b5528                   mov edx, dword ptr [ebp + 0x28]
010bcfcb 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bcfd1 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010bcfd7 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010bcfdd 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010bcfe3 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010bcfe9 ffd6                     call esi
010bcfeb 50                       push eax
010bcfec 8d958cfeffff             lea edx, [ebp - 0x174]
010bcff2 8d850cffffff             lea eax, [ebp - 0xf4]
010bcff8 52                       push edx
010bcff9 50                       push eax
010bcffa ffd3                     call ebx
010bcffc 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010bcfff 50                       push eax
010bd000 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010bd006 ffd6                     call esi
010bd008 50                       push eax
010bd009 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010bd00f 8d95fcfeffff             lea edx, [ebp - 0x104]
010bd015 51                       push ecx
010bd016 52                       push edx
010bd017 ffd3                     call ebx
010bd019 50                       push eax
010bd01a 8d85ecfeffff             lea eax, [ebp - 0x114]
010bd020 50                       push eax
010bd021 ff1570124000             call dword ptr [0x401270]
010bd027 50                       push eax
010bd028 ff154c124000             call dword ptr [0x40124c]
010bd02e d9fa                     fsqrt 
010bd030 8b0d20871801             mov ecx, dword ptr [0x1188720]
010bd036 8d954cfeffff             lea edx, [ebp - 0x1b4]
010bd03c 83c110                   add ecx, 0x10
010bd03f c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010bd049 dd0550144000             fld qword ptr [0x401450]
010bd04f d9fa                     fsqrt 
010bd051 d8c9                     fmul st(1)
010bd053 833d0070180100           cmp dword ptr [0x1187000], 0
010bd05a 7508                     jne 0x10bd064
010bd05c dc35b0134000             fdiv qword ptr [0x4013b0]
010bd062 eb11                     jmp 0x10bd075
010bd064 ff35b4134000             push dword ptr [0x4013b4]
010bd06a ff35b0134000             push dword ptr [0x4013b0]
010bd070 e82fa135ff               call 0x4171a4
010bd075 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010bd07b ddd8                     fstp st(0)
010bd07d ff1518104000             call dword ptr [0x401018]
010bd083 8d8decfeffff             lea ecx, [ebp - 0x114]
010bd089 ff1524104000             call dword ptr [0x401024]
010bd08f 68cc7a1801               push 0x1187acc
010bd094 8d950cffffff             lea edx, [ebp - 0xf4]
010bd09a 6818711801               push 0x1187118
010bd09f 52                       push edx
010bd0a0 c78594feffff00000000     mov dword ptr [ebp - 0x16c], 0
010bd0aa c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010bd0b4 ff15a0114000             call dword ptr [0x4011a0]
010bd0ba 50                       push eax
010bd0bb 8d858cfeffff             lea eax, [ebp - 0x174]
010bd0c1 50                       push eax
010bd0c2 ff1550114000             call dword ptr [0x401150]
010bd0c8 6685c0                   test ax, ax
010bd0cb 0f84e6100000             je 0x10be1b7
010bd0d1 a1b4901801               mov eax, dword ptr [0x11890b4]
010bd0d6 85c0                     test eax, eax
010bd0d8 7515                     jne 0x10bd0ef
010bd0da 68b4901801               push 0x11890b4
010bd0df 687c044300               push 0x43047c
010bd0e4 ff1518124000             call dword ptr [0x401218]
010bd0ea a1b4901801               mov eax, dword ptr [0x11890b4]
010bd0ef 8b08                     mov ecx, dword ptr [eax]
010bd0f1 50                       push eax
010bd0f2 ff9134030000             call dword ptr [ecx + 0x334]
010bd0f8 8d9520ffffff             lea edx, [ebp - 0xe0]
010bd0fe 50                       push eax
010bd0ff 52                       push edx
010bd100 ff15e4104000             call dword ptr [0x4010e4]
010bd106 8b08                     mov ecx, dword ptr [eax]
010bd108 8d951cffffff             lea edx, [ebp - 0xe4]
010bd10e 52                       push edx
010bd10f 6a04                     push 4
010bd111 50                       push eax
010bd112 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bd118 ff5140                   call dword ptr [ecx + 0x40]
010bd11b 85c0                     test eax, eax
010bd11d dbe2                     fnclex 
010bd11f 7d15                     jge 0x10bd136
010bd121 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bd127 6a40                     push 0x40
010bd129 6868214500               push 0x452168
010bd12e 51                       push ecx
010bd12f 50                       push eax
010bd130 ff15a0104000             call dword ptr [0x4010a0]
010bd136 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bd13c 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bd142 51                       push ecx
010bd143 50                       push eax
010bd144 8b10                     mov edx, dword ptr [eax]
010bd146 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bd14c ff92a0000000             call dword ptr [edx + 0xa0]
010bd152 85c0                     test eax, eax
010bd154 dbe2                     fnclex 
010bd156 0f8d450e0000             jge 0x10bdfa1
010bd15c e9280e0000               jmp 0x10bdf89
010bd161 68cc7a1801               push 0x1187acc
010bd166 8d950cffffff             lea edx, [ebp - 0xf4]
010bd16c 6818711801               push 0x1187118
010bd171 52                       push edx
010bd172 c78594feffff00000000     mov dword ptr [ebp - 0x16c], 0
010bd17c c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010bd186 ff15a0114000             call dword ptr [0x4011a0]
010bd18c 50                       push eax
010bd18d 8d858cfeffff             lea eax, [ebp - 0x174]
010bd193 50                       push eax
010bd194 ff155c124000             call dword ptr [0x40125c]
010bd19a 6685c0                   test ax, ax
010bd19d 0f84c1010000             je 0x10bd364
010bd1a3 dd0550144000             fld qword ptr [0x401450]
010bd1a9 d9fa                     fsqrt 
010bd1ab 8b5520                   mov edx, dword ptr [ebp + 0x20]
010bd1ae 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bd1b4 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010bd1be 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010bd1c4 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010bd1ca 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010bd1d0 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010bd1d6 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010bd1dc ffd6                     call esi
010bd1de 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010bd1e4 50                       push eax
010bd1e5 8d950cffffff             lea edx, [ebp - 0xf4]
010bd1eb 51                       push ecx
010bd1ec 52                       push edx
010bd1ed ffd3                     call ebx
010bd1ef 8b5524                   mov edx, dword ptr [ebp + 0x24]
010bd1f2 50                       push eax
010bd1f3 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010bd1f9 ffd6                     call esi
010bd1fb 50                       push eax
010bd1fc 8d856cfeffff             lea eax, [ebp - 0x194]
010bd202 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010bd208 50                       push eax
010bd209 51                       push ecx
010bd20a ffd3                     call ebx
010bd20c 8d95ecfeffff             lea edx, [ebp - 0x114]
010bd212 50                       push eax
010bd213 52                       push edx
010bd214 ff1570124000             call dword ptr [0x401270]
010bd21a 50                       push eax
010bd21b ff154c124000             call dword ptr [0x40124c]
010bd221 d9fa                     fsqrt 
010bd223 8d853cfeffff             lea eax, [ebp - 0x1c4]
010bd229 8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010bd22f 50                       push eax
010bd230 51                       push ecx
010bd231 8d95dcfeffff             lea edx, [ebp - 0x124]
010bd237 6818711801               push 0x1187118
010bd23c 52                       push edx
010bd23d c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010bd247 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010bd251 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010bd257 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010bd25d ff15c0114000             call dword ptr [0x4011c0]
010bd263 50                       push eax
010bd264 8d85ccfeffff             lea eax, [ebp - 0x134]
010bd26a 50                       push eax
010bd26b ff15a0114000             call dword ptr [0x4011a0]
010bd271 8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010bd277 50                       push eax
010bd278 8d95bcfeffff             lea edx, [ebp - 0x144]
010bd27e 51                       push ecx
010bd27f 52                       push edx
010bd280 ff15c0114000             call dword ptr [0x4011c0]
010bd286 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010bd28c 8bd0                     mov edx, eax
010bd28e ff1518104000             call dword ptr [0x401018]
010bd294 8d8decfeffff             lea ecx, [ebp - 0x114]
010bd29a ff1524104000             call dword ptr [0x401024]
010bd2a0 8b5528                   mov edx, dword ptr [ebp + 0x28]
010bd2a3 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bd2a9 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010bd2af 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010bd2b5 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010bd2bb 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010bd2c1 ffd6                     call esi
010bd2c3 50                       push eax
010bd2c4 8d858cfeffff             lea eax, [ebp - 0x174]
010bd2ca 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010bd2d0 50                       push eax
010bd2d1 51                       push ecx
010bd2d2 ffd3                     call ebx
010bd2d4 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010bd2d7 50                       push eax
010bd2d8 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010bd2de ffd6                     call esi
010bd2e0 8d956cfeffff             lea edx, [ebp - 0x194]
010bd2e6 50                       push eax
010bd2e7 52                       push edx
010bd2e8 8d85fcfeffff             lea eax, [ebp - 0x104]
010bd2ee 50                       push eax
010bd2ef ffd3                     call ebx
010bd2f1 8d8decfeffff             lea ecx, [ebp - 0x114]
010bd2f7 50                       push eax
010bd2f8 51                       push ecx
010bd2f9 ff1570124000             call dword ptr [0x401270]
010bd2ff 50                       push eax
010bd300 ff154c124000             call dword ptr [0x40124c]
010bd306 d9fa                     fsqrt 
010bd308 8b0d20871801             mov ecx, dword ptr [0x1188720]
010bd30e 8d954cfeffff             lea edx, [ebp - 0x1b4]
010bd314 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010bd31e dd0550144000             fld qword ptr [0x401450]
010bd324 d9fa                     fsqrt 
010bd326 d8c9                     fmul st(1)
010bd328 833d0070180100           cmp dword ptr [0x1187000], 0
010bd32f 7508                     jne 0x10bd339
010bd331 dc35b0134000             fdiv qword ptr [0x4013b0]
010bd337 eb11                     jmp 0x10bd34a
010bd339 ff35b4134000             push dword ptr [0x4013b4]
010bd33f ff35b0134000             push dword ptr [0x4013b0]
010bd345 e85a9e35ff               call 0x4171a4
010bd34a dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010bd350 ddd8                     fstp st(0)
010bd352 ff1518104000             call dword ptr [0x401018]
010bd358 8d8decfeffff             lea ecx, [ebp - 0x114]
010bd35e ff1524104000             call dword ptr [0x401024]
010bd364 a1b4901801               mov eax, dword ptr [0x11890b4]
010bd369 85c0                     test eax, eax
010bd36b 7515                     jne 0x10bd382
010bd36d 68b4901801               push 0x11890b4
010bd372 687c044300               push 0x43047c
010bd377 ff1518124000             call dword ptr [0x401218]
010bd37d a1b4901801               mov eax, dword ptr [0x11890b4]
010bd382 8b10                     mov edx, dword ptr [eax]
010bd384 50                       push eax
010bd385 ff9248030000             call dword ptr [edx + 0x348]
010bd38b 50                       push eax
010bd38c 8d8520ffffff             lea eax, [ebp - 0xe0]
010bd392 50                       push eax
010bd393 ff15e4104000             call dword ptr [0x4010e4]
010bd399 8b08                     mov ecx, dword ptr [eax]
010bd39b 8d951cffffff             lea edx, [ebp - 0xe4]
010bd3a1 52                       push edx
010bd3a2 6a1d                     push 0x1d
010bd3a4 50                       push eax
010bd3a5 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bd3ab ff5140                   call dword ptr [ecx + 0x40]
010bd3ae 85c0                     test eax, eax
010bd3b0 dbe2                     fnclex 
010bd3b2 7d15                     jge 0x10bd3c9
010bd3b4 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bd3ba 6a40                     push 0x40
010bd3bc 6868214500               push 0x452168
010bd3c1 51                       push ecx
010bd3c2 50                       push eax
010bd3c3 ff15a0104000             call dword ptr [0x4010a0]
010bd3c9 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bd3cf 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bd3d5 51                       push ecx
010bd3d6 50                       push eax
010bd3d7 8b10                     mov edx, dword ptr [eax]
010bd3d9 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bd3df ff5250                   call dword ptr [edx + 0x50]
010bd3e2 85c0                     test eax, eax
010bd3e4 dbe2                     fnclex 
010bd3e6 7d15                     jge 0x10bd3fd
010bd3e8 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bd3ee 6a50                     push 0x50
010bd3f0 68f0074500               push 0x4507f0
010bd3f5 52                       push edx
010bd3f6 50                       push eax
010bd3f7 ff15a0104000             call dword ptr [0x4010a0]
010bd3fd 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bd403 50                       push eax
010bd404 68007d4500               push 0x457d00
010bd409 ff1544114000             call dword ptr [0x401144]
010bd40f f7d8                     neg eax
010bd411 1bc0                     sbb eax, eax
010bd413 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bd419 40                       inc eax
010bd41a 51                       push ecx
010bd41b 68cc7a1801               push 0x1187acc
010bd420 8d950cffffff             lea edx, [ebp - 0xf4]
010bd426 f7d8                     neg eax
010bd428 6818711801               push 0x1187118
010bd42d 52                       push edx
010bd42e 66898584feffff           mov word ptr [ebp - 0x17c], ax
010bd435 c7857cfeffff0b000000     mov dword ptr [ebp - 0x184], 0xb
010bd43f c78594feffff00000000     mov dword ptr [ebp - 0x16c], 0
010bd449 c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010bd453 ff15a0114000             call dword ptr [0x4011a0]
010bd459 50                       push eax
010bd45a 8d85fcfeffff             lea eax, [ebp - 0x104]
010bd460 68c0701801               push 0x11870c0
010bd465 50                       push eax
010bd466 ff15a0114000             call dword ptr [0x4011a0]
010bd46c 50                       push eax
010bd46d 8d8decfeffff             lea ecx, [ebp - 0x114]
010bd473 6834751801               push 0x1187534
010bd478 51                       push ecx
010bd479 ff15a0114000             call dword ptr [0x4011a0]
010bd47f 50                       push eax
010bd480 8d958cfeffff             lea edx, [ebp - 0x174]
010bd486 8d85dcfeffff             lea eax, [ebp - 0x124]
010bd48c 52                       push edx
010bd48d 50                       push eax
010bd48e ff1580104000             call dword ptr [0x401080]
010bd494 8d8dccfeffff             lea ecx, [ebp - 0x134]
010bd49a 50                       push eax
010bd49b 51                       push ecx
010bd49c ff1598114000             call dword ptr [0x401198]
010bd4a2 50                       push eax
010bd4a3 ff1508114000             call dword ptr [0x401108]
010bd4a9 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bd4af 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bd4b5 ff15ec124000             call dword ptr [0x4012ec]
010bd4bb 8d951cffffff             lea edx, [ebp - 0xe4]
010bd4c1 8d8520ffffff             lea eax, [ebp - 0xe0]
010bd4c7 52                       push edx
010bd4c8 50                       push eax
010bd4c9 57                       push edi
010bd4ca ff1560104000             call dword ptr [0x401060]
010bd4d0 83c40c                   add esp, 0xc
010bd4d3 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bd4d9 ff1524104000             call dword ptr [0x401024]
010bd4df 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bd4e7 0f84e0010000             je 0x10bd6cd
010bd4ed 8b4d2c                   mov ecx, dword ptr [ebp + 0x2c]
010bd4f0 8b5528                   mov edx, dword ptr [ebp + 0x28]
010bd4f3 8b4524                   mov eax, dword ptr [ebp + 0x24]
010bd4f6 51                       push ecx
010bd4f7 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010bd4fa 52                       push edx
010bd4fb 50                       push eax
010bd4fc 51                       push ecx
010bd4fd 6834751801               push 0x1187534
010bd502 68c0701801               push 0x11870c0
010bd507 e804f50300               call 0x10fca10
010bd50c dd0550144000             fld qword ptr [0x401450]
010bd512 d9fa                     fsqrt 
010bd514 8b5520                   mov edx, dword ptr [ebp + 0x20]
010bd517 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bd51d c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010bd527 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010bd52d 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010bd533 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010bd539 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010bd53f dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010bd545 ffd6                     call esi
010bd547 50                       push eax
010bd548 8d958cfeffff             lea edx, [ebp - 0x174]
010bd54e 8d850cffffff             lea eax, [ebp - 0xf4]
010bd554 52                       push edx
010bd555 50                       push eax
010bd556 ffd3                     call ebx
010bd558 8b5524                   mov edx, dword ptr [ebp + 0x24]
010bd55b 50                       push eax
010bd55c 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010bd562 ffd6                     call esi
010bd564 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010bd56a 50                       push eax
010bd56b 8d95fcfeffff             lea edx, [ebp - 0x104]
010bd571 51                       push ecx
010bd572 52                       push edx
010bd573 ffd3                     call ebx
010bd575 50                       push eax
010bd576 8d85ecfeffff             lea eax, [ebp - 0x114]
010bd57c 50                       push eax
010bd57d ff1570124000             call dword ptr [0x401270]
010bd583 50                       push eax
010bd584 ff154c124000             call dword ptr [0x40124c]
010bd58a d9fa                     fsqrt 
010bd58c 8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
010bd592 8d954cfeffff             lea edx, [ebp - 0x1b4]
010bd598 51                       push ecx
010bd599 52                       push edx
010bd59a 8d85dcfeffff             lea eax, [ebp - 0x124]
010bd5a0 68c0701801               push 0x11870c0
010bd5a5 50                       push eax
010bd5a6 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010bd5b0 c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010bd5ba 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010bd5c0 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010bd5c6 ff15c0114000             call dword ptr [0x4011c0]
010bd5cc 8d8dccfeffff             lea ecx, [ebp - 0x134]
010bd5d2 50                       push eax
010bd5d3 51                       push ecx
010bd5d4 ff15a0114000             call dword ptr [0x4011a0]
010bd5da 50                       push eax
010bd5db 8d952cfeffff             lea edx, [ebp - 0x1d4]
010bd5e1 8d85bcfeffff             lea eax, [ebp - 0x144]
010bd5e7 52                       push edx
010bd5e8 50                       push eax
010bd5e9 ff15c0114000             call dword ptr [0x4011c0]
010bd5ef 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010bd5f5 8bd0                     mov edx, eax
010bd5f7 ff1518104000             call dword ptr [0x401018]
010bd5fd 8d8decfeffff             lea ecx, [ebp - 0x114]
010bd603 ff1524104000             call dword ptr [0x401024]
010bd609 8b5528                   mov edx, dword ptr [ebp + 0x28]
010bd60c 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bd612 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010bd618 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010bd61e 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010bd624 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010bd62a ffd6                     call esi
010bd62c 50                       push eax
010bd62d 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010bd633 8d950cffffff             lea edx, [ebp - 0xf4]
010bd639 51                       push ecx
010bd63a 52                       push edx
010bd63b ffd3                     call ebx
010bd63d 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010bd640 50                       push eax
010bd641 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010bd647 ffd6                     call esi
010bd649 50                       push eax
010bd64a 8d856cfeffff             lea eax, [ebp - 0x194]
010bd650 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010bd656 50                       push eax
010bd657 51                       push ecx
010bd658 ffd3                     call ebx
010bd65a 8d95ecfeffff             lea edx, [ebp - 0x114]
010bd660 50                       push eax
010bd661 52                       push edx
010bd662 ff1570124000             call dword ptr [0x401270]
010bd668 50                       push eax
010bd669 ff154c124000             call dword ptr [0x40124c]
010bd66f d9fa                     fsqrt 
010bd671 8b0d20871801             mov ecx, dword ptr [0x1188720]
010bd677 8d954cfeffff             lea edx, [ebp - 0x1b4]
010bd67d c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010bd687 dd0550144000             fld qword ptr [0x401450]
010bd68d d9fa                     fsqrt 
010bd68f d8c9                     fmul st(1)
010bd691 833d0070180100           cmp dword ptr [0x1187000], 0
010bd698 7508                     jne 0x10bd6a2
010bd69a dc35b0134000             fdiv qword ptr [0x4013b0]
010bd6a0 eb11                     jmp 0x10bd6b3
010bd6a2 ff35b4134000             push dword ptr [0x4013b4]
010bd6a8 ff35b0134000             push dword ptr [0x4013b0]
010bd6ae e8f19a35ff               call 0x4171a4
010bd6b3 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010bd6b9 ddd8                     fstp st(0)
010bd6bb ff1518104000             call dword ptr [0x401018]
010bd6c1 8d8decfeffff             lea ecx, [ebp - 0x114]
010bd6c7 ff1524104000             call dword ptr [0x401024]
010bd6cd 6800c05840               push 0x4058c000
010bd6d2 6a00                     push 0
010bd6d4 6800002440               push 0x40240000
010bd6d9 6a00                     push 0
010bd6db ff1548124000             call dword ptr [0x401248]
010bd6e1 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bd6e7 8d958cfeffff             lea edx, [ebp - 0x174]
010bd6ed b93c781801               mov ecx, 0x118783c
010bd6f2 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bd6fc ff1518104000             call dword ptr [0x401018]
010bd702 6800c05840               push 0x4058c000
010bd707 6a00                     push 0
010bd709 6800002440               push 0x40240000
010bd70e 6a00                     push 0
010bd710 ff1548124000             call dword ptr [0x401248]
010bd716 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bd71c 8d958cfeffff             lea edx, [ebp - 0x174]
010bd722 b9c07b1801               mov ecx, 0x1187bc0
010bd727 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bd731 ff1518104000             call dword ptr [0x401018]
010bd737 66833d1284180100         cmp word ptr [0x1188412], 0
010bd73f 7518                     jne 0x10bd759
010bd741 66833d1484180100         cmp word ptr [0x1188414], 0
010bd749 750e                     jne 0x10bd759
010bd74b 66833d1684180100         cmp word ptr [0x1188416], 0
010bd753 0f84d3020000             je 0x10bda2c
010bd759 a1b4901801               mov eax, dword ptr [0x11890b4]
010bd75e 85c0                     test eax, eax
010bd760 7515                     jne 0x10bd777
010bd762 68b4901801               push 0x11890b4
010bd767 687c044300               push 0x43047c
010bd76c ff1518124000             call dword ptr [0x401218]
010bd772 a1b4901801               mov eax, dword ptr [0x11890b4]
010bd777 8b08                     mov ecx, dword ptr [eax]
010bd779 50                       push eax
010bd77a ff9134030000             call dword ptr [ecx + 0x334]
010bd780 8d9520ffffff             lea edx, [ebp - 0xe0]
010bd786 50                       push eax
010bd787 52                       push edx
010bd788 ff15e4104000             call dword ptr [0x4010e4]
010bd78e 8b08                     mov ecx, dword ptr [eax]
010bd790 8d951cffffff             lea edx, [ebp - 0xe4]
010bd796 52                       push edx
010bd797 6a04                     push 4
010bd799 50                       push eax
010bd79a 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bd7a0 ff5140                   call dword ptr [ecx + 0x40]
010bd7a3 85c0                     test eax, eax
010bd7a5 dbe2                     fnclex 
010bd7a7 7d15                     jge 0x10bd7be
010bd7a9 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bd7af 6a40                     push 0x40
010bd7b1 6868214500               push 0x452168
010bd7b6 51                       push ecx
010bd7b7 50                       push eax
010bd7b8 ff15a0104000             call dword ptr [0x4010a0]
010bd7be 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bd7c4 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bd7ca 51                       push ecx
010bd7cb 50                       push eax
010bd7cc 8b10                     mov edx, dword ptr [eax]
010bd7ce 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bd7d4 ff92a0000000             call dword ptr [edx + 0xa0]
010bd7da 85c0                     test eax, eax
010bd7dc dbe2                     fnclex 
010bd7de 7d18                     jge 0x10bd7f8
010bd7e0 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bd7e6 68a0000000               push 0xa0
010bd7eb 68dc324500               push 0x4532dc
010bd7f0 52                       push edx
010bd7f1 50                       push eax
010bd7f2 ff15a0104000             call dword ptr [0x4010a0]
010bd7f8 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bd7fe 50                       push eax
010bd7ff ff1514124000             call dword ptr [0x401214]
010bd805 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bd80b 8d958cfeffff             lea edx, [ebp - 0x174]
010bd811 b9bc791801               mov ecx, 0x11879bc
010bd816 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bd820 ff1518104000             call dword ptr [0x401018]
010bd826 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bd82c ff15ec124000             call dword ptr [0x4012ec]
010bd832 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bd838 8d9520ffffff             lea edx, [ebp - 0xe0]
010bd83e 51                       push ecx
010bd83f 52                       push edx
010bd840 57                       push edi
010bd841 ff1560104000             call dword ptr [0x401060]
010bd847 a1b4901801               mov eax, dword ptr [0x11890b4]
010bd84c 83c40c                   add esp, 0xc
010bd84f 85c0                     test eax, eax
010bd851 7515                     jne 0x10bd868
010bd853 68b4901801               push 0x11890b4
010bd858 687c044300               push 0x43047c
010bd85d ff1518124000             call dword ptr [0x401218]
010bd863 a1b4901801               mov eax, dword ptr [0x11890b4]
010bd868 8b08                     mov ecx, dword ptr [eax]
010bd86a 50                       push eax
010bd86b ff9134030000             call dword ptr [ecx + 0x334]
010bd871 8d9520ffffff             lea edx, [ebp - 0xe0]
010bd877 50                       push eax
010bd878 52                       push edx
010bd879 ff15e4104000             call dword ptr [0x4010e4]
010bd87f 8b08                     mov ecx, dword ptr [eax]
010bd881 8d951cffffff             lea edx, [ebp - 0xe4]
010bd887 52                       push edx
010bd888 6a05                     push 5
010bd88a 50                       push eax
010bd88b 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bd891 ff5140                   call dword ptr [ecx + 0x40]
010bd894 85c0                     test eax, eax
010bd896 dbe2                     fnclex 
010bd898 7d15                     jge 0x10bd8af
010bd89a 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bd8a0 6a40                     push 0x40
010bd8a2 6868214500               push 0x452168
010bd8a7 51                       push ecx
010bd8a8 50                       push eax
010bd8a9 ff15a0104000             call dword ptr [0x4010a0]
010bd8af 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bd8b5 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bd8bb 51                       push ecx
010bd8bc 50                       push eax
010bd8bd 8b10                     mov edx, dword ptr [eax]
010bd8bf 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bd8c5 ff92a0000000             call dword ptr [edx + 0xa0]
010bd8cb 85c0                     test eax, eax
010bd8cd dbe2                     fnclex 
010bd8cf 7d18                     jge 0x10bd8e9
010bd8d1 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bd8d7 68a0000000               push 0xa0
010bd8dc 68dc324500               push 0x4532dc
010bd8e1 52                       push edx
010bd8e2 50                       push eax
010bd8e3 ff15a0104000             call dword ptr [0x4010a0]
010bd8e9 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bd8ef 50                       push eax
010bd8f0 ff1514124000             call dword ptr [0x401214]
010bd8f6 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bd8fc 8d958cfeffff             lea edx, [ebp - 0x174]
010bd902 b9cc791801               mov ecx, 0x11879cc
010bd907 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bd911 ff1518104000             call dword ptr [0x401018]
010bd917 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bd91d ff15ec124000             call dword ptr [0x4012ec]
010bd923 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bd929 8d9520ffffff             lea edx, [ebp - 0xe0]
010bd92f 51                       push ecx
010bd930 52                       push edx
010bd931 57                       push edi
010bd932 ff1560104000             call dword ptr [0x401060]
010bd938 a1b4901801               mov eax, dword ptr [0x11890b4]
010bd93d 83c40c                   add esp, 0xc
010bd940 85c0                     test eax, eax
010bd942 7515                     jne 0x10bd959
010bd944 68b4901801               push 0x11890b4
010bd949 687c044300               push 0x43047c
010bd94e ff1518124000             call dword ptr [0x401218]
010bd954 a1b4901801               mov eax, dword ptr [0x11890b4]
010bd959 8b08                     mov ecx, dword ptr [eax]
010bd95b 50                       push eax
010bd95c ff9134030000             call dword ptr [ecx + 0x334]
010bd962 8d9520ffffff             lea edx, [ebp - 0xe0]
010bd968 50                       push eax
010bd969 52                       push edx
010bd96a ff15e4104000             call dword ptr [0x4010e4]
010bd970 8b08                     mov ecx, dword ptr [eax]
010bd972 8d951cffffff             lea edx, [ebp - 0xe4]
010bd978 52                       push edx
010bd979 6a06                     push 6
010bd97b 50                       push eax
010bd97c 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bd982 ff5140                   call dword ptr [ecx + 0x40]
010bd985 85c0                     test eax, eax
010bd987 dbe2                     fnclex 
010bd989 7d15                     jge 0x10bd9a0
010bd98b 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bd991 6a40                     push 0x40
010bd993 6868214500               push 0x452168
010bd998 51                       push ecx
010bd999 50                       push eax
010bd99a ff15a0104000             call dword ptr [0x4010a0]
010bd9a0 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bd9a6 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bd9ac 51                       push ecx
010bd9ad 50                       push eax
010bd9ae 8b10                     mov edx, dword ptr [eax]
010bd9b0 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bd9b6 ff92a0000000             call dword ptr [edx + 0xa0]
010bd9bc 85c0                     test eax, eax
010bd9be dbe2                     fnclex 
010bd9c0 7d18                     jge 0x10bd9da
010bd9c2 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bd9c8 68a0000000               push 0xa0
010bd9cd 68dc324500               push 0x4532dc
010bd9d2 52                       push edx
010bd9d3 50                       push eax
010bd9d4 ff15a0104000             call dword ptr [0x4010a0]
010bd9da 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bd9e0 50                       push eax
010bd9e1 ff1514124000             call dword ptr [0x401214]
010bd9e7 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bd9ed 8d958cfeffff             lea edx, [ebp - 0x174]
010bd9f3 b9f0741801               mov ecx, 0x11874f0
010bd9f8 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bda02 ff1518104000             call dword ptr [0x401018]
010bda08 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bda0e ff15ec124000             call dword ptr [0x4012ec]
010bda14 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bda1a 8d9520ffffff             lea edx, [ebp - 0xe0]
010bda20 51                       push ecx
010bda21 52                       push edx
010bda22 57                       push edi
010bda23 ff1560104000             call dword ptr [0x401060]
010bda29 83c40c                   add esp, 0xc
010bda2c a1b4901801               mov eax, dword ptr [0x11890b4]
010bda31 85c0                     test eax, eax
010bda33 7515                     jne 0x10bda4a
010bda35 68b4901801               push 0x11890b4
010bda3a 687c044300               push 0x43047c
010bda3f ff1518124000             call dword ptr [0x401218]
010bda45 a1b4901801               mov eax, dword ptr [0x11890b4]
010bda4a 8b08                     mov ecx, dword ptr [eax]
010bda4c 50                       push eax
010bda4d ff9148030000             call dword ptr [ecx + 0x348]
010bda53 8d9520ffffff             lea edx, [ebp - 0xe0]
010bda59 50                       push eax
010bda5a 52                       push edx
010bda5b ff15e4104000             call dword ptr [0x4010e4]
010bda61 8b08                     mov ecx, dword ptr [eax]
010bda63 8d951cffffff             lea edx, [ebp - 0xe4]
010bda69 52                       push edx
010bda6a 6a06                     push 6
010bda6c 50                       push eax
010bda6d 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bda73 ff5140                   call dword ptr [ecx + 0x40]
010bda76 85c0                     test eax, eax
010bda78 dbe2                     fnclex 
010bda7a 7d15                     jge 0x10bda91
010bda7c 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bda82 6a40                     push 0x40
010bda84 6868214500               push 0x452168
010bda89 51                       push ecx
010bda8a 50                       push eax
010bda8b ff15a0104000             call dword ptr [0x4010a0]
010bda91 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bda97 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bda9d 51                       push ecx
010bda9e 50                       push eax
010bda9f 8b10                     mov edx, dword ptr [eax]
010bdaa1 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bdaa7 ff5250                   call dword ptr [edx + 0x50]
010bdaaa 85c0                     test eax, eax
010bdaac dbe2                     fnclex 
010bdaae 7d15                     jge 0x10bdac5
010bdab0 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bdab6 6a50                     push 0x50
010bdab8 68f0074500               push 0x4507f0
010bdabd 52                       push edx
010bdabe 50                       push eax
010bdabf ff15a0104000             call dword ptr [0x4010a0]
010bdac5 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bdacb 50                       push eax
010bdacc 68a0224500               push 0x4522a0
010bdad1 ff1544114000             call dword ptr [0x401144]
010bdad7 f7d8                     neg eax
010bdad9 1bc0                     sbb eax, eax
010bdadb 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bdae1 40                       inc eax
010bdae2 f7d8                     neg eax
010bdae4 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bdaea ff15ec124000             call dword ptr [0x4012ec]
010bdaf0 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bdaf6 8d9520ffffff             lea edx, [ebp - 0xe0]
010bdafc 51                       push ecx
010bdafd 52                       push edx
010bdafe 57                       push edi
010bdaff ff1560104000             call dword ptr [0x401060]
010bdb05 83c40c                   add esp, 0xc
010bdb08 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bdb10 7419                     je 0x10bdb2b
010bdb12 68f0741801               push 0x11874f0
010bdb17 68bc791801               push 0x11879bc
010bdb1c 68cc791801               push 0x11879cc
010bdb21 e8aa210000               call 0x10bfcd0
010bdb26 e9f9010000               jmp 0x10bdd24
010bdb2b a1b4901801               mov eax, dword ptr [0x11890b4]
010bdb30 85c0                     test eax, eax
010bdb32 7515                     jne 0x10bdb49
010bdb34 68b4901801               push 0x11890b4
010bdb39 687c044300               push 0x43047c
010bdb3e ff1518124000             call dword ptr [0x401218]
010bdb44 a1b4901801               mov eax, dword ptr [0x11890b4]
010bdb49 8b08                     mov ecx, dword ptr [eax]
010bdb4b 50                       push eax
010bdb4c ff9148030000             call dword ptr [ecx + 0x348]
010bdb52 8d9520ffffff             lea edx, [ebp - 0xe0]
010bdb58 50                       push eax
010bdb59 52                       push edx
010bdb5a ff15e4104000             call dword ptr [0x4010e4]
010bdb60 8b08                     mov ecx, dword ptr [eax]
010bdb62 8d951cffffff             lea edx, [ebp - 0xe4]
010bdb68 52                       push edx
010bdb69 6a06                     push 6
010bdb6b 50                       push eax
010bdb6c 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bdb72 ff5140                   call dword ptr [ecx + 0x40]
010bdb75 85c0                     test eax, eax
010bdb77 dbe2                     fnclex 
010bdb79 7d15                     jge 0x10bdb90
010bdb7b 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bdb81 6a40                     push 0x40
010bdb83 6868214500               push 0x452168
010bdb88 51                       push ecx
010bdb89 50                       push eax
010bdb8a ff15a0104000             call dword ptr [0x4010a0]
010bdb90 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bdb96 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bdb9c 51                       push ecx
010bdb9d 50                       push eax
010bdb9e 8b10                     mov edx, dword ptr [eax]
010bdba0 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bdba6 ff5250                   call dword ptr [edx + 0x50]
010bdba9 85c0                     test eax, eax
010bdbab dbe2                     fnclex 
010bdbad 7d15                     jge 0x10bdbc4
010bdbaf 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bdbb5 6a50                     push 0x50
010bdbb7 68f0074500               push 0x4507f0
010bdbbc 52                       push edx
010bdbbd 50                       push eax
010bdbbe ff15a0104000             call dword ptr [0x4010a0]
010bdbc4 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bdbca 50                       push eax
010bdbcb 68ec864500               push 0x4586ec
010bdbd0 ff1544114000             call dword ptr [0x401144]
010bdbd6 f7d8                     neg eax
010bdbd8 1bc0                     sbb eax, eax
010bdbda 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bdbe0 40                       inc eax
010bdbe1 f7d8                     neg eax
010bdbe3 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bdbe9 ff15ec124000             call dword ptr [0x4012ec]
010bdbef 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bdbf5 8d9520ffffff             lea edx, [ebp - 0xe0]
010bdbfb 51                       push ecx
010bdbfc 52                       push edx
010bdbfd 57                       push edi
010bdbfe ff1560104000             call dword ptr [0x401060]
010bdc04 83c40c                   add esp, 0xc
010bdc07 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bdc0f 7419                     je 0x10bdc2a
010bdc11 68f0741801               push 0x11874f0
010bdc16 68bc791801               push 0x11879bc
010bdc1b 68cc791801               push 0x11879cc
010bdc20 e82b290000               call 0x10c0550
010bdc25 e9fa000000               jmp 0x10bdd24
010bdc2a a1b4901801               mov eax, dword ptr [0x11890b4]
010bdc2f 85c0                     test eax, eax
010bdc31 7515                     jne 0x10bdc48
010bdc33 68b4901801               push 0x11890b4
010bdc38 687c044300               push 0x43047c
010bdc3d ff1518124000             call dword ptr [0x401218]
010bdc43 a1b4901801               mov eax, dword ptr [0x11890b4]
010bdc48 8b08                     mov ecx, dword ptr [eax]
010bdc4a 50                       push eax
010bdc4b ff9148030000             call dword ptr [ecx + 0x348]
010bdc51 8d9520ffffff             lea edx, [ebp - 0xe0]
010bdc57 50                       push eax
010bdc58 52                       push edx
010bdc59 ff15e4104000             call dword ptr [0x4010e4]
010bdc5f 8b08                     mov ecx, dword ptr [eax]
010bdc61 8d951cffffff             lea edx, [ebp - 0xe4]
010bdc67 52                       push edx
010bdc68 6a06                     push 6
010bdc6a 50                       push eax
010bdc6b 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bdc71 ff5140                   call dword ptr [ecx + 0x40]
010bdc74 85c0                     test eax, eax
010bdc76 dbe2                     fnclex 
010bdc78 7d15                     jge 0x10bdc8f
010bdc7a 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bdc80 6a40                     push 0x40
010bdc82 6868214500               push 0x452168
010bdc87 51                       push ecx
010bdc88 50                       push eax
010bdc89 ff15a0104000             call dword ptr [0x4010a0]
010bdc8f 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bdc95 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bdc9b 51                       push ecx
010bdc9c 50                       push eax
010bdc9d 8b10                     mov edx, dword ptr [eax]
010bdc9f 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bdca5 ff5250                   call dword ptr [edx + 0x50]
010bdca8 85c0                     test eax, eax
010bdcaa dbe2                     fnclex 
010bdcac 7d15                     jge 0x10bdcc3
010bdcae 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bdcb4 6a50                     push 0x50
010bdcb6 68f0074500               push 0x4507f0
010bdcbb 52                       push edx
010bdcbc 50                       push eax
010bdcbd ff15a0104000             call dword ptr [0x4010a0]
010bdcc3 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bdcc9 50                       push eax
010bdcca 6888854500               push 0x458588
010bdccf ff1544114000             call dword ptr [0x401144]
010bdcd5 f7d8                     neg eax
010bdcd7 1bc0                     sbb eax, eax
010bdcd9 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bdcdf 40                       inc eax
010bdce0 f7d8                     neg eax
010bdce2 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010bdce8 ff15ec124000             call dword ptr [0x4012ec]
010bdcee 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bdcf4 8d9520ffffff             lea edx, [ebp - 0xe0]
010bdcfa 51                       push ecx
010bdcfb 52                       push edx
010bdcfc 57                       push edi
010bdcfd ff1560104000             call dword ptr [0x401060]
010bdd03 83c40c                   add esp, 0xc
010bdd06 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010bdd0e 7414                     je 0x10bdd24
010bdd10 68f0741801               push 0x11874f0
010bdd15 68bc791801               push 0x11879bc
010bdd1a 68cc791801               push 0x11879cc
010bdd1f e8bc780300               call 0x10f55e0
010bdd24 8b5520                   mov edx, dword ptr [ebp + 0x20]
010bdd27 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010bdd2d ffd6                     call esi
010bdd2f 8b5528                   mov edx, dword ptr [ebp + 0x28]
010bdd32 50                       push eax
010bdd33 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010bdd39 ffd6                     call esi
010bdd3b 50                       push eax
010bdd3c 8d850cffffff             lea eax, [ebp - 0xf4]
010bdd42 683c781801               push 0x118783c
010bdd47 50                       push eax
010bdd48 ff15a0114000             call dword ptr [0x4011a0]
010bdd4e 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010bdd51 50                       push eax
010bdd52 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bdd58 ffd6                     call esi
010bdd5a 50                       push eax
010bdd5b 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010bdd61 68c07b1801               push 0x1187bc0
010bdd66 51                       push ecx
010bdd67 ff15a0114000             call dword ptr [0x4011a0]
010bdd6d 8d95ecfeffff             lea edx, [ebp - 0x114]
010bdd73 50                       push eax
010bdd74 52                       push edx
010bdd75 ff1570124000             call dword ptr [0x401270]
010bdd7b 50                       push eax
010bdd7c 683c781801               push 0x118783c
010bdd81 8d85dcfeffff             lea eax, [ebp - 0x124]
010bdd87 683c781801               push 0x118783c
010bdd8c 50                       push eax
010bdd8d ff15a0114000             call dword ptr [0x4011a0]
010bdd93 50                       push eax
010bdd94 68c07b1801               push 0x1187bc0
010bdd99 8d8dccfeffff             lea ecx, [ebp - 0x134]
010bdd9f 68c07b1801               push 0x1187bc0
010bdda4 51                       push ecx
010bdda5 ff15a0114000             call dword ptr [0x4011a0]
010bddab 8d95bcfeffff             lea edx, [ebp - 0x144]
010bddb1 50                       push eax
010bddb2 52                       push edx
010bddb3 ff1570124000             call dword ptr [0x401270]
010bddb9 50                       push eax
010bddba 8d85acfeffff             lea eax, [ebp - 0x154]
010bddc0 50                       push eax
010bddc1 ff15c0114000             call dword ptr [0x4011c0]
010bddc7 8d8d9cfeffff             lea ecx, [ebp - 0x164]
010bddcd 50                       push eax
010bddce 51                       push ecx
010bddcf ff1504104000             call dword ptr [0x401004]
010bddd5 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010bddd8 8bd0                     mov edx, eax
010bddda ff1520114000             call dword ptr [0x401120]
010bdde0 8d95bcfeffff             lea edx, [ebp - 0x144]
010bdde6 8d85ecfeffff             lea eax, [ebp - 0x114]
010bddec 52                       push edx
010bdded 50                       push eax
010bddee 57                       push edi
010bddef ff1548104000             call dword ptr [0x401048]
010bddf5 8b5524                   mov edx, dword ptr [ebp + 0x24]
010bddf8 83c40c                   add esp, 0xc
010bddfb 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010bde01 ffd6                     call esi
010bde03 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010bde06 50                       push eax
010bde07 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010bde0d ffd6                     call esi
010bde0f 50                       push eax
010bde10 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010bde16 683c781801               push 0x118783c
010bde1b 51                       push ecx
010bde1c ff15a0114000             call dword ptr [0x4011a0]
010bde22 8b5528                   mov edx, dword ptr [ebp + 0x28]
010bde25 50                       push eax
010bde26 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010bde2c ffd6                     call esi
010bde2e 50                       push eax
010bde2f 8d95fcfeffff             lea edx, [ebp - 0x104]
010bde35 68c07b1801               push 0x1187bc0
010bde3a 52                       push edx
010bde3b ff15a0114000             call dword ptr [0x4011a0]
010bde41 50                       push eax
010bde42 8d85ecfeffff             lea eax, [ebp - 0x114]
010bde48 50                       push eax
010bde49 ff1504104000             call dword ptr [0x401004]
010bde4f 50                       push eax
010bde50 683c781801               push 0x118783c
010bde55 8d8ddcfeffff             lea ecx, [ebp - 0x124]
010bde5b 683c781801               push 0x118783c
010bde60 51                       push ecx
010bde61 ff15a0114000             call dword ptr [0x4011a0]
010bde67 50                       push eax
010bde68 68c07b1801               push 0x1187bc0
010bde6d 8d95ccfeffff             lea edx, [ebp - 0x134]
010bde73 68c07b1801               push 0x1187bc0
010bde78 52                       push edx
010bde79 ff15a0114000             call dword ptr [0x4011a0]
010bde7f 50                       push eax
010bde80 8d85bcfeffff             lea eax, [ebp - 0x144]
010bde86 50                       push eax
010bde87 ff1570124000             call dword ptr [0x401270]
010bde8d 8d8dacfeffff             lea ecx, [ebp - 0x154]
010bde93 50                       push eax
010bde94 51                       push ecx
010bde95 ff15c0114000             call dword ptr [0x4011c0]
010bde9b 8d959cfeffff             lea edx, [ebp - 0x164]
010bdea1 50                       push eax
010bdea2 52                       push edx
010bdea3 ff1504104000             call dword ptr [0x401004]
010bdea9 8b4d24                   mov ecx, dword ptr [ebp + 0x24]
010bdeac 8bd0                     mov edx, eax
010bdeae ff1520114000             call dword ptr [0x401120]
010bdeb4 8d8dbcfeffff             lea ecx, [ebp - 0x144]
010bdeba ff1524104000             call dword ptr [0x401024]
010bdec0 68cc7a1801               push 0x1187acc
010bdec5 8d850cffffff             lea eax, [ebp - 0xf4]
010bdecb 6818711801               push 0x1187118
010bded0 50                       push eax
010bded1 c78594feffff00000000     mov dword ptr [ebp - 0x16c], 0
010bdedb c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010bdee5 ff15a0114000             call dword ptr [0x4011a0]
010bdeeb 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010bdef1 50                       push eax
010bdef2 51                       push ecx
010bdef3 ff1550114000             call dword ptr [0x401150]
010bdef9 6685c0                   test ax, ax
010bdefc 0f84b5020000             je 0x10be1b7
010bdf02 a1b4901801               mov eax, dword ptr [0x11890b4]
010bdf07 85c0                     test eax, eax
010bdf09 7515                     jne 0x10bdf20
010bdf0b 68b4901801               push 0x11890b4
010bdf10 687c044300               push 0x43047c
010bdf15 ff1518124000             call dword ptr [0x401218]
010bdf1b a1b4901801               mov eax, dword ptr [0x11890b4]
010bdf20 8b10                     mov edx, dword ptr [eax]
010bdf22 50                       push eax
010bdf23 ff9234030000             call dword ptr [edx + 0x334]
010bdf29 50                       push eax
010bdf2a 8d8520ffffff             lea eax, [ebp - 0xe0]
010bdf30 50                       push eax
010bdf31 ff15e4104000             call dword ptr [0x4010e4]
010bdf37 8b08                     mov ecx, dword ptr [eax]
010bdf39 8d951cffffff             lea edx, [ebp - 0xe4]
010bdf3f 52                       push edx
010bdf40 6a05                     push 5
010bdf42 50                       push eax
010bdf43 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bdf49 ff5140                   call dword ptr [ecx + 0x40]
010bdf4c 85c0                     test eax, eax
010bdf4e dbe2                     fnclex 
010bdf50 7d15                     jge 0x10bdf67
010bdf52 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bdf58 6a40                     push 0x40
010bdf5a 6868214500               push 0x452168
010bdf5f 51                       push ecx
010bdf60 50                       push eax
010bdf61 ff15a0104000             call dword ptr [0x4010a0]
010bdf67 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bdf6d 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bdf73 51                       push ecx
010bdf74 50                       push eax
010bdf75 8b10                     mov edx, dword ptr [eax]
010bdf77 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bdf7d ff92a0000000             call dword ptr [edx + 0xa0]
010bdf83 85c0                     test eax, eax
010bdf85 dbe2                     fnclex 
010bdf87 7d18                     jge 0x10bdfa1
010bdf89 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bdf8f 68a0000000               push 0xa0
010bdf94 68dc324500               push 0x4532dc
010bdf99 52                       push edx
010bdf9a 50                       push eax
010bdf9b ff15a0104000             call dword ptr [0x4010a0]
010bdfa1 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bdfa7 50                       push eax
010bdfa8 ff1514124000             call dword ptr [0x401214]
010bdfae dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bdfb4 8d958cfeffff             lea edx, [ebp - 0x174]
010bdfba 8d8d38ffffff             lea ecx, [ebp - 0xc8]
010bdfc0 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bdfca ff1518104000             call dword ptr [0x401018]
010bdfd0 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bdfd6 ff15ec124000             call dword ptr [0x4012ec]
010bdfdc 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bdfe2 8d9520ffffff             lea edx, [ebp - 0xe0]
010bdfe8 51                       push ecx
010bdfe9 52                       push edx
010bdfea 57                       push edi
010bdfeb ff1560104000             call dword ptr [0x401060]
010bdff1 dd0550144000             fld qword ptr [0x401450]
010bdff7 d9fa                     fsqrt 
010bdff9 8b5520                   mov edx, dword ptr [ebp + 0x20]
010bdffc 83c40c                   add esp, 0xc
010bdfff 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010be005 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010be00f 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010be015 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010be01b 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010be021 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010be027 dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010be02d ffd6                     call esi
010be02f 50                       push eax
010be030 8d858cfeffff             lea eax, [ebp - 0x174]
010be036 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010be03c 50                       push eax
010be03d 51                       push ecx
010be03e ffd3                     call ebx
010be040 8b5524                   mov edx, dword ptr [ebp + 0x24]
010be043 50                       push eax
010be044 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010be04a ffd6                     call esi
010be04c 50                       push eax
010be04d 8d956cfeffff             lea edx, [ebp - 0x194]
010be053 8d85fcfeffff             lea eax, [ebp - 0x104]
010be059 52                       push edx
010be05a 50                       push eax
010be05b ffd3                     call ebx
010be05d 8d8decfeffff             lea ecx, [ebp - 0x114]
010be063 50                       push eax
010be064 51                       push ecx
010be065 ff1570124000             call dword ptr [0x401270]
010be06b 50                       push eax
010be06c ff154c124000             call dword ptr [0x40124c]
010be072 d9fa                     fsqrt 
010be074 8d953cfeffff             lea edx, [ebp - 0x1c4]
010be07a 8d854cfeffff             lea eax, [ebp - 0x1b4]
010be080 52                       push edx
010be081 8d8d38ffffff             lea ecx, [ebp - 0xc8]
010be087 50                       push eax
010be088 8d95dcfeffff             lea edx, [ebp - 0x124]
010be08e 51                       push ecx
010be08f 52                       push edx
010be090 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010be09a c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010be0a4 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010be0aa dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010be0b0 ff15c0114000             call dword ptr [0x4011c0]
010be0b6 50                       push eax
010be0b7 8d85ccfeffff             lea eax, [ebp - 0x134]
010be0bd 50                       push eax
010be0be ff15a0114000             call dword ptr [0x4011a0]
010be0c4 8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010be0ca 50                       push eax
010be0cb 8d95bcfeffff             lea edx, [ebp - 0x144]
010be0d1 51                       push ecx
010be0d2 52                       push edx
010be0d3 ff15c0114000             call dword ptr [0x4011c0]
010be0d9 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010be0df 8bd0                     mov edx, eax
010be0e1 ff1518104000             call dword ptr [0x401018]
010be0e7 8d8decfeffff             lea ecx, [ebp - 0x114]
010be0ed ff1524104000             call dword ptr [0x401024]
010be0f3 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010be0f9 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010be0ff 8b5528                   mov edx, dword ptr [ebp + 0x28]
010be102 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010be108 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010be10e 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010be114 ffd6                     call esi
010be116 50                       push eax
010be117 8d858cfeffff             lea eax, [ebp - 0x174]
010be11d 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010be123 50                       push eax
010be124 51                       push ecx
010be125 ffd3                     call ebx
010be127 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010be12a 50                       push eax
010be12b 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010be131 ffd6                     call esi
010be133 50                       push eax
010be134 8d956cfeffff             lea edx, [ebp - 0x194]
010be13a 8d85fcfeffff             lea eax, [ebp - 0x104]
010be140 52                       push edx
010be141 50                       push eax
010be142 ffd3                     call ebx
010be144 8d8decfeffff             lea ecx, [ebp - 0x114]
010be14a 50                       push eax
010be14b 51                       push ecx
010be14c ff1570124000             call dword ptr [0x401270]
010be152 50                       push eax
010be153 ff154c124000             call dword ptr [0x40124c]
010be159 d9fa                     fsqrt 
010be15b 8b0d20871801             mov ecx, dword ptr [0x1188720]
010be161 8d954cfeffff             lea edx, [ebp - 0x1b4]
010be167 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010be171 dd0550144000             fld qword ptr [0x401450]
010be177 d9fa                     fsqrt 
010be179 d8c9                     fmul st(1)
010be17b 833d0070180100           cmp dword ptr [0x1187000], 0
010be182 7508                     jne 0x10be18c
010be184 dc35b0134000             fdiv qword ptr [0x4013b0]
010be18a eb11                     jmp 0x10be19d
010be18c ff35b4134000             push dword ptr [0x4013b4]
010be192 ff35b0134000             push dword ptr [0x4013b0]
010be198 e8079035ff               call 0x4171a4
010be19d dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010be1a3 ddd8                     fstp st(0)
010be1a5 ff1518104000             call dword ptr [0x401018]
010be1ab 8d8decfeffff             lea ecx, [ebp - 0x114]
010be1b1 ff1524104000             call dword ptr [0x401024]
010be1b7 a1b4901801               mov eax, dword ptr [0x11890b4]
010be1bc 85c0                     test eax, eax
010be1be 7515                     jne 0x10be1d5
010be1c0 68b4901801               push 0x11890b4
010be1c5 687c044300               push 0x43047c
010be1ca ff1518124000             call dword ptr [0x401218]
010be1d0 a1b4901801               mov eax, dword ptr [0x11890b4]
010be1d5 8b10                     mov edx, dword ptr [eax]
010be1d7 50                       push eax
010be1d8 ff9248030000             call dword ptr [edx + 0x348]
010be1de 50                       push eax
010be1df 8d8520ffffff             lea eax, [ebp - 0xe0]
010be1e5 50                       push eax
010be1e6 ff15e4104000             call dword ptr [0x4010e4]
010be1ec 8b08                     mov ecx, dword ptr [eax]
010be1ee 8d951cffffff             lea edx, [ebp - 0xe4]
010be1f4 52                       push edx
010be1f5 6a06                     push 6
010be1f7 50                       push eax
010be1f8 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010be1fe ff5140                   call dword ptr [ecx + 0x40]
010be201 85c0                     test eax, eax
010be203 dbe2                     fnclex 
010be205 7d15                     jge 0x10be21c
010be207 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010be20d 6a40                     push 0x40
010be20f 6868214500               push 0x452168
010be214 51                       push ecx
010be215 50                       push eax
010be216 ff15a0104000             call dword ptr [0x4010a0]
010be21c 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010be222 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010be228 51                       push ecx
010be229 50                       push eax
010be22a 8b10                     mov edx, dword ptr [eax]
010be22c 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010be232 ff5250                   call dword ptr [edx + 0x50]
010be235 85c0                     test eax, eax
010be237 dbe2                     fnclex 
010be239 7d15                     jge 0x10be250
010be23b 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010be241 6a50                     push 0x50
010be243 68f0074500               push 0x4507f0
010be248 52                       push edx
010be249 50                       push eax
010be24a ff15a0104000             call dword ptr [0x4010a0]
010be250 8b9524ffffff             mov edx, dword ptr [ebp - 0xdc]
010be256 8d8d0cfeffff             lea ecx, [ebp - 0x1f4]
010be25c c78524ffffff00000000     mov dword ptr [ebp - 0xdc], 0
010be266 ff15a8124000             call dword ptr [0x4012a8]
010be26c 8d851cffffff             lea eax, [ebp - 0xe4]
010be272 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010be278 50                       push eax
010be279 51                       push ecx
010be27a 57                       push edi
010be27b ff1560104000             call dword ptr [0x401060]
010be281 8b950cfeffff             mov edx, dword ptr [ebp - 0x1f4]
010be287 83c40c                   add esp, 0xc
010be28a 52                       push edx
010be28b 68e0864500               push 0x4586e0
010be290 ff1544114000             call dword ptr [0x401144]
010be296 85c0                     test eax, eax
010be298 0f85cc030000             jne 0x10be66a
010be29e 898594feffff             mov dword ptr [ebp - 0x16c], eax
010be2a4 8d858cfeffff             lea eax, [ebp - 0x174]
010be2aa 6830731801               push 0x1187330
010be2af 50                       push eax
010be2b0 c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010be2ba ff1550114000             call dword ptr [0x401150]
010be2c0 6685c0                   test ax, ax
010be2c3 7424                     je 0x10be2e9
010be2c5 8b4d2c                   mov ecx, dword ptr [ebp + 0x2c]
010be2c8 8b5528                   mov edx, dword ptr [ebp + 0x28]
010be2cb 8b4524                   mov eax, dword ptr [ebp + 0x24]
010be2ce 51                       push ecx
010be2cf 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010be2d2 52                       push edx
010be2d3 50                       push eax
010be2d4 51                       push ecx
010be2d5 68f0741801               push 0x11874f0
010be2da 68bc791801               push 0x11879bc
010be2df e82ce70300               call 0x10fca10
010be2e4 e99f020000               jmp 0x10be588
010be2e9 8d958cfeffff             lea edx, [ebp - 0x174]
010be2ef 6830731801               push 0x1187330
010be2f4 52                       push edx
010be2f5 c78594feffff01000000     mov dword ptr [ebp - 0x16c], 1
010be2ff c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010be309 ff1550114000             call dword ptr [0x401150]
010be30f 6685c0                   test ax, ax
010be312 7429                     je 0x10be33d
010be314 8b452c                   mov eax, dword ptr [ebp + 0x2c]
010be317 8b4d28                   mov ecx, dword ptr [ebp + 0x28]
010be31a 8b5524                   mov edx, dword ptr [ebp + 0x24]
010be31d 50                       push eax
010be31e 8b4520                   mov eax, dword ptr [ebp + 0x20]
010be321 51                       push ecx
010be322 52                       push edx
010be323 50                       push eax
010be324 68f0741801               push 0x11874f0
010be329 68cc791801               push 0x11879cc
010be32e 68bc791801               push 0x11879bc
010be333 e8588f0300               call 0x10f7290
010be338 e94b020000               jmp 0x10be588
010be33d 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010be343 6830731801               push 0x1187330
010be348 51                       push ecx
010be349 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010be34f c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010be359 ff1550114000             call dword ptr [0x401150]
010be35f 6685c0                   test ax, ax
010be362 7429                     je 0x10be38d
010be364 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010be367 8b4528                   mov eax, dword ptr [ebp + 0x28]
010be36a 8b4d24                   mov ecx, dword ptr [ebp + 0x24]
010be36d 52                       push edx
010be36e 8b5520                   mov edx, dword ptr [ebp + 0x20]
010be371 50                       push eax
010be372 51                       push ecx
010be373 52                       push edx
010be374 68f0741801               push 0x11874f0
010be379 68cc791801               push 0x11879cc
010be37e 68bc791801               push 0x11879bc
010be383 e8388d0100               call 0x10d70c0
010be388 e9fb010000               jmp 0x10be588
010be38d 8d858cfeffff             lea eax, [ebp - 0x174]
010be393 6830731801               push 0x1187330
010be398 50                       push eax
010be399 c78594feffff9f860100     mov dword ptr [ebp - 0x16c], 0x1869f
010be3a3 c7858cfeffff03800000     mov dword ptr [ebp - 0x174], 0x8003
010be3ad ff1550114000             call dword ptr [0x401150]
010be3b3 6685c0                   test ax, ax
010be3b6 7429                     je 0x10be3e1
010be3b8 8b4d2c                   mov ecx, dword ptr [ebp + 0x2c]
010be3bb 8b5528                   mov edx, dword ptr [ebp + 0x28]
010be3be 8b4524                   mov eax, dword ptr [ebp + 0x24]
010be3c1 51                       push ecx
010be3c2 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010be3c5 52                       push edx
010be3c6 50                       push eax
010be3c7 51                       push ecx
010be3c8 68f0741801               push 0x11874f0
010be3cd 68cc791801               push 0x11879cc
010be3d2 68bc791801               push 0x11879bc
010be3d7 e8e4900100               call 0x10d74c0
010be3dc e9a7010000               jmp 0x10be588
010be3e1 a1b4901801               mov eax, dword ptr [0x11890b4]
010be3e6 85c0                     test eax, eax
010be3e8 7515                     jne 0x10be3ff
010be3ea 68b4901801               push 0x11890b4
010be3ef 687c044300               push 0x43047c
010be3f4 ff1518124000             call dword ptr [0x401218]
010be3fa a1b4901801               mov eax, dword ptr [0x11890b4]
010be3ff 8b10                     mov edx, dword ptr [eax]
010be401 50                       push eax
010be402 ff9234030000             call dword ptr [edx + 0x334]
010be408 50                       push eax
010be409 8d8520ffffff             lea eax, [ebp - 0xe0]
010be40f 50                       push eax
010be410 ff15e4104000             call dword ptr [0x4010e4]
010be416 8b08                     mov ecx, dword ptr [eax]
010be418 8d951cffffff             lea edx, [ebp - 0xe4]
010be41e 52                       push edx
010be41f 6a03                     push 3
010be421 50                       push eax
010be422 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010be428 ff5140                   call dword ptr [ecx + 0x40]
010be42b 85c0                     test eax, eax
010be42d dbe2                     fnclex 
010be42f 7d15                     jge 0x10be446
010be431 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010be437 6a40                     push 0x40
010be439 6868214500               push 0x452168
010be43e 51                       push ecx
010be43f 50                       push eax
010be440 ff15a0104000             call dword ptr [0x4010a0]
010be446 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010be44c 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010be452 51                       push ecx
010be453 50                       push eax
010be454 8b10                     mov edx, dword ptr [eax]
010be456 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010be45c ff92a0000000             call dword ptr [edx + 0xa0]
010be462 85c0                     test eax, eax
010be464 dbe2                     fnclex 
010be466 7d18                     jge 0x10be480
010be468 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010be46e 68a0000000               push 0xa0
010be473 68dc324500               push 0x4532dc
010be478 52                       push edx
010be479 50                       push eax
010be47a ff15a0104000             call dword ptr [0x4010a0]
010be480 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010be486 50                       push eax
010be487 ff1514124000             call dword ptr [0x401214]
010be48d dc1d985d4000             fcomp qword ptr [0x405d98]
010be493 dfe0                     fnstsw ax
010be495 f6c401                   test ah, 1
010be498 7407                     je 0x10be4a1
010be49a b801000000               mov eax, 1
010be49f eb02                     jmp 0x10be4a3
010be4a1 33c0                     xor eax, eax
010be4a3 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010be4a9 8d950cffffff             lea edx, [ebp - 0xf4]
010be4af 51                       push ecx
010be4b0 6830731801               push 0x1187330
010be4b5 f7d8                     neg eax
010be4b7 52                       push edx
010be4b8 66898584feffff           mov word ptr [ebp - 0x17c], ax
010be4bf c7857cfeffff0b000000     mov dword ptr [ebp - 0x184], 0xb
010be4c9 c78594feffff32000000     mov dword ptr [ebp - 0x16c], 0x32
010be4d3 c7858cfeffff02800000     mov dword ptr [ebp - 0x174], 0x8002
010be4dd ff153c114000             call dword ptr [0x40113c]
010be4e3 50                       push eax
010be4e4 8d858cfeffff             lea eax, [ebp - 0x174]
010be4ea 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010be4f0 50                       push eax
010be4f1 51                       push ecx
010be4f2 ff153c124000             call dword ptr [0x40123c]
010be4f8 8d95ecfeffff             lea edx, [ebp - 0x114]
010be4fe 50                       push eax
010be4ff 52                       push edx
010be500 ff1598114000             call dword ptr [0x401198]
010be506 50                       push eax
010be507 ff1508114000             call dword ptr [0x401108]
010be50d 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010be513 898510feffff             mov dword ptr [ebp - 0x1f0], eax
010be519 ff15ec124000             call dword ptr [0x4012ec]
010be51f 8d851cffffff             lea eax, [ebp - 0xe4]
010be525 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010be52b 50                       push eax
010be52c 51                       push ecx
010be52d 57                       push edi
010be52e ff1560104000             call dword ptr [0x401060]
010be534 83c40c                   add esp, 0xc
010be537 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010be53d ff1524104000             call dword ptr [0x401024]
010be543 6683bd10feffff00         cmp word ptr [ebp - 0x1f0], 0
010be54b 7426                     je 0x10be573
010be54d 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010be550 8b4528                   mov eax, dword ptr [ebp + 0x28]
010be553 8b4d24                   mov ecx, dword ptr [ebp + 0x24]
010be556 52                       push edx
010be557 8b5520                   mov edx, dword ptr [ebp + 0x20]
010be55a 50                       push eax
010be55b 51                       push ecx
010be55c 52                       push edx
010be55d 68f0741801               push 0x11874f0
010be562 68cc791801               push 0x11879cc
010be567 68bc791801               push 0x11879bc
010be56c e83f010700               call 0x112e6b0
010be571 eb15                     jmp 0x10be588
010be573 8b452c                   mov eax, dword ptr [ebp + 0x2c]
010be576 8b4d28                   mov ecx, dword ptr [ebp + 0x28]
010be579 8b5524                   mov edx, dword ptr [ebp + 0x24]
010be57c 50                       push eax
010be57d 8b4520                   mov eax, dword ptr [ebp + 0x20]
010be580 51                       push ecx
010be581 52                       push edx
010be582 50                       push eax
010be583 e8188e0100               call 0x10d73a0
010be588 dd0550144000             fld qword ptr [0x401450]
010be58e d9fa                     fsqrt 
010be590 8b5520                   mov edx, dword ptr [ebp + 0x20]
010be593 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010be599 c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010be5a3 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010be5a9 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010be5af 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010be5b5 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010be5bb dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010be5c1 ffd6                     call esi
010be5c3 8d8d8cfeffff             lea ecx, [ebp - 0x174]
010be5c9 50                       push eax
010be5ca 8d950cffffff             lea edx, [ebp - 0xf4]
010be5d0 51                       push ecx
010be5d1 52                       push edx
010be5d2 ffd3                     call ebx
010be5d4 8b5524                   mov edx, dword ptr [ebp + 0x24]
010be5d7 50                       push eax
010be5d8 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010be5de ffd6                     call esi
010be5e0 50                       push eax
010be5e1 8d856cfeffff             lea eax, [ebp - 0x194]
010be5e7 8d8dfcfeffff             lea ecx, [ebp - 0x104]
010be5ed 50                       push eax
010be5ee 51                       push ecx
010be5ef ffd3                     call ebx
010be5f1 8d95ecfeffff             lea edx, [ebp - 0x114]
010be5f7 50                       push eax
010be5f8 52                       push edx
010be5f9 ff1570124000             call dword ptr [0x401270]
010be5ff 50                       push eax
010be600 ff154c124000             call dword ptr [0x40124c]
010be606 d9fa                     fsqrt 
010be608 8d853cfeffff             lea eax, [ebp - 0x1c4]
010be60e 8d8d4cfeffff             lea ecx, [ebp - 0x1b4]
010be614 50                       push eax
010be615 51                       push ecx
010be616 8d95dcfeffff             lea edx, [ebp - 0x124]
010be61c 68cc791801               push 0x11879cc
010be621 52                       push edx
010be622 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010be62c c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010be636 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010be63c dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010be642 ff15c0114000             call dword ptr [0x4011c0]
010be648 50                       push eax
010be649 8d85ccfeffff             lea eax, [ebp - 0x134]
010be64f 50                       push eax
010be650 ff15a0114000             call dword ptr [0x4011a0]
010be656 8d8d2cfeffff             lea ecx, [ebp - 0x1d4]
010be65c 50                       push eax
010be65d 8d95bcfeffff             lea edx, [ebp - 0x144]
010be663 51                       push ecx
010be664 52                       push edx
010be665 e954120000               jmp 0x10bf8be
010be66a 8b8d0cfeffff             mov ecx, dword ptr [ebp - 0x1f4]
010be670 51                       push ecx
010be671 68f8864500               push 0x4586f8
010be676 ff1544114000             call dword ptr [0x401144]
010be67c 85c0                     test eax, eax
010be67e 0f85e9020000             jne 0x10be96d
010be684 a1b4901801               mov eax, dword ptr [0x11890b4]
010be689 85c0                     test eax, eax
010be68b 7515                     jne 0x10be6a2
010be68d 68b4901801               push 0x11890b4
010be692 687c044300               push 0x43047c
010be697 ff1518124000             call dword ptr [0x401218]
010be69d a1b4901801               mov eax, dword ptr [0x11890b4]
010be6a2 8b10                     mov edx, dword ptr [eax]
010be6a4 50                       push eax
010be6a5 ff9234030000             call dword ptr [edx + 0x334]
010be6ab 50                       push eax
010be6ac 8d8520ffffff             lea eax, [ebp - 0xe0]
010be6b2 50                       push eax
010be6b3 ff15e4104000             call dword ptr [0x4010e4]
010be6b9 8b08                     mov ecx, dword ptr [eax]
010be6bb 8d951cffffff             lea edx, [ebp - 0xe4]
010be6c1 52                       push edx
010be6c2 6a0b                     push 0xb
010be6c4 50                       push eax
010be6c5 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010be6cb ff5140                   call dword ptr [ecx + 0x40]
010be6ce 85c0                     test eax, eax
010be6d0 dbe2                     fnclex 
010be6d2 7d15                     jge 0x10be6e9
010be6d4 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010be6da 6a40                     push 0x40
010be6dc 6868214500               push 0x452168
010be6e1 51                       push ecx
010be6e2 50                       push eax
010be6e3 ff15a0104000             call dword ptr [0x4010a0]
010be6e9 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010be6ef 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010be6f5 51                       push ecx
010be6f6 50                       push eax
010be6f7 8b10                     mov edx, dword ptr [eax]
010be6f9 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010be6ff ff92a0000000             call dword ptr [edx + 0xa0]
010be705 85c0                     test eax, eax
010be707 dbe2                     fnclex 
010be709 7d18                     jge 0x10be723
010be70b 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010be711 68a0000000               push 0xa0
010be716 68dc324500               push 0x4532dc
010be71b 52                       push edx
010be71c 50                       push eax
010be71d ff15a0104000             call dword ptr [0x4010a0]
010be723 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010be729 50                       push eax
010be72a ff1514124000             call dword ptr [0x401214]
010be730 8b4d2c                   mov ecx, dword ptr [ebp + 0x2c]
010be733 8b5528                   mov edx, dword ptr [ebp + 0x28]
010be736 8b4524                   mov eax, dword ptr [ebp + 0x24]
010be739 51                       push ecx
010be73a 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010be73d 52                       push edx
010be73e dd9d14ffffff             fstp qword ptr [ebp - 0xec]
010be744 50                       push eax
010be745 8d950cffffff             lea edx, [ebp - 0xf4]
010be74b 51                       push ecx
010be74c 52                       push edx
010be74d 68f0741801               push 0x11874f0
010be752 68cc791801               push 0x11879cc
010be757 68bc791801               push 0x11879bc
010be75c c7850cffffff05000000     mov dword ptr [ebp - 0xf4], 5
010be766 e8f5cd0300               call 0x10fb560
010be76b 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010be771 ff15ec124000             call dword ptr [0x4012ec]
010be777 8d851cffffff             lea eax, [ebp - 0xe4]
010be77d 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010be783 50                       push eax
010be784 51                       push ecx
010be785 57                       push edi
010be786 ff1560104000             call dword ptr [0x401060]
010be78c 83c40c                   add esp, 0xc
010be78f 8d8d0cffffff             lea ecx, [ebp - 0xf4]
010be795 ff1524104000             call dword ptr [0x401024]
010be79b dd0550144000             fld qword ptr [0x401450]
010be7a1 d9fa                     fsqrt 
010be7a3 8b5520                   mov edx, dword ptr [ebp + 0x20]
010be7a6 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010be7ac c7853cfeffff05000000     mov dword ptr [ebp - 0x1c4], 5
010be7b6 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010be7bc 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010be7c2 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010be7c8 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010be7ce dd9d44feffff             fstp qword ptr [ebp - 0x1bc]
010be7d4 ffd6                     call esi
010be7d6 50                       push eax
010be7d7 8d958cfeffff             lea edx, [ebp - 0x174]
010be7dd 8d850cffffff             lea eax, [ebp - 0xf4]
010be7e3 52                       push edx
010be7e4 50                       push eax
010be7e5 ffd3                     call ebx
010be7e7 8b5524                   mov edx, dword ptr [ebp + 0x24]
010be7ea 50                       push eax
010be7eb 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010be7f1 ffd6                     call esi
010be7f3 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010be7f9 50                       push eax
010be7fa 8d95fcfeffff             lea edx, [ebp - 0x104]
010be800 51                       push ecx
010be801 52                       push edx
010be802 ffd3                     call ebx
010be804 50                       push eax
010be805 8d85ecfeffff             lea eax, [ebp - 0x114]
010be80b 50                       push eax
010be80c ff1570124000             call dword ptr [0x401270]
010be812 50                       push eax
010be813 ff154c124000             call dword ptr [0x40124c]
010be819 d9fa                     fsqrt 
010be81b 8d8d3cfeffff             lea ecx, [ebp - 0x1c4]
010be821 8d954cfeffff             lea edx, [ebp - 0x1b4]
010be827 51                       push ecx
010be828 52                       push edx
010be829 8d85dcfeffff             lea eax, [ebp - 0x124]
010be82f 68cc791801               push 0x11879cc
010be834 50                       push eax
010be835 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010be83f c78534feffff64000000     mov dword ptr [ebp - 0x1cc], 0x64
010be849 89bd2cfeffff             mov dword ptr [ebp - 0x1d4], edi
010be84f dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010be855 ff15c0114000             call dword ptr [0x4011c0]
010be85b 8d8dccfeffff             lea ecx, [ebp - 0x134]
010be861 50                       push eax
010be862 51                       push ecx
010be863 ff15a0114000             call dword ptr [0x4011a0]
010be869 50                       push eax
010be86a 8d952cfeffff             lea edx, [ebp - 0x1d4]
010be870 8d85bcfeffff             lea eax, [ebp - 0x144]
010be876 52                       push edx
010be877 50                       push eax
010be878 ff15c0114000             call dword ptr [0x4011c0]
010be87e 8b0d3c871801             mov ecx, dword ptr [0x118873c]
010be884 8bd0                     mov edx, eax
010be886 83c120                   add ecx, 0x20
010be889 ff1518104000             call dword ptr [0x401018]
010be88f 8d8decfeffff             lea ecx, [ebp - 0x114]
010be895 ff1524104000             call dword ptr [0x401024]
010be89b 8b5528                   mov edx, dword ptr [ebp + 0x28]
010be89e 8d8d7cfeffff             lea ecx, [ebp - 0x184]
010be8a4 89bd94feffff             mov dword ptr [ebp - 0x16c], edi
010be8aa 89bd8cfeffff             mov dword ptr [ebp - 0x174], edi
010be8b0 89bd74feffff             mov dword ptr [ebp - 0x18c], edi
010be8b6 89bd6cfeffff             mov dword ptr [ebp - 0x194], edi
010be8bc ffd6                     call esi
010be8be 50                       push eax
010be8bf 8d958cfeffff             lea edx, [ebp - 0x174]
010be8c5 8d850cffffff             lea eax, [ebp - 0xf4]
010be8cb 52                       push edx
010be8cc 50                       push eax
010be8cd ffd3                     call ebx
010be8cf 8b552c                   mov edx, dword ptr [ebp + 0x2c]
010be8d2 50                       push eax
010be8d3 8d8d5cfeffff             lea ecx, [ebp - 0x1a4]
010be8d9 ffd6                     call esi
010be8db 50                       push eax
010be8dc 8d8d6cfeffff             lea ecx, [ebp - 0x194]
010be8e2 8d95fcfeffff             lea edx, [ebp - 0x104]
010be8e8 51                       push ecx
010be8e9 52                       push edx
010be8ea ffd3                     call ebx
010be8ec 50                       push eax
010be8ed 8d85ecfeffff             lea eax, [ebp - 0x114]
010be8f3 50                       push eax
010be8f4 ff1570124000             call dword ptr [0x401270]
010be8fa 50                       push eax
010be8fb ff154c124000             call dword ptr [0x40124c]
010be901 d9fa                     fsqrt 
010be903 8b0d20871801             mov ecx, dword ptr [0x1188720]
010be909 8d954cfeffff             lea edx, [ebp - 0x1b4]
010be90f 83c120                   add ecx, 0x20
010be912 c7854cfeffff05000000     mov dword ptr [ebp - 0x1b4], 5
010be91c dd0550144000             fld qword ptr [0x401450]
010be922 d9fa                     fsqrt 
010be924 d8c9                     fmul st(1)
010be926 833d0070180100           cmp dword ptr [0x1187000], 0
010be92d 7508                     jne 0x10be937
010be92f dc35b0134000             fdiv qword ptr [0x4013b0]
010be935 eb11                     jmp 0x10be948
010be937 ff35b4134000             push dword ptr [0x4013b4]
010be93d ff35b0134000             push dword ptr [0x4013b0]
010be943 e85c8835ff               call 0x4171a4
010be948 dd9d54feffff             fstp qword ptr [ebp - 0x1ac]
010be94e ddd8                     fstp st(0)
010be950 ff1518104000             call dword ptr [0x401018]
010be956 8d8decfeffff             lea ecx, [ebp - 0x114]
010be95c ff1524104000             call dword ptr [0x401024]
010be962 9b                       wait 
010be963 68b8fc0b01               push 0x10bfcb8
010be968 e9e2120000               jmp 0x10bfc4f
010be96d 8b950cfeffff             mov edx, dword ptr [ebp - 0x1f4]
010be973 52                       push edx
010be974 687c854500               push 0x45857c
010be979 ff1544114000             call dword ptr [0x401144]
010be97f 85c0                     test eax, eax
010be981 7553                     jne 0x10be9d6
010be983 68bc791801               push 0x11879bc
010be988 68cc791801               push 0x11879cc
010be98d ff1550114000             call dword ptr [0x401150]
010be993 6685c0                   test ax, ax
010be996 7424                     je 0x10be9bc
010be998 8b452c                   mov eax, dword ptr [ebp + 0x2c]
010be99b 8b4d28                   mov ecx, dword ptr [ebp + 0x28]
010be99e 8b5524                   mov edx, dword ptr [ebp + 0x24]
010be9a1 50                       push eax
010be9a2 8b4520                   mov eax, dword ptr [ebp + 0x20]
010be9a5 51                       push ecx
010be9a6 52                       push edx
010be9a7 50                       push eax
010be9a8 68f0741801               push 0x11874f0
010be9ad 68bc791801               push 0x11879bc
010be9b2 e859e00300               call 0x10fca10
010be9b7 e9dffdffff               jmp 0x10be79b
010be9bc 8b4d2c                   mov ecx, dword ptr [ebp + 0x2c]
010be9bf 8b5528                   mov edx, dword ptr [ebp + 0x28]
010be9c2 8b4524                   mov eax, dword ptr [ebp + 0x24]
010be9c5 51                       push ecx
010be9c6 8b4d20                   mov ecx, dword ptr [ebp + 0x20]
010be9c9 52                       push edx
010be9ca 50                       push eax
010be9cb 51                       push ecx
010be9cc e8cf890100               call 0x10d73a0
010be9d1 e9c5fdffff               jmp 0x10be79b
010be9d6 8b950cfeffff             mov edx, dword ptr [ebp - 0x1f4]
010be9dc 52                       push edx
010be9dd 6804874500               push 0x458704
010be9e2 ff1544114000             call dword ptr [0x401144]
010be9e8 85c0                     test eax, eax
010be9ea 0f84c10f0000             je 0x10bf9b1
010be9f0 8b850cfeffff             mov eax, dword ptr [ebp - 0x1f4]
010be9f6 50                       push eax
010be9f7 6894834500               push 0x458394
010be9fc ff1544114000             call dword ptr [0x401144]
010bea02 85c0                     test eax, eax
010bea04 0f84a70f0000             je 0x10bf9b1
010bea0a 8b8d0cfeffff             mov ecx, dword ptr [ebp - 0x1f4]
010bea10 51                       push ecx
010bea11 68a0834500               push 0x4583a0
010bea16 ff1544114000             call dword ptr [0x401144]
010bea1c 85c0                     test eax, eax
010bea1e 0f848d0f0000             je 0x10bf9b1
010bea24 8b950cfeffff             mov edx, dword ptr [ebp - 0x1f4]
010bea2a 52                       push edx
010bea2b 68ac834500               push 0x4583ac
010bea30 ff1544114000             call dword ptr [0x401144]
010bea36 85c0                     test eax, eax
010bea38 0f84730f0000             je 0x10bf9b1
010bea3e 66833d1484180100         cmp word ptr [0x1188414], 0
010bea46 7530                     jne 0x10bea78
010bea48 66833d1684180100         cmp word ptr [0x1188416], 0
010bea50 7526                     jne 0x10bea78
010bea52 66833d1084180100         cmp word ptr [0x1188410], 0
010bea5a 7513                     jne 0x10bea6f
010bea5c 66833d1284180100         cmp word ptr [0x1188412], 0
010bea64 7509                     jne 0x10bea6f
010bea66 c745c410000000           mov dword ptr [ebp - 0x3c], 0x10
010bea6d eb10                     jmp 0x10bea7f
010bea6f c745c40c000000           mov dword ptr [ebp - 0x3c], 0xc
010bea76 eb07                     jmp 0x10bea7f
010bea78 c745c408000000           mov dword ptr [ebp - 0x3c], 8
010bea7f c745d804000000           mov dword ptr [ebp - 0x28], 4
010bea86 8b45c4                   mov eax, dword ptr [ebp - 0x3c]
010bea89 8b4dd8                   mov ecx, dword ptr [ebp - 0x28]
010bea8c 3bc8                     cmp ecx, eax
010bea8e 0f8f1b010000             jg 0x10bebaf
010bea94 a1b4901801               mov eax, dword ptr [0x11890b4]
010bea99 85c0                     test eax, eax
010bea9b 7515                     jne 0x10beab2
010bea9d 68b4901801               push 0x11890b4
010beaa2 687c044300               push 0x43047c
010beaa7 ff1518124000             call dword ptr [0x401218]
010beaad a1b4901801               mov eax, dword ptr [0x11890b4]
010beab2 8b08                     mov ecx, dword ptr [eax]
010beab4 50                       push eax
010beab5 ff9134030000             call dword ptr [ecx + 0x334]
010beabb 8d9520ffffff             lea edx, [ebp - 0xe0]
010beac1 50                       push eax
010beac2 52                       push edx
010beac3 ff15e4104000             call dword ptr [0x4010e4]
010beac9 8b08                     mov ecx, dword ptr [eax]
010beacb 8d951cffffff             lea edx, [ebp - 0xe4]
010bead1 52                       push edx
010bead2 8b55d8                   mov edx, dword ptr [ebp - 0x28]
010bead5 52                       push edx
010bead6 50                       push eax
010bead7 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010beadd ff5140                   call dword ptr [ecx + 0x40]
010beae0 85c0                     test eax, eax
010beae2 dbe2                     fnclex 
010beae4 7d15                     jge 0x10beafb
010beae6 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010beaec 6a40                     push 0x40
010beaee 6868214500               push 0x452168
010beaf3 51                       push ecx
010beaf4 50                       push eax
010beaf5 ff15a0104000             call dword ptr [0x4010a0]
010beafb 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010beb01 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010beb07 51                       push ecx
010beb08 50                       push eax
010beb09 8b10                     mov edx, dword ptr [eax]
010beb0b 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010beb11 ff92a0000000             call dword ptr [edx + 0xa0]
010beb17 85c0                     test eax, eax
010beb19 dbe2                     fnclex 
010beb1b 7d18                     jge 0x10beb35
010beb1d 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010beb23 68a0000000               push 0xa0
010beb28 68dc324500               push 0x4532dc
010beb2d 52                       push edx
010beb2e 50                       push eax
010beb2f ff15a0104000             call dword ptr [0x4010a0]
010beb35 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010beb3b 50                       push eax
010beb3c ff1514124000             call dword ptr [0x401214]
010beb42 dc1d78144000             fcomp qword ptr [0x401478]
010beb48 c785d8fdffff01000000     mov dword ptr [ebp - 0x228], 1
010beb52 dfe0                     fnstsw ax
010beb54 f6c440                   test ah, 0x40
010beb57 740a                     je 0x10beb63
010beb59 c785d8fdffff00000000     mov dword ptr [ebp - 0x228], 0
010beb63 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010beb69 ff15ec124000             call dword ptr [0x4012ec]
010beb6f 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010beb75 8d9520ffffff             lea edx, [ebp - 0xe0]
010beb7b 51                       push ecx
010beb7c 52                       push edx
010beb7d 57                       push edi
010beb7e ff1560104000             call dword ptr [0x401060]
010beb84 8b85d8fdffff             mov eax, dword ptr [ebp - 0x228]
010beb8a 83c40c                   add esp, 0xc
010beb8d f7d8                     neg eax
010beb8f 6685c0                   test ax, ax
010beb92 7409                     je 0x10beb9d
010beb94 8b45d8                   mov eax, dword ptr [ebp - 0x28]
010beb97 898568ffffff             mov dword ptr [ebp - 0x98], eax
010beb9d 8b4dd8                   mov ecx, dword ptr [ebp - 0x28]
010beba0 b804000000               mov eax, 4
010beba5 03c8                     add ecx, eax
010beba7 894dd8                   mov dword ptr [ebp - 0x28], ecx
010bebaa e9d7feffff               jmp 0x10bea86
010bebaf 66833d1884180100         cmp word ptr [0x1188418], 0
010bebb7 c745dc00000000           mov dword ptr [ebp - 0x24], 0
010bebbe 0f853a050000             jne 0x10bf0fe
010bebc4 66833d1a84180100         cmp word ptr [0x118841a], 0
010bebcc 0f852c050000             jne 0x10bf0fe
010bebd2 66833d1c84180100         cmp word ptr [0x118841c], 0
010bebda 0f851e050000             jne 0x10bf0fe
010bebe0 66833d1284180100         cmp word ptr [0x1188412], 0
010bebe8 0f8510050000             jne 0x10bf0fe
010bebee 66833d1484180100         cmp word ptr [0x1188414], 0
010bebf6 0f850c050000             jne 0x10bf108
010bebfc 66833d1684180100         cmp word ptr [0x1188416], 0
010bec04 0f85f4040000             jne 0x10bf0fe
010bec0a 66837dbc00               cmp word ptr [ebp - 0x44], 0
010bec0f a1b4901801               mov eax, dword ptr [0x11890b4]
010bec14 0f848c020000             je 0x10beea6
010bec1a 85c0                     test eax, eax
010bec1c 7515                     jne 0x10bec33
010bec1e 68b4901801               push 0x11890b4
010bec23 687c044300               push 0x43047c
010bec28 ff1518124000             call dword ptr [0x401218]
010bec2e a1b4901801               mov eax, dword ptr [0x11890b4]
010bec33 8b08                     mov ecx, dword ptr [eax]
010bec35 50                       push eax
010bec36 ff9134030000             call dword ptr [ecx + 0x334]
010bec3c 8d9520ffffff             lea edx, [ebp - 0xe0]
010bec42 50                       push eax
010bec43 52                       push edx
010bec44 ff15e4104000             call dword ptr [0x4010e4]
010bec4a 8b08                     mov ecx, dword ptr [eax]
010bec4c 8d951cffffff             lea edx, [ebp - 0xe4]
010bec52 52                       push edx
010bec53 6a04                     push 4
010bec55 50                       push eax
010bec56 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bec5c ff5140                   call dword ptr [ecx + 0x40]
010bec5f 85c0                     test eax, eax
010bec61 dbe2                     fnclex 
010bec63 7d15                     jge 0x10bec7a
010bec65 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bec6b 6a40                     push 0x40
010bec6d 6868214500               push 0x452168
010bec72 51                       push ecx
010bec73 50                       push eax
010bec74 ff15a0104000             call dword ptr [0x4010a0]
010bec7a 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bec80 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bec86 51                       push ecx
010bec87 50                       push eax
010bec88 8b10                     mov edx, dword ptr [eax]
010bec8a 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bec90 ff92a0000000             call dword ptr [edx + 0xa0]
010bec96 85c0                     test eax, eax
010bec98 dbe2                     fnclex 
010bec9a 7d18                     jge 0x10becb4
010bec9c 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010beca2 68a0000000               push 0xa0
010beca7 68dc324500               push 0x4532dc
010becac 52                       push edx
010becad 50                       push eax
010becae ff15a0104000             call dword ptr [0x4010a0]
010becb4 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010becba 50                       push eax
010becbb ff1514124000             call dword ptr [0x401214]
010becc1 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010becc7 8d958cfeffff             lea edx, [ebp - 0x174]
010beccd 8d8d28ffffff             lea ecx, [ebp - 0xd8]
010becd3 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010becdd ff1518104000             call dword ptr [0x401018]
010bece3 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bece9 ff15ec124000             call dword ptr [0x4012ec]
010becef 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010becf5 8d9520ffffff             lea edx, [ebp - 0xe0]
010becfb 51                       push ecx
010becfc 52                       push edx
010becfd 57                       push edi
010becfe ff1560104000             call dword ptr [0x401060]
010bed04 83c40c                   add esp, 0xc
010bed07 c745dc04000000           mov dword ptr [ebp - 0x24], 4
010bed0e c745d808000000           mov dword ptr [ebp - 0x28], 8
010bed15 8b8568ffffff             mov eax, dword ptr [ebp - 0x98]
010bed1b 8b4dd8                   mov ecx, dword ptr [ebp - 0x28]
010bed1e 3bc8                     cmp ecx, eax
010bed20 0f8f37010000             jg 0x10bee5d
010bed26 a1b4901801               mov eax, dword ptr [0x11890b4]
010bed2b 85c0                     test eax, eax
010bed2d 7515                     jne 0x10bed44
010bed2f 68b4901801               push 0x11890b4
010bed34 687c044300               push 0x43047c
010bed39 ff1518124000             call dword ptr [0x401218]
010bed3f a1b4901801               mov eax, dword ptr [0x11890b4]
010bed44 8b08                     mov ecx, dword ptr [eax]
010bed46 50                       push eax
010bed47 ff9134030000             call dword ptr [ecx + 0x334]
010bed4d 8d9520ffffff             lea edx, [ebp - 0xe0]
010bed53 50                       push eax
010bed54 52                       push edx
010bed55 ff15e4104000             call dword ptr [0x4010e4]
010bed5b 8b08                     mov ecx, dword ptr [eax]
010bed5d 8d951cffffff             lea edx, [ebp - 0xe4]
010bed63 52                       push edx
010bed64 8b55d8                   mov edx, dword ptr [ebp - 0x28]
010bed67 52                       push edx
010bed68 50                       push eax
010bed69 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bed6f ff5140                   call dword ptr [ecx + 0x40]
010bed72 85c0                     test eax, eax
010bed74 dbe2                     fnclex 
010bed76 7d15                     jge 0x10bed8d
010bed78 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bed7e 6a40                     push 0x40
010bed80 6868214500               push 0x452168
010bed85 51                       push ecx
010bed86 50                       push eax
010bed87 ff15a0104000             call dword ptr [0x4010a0]
010bed8d 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bed93 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bed99 51                       push ecx
010bed9a 50                       push eax
010bed9b 8b10                     mov edx, dword ptr [eax]
010bed9d 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010beda3 ff92a0000000             call dword ptr [edx + 0xa0]
010beda9 85c0                     test eax, eax
010bedab dbe2                     fnclex 
010bedad 7d18                     jge 0x10bedc7
010bedaf 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bedb5 68a0000000               push 0xa0
010bedba 68dc324500               push 0x4532dc
010bedbf 52                       push edx
010bedc0 50                       push eax
010bedc1 ff15a0104000             call dword ptr [0x4010a0]
010bedc7 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bedcd 50                       push eax
010bedce ff1514124000             call dword ptr [0x401214]
010bedd4 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bedda 8d958cfeffff             lea edx, [ebp - 0x174]
010bede0 8d8d58ffffff             lea ecx, [ebp - 0xa8]
010bede6 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bedf0 ff1518104000             call dword ptr [0x401018]
010bedf6 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bedfc ff15ec124000             call dword ptr [0x4012ec]
010bee02 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bee08 8d9520ffffff             lea edx, [ebp - 0xe0]
010bee0e 51                       push ecx
010bee0f 52                       push edx
010bee10 57                       push edi
010bee11 ff1560104000             call dword ptr [0x401060]
010bee17 83c40c                   add esp, 0xc
010bee1a 8d8558ffffff             lea eax, [ebp - 0xa8]
010bee20 8d8d28ffffff             lea ecx, [ebp - 0xd8]
010bee26 50                       push eax
010bee27 51                       push ecx
010bee28 ff150c114000             call dword ptr [0x40110c]
010bee2e 6685c0                   test ax, ax
010bee31 7418                     je 0x10bee4b
010bee33 8d9558ffffff             lea edx, [ebp - 0xa8]
010bee39 8d8d28ffffff             lea ecx, [ebp - 0xd8]
010bee3f ff158c124000             call dword ptr [0x40128c]
010bee45 8b55d8                   mov edx, dword ptr [ebp - 0x28]
010bee48 8955dc                   mov dword ptr [ebp - 0x24], edx
010bee4b 8b4dd8                   mov ecx, dword ptr [ebp - 0x28]
010bee4e b804000000               mov eax, 4
010bee53 03c8                     add ecx, eax
010bee55 894dd8                   mov dword ptr [ebp - 0x28], ecx
010bee58 e9b8feffff               jmp 0x10bed15
010bee5d 83f804                   cmp eax, 4
010bee60 750f                     jne 0x10bee71
010bee62 c7050072180101000000     mov dword ptr [0x1187200], 1
010bee6c e9a1020000               jmp 0x10bf112
010bee71 db45dc                   fild dword ptr [ebp - 0x24]
010bee74 833d0070180100           cmp dword ptr [0x1187000], 0
010bee7b 7508                     jne 0x10bee85
010bee7d dc35a8154000             fdiv qword ptr [0x4015a8]
010bee83 eb11                     jmp 0x10bee96
010bee85 ff35ac154000             push dword ptr [0x4015ac]
010bee8b ff35a8154000             push dword ptr [0x4015a8]
010bee91 e80e8335ff               call 0x4171a4
010bee96 ff1588124000             call dword ptr [0x401288]
010bee9c a300721801               mov dword ptr [0x1187200], eax
010beea1 e96c020000               jmp 0x10bf112
010beea6 85c0                     test eax, eax
010beea8 7515                     jne 0x10beebf
010beeaa 68b4901801               push 0x11890b4
010beeaf 687c044300               push 0x43047c
010beeb4 ff1518124000             call dword ptr [0x401218]
010beeba a1b4901801               mov eax, dword ptr [0x11890b4]
010beebf 8b08                     mov ecx, dword ptr [eax]
010beec1 50                       push eax
010beec2 ff9134030000             call dword ptr [ecx + 0x334]
010beec8 8d9520ffffff             lea edx, [ebp - 0xe0]
010beece 50                       push eax
010beecf 52                       push edx
010beed0 ff15e4104000             call dword ptr [0x4010e4]
010beed6 8b08                     mov ecx, dword ptr [eax]
010beed8 8d951cffffff             lea edx, [ebp - 0xe4]
010beede 52                       push edx
010beedf 6a08                     push 8
010beee1 50                       push eax
010beee2 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010beee8 ff5140                   call dword ptr [ecx + 0x40]
010beeeb 85c0                     test eax, eax
010beeed dbe2                     fnclex 
010beeef 7d15                     jge 0x10bef06
010beef1 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010beef7 6a40                     push 0x40
010beef9 6868214500               push 0x452168
010beefe 51                       push ecx
010beeff 50                       push eax
010bef00 ff15a0104000             call dword ptr [0x4010a0]
010bef06 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bef0c 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bef12 51                       push ecx
010bef13 50                       push eax
010bef14 8b10                     mov edx, dword ptr [eax]
010bef16 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bef1c ff92a0000000             call dword ptr [edx + 0xa0]
010bef22 85c0                     test eax, eax
010bef24 dbe2                     fnclex 
010bef26 7d18                     jge 0x10bef40
010bef28 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bef2e 68a0000000               push 0xa0
010bef33 68dc324500               push 0x4532dc
010bef38 52                       push edx
010bef39 50                       push eax
010bef3a ff15a0104000             call dword ptr [0x4010a0]
010bef40 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bef46 50                       push eax
010bef47 ff1514124000             call dword ptr [0x401214]
010bef4d dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bef53 8d958cfeffff             lea edx, [ebp - 0x174]
010bef59 8d8d28ffffff             lea ecx, [ebp - 0xd8]
010bef5f c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bef69 ff1518104000             call dword ptr [0x401018]
010bef6f 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bef75 ff15ec124000             call dword ptr [0x4012ec]
010bef7b 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bef81 8d9520ffffff             lea edx, [ebp - 0xe0]
010bef87 51                       push ecx
010bef88 52                       push edx
010bef89 57                       push edi
010bef8a ff1560104000             call dword ptr [0x401060]
010bef90 83c40c                   add esp, 0xc
010bef93 c745dc08000000           mov dword ptr [ebp - 0x24], 8
010bef9a c745d80c000000           mov dword ptr [ebp - 0x28], 0xc
010befa1 8b8568ffffff             mov eax, dword ptr [ebp - 0x98]
010befa7 8b4dd8                   mov ecx, dword ptr [ebp - 0x28]
010befaa 3bc8                     cmp ecx, eax
010befac 0f8f37010000             jg 0x10bf0e9
010befb2 a1b4901801               mov eax, dword ptr [0x11890b4]
010befb7 85c0                     test eax, eax
010befb9 7515                     jne 0x10befd0
010befbb 68b4901801               push 0x11890b4
010befc0 687c044300               push 0x43047c
010befc5 ff1518124000             call dword ptr [0x401218]
010befcb a1b4901801               mov eax, dword ptr [0x11890b4]
010befd0 8b08                     mov ecx, dword ptr [eax]
010befd2 50                       push eax
010befd3 ff9134030000             call dword ptr [ecx + 0x334]
010befd9 8d9520ffffff             lea edx, [ebp - 0xe0]
010befdf 50                       push eax
010befe0 52                       push edx
010befe1 ff15e4104000             call dword ptr [0x4010e4]
010befe7 8b08                     mov ecx, dword ptr [eax]
010befe9 8d951cffffff             lea edx, [ebp - 0xe4]
010befef 52                       push edx
010beff0 8b55d8                   mov edx, dword ptr [ebp - 0x28]
010beff3 52                       push edx
010beff4 50                       push eax
010beff5 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010beffb ff5140                   call dword ptr [ecx + 0x40]
010beffe 85c0                     test eax, eax
010bf000 dbe2                     fnclex 
010bf002 7d15                     jge 0x10bf019
010bf004 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bf00a 6a40                     push 0x40
010bf00c 6868214500               push 0x452168
010bf011 51                       push ecx
010bf012 50                       push eax
010bf013 ff15a0104000             call dword ptr [0x4010a0]
010bf019 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bf01f 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bf025 51                       push ecx
010bf026 50                       push eax
010bf027 8b10                     mov edx, dword ptr [eax]
010bf029 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bf02f ff92a0000000             call dword ptr [edx + 0xa0]
010bf035 85c0                     test eax, eax
010bf037 dbe2                     fnclex 
010bf039 7d18                     jge 0x10bf053
010bf03b 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bf041 68a0000000               push 0xa0
010bf046 68dc324500               push 0x4532dc
010bf04b 52                       push edx
010bf04c 50                       push eax
010bf04d ff15a0104000             call dword ptr [0x4010a0]
010bf053 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bf059 50                       push eax
010bf05a ff1514124000             call dword ptr [0x401214]
010bf060 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bf066 8d958cfeffff             lea edx, [ebp - 0x174]
010bf06c 8d8d58ffffff             lea ecx, [ebp - 0xa8]
010bf072 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bf07c ff1518104000             call dword ptr [0x401018]
010bf082 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bf088 ff15ec124000             call dword ptr [0x4012ec]
010bf08e 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bf094 8d9520ffffff             lea edx, [ebp - 0xe0]
010bf09a 51                       push ecx
010bf09b 52                       push edx
010bf09c 57                       push edi
010bf09d ff1560104000             call dword ptr [0x401060]
010bf0a3 83c40c                   add esp, 0xc
010bf0a6 8d8558ffffff             lea eax, [ebp - 0xa8]
010bf0ac 8d8d28ffffff             lea ecx, [ebp - 0xd8]
010bf0b2 50                       push eax
010bf0b3 51                       push ecx
010bf0b4 ff150c114000             call dword ptr [0x40110c]
010bf0ba 6685c0                   test ax, ax
010bf0bd 7418                     je 0x10bf0d7
010bf0bf 8d9558ffffff             lea edx, [ebp - 0xa8]
010bf0c5 8d8d28ffffff             lea ecx, [ebp - 0xd8]
010bf0cb ff158c124000             call dword ptr [0x40128c]
010bf0d1 8b55d8                   mov edx, dword ptr [ebp - 0x28]
010bf0d4 8955dc                   mov dword ptr [ebp - 0x24], edx
010bf0d7 8b4dd8                   mov ecx, dword ptr [ebp - 0x28]
010bf0da b804000000               mov eax, 4
010bf0df 03c8                     add ecx, eax
010bf0e1 894dd8                   mov dword ptr [ebp - 0x28], ecx
010bf0e4 e9b8feffff               jmp 0x10befa1
010bf0e9 83f804                   cmp eax, 4
010bf0ec 0f857ffdffff             jne 0x10bee71
010bf0f2 c7050072180100000000     mov dword ptr [0x1187200], 0
010bf0fc eb14                     jmp 0x10bf112
010bf0fe 66833d1484180100         cmp word ptr [0x1188414], 0
010bf106 740a                     je 0x10bf112
010bf108 c7050072180104000000     mov dword ptr [0x1187200], 4
010bf112 66833d1a84180100         cmp word ptr [0x118841a], 0
010bf11a 7407                     je 0x10bf123
010bf11c b80c000000               mov eax, 0xc
010bf121 eb43                     jmp 0x10bf166
010bf123 66833d1c84180100         cmp word ptr [0x118841c], 0
010bf12b 7407                     je 0x10bf134
010bf12d b810000000               mov eax, 0x10
010bf132 eb32                     jmp 0x10bf166
010bf134 66833d1884180100         cmp word ptr [0x1188418], 0
010bf13c 7523                     jne 0x10bf161
010bf13e 66833d1284180100         cmp word ptr [0x1188412], 0
010bf146 7519                     jne 0x10bf161
010bf148 66833d1484180100         cmp word ptr [0x1188414], 0
010bf150 750f                     jne 0x10bf161
010bf152 66833d1684180100         cmp word ptr [0x1188416], 0
010bf15a b804000000               mov eax, 4
010bf15f 7405                     je 0x10bf166
010bf161 b808000000               mov eax, 8
010bf166 c785ecfdffff04000000     mov dword ptr [ebp - 0x214], 4
010bf170 8b8d68ffffff             mov ecx, dword ptr [ebp - 0x98]
010bf176 8945d8                   mov dword ptr [ebp - 0x28], eax
010bf179 3bc1                     cmp eax, ecx
010bf17b 0f8f5e060000             jg 0x10bf7df
010bf181 a1b4901801               mov eax, dword ptr [0x11890b4]
010bf186 85c0                     test eax, eax
010bf188 7515                     jne 0x10bf19f
010bf18a 68b4901801               push 0x11890b4
010bf18f 687c044300               push 0x43047c
010bf194 ff1518124000             call dword ptr [0x401218]
010bf19a a1b4901801               mov eax, dword ptr [0x11890b4]
010bf19f 8b08                     mov ecx, dword ptr [eax]
010bf1a1 50                       push eax
010bf1a2 ff9134030000             call dword ptr [ecx + 0x334]
010bf1a8 8d9520ffffff             lea edx, [ebp - 0xe0]
010bf1ae 50                       push eax
010bf1af 52                       push edx
010bf1b0 ff15e4104000             call dword ptr [0x4010e4]
010bf1b6 8b08                     mov ecx, dword ptr [eax]
010bf1b8 8d951cffffff             lea edx, [ebp - 0xe4]
010bf1be 52                       push edx
010bf1bf 8b55d8                   mov edx, dword ptr [ebp - 0x28]
010bf1c2 52                       push edx
010bf1c3 50                       push eax
010bf1c4 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bf1ca ff5140                   call dword ptr [ecx + 0x40]
010bf1cd 85c0                     test eax, eax
010bf1cf dbe2                     fnclex 
010bf1d1 7d15                     jge 0x10bf1e8
010bf1d3 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bf1d9 6a40                     push 0x40
010bf1db 6868214500               push 0x452168
010bf1e0 51                       push ecx
010bf1e1 50                       push eax
010bf1e2 ff15a0104000             call dword ptr [0x4010a0]
010bf1e8 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bf1ee 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bf1f4 51                       push ecx
010bf1f5 50                       push eax
010bf1f6 8b10                     mov edx, dword ptr [eax]
010bf1f8 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bf1fe ff92a0000000             call dword ptr [edx + 0xa0]
010bf204 85c0                     test eax, eax
010bf206 dbe2                     fnclex 
010bf208 7d18                     jge 0x10bf222
010bf20a 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bf210 68a0000000               push 0xa0
010bf215 68dc324500               push 0x4532dc
010bf21a 52                       push edx
010bf21b 50                       push eax
010bf21c ff15a0104000             call dword ptr [0x4010a0]
010bf222 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bf228 50                       push eax
010bf229 ff1514124000             call dword ptr [0x401214]
010bf22f dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bf235 8d958cfeffff             lea edx, [ebp - 0x174]
010bf23b 8d8d58ffffff             lea ecx, [ebp - 0xa8]
010bf241 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bf24b ff1518104000             call dword ptr [0x401018]
010bf251 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bf257 ff15ec124000             call dword ptr [0x4012ec]
010bf25d 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bf263 8d9520ffffff             lea edx, [ebp - 0xe0]
010bf269 51                       push ecx
010bf26a 52                       push edx
010bf26b 57                       push edi
010bf26c ff1560104000             call dword ptr [0x401060]
010bf272 a1b4901801               mov eax, dword ptr [0x11890b4]
010bf277 83c40c                   add esp, 0xc
010bf27a 85c0                     test eax, eax
010bf27c 7515                     jne 0x10bf293
010bf27e 68b4901801               push 0x11890b4
010bf283 687c044300               push 0x43047c
010bf288 ff1518124000             call dword ptr [0x401218]
010bf28e a1b4901801               mov eax, dword ptr [0x11890b4]
010bf293 8b08                     mov ecx, dword ptr [eax]
010bf295 50                       push eax
010bf296 ff9134030000             call dword ptr [ecx + 0x334]
010bf29c 8d9520ffffff             lea edx, [ebp - 0xe0]
010bf2a2 50                       push eax
010bf2a3 52                       push edx
010bf2a4 ff15e4104000             call dword ptr [0x4010e4]
010bf2aa 8b08                     mov ecx, dword ptr [eax]
010bf2ac 8d951cffffff             lea edx, [ebp - 0xe4]
010bf2b2 52                       push edx
010bf2b3 8b55d8                   mov edx, dword ptr [ebp - 0x28]
010bf2b6 42                       inc edx
010bf2b7 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bf2bd 52                       push edx
010bf2be 50                       push eax
010bf2bf ff5140                   call dword ptr [ecx + 0x40]
010bf2c2 85c0                     test eax, eax
010bf2c4 dbe2                     fnclex 
010bf2c6 7d15                     jge 0x10bf2dd
010bf2c8 8b8d20feffff             mov ecx, dword ptr [ebp - 0x1e0]
010bf2ce 6a40                     push 0x40
010bf2d0 6868214500               push 0x452168
010bf2d5 51                       push ecx
010bf2d6 50                       push eax
010bf2d7 ff15a0104000             call dword ptr [0x4010a0]
010bf2dd 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bf2e3 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bf2e9 51                       push ecx
010bf2ea 50                       push eax
010bf2eb 8b10                     mov edx, dword ptr [eax]
010bf2ed 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bf2f3 ff92a0000000             call dword ptr [edx + 0xa0]
010bf2f9 85c0                     test eax, eax
010bf2fb dbe2                     fnclex 
010bf2fd 7d18                     jge 0x10bf317
010bf2ff 8b9518feffff             mov edx, dword ptr [ebp - 0x1e8]
010bf305 68a0000000               push 0xa0
010bf30a 68dc324500               push 0x4532dc
010bf30f 52                       push edx
010bf310 50                       push eax
010bf311 ff15a0104000             call dword ptr [0x4010a0]
010bf317 8b8524ffffff             mov eax, dword ptr [ebp - 0xdc]
010bf31d 50                       push eax
010bf31e ff1514124000             call dword ptr [0x401214]
010bf324 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bf32a 8d958cfeffff             lea edx, [ebp - 0x174]
010bf330 8d8d48ffffff             lea ecx, [ebp - 0xb8]
010bf336 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bf340 ff1518104000             call dword ptr [0x401018]
010bf346 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bf34c ff15ec124000             call dword ptr [0x4012ec]
010bf352 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bf358 8d9520ffffff             lea edx, [ebp - 0xe0]
010bf35e 51                       push ecx
010bf35f 52                       push edx
010bf360 57                       push edi
010bf361 ff1560104000             call dword ptr [0x401060]
010bf367 a1b4901801               mov eax, dword ptr [0x11890b4]
010bf36c 83c40c                   add esp, 0xc
010bf36f 85c0                     test eax, eax
010bf371 7515                     jne 0x10bf388
010bf373 68b4901801               push 0x11890b4
010bf378 687c044300               push 0x43047c
010bf37d ff1518124000             call dword ptr [0x401218]
010bf383 a1b4901801               mov eax, dword ptr [0x11890b4]
010bf388 8b08                     mov ecx, dword ptr [eax]
010bf38a 50                       push eax
010bf38b ff9134030000             call dword ptr [ecx + 0x334]
010bf391 8d9520ffffff             lea edx, [ebp - 0xe0]
010bf397 50                       push eax
010bf398 52                       push edx
010bf399 ff15e4104000             call dword ptr [0x4010e4]
010bf39f 8b4dd8                   mov ecx, dword ptr [ebp - 0x28]
010bf3a2 8b10                     mov edx, dword ptr [eax]
010bf3a4 83c102                   add ecx, 2
010bf3a7 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bf3ad 898dd4fdffff             mov dword ptr [ebp - 0x22c], ecx
010bf3b3 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bf3b9 51                       push ecx
010bf3ba 8b8dd4fdffff             mov ecx, dword ptr [ebp - 0x22c]
010bf3c0 51                       push ecx
010bf3c1 50                       push eax
010bf3c2 ff5240                   call dword ptr [edx + 0x40]
010bf3c5 85c0                     test eax, eax
010bf3c7 dbe2                     fnclex 
010bf3c9 7d15                     jge 0x10bf3e0
010bf3cb 8b9520feffff             mov edx, dword ptr [ebp - 0x1e0]
010bf3d1 6a40                     push 0x40
010bf3d3 6868214500               push 0x452168
010bf3d8 52                       push edx
010bf3d9 50                       push eax
010bf3da ff15a0104000             call dword ptr [0x4010a0]
010bf3e0 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bf3e6 8d9524ffffff             lea edx, [ebp - 0xdc]
010bf3ec 52                       push edx
010bf3ed 50                       push eax
010bf3ee 8b08                     mov ecx, dword ptr [eax]
010bf3f0 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bf3f6 ff91a0000000             call dword ptr [ecx + 0xa0]
010bf3fc 85c0                     test eax, eax
010bf3fe dbe2                     fnclex 
010bf400 7d18                     jge 0x10bf41a
010bf402 8b8d18feffff             mov ecx, dword ptr [ebp - 0x1e8]
010bf408 68a0000000               push 0xa0
010bf40d 68dc324500               push 0x4532dc
010bf412 51                       push ecx
010bf413 50                       push eax
010bf414 ff15a0104000             call dword ptr [0x4010a0]
010bf41a 8b9524ffffff             mov edx, dword ptr [ebp - 0xdc]
010bf420 52                       push edx
010bf421 ff1514124000             call dword ptr [0x401214]
010bf427 dd9d94feffff             fstp qword ptr [ebp - 0x16c]
010bf42d 8d958cfeffff             lea edx, [ebp - 0x174]
010bf433 8d4d8c                   lea ecx, [ebp - 0x74]
010bf436 c7858cfeffff05000000     mov dword ptr [ebp - 0x174], 5
010bf440 ff1518104000             call dword ptr [0x401018]
010bf446 8d8d24ffffff             lea ecx, [ebp - 0xdc]
010bf44c ff15ec124000             call dword ptr [0x4012ec]
010bf452 8d851cffffff             lea eax, [ebp - 0xe4]
010bf458 8d8d20ffffff             lea ecx, [ebp - 0xe0]
010bf45e 50                       push eax
010bf45f 51                       push ecx
010bf460 57                       push edi
010bf461 ff1560104000             call dword ptr [0x401060]
010bf467 a1b4901801               mov eax, dword ptr [0x11890b4]
010bf46c 83c40c                   add esp, 0xc
010bf46f 85c0                     test eax, eax
010bf471 7515                     jne 0x10bf488
010bf473 68b4901801               push 0x11890b4
010bf478 687c044300               push 0x43047c
010bf47d ff1518124000             call dword ptr [0x401218]
010bf483 a1b4901801               mov eax, dword ptr [0x11890b4]
010bf488 8b10                     mov edx, dword ptr [eax]
010bf48a 50                       push eax
010bf48b ff9248030000             call dword ptr [edx + 0x348]
010bf491 50                       push eax
010bf492 8d8520ffffff             lea eax, [ebp - 0xe0]
010bf498 50                       push eax
010bf499 ff15e4104000             call dword ptr [0x4010e4]
010bf49f 8b10                     mov edx, dword ptr [eax]
010bf4a1 8d8d1cffffff             lea ecx, [ebp - 0xe4]
010bf4a7 51                       push ecx
010bf4a8 8b4dd8                   mov ecx, dword ptr [ebp - 0x28]
010bf4ab 83c102                   add ecx, 2
010bf4ae 898520feffff             mov dword ptr [ebp - 0x1e0], eax
010bf4b4 51                       push ecx
010bf4b5 50                       push eax
010bf4b6 ff5240                   call dword ptr [edx + 0x40]
010bf4b9 85c0                     test eax, eax
010bf4bb dbe2                     fnclex 
010bf4bd 7d15                     jge 0x10bf4d4
010bf4bf 8b9520feffff             mov edx, dword ptr [ebp - 0x1e0]
010bf4c5 6a40                     push 0x40
010bf4c7 6868214500               push 0x452168
010bf4cc 52                       push edx
010bf4cd 50                       push eax
010bf4ce ff15a0104000             call dword ptr [0x4010a0]
010bf4d4 8b851cffffff             mov eax, dword ptr [ebp - 0xe4]
010bf4da 8d9524ffffff             lea edx, [ebp - 0xdc]
010bf4e0 52                       push edx
010bf4e1 50                       push eax
010bf4e2 8b08                     mov ecx, dword ptr [eax]
010bf4e4 898518feffff             mov dword ptr [ebp - 0x1e8], eax
010bf4ea ff5150                   call dword ptr [ecx + 0x50]
010bf4ed 85c0                     test eax, eax
