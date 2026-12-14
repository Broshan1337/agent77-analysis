; ============================================================
; FUNCTION: main.newMachineID
; PURPOSE:  generates a fresh machine id (ghost-respawn re-registration)
; SOURCE:   minecraft.DONOTRUN (agent77/DIDY RAT)
; ADDR:     0x1405631e0 - 0x140563340
; NOTE:     disassembly excerpt for ANALYSIS ONLY.
;           this is NOT a runnable program. do not run it.
; ============================================================

Disassembly of section .text:

00000001405631e0 <.text+0x5621e0>:
   1405631e0:	49 3b 66 10          	cmp    0x10(%r14),%rsp
   1405631e4:	0f 86 41 01 00 00    	jbe    0x14056332b
   1405631ea:	55                   	push   %rbp
   1405631eb:	48 89 e5             	mov    %rsp,%rbp
   1405631ee:	48 83 ec 60          	sub    $0x60,%rsp
   1405631f2:	48 c7 44 24 28 00 00 	movq   $0x0,0x28(%rsp)
   1405631f9:	00 00 
   1405631fb:	48 8d 44 24 28       	lea    0x28(%rsp),%rax
   140563200:	bb 08 00 00 00       	mov    $0x8,%ebx
   140563205:	48 89 d9             	mov    %rbx,%rcx
   140563208:	e8 13 32 c3 ff       	call   0x140196420
   14056320d:	48 85 db             	test   %rbx,%rbx
   140563210:	75 17                	jne    0x140563229
   140563212:	48 8d 54 24 30       	lea    0x30(%rsp),%rdx
   140563217:	44 0f 11 3a          	movups %xmm15,(%rdx)
   14056321b:	44 0f 11 7a 10       	movups %xmm15,0x10(%rdx)
   140563220:	31 c0                	xor    %eax,%eax
   140563222:	31 c9                	xor    %ecx,%ecx
   140563224:	e9 9f 00 00 00       	jmp    0x1405632c8
   140563229:	e8 f2 6b b7 ff       	call   0x1400d9e20
   14056322e:	90                   	nop
   14056322f:	48 0f ba e0 3f       	bt     $0x3f,%rax
   140563234:	73 16                	jae    0x14056324c
   140563236:	48 8d 0c 00          	lea    (%rax,%rax,1),%rcx
   14056323a:	48 c1 e9 1f          	shr    $0x1f,%rcx
   14056323e:	48 ba 80 7f b1 d7 0d 	movabs $0xdd7b17f80,%rdx
   140563245:	00 00 00 
   140563248:	48 8d 1c 11          	lea    (%rcx,%rdx,1),%rbx
   14056324c:	48 69 cb 00 ca 9a 3b 	imul   $0x3b9aca00,%rbx,%rcx
   140563253:	25 ff ff ff 3f       	and    $0x3fffffff,%eax
   140563258:	48 63 d0             	movslq %eax,%rdx
   14056325b:	48 01 d1             	add    %rdx,%rcx
   14056325e:	48 ba 00 00 1a 3d eb 	movabs $0xa1b203eb3d1a0000,%rdx
   140563265:	03 b2 a1 
   140563268:	48 8d 04 0a          	lea    (%rdx,%rcx,1),%rax
   14056326c:	44 0f 11 7c 24 50    	movups %xmm15,0x50(%rsp)
   140563272:	e8 c9 a1 b1 ff       	call   0x14007d440
   140563277:	48 8d 0d 82 f3 0c 00 	lea    0xcf382(%rip),%rcx        # 0x140632600
   14056327e:	48 89 4c 24 50       	mov    %rcx,0x50(%rsp)
   140563283:	48 89 44 24 58       	mov    %rax,0x58(%rsp)
   140563288:	48 8d 05 31 e1 15 00 	lea    0x15e131(%rip),%rax        # 0x1406c13c0
   14056328f:	bb 02 00 00 00       	mov    $0x2,%ebx
   140563294:	48 8d 4c 24 50       	lea    0x50(%rsp),%rcx
   140563299:	bf 01 00 00 00       	mov    $0x1,%edi
   14056329e:	48 89 fe             	mov    %rdi,%rsi
   1405632a1:	e8 1a 63 b9 ff       	call   0x1400f95c0
   1405632a6:	48 83 fb 10          	cmp    $0x10,%rbx
   1405632aa:	72 0b                	jb     0x1405632b7
   1405632ac:	bb 10 00 00 00       	mov    $0x10,%ebx
   1405632b1:	48 83 c4 60          	add    $0x60,%rsp
   1405632b5:	5d                   	pop    %rbp
   1405632b6:	c3                   	ret
   1405632b7:	e8 24 41 b2 ff       	call   0x1400873e0
   1405632bc:	40 88 74 0c 31       	mov    %sil,0x31(%rsp,%rcx,1)
   1405632c1:	48 ff c0             	inc    %rax
   1405632c4:	48 83 c1 02          	add    $0x2,%rcx
   1405632c8:	48 83 f8 08          	cmp    $0x8,%rax
   1405632cc:	7d 3a                	jge    0x140563308
   1405632ce:	0f b6 54 04 28       	movzbl 0x28(%rsp,%rax,1),%edx
   1405632d3:	89 d6                	mov    %edx,%esi
   1405632d5:	c0 ea 04             	shr    $0x4,%dl
   1405632d8:	0f b6 d2             	movzbl %dl,%edx
   1405632db:	48 8d 3d 6c 6e 16 00 	lea    0x166e6c(%rip),%rdi        # 0x1406ca14e
   1405632e2:	0f b6 14 17          	movzbl (%rdi,%rdx,1),%edx
   1405632e6:	48 83 f9 10          	cmp    $0x10,%rcx
   1405632ea:	73 39                	jae    0x140563325
   1405632ec:	88 54 0c 30          	mov    %dl,0x30(%rsp,%rcx,1)
   1405632f0:	48 8d 51 01          	lea    0x1(%rcx),%rdx
   1405632f4:	83 e6 0f             	and    $0xf,%esi
   1405632f7:	0f b6 34 3e          	movzbl (%rsi,%rdi,1),%esi
   1405632fb:	0f 1f 44 00 00       	nopl   0x0(%rax,%rax,1)
   140563300:	48 83 fa 10          	cmp    $0x10,%rdx
   140563304:	72 b6                	jb     0x1405632bc
   140563306:	eb 17                	jmp    0x14056331f
   140563308:	31 c0                	xor    %eax,%eax
   14056330a:	48 8d 5c 24 30       	lea    0x30(%rsp),%rbx
   14056330f:	b9 10 00 00 00       	mov    $0x10,%ecx
   140563314:	e8 e7 3e b0 ff       	call   0x140067200
   140563319:	48 83 c4 60          	add    $0x60,%rsp
   14056331d:	5d                   	pop    %rbp
   14056331e:	c3                   	ret
   14056331f:	90                   	nop
   140563320:	e8 bb 40 b2 ff       	call   0x1400873e0
   140563325:	e8 b6 40 b2 ff       	call   0x1400873e0
   14056332a:	90                   	nop
   14056332b:	e8 70 21 b2 ff       	call   0x1400854a0
   140563330:	e9 ab fe ff ff       	jmp    0x1405631e0
   140563335:	cc                   	int3
   140563336:	cc                   	int3
   140563337:	cc                   	int3
   140563338:	cc                   	int3
   140563339:	cc                   	int3
   14056333a:	cc                   	int3
   14056333b:	cc                   	int3
   14056333c:	cc                   	int3
   14056333d:	cc                   	int3
   14056333e:	cc                   	int3
   14056333f:	cc                   	int3
