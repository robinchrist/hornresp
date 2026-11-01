
analysis/native-oracle/image.bin:     file format binary


Disassembly of section .data:

010fa3b0 <.data+0xcfa3b0>:
 10fa3b0:	55                   	push   %ebp
 10fa3b1:	8b ec                	mov    %esp,%ebp
 10fa3b3:	83 ec 08             	sub    $0x8,%esp
 10fa3b6:	68 86 71 41 00       	push   $0x417186
 10fa3bb:	64 a1 00 00 00 00    	mov    %fs:0x0,%eax
 10fa3c1:	50                   	push   %eax
 10fa3c2:	64 89 25 00 00 00 00 	mov    %esp,%fs:0x0
 10fa3c9:	81 ec f0 01 00 00    	sub    $0x1f0,%esp
 10fa3cf:	53                   	push   %ebx
 10fa3d0:	56                   	push   %esi
 10fa3d1:	57                   	push   %edi
 10fa3d2:	89 65 f8             	mov    %esp,-0x8(%ebp)
 10fa3d5:	c7 45 fc 98 5e 41 00 	movl   $0x415e98,-0x4(%ebp)
 10fa3dc:	a1 38 72 18 01       	mov    0x1187238,%eax
 10fa3e1:	33 f6                	xor    %esi,%esi
 10fa3e3:	8b 3d 84 11 40 00    	mov    0x401184,%edi
 10fa3e9:	40                   	inc    %eax
 10fa3ea:	6a f8                	push   $0xfffffff8
 10fa3ec:	50                   	push   %eax
 10fa3ed:	6a 01                	push   $0x1
 10fa3ef:	6a 0c                	push   $0xc
 10fa3f1:	68 bc 87 18 01       	push   $0x11887bc
 10fa3f6:	6a 10                	push   $0x10
 10fa3f8:	68 80 08 00 00       	push   $0x880
 10fa3fd:	89 75 e0             	mov    %esi,-0x20(%ebp)
 10fa400:	89 75 d0             	mov    %esi,-0x30(%ebp)
 10fa403:	89 75 bc             	mov    %esi,-0x44(%ebp)
 10fa406:	89 75 ac             	mov    %esi,-0x54(%ebp)
 10fa409:	89 75 9c             	mov    %esi,-0x64(%ebp)
 10fa40c:	89 75 8c             	mov    %esi,-0x74(%ebp)
 10fa40f:	89 75 84             	mov    %esi,-0x7c(%ebp)
 10fa412:	89 b5 74 ff ff ff    	mov    %esi,-0x8c(%ebp)
 10fa418:	89 b5 64 ff ff ff    	mov    %esi,-0x9c(%ebp)
 10fa41e:	89 b5 54 ff ff ff    	mov    %esi,-0xac(%ebp)
 10fa424:	89 b5 44 ff ff ff    	mov    %esi,-0xbc(%ebp)
 10fa42a:	89 b5 34 ff ff ff    	mov    %esi,-0xcc(%ebp)
 10fa430:	89 b5 24 ff ff ff    	mov    %esi,-0xdc(%ebp)
 10fa436:	89 b5 14 ff ff ff    	mov    %esi,-0xec(%ebp)
 10fa43c:	89 b5 04 ff ff ff    	mov    %esi,-0xfc(%ebp)
 10fa442:	89 b5 f4 fe ff ff    	mov    %esi,-0x10c(%ebp)
 10fa448:	89 b5 e4 fe ff ff    	mov    %esi,-0x11c(%ebp)
 10fa44e:	89 b5 d4 fe ff ff    	mov    %esi,-0x12c(%ebp)
 10fa454:	89 b5 c4 fe ff ff    	mov    %esi,-0x13c(%ebp)
 10fa45a:	89 b5 b4 fe ff ff    	mov    %esi,-0x14c(%ebp)
 10fa460:	89 b5 a4 fe ff ff    	mov    %esi,-0x15c(%ebp)
 10fa466:	89 b5 94 fe ff ff    	mov    %esi,-0x16c(%ebp)
 10fa46c:	89 b5 84 fe ff ff    	mov    %esi,-0x17c(%ebp)
 10fa472:	89 b5 74 fe ff ff    	mov    %esi,-0x18c(%ebp)
 10fa478:	89 b5 64 fe ff ff    	mov    %esi,-0x19c(%ebp)
 10fa47e:	89 b5 54 fe ff ff    	mov    %esi,-0x1ac(%ebp)
 10fa484:	66 c7 05 00 88 18 01 	movw   $0xffff,0x1188800
 10fa48b:	ff ff 
 10fa48d:	ff d7                	call   *%edi
 10fa48f:	8b 0d 38 72 18 01    	mov    0x1187238,%ecx
 10fa495:	6a f6                	push   $0xfffffff6
 10fa497:	41                   	inc    %ecx
 10fa498:	51                   	push   %ecx
 10fa499:	6a 01                	push   $0x1
 10fa49b:	6a 0c                	push   $0xc
 10fa49d:	68 38 88 18 01       	push   $0x1188838
 10fa4a2:	6a 10                	push   $0x10
 10fa4a4:	68 80 08 00 00       	push   $0x880
 10fa4a9:	ff d7                	call   *%edi
 10fa4ab:	8b 15 38 72 18 01    	mov    0x1187238,%edx
 10fa4b1:	6a f8                	push   $0xfffffff8
 10fa4b3:	42                   	inc    %edx
 10fa4b4:	52                   	push   %edx
 10fa4b5:	6a 01                	push   $0x1
 10fa4b7:	6a 0c                	push   $0xc
 10fa4b9:	68 3c 88 18 01       	push   $0x118883c
 10fa4be:	6a 10                	push   $0x10
 10fa4c0:	68 80 08 00 00       	push   $0x880
 10fa4c5:	ff d7                	call   *%edi
 10fa4c7:	a1 60 77 18 01       	mov    0x1187760,%eax
 10fa4cc:	8b 0d 64 77 18 01    	mov    0x1187764,%ecx
 10fa4d2:	89 85 9c fe ff ff    	mov    %eax,-0x164(%ebp)
 10fa4d8:	a1 00 83 18 01       	mov    0x1188300,%eax
 10fa4dd:	c7 85 ac fe ff ff b4 	movl   $0xb4,-0x154(%ebp)
 10fa4e4:	00 00 00 
 10fa4e7:	c7 85 a4 fe ff ff 02 	movl   $0x2,-0x15c(%ebp)
 10fa4ee:	00 00 00 
 10fa4f1:	89 8d a0 fe ff ff    	mov    %ecx,-0x160(%ebp)
 10fa4f7:	c7 85 94 fe ff ff 05 	movl   $0x5,-0x16c(%ebp)
 10fa4fe:	00 00 00 
 10fa501:	8b 50 14             	mov    0x14(%eax),%edx
 10fa504:	8b 58 1c             	mov    0x1c(%eax),%ebx
 10fa507:	83 c2 0a             	add    $0xa,%edx
 10fa50a:	b9 05 00 00 00       	mov    $0x5,%ecx
 10fa50f:	0f af 50 18          	imul   0x18(%eax),%edx
 10fa513:	2b ca                	sub    %edx,%ecx
 10fa515:	83 c4 54             	add    $0x54,%esp
 10fa518:	2b cb                	sub    %ebx,%ecx
 10fa51a:	c1 e1 04             	shl    $0x4,%ecx
 10fa51d:	8b 50 0c             	mov    0xc(%eax),%edx
 10fa520:	8b 3d c0 11 40 00    	mov    0x4011c0,%edi
 10fa526:	03 ca                	add    %edx,%ecx
 10fa528:	8d 95 a4 fe ff ff    	lea    -0x15c(%ebp),%edx
 10fa52e:	51                   	push   %ecx
 10fa52f:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
 10fa535:	52                   	push   %edx
 10fa536:	50                   	push   %eax
 10fa537:	ff d7                	call   *%edi
 10fa539:	8d 8d 94 fe ff ff    	lea    -0x16c(%ebp),%ecx
 10fa53f:	50                   	push   %eax
 10fa540:	8d 95 54 ff ff ff    	lea    -0xac(%ebp),%edx
 10fa546:	51                   	push   %ecx
 10fa547:	52                   	push   %edx
 10fa548:	ff 15 a0 11 40 00    	call   *0x4011a0
 10fa54e:	8b d0                	mov    %eax,%edx
 10fa550:	a1 38 88 18 01       	mov    0x1188838,%eax
 10fa555:	8b 48 14             	mov    0x14(%eax),%ecx
 10fa558:	83 c1 0a             	add    $0xa,%ecx
 10fa55b:	c1 e1 04             	shl    $0x4,%ecx
 10fa55e:	8b d9                	mov    %ecx,%ebx
 10fa560:	8b 48 0c             	mov    0xc(%eax),%ecx
 10fa563:	2b cb                	sub    %ebx,%ecx
 10fa565:	8b 1d 18 10 40 00    	mov    0x401018,%ebx
 10fa56b:	ff d3                	call   *%ebx
 10fa56d:	a1 64 77 18 01       	mov    0x1187764,%eax
 10fa572:	8b 15 60 77 18 01    	mov    0x1187760,%edx
 10fa578:	89 85 a0 fe ff ff    	mov    %eax,-0x160(%ebp)
 10fa57e:	a1 00 83 18 01       	mov    0x1188300,%eax
 10fa583:	c7 85 ac fe ff ff b4 	movl   $0xb4,-0x154(%ebp)
 10fa58a:	00 00 00 
 10fa58d:	c7 85 a4 fe ff ff 02 	movl   $0x2,-0x15c(%ebp)
 10fa594:	00 00 00 
 10fa597:	89 95 9c fe ff ff    	mov    %edx,-0x164(%ebp)
 10fa59d:	c7 85 94 fe ff ff 05 	movl   $0x5,-0x16c(%ebp)
 10fa5a4:	00 00 00 
 10fa5a7:	8b 48 14             	mov    0x14(%eax),%ecx
 10fa5aa:	ba 05 00 00 00       	mov    $0x5,%edx
 10fa5af:	83 c1 09             	add    $0x9,%ecx
 10fa5b2:	0f af 48 18          	imul   0x18(%eax),%ecx
 10fa5b6:	2b d1                	sub    %ecx,%edx
 10fa5b8:	8b 48 1c             	mov    0x1c(%eax),%ecx
 10fa5bb:	2b d1                	sub    %ecx,%edx
 10fa5bd:	8b 48 0c             	mov    0xc(%eax),%ecx
 10fa5c0:	c1 e2 04             	shl    $0x4,%edx
 10fa5c3:	03 d1                	add    %ecx,%edx
 10fa5c5:	8d 85 a4 fe ff ff    	lea    -0x15c(%ebp),%eax
 10fa5cb:	52                   	push   %edx
 10fa5cc:	8d 8d 64 ff ff ff    	lea    -0x9c(%ebp),%ecx
 10fa5d2:	50                   	push   %eax
 10fa5d3:	51                   	push   %ecx
 10fa5d4:	ff d7                	call   *%edi
 10fa5d6:	50                   	push   %eax
 10fa5d7:	8d 95 94 fe ff ff    	lea    -0x16c(%ebp),%edx
 10fa5dd:	8d 85 54 ff ff ff    	lea    -0xac(%ebp),%eax
 10fa5e3:	52                   	push   %edx
 10fa5e4:	50                   	push   %eax
 10fa5e5:	ff 15 a0 11 40 00    	call   *0x4011a0
 10fa5eb:	8b d0                	mov    %eax,%edx
 10fa5ed:	a1 38 88 18 01       	mov    0x1188838,%eax
 10fa5f2:	8b 48 14             	mov    0x14(%eax),%ecx
 10fa5f5:	83 c1 09             	add    $0x9,%ecx
 10fa5f8:	c1 e1 04             	shl    $0x4,%ecx
 10fa5fb:	8b f9                	mov    %ecx,%edi
 10fa5fd:	8b 48 0c             	mov    0xc(%eax),%ecx
 10fa600:	2b cf                	sub    %edi,%ecx
 10fa602:	ff d3                	call   *%ebx
 10fa604:	66 39 35 28 84 18 01 	cmp    %si,0x1188428
 10fa60b:	75 1c                	jne    0x10fa629
 10fa60d:	66 39 35 2a 84 18 01 	cmp    %si,0x118842a
 10fa614:	75 13                	jne    0x10fa629
 10fa616:	b8 02 00 00 00       	mov    $0x2,%eax
 10fa61b:	89 85 ac fe ff ff    	mov    %eax,-0x154(%ebp)
 10fa621:	89 85 a4 fe ff ff    	mov    %eax,-0x15c(%ebp)
 10fa627:	eb 14                	jmp    0x10fa63d
 10fa629:	c7 85 ac fe ff ff 01 	movl   $0x1,-0x154(%ebp)
 10fa630:	00 00 00 
 10fa633:	c7 85 a4 fe ff ff 02 	movl   $0x2,-0x15c(%ebp)
 10fa63a:	00 00 00 
 10fa63d:	8d 95 a4 fe ff ff    	lea    -0x15c(%ebp),%edx
 10fa643:	8d 4d 8c             	lea    -0x74(%ebp),%ecx
 10fa646:	ff d3                	call   *%ebx
 10fa648:	8b 15 38 72 18 01    	mov    0x1187238,%edx
 10fa64e:	bf f8 ff ff ff       	mov    $0xfffffff8,%edi
 10fa653:	42                   	inc    %edx
 10fa654:	89 95 4c fe ff ff    	mov    %edx,-0x1b4(%ebp)
 10fa65a:	3b bd 4c fe ff ff    	cmp    -0x1b4(%ebp),%edi
 10fa660:	0f 8f bf 02 00 00    	jg     0x10fa925
 10fa666:	8b 0d 38 88 18 01    	mov    0x1188838,%ecx
 10fa66c:	8b 35 fc 82 18 01    	mov    0x11882fc,%esi
 10fa672:	8b c7                	mov    %edi,%eax
 10fa674:	8b 51 14             	mov    0x14(%ecx),%edx
 10fa677:	2b c2                	sub    %edx,%eax
 10fa679:	8b 51 0c             	mov    0xc(%ecx),%edx
 10fa67c:	8b cf                	mov    %edi,%ecx
 10fa67e:	2b 4e 14             	sub    0x14(%esi),%ecx
 10fa681:	8b f7                	mov    %edi,%esi
 10fa683:	8b 0d fc 82 18 01    	mov    0x11882fc,%ecx
 10fa689:	2b 71 14             	sub    0x14(%ecx),%esi
 10fa68c:	8b 49 0c             	mov    0xc(%ecx),%ecx
 10fa68f:	89 8d 0c fe ff ff    	mov    %ecx,-0x1f4(%ebp)
 10fa695:	8b c8                	mov    %eax,%ecx
 10fa697:	c1 e1 04             	shl    $0x4,%ecx
 10fa69a:	83 c0 fe             	add    $0xfffffffe,%eax
 10fa69d:	c1 e0 04             	shl    $0x4,%eax
 10fa6a0:	8d 4c 11 f0          	lea    -0x10(%ecx,%edx,1),%ecx
 10fa6a4:	03 c2                	add    %edx,%eax
 10fa6a6:	51                   	push   %ecx
 10fa6a7:	8d 95 64 ff ff ff    	lea    -0x9c(%ebp),%edx
 10fa6ad:	50                   	push   %eax
 10fa6ae:	52                   	push   %edx
 10fa6af:	ff 15 04 10 40 00    	call   *0x401004
 10fa6b5:	8b ce                	mov    %esi,%ecx
 10fa6b7:	50                   	push   %eax
 10fa6b8:	8b 85 0c fe ff ff    	mov    -0x1f4(%ebp),%eax
 10fa6be:	c1 e1 04             	shl    $0x4,%ecx
 10fa6c1:	8d 54 01 f0          	lea    -0x10(%ecx,%eax,1),%edx
 10fa6c5:	8d 4e fe             	lea    -0x2(%esi),%ecx
 10fa6c8:	c1 e1 04             	shl    $0x4,%ecx
 10fa6cb:	52                   	push   %edx
 10fa6cc:	03 c8                	add    %eax,%ecx
 10fa6ce:	8d 95 54 ff ff ff    	lea    -0xac(%ebp),%edx
 10fa6d4:	51                   	push   %ecx
 10fa6d5:	52                   	push   %edx
 10fa6d6:	ff 15 04 10 40 00    	call   *0x401004
 10fa6dc:	50                   	push   %eax
 10fa6dd:	8d 85 44 ff ff ff    	lea    -0xbc(%ebp),%eax
 10fa6e3:	50                   	push   %eax
 10fa6e4:	ff 15 c0 11 40 00    	call   *0x4011c0
 10fa6ea:	8b ce                	mov    %esi,%ecx
 10fa6ec:	50                   	push   %eax
 10fa6ed:	8b 85 0c fe ff ff    	mov    -0x1f4(%ebp),%eax
 10fa6f3:	c1 e1 04             	shl    $0x4,%ecx
 10fa6f6:	c1 e6 04             	shl    $0x4,%esi
 10fa6f9:	03 c8                	add    %eax,%ecx
 10fa6fb:	8d 54 06 f0          	lea    -0x10(%esi,%eax,1),%edx
 10fa6ff:	51                   	push   %ecx
 10fa700:	8d 85 34 ff ff ff    	lea    -0xcc(%ebp),%eax
 10fa706:	52                   	push   %edx
 10fa707:	50                   	push   %eax
 10fa708:	ff 15 04 10 40 00    	call   *0x401004
 10fa70e:	8b 35 a0 11 40 00    	mov    0x4011a0,%esi
 10fa714:	8d 8d 24 ff ff ff    	lea    -0xdc(%ebp),%ecx
 10fa71a:	50                   	push   %eax
 10fa71b:	51                   	push   %ecx
 10fa71c:	ff d6                	call   *%esi
 10fa71e:	50                   	push   %eax
 10fa71f:	a1 38 88 18 01       	mov    0x1188838,%eax
 10fa724:	8b d7                	mov    %edi,%edx
 10fa726:	8b 48 14             	mov    0x14(%eax),%ecx
 10fa729:	2b d1                	sub    %ecx,%edx
 10fa72b:	8b 48 0c             	mov    0xc(%eax),%ecx
 10fa72e:	4a                   	dec    %edx
 10fa72f:	8d 85 14 ff ff ff    	lea    -0xec(%ebp),%eax
 10fa735:	c1 e2 04             	shl    $0x4,%edx
 10fa738:	03 d1                	add    %ecx,%edx
 10fa73a:	52                   	push   %edx
 10fa73b:	50                   	push   %eax
 10fa73c:	ff 15 70 12 40 00    	call   *0x401270
 10fa742:	8b d0                	mov    %eax,%edx
 10fa744:	8d 4d bc             	lea    -0x44(%ebp),%ecx
 10fa747:	ff d3                	call   *%ebx
 10fa749:	8b 0d 60 77 18 01    	mov    0x1187760,%ecx
 10fa74f:	8b 15 64 77 18 01    	mov    0x1187764,%edx
 10fa755:	89 8d 9c fe ff ff    	mov    %ecx,-0x164(%ebp)
 10fa75b:	c7 85 ac fe ff ff b4 	movl   $0xb4,-0x154(%ebp)
 10fa762:	00 00 00 
 10fa765:	c7 85 a4 fe ff ff 02 	movl   $0x2,-0x15c(%ebp)
 10fa76c:	00 00 00 
 10fa76f:	89 95 a0 fe ff ff    	mov    %edx,-0x160(%ebp)
 10fa775:	b9 05 00 00 00       	mov    $0x5,%ecx
 10fa77a:	a1 60 77 18 01       	mov    0x1187760,%eax
 10fa77f:	89 95 90 fe ff ff    	mov    %edx,-0x170(%ebp)
 10fa785:	89 85 8c fe ff ff    	mov    %eax,-0x174(%ebp)
 10fa78b:	89 85 6c fe ff ff    	mov    %eax,-0x194(%ebp)
 10fa791:	89 85 5c fe ff ff    	mov    %eax,-0x1a4(%ebp)
 10fa797:	8d 45 bc             	lea    -0x44(%ebp),%eax
 10fa79a:	50                   	push   %eax
 10fa79b:	a1 00 83 18 01       	mov    0x1188300,%eax
 10fa7a0:	89 95 70 fe ff ff    	mov    %edx,-0x190(%ebp)
 10fa7a6:	89 95 60 fe ff ff    	mov    %edx,-0x1a0(%ebp)
 10fa7ac:	8b d7                	mov    %edi,%edx
 10fa7ae:	89 8d 94 fe ff ff    	mov    %ecx,-0x16c(%ebp)
 10fa7b4:	89 8d 84 fe ff ff    	mov    %ecx,-0x17c(%ebp)
 10fa7ba:	c7 85 7c fe ff ff b4 	movl   $0xb4,-0x184(%ebp)
 10fa7c1:	00 00 00 
 10fa7c4:	c7 85 74 fe ff ff 02 	movl   $0x2,-0x18c(%ebp)
 10fa7cb:	00 00 00 
 10fa7ce:	89 8d 64 fe ff ff    	mov    %ecx,-0x19c(%ebp)
 10fa7d4:	89 8d 54 fe ff ff    	mov    %ecx,-0x1ac(%ebp)
 10fa7da:	2b 50 14             	sub    0x14(%eax),%edx
 10fa7dd:	0f af 50 18          	imul   0x18(%eax),%edx
 10fa7e1:	2b 50 1c             	sub    0x1c(%eax),%edx
 10fa7e4:	03 d1                	add    %ecx,%edx
 10fa7e6:	8b 48 0c             	mov    0xc(%eax),%ecx
 10fa7e9:	c1 e2 04             	shl    $0x4,%edx
 10fa7ec:	03 d1                	add    %ecx,%edx
 10fa7ee:	8d 85 74 fe ff ff    	lea    -0x18c(%ebp),%eax
 10fa7f4:	52                   	push   %edx
 10fa7f5:	8d 8d 34 ff ff ff    	lea    -0xcc(%ebp),%ecx
 10fa7fb:	50                   	push   %eax
 10fa7fc:	51                   	push   %ecx
 10fa7fd:	ff 15 c0 11 40 00    	call   *0x4011c0
 10fa803:	50                   	push   %eax
 10fa804:	8d 95 64 fe ff ff    	lea    -0x19c(%ebp),%edx
 10fa80a:	8d 85 24 ff ff ff    	lea    -0xdc(%ebp),%eax
 10fa810:	52                   	push   %edx
 10fa811:	50                   	push   %eax
 10fa812:	ff d6                	call   *%esi
 10fa814:	8d 8d 14 ff ff ff    	lea    -0xec(%ebp),%ecx
 10fa81a:	50                   	push   %eax
 10fa81b:	51                   	push   %ecx
 10fa81c:	ff 15 04 10 40 00    	call   *0x401004
 10fa822:	50                   	push   %eax
 10fa823:	8d 55 8c             	lea    -0x74(%ebp),%edx
 10fa826:	8d 85 54 fe ff ff    	lea    -0x1ac(%ebp),%eax
 10fa82c:	52                   	push   %edx
 10fa82d:	8d 8d 04 ff ff ff    	lea    -0xfc(%ebp),%ecx
 10fa833:	50                   	push   %eax
 10fa834:	51                   	push   %ecx
 10fa835:	ff d6                	call   *%esi
 10fa837:	8d 95 f4 fe ff ff    	lea    -0x10c(%ebp),%edx
 10fa83d:	50                   	push   %eax
 10fa83e:	52                   	push   %edx
 10fa83f:	ff 15 c0 11 40 00    	call   *0x4011c0
 10fa845:	8b d0                	mov    %eax,%edx
 10fa847:	8d 8d e4 fe ff ff    	lea    -0x11c(%ebp),%ecx
 10fa84d:	ff d3                	call   *%ebx
 10fa84f:	8d 85 e4 fe ff ff    	lea    -0x11c(%ebp),%eax
 10fa855:	6a 00                	push   $0x0
 10fa857:	8d 8d d4 fe ff ff    	lea    -0x12c(%ebp),%ecx
 10fa85d:	50                   	push   %eax
 10fa85e:	51                   	push   %ecx
 10fa85f:	ff 15 c8 11 40 00    	call   *0x4011c8
 10fa865:	a1 00 83 18 01       	mov    0x1188300,%eax
 10fa86a:	8b d7                	mov    %edi,%edx
 10fa86c:	8b 48 14             	mov    0x14(%eax),%ecx
 10fa86f:	2b d1                	sub    %ecx,%edx
 10fa871:	8b 48 1c             	mov    0x1c(%eax),%ecx
 10fa874:	0f af 50 18          	imul   0x18(%eax),%edx
 10fa878:	2b d1                	sub    %ecx,%edx
 10fa87a:	8b 48 0c             	mov    0xc(%eax),%ecx
 10fa87d:	83 c2 05             	add    $0x5,%edx
 10fa880:	8d 85 a4 fe ff ff    	lea    -0x15c(%ebp),%eax
 10fa886:	c1 e2 04             	shl    $0x4,%edx
 10fa889:	03 d1                	add    %ecx,%edx
 10fa88b:	8d 8d 64 ff ff ff    	lea    -0x9c(%ebp),%ecx
 10fa891:	52                   	push   %edx
 10fa892:	50                   	push   %eax
 10fa893:	51                   	push   %ecx
 10fa894:	ff 15 c0 11 40 00    	call   *0x4011c0
 10fa89a:	8d 95 94 fe ff ff    	lea    -0x16c(%ebp),%edx
 10fa8a0:	50                   	push   %eax
 10fa8a1:	52                   	push   %edx
 10fa8a2:	8d 85 54 ff ff ff    	lea    -0xac(%ebp),%eax
 10fa8a8:	50                   	push   %eax
 10fa8a9:	ff d6                	call   *%esi
 10fa8ab:	8d 4d 8c             	lea    -0x74(%ebp),%ecx
 10fa8ae:	50                   	push   %eax
 10fa8af:	8d 95 84 fe ff ff    	lea    -0x17c(%ebp),%edx
 10fa8b5:	51                   	push   %ecx
 10fa8b6:	8d 85 44 ff ff ff    	lea    -0xbc(%ebp),%eax
 10fa8bc:	52                   	push   %edx
 10fa8bd:	50                   	push   %eax
 10fa8be:	ff d6                	call   *%esi
 10fa8c0:	8d 8d d4 fe ff ff    	lea    -0x12c(%ebp),%ecx
 10fa8c6:	50                   	push   %eax
 10fa8c7:	8d 95 c4 fe ff ff    	lea    -0x13c(%ebp),%edx
 10fa8cd:	51                   	push   %ecx
 10fa8ce:	52                   	push   %edx
 10fa8cf:	ff d6                	call   *%esi
 10fa8d1:	50                   	push   %eax
 10fa8d2:	8d 85 b4 fe ff ff    	lea    -0x14c(%ebp),%eax
 10fa8d8:	50                   	push   %eax
 10fa8d9:	ff 15 70 12 40 00    	call   *0x401270
 10fa8df:	8b d0                	mov    %eax,%edx
 10fa8e1:	a1 38 88 18 01       	mov    0x1188838,%eax
 10fa8e6:	8b cf                	mov    %edi,%ecx
 10fa8e8:	8b 70 14             	mov    0x14(%eax),%esi
 10fa8eb:	2b ce                	sub    %esi,%ecx
 10fa8ed:	8b 70 0c             	mov    0xc(%eax),%esi
 10fa8f0:	c1 e1 04             	shl    $0x4,%ecx
 10fa8f3:	03 ce                	add    %esi,%ecx
 10fa8f5:	ff d3                	call   *%ebx
 10fa8f7:	8d 8d b4 fe ff ff    	lea    -0x14c(%ebp),%ecx
 10fa8fd:	8d 95 d4 fe ff ff    	lea    -0x12c(%ebp),%edx
 10fa903:	51                   	push   %ecx
 10fa904:	8d 85 e4 fe ff ff    	lea    -0x11c(%ebp),%eax
 10fa90a:	52                   	push   %edx
 10fa90b:	50                   	push   %eax
 10fa90c:	6a 03                	push   $0x3
 10fa90e:	ff 15 48 10 40 00    	call   *0x401048
 10fa914:	b8 01 00 00 00       	mov    $0x1,%eax
 10fa919:	83 c4 10             	add    $0x10,%esp
 10fa91c:	03 f8                	add    %eax,%edi
 10fa91e:	33 f6                	xor    %esi,%esi
 10fa920:	e9 35 fd ff ff       	jmp    0x10fa65a
 10fa925:	8b 0d 38 72 18 01    	mov    0x1187238,%ecx
 10fa92b:	89 75 88             	mov    %esi,-0x78(%ebp)
 10fa92e:	41                   	inc    %ecx
 10fa92f:	bf f8 ff ff ff       	mov    $0xfffffff8,%edi
 10fa934:	89 8d 44 fe ff ff    	mov    %ecx,-0x1bc(%ebp)
 10fa93a:	3b bd 44 fe ff ff    	cmp    -0x1bc(%ebp),%edi
 10fa940:	0f 8f 74 01 00 00    	jg     0x10faaba
 10fa946:	8b 0d 00 83 18 01    	mov    0x1188300,%ecx
 10fa94c:	8b c7                	mov    %edi,%eax
 10fa94e:	8b 51 14             	mov    0x14(%ecx),%edx
 10fa951:	2b c2                	sub    %edx,%eax
 10fa953:	8b 51 18             	mov    0x18(%ecx),%edx
 10fa956:	89 95 08 fe ff ff    	mov    %edx,-0x1f8(%ebp)
 10fa95c:	8b 51 1c             	mov    0x1c(%ecx),%edx
 10fa95f:	89 95 04 fe ff ff    	mov    %edx,-0x1fc(%ebp)
 10fa965:	8b 49 0c             	mov    0xc(%ecx),%ecx
 10fa968:	8b d0                	mov    %eax,%edx
 10fa96a:	89 8d 00 fe ff ff    	mov    %ecx,-0x200(%ebp)
 10fa970:	0f af 95 08 fe ff ff 	imul   -0x1f8(%ebp),%edx
 10fa977:	8b 8d 04 fe ff ff    	mov    -0x1fc(%ebp),%ecx
 10fa97d:	2b d1                	sub    %ecx,%edx
 10fa97f:	8b 8d 00 fe ff ff    	mov    -0x200(%ebp),%ecx
 10fa985:	83 c2 05             	add    $0x5,%edx
 10fa988:	c1 e2 04             	shl    $0x4,%edx
 10fa98b:	03 d1                	add    %ecx,%edx
 10fa98d:	48                   	dec    %eax
 10fa98e:	0f af 85 08 fe ff ff 	imul   -0x1f8(%ebp),%eax
 10fa995:	52                   	push   %edx
 10fa996:	8b 95 04 fe ff ff    	mov    -0x1fc(%ebp),%edx
 10fa99c:	2b c2                	sub    %edx,%eax
 10fa99e:	83 c0 05             	add    $0x5,%eax
 10fa9a1:	c1 e0 04             	shl    $0x4,%eax
 10fa9a4:	03 c1                	add    %ecx,%eax
 10fa9a6:	50                   	push   %eax
 10fa9a7:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
 10fa9ad:	50                   	push   %eax
 10fa9ae:	ff 15 04 10 40 00    	call   *0x401004
 10fa9b4:	8b d0                	mov    %eax,%edx
 10fa9b6:	8d 4d 9c             	lea    -0x64(%ebp),%ecx
 10fa9b9:	ff d3                	call   *%ebx
 10fa9bb:	8d 4d 9c             	lea    -0x64(%ebp),%ecx
 10fa9be:	8d 95 a4 fe ff ff    	lea    -0x15c(%ebp),%edx
 10fa9c4:	51                   	push   %ecx
 10fa9c5:	52                   	push   %edx
 10fa9c6:	c7 85 ac fe ff ff b4 	movl   $0xb4,-0x154(%ebp)
 10fa9cd:	00 00 00 
 10fa9d0:	c7 85 a4 fe ff ff 02 	movl   $0x8002,-0x15c(%ebp)
 10fa9d7:	80 00 00 
 10fa9da:	ff 15 00 10 40 00    	call   *0x401000
 10fa9e0:	66 85 c0             	test   %ax,%ax
 10fa9e3:	74 03                	je     0x10fa9e8
 10fa9e5:	ff 45 88             	incl   -0x78(%ebp)
 10fa9e8:	8d 45 9c             	lea    -0x64(%ebp),%eax
 10fa9eb:	8d 8d a4 fe ff ff    	lea    -0x15c(%ebp),%ecx
 10fa9f1:	50                   	push   %eax
 10fa9f2:	51                   	push   %ecx
 10fa9f3:	c7 85 ac fe ff ff 4c 	movl   $0xffffff4c,-0x154(%ebp)
 10fa9fa:	ff ff ff 
 10fa9fd:	c7 85 a4 fe ff ff 02 	movl   $0x8002,-0x15c(%ebp)
 10faa04:	80 00 00 
 10faa07:	ff 15 0c 11 40 00    	call   *0x40110c
 10faa0d:	66 85 c0             	test   %ax,%ax
 10faa10:	74 03                	je     0x10faa15
 10faa12:	ff 4d 88             	decl   -0x78(%ebp)
 10faa15:	8b 45 88             	mov    -0x78(%ebp),%eax
 10faa18:	c7 85 a4 fe ff ff 03 	movl   $0x3,-0x15c(%ebp)
 10faa1f:	00 00 00 
 10faa22:	8b cf                	mov    %edi,%ecx
 10faa24:	8d 04 80             	lea    (%eax,%eax,4),%eax
 10faa27:	8d 14 c0             	lea    (%eax,%eax,8),%edx
 10faa2a:	a1 00 83 18 01       	mov    0x1188300,%eax
 10faa2f:	c1 e2 03             	shl    $0x3,%edx
 10faa32:	89 95 ac fe ff ff    	mov    %edx,-0x154(%ebp)
 10faa38:	8b 50 14             	mov    0x14(%eax),%edx
 10faa3b:	2b ca                	sub    %edx,%ecx
 10faa3d:	8b 50 1c             	mov    0x1c(%eax),%edx
 10faa40:	0f af 48 18          	imul   0x18(%eax),%ecx
 10faa44:	2b ca                	sub    %edx,%ecx
 10faa46:	8b 50 0c             	mov    0xc(%eax),%edx
 10faa49:	83 c1 05             	add    $0x5,%ecx
 10faa4c:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
 10faa52:	c1 e1 04             	shl    $0x4,%ecx
 10faa55:	03 ca                	add    %edx,%ecx
 10faa57:	8d 95 a4 fe ff ff    	lea    -0x15c(%ebp),%edx
 10faa5d:	51                   	push   %ecx
 10faa5e:	52                   	push   %edx
 10faa5f:	50                   	push   %eax
 10faa60:	ff 15 04 10 40 00    	call   *0x401004
 10faa66:	8b d0                	mov    %eax,%edx
 10faa68:	a1 3c 88 18 01       	mov    0x118883c,%eax
 10faa6d:	8b cf                	mov    %edi,%ecx
 10faa6f:	2b 48 14             	sub    0x14(%eax),%ecx
 10faa72:	c1 e1 04             	shl    $0x4,%ecx
 10faa75:	03 48 0c             	add    0xc(%eax),%ecx
 10faa78:	ff d3                	call   *%ebx
 10faa7a:	a1 3c 88 18 01       	mov    0x118883c,%eax
 10faa7f:	8b d7                	mov    %edi,%edx
 10faa81:	8b 48 14             	mov    0x14(%eax),%ecx
 10faa84:	2b d1                	sub    %ecx,%edx
 10faa86:	8b 48 0c             	mov    0xc(%eax),%ecx
 10faa89:	a1 4c 87 18 01       	mov    0x118874c,%eax
 10faa8e:	c1 e2 04             	shl    $0x4,%edx
 10faa91:	03 d1                	add    %ecx,%edx
 10faa93:	8b cf                	mov    %edi,%ecx
 10faa95:	2b 48 14             	sub    0x14(%eax),%ecx
 10faa98:	0f af 48 18          	imul   0x18(%eax),%ecx
 10faa9c:	2b 48 1c             	sub    0x1c(%eax),%ecx
 10faa9f:	83 c1 11             	add    $0x11,%ecx
 10faaa2:	c1 e1 04             	shl    $0x4,%ecx
 10faaa5:	03 48 0c             	add    0xc(%eax),%ecx
 10faaa8:	ff 15 8c 12 40 00    	call   *0x40128c
 10faaae:	b8 01 00 00 00       	mov    $0x1,%eax
 10faab3:	03 f8                	add    %eax,%edi
 10faab5:	e9 80 fe ff ff       	jmp    0x10fa93a
 10faaba:	bf 02 00 00 00       	mov    $0x2,%edi
 10faabf:	8d 95 a4 fe ff ff    	lea    -0x15c(%ebp),%edx
 10faac5:	8d 4d d0             	lea    -0x30(%ebp),%ecx
 10faac8:	c7 85 ac fe ff ff 19 	movl   $0xfffffc19,-0x154(%ebp)
 10faacf:	fc ff ff 
 10faad2:	89 bd a4 fe ff ff    	mov    %edi,-0x15c(%ebp)
 10faad8:	ff d3                	call   *%ebx
 10faada:	8d 8d 64 ff ff ff    	lea    -0x9c(%ebp),%ecx
 10faae0:	8d 95 54 ff ff ff    	lea    -0xac(%ebp),%edx
 10faae6:	51                   	push   %ecx
 10faae7:	52                   	push   %edx
 10faae8:	c7 85 9c fe ff ff 14 	movl   $0x14,-0x164(%ebp)
 10faaef:	00 00 00 
 10faaf2:	89 bd 94 fe ff ff    	mov    %edi,-0x16c(%ebp)
 10faaf8:	c7 85 6c ff ff ff 04 	movl   $0x4,-0x94(%ebp)
 10faaff:	00 00 00 
 10fab02:	89 bd 64 ff ff ff    	mov    %edi,-0x9c(%ebp)
 10fab08:	e8 d3 7a fb ff       	call   0x10b25e0
 10fab0d:	8d 85 94 fe ff ff    	lea    -0x16c(%ebp),%eax
 10fab13:	8d 8d 54 ff ff ff    	lea    -0xac(%ebp),%ecx
 10fab19:	50                   	push   %eax
 10fab1a:	8d 95 44 ff ff ff    	lea    -0xbc(%ebp),%edx
 10fab20:	51                   	push   %ecx
 10fab21:	52                   	push   %edx
 10fab22:	ff 15 a0 11 40 00    	call   *0x4011a0
 10fab28:	8b d0                	mov    %eax,%edx
 10fab2a:	8d 4d ac             	lea    -0x54(%ebp),%ecx
 10fab2d:	ff d3                	call   *%ebx
 10fab2f:	8d 85 54 ff ff ff    	lea    -0xac(%ebp),%eax
 10fab35:	8d 8d 64 ff ff ff    	lea    -0x9c(%ebp),%ecx
 10fab3b:	50                   	push   %eax
 10fab3c:	51                   	push   %ecx
 10fab3d:	57                   	push   %edi
 10fab3e:	ff 15 48 10 40 00    	call   *0x401048
 10fab44:	83 c4 0c             	add    $0xc,%esp
 10fab47:	66 39 35 28 84 18 01 	cmp    %si,0x1188428
 10fab4e:	0f 85 fa 00 00 00    	jne    0x10fac4e
 10fab54:	66 39 35 2a 84 18 01 	cmp    %si,0x118842a
 10fab5b:	0f 85 ed 00 00 00    	jne    0x10fac4e
 10fab61:	8b 15 38 72 18 01    	mov    0x1187238,%edx
 10fab67:	bf f8 ff ff ff       	mov    $0xfffffff8,%edi
 10fab6c:	42                   	inc    %edx
 10fab6d:	89 95 34 fe ff ff    	mov    %edx,-0x1cc(%ebp)
 10fab73:	3b bd 34 fe ff ff    	cmp    -0x1cc(%ebp),%edi
 10fab79:	7f 62                	jg     0x10fabdd
 10fab7b:	8d 45 d0             	lea    -0x30(%ebp),%eax
 10fab7e:	8b cf                	mov    %edi,%ecx
 10fab80:	50                   	push   %eax
 10fab81:	a1 00 83 18 01       	mov    0x1188300,%eax
 10fab86:	8b 50 14             	mov    0x14(%eax),%edx
 10fab89:	2b ca                	sub    %edx,%ecx
 10fab8b:	8b 50 1c             	mov    0x1c(%eax),%edx
 10fab8e:	0f af 48 18          	imul   0x18(%eax),%ecx
 10fab92:	2b ca                	sub    %edx,%ecx
 10fab94:	8b 50 0c             	mov    0xc(%eax),%edx
 10fab97:	83 c1 02             	add    $0x2,%ecx
 10fab9a:	c1 e1 04             	shl    $0x4,%ecx
 10fab9d:	03 ca                	add    %edx,%ecx
 10fab9f:	51                   	push   %ecx
 10faba0:	ff 15 0c 11 40 00    	call   *0x40110c
 10faba6:	66 85 c0             	test   %ax,%ax
 10faba9:	74 29                	je     0x10fabd4
 10fabab:	a1 00 83 18 01       	mov    0x1188300,%eax
 10fabb0:	8b d7                	mov    %edi,%edx
 10fabb2:	8b 48 14             	mov    0x14(%eax),%ecx
 10fabb5:	2b d1                	sub    %ecx,%edx
 10fabb7:	8b 48 1c             	mov    0x1c(%eax),%ecx
 10fabba:	0f af 50 18          	imul   0x18(%eax),%edx
 10fabbe:	2b d1                	sub    %ecx,%edx
 10fabc0:	8b 48 0c             	mov    0xc(%eax),%ecx
 10fabc3:	83 c2 02             	add    $0x2,%edx
 10fabc6:	c1 e2 04             	shl    $0x4,%edx
 10fabc9:	03 d1                	add    %ecx,%edx
 10fabcb:	8d 4d d0             	lea    -0x30(%ebp),%ecx
 10fabce:	ff 15 8c 12 40 00    	call   *0x40128c
 10fabd4:	b8 01 00 00 00       	mov    $0x1,%eax
 10fabd9:	03 f8                	add    %eax,%edi
 10fabdb:	eb 96                	jmp    0x10fab73
 10fabdd:	8d 55 d0             	lea    -0x30(%ebp),%edx
 10fabe0:	8d 45 ac             	lea    -0x54(%ebp),%eax
 10fabe3:	52                   	push   %edx
 10fabe4:	8d 8d 64 ff ff ff    	lea    -0x9c(%ebp),%ecx
 10fabea:	50                   	push   %eax
 10fabeb:	51                   	push   %ecx
 10fabec:	ff 15 04 10 40 00    	call   *0x401004
 10fabf2:	8b d0                	mov    %eax,%edx
 10fabf4:	8d 4d e0             	lea    -0x20(%ebp),%ecx
 10fabf7:	ff d3                	call   *%ebx
 10fabf9:	8b 15 38 72 18 01    	mov    0x1187238,%edx
 10fabff:	8d 7a 01             	lea    0x1(%edx),%edi
 10fac02:	b8 f8 ff ff ff       	mov    $0xfffffff8,%eax
 10fac07:	3b f8                	cmp    %eax,%edi
 10fac09:	0f 8c 22 01 00 00    	jl     0x10fad31
 10fac0f:	a1 00 83 18 01       	mov    0x1188300,%eax
 10fac14:	8b cf                	mov    %edi,%ecx
 10fac16:	8b 50 14             	mov    0x14(%eax),%edx
 10fac19:	2b ca                	sub    %edx,%ecx
 10fac1b:	8b 50 1c             	mov    0x1c(%eax),%edx
 10fac1e:	0f af 48 18          	imul   0x18(%eax),%ecx
 10fac22:	2b ca                	sub    %edx,%ecx
 10fac24:	8b 50 0c             	mov    0xc(%eax),%edx
 10fac27:	83 c1 02             	add    $0x2,%ecx
 10fac2a:	c1 e1 04             	shl    $0x4,%ecx
 10fac2d:	03 ca                	add    %edx,%ecx
 10fac2f:	8d 55 e0             	lea    -0x20(%ebp),%edx
 10fac32:	51                   	push   %ecx
 10fac33:	52                   	push   %edx
 10fac34:	ff 15 00 10 40 00    	call   *0x401000
 10fac3a:	66 85 c0             	test   %ax,%ax
 10fac3d:	75 07                	jne    0x10fac46
 10fac3f:	83 c8 ff             	or     $0xffffffff,%eax
 10fac42:	03 f8                	add    %eax,%edi
 10fac44:	eb bc                	jmp    0x10fac02
 10fac46:	89 7d 84             	mov    %edi,-0x7c(%ebp)
 10fac49:	e9 e3 00 00 00       	jmp    0x10fad31
 10fac4e:	a1 38 72 18 01       	mov    0x1187238,%eax
 10fac53:	bf f8 ff ff ff       	mov    $0xfffffff8,%edi
 10fac58:	40                   	inc    %eax
 10fac59:	89 85 3c fe ff ff    	mov    %eax,-0x1c4(%ebp)
 10fac5f:	3b bd 3c fe ff ff    	cmp    -0x1c4(%ebp),%edi
 10fac65:	0f 8f aa 00 00 00    	jg     0x10fad15
 10fac6b:	a1 00 83 18 01       	mov    0x1188300,%eax
 10fac70:	8d 4d d0             	lea    -0x30(%ebp),%ecx
 10fac73:	51                   	push   %ecx
 10fac74:	8b d7                	mov    %edi,%edx
 10fac76:	8b 48 14             	mov    0x14(%eax),%ecx
 10fac79:	2b d1                	sub    %ecx,%edx
 10fac7b:	8b 48 1c             	mov    0x1c(%eax),%ecx
 10fac7e:	0f af 50 18          	imul   0x18(%eax),%edx
 10fac82:	2b d1                	sub    %ecx,%edx
 10fac84:	8b 48 0c             	mov    0xc(%eax),%ecx
 10fac87:	83 c2 02             	add    $0x2,%edx
 10fac8a:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
 10fac90:	c1 e2 04             	shl    $0x4,%edx
 10fac93:	03 d1                	add    %ecx,%edx
 10fac95:	52                   	push   %edx
 10fac96:	50                   	push   %eax
 10fac97:	ff 15 04 10 40 00    	call   *0x401004
 10fac9d:	8d 4d ac             	lea    -0x54(%ebp),%ecx
 10faca0:	50                   	push   %eax
 10faca1:	51                   	push   %ecx
 10faca2:	ff 15 00 10 40 00    	call   *0x401000
 10faca8:	66 85 c0             	test   %ax,%ax
 10facab:	75 65                	jne    0x10fad12
 10facad:	a1 00 83 18 01       	mov    0x1188300,%eax
 10facb2:	8d 55 d0             	lea    -0x30(%ebp),%edx
 10facb5:	52                   	push   %edx
 10facb6:	8b cf                	mov    %edi,%ecx
 10facb8:	8b 50 14             	mov    0x14(%eax),%edx
 10facbb:	2b ca                	sub    %edx,%ecx
 10facbd:	8b 50 1c             	mov    0x1c(%eax),%edx
 10facc0:	0f af 48 18          	imul   0x18(%eax),%ecx
 10facc4:	2b ca                	sub    %edx,%ecx
 10facc6:	8b 50 0c             	mov    0xc(%eax),%edx
 10facc9:	83 c1 02             	add    $0x2,%ecx
 10faccc:	c1 e1 04             	shl    $0x4,%ecx
 10faccf:	03 ca                	add    %edx,%ecx
 10facd1:	51                   	push   %ecx
 10facd2:	ff 15 0c 11 40 00    	call   *0x40110c
 10facd8:	66 85 c0             	test   %ax,%ax
 10facdb:	74 29                	je     0x10fad06
 10facdd:	a1 00 83 18 01       	mov    0x1188300,%eax
 10face2:	8b d7                	mov    %edi,%edx
 10face4:	8b 48 14             	mov    0x14(%eax),%ecx
 10face7:	2b d1                	sub    %ecx,%edx
 10face9:	8b 48 1c             	mov    0x1c(%eax),%ecx
 10facec:	0f af 50 18          	imul   0x18(%eax),%edx
 10facf0:	2b d1                	sub    %ecx,%edx
 10facf2:	8b 48 0c             	mov    0xc(%eax),%ecx
 10facf5:	83 c2 02             	add    $0x2,%edx
 10facf8:	c1 e2 04             	shl    $0x4,%edx
 10facfb:	03 d1                	add    %ecx,%edx
 10facfd:	8d 4d d0             	lea    -0x30(%ebp),%ecx
 10fad00:	ff 15 8c 12 40 00    	call   *0x40128c
 10fad06:	b8 01 00 00 00       	mov    $0x1,%eax
 10fad0b:	03 f8                	add    %eax,%edi
 10fad0d:	e9 4d ff ff ff       	jmp    0x10fac5f
 10fad12:	89 7d 84             	mov    %edi,-0x7c(%ebp)
 10fad15:	8d 55 d0             	lea    -0x30(%ebp),%edx
 10fad18:	8d 45 ac             	lea    -0x54(%ebp),%eax
 10fad1b:	52                   	push   %edx
 10fad1c:	8d 8d 64 ff ff ff    	lea    -0x9c(%ebp),%ecx
 10fad22:	50                   	push   %eax
 10fad23:	51                   	push   %ecx
 10fad24:	ff 15 04 10 40 00    	call   *0x401004
 10fad2a:	8b d0                	mov    %eax,%edx
 10fad2c:	8d 4d e0             	lea    -0x20(%ebp),%ecx
 10fad2f:	ff d3                	call   *%ebx
 10fad31:	8b 15 38 72 18 01    	mov    0x1187238,%edx
 10fad37:	bf f8 ff ff ff       	mov    $0xfffffff8,%edi
 10fad3c:	42                   	inc    %edx
 10fad3d:	89 95 24 fe ff ff    	mov    %edx,-0x1dc(%ebp)
 10fad43:	3b bd 24 fe ff ff    	cmp    -0x1dc(%ebp),%edi
 10fad49:	7f 42                	jg     0x10fad8d
 10fad4b:	a1 00 83 18 01       	mov    0x1188300,%eax
 10fad50:	8b cf                	mov    %edi,%ecx
 10fad52:	8b 50 14             	mov    0x14(%eax),%edx
 10fad55:	2b ca                	sub    %edx,%ecx
 10fad57:	8b 50 1c             	mov    0x1c(%eax),%edx
 10fad5a:	0f af 48 18          	imul   0x18(%eax),%ecx
 10fad5e:	2b ca                	sub    %edx,%ecx
 10fad60:	8b 50 0c             	mov    0xc(%eax),%edx
 10fad63:	83 c1 02             	add    $0x2,%ecx
 10fad66:	c1 e1 04             	shl    $0x4,%ecx
 10fad69:	03 ca                	add    %edx,%ecx
 10fad6b:	8d 55 e0             	lea    -0x20(%ebp),%edx
 10fad6e:	51                   	push   %ecx
 10fad6f:	52                   	push   %edx
 10fad70:	ff 15 00 10 40 00    	call   *0x401000
 10fad76:	66 85 c0             	test   %ax,%ax
 10fad79:	75 09                	jne    0x10fad84
 10fad7b:	b8 01 00 00 00       	mov    $0x1,%eax
 10fad80:	03 f8                	add    %eax,%edi
 10fad82:	eb bf                	jmp    0x10fad43
 10fad84:	8b c7                	mov    %edi,%eax
 10fad86:	a3 04 88 18 01       	mov    %eax,0x1188804
 10fad8b:	eb 05                	jmp    0x10fad92
 10fad8d:	a1 04 88 18 01       	mov    0x1188804,%eax
 10fad92:	8b 15 fc 82 18 01    	mov    0x11882fc,%edx
 10fad98:	8b 7d 84             	mov    -0x7c(%ebp),%edi
 10fad9b:	89 b5 ac fe ff ff    	mov    %esi,-0x154(%ebp)
 10fada1:	c7 85 a4 fe ff ff 02 	movl   $0x8002,-0x15c(%ebp)
 10fada8:	80 00 00 
 10fadab:	8b 4a 14             	mov    0x14(%edx),%ecx
 10fadae:	8b 52 0c             	mov    0xc(%edx),%edx
 10fadb1:	2b f9                	sub    %ecx,%edi
 10fadb3:	2b c1                	sub    %ecx,%eax
 10fadb5:	c1 e7 04             	shl    $0x4,%edi
 10fadb8:	c1 e0 04             	shl    $0x4,%eax
 10fadbb:	03 fa                	add    %edx,%edi
 10fadbd:	03 c2                	add    %edx,%eax
 10fadbf:	57                   	push   %edi
 10fadc0:	50                   	push   %eax
 10fadc1:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
 10fadc7:	50                   	push   %eax
 10fadc8:	ff 15 04 10 40 00    	call   *0x401004
 10fadce:	8d 8d a4 fe ff ff    	lea    -0x15c(%ebp),%ecx
 10fadd4:	50                   	push   %eax
 10fadd5:	51                   	push   %ecx
 10fadd6:	ff 15 50 11 40 00    	call   *0x401150
 10faddc:	66 85 c0             	test   %ax,%ax
 10faddf:	74 03                	je     0x10fade4
 10fade1:	ff 45 84             	incl   -0x7c(%ebp)
 10fade4:	8b 15 fc 82 18 01    	mov    0x11882fc,%edx
 10fadea:	8b 0d 38 88 18 01    	mov    0x1188838,%ecx
 10fadf0:	8b 7a 14             	mov    0x14(%edx),%edi
 10fadf3:	8b 52 0c             	mov    0xc(%edx),%edx
 10fadf6:	8b 41 14             	mov    0x14(%ecx),%eax
 10fadf9:	8b 49 0c             	mov    0xc(%ecx),%ecx
 10fadfc:	89 95 0c fe ff ff    	mov    %edx,-0x1f4(%ebp)
 10fae02:	8b 55 84             	mov    -0x7c(%ebp),%edx
 10fae05:	2b d0                	sub    %eax,%edx
 10fae07:	c1 e2 04             	shl    $0x4,%edx
 10fae0a:	03 d1                	add    %ecx,%edx
 10fae0c:	52                   	push   %edx
 10fae0d:	8b 15 04 88 18 01    	mov    0x1188804,%edx
 10fae13:	2b d0                	sub    %eax,%edx
 10fae15:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
 10fae1b:	c1 e2 04             	shl    $0x4,%edx
 10fae1e:	03 d1                	add    %ecx,%edx
 10fae20:	52                   	push   %edx
 10fae21:	50                   	push   %eax
 10fae22:	ff 15 04 10 40 00    	call   *0x401004
 10fae28:	8d 8d 54 ff ff ff    	lea    -0xac(%ebp),%ecx
 10fae2e:	50                   	push   %eax
 10fae2f:	51                   	push   %ecx
 10fae30:	ff 15 c0 12 40 00    	call   *0x4012c0
 10fae36:	8b 55 84             	mov    -0x7c(%ebp),%edx
 10fae39:	8b 0d 04 88 18 01    	mov    0x1188804,%ecx
 10fae3f:	2b d7                	sub    %edi,%edx
 10fae41:	50                   	push   %eax
 10fae42:	8b 85 0c fe ff ff    	mov    -0x1f4(%ebp),%eax
 10fae48:	2b cf                	sub    %edi,%ecx
 10fae4a:	c1 e2 04             	shl    $0x4,%edx
 10fae4d:	03 d0                	add    %eax,%edx
 10fae4f:	c1 e1 04             	shl    $0x4,%ecx
 10fae52:	52                   	push   %edx
 10fae53:	03 c8                	add    %eax,%ecx
 10fae55:	8d 95 44 ff ff ff    	lea    -0xbc(%ebp),%edx
 10fae5b:	51                   	push   %ecx
 10fae5c:	52                   	push   %edx
 10fae5d:	ff 15 04 10 40 00    	call   *0x401004
 10fae63:	8b 3d c0 11 40 00    	mov    0x4011c0,%edi
 10fae69:	50                   	push   %eax
 10fae6a:	8d 85 34 ff ff ff    	lea    -0xcc(%ebp),%eax
 10fae70:	50                   	push   %eax
 10fae71:	ff d7                	call   *%edi
 10fae73:	8b d0                	mov    %eax,%edx
 10fae75:	8d 8d 74 ff ff ff    	lea    -0x8c(%ebp),%ecx
 10fae7b:	ff d3                	call   *%ebx
 10fae7d:	8d 8d 74 ff ff ff    	lea    -0x8c(%ebp),%ecx
 10fae83:	8d 95 a4 fe ff ff    	lea    -0x15c(%ebp),%edx
 10fae89:	51                   	push   %ecx
 10fae8a:	52                   	push   %edx
 10fae8b:	89 b5 ac fe ff ff    	mov    %esi,-0x154(%ebp)
 10fae91:	c7 85 a4 fe ff ff 02 	movl   $0x8002,-0x15c(%ebp)
 10fae98:	80 00 00 
 10fae9b:	ff 15 0c 11 40 00    	call   *0x40110c
 10faea1:	66 85 c0             	test   %ax,%ax
 10faea4:	74 1e                	je     0x10faec4
 10faea6:	8d 95 a4 fe ff ff    	lea    -0x15c(%ebp),%edx
 10faeac:	8d 8d 74 ff ff ff    	lea    -0x8c(%ebp),%ecx
 10faeb2:	89 b5 ac fe ff ff    	mov    %esi,-0x154(%ebp)
 10faeb8:	c7 85 a4 fe ff ff 02 	movl   $0x2,-0x15c(%ebp)
 10faebf:	00 00 00 
 10faec2:	ff d3                	call   *%ebx
 10faec4:	dd 05 60 77 18 01    	fldl   0x1187760
 10faeca:	dc c0                	fadd   %st,%st(0)
 10faecc:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
 10faed2:	8d 8d a4 fe ff ff    	lea    -0x15c(%ebp),%ecx
 10faed8:	50                   	push   %eax
 10faed9:	8d 95 64 ff ff ff    	lea    -0x9c(%ebp),%edx
 10faedf:	51                   	push   %ecx
 10faee0:	52                   	push   %edx
 10faee1:	dd 9d 9c fe ff ff    	fstpl  -0x164(%ebp)
 10faee7:	c7 85 ac fe ff ff e8 	movl   $0x3e8,-0x154(%ebp)
 10faeee:	03 00 00 
 10faef1:	c7 85 a4 fe ff ff 02 	movl   $0x2,-0x15c(%ebp)
 10faef8:	00 00 00 
 10faefb:	c7 85 94 fe ff ff 05 	movl   $0x5,-0x16c(%ebp)
 10faf02:	00 00 00 
 10faf05:	ff 15 a0 11 40 00    	call   *0x4011a0
 10faf0b:	50                   	push   %eax
 10faf0c:	8d 85 94 fe ff ff    	lea    -0x16c(%ebp),%eax
 10faf12:	8d 8d 54 ff ff ff    	lea    -0xac(%ebp),%ecx
 10faf18:	50                   	push   %eax
 10faf19:	51                   	push   %ecx
 10faf1a:	ff d7                	call   *%edi
 10faf1c:	8b d0                	mov    %eax,%edx
 10faf1e:	b9 d0 73 18 01       	mov    $0x11873d0,%ecx
 10faf23:	ff d3                	call   *%ebx
 10faf25:	8d 95 a4 fe ff ff    	lea    -0x15c(%ebp),%edx
 10faf2b:	bf 64 00 00 00       	mov    $0x64,%edi
 10faf30:	68 d0 73 18 01       	push   $0x11873d0
 10faf35:	52                   	push   %edx
 10faf36:	89 bd ac fe ff ff    	mov    %edi,-0x154(%ebp)
 10faf3c:	c7 85 a4 fe ff ff 02 	movl   $0x8002,-0x15c(%ebp)
 10faf43:	80 00 00 
 10faf46:	ff 15 00 10 40 00    	call   *0x401000
 10faf4c:	66 85 c0             	test   %ax,%ax
 10faf4f:	74 1d                	je     0x10faf6e
 10faf51:	8d 95 a4 fe ff ff    	lea    -0x15c(%ebp),%edx
 10faf57:	b9 d0 73 18 01       	mov    $0x11873d0,%ecx
 10faf5c:	89 bd ac fe ff ff    	mov    %edi,-0x154(%ebp)
 10faf62:	c7 85 a4 fe ff ff 02 	movl   $0x2,-0x15c(%ebp)
 10faf69:	00 00 00 
 10faf6c:	ff d3                	call   *%ebx
 10faf6e:	8b 3d 8c 12 40 00    	mov    0x40128c,%edi
 10faf74:	ba d0 73 18 01       	mov    $0x11873d0,%edx
 10faf79:	b9 c0 87 18 01       	mov    $0x11887c0,%ecx
 10faf7e:	ff d7                	call   *%edi
 10faf80:	ba d0 73 18 01       	mov    $0x11873d0,%edx
 10faf85:	b9 d0 87 18 01       	mov    $0x11887d0,%ecx
 10faf8a:	ff d7                	call   *%edi
 10faf8c:	dd 05 60 77 18 01    	fldl   0x1187760
 10faf92:	dc c0                	fadd   %st,%st(0)
 10faf94:	8d 85 a4 fe ff ff    	lea    -0x15c(%ebp),%eax
 10faf9a:	8d 8d 64 ff ff ff    	lea    -0x9c(%ebp),%ecx
 10fafa0:	50                   	push   %eax
 10fafa1:	68 d0 73 18 01       	push   $0x11873d0
 10fafa6:	dd 9d ac fe ff ff    	fstpl  -0x154(%ebp)
 10fafac:	51                   	push   %ecx
 10fafad:	c7 85 a4 fe ff ff 05 	movl   $0x5,-0x15c(%ebp)
 10fafb4:	00 00 00 
 10fafb7:	c7 85 9c fe ff ff e8 	movl   $0x3e8,-0x164(%ebp)
 10fafbe:	03 00 00 
 10fafc1:	c7 85 94 fe ff ff 02 	movl   $0x2,-0x16c(%ebp)
 10fafc8:	00 00 00 
 10fafcb:	ff 15 a0 11 40 00    	call   *0x4011a0
 10fafd1:	50                   	push   %eax
 10fafd2:	8d 95 94 fe ff ff    	lea    -0x16c(%ebp),%edx
 10fafd8:	8d 85 54 ff ff ff    	lea    -0xac(%ebp),%eax
 10fafde:	52                   	push   %edx
 10fafdf:	50                   	push   %eax
 10fafe0:	ff 15 c0 11 40 00    	call   *0x4011c0
 10fafe6:	8b d0                	mov    %eax,%edx
 10fafe8:	8d 8d 74 ff ff ff    	lea    -0x8c(%ebp),%ecx
 10fafee:	ff d3                	call   *%ebx
 10faff0:	8d 95 74 ff ff ff    	lea    -0x8c(%ebp),%edx
 10faff6:	b9 08 88 18 01       	mov    $0x1188808,%ecx
 10faffb:	ff d7                	call   *%edi
 10faffd:	8b 0d 38 72 18 01    	mov    0x1187238,%ecx
 10fb003:	bf f8 ff ff ff       	mov    $0xfffffff8,%edi
 10fb008:	41                   	inc    %ecx
 10fb009:	89 8d 1c fe ff ff    	mov    %ecx,-0x1e4(%ebp)
 10fb00f:	3b bd 1c fe ff ff    	cmp    -0x1e4(%ebp),%edi
 10fb015:	7f 75                	jg     0x10fb08c
 10fb017:	a1 38 88 18 01       	mov    0x1188838,%eax
 10fb01c:	8b d7                	mov    %edi,%edx
 10fb01e:	8b 48 14             	mov    0x14(%eax),%ecx
 10fb021:	2b d1                	sub    %ecx,%edx
 10fb023:	8b 48 0c             	mov    0xc(%eax),%ecx
 10fb026:	c1 e2 04             	shl    $0x4,%edx
 10fb029:	03 d1                	add    %ecx,%edx
 10fb02b:	8d 85 74 ff ff ff    	lea    -0x8c(%ebp),%eax
 10fb031:	52                   	push   %edx
 10fb032:	50                   	push   %eax
 10fb033:	a1 fc 82 18 01       	mov    0x11882fc,%eax
 10fb038:	8b cf                	mov    %edi,%ecx
 10fb03a:	8b 50 14             	mov    0x14(%eax),%edx
 10fb03d:	2b ca                	sub    %edx,%ecx
 10fb03f:	8b 50 0c             	mov    0xc(%eax),%edx
 10fb042:	c1 e1 04             	shl    $0x4,%ecx
 10fb045:	03 ca                	add    %edx,%ecx
 10fb047:	8d 95 64 ff ff ff    	lea    -0x9c(%ebp),%edx
 10fb04d:	51                   	push   %ecx
 10fb04e:	52                   	push   %edx
 10fb04f:	ff 15 a0 11 40 00    	call   *0x4011a0
 10fb055:	50                   	push   %eax
 10fb056:	8d 85 54 ff ff ff    	lea    -0xac(%ebp),%eax
 10fb05c:	50                   	push   %eax
 10fb05d:	ff 15 70 12 40 00    	call   *0x401270
 10fb063:	8b d0                	mov    %eax,%edx
 10fb065:	a1 bc 87 18 01       	mov    0x11887bc,%eax
 10fb06a:	8b cf                	mov    %edi,%ecx
 10fb06c:	2b 48 14             	sub    0x14(%eax),%ecx
 10fb06f:	c1 e1 04             	shl    $0x4,%ecx
 10fb072:	03 48 0c             	add    0xc(%eax),%ecx
 10fb075:	ff d3                	call   *%ebx
 10fb077:	8d 8d 54 ff ff ff    	lea    -0xac(%ebp),%ecx
 10fb07d:	ff 15 24 10 40 00    	call   *0x401024
 10fb083:	b8 01 00 00 00       	mov    $0x1,%eax
 10fb088:	03 f8                	add    %eax,%edi
 10fb08a:	eb 83                	jmp    0x10fb00f
 10fb08c:	bf 02 00 00 00       	mov    $0x2,%edi
 10fb091:	8d 95 a4 fe ff ff    	lea    -0x15c(%ebp),%edx
 10fb097:	b9 18 88 18 01       	mov    $0x1188818,%ecx
 10fb09c:	89 b5 ac fe ff ff    	mov    %esi,-0x154(%ebp)
 10fb0a2:	89 bd a4 fe ff ff    	mov    %edi,-0x15c(%ebp)
 10fb0a8:	ff d3                	call   *%ebx
 10fb0aa:	8d 95 a4 fe ff ff    	lea    -0x15c(%ebp),%edx
 10fb0b0:	b9 28 88 18 01       	mov    $0x1188828,%ecx
 10fb0b5:	89 b5 ac fe ff ff    	mov    %esi,-0x154(%ebp)
 10fb0bb:	89 bd a4 fe ff ff    	mov    %edi,-0x15c(%ebp)
 10fb0c1:	ff d3                	call   *%ebx
 10fb0c3:	8b 35 04 88 18 01    	mov    0x1188804,%esi
 10fb0c9:	3b 75 84             	cmp    -0x7c(%ebp),%esi
 10fb0cc:	0f 8f f5 00 00 00    	jg     0x10fb1c7
 10fb0d2:	a1 bc 87 18 01       	mov    0x11887bc,%eax
 10fb0d7:	89 bd ac fe ff ff    	mov    %edi,-0x154(%ebp)
 10fb0dd:	89 bd a4 fe ff ff    	mov    %edi,-0x15c(%ebp)
 10fb0e3:	8b ce                	mov    %esi,%ecx
 10fb0e5:	8b 50 14             	mov    0x14(%eax),%edx
 10fb0e8:	68 18 88 18 01       	push   $0x1188818
 10fb0ed:	2b ca                	sub    %edx,%ecx
 10fb0ef:	8b 50 0c             	mov    0xc(%eax),%edx
 10fb0f2:	c1 e1 04             	shl    $0x4,%ecx
 10fb0f5:	03 ca                	add    %edx,%ecx
 10fb0f7:	8d 95 a4 fe ff ff    	lea    -0x15c(%ebp),%edx
 10fb0fd:	51                   	push   %ecx
 10fb0fe:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
 10fb104:	52                   	push   %edx
 10fb105:	50                   	push   %eax
 10fb106:	ff 15 d0 10 40 00    	call   *0x4010d0
 10fb10c:	8b 3d 70 12 40 00    	mov    0x401270,%edi
 10fb112:	8d 8d 54 ff ff ff    	lea    -0xac(%ebp),%ecx
 10fb118:	50                   	push   %eax
 10fb119:	51                   	push   %ecx
 10fb11a:	ff d7                	call   *%edi
 10fb11c:	8b d0                	mov    %eax,%edx
 10fb11e:	b9 18 88 18 01       	mov    $0x1188818,%ecx
 10fb123:	ff d3                	call   *%ebx
 10fb125:	dd 05 60 77 18 01    	fldl   0x1187760
 10fb12b:	dc 0d 88 17 40 00    	fmull  0x401788
 10fb131:	b8 02 00 00 00       	mov    $0x2,%eax
 10fb136:	c7 85 a4 fe ff ff 05 	movl   $0x5,-0x15c(%ebp)
 10fb13d:	00 00 00 
 10fb140:	89 85 9c fe ff ff    	mov    %eax,-0x164(%ebp)
 10fb146:	89 85 94 fe ff ff    	mov    %eax,-0x16c(%ebp)
 10fb14c:	a1 bc 87 18 01       	mov    0x11887bc,%eax
 10fb151:	8b d6                	mov    %esi,%edx
 10fb153:	dd 9d ac fe ff ff    	fstpl  -0x154(%ebp)
 10fb159:	8b 48 14             	mov    0x14(%eax),%ecx
 10fb15c:	68 28 88 18 01       	push   $0x1188828
 10fb161:	2b d1                	sub    %ecx,%edx
 10fb163:	8b 48 0c             	mov    0xc(%eax),%ecx
 10fb166:	c1 e2 04             	shl    $0x4,%edx
 10fb169:	03 d1                	add    %ecx,%edx
 10fb16b:	8d 85 64 ff ff ff    	lea    -0x9c(%ebp),%eax
 10fb171:	52                   	push   %edx
 10fb172:	50                   	push   %eax
 10fb173:	ff 15 3c 11 40 00    	call   *0x40113c
 10fb179:	8d 8d a4 fe ff ff    	lea    -0x15c(%ebp),%ecx
 10fb17f:	50                   	push   %eax
 10fb180:	8d 95 54 ff ff ff    	lea    -0xac(%ebp),%edx
 10fb186:	51                   	push   %ecx
 10fb187:	52                   	push   %edx
 10fb188:	ff 15 04 10 40 00    	call   *0x401004
 10fb18e:	50                   	push   %eax
 10fb18f:	8d 85 94 fe ff ff    	lea    -0x16c(%ebp),%eax
 10fb195:	8d 8d 44 ff ff ff    	lea    -0xbc(%ebp),%ecx
 10fb19b:	50                   	push   %eax
 10fb19c:	51                   	push   %ecx
 10fb19d:	ff 15 d0 10 40 00    	call   *0x4010d0
 10fb1a3:	8d 95 34 ff ff ff    	lea    -0xcc(%ebp),%edx
 10fb1a9:	50                   	push   %eax
 10fb1aa:	52                   	push   %edx
 10fb1ab:	ff d7                	call   *%edi
 10fb1ad:	8b d0                	mov    %eax,%edx
 10fb1af:	b9 28 88 18 01       	mov    $0x1188828,%ecx
 10fb1b4:	ff d3                	call   *%ebx
 10fb1b6:	b8 01 00 00 00       	mov    $0x1,%eax
 10fb1bb:	bf 02 00 00 00       	mov    $0x2,%edi
 10fb1c0:	03 f0                	add    %eax,%esi
 10fb1c2:	e9 02 ff ff ff       	jmp    0x10fb0c9
 10fb1c7:	9b                   	fwait
 10fb1c8:	68 5c b2 0f 01       	push   $0x10fb25c
 10fb1cd:	eb 60                	jmp    0x10fb22f
 10fb1cf:	8d 85 b4 fe ff ff    	lea    -0x14c(%ebp),%eax
 10fb1d5:	8d 8d c4 fe ff ff    	lea    -0x13c(%ebp),%ecx
 10fb1db:	50                   	push   %eax
 10fb1dc:	8d 95 d4 fe ff ff    	lea    -0x12c(%ebp),%edx
 10fb1e2:	51                   	push   %ecx
 10fb1e3:	8d 85 e4 fe ff ff    	lea    -0x11c(%ebp),%eax
 10fb1e9:	52                   	push   %edx
 10fb1ea:	8d 8d f4 fe ff ff    	lea    -0x10c(%ebp),%ecx
 10fb1f0:	50                   	push   %eax
 10fb1f1:	8d 95 04 ff ff ff    	lea    -0xfc(%ebp),%edx
 10fb1f7:	51                   	push   %ecx
 10fb1f8:	8d 85 14 ff ff ff    	lea    -0xec(%ebp),%eax
 10fb1fe:	52                   	push   %edx
 10fb1ff:	8d         	lea    -0xdc(%ebp),%ecx
