; ============================================================
; FUNCTION: main.acquireMutex
; PURPOSE:  single-instance mutex lock (Local\DIDY_* style)
; SOURCE:   minecraft.DONOTRUN (agent77/DIDY RAT)
; ADDR:     0x1405518c0 - 0x1405519e0
; NOTE:     disassembly excerpt for ANALYSIS ONLY.
;           this is NOT a runnable program. do not run it.
; ============================================================

Disassembly of section .text:

00000001405518c0 <.text+0x5508c0>:
   1405518c0:	49 3b 66 10          	cmp    0x10(%r14),%rsp
   1405518c4:	0f 86 ee 00 00 00    	jbe    0x1405519b8
   1405518ca:	55                   	push   %rbp
   1405518cb:	48 89 e5             	mov    %rsp,%rbp
   1405518ce:	48 83 ec 70          	sub    $0x70,%rsp
   1405518d2:	e8 c9 f4 fe ff       	call   0x140540da0
   1405518d7:	4c 8b 15 72 aa 67 00 	mov    0x67aa72(%rip),%r10        # 0x140bcc350
   1405518de:	4c 8b 1d 73 aa 67 00 	mov    0x67aa73(%rip),%r11        # 0x140bcc358
   1405518e5:	b9 11 00 00 00       	mov    $0x11,%ecx
   1405518ea:	48 89 c7             	mov    %rax,%rdi
   1405518ed:	48 89 de             	mov    %rbx,%rsi
   1405518f0:	4c 8d 05 21 f6 1a 00 	lea    0x1af621(%rip),%r8        # 0x140700f18
   1405518f7:	41 b9 01 00 00 00    	mov    $0x1,%r9d
   1405518fd:	48 8d 44 24 48       	lea    0x48(%rsp),%rax
   140551902:	48 8d 1d 03 99 17 00 	lea    0x179903(%rip),%rbx        # 0x1406cb20c
   140551909:	e8 f2 52 b1 ff       	call   0x140066c00
   14055190e:	e8 0d b1 b6 ff       	call   0x1400bca20
   140551913:	48 85 ff             	test   %rdi,%rdi
   140551916:	74 08                	je     0x140551920
   140551918:	31 c0                	xor    %eax,%eax
   14055191a:	eb 0d                	jmp    0x140551929
   14055191c:	0f 1f 40 00          	nopl   0x0(%rax)
   140551920:	48 85 db             	test   %rbx,%rbx
   140551923:	0f 86 89 00 00 00    	jbe    0x1405519b2
   140551929:	48 89 44 24 68       	mov    %rax,0x68(%rsp)
   14055192e:	48 8d 05 ab 6a 0e 00 	lea    0xe6aab(%rip),%rax        # 0x1406383e0
   140551935:	e8 e6 d0 ac ff       	call   0x14001ea20
   14055193a:	48 8b 4c 24 68       	mov    0x68(%rsp),%rcx
   14055193f:	48 89 48 10          	mov    %rcx,0x10(%rax)
   140551943:	48 8b 0d de 4b 65 00 	mov    0x654bde(%rip),%rcx        # 0x140ba6528
   14055194a:	48 89 c3             	mov    %rax,%rbx
   14055194d:	bf 03 00 00 00       	mov    $0x3,%edi
   140551952:	48 89 c8             	mov    %rcx,%rax
   140551955:	48 89 f9             	mov    %rdi,%rcx
   140551958:	e8 23 87 b6 ff       	call   0x1400ba080
   14055195d:	0f 1f 00             	nopl   (%rax)
   140551960:	48 85 c0             	test   %rax,%rax
   140551963:	74 45                	je     0x1405519aa
   140551965:	48 8d 15 34 4a 1b 00 	lea    0x1b4a34(%rip),%rdx        # 0x1407063a0
   14055196c:	48 39 d1             	cmp    %rdx,%rcx
   14055196f:	75 05                	jne    0x140551976
   140551971:	48 8b 0f             	mov    (%rdi),%rcx
   140551974:	eb 05                	jmp    0x14055197b
   140551976:	b9 00 00 00 00       	mov    $0x0,%ecx
   14055197b:	75 14                	jne    0x140551991
   14055197d:	0f 1f 00             	nopl   (%rax)
   140551980:	48 81 f9 b7 00 00 00 	cmp    $0xb7,%rcx
   140551987:	75 08                	jne    0x140551991
   140551989:	31 c0                	xor    %eax,%eax
   14055198b:	48 83 c4 70          	add    $0x70,%rsp
   14055198f:	5d                   	pop    %rbp
   140551990:	c3                   	ret
   140551991:	48 89 05 c8 33 6c 00 	mov    %rax,0x6c33c8(%rip)        # 0x140c14d60
   140551998:	c6 05 00 31 6c 00 01 	movb   $0x1,0x6c3100(%rip)        # 0x140c14a9f
   14055199f:	b8 01 00 00 00       	mov    $0x1,%eax
   1405519a4:	48 83 c4 70          	add    $0x70,%rsp
   1405519a8:	5d                   	pop    %rbp
   1405519a9:	c3                   	ret
   1405519aa:	31 c0                	xor    %eax,%eax
   1405519ac:	48 83 c4 70          	add    $0x70,%rsp
   1405519b0:	5d                   	pop    %rbp
   1405519b1:	c3                   	ret
   1405519b2:	e8 29 5a b3 ff       	call   0x1400873e0
   1405519b7:	90                   	nop
   1405519b8:	e8 e3 3a b3 ff       	call   0x1400854a0
   1405519bd:	0f 1f 00             	nopl   (%rax)
   1405519c0:	e9 fb fe ff ff       	jmp    0x1405518c0
   1405519c5:	cc                   	int3
   1405519c6:	cc                   	int3
   1405519c7:	cc                   	int3
   1405519c8:	cc                   	int3
   1405519c9:	cc                   	int3
   1405519ca:	cc                   	int3
   1405519cb:	cc                   	int3
   1405519cc:	cc                   	int3
   1405519cd:	cc                   	int3
   1405519ce:	cc                   	int3
   1405519cf:	cc                   	int3
   1405519d0:	cc                   	int3
   1405519d1:	cc                   	int3
   1405519d2:	cc                   	int3
   1405519d3:	cc                   	int3
   1405519d4:	cc                   	int3
   1405519d5:	cc                   	int3
   1405519d6:	cc                   	int3
   1405519d7:	cc                   	int3
   1405519d8:	cc                   	int3
   1405519d9:	cc                   	int3
   1405519da:	cc                   	int3
   1405519db:	cc                   	int3
   1405519dc:	cc                   	int3
   1405519dd:	cc                   	int3
   1405519de:	cc                   	int3
   1405519df:	cc                   	int3
