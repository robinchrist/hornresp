
analysis/native-oracle/image.bin:     file format binary


Disassembly of section .data:

010f2cb0 <.data+0xcf2cb0>:
 10f2cb0:	55                   	push   %ebp
 10f2cb1:	8b ec                	mov    %esp,%ebp
 10f2cb3:	83 ec 08             	sub    $0x8,%esp
 10f2cb6:	68 86 71 41 00       	push   $0x417186
 10f2cbb:	64 a1 00 00 00 00    	mov    %fs:0x0,%eax
 10f2cc1:	50                   	push   %eax
 10f2cc2:	64 89 25 00 00 00 00 	mov    %esp,%fs:0x0
 10f2cc9:	81 ec cc 00 00 00    	sub    $0xcc,%esp
 10f2ccf:	53                   	push   %ebx
 10f2cd0:	56                   	push   %esi
 10f2cd1:	57                   	push   %edi
 10f2cd2:	89 65 f8             	mov    %esp,-0x8(%ebp)
 10f2cd5:	c7 45 fc f8 5d 41 00 	movl   $0x415df8,-0x4(%ebp)
 10f2cdc:	33 c0                	xor    %eax,%eax
 10f2cde:	bf f8 ff ff ff       	mov    $0xfffffff8,%edi
 10f2ce3:	89 45 dc             	mov    %eax,-0x24(%ebp)
 10f2ce6:	89 45 cc             	mov    %eax,-0x34(%ebp)
 10f2ce9:	89 45 bc             	mov    %eax,-0x44(%ebp)
 10f2cec:	89 45 ac             	mov    %eax,-0x54(%ebp)
 10f2cef:	89 45 9c             	mov    %eax,-0x64(%ebp)
 10f2cf2:	89 45 8c             	mov    %eax,-0x74(%ebp)
 10f2cf5:	89 85 7c ff ff ff    	mov    %eax,-0x84(%ebp)
 10f2cfb:	89 85 6c ff ff ff    	mov    %eax,-0x94(%ebp)
 10f2d01:	89 85 5c ff ff ff    	mov    %eax,-0xa4(%ebp)
 10f2d07:	89 85 4c ff ff ff    	mov    %eax,-0xb4(%ebp)
 10f2d0d:	89 85 3c ff ff ff    	mov    %eax,-0xc4(%ebp)
 10f2d13:	a1 38 72 18 01       	mov    0x1187238,%eax
 10f2d18:	40                   	inc    %eax
 10f2d19:	89 85 30 ff ff ff    	mov    %eax,-0xd0(%ebp)
 10f2d1f:	3b bd 30 ff ff ff    	cmp    -0xd0(%ebp),%edi
 10f2d25:	0f 8f 36 02 00 00    	jg     0x10f2f61
 10f2d2b:	a1 00 83 18 01       	mov    0x1188300,%eax
 10f2d30:	c7 85 54 ff ff ff 03 	movl   $0x3,-0xac(%ebp)
 10f2d37:	00 00 00 
 10f2d3a:	c7 85 4c ff ff ff 02 	movl   $0x2,-0xb4(%ebp)
 10f2d41:	00 00 00 
 10f2d44:	c7 85 44 ff ff ff 34 	movl   $0x33333334,-0xbc(%ebp)
 10f2d4b:	33 33 33 
 10f2d4e:	c7 85 48 ff ff ff 33 	movl   $0x3ff33333,-0xb8(%ebp)
 10f2d55:	33 f3 3f 
 10f2d58:	c7 85 3c ff ff ff 05 	movl   $0x5,-0xc4(%ebp)
 10f2d5f:	00 00 00 
 10f2d62:	8b 70 14             	mov    0x14(%eax),%esi
 10f2d65:	8b 50 14             	mov    0x14(%eax),%edx
 10f2d68:	8b cf                	mov    %edi,%ecx
 10f2d6a:	8b 58 18             	mov    0x18(%eax),%ebx
 10f2d6d:	2b ce                	sub    %esi,%ecx
 10f2d6f:	8b f7                	mov    %edi,%esi
 10f2d71:	2b f2                	sub    %edx,%esi
 10f2d73:	8b 48 1c             	mov    0x1c(%eax),%ecx
 10f2d76:	8b 40 0c             	mov    0xc(%eax),%eax
 10f2d79:	89 8d 28 ff ff ff    	mov    %ecx,-0xd8(%ebp)
 10f2d7f:	8d 56 ff             	lea    -0x1(%esi),%edx
 10f2d82:	89 85 24 ff ff ff    	mov    %eax,-0xdc(%ebp)
 10f2d88:	0f af d3             	imul   %ebx,%edx
 10f2d8b:	2b d1                	sub    %ecx,%edx
 10f2d8d:	83 c2 06             	add    $0x6,%edx
 10f2d90:	c1 e2 04             	shl    $0x4,%edx
 10f2d93:	03 d0                	add    %eax,%edx
 10f2d95:	52                   	push   %edx
 10f2d96:	8b d3                	mov    %ebx,%edx
 10f2d98:	0f af d6             	imul   %esi,%edx
 10f2d9b:	2b d1                	sub    %ecx,%edx
 10f2d9d:	83 c2 06             	add    $0x6,%edx
 10f2da0:	c1 e2 04             	shl    $0x4,%edx
 10f2da3:	03 d0                	add    %eax,%edx
 10f2da5:	8d 45 dc             	lea    -0x24(%ebp),%eax
 10f2da8:	52                   	push   %edx
 10f2da9:	50                   	push   %eax
 10f2daa:	ff 15 70 12 40 00    	call   *0x401270
 10f2db0:	50                   	push   %eax
 10f2db1:	a1 00 83 18 01       	mov    0x1188300,%eax
 10f2db6:	8b cf                	mov    %edi,%ecx
 10f2db8:	8b 50 14             	mov    0x14(%eax),%edx
 10f2dbb:	2b ca                	sub    %edx,%ecx
 10f2dbd:	8b 50 1c             	mov    0x1c(%eax),%edx
 10f2dc0:	41                   	inc    %ecx
 10f2dc1:	0f af 48 18          	imul   0x18(%eax),%ecx
 10f2dc5:	2b ca                	sub    %edx,%ecx
 10f2dc7:	8b 50 0c             	mov    0xc(%eax),%edx
 10f2dca:	83 c1 06             	add    $0x6,%ecx
 10f2dcd:	c1 e1 04             	shl    $0x4,%ecx
 10f2dd0:	03 ca                	add    %edx,%ecx
 10f2dd2:	8d 55 cc             	lea    -0x34(%ebp),%edx
 10f2dd5:	51                   	push   %ecx
 10f2dd6:	52                   	push   %edx
 10f2dd7:	ff 15 70 12 40 00    	call   *0x401270
 10f2ddd:	50                   	push   %eax
 10f2dde:	8d 85 4c ff ff ff    	lea    -0xb4(%ebp),%eax
 10f2de4:	50                   	push   %eax
 10f2de5:	a1 00 83 18 01       	mov    0x1188300,%eax
 10f2dea:	8b cf                	mov    %edi,%ecx
 10f2dec:	8b 50 14             	mov    0x14(%eax),%edx
 10f2def:	2b ca                	sub    %edx,%ecx
 10f2df1:	8b 50 1c             	mov    0x1c(%eax),%edx
 10f2df4:	83 e9 02             	sub    $0x2,%ecx
 10f2df7:	0f af 48 18          	imul   0x18(%eax),%ecx
 10f2dfb:	2b ca                	sub    %edx,%ecx
 10f2dfd:	8b 50 0c             	mov    0xc(%eax),%edx
 10f2e00:	83 c1 06             	add    $0x6,%ecx
 10f2e03:	c1 e1 04             	shl    $0x4,%ecx
 10f2e06:	03 ca                	add    %edx,%ecx
 10f2e08:	8d 55 bc             	lea    -0x44(%ebp),%edx
 10f2e0b:	51                   	push   %ecx
 10f2e0c:	52                   	push   %edx
 10f2e0d:	ff 15 a0 11 40 00    	call   *0x4011a0
 10f2e13:	50                   	push   %eax
 10f2e14:	8d 45 ac             	lea    -0x54(%ebp),%eax
 10f2e17:	50                   	push   %eax
 10f2e18:	ff 15 04 10 40 00    	call   *0x401004
 10f2e1e:	8d 4d 9c             	lea    -0x64(%ebp),%ecx
 10f2e21:	50                   	push   %eax
 10f2e22:	51                   	push   %ecx
 10f2e23:	ff 15 3c 11 40 00    	call   *0x40113c
 10f2e29:	8d 95 3c ff ff ff    	lea    -0xc4(%ebp),%edx
 10f2e2f:	50                   	push   %eax
 10f2e30:	52                   	push   %edx
 10f2e31:	8b d3                	mov    %ebx,%edx
 10f2e33:	8b 85 28 ff ff ff    	mov    -0xd8(%ebp),%eax
 10f2e39:	0f af d6             	imul   %esi,%edx
 10f2e3c:	83 c6 fe             	add    $0xfffffffe,%esi
 10f2e3f:	8b 8d 24 ff ff ff    	mov    -0xdc(%ebp),%ecx
 10f2e45:	0f af f3             	imul   %ebx,%esi
 10f2e48:	2b d0                	sub    %eax,%edx
 10f2e4a:	2b f0                	sub    %eax,%esi
 10f2e4c:	83 c2 06             	add    $0x6,%edx
 10f2e4f:	83 c6 06             	add    $0x6,%esi
 10f2e52:	c1 e2 04             	shl    $0x4,%edx
 10f2e55:	c1 e6 04             	shl    $0x4,%esi
 10f2e58:	03 d1                	add    %ecx,%edx
 10f2e5a:	03 f1                	add    %ecx,%esi
 10f2e5c:	52                   	push   %edx
 10f2e5d:	8d 45 8c             	lea    -0x74(%ebp),%eax
 10f2e60:	56                   	push   %esi
 10f2e61:	50                   	push   %eax
 10f2e62:	ff 15 04 10 40 00    	call   *0x401004
 10f2e68:	8d 8d 7c ff ff ff    	lea    -0x84(%ebp),%ecx
 10f2e6e:	50                   	push   %eax
 10f2e6f:	51                   	push   %ecx
 10f2e70:	ff 15 3c 11 40 00    	call   *0x40113c
 10f2e76:	8d 95 6c ff ff ff    	lea    -0x94(%ebp),%edx
 10f2e7c:	50                   	push   %eax
 10f2e7d:	52                   	push   %edx
 10f2e7e:	ff 15 a0 11 40 00    	call   *0x4011a0
 10f2e84:	50                   	push   %eax
 10f2e85:	ff 15 0c 11 40 00    	call   *0x40110c
 10f2e8b:	8b f0                	mov    %eax,%esi
 10f2e8d:	8d 45 cc             	lea    -0x34(%ebp),%eax
 10f2e90:	8d 4d dc             	lea    -0x24(%ebp),%ecx
 10f2e93:	50                   	push   %eax
 10f2e94:	51                   	push   %ecx
 10f2e95:	6a 02                	push   $0x2
 10f2e97:	ff 15 48 10 40 00    	call   *0x401048
 10f2e9d:	83 c4 0c             	add    $0xc,%esp
 10f2ea0:	66 85 f6             	test   %si,%si
 10f2ea3:	0f 84 ac 00 00 00    	je     0x10f2f55
 10f2ea9:	8b 0d 00 83 18 01    	mov    0x1188300,%ecx
 10f2eaf:	c7 85 54 ff ff ff 32 	movl   $0x32,-0xac(%ebp)
 10f2eb6:	00 00 00 
 10f2eb9:	c7 85 4c ff ff ff 02 	movl   $0x8002,-0xb4(%ebp)
 10f2ec0:	80 00 00 
 10f2ec3:	8b c7                	mov    %edi,%eax
 10f2ec5:	8b 71 14             	mov    0x14(%ecx),%esi
 10f2ec8:	8b 51 18             	mov    0x18(%ecx),%edx
 10f2ecb:	2b c6                	sub    %esi,%eax
 10f2ecd:	8b da                	mov    %edx,%ebx
 10f2ecf:	0f af d8             	imul   %eax,%ebx
 10f2ed2:	83 c0 fe             	add    $0xfffffffe,%eax
 10f2ed5:	8b 71 1c             	mov    0x1c(%ecx),%esi
 10f2ed8:	0f af c2             	imul   %edx,%eax
 10f2edb:	8b 49 0c             	mov    0xc(%ecx),%ecx
 10f2ede:	2b de                	sub    %esi,%ebx
 10f2ee0:	2b c6                	sub    %esi,%eax
 10f2ee2:	83 c3 06             	add    $0x6,%ebx
 10f2ee5:	83 c0 06             	add    $0x6,%eax
 10f2ee8:	8d 55 dc             	lea    -0x24(%ebp),%edx
 10f2eeb:	c1 e3 04             	shl    $0x4,%ebx
 10f2eee:	c1 e0 04             	shl    $0x4,%eax
 10f2ef1:	03 d9                	add    %ecx,%ebx
 10f2ef3:	03 c1                	add    %ecx,%eax
 10f2ef5:	53                   	push   %ebx
 10f2ef6:	50                   	push   %eax
 10f2ef7:	52                   	push   %edx
 10f2ef8:	ff 15 04 10 40 00    	call   *0x401004
 10f2efe:	50                   	push   %eax
 10f2eff:	8d 45 cc             	lea    -0x34(%ebp),%eax
 10f2f02:	50                   	push   %eax
 10f2f03:	ff 15 3c 11 40 00    	call   *0x40113c
 10f2f09:	8d 8d 4c ff ff ff    	lea    -0xb4(%ebp),%ecx
 10f2f0f:	50                   	push   %eax
 10f2f10:	51                   	push   %ecx
 10f2f11:	ff 15 00 10 40 00    	call   *0x401000
 10f2f17:	66 85 c0             	test   %ax,%ax
 10f2f1a:	74 39                	je     0x10f2f55
 10f2f1c:	8b 15 00 83 18 01    	mov    0x1188300,%edx
 10f2f22:	8b c7                	mov    %edi,%eax
 10f2f24:	8b 4a 14             	mov    0x14(%edx),%ecx
 10f2f27:	8b 72 1c             	mov    0x1c(%edx),%esi
 10f2f2a:	8b 5a 0c             	mov    0xc(%edx),%ebx
 10f2f2d:	2b c1                	sub    %ecx,%eax
 10f2f2f:	8b 4a 18             	mov    0x18(%edx),%ecx
 10f2f32:	8d 50 ff             	lea    -0x1(%eax),%edx
 10f2f35:	0f af d1             	imul   %ecx,%edx
 10f2f38:	0f af c8             	imul   %eax,%ecx
 10f2f3b:	2b d6                	sub    %esi,%edx
 10f2f3d:	2b ce                	sub    %esi,%ecx
 10f2f3f:	83 c2 06             	add    $0x6,%edx
 10f2f42:	83 c1 06             	add    $0x6,%ecx
 10f2f45:	c1 e2 04             	shl    $0x4,%edx
 10f2f48:	c1 e1 04             	shl    $0x4,%ecx
 10f2f4b:	03 d3                	add    %ebx,%edx
 10f2f4d:	03 cb                	add    %ebx,%ecx
 10f2f4f:	ff 15 8c 12 40 00    	call   *0x40128c
 10f2f55:	b8 01 00 00 00       	mov    $0x1,%eax
 10f2f5a:	03 f8                	add    %eax,%edi
 10f2f5c:	e9 be fd ff ff       	jmp    0x10f2d1f
 10f2f61:	9b                   	fwait
 10f2f62:	68 a3 2f 0f 01       	push   $0x10f2fa3
 10f2f67:	eb 39                	jmp    0x10f2fa2
 10f2f69:	8d 95 5c ff ff ff    	lea    -0xa4(%ebp),%edx
 10f2f6f:	8d 85 6c ff ff ff    	lea    -0x94(%ebp),%eax
 10f2f75:	52                   	push   %edx
 10f2f76:	8d 8d 7c ff ff ff    	lea    -0x84(%ebp),%ecx
 10f2f7c:	50                   	push   %eax
 10f2f7d:	8d 55 8c             	lea    -0x74(%ebp),%edx
 10f2f80:	51                   	push   %ecx
 10f2f81:	8d 45 9c             	lea    -0x64(%ebp),%eax
 10f2f84:	52                   	push   %edx
 10f2f85:	8d 4d ac             	lea    -0x54(%ebp),%ecx
 10f2f88:	50                   	push   %eax
 10f2f89:	8d 55 bc             	lea    -0x44(%ebp),%edx
 10f2f8c:	51                   	push   %ecx
 10f2f8d:	8d 45 cc             	lea    -0x34(%ebp),%eax
 10f2f90:	52                   	push   %edx
 10f2f91:	8d 4d dc             	lea    -0x24(%ebp),%ecx
 10f2f94:	50                   	push   %eax
 10f2f95:	51                   	push   %ecx
 10f2f96:	6a 09                	push   $0x9
 10f2f98:	ff 15 48 10 40 00    	call   *0x401048
 10f2f9e:	83 c4 28             	add    $0x28,%esp
 10f2fa1:	c3                   	ret
 10f2fa2:	c3                   	ret
 10f2fa3:	8b 4d f0             	mov    -0x10(%ebp),%ecx
 10f2fa6:	5f                   	pop    %edi
 10f2fa7:	5e                   	pop    %esi
 10f2fa8:	64 89 0d 00 00 00 00 	mov    %ecx,%fs:0x0
 10f2faf:	5b                   	pop    %ebx
 10f2fb0:	8b e5                	mov    %ebp,%esp
 10f2fb2:	5d                   	pop    %ebp
 10f2fb3:	c3                   	ret
 10f2fb4:	90                   	nop
 10f2fb5:	90                   	nop
 10f2fb6:	90                   	nop
 10f2fb7:	90                   	nop
 10f2fb8:	90                   	nop
 10f2fb9:	90                   	nop
 10f2fba:	90                   	nop
 10f2fbb:	90                   	nop
 10f2fbc:	90                   	nop
 10f2fbd:	90                   	nop
 10f2fbe:	90                   	nop
 10f2fbf:	90                   	nop
