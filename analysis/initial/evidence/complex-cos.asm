
analysis/initial/extracted/Hornresp.exe:     file format pei-i386


Disassembly of section .text:

01116af0 <.text+0xd15af0>:
 1116af0:	55                   	push   ebp
 1116af1:	8b ec                	mov    ebp,esp
 1116af3:	83 ec 08             	sub    esp,0x8
 1116af6:	68 86 71 41 00       	push   0x417186
 1116afb:	64 a1 00 00 00 00    	mov    eax,fs:0x0
 1116b01:	50                   	push   eax
 1116b02:	64 89 25 00 00 00 00 	mov    DWORD PTR fs:0x0,esp
 1116b09:	83 ec 64             	sub    esp,0x64
 1116b0c:	53                   	push   ebx
 1116b0d:	56                   	push   esi
 1116b0e:	57                   	push   edi
 1116b0f:	89 65 f8             	mov    DWORD PTR [ebp-0x8],esp
 1116b12:	c7 45 fc 40 6d 41 00 	mov    DWORD PTR [ebp-0x4],0x416d40
 1116b19:	8b 7d 0c             	mov    edi,DWORD PTR [ebp+0xc]
 1116b1c:	8b 35 20 10 40 00    	mov    esi,DWORD PTR ds:0x401020
 1116b22:	33 c0                	xor    eax,eax
 1116b24:	8b d7                	mov    edx,edi
 1116b26:	8d 4d c0             	lea    ecx,[ebp-0x40]
 1116b29:	89 45 e0             	mov    DWORD PTR [ebp-0x20],eax
 1116b2c:	89 45 d0             	mov    DWORD PTR [ebp-0x30],eax
 1116b2f:	89 45 c0             	mov    DWORD PTR [ebp-0x40],eax
 1116b32:	89 45 b0             	mov    DWORD PTR [ebp-0x50],eax
 1116b35:	89 45 a0             	mov    DWORD PTR [ebp-0x60],eax
 1116b38:	ff d6                	call   esi
 1116b3a:	50                   	push   eax
 1116b3b:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 1116b41:	d9 ea                	fldl2e
 1116b43:	8b d7                	mov    edx,edi
 1116b45:	8d 4d b0             	lea    ecx,[ebp-0x50]
 1116b48:	de c9                	fmulp  st(1),st
 1116b4a:	d9 c0                	fld    st(0)
 1116b4c:	d9 fc                	frndint
 1116b4e:	d9 c9                	fxch   st(1)
 1116b50:	d8 e1                	fsub   st,st(1)
 1116b52:	d9 f0                	f2xm1
 1116b54:	d9 e8                	fld1
 1116b56:	de c1                	faddp  st(1),st
 1116b58:	d9 fd                	fscale
 1116b5a:	dd d9                	fstp   st(1)
 1116b5c:	dd 5d 98             	fstp   QWORD PTR [ebp-0x68]
 1116b5f:	ff d6                	call   esi
 1116b61:	8b 1d c0 12 40 00    	mov    ebx,DWORD PTR ds:0x4012c0
 1116b67:	50                   	push   eax
 1116b68:	8d 45 e0             	lea    eax,[ebp-0x20]
 1116b6b:	50                   	push   eax
 1116b6c:	ff d3                	call   ebx
 1116b6e:	50                   	push   eax
 1116b6f:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 1116b75:	d9 ea                	fldl2e
 1116b77:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
 1116b7a:	8d 4d d0             	lea    ecx,[ebp-0x30]
 1116b7d:	de c9                	fmulp  st(1),st
 1116b7f:	d9 c0                	fld    st(0)
 1116b81:	d9 fc                	frndint
 1116b83:	d9 c9                	fxch   st(1)
 1116b85:	d8 e1                	fsub   st,st(1)
 1116b87:	d9 f0                	f2xm1
 1116b89:	d9 e8                	fld1
 1116b8b:	de c1                	faddp  st(1),st
 1116b8d:	d9 fd                	fscale
 1116b8f:	dd d9                	fstp   st(1)
 1116b91:	dd 5d 90             	fstp   QWORD PTR [ebp-0x70]
 1116b94:	ff d6                	call   esi
 1116b96:	50                   	push   eax
 1116b97:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 1116b9d:	d9 ff                	fcos
 1116b9f:	8b 4d 10             	mov    ecx,DWORD PTR [ebp+0x10]
 1116ba2:	8d 55 a0             	lea    edx,[ebp-0x60]
 1116ba5:	c7 45 a0 05 00 00 00 	mov    DWORD PTR [ebp-0x60],0x5
 1116bac:	dd 45 90             	fld    QWORD PTR [ebp-0x70]
 1116baf:	dc 45 98             	fadd   QWORD PTR [ebp-0x68]
 1116bb2:	de c9                	fmulp  st(1),st
 1116bb4:	83 3d 00 70 18 01 00 	cmp    DWORD PTR ds:0x1187000,0x0
 1116bbb:	75 08                	jne    0x1116bc5
 1116bbd:	dc 35 50 14 40 00    	fdiv   QWORD PTR ds:0x401450
 1116bc3:	eb 11                	jmp    0x1116bd6
 1116bc5:	ff 35 54 14 40 00    	push   DWORD PTR ds:0x401454
 1116bcb:	ff 35 50 14 40 00    	push   DWORD PTR ds:0x401450
 1116bd1:	e8 ce 05 30 ff       	call   0x4171a4
 1116bd6:	dd 5d a8             	fstp   QWORD PTR [ebp-0x58]
 1116bd9:	ff 15 20 11 40 00    	call   DWORD PTR ds:0x401120
 1116bdf:	8b d7                	mov    edx,edi
 1116be1:	8d 4d c0             	lea    ecx,[ebp-0x40]
 1116be4:	ff d6                	call   esi
 1116be6:	50                   	push   eax
 1116be7:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 1116bed:	d9 ea                	fldl2e
 1116bef:	de c9                	fmulp  st(1),st
 1116bf1:	d9 c0                	fld    st(0)
 1116bf3:	d9 fc                	frndint
 1116bf5:	d9 c9                	fxch   st(1)
 1116bf7:	d8 e1                	fsub   st,st(1)
 1116bf9:	d9 f0                	f2xm1
 1116bfb:	8b d7                	mov    edx,edi
 1116bfd:	8d 4d b0             	lea    ecx,[ebp-0x50]
 1116c00:	d9 e8                	fld1
 1116c02:	de c1                	faddp  st(1),st
 1116c04:	d9 fd                	fscale
 1116c06:	dd d9                	fstp   st(1)
 1116c08:	dd 5d 98             	fstp   QWORD PTR [ebp-0x68]
 1116c0b:	ff d6                	call   esi
 1116c0d:	8d 4d e0             	lea    ecx,[ebp-0x20]
 1116c10:	50                   	push   eax
 1116c11:	51                   	push   ecx
 1116c12:	ff d3                	call   ebx
 1116c14:	50                   	push   eax
 1116c15:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 1116c1b:	d9 ea                	fldl2e
 1116c1d:	8b 55 08             	mov    edx,DWORD PTR [ebp+0x8]
 1116c20:	8d 4d d0             	lea    ecx,[ebp-0x30]
 1116c23:	de c9                	fmulp  st(1),st
 1116c25:	d9 c0                	fld    st(0)
 1116c27:	d9 fc                	frndint
 1116c29:	d9 c9                	fxch   st(1)
 1116c2b:	d8 e1                	fsub   st,st(1)
 1116c2d:	d9 f0                	f2xm1
 1116c2f:	d9 e8                	fld1
 1116c31:	de c1                	faddp  st(1),st
 1116c33:	d9 fd                	fscale
 1116c35:	dd d9                	fstp   st(1)
 1116c37:	dd 5d 90             	fstp   QWORD PTR [ebp-0x70]
 1116c3a:	ff d6                	call   esi
 1116c3c:	50                   	push   eax
 1116c3d:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 1116c43:	d9 fe                	fsin
 1116c45:	8b 4d 14             	mov    ecx,DWORD PTR [ebp+0x14]
 1116c48:	8d 55 a0             	lea    edx,[ebp-0x60]
 1116c4b:	c7 45 a0 05 00 00 00 	mov    DWORD PTR [ebp-0x60],0x5
 1116c52:	d9 e0                	fchs
 1116c54:	dd 45 98             	fld    QWORD PTR [ebp-0x68]
 1116c57:	dc 65 90             	fsub   QWORD PTR [ebp-0x70]
 1116c5a:	de c9                	fmulp  st(1),st
 1116c5c:	83 3d 00 70 18 01 00 	cmp    DWORD PTR ds:0x1187000,0x0
 1116c63:	75 08                	jne    0x1116c6d
 1116c65:	dc 35 50 14 40 00    	fdiv   QWORD PTR ds:0x401450
 1116c6b:	eb 11                	jmp    0x1116c7e
 1116c6d:	ff 35 54 14 40 00    	push   DWORD PTR ds:0x401454
 1116c73:	ff 35 50 14 40 00    	push   DWORD PTR ds:0x401450
 1116c79:	e8 26 05 30 ff       	call   0x4171a4
 1116c7e:	dd 5d a8             	fstp   QWORD PTR [ebp-0x58]
 1116c81:	ff 15 20 11 40 00    	call   DWORD PTR ds:0x401120
 1116c87:	9b                   	fwait
 1116c88:	68 9a 6c 11 01       	push   0x1116c9a
 1116c8d:	eb 0a                	jmp    0x1116c99
 1116c8f:	8d 4d e0             	lea    ecx,[ebp-0x20]
 1116c92:	ff 15 24 10 40 00    	call   DWORD PTR ds:0x401024
 1116c98:	c3                   	ret
 1116c99:	c3                   	ret
 1116c9a:	8b 4d f0             	mov    ecx,DWORD PTR [ebp-0x10]
 1116c9d:	5f                   	pop    edi
 1116c9e:	5e                   	pop    esi
 1116c9f:	64 89 0d 00 00 00 00 	mov    DWORD PTR fs:0x0,ecx
 1116ca6:	5b                   	pop    ebx
 1116ca7:	8b e5                	mov    esp,ebp
 1116ca9:	5d                   	pop    ebp
 1116caa:	c2 10 00             	ret    0x10
 1116cad:	90                   	nop
 1116cae:	90                   	nop
 1116caf:	90                   	nop
