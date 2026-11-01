
analysis/initial/extracted/Hornresp.exe:     file format pei-i386


Disassembly of section .text:

01134280 <.text+0xd33280>:
 1134280:	55                   	push   ebp
 1134281:	8b ec                	mov    ebp,esp
 1134283:	83 ec 0c             	sub    esp,0xc
 1134286:	68 86 71 41 00       	push   0x417186
 113428b:	64 a1 00 00 00 00    	mov    eax,fs:0x0
 1134291:	50                   	push   eax
 1134292:	64 89 25 00 00 00 00 	mov    DWORD PTR fs:0x0,esp
 1134299:	81 ec 88 00 00 00    	sub    esp,0x88
 113429f:	53                   	push   ebx
 11342a0:	56                   	push   esi
 11342a1:	57                   	push   edi
 11342a2:	89 65 f4             	mov    DWORD PTR [ebp-0xc],esp
 11342a5:	c7 45 f8 f0 6e 41 00 	mov    DWORD PTR [ebp-0x8],0x416ef0
 11342ac:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
 11342af:	8b 35 20 10 40 00    	mov    esi,DWORD PTR ds:0x401020
 11342b5:	33 c0                	xor    eax,eax
 11342b7:	8d 4d 9c             	lea    ecx,[ebp-0x64]
 11342ba:	89 45 dc             	mov    DWORD PTR [ebp-0x24],eax
 11342bd:	89 45 cc             	mov    DWORD PTR [ebp-0x34],eax
 11342c0:	89 45 bc             	mov    DWORD PTR [ebp-0x44],eax
 11342c3:	89 45 ac             	mov    DWORD PTR [ebp-0x54],eax
 11342c6:	89 45 9c             	mov    DWORD PTR [ebp-0x64],eax
 11342c9:	89 45 8c             	mov    DWORD PTR [ebp-0x74],eax
 11342cc:	89 85 7c ff ff ff    	mov    DWORD PTR [ebp-0x84],eax
 11342d2:	89 85 6c ff ff ff    	mov    DWORD PTR [ebp-0x94],eax
 11342d8:	ff d6                	call   esi
 11342da:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
 11342dd:	50                   	push   eax
 11342de:	8d 4d 8c             	lea    ecx,[ebp-0x74]
 11342e1:	ff d6                	call   esi
 11342e3:	8b 3d a0 11 40 00    	mov    edi,DWORD PTR ds:0x4011a0
 11342e9:	50                   	push   eax
 11342ea:	8d 45 cc             	lea    eax,[ebp-0x34]
 11342ed:	50                   	push   eax
 11342ee:	ff d7                	call   edi
 11342f0:	8b 55 10             	mov    edx,DWORD PTR [ebp+0x10]
 11342f3:	50                   	push   eax
 11342f4:	8d 8d 7c ff ff ff    	lea    ecx,[ebp-0x84]
 11342fa:	ff d6                	call   esi
 11342fc:	8b 55 18             	mov    edx,DWORD PTR [ebp+0x18]
 11342ff:	50                   	push   eax
 1134300:	8d 8d 6c ff ff ff    	lea    ecx,[ebp-0x94]
 1134306:	ff d6                	call   esi
 1134308:	8d 4d bc             	lea    ecx,[ebp-0x44]
 113430b:	50                   	push   eax
 113430c:	51                   	push   ecx
 113430d:	ff d7                	call   edi
 113430f:	8d 55 ac             	lea    edx,[ebp-0x54]
 1134312:	50                   	push   eax
 1134313:	52                   	push   edx
 1134314:	ff 15 04 10 40 00    	call   DWORD PTR ds:0x401004
 113431a:	8b d0                	mov    edx,eax
 113431c:	8d 4d dc             	lea    ecx,[ebp-0x24]
 113431f:	ff 15 18 10 40 00    	call   DWORD PTR ds:0x401018
 1134325:	68 54 43 13 01       	push   0x1134354
 113432a:	eb 27                	jmp    0x1134353
 113432c:	f6 45 fc 04          	test   BYTE PTR [ebp-0x4],0x4
 1134330:	74 09                	je     0x113433b
 1134332:	8d 4d dc             	lea    ecx,[ebp-0x24]
 1134335:	ff 15 24 10 40 00    	call   DWORD PTR ds:0x401024
 113433b:	8d 45 ac             	lea    eax,[ebp-0x54]
 113433e:	8d 4d bc             	lea    ecx,[ebp-0x44]
 1134341:	50                   	push   eax
 1134342:	8d 55 cc             	lea    edx,[ebp-0x34]
 1134345:	51                   	push   ecx
 1134346:	52                   	push   edx
 1134347:	6a 03                	push   0x3
 1134349:	ff 15 48 10 40 00    	call   DWORD PTR ds:0x401048
 113434f:	83 c4 10             	add    esp,0x10
 1134352:	c3                   	ret
 1134353:	c3                   	ret
 1134354:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 1134357:	8b 55 dc             	mov    edx,DWORD PTR [ebp-0x24]
 113435a:	8b c8                	mov    ecx,eax
 113435c:	5f                   	pop    edi
 113435d:	5e                   	pop    esi
 113435e:	5b                   	pop    ebx
 113435f:	89 11                	mov    DWORD PTR [ecx],edx
 1134361:	8b 55 e0             	mov    edx,DWORD PTR [ebp-0x20]
 1134364:	89 51 04             	mov    DWORD PTR [ecx+0x4],edx
 1134367:	8b 55 e4             	mov    edx,DWORD PTR [ebp-0x1c]
 113436a:	89 51 08             	mov    DWORD PTR [ecx+0x8],edx
 113436d:	8b 55 e8             	mov    edx,DWORD PTR [ebp-0x18]
 1134370:	89 51 0c             	mov    DWORD PTR [ecx+0xc],edx
 1134373:	8b 4d ec             	mov    ecx,DWORD PTR [ebp-0x14]
 1134376:	64 89 0d 00 00 00 00 	mov    DWORD PTR fs:0x0,ecx
 113437d:	8b e5                	mov    esp,ebp
 113437f:	5d                   	pop    ebp
 1134380:	c2 14 00             	ret    0x14
 1134383:	90                   	nop
 1134384:	90                   	nop
 1134385:	90                   	nop
 1134386:	90                   	nop
 1134387:	90                   	nop
 1134388:	90                   	nop
 1134389:	90                   	nop
 113438a:	90                   	nop
 113438b:	90                   	nop
 113438c:	90                   	nop
 113438d:	90                   	nop
 113438e:	90                   	nop
 113438f:	90                   	nop
 1134390:	55                   	push   ebp
 1134391:	8b ec                	mov    ebp,esp
 1134393:	83 ec 0c             	sub    esp,0xc
 1134396:	68 86 71 41 00       	push   0x417186
 113439b:	64 a1 00 00 00 00    	mov    eax,fs:0x0
 11343a1:	50                   	push   eax
 11343a2:	64 89 25 00 00 00 00 	mov    DWORD PTR fs:0x0,esp
 11343a9:	81 ec 88 00 00 00    	sub    esp,0x88
 11343af:	53                   	push   ebx
 11343b0:	56                   	push   esi
 11343b1:	57                   	push   edi
 11343b2:	89 65 f4             	mov    DWORD PTR [ebp-0xc],esp
 11343b5:	c7 45 f8 00 6f 41 00 	mov    DWORD PTR [ebp-0x8],0x416f00
 11343bc:	8b 55 10             	mov    edx,DWORD PTR [ebp+0x10]
 11343bf:	8b 35 20 10 40 00    	mov    esi,DWORD PTR ds:0x401020
 11343c5:	33 c0                	xor    eax,eax
 11343c7:	8d 4d 9c             	lea    ecx,[ebp-0x64]
 11343ca:	89 45 dc             	mov    DWORD PTR [ebp-0x24],eax
 11343cd:	89 45 cc             	mov    DWORD PTR [ebp-0x34],eax
 11343d0:	89 45 bc             	mov    DWORD PTR [ebp-0x44],eax
 11343d3:	89 45 ac             	mov    DWORD PTR [ebp-0x54],eax
 11343d6:	89 45 9c             	mov    DWORD PTR [ebp-0x64],eax
 11343d9:	89 45 8c             	mov    DWORD PTR [ebp-0x74],eax
 11343dc:	89 85 7c ff ff ff    	mov    DWORD PTR [ebp-0x84],eax
 11343e2:	89 85 6c ff ff ff    	mov    DWORD PTR [ebp-0x94],eax
 11343e8:	ff d6                	call   esi
 11343ea:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
 11343ed:	50                   	push   eax
 11343ee:	8d 4d 8c             	lea    ecx,[ebp-0x74]
 11343f1:	ff d6                	call   esi
 11343f3:	8b 3d a0 11 40 00    	mov    edi,DWORD PTR ds:0x4011a0
 11343f9:	50                   	push   eax
 11343fa:	8d 45 cc             	lea    eax,[ebp-0x34]
 11343fd:	50                   	push   eax
 11343fe:	ff d7                	call   edi
 1134400:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
 1134403:	50                   	push   eax
 1134404:	8d 8d 7c ff ff ff    	lea    ecx,[ebp-0x84]
 113440a:	ff d6                	call   esi
 113440c:	8b 55 18             	mov    edx,DWORD PTR [ebp+0x18]
 113440f:	50                   	push   eax
 1134410:	8d 8d 6c ff ff ff    	lea    ecx,[ebp-0x94]
 1134416:	ff d6                	call   esi
 1134418:	8d 4d bc             	lea    ecx,[ebp-0x44]
 113441b:	50                   	push   eax
 113441c:	51                   	push   ecx
 113441d:	ff d7                	call   edi
 113441f:	8d 55 ac             	lea    edx,[ebp-0x54]
 1134422:	50                   	push   eax
 1134423:	52                   	push   edx
 1134424:	ff 15 70 12 40 00    	call   DWORD PTR ds:0x401270
 113442a:	8b d0                	mov    edx,eax
 113442c:	8d 4d dc             	lea    ecx,[ebp-0x24]
 113442f:	ff 15 18 10 40 00    	call   DWORD PTR ds:0x401018
 1134435:	68 64 44 13 01       	push   0x1134464
 113443a:	eb 27                	jmp    0x1134463
 113443c:	f6 45 fc 04          	test   BYTE PTR [ebp-0x4],0x4
 1134440:	74 09                	je     0x113444b
 1134442:	8d 4d dc             	lea    ecx,[ebp-0x24]
 1134445:	ff 15 24 10 40 00    	call   DWORD PTR ds:0x401024
 113444b:	8d 45 ac             	lea    eax,[ebp-0x54]
 113444e:	8d 4d bc             	lea    ecx,[ebp-0x44]
 1134451:	50                   	push   eax
 1134452:	8d 55 cc             	lea    edx,[ebp-0x34]
 1134455:	51                   	push   ecx
 1134456:	52                   	push   edx
 1134457:	6a 03                	push   0x3
 1134459:	ff 15 48 10 40 00    	call   DWORD PTR ds:0x401048
 113445f:	83 c4 10             	add    esp,0x10
 1134462:	c3                   	ret
 1134463:	c3                   	ret
 1134464:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 1134467:	8b 55 dc             	mov    edx,DWORD PTR [ebp-0x24]
 113446a:	8b c8                	mov    ecx,eax
 113446c:	5f                   	pop    edi
 113446d:	5e                   	pop    esi
 113446e:	5b                   	pop    ebx
 113446f:	89 11                	mov    DWORD PTR [ecx],edx
 1134471:	8b 55 e0             	mov    edx,DWORD PTR [ebp-0x20]
 1134474:	89 51 04             	mov    DWORD PTR [ecx+0x4],edx
 1134477:	8b 55 e4             	mov    edx,DWORD PTR [ebp-0x1c]
 113447a:	89 51 08             	mov    DWORD PTR [ecx+0x8],edx
 113447d:	8b 55 e8             	mov    edx,DWORD PTR [ebp-0x18]
 1134480:	89 51 0c             	mov    DWORD PTR [ecx+0xc],edx
 1134483:	8b 4d ec             	mov    ecx,DWORD PTR [ebp-0x14]
 1134486:	64 89 0d 00 00 00 00 	mov    DWORD PTR fs:0x0,ecx
 113448d:	8b e5                	mov    esp,ebp
 113448f:	5d                   	pop    ebp
 1134490:	c2 14 00             	ret    0x14
 1134493:	90                   	nop
 1134494:	90                   	nop
 1134495:	90                   	nop
 1134496:	90                   	nop
 1134497:	90                   	nop
 1134498:	90                   	nop
 1134499:	90                   	nop
 113449a:	90                   	nop
 113449b:	90                   	nop
 113449c:	90                   	nop
 113449d:	90                   	nop
 113449e:	90                   	nop
 113449f:	90                   	nop
 11344a0:	55                   	push   ebp
 11344a1:	8b ec                	mov    ebp,esp
 11344a3:	83 ec 0c             	sub    esp,0xc
 11344a6:	68 86 71 41 00       	push   0x417186
 11344ab:	64 a1 00 00 00 00    	mov    eax,fs:0x0
 11344b1:	50                   	push   eax
 11344b2:	64 89 25 00 00 00 00 	mov    DWORD PTR fs:0x0,esp
 11344b9:	81 ec 08 01 00 00    	sub    esp,0x108
 11344bf:	53                   	push   ebx
 11344c0:	56                   	push   esi
 11344c1:	57                   	push   edi
 11344c2:	89 65 f4             	mov    DWORD PTR [ebp-0xc],esp
 11344c5:	c7 45 f8 10 6f 41 00 	mov    DWORD PTR [ebp-0x8],0x416f10
 11344cc:	8b 5d 14             	mov    ebx,DWORD PTR [ebp+0x14]
 11344cf:	8b 35 20 10 40 00    	mov    esi,DWORD PTR ds:0x401020
 11344d5:	33 ff                	xor    edi,edi
 11344d7:	8b d3                	mov    edx,ebx
 11344d9:	8d 8d 4c ff ff ff    	lea    ecx,[ebp-0xb4]
 11344df:	89 7d dc             	mov    DWORD PTR [ebp-0x24],edi
 11344e2:	89 7d cc             	mov    DWORD PTR [ebp-0x34],edi
 11344e5:	89 7d bc             	mov    DWORD PTR [ebp-0x44],edi
 11344e8:	89 7d ac             	mov    DWORD PTR [ebp-0x54],edi
 11344eb:	89 7d 9c             	mov    DWORD PTR [ebp-0x64],edi
 11344ee:	89 7d 8c             	mov    DWORD PTR [ebp-0x74],edi
 11344f1:	89 bd 7c ff ff ff    	mov    DWORD PTR [ebp-0x84],edi
 11344f7:	89 bd 6c ff ff ff    	mov    DWORD PTR [ebp-0x94],edi
 11344fd:	89 bd 4c ff ff ff    	mov    DWORD PTR [ebp-0xb4],edi
 1134503:	89 bd 3c ff ff ff    	mov    DWORD PTR [ebp-0xc4],edi
 1134509:	89 bd 2c ff ff ff    	mov    DWORD PTR [ebp-0xd4],edi
 113450f:	89 bd 1c ff ff ff    	mov    DWORD PTR [ebp-0xe4],edi
 1134515:	89 bd 0c ff ff ff    	mov    DWORD PTR [ebp-0xf4],edi
 113451b:	89 bd fc fe ff ff    	mov    DWORD PTR [ebp-0x104],edi
 1134521:	89 bd ec fe ff ff    	mov    DWORD PTR [ebp-0x114],edi
 1134527:	89 bd 64 ff ff ff    	mov    DWORD PTR [ebp-0x9c],edi
 113452d:	c7 85 5c ff ff ff 02 	mov    DWORD PTR [ebp-0xa4],0x8002
 1134534:	80 00 00 
 1134537:	ff d6                	call   esi
 1134539:	50                   	push   eax
 113453a:	8d 85 5c ff ff ff    	lea    eax,[ebp-0xa4]
 1134540:	50                   	push   eax
 1134541:	ff 15 50 11 40 00    	call   DWORD PTR ds:0x401150
 1134547:	66 85 c0             	test   ax,ax
 113454a:	74 30                	je     0x113457c
 113454c:	68 00 c0 58 c0       	push   0xc058c000
 1134551:	57                   	push   edi
 1134552:	68 00 00 24 40       	push   0x40240000
 1134557:	57                   	push   edi
 1134558:	ff 15 48 12 40 00    	call   DWORD PTR ds:0x401248
 113455e:	dd 9d 64 ff ff ff    	fstp   QWORD PTR [ebp-0x9c]
 1134564:	8d 95 5c ff ff ff    	lea    edx,[ebp-0xa4]
 113456a:	8b cb                	mov    ecx,ebx
 113456c:	c7 85 5c ff ff ff 05 	mov    DWORD PTR [ebp-0xa4],0x5
 1134573:	00 00 00 
 1134576:	ff 15 20 11 40 00    	call   DWORD PTR ds:0x401120
 113457c:	8b 5d 18             	mov    ebx,DWORD PTR [ebp+0x18]
 113457f:	8d 8d 4c ff ff ff    	lea    ecx,[ebp-0xb4]
 1134585:	8b d3                	mov    edx,ebx
 1134587:	89 bd 64 ff ff ff    	mov    DWORD PTR [ebp-0x9c],edi
 113458d:	c7 85 5c ff ff ff 02 	mov    DWORD PTR [ebp-0xa4],0x8002
 1134594:	80 00 00 
 1134597:	ff d6                	call   esi
 1134599:	8d 8d 5c ff ff ff    	lea    ecx,[ebp-0xa4]
 113459f:	50                   	push   eax
 11345a0:	51                   	push   ecx
 11345a1:	ff 15 50 11 40 00    	call   DWORD PTR ds:0x401150
 11345a7:	66 85 c0             	test   ax,ax
 11345aa:	74 30                	je     0x11345dc
 11345ac:	68 00 c0 58 c0       	push   0xc058c000
 11345b1:	57                   	push   edi
 11345b2:	68 00 00 24 40       	push   0x40240000
 11345b7:	57                   	push   edi
 11345b8:	ff 15 48 12 40 00    	call   DWORD PTR ds:0x401248
 11345be:	dd 9d 64 ff ff ff    	fstp   QWORD PTR [ebp-0x9c]
 11345c4:	8d 95 5c ff ff ff    	lea    edx,[ebp-0xa4]
 11345ca:	8b cb                	mov    ecx,ebx
 11345cc:	c7 85 5c ff ff ff 05 	mov    DWORD PTR [ebp-0xa4],0x5
 11345d3:	00 00 00 
 11345d6:	ff 15 20 11 40 00    	call   DWORD PTR ds:0x401120
 11345dc:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
 11345df:	8d 8d 5c ff ff ff    	lea    ecx,[ebp-0xa4]
 11345e5:	ff d6                	call   esi
 11345e7:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
 11345ea:	50                   	push   eax
 11345eb:	8d 8d 4c ff ff ff    	lea    ecx,[ebp-0xb4]
 11345f1:	ff d6                	call   esi
 11345f3:	8b 3d a0 11 40 00    	mov    edi,DWORD PTR ds:0x4011a0
 11345f9:	8d 55 cc             	lea    edx,[ebp-0x34]
 11345fc:	50                   	push   eax
 11345fd:	52                   	push   edx
 11345fe:	ff d7                	call   edi
 1134600:	8b 55 10             	mov    edx,DWORD PTR [ebp+0x10]
 1134603:	50                   	push   eax
 1134604:	8d 8d 3c ff ff ff    	lea    ecx,[ebp-0xc4]
 113460a:	ff d6                	call   esi
 113460c:	50                   	push   eax
 113460d:	8b d3                	mov    edx,ebx
 113460f:	8d 8d 2c ff ff ff    	lea    ecx,[ebp-0xd4]
 1134615:	ff d6                	call   esi
 1134617:	50                   	push   eax
 1134618:	8d 45 bc             	lea    eax,[ebp-0x44]
 113461b:	50                   	push   eax
 113461c:	ff d7                	call   edi
 113461e:	8d 4d ac             	lea    ecx,[ebp-0x54]
 1134621:	50                   	push   eax
 1134622:	51                   	push   ecx
 1134623:	ff 15 70 12 40 00    	call   DWORD PTR ds:0x401270
 1134629:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
 113462c:	50                   	push   eax
 113462d:	8d 8d 1c ff ff ff    	lea    ecx,[ebp-0xe4]
 1134633:	ff d6                	call   esi
 1134635:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
 1134638:	50                   	push   eax
 1134639:	8d 8d 0c ff ff ff    	lea    ecx,[ebp-0xf4]
 113463f:	ff d6                	call   esi
 1134641:	8d 55 9c             	lea    edx,[ebp-0x64]
 1134644:	50                   	push   eax
 1134645:	52                   	push   edx
 1134646:	ff d7                	call   edi
 1134648:	50                   	push   eax
 1134649:	8b d3                	mov    edx,ebx
 113464b:	8d 8d fc fe ff ff    	lea    ecx,[ebp-0x104]
 1134651:	ff d6                	call   esi
 1134653:	50                   	push   eax
 1134654:	8b d3                	mov    edx,ebx
 1134656:	8d 8d ec fe ff ff    	lea    ecx,[ebp-0x114]
 113465c:	ff d6                	call   esi
 113465e:	50                   	push   eax
 113465f:	8d 45 8c             	lea    eax,[ebp-0x74]
 1134662:	50                   	push   eax
 1134663:	ff d7                	call   edi
 1134665:	8d 8d 7c ff ff ff    	lea    ecx,[ebp-0x84]
 113466b:	50                   	push   eax
 113466c:	51                   	push   ecx
 113466d:	ff 15 70 12 40 00    	call   DWORD PTR ds:0x401270
 1134673:	8d 95 6c ff ff ff    	lea    edx,[ebp-0x94]
 1134679:	50                   	push   eax
 113467a:	52                   	push   edx
 113467b:	ff 15 c0 11 40 00    	call   DWORD PTR ds:0x4011c0
 1134681:	8b d0                	mov    edx,eax
 1134683:	8d 4d dc             	lea    ecx,[ebp-0x24]
 1134686:	ff 15 18 10 40 00    	call   DWORD PTR ds:0x401018
 113468c:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
 1134692:	8d 4d ac             	lea    ecx,[ebp-0x54]
 1134695:	50                   	push   eax
 1134696:	51                   	push   ecx
 1134697:	6a 02                	push   0x2
 1134699:	ff 15 48 10 40 00    	call   DWORD PTR ds:0x401048
 113469f:	83 c4 0c             	add    esp,0xc
 11346a2:	9b                   	fwait
 11346a3:	68 e8 46 13 01       	push   0x11346e8
 11346a8:	eb 3d                	jmp    0x11346e7
 11346aa:	f6 45 fc 04          	test   BYTE PTR [ebp-0x4],0x4
 11346ae:	74 09                	je     0x11346b9
 11346b0:	8d 4d dc             	lea    ecx,[ebp-0x24]
 11346b3:	ff 15 24 10 40 00    	call   DWORD PTR ds:0x401024
 11346b9:	8d 95 6c ff ff ff    	lea    edx,[ebp-0x94]
 11346bf:	8d 85 7c ff ff ff    	lea    eax,[ebp-0x84]
 11346c5:	52                   	push   edx
 11346c6:	8d 4d 8c             	lea    ecx,[ebp-0x74]
 11346c9:	50                   	push   eax
 11346ca:	8d 55 9c             	lea    edx,[ebp-0x64]
 11346cd:	51                   	push   ecx
 11346ce:	8d 45 ac             	lea    eax,[ebp-0x54]
 11346d1:	52                   	push   edx
 11346d2:	8d 4d bc             	lea    ecx,[ebp-0x44]
 11346d5:	50                   	push   eax
 11346d6:	8d 55 cc             	lea    edx,[ebp-0x34]
 11346d9:	51                   	push   ecx
 11346da:	52                   	push   edx
 11346db:	6a 07                	push   0x7
 11346dd:	ff 15 48 10 40 00    	call   DWORD PTR ds:0x401048
 11346e3:	83 c4 20             	add    esp,0x20
 11346e6:	c3                   	ret
 11346e7:	c3                   	ret
 11346e8:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 11346eb:	8b 55 dc             	mov    edx,DWORD PTR [ebp-0x24]
 11346ee:	8b c8                	mov    ecx,eax
 11346f0:	5f                   	pop    edi
 11346f1:	5e                   	pop    esi
 11346f2:	5b                   	pop    ebx
 11346f3:	89 11                	mov    DWORD PTR [ecx],edx
 11346f5:	8b 55 e0             	mov    edx,DWORD PTR [ebp-0x20]
 11346f8:	89 51 04             	mov    DWORD PTR [ecx+0x4],edx
 11346fb:	8b 55 e4             	mov    edx,DWORD PTR [ebp-0x1c]
 11346fe:	89 51 08             	mov    DWORD PTR [ecx+0x8],edx
 1134701:	8b 55 e8             	mov    edx,DWORD PTR [ebp-0x18]
 1134704:	89 51 0c             	mov    DWORD PTR [ecx+0xc],edx
 1134707:	8b 4d ec             	mov    ecx,DWORD PTR [ebp-0x14]
 113470a:	64 89 0d 00 00 00 00 	mov    DWORD PTR fs:0x0,ecx
 1134711:	8b e5                	mov    esp,ebp
 1134713:	5d                   	pop    ebp
 1134714:	c2 14 00             	ret    0x14
 1134717:	90                   	nop
 1134718:	90                   	nop
 1134719:	90                   	nop
 113471a:	90                   	nop
 113471b:	90                   	nop
 113471c:	90                   	nop
 113471d:	90                   	nop
 113471e:	90                   	nop
 113471f:	90                   	nop
 1134720:	55                   	push   ebp
 1134721:	8b ec                	mov    ebp,esp
 1134723:	83 ec 0c             	sub    esp,0xc
 1134726:	68 86 71 41 00       	push   0x417186
 113472b:	64 a1 00 00 00 00    	mov    eax,fs:0x0
 1134731:	50                   	push   eax
 1134732:	64 89 25 00 00 00 00 	mov    DWORD PTR fs:0x0,esp
 1134739:	81 ec 08 01 00 00    	sub    esp,0x108
 113473f:	53                   	push   ebx
 1134740:	56                   	push   esi
 1134741:	57                   	push   edi
 1134742:	89 65 f4             	mov    DWORD PTR [ebp-0xc],esp
 1134745:	c7 45 f8 20 6f 41 00 	mov    DWORD PTR [ebp-0x8],0x416f20
 113474c:	8b 5d 14             	mov    ebx,DWORD PTR [ebp+0x14]
 113474f:	8b 3d 20 10 40 00    	mov    edi,DWORD PTR ds:0x401020
 1134755:	33 f6                	xor    esi,esi
 1134757:	8b d3                	mov    edx,ebx
 1134759:	8d 8d 4c ff ff ff    	lea    ecx,[ebp-0xb4]
 113475f:	89 75 dc             	mov    DWORD PTR [ebp-0x24],esi
 1134762:	89 75 cc             	mov    DWORD PTR [ebp-0x34],esi
 1134765:	89 75 bc             	mov    DWORD PTR [ebp-0x44],esi
 1134768:	89 75 ac             	mov    DWORD PTR [ebp-0x54],esi
 113476b:	89 75 9c             	mov    DWORD PTR [ebp-0x64],esi
 113476e:	89 75 8c             	mov    DWORD PTR [ebp-0x74],esi
 1134771:	89 b5 7c ff ff ff    	mov    DWORD PTR [ebp-0x84],esi
 1134777:	89 b5 6c ff ff ff    	mov    DWORD PTR [ebp-0x94],esi
 113477d:	89 b5 4c ff ff ff    	mov    DWORD PTR [ebp-0xb4],esi
 1134783:	89 b5 3c ff ff ff    	mov    DWORD PTR [ebp-0xc4],esi
 1134789:	89 b5 2c ff ff ff    	mov    DWORD PTR [ebp-0xd4],esi
 113478f:	89 b5 1c ff ff ff    	mov    DWORD PTR [ebp-0xe4],esi
 1134795:	89 b5 0c ff ff ff    	mov    DWORD PTR [ebp-0xf4],esi
 113479b:	89 b5 fc fe ff ff    	mov    DWORD PTR [ebp-0x104],esi
 11347a1:	89 b5 ec fe ff ff    	mov    DWORD PTR [ebp-0x114],esi
 11347a7:	89 b5 64 ff ff ff    	mov    DWORD PTR [ebp-0x9c],esi
 11347ad:	c7 85 5c ff ff ff 02 	mov    DWORD PTR [ebp-0xa4],0x8002
 11347b4:	80 00 00 
 11347b7:	ff d7                	call   edi
 11347b9:	50                   	push   eax
 11347ba:	8d 85 5c ff ff ff    	lea    eax,[ebp-0xa4]
 11347c0:	50                   	push   eax
 11347c1:	ff 15 50 11 40 00    	call   DWORD PTR ds:0x401150
 11347c7:	66 85 c0             	test   ax,ax
 11347ca:	74 30                	je     0x11347fc
 11347cc:	68 00 c0 58 c0       	push   0xc058c000
 11347d1:	56                   	push   esi
 11347d2:	68 00 00 24 40       	push   0x40240000
 11347d7:	56                   	push   esi
 11347d8:	ff 15 48 12 40 00    	call   DWORD PTR ds:0x401248
 11347de:	dd 9d 64 ff ff ff    	fstp   QWORD PTR [ebp-0x9c]
 11347e4:	8d 95 5c ff ff ff    	lea    edx,[ebp-0xa4]
 11347ea:	8b cb                	mov    ecx,ebx
 11347ec:	c7 85 5c ff ff ff 05 	mov    DWORD PTR [ebp-0xa4],0x5
 11347f3:	00 00 00 
 11347f6:	ff 15 20 11 40 00    	call   DWORD PTR ds:0x401120
 11347fc:	8b 5d 18             	mov    ebx,DWORD PTR [ebp+0x18]
 11347ff:	8d 8d 4c ff ff ff    	lea    ecx,[ebp-0xb4]
 1134805:	8b d3                	mov    edx,ebx
 1134807:	89 b5 64 ff ff ff    	mov    DWORD PTR [ebp-0x9c],esi
 113480d:	c7 85 5c ff ff ff 02 	mov    DWORD PTR [ebp-0xa4],0x8002
 1134814:	80 00 00 
 1134817:	ff d7                	call   edi
 1134819:	8d 8d 5c ff ff ff    	lea    ecx,[ebp-0xa4]
 113481f:	50                   	push   eax
 1134820:	51                   	push   ecx
 1134821:	ff 15 50 11 40 00    	call   DWORD PTR ds:0x401150
 1134827:	66 85 c0             	test   ax,ax
 113482a:	74 30                	je     0x113485c
 113482c:	68 00 c0 58 c0       	push   0xc058c000
 1134831:	56                   	push   esi
 1134832:	68 00 00 24 40       	push   0x40240000
 1134837:	56                   	push   esi
 1134838:	ff 15 48 12 40 00    	call   DWORD PTR ds:0x401248
 113483e:	dd 9d 64 ff ff ff    	fstp   QWORD PTR [ebp-0x9c]
 1134844:	8d 95 5c ff ff ff    	lea    edx,[ebp-0xa4]
 113484a:	8b cb                	mov    ecx,ebx
 113484c:	c7 85 5c ff ff ff 05 	mov    DWORD PTR [ebp-0xa4],0x5
 1134853:	00 00 00 
 1134856:	ff 15 20 11 40 00    	call   DWORD PTR ds:0x401120
 113485c:	8b 55 10             	mov    edx,DWORD PTR [ebp+0x10]
 113485f:	8d 8d 5c ff ff ff    	lea    ecx,[ebp-0xa4]
 1134865:	ff d7                	call   edi
 1134867:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
 113486a:	50                   	push   eax
 113486b:	8d 8d 4c ff ff ff    	lea    ecx,[ebp-0xb4]
 1134871:	ff d7                	call   edi
 1134873:	8b 35 a0 11 40 00    	mov    esi,DWORD PTR ds:0x4011a0
 1134879:	8d 55 cc             	lea    edx,[ebp-0x34]
 113487c:	50                   	push   eax
 113487d:	52                   	push   edx
 113487e:	ff d6                	call   esi
 1134880:	8b 55 0c             	mov    edx,DWORD PTR [ebp+0xc]
 1134883:	50                   	push   eax
 1134884:	8d 8d 3c ff ff ff    	lea    ecx,[ebp-0xc4]
 113488a:	ff d7                	call   edi
 113488c:	50                   	push   eax
 113488d:	8b d3                	mov    edx,ebx
 113488f:	8d 8d 2c ff ff ff    	lea    ecx,[ebp-0xd4]
 1134895:	ff d7                	call   edi
 1134897:	50                   	push   eax
 1134898:	8d 45 bc             	lea    eax,[ebp-0x44]
 113489b:	50                   	push   eax
 113489c:	ff d6                	call   esi
 113489e:	8d 4d ac             	lea    ecx,[ebp-0x54]
 11348a1:	50                   	push   eax
 11348a2:	51                   	push   ecx
 11348a3:	ff 15 04 10 40 00    	call   DWORD PTR ds:0x401004
 11348a9:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
 11348ac:	50                   	push   eax
 11348ad:	8d 8d 1c ff ff ff    	lea    ecx,[ebp-0xe4]
 11348b3:	ff d7                	call   edi
 11348b5:	8b 55 14             	mov    edx,DWORD PTR [ebp+0x14]
 11348b8:	50                   	push   eax
 11348b9:	8d 8d 0c ff ff ff    	lea    ecx,[ebp-0xf4]
 11348bf:	ff d7                	call   edi
 11348c1:	8d 55 9c             	lea    edx,[ebp-0x64]
 11348c4:	50                   	push   eax
 11348c5:	52                   	push   edx
 11348c6:	ff d6                	call   esi
 11348c8:	50                   	push   eax
 11348c9:	8b d3                	mov    edx,ebx
 11348cb:	8d 8d fc fe ff ff    	lea    ecx,[ebp-0x104]
 11348d1:	ff d7                	call   edi
 11348d3:	50                   	push   eax
 11348d4:	8b d3                	mov    edx,ebx
 11348d6:	8d 8d ec fe ff ff    	lea    ecx,[ebp-0x114]
 11348dc:	ff d7                	call   edi
 11348de:	50                   	push   eax
 11348df:	8d 45 8c             	lea    eax,[ebp-0x74]
 11348e2:	50                   	push   eax
 11348e3:	ff d6                	call   esi
 11348e5:	8d 8d 7c ff ff ff    	lea    ecx,[ebp-0x84]
 11348eb:	50                   	push   eax
 11348ec:	51                   	push   ecx
 11348ed:	ff 15 70 12 40 00    	call   DWORD PTR ds:0x401270
 11348f3:	8d 95 6c ff ff ff    	lea    edx,[ebp-0x94]
 11348f9:	50                   	push   eax
 11348fa:	52                   	push   edx
 11348fb:	ff 15 c0 11 40 00    	call   DWORD PTR ds:0x4011c0
 1134901:	8b d0                	mov    edx,eax
 1134903:	8d 4d dc             	lea    ecx,[ebp-0x24]
 1134906:	ff 15 18 10 40 00    	call   DWORD PTR ds:0x401018
 113490c:	8d 8d 7c ff ff ff    	lea    ecx,[ebp-0x84]
 1134912:	ff 15 24 10 40 00    	call   DWORD PTR ds:0x401024
 1134918:	9b                   	fwait
 1134919:	68 5e 49 13 01       	push   0x113495e
 113491e:	eb 3d                	jmp    0x113495d
 1134920:	f6 45 fc 04          	test   BYTE PTR [ebp-0x4],0x4
 1134924:	74 09                	je     0x113492f
 1134926:	8d 4d dc             	lea    ecx,[ebp-0x24]
 1134929:	ff 15 24 10 40 00    	call   DWORD PTR ds:0x401024
 113492f:	8d 85 6c ff ff ff    	lea    eax,[ebp-0x94]
 1134935:	8d 8d 7c ff ff ff    	lea    ecx,[ebp-0x84]
 113493b:	50                   	push   eax
 113493c:	8d 55 8c             	lea    edx,[ebp-0x74]
 113493f:	51                   	push   ecx
 1134940:	8d 45 9c             	lea    eax,[ebp-0x64]
 1134943:	52                   	push   edx
 1134944:	8d 4d ac             	lea    ecx,[ebp-0x54]
 1134947:	50                   	push   eax
 1134948:	8d 55 bc             	lea    edx,[ebp-0x44]
 113494b:	51                   	push   ecx
 113494c:	8d 45 cc             	lea    eax,[ebp-0x34]
 113494f:	52                   	push   edx
 1134950:	50                   	push   eax
 1134951:	6a 07                	push   0x7
 1134953:	ff 15 48 10 40 00    	call   DWORD PTR ds:0x401048
 1134959:	83 c4 20             	add    esp,0x20
 113495c:	c3                   	ret
 113495d:	c3                   	ret
 113495e:	8b 45 08             	mov    eax,DWORD PTR [ebp+0x8]
 1134961:	8b 55 dc             	mov    edx,DWORD PTR [ebp-0x24]
 1134964:	8b c8                	mov    ecx,eax
 1134966:	5f                   	pop    edi
 1134967:	5e                   	pop    esi
 1134968:	5b                   	pop    ebx
 1134969:	89 11                	mov    DWORD PTR [ecx],edx
 113496b:	8b 55 e0             	mov    edx,DWORD PTR [ebp-0x20]
 113496e:	89 51 04             	mov    DWORD PTR [ecx+0x4],edx
 1134971:	8b 55 e4             	mov    edx,DWORD PTR [ebp-0x1c]
 1134974:	89 51 08             	mov    DWORD PTR [ecx+0x8],edx
 1134977:	8b 55 e8             	mov    edx,DWORD PTR [ebp-0x18]
 113497a:	89 51 0c             	mov    DWORD PTR [ecx+0xc],edx
 113497d:	8b 4d ec             	mov    ecx,DWORD PTR [ebp-0x14]
 1134980:	64 89 0d 00 00 00 00 	mov    DWORD PTR fs:0x0,ecx
 1134987:	8b e5                	mov    esp,ebp
 1134989:	5d                   	pop    ebp
 113498a:	c2 14 00             	ret    0x14
 113498d:	90                   	nop
 113498e:	90                   	nop
 113498f:	90                   	nop
