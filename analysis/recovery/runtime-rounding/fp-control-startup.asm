
analysis/initial/extracted/Msvbvm60.dll:     file format pei-i386


Disassembly of section .text:

73421ad8 <.text+0xad8>:
73421ad8:	53                   	push   ebx
73421ad9:	55                   	push   ebp
73421ada:	56                   	push   esi
73421adb:	8b 74 24 14          	mov    esi,DWORD PTR [esp+0x14]
73421adf:	85 f6                	test   esi,esi
73421ae1:	57                   	push   edi
73421ae2:	b8 01 00 00 00       	mov    eax,0x1
73421ae7:	75 0e                	jne    0x73421af7
73421ae9:	8b 0d 00 b0 52 73    	mov    ecx,DWORD PTR ds:0x7352b000
73421aef:	85 c9                	test   ecx,ecx
73421af1:	0f 84 b2 6a 04 00    	je     0x734685a9
73421af7:	8b 7c 24 1c          	mov    edi,DWORD PTR [esp+0x1c]
73421afb:	8b 5c 24 14          	mov    ebx,DWORD PTR [esp+0x14]
73421aff:	83 fe 01             	cmp    esi,0x1
73421b02:	74 2e                	je     0x73421b32
73421b04:	83 fe 02             	cmp    esi,0x2
73421b07:	74 29                	je     0x73421b32
73421b09:	57                   	push   edi
73421b0a:	56                   	push   esi
73421b0b:	53                   	push   ebx
73421b0c:	e8 16 16 00 00       	call   0x73423127
73421b11:	83 fe 01             	cmp    esi,0x1
73421b14:	8b e8                	mov    ebp,eax
73421b16:	75 08                	jne    0x73421b20
73421b18:	85 ed                	test   ebp,ebp
73421b1a:	0f 84 a5 6a 04 00    	je     0x734685c5
73421b20:	85 f6                	test   esi,esi
73421b22:	74 35                	je     0x73421b59
73421b24:	83 fe 03             	cmp    esi,0x3
73421b27:	74 30                	je     0x73421b59
73421b29:	5f                   	pop    edi
73421b2a:	8b c5                	mov    eax,ebp
73421b2c:	5e                   	pop    esi
73421b2d:	5d                   	pop    ebp
73421b2e:	5b                   	pop    ebx
73421b2f:	c2 0c 00             	ret    0xc
73421b32:	8b 0d 04 b0 52 73    	mov    ecx,DWORD PTR ds:0x7352b004
73421b38:	85 c9                	test   ecx,ecx
73421b3a:	0f 85 72 6a 04 00    	jne    0x734685b2
73421b40:	85 c0                	test   eax,eax
73421b42:	0f 84 74 6a 04 00    	je     0x734685bc
73421b48:	57                   	push   edi
73421b49:	56                   	push   esi
73421b4a:	53                   	push   ebx
73421b4b:	e8 2c 00 00 00       	call   0x73421b7c
73421b50:	85 c0                	test   eax,eax
73421b52:	75 b5                	jne    0x73421b09
73421b54:	e9 63 6a 04 00       	jmp    0x734685bc
73421b59:	57                   	push   edi
73421b5a:	56                   	push   esi
73421b5b:	53                   	push   ebx
73421b5c:	e8 1b 00 00 00       	call   0x73421b7c
73421b61:	85 c0                	test   eax,eax
73421b63:	0f 84 69 6a 04 00    	je     0x734685d2
73421b69:	85 ed                	test   ebp,ebp
73421b6b:	74 bc                	je     0x73421b29
73421b6d:	a1 04 b0 52 73       	mov    eax,ds:0x7352b004
73421b72:	85 c0                	test   eax,eax
73421b74:	0f 85 5f 6a 04 00    	jne    0x734685d9
73421b7a:	eb ad                	jmp    0x73421b29
73421b7c:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
73421b80:	83 f8 01             	cmp    eax,0x1
73421b83:	0f 85 e0 00 00 00    	jne    0x73421c69


analysis/initial/extracted/Msvbvm60.dll:     file format pei-i386


Disassembly of section .text:

73421c3d <.text+0xc3d>:
73421c3d:	e8 8b 05 00 00       	call   0x734221cd
73421c42:	e8 8e 06 00 00       	call   0x734222d5
73421c47:	e8 7c 07 00 00       	call   0x734223c8
73421c4c:	e8 c8 09 00 00       	call   0x73422619
73421c51:	e8 68 0b 00 00       	call   0x734227be
73421c56:	a1 00 b0 52 73       	mov    eax,ds:0x7352b000
73421c5b:	40                   	inc    eax
73421c5c:	a3 00 b0 52 73       	mov    ds:0x7352b000,eax
73421c61:	b8 01 00 00 00       	mov    eax,0x1
73421c66:	c2 0c 00             	ret    0xc


analysis/initial/extracted/Msvbvm60.dll:     file format pei-i386


Disassembly of section .text:

734227be <.text+0x17be>:
734227be:	a1 b4 d7 52 73       	mov    eax,ds:0x7352d7b4
734227c3:	85 c0                	test   eax,eax
734227c5:	74 02                	je     0x734227c9
734227c7:	ff d0                	call   eax
734227c9:	68 b0 d7 52 73       	push   0x7352d7b0
734227ce:	68 a4 d7 52 73       	push   0x7352d7a4
734227d3:	e8 ea 01 00 00       	call   0x734229c2
734227d8:	83 c4 08             	add    esp,0x8
734227db:	68 a0 d7 52 73       	push   0x7352d7a0
734227e0:	68 30 d6 52 73       	push   0x7352d630
734227e5:	e8 d8 01 00 00       	call   0x734229c2
734227ea:	83 c4 08             	add    esp,0x8
734227ed:	c3                   	ret
734227ee:	e8 12 00 00 00       	call   0x73422805
734227f3:	e8 45 00 00 00       	call   0x7342283d
734227f8:	a3 b8 d7 52 73       	mov    ds:0x7352d7b8,eax
734227fd:	e8 67 00 00 00       	call   0x73422869
73422802:	db e2                	fnclex
73422804:	c3                   	ret


analysis/initial/extracted/Msvbvm60.dll:     file format pei-i386


Disassembly of section .text:

73422869 <.text+0x1869>:
73422869:	68 00 00 03 00       	push   0x30000
7342286e:	68 00 00 01 00       	push   0x10000
73422873:	e8 04 00 00 00       	call   0x7342287c
73422878:	83 c4 08             	add    esp,0x8
7342287b:	c3                   	ret
7342287c:	8b 44 24 08          	mov    eax,DWORD PTR [esp+0x8]
73422880:	8b 4c 24 04          	mov    ecx,DWORD PTR [esp+0x4]
73422884:	25 ff ff f7 ff       	and    eax,0xfff7ffff
73422889:	50                   	push   eax
7342288a:	51                   	push   ecx
7342288b:	e8 04 00 00 00       	call   0x73422894
73422890:	83 c4 08             	add    esp,0x8
73422893:	c3                   	ret
73422894:	55                   	push   ebp
73422895:	8b ec                	mov    ebp,esp
73422897:	51                   	push   ecx
73422898:	56                   	push   esi
73422899:	9b d9 7d fc          	fstcw  WORD PTR [ebp-0x4]
7342289d:	8b 45 fc             	mov    eax,DWORD PTR [ebp-0x4]
734228a0:	50                   	push   eax
734228a1:	e8 29 00 00 00       	call   0x734228cf
734228a6:	8b 4d 0c             	mov    ecx,DWORD PTR [ebp+0xc]
734228a9:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
734228ac:	8b f1                	mov    esi,ecx
734228ae:	83 c4 04             	add    esp,0x4
734228b1:	f7 d1                	not    ecx
734228b3:	23 f2                	and    esi,edx
734228b5:	23 c8                	and    ecx,eax
734228b7:	0b f1                	or     esi,ecx
734228b9:	56                   	push   esi
734228ba:	e8 8d 00 00 00       	call   0x7342294c
734228bf:	83 c4 04             	add    esp,0x4
734228c2:	89 45 0c             	mov    DWORD PTR [ebp+0xc],eax
734228c5:	d9 6d 0c             	fldcw  WORD PTR [ebp+0xc]
734228c8:	8b c6                	mov    eax,esi
734228ca:	5e                   	pop    esi
734228cb:	8b e5                	mov    esp,ebp
734228cd:	5d                   	pop    ebp
734228ce:	c3                   	ret


analysis/initial/extracted/Msvbvm60.dll:     file format pei-i386


Disassembly of section .text:

7350ea34 <.text+0xeda34>:
7350ea34:	56                   	push   esi
7350ea35:	e8 c0 22 00 00       	call   0x73510cfa
7350ea3a:	8b 30                	mov    esi,DWORD PTR [eax]
7350ea3c:	db e3                	fninit
7350ea3e:	e8 26 3e f1 ff       	call   0x73422869
