
analysis/initial/extracted/Hornresp.exe:     file format pei-i386


Disassembly of section .text:

0111b240 <.text+0xd1a240>:
 111b240:	55                   	push   ebp
 111b241:	8b ec                	mov    ebp,esp
 111b243:	83 ec 0c             	sub    esp,0xc
 111b246:	68 86 71 41 00       	push   0x417186
 111b24b:	64 a1 00 00 00 00    	mov    eax,fs:0x0
 111b251:	50                   	push   eax
 111b252:	64 89 25 00 00 00 00 	mov    DWORD PTR fs:0x0,esp
 111b259:	83 ec 60             	sub    esp,0x60
 111b25c:	53                   	push   ebx
 111b25d:	56                   	push   esi
 111b25e:	57                   	push   edi
 111b25f:	89 65 f4             	mov    DWORD PTR [ebp-0xc],esp
 111b262:	c7 45 f8 a0 6d 41 00 	mov    DWORD PTR [ebp-0x8],0x416da0
 111b269:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
 111b26c:	8b 3d 20 10 40 00    	mov    edi,DWORD PTR ds:0x401020
 111b272:	33 c0                	xor    eax,eax
 111b274:	8b d6                	mov    edx,esi
 111b276:	8d 4d ac             	lea    ecx,[ebp-0x54]
 111b279:	89 45 dc             	mov    DWORD PTR [ebp-0x24],eax
 111b27c:	89 45 cc             	mov    DWORD PTR [ebp-0x34],eax
 111b27f:	89 45 bc             	mov    DWORD PTR [ebp-0x44],eax
 111b282:	89 45 ac             	mov    DWORD PTR [ebp-0x54],eax
 111b285:	89 45 9c             	mov    DWORD PTR [ebp-0x64],eax
 111b288:	ff d7                	call   edi
 111b28a:	50                   	push   eax
 111b28b:	8d 45 cc             	lea    eax,[ebp-0x34]
 111b28e:	50                   	push   eax
 111b28f:	ff 15 c0 12 40 00    	call   DWORD PTR ds:0x4012c0
 111b295:	50                   	push   eax
 111b296:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 111b29c:	d9 ea                	fldl2e
 111b29e:	8b d6                	mov    edx,esi
 111b2a0:	8d 4d bc             	lea    ecx,[ebp-0x44]
 111b2a3:	de c9                	fmulp  st(1),st
 111b2a5:	d9 c0                	fld    st(0)
 111b2a7:	d9 fc                	frndint
 111b2a9:	d9 c9                	fxch   st(1)
 111b2ab:	d8 e1                	fsub   st,st(1)
 111b2ad:	d9 f0                	f2xm1
 111b2af:	d9 e8                	fld1
 111b2b1:	de c1                	faddp  st(1),st
 111b2b3:	d9 fd                	fscale
 111b2b5:	dd d9                	fstp   st(1)
 111b2b7:	dd 5d 94             	fstp   QWORD PTR [ebp-0x6c]
 111b2ba:	ff d7                	call   edi
 111b2bc:	50                   	push   eax
 111b2bd:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 111b2c3:	d9 ea                	fldl2e
 111b2c5:	8d 55 9c             	lea    edx,[ebp-0x64]
 111b2c8:	8d 4d dc             	lea    ecx,[ebp-0x24]
 111b2cb:	c7 45 9c 05 00 00 00 	mov    DWORD PTR [ebp-0x64],0x5
 111b2d2:	de c9                	fmulp  st(1),st
 111b2d4:	d9 c0                	fld    st(0)
 111b2d6:	d9 fc                	frndint
 111b2d8:	d9 c9                	fxch   st(1)
 111b2da:	d8 e1                	fsub   st,st(1)
 111b2dc:	d9 f0                	f2xm1
 111b2de:	d9 e8                	fld1
 111b2e0:	de c1                	faddp  st(1),st
 111b2e2:	d9 fd                	fscale
 111b2e4:	dd d9                	fstp   st(1)
 111b2e6:	dc 45 94             	fadd   QWORD PTR [ebp-0x6c]
 111b2e9:	83 3d 00 70 18 01 00 	cmp    DWORD PTR ds:0x1187000,0x0
 111b2f0:	75 08                	jne    0x111b2fa
 111b2f2:	dc 35 50 14 40 00    	fdiv   QWORD PTR ds:0x401450
 111b2f8:	eb 11                	jmp    0x111b30b
 111b2fa:	ff 35 54 14 40 00    	push   DWORD PTR ds:0x401454
 111b300:	ff 35 50 14 40 00    	push   DWORD PTR ds:0x401450
 111b306:	e8 99 be 2f ff       	call   0x4171a4
 111b30b:	dd 5d a4             	fstp   QWORD PTR [ebp-0x5c]
 111b30e:	ff 15 18 10 40 00    	call   DWORD PTR ds:0x401018
 111b314:	9b                   	fwait
 111b315:	68 36 b3 11 01       	push   0x111b336
 111b31a:	eb 19                	jmp    0x111b335
 111b31c:	f6 45 fc 04          	test   BYTE PTR [ebp-0x4],0x4
 111b320:	74 09                	je     0x111b32b
 111b322:	8d 4d dc             	lea    ecx,[ebp-0x24]
 111b325:	ff 15 24 10 40 00    	call   DWORD PTR ds:0x401024
 111b32b:	8d 4d cc             	lea    ecx,[ebp-0x34]
 111b32e:	ff 15 24 10 40 00    	call   DWORD PTR ds:0x401024
 111b334:	c3                   	ret
 111b335:	c3                   	ret
 111b336:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 111b339:	8b 55 dc             	mov    edx,DWORD PTR [ebp-0x24]
 111b33c:	8b c8                	mov    ecx,eax
 111b33e:	5f                   	pop    edi
 111b33f:	5e                   	pop    esi
 111b340:	5b                   	pop    ebx
 111b341:	89 11                	mov    DWORD PTR [ecx],edx
 111b343:	8b 55 e0             	mov    edx,DWORD PTR [ebp-0x20]
 111b346:	89 51 04             	mov    DWORD PTR [ecx+0x4],edx
 111b349:	8b 55 e4             	mov    edx,DWORD PTR [ebp-0x1c]
 111b34c:	89 51 08             	mov    DWORD PTR [ecx+0x8],edx
 111b34f:	8b 55 e8             	mov    edx,DWORD PTR [ebp-0x18]
 111b352:	89 51 0c             	mov    DWORD PTR [ecx+0xc],edx
 111b355:	8b 4d ec             	mov    ecx,DWORD PTR [ebp-0x14]
 111b358:	64 89 0d 00 00 00 00 	mov    DWORD PTR fs:0x0,ecx
 111b35f:	8b e5                	mov    esp,ebp
 111b361:	5d                   	pop    ebp
 111b362:	c2 08 00             	ret    0x8
 111b365:	90                   	nop
 111b366:	90                   	nop
 111b367:	90                   	nop
 111b368:	90                   	nop
 111b369:	90                   	nop
 111b36a:	90                   	nop
 111b36b:	90                   	nop
 111b36c:	90                   	nop
 111b36d:	90                   	nop
 111b36e:	90                   	nop
 111b36f:	90                   	nop
 111b370:	55                   	push   ebp
 111b371:	8b ec                	mov    ebp,esp
 111b373:	83 ec 0c             	sub    esp,0xc
 111b376:	68 86 71 41 00       	push   0x417186
 111b37b:	64 a1 00 00 00 00    	mov    eax,fs:0x0
 111b381:	50                   	push   eax
 111b382:	64 89 25 00 00 00 00 	mov    DWORD PTR fs:0x0,esp
 111b389:	83 ec 60             	sub    esp,0x60
 111b38c:	53                   	push   ebx
 111b38d:	56                   	push   esi
 111b38e:	57                   	push   edi
 111b38f:	89 65 f4             	mov    DWORD PTR [ebp-0xc],esp
 111b392:	c7 45 f8 b0 6d 41 00 	mov    DWORD PTR [ebp-0x8],0x416db0
 111b399:	8b 75 0c             	mov    esi,DWORD PTR [ebp+0xc]
 111b39c:	8b 3d 20 10 40 00    	mov    edi,DWORD PTR ds:0x401020
 111b3a2:	33 c0                	xor    eax,eax
 111b3a4:	8b d6                	mov    edx,esi
 111b3a6:	8d 4d ac             	lea    ecx,[ebp-0x54]
 111b3a9:	89 45 dc             	mov    DWORD PTR [ebp-0x24],eax
 111b3ac:	89 45 cc             	mov    DWORD PTR [ebp-0x34],eax
 111b3af:	89 45 bc             	mov    DWORD PTR [ebp-0x44],eax
 111b3b2:	89 45 ac             	mov    DWORD PTR [ebp-0x54],eax
 111b3b5:	89 45 9c             	mov    DWORD PTR [ebp-0x64],eax
 111b3b8:	ff d7                	call   edi
 111b3ba:	50                   	push   eax
 111b3bb:	8d 45 cc             	lea    eax,[ebp-0x34]
 111b3be:	50                   	push   eax
 111b3bf:	ff 15 c0 12 40 00    	call   DWORD PTR ds:0x4012c0
 111b3c5:	50                   	push   eax
 111b3c6:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 111b3cc:	d9 ea                	fldl2e
 111b3ce:	8b d6                	mov    edx,esi
 111b3d0:	8d 4d bc             	lea    ecx,[ebp-0x44]
 111b3d3:	de c9                	fmulp  st(1),st
 111b3d5:	d9 c0                	fld    st(0)
 111b3d7:	d9 fc                	frndint
 111b3d9:	d9 c9                	fxch   st(1)
 111b3db:	d8 e1                	fsub   st,st(1)
 111b3dd:	d9 f0                	f2xm1
 111b3df:	d9 e8                	fld1
 111b3e1:	de c1                	faddp  st(1),st
 111b3e3:	d9 fd                	fscale
 111b3e5:	dd d9                	fstp   st(1)
 111b3e7:	dd 5d 94             	fstp   QWORD PTR [ebp-0x6c]
 111b3ea:	ff d7                	call   edi
 111b3ec:	50                   	push   eax
 111b3ed:	ff 15 4c 12 40 00    	call   DWORD PTR ds:0x40124c
 111b3f3:	d9 ea                	fldl2e
 111b3f5:	8d 55 9c             	lea    edx,[ebp-0x64]
 111b3f8:	8d 4d dc             	lea    ecx,[ebp-0x24]
 111b3fb:	c7 45 9c 05 00 00 00 	mov    DWORD PTR [ebp-0x64],0x5
 111b402:	de c9                	fmulp  st(1),st
 111b404:	d9 c0                	fld    st(0)
 111b406:	d9 fc                	frndint
 111b408:	d9 c9                	fxch   st(1)
 111b40a:	d8 e1                	fsub   st,st(1)
 111b40c:	d9 f0                	f2xm1
 111b40e:	d9 e8                	fld1
 111b410:	de c1                	faddp  st(1),st
 111b412:	d9 fd                	fscale
 111b414:	dd d9                	fstp   st(1)
 111b416:	dc 65 94             	fsub   QWORD PTR [ebp-0x6c]
 111b419:	83 3d 00 70 18 01 00 	cmp    DWORD PTR ds:0x1187000,0x0
 111b420:	75 08                	jne    0x111b42a
 111b422:	dc 35 50 14 40 00    	fdiv   QWORD PTR ds:0x401450
 111b428:	eb 11                	jmp    0x111b43b
 111b42a:	ff 35 54 14 40 00    	push   DWORD PTR ds:0x401454
 111b430:	ff 35 50 14 40 00    	push   DWORD PTR ds:0x401450
 111b436:	e8 69 bd 2f ff       	call   0x4171a4
 111b43b:	dd 5d a4             	fstp   QWORD PTR [ebp-0x5c]
 111b43e:	ff 15 18 10 40 00    	call   DWORD PTR ds:0x401018
 111b444:	9b                   	fwait
 111b445:	68 66 b4 11 01       	push   0x111b466
 111b44a:	eb 19                	jmp    0x111b465
 111b44c:	f6 45 fc 04          	test   BYTE PTR [ebp-0x4],0x4
 111b450:	74 09                	je     0x111b45b
 111b452:	8d 4d dc             	lea    ecx,[ebp-0x24]
 111b455:	ff 15 24 10 40 00    	call   DWORD PTR ds:0x401024
 111b45b:	8d 4d cc             	lea    ecx,[ebp-0x34]
 111b45e:	ff 15 24 10 40 00    	call   DWORD PTR ds:0x401024
 111b464:	c3                   	ret
 111b465:	c3                   	ret
 111b466:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 111b469:	8b 55 dc             	mov    edx,DWORD PTR [ebp-0x24]
 111b46c:	8b c8                	mov    ecx,eax
 111b46e:	5f                   	pop    edi
 111b46f:	5e                   	pop    esi
 111b470:	5b                   	pop    ebx
 111b471:	89 11                	mov    DWORD PTR [ecx],edx
 111b473:	8b 55 e0             	mov    edx,DWORD PTR [ebp-0x20]
 111b476:	89 51 04             	mov    DWORD PTR [ecx+0x4],edx
 111b479:	8b 55 e4             	mov    edx,DWORD PTR [ebp-0x1c]
 111b47c:	89 51 08             	mov    DWORD PTR [ecx+0x8],edx
 111b47f:	8b 55 e8             	mov    edx,DWORD PTR [ebp-0x18]
 111b482:	89 51 0c             	mov    DWORD PTR [ecx+0xc],edx
 111b485:	8b 4d ec             	mov    ecx,DWORD PTR [ebp-0x14]
 111b488:	64 89 0d 00 00 00 00 	mov    DWORD PTR fs:0x0,ecx
 111b48f:	8b e5                	mov    esp,ebp
 111b491:	5d                   	pop    ebp
 111b492:	c2 08 00             	ret    0x8
 111b495:	90                   	nop
 111b496:	90                   	nop
 111b497:	90                   	nop
 111b498:	90                   	nop
 111b499:	90                   	nop
 111b49a:	90                   	nop
 111b49b:	90                   	nop
 111b49c:	90                   	nop
 111b49d:	90                   	nop
 111b49e:	90                   	nop
 111b49f:	90                   	nop
