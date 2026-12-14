; ============================================================
; FUNCTION: main.detectCoin
; PURPOSE:  crypto-address detection for the clipboard clipper
; SOURCE:   minecraft.DONOTRUN (agent77/DIDY RAT)
; ADDR:     0x1404e63a0 - 0x1404e6680
; NOTE:     disassembly excerpt for ANALYSIS ONLY.
;           this is NOT a runnable program. do not run it.
; ============================================================

Disassembly of section .text:

00000001404e63a0 <.text+0x4e53a0>:
   1404e63a0:	49 3b 66 10          	cmp    0x10(%r14),%rsp
   1404e63a4:	0f 86 9d 02 00 00    	jbe    0x1404e6647
   1404e63aa:	55                   	push   %rbp
   1404e63ab:	48 89 e5             	mov    %rsp,%rbp
   1404e63ae:	48 83 ec 68          	sub    $0x68,%rsp
   1404e63b2:	48 89 9c 24 80 00 00 	mov    %rbx,0x80(%rsp)
   1404e63b9:	00 
   1404e63ba:	48 89 44 24 78       	mov    %rax,0x78(%rsp)
   1404e63bf:	48 8b 15 62 54 6e 00 	mov    0x6e5462(%rip),%rdx        # 0x140bcb828
   1404e63c6:	90                   	nop
   1404e63c7:	44 0f 11 3c 24       	movups %xmm15,(%rsp)
   1404e63cc:	44 0f 11 7c 24 10    	movups %xmm15,0x10(%rsp)
   1404e63d2:	31 c9                	xor    %ecx,%ecx
   1404e63d4:	48 89 cf             	mov    %rcx,%rdi
   1404e63d7:	31 f6                	xor    %esi,%esi
   1404e63d9:	49 89 f0             	mov    %rsi,%r8
   1404e63dc:	49 89 c1             	mov    %rax,%r9
   1404e63df:	49 89 da             	mov    %rbx,%r10
   1404e63e2:	49 89 f3             	mov    %rsi,%r11
   1404e63e5:	48 89 d0             	mov    %rdx,%rax
   1404e63e8:	31 db                	xor    %ebx,%ebx
   1404e63ea:	e8 f1 a0 db ff       	call   0x1402a04e0
   1404e63ef:	48 85 c0             	test   %rax,%rax
   1404e63f2:	0f 85 3d 02 00 00    	jne    0x1404e6635
   1404e63f8:	48 8b 05 31 54 6e 00 	mov    0x6e5431(%rip),%rax        # 0x140bcb830
   1404e63ff:	90                   	nop
   1404e6400:	44 0f 11 3c 24       	movups %xmm15,(%rsp)
   1404e6405:	44 0f 11 7c 24 10    	movups %xmm15,0x10(%rsp)
   1404e640b:	31 db                	xor    %ebx,%ebx
   1404e640d:	31 c9                	xor    %ecx,%ecx
   1404e640f:	48 89 cf             	mov    %rcx,%rdi
   1404e6412:	31 f6                	xor    %esi,%esi
   1404e6414:	49 89 f0             	mov    %rsi,%r8
   1404e6417:	4c 8b 4c 24 78       	mov    0x78(%rsp),%r9
   1404e641c:	4c 8b 94 24 80 00 00 	mov    0x80(%rsp),%r10
   1404e6423:	00 
   1404e6424:	49 89 f3             	mov    %rsi,%r11
   1404e6427:	e8 b4 a0 db ff       	call   0x1402a04e0
   1404e642c:	48 85 c0             	test   %rax,%rax
   1404e642f:	0f 85 ee 01 00 00    	jne    0x1404e6623
   1404e6435:	48 8b 05 fc 53 6e 00 	mov    0x6e53fc(%rip),%rax        # 0x140bcb838
   1404e643c:	90                   	nop
   1404e643d:	44 0f 11 3c 24       	movups %xmm15,(%rsp)
   1404e6442:	44 0f 11 7c 24 10    	movups %xmm15,0x10(%rsp)
   1404e6448:	31 db                	xor    %ebx,%ebx
   1404e644a:	31 c9                	xor    %ecx,%ecx
   1404e644c:	48 89 cf             	mov    %rcx,%rdi
   1404e644f:	31 f6                	xor    %esi,%esi
   1404e6451:	49 89 f0             	mov    %rsi,%r8
   1404e6454:	4c 8b 4c 24 78       	mov    0x78(%rsp),%r9
   1404e6459:	4c 8b 94 24 80 00 00 	mov    0x80(%rsp),%r10
   1404e6460:	00 
   1404e6461:	49 89 f3             	mov    %rsi,%r11
   1404e6464:	e8 77 a0 db ff       	call   0x1402a04e0
   1404e6469:	48 85 c0             	test   %rax,%rax
   1404e646c:	0f 85 9f 01 00 00    	jne    0x1404e6611
   1404e6472:	48 8b 05 c7 53 6e 00 	mov    0x6e53c7(%rip),%rax        # 0x140bcb840
   1404e6479:	90                   	nop
   1404e647a:	44 0f 11 3c 24       	movups %xmm15,(%rsp)
   1404e647f:	44 0f 11 7c 24 10    	movups %xmm15,0x10(%rsp)
   1404e6485:	31 db                	xor    %ebx,%ebx
   1404e6487:	31 c9                	xor    %ecx,%ecx
   1404e6489:	48 89 cf             	mov    %rcx,%rdi
   1404e648c:	31 f6                	xor    %esi,%esi
   1404e648e:	49 89 f0             	mov    %rsi,%r8
   1404e6491:	4c 8b 4c 24 78       	mov    0x78(%rsp),%r9
   1404e6496:	4c 8b 94 24 80 00 00 	mov    0x80(%rsp),%r10
   1404e649d:	00 
   1404e649e:	49 89 f3             	mov    %rsi,%r11
   1404e64a1:	e8 3a a0 db ff       	call   0x1402a04e0
   1404e64a6:	48 85 c0             	test   %rax,%rax
   1404e64a9:	0f 85 50 01 00 00    	jne    0x1404e65ff
   1404e64af:	48 8b 05 92 53 6e 00 	mov    0x6e5392(%rip),%rax        # 0x140bcb848
   1404e64b6:	90                   	nop
   1404e64b7:	44 0f 11 3c 24       	movups %xmm15,(%rsp)
   1404e64bc:	44 0f 11 7c 24 10    	movups %xmm15,0x10(%rsp)
   1404e64c2:	31 db                	xor    %ebx,%ebx
   1404e64c4:	31 c9                	xor    %ecx,%ecx
   1404e64c6:	48 89 cf             	mov    %rcx,%rdi
   1404e64c9:	31 f6                	xor    %esi,%esi
   1404e64cb:	49 89 f0             	mov    %rsi,%r8
   1404e64ce:	4c 8b 4c 24 78       	mov    0x78(%rsp),%r9
   1404e64d3:	4c 8b 94 24 80 00 00 	mov    0x80(%rsp),%r10
   1404e64da:	00 
   1404e64db:	49 89 f3             	mov    %rsi,%r11
   1404e64de:	66 90                	xchg   %ax,%ax
   1404e64e0:	e8 fb 9f db ff       	call   0x1402a04e0
   1404e64e5:	48 85 c0             	test   %rax,%rax
   1404e64e8:	0f 85 ff 00 00 00    	jne    0x1404e65ed
   1404e64ee:	48 8b 05 5b 53 6e 00 	mov    0x6e535b(%rip),%rax        # 0x140bcb850
   1404e64f5:	90                   	nop
   1404e64f6:	44 0f 11 3c 24       	movups %xmm15,(%rsp)
   1404e64fb:	44 0f 11 7c 24 10    	movups %xmm15,0x10(%rsp)
   1404e6501:	31 db                	xor    %ebx,%ebx
   1404e6503:	31 c9                	xor    %ecx,%ecx
   1404e6505:	48 89 cf             	mov    %rcx,%rdi
   1404e6508:	31 f6                	xor    %esi,%esi
   1404e650a:	49 89 f0             	mov    %rsi,%r8
   1404e650d:	4c 8b 4c 24 78       	mov    0x78(%rsp),%r9
   1404e6512:	4c 8b 94 24 80 00 00 	mov    0x80(%rsp),%r10
   1404e6519:	00 
   1404e651a:	49 89 f3             	mov    %rsi,%r11
   1404e651d:	0f 1f 00             	nopl   (%rax)
   1404e6520:	e8 bb 9f db ff       	call   0x1402a04e0
   1404e6525:	48 85 c0             	test   %rax,%rax
   1404e6528:	0f 85 ad 00 00 00    	jne    0x1404e65db
   1404e652e:	48 8b 05 23 53 6e 00 	mov    0x6e5323(%rip),%rax        # 0x140bcb858
   1404e6535:	90                   	nop
   1404e6536:	44 0f 11 3c 24       	movups %xmm15,(%rsp)
   1404e653b:	44 0f 11 7c 24 10    	movups %xmm15,0x10(%rsp)
   1404e6541:	31 db                	xor    %ebx,%ebx
   1404e6543:	31 c9                	xor    %ecx,%ecx
   1404e6545:	48 89 cf             	mov    %rcx,%rdi
   1404e6548:	31 f6                	xor    %esi,%esi
   1404e654a:	49 89 f0             	mov    %rsi,%r8
   1404e654d:	4c 8b 4c 24 78       	mov    0x78(%rsp),%r9
   1404e6552:	4c 8b 94 24 80 00 00 	mov    0x80(%rsp),%r10
   1404e6559:	00 
   1404e655a:	49 89 f3             	mov    %rsi,%r11
   1404e655d:	0f 1f 00             	nopl   (%rax)
   1404e6560:	e8 7b 9f db ff       	call   0x1402a04e0
   1404e6565:	48 85 c0             	test   %rax,%rax
   1404e6568:	75 5f                	jne    0x1404e65c9
   1404e656a:	48 8b 05 ef 52 6e 00 	mov    0x6e52ef(%rip),%rax        # 0x140bcb860
   1404e6571:	90                   	nop
   1404e6572:	44 0f 11 3c 24       	movups %xmm15,(%rsp)
   1404e6577:	44 0f 11 7c 24 10    	movups %xmm15,0x10(%rsp)
   1404e657d:	31 db                	xor    %ebx,%ebx
   1404e657f:	31 c9                	xor    %ecx,%ecx
   1404e6581:	48 89 cf             	mov    %rcx,%rdi
   1404e6584:	31 f6                	xor    %esi,%esi
   1404e6586:	49 89 f0             	mov    %rsi,%r8
   1404e6589:	4c 8b 4c 24 78       	mov    0x78(%rsp),%r9
   1404e658e:	4c 8b 94 24 80 00 00 	mov    0x80(%rsp),%r10
   1404e6595:	00 
   1404e6596:	49 89 f3             	mov    %rsi,%r11
   1404e6599:	e8 42 9f db ff       	call   0x1402a04e0
   1404e659e:	66 90                	xchg   %ax,%ax
   1404e65a0:	48 85 c0             	test   %rax,%rax
   1404e65a3:	74 12                	je     0x1404e65b7
   1404e65a5:	48 8d 05 fc b2 1d 00 	lea    0x1db2fc(%rip),%rax        # 0x1406c18a8
   1404e65ac:	bb 04 00 00 00       	mov    $0x4,%ebx
   1404e65b1:	48 83 c4 68          	add    $0x68,%rsp
   1404e65b5:	5d                   	pop    %rbp
   1404e65b6:	c3                   	ret
   1404e65b7:	48 8d 05 62 c4 1d 00 	lea    0x1dc462(%rip),%rax        # 0x1406c2a20
   1404e65be:	bb 07 00 00 00       	mov    $0x7,%ebx
   1404e65c3:	48 83 c4 68          	add    $0x68,%rsp
   1404e65c7:	5d                   	pop    %rbp
   1404e65c8:	c3                   	ret
   1404e65c9:	48 8d 05 89 af 1d 00 	lea    0x1daf89(%rip),%rax        # 0x1406c1559
   1404e65d0:	bb 03 00 00 00       	mov    $0x3,%ebx
   1404e65d5:	48 83 c4 68          	add    $0x68,%rsp
   1404e65d9:	5d                   	pop    %rbp
   1404e65da:	c3                   	ret
   1404e65db:	48 8d 05 74 af 1d 00 	lea    0x1daf74(%rip),%rax        # 0x1406c1556
   1404e65e2:	bb 03 00 00 00       	mov    $0x3,%ebx
   1404e65e7:	48 83 c4 68          	add    $0x68,%rsp
   1404e65eb:	5d                   	pop    %rbp
   1404e65ec:	c3                   	ret
   1404e65ed:	48 8d 05 5f af 1d 00 	lea    0x1daf5f(%rip),%rax        # 0x1406c1553
   1404e65f4:	bb 03 00 00 00       	mov    $0x3,%ebx
   1404e65f9:	48 83 c4 68          	add    $0x68,%rsp
   1404e65fd:	5d                   	pop    %rbp
   1404e65fe:	c3                   	ret
   1404e65ff:	48 8d 05 4a af 1d 00 	lea    0x1daf4a(%rip),%rax        # 0x1406c1550
   1404e6606:	bb 03 00 00 00       	mov    $0x3,%ebx
   1404e660b:	48 83 c4 68          	add    $0x68,%rsp
   1404e660f:	5d                   	pop    %rbp
   1404e6610:	c3                   	ret
   1404e6611:	48 8d 05 35 af 1d 00 	lea    0x1daf35(%rip),%rax        # 0x1406c154d
   1404e6618:	bb 03 00 00 00       	mov    $0x3,%ebx
   1404e661d:	48 83 c4 68          	add    $0x68,%rsp
   1404e6621:	5d                   	pop    %rbp
   1404e6622:	c3                   	ret
   1404e6623:	48 8d 05 20 af 1d 00 	lea    0x1daf20(%rip),%rax        # 0x1406c154a
   1404e662a:	bb 03 00 00 00       	mov    $0x3,%ebx
   1404e662f:	48 83 c4 68          	add    $0x68,%rsp
   1404e6633:	5d                   	pop    %rbp
   1404e6634:	c3                   	ret
   1404e6635:	48 8d 05 0b af 1d 00 	lea    0x1daf0b(%rip),%rax        # 0x1406c1547
   1404e663c:	bb 03 00 00 00       	mov    $0x3,%ebx
   1404e6641:	48 83 c4 68          	add    $0x68,%rsp
   1404e6645:	5d                   	pop    %rbp
   1404e6646:	c3                   	ret
   1404e6647:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
   1404e664c:	48 89 5c 24 10       	mov    %rbx,0x10(%rsp)
   1404e6651:	e8 4a ee b9 ff       	call   0x1400854a0
   1404e6656:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
   1404e665b:	48 8b 5c 24 10       	mov    0x10(%rsp),%rbx
   1404e6660:	e9 3b fd ff ff       	jmp    0x1404e63a0
   1404e6665:	cc                   	int3
   1404e6666:	cc                   	int3
   1404e6667:	cc                   	int3
   1404e6668:	cc                   	int3
   1404e6669:	cc                   	int3
   1404e666a:	cc                   	int3
   1404e666b:	cc                   	int3
   1404e666c:	cc                   	int3
   1404e666d:	cc                   	int3
   1404e666e:	cc                   	int3
   1404e666f:	cc                   	int3
   1404e6670:	cc                   	int3
   1404e6671:	cc                   	int3
   1404e6672:	cc                   	int3
   1404e6673:	cc                   	int3
   1404e6674:	cc                   	int3
   1404e6675:	cc                   	int3
   1404e6676:	cc                   	int3
   1404e6677:	cc                   	int3
   1404e6678:	cc                   	int3
   1404e6679:	cc                   	int3
   1404e667a:	cc                   	int3
   1404e667b:	cc                   	int3
   1404e667c:	cc                   	int3
   1404e667d:	cc                   	int3
   1404e667e:	cc                   	int3
   1404e667f:	cc                   	int3
