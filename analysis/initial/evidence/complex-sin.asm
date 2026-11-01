
analysis/initial/extracted/Hornresp.exe:     file format pei-i386


Disassembly of section .text:

01117010 <.text+0xd16010>:
 1117010:	55                   	push   ebp
 1117011:	8b ec                	mov    ebp,esp
 1117013:	83 ec 08             	sub    esp,0x8
 1117016:	68 86 71 41 00       	push   0x417186
 111701b:	64 a1 00 00 00 00    	mov    eax,fs:0x0
 1117021:	50                   	push   eax
 1117022:	64 89 25 00 00 00 00 	mov    DWORD PTR fs:0x0,esp
 1117029:	83 ec 64             	sub    esp,0x64
 111702c:	53                   	push   ebx
 111702d:	56                   	push   esi
 111702e:	57                   	push   edi
 111702f:	89 65 f8             	mov    DWORD PTR [ebp-0x8],esp
 1117032:	c7 45 fc 70 6d 41 00 	mov    DWORD PTR [ebp-0x4],0x416d70
 1117039:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
 111703c:	8b 35 20 10 40 00    	mov    esi,DWORD PTR ds:0x401020
 1117042:	33 c0                	xor    eax,eax
 1117044:	8b d7                	mov    edx,edi
 1117046:	8d 4d c0             	lea    ecx,[ebp-0x40]
 1117049:	89 45 e0             	mov    DWORD PTR [ebp-0x20],eax
 111704c:	89 45 d0             	mov    DWORD PTR [ebp-0x30],eax
 111704f:	89 45 c0             	mov    DWORD PTR [ebp-0x40],eax
 1117052:	89 45 b0             	mov    DWORD PTR [ebp-0x50],eax
 1117055:	89 45 a0             	mov    DWORD PTR [ebp-0x60],eax
 1117058:	ff d6                	call   esi
 111705a:	50                   	push   eax
 111705b:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 1117061:	d9 ea                	fldl2e
 1117063:	8b d7                	mov    edx,edi
 1117065:	8d 4d b0             	lea    ecx,[ebp-0x50]
 1117068:	de c9                	fmulp  st(1),st
 111706a:	d9 c0                	fld    st(0)
 111706c:	d9 fc                	frndint
 111706e:	d9 c9                	fxch   st(1)
 1117070:	d8 e1                	fsub   st,st(1)
 1117072:	d9 f0                	f2xm1
 1117074:	d9 e8                	fld1
 1117076:	de c1                	faddp  st(1),st
 1117078:	d9 fd                	fscale
 111707a:	dd d9                	fstp   st(1)
 111707c:	dd 5d 98             	fstp   QWORD PTR [ebp-0x68]
 111707f:	ff d6                	call   esi
 1117081:	8b 1d c0 12 40 00    	mov    ebx,DWORD PTR ds:0x4012c0
 1117087:	50                   	push   eax
 1117088:	8d 45 e0             	lea    eax,[ebp-0x20]
 111708b:	50                   	push   eax
 111708c:	ff d3                	call   ebx
 111708e:	50                   	push   eax
 111708f:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 1117095:	d9 ea                	fldl2e
 1117097:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
 111709a:	8d 4d d0             	lea    ecx,[ebp-0x30]
 111709d:	de c9                	fmulp  st(1),st
 111709f:	d9 c0                	fld    st(0)
 11170a1:	d9 fc                	frndint
 11170a3:	d9 c9                	fxch   st(1)
 11170a5:	d8 e1                	fsub   st,st(1)
 11170a7:	d9 f0                	f2xm1
 11170a9:	d9 e8                	fld1
 11170ab:	de c1                	faddp  st(1),st
 11170ad:	d9 fd                	fscale
 11170af:	dd d9                	fstp   st(1)
 11170b1:	dd 5d 90             	fstp   QWORD PTR [ebp-0x70]
 11170b4:	ff d6                	call   esi
 11170b6:	50                   	push   eax
 11170b7:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 11170bd:	d9 fe                	fsin
 11170bf:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
 11170c2:	8d 55 a0             	lea    edx,[ebp-0x60]
 11170c5:	c7 45 a0 05 00 00 00 	mov    DWORD PTR [ebp-0x60],0x5
 11170cc:	dd 45 90             	fld    QWORD PTR [ebp-0x70]
 11170cf:	dc 45 98             	fadd   QWORD PTR [ebp-0x68]
 11170d2:	de c9                	fmulp  st(1),st
 11170d4:	83 3d 00 70 18 01 00 	cmp    DWORD PTR ds:0x1187000,0x0
 11170db:	75 08                	jne    0x11170e5
 11170dd:	dc 35 50 14 40 00    	fdiv   QWORD PTR ds:0x401450
 11170e3:	eb 11                	jmp    0x11170f6
 11170e5:	ff 35 54 14 40 00    	push   DWORD PTR ds:0x401454
 11170eb:	ff 35 50 14 40 00    	push   DWORD PTR ds:0x401450
 11170f1:	e8 ae 00 30 ff       	call   0x4171a4
 11170f6:	dd 5d a8             	fstp   QWORD PTR [ebp-0x58]
 11170f9:	ff 15 20 11 40 00    	call   DWORD PTR ds:0x401120
 11170ff:	8b d7                	mov    edx,edi
 1117101:	8d 4d c0             	lea    ecx,[ebp-0x40]
 1117104:	ff d6                	call   esi
 1117106:	50                   	push   eax
 1117107:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 111710d:	d9 ea                	fldl2e
 111710f:	de c9                	fmulp  st(1),st
 1117111:	d9 c0                	fld    st(0)
 1117113:	d9 fc                	frndint
 1117115:	d9 c9                	fxch   st(1)
 1117117:	d8 e1                	fsub   st,st(1)
 1117119:	d9 f0                	f2xm1
 111711b:	8b d7                	mov    edx,edi
 111711d:	8d 4d b0             	lea    ecx,[ebp-0x50]
 1117120:	d9 e8                	fld1
 1117122:	de c1                	faddp  st(1),st
 1117124:	d9 fd                	fscale
 1117126:	dd d9                	fstp   st(1)
 1117128:	dd 5d 98             	fstp   QWORD PTR [ebp-0x68]
 111712b:	ff d6                	call   esi
 111712d:	8d 4d e0             	lea    ecx,[ebp-0x20]
 1117130:	50                   	push   eax
 1117131:	51                   	push   ecx
 1117132:	ff d3                	call   ebx
 1117134:	50                   	push   eax
 1117135:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 111713b:	d9 ea                	fldl2e
 111713d:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
 1117140:	8d 4d d0             	lea    ecx,[ebp-0x30]
 1117143:	de c9                	fmulp  st(1),st
 1117145:	d9 c0                	fld    st(0)
 1117147:	d9 fc                	frndint
 1117149:	d9 c9                	fxch   st(1)
 111714b:	d8 e1                	fsub   st,st(1)
 111714d:	d9 f0                	f2xm1
 111714f:	d9 e8                	fld1
 1117151:	de c1                	faddp  st(1),st
 1117153:	d9 fd                	fscale
 1117155:	dd d9                	fstp   st(1)
 1117157:	dd 5d 90             	fstp   QWORD PTR [ebp-0x70]
 111715a:	ff d6                	call   esi
 111715c:	50                   	push   eax
 111715d:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 1117163:	d9 ff                	fcos
 1117165:	8b 4d 14             	mov    ecx,DWORD PTR [ebp+0x14]
 1117168:	8d 55 a0             	lea    edx,[ebp-0x60]
 111716b:	c7 45 a0 05 00 00 00 	mov    DWORD PTR [ebp-0x60],0x5
 1117172:	dd 45 98             	fld    QWORD PTR [ebp-0x68]
 1117175:	dc 65 90             	fsub   QWORD PTR [ebp-0x70]
 1117178:	de c9                	fmulp  st(1),st
 111717a:	83 3d 00 70 18 01 00 	cmp    DWORD PTR ds:0x1187000,0x0
 1117181:	75 08                	jne    0x111718b
 1117183:	dc 35 50 14 40 00    	fdiv   QWORD PTR ds:0x401450
 1117189:	eb 11                	jmp    0x111719c
 111718b:	ff 35 54 14 40 00    	push   DWORD PTR ds:0x401454
 1117191:	ff 35 50 14 40 00    	push   DWORD PTR ds:0x401450
 1117197:	e8 08 00 30 ff       	call   0x4171a4
 111719c:	dd 5d a8             	fstp   QWORD PTR [ebp-0x58]
 111719f:	ff 15 20 11 40 00    	call   DWORD PTR ds:0x401120
 11171a5:	9b                   	fwait
 11171a6:	68 b8 71 11 01       	push   0x11171b8
 11171ab:	eb 0a                	jmp    0x11171b7
 11171ad:	8d 4d e0             	lea    ecx,[ebp-0x20]
 11171b0:	ff 15 24 10 40 00    	call   DWORD PTR ds:0x401024
 11171b6:	c3                   	ret
 11171b7:	c3                   	ret
 11171b8:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 11171bb:	5f                   	pop    edi
 11171bc:	5e                   	pop    esi
 11171bd:	64 89 0d 00 00 00 00 	mov    DWORD PTR fs:0x0,ecx
 11171c4:	5b                   	pop    ebx
 11171c5:	8b e5                	mov    esp,ebp
 11171c7:	5d                   	pop    ebp
 11171c8:	c2 10 00             	ret    0x10
 11171cb:	90                   	nop
 11171cc:	90                   	nop
 11171cd:	90                   	nop
 11171ce:	90                   	nop
 11171cf:	90                   	nop
