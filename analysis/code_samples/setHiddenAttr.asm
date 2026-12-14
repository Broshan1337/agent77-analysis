; ============================================================
; FUNCTION: main.setHiddenAttr
; PURPOSE:  sets the hidden+system file attribute on its copy
; SOURCE:   minecraft.DONOTRUN (agent77/DIDY RAT)
; ADDR:     0x140541800 - 0x140541880
; NOTE:     disassembly excerpt for ANALYSIS ONLY.
;           this is NOT a runnable program. do not run it.
; ============================================================

Disassembly of section .text:

0000000140541800 <.text+0x540800>:
   140541800:	49 3b 66 10          	cmp    0x10(%r14),%rsp
   140541804:	76 44                	jbe    0x14054184a
   140541806:	55                   	push   %rbp
   140541807:	48 89 e5             	mov    %rsp,%rbp
   14054180a:	48 83 ec 10          	sub    $0x10,%rsp
   14054180e:	48 89 44 24 20       	mov    %rax,0x20(%rsp)
   140541813:	e8 08 b2 b7 ff       	call   0x1400bca20
   140541818:	48 85 ff             	test   %rdi,%rdi
   14054181b:	74 05                	je     0x140541822
   14054181d:	31 c0                	xor    %eax,%eax
   14054181f:	90                   	nop
   140541820:	eb 07                	jmp    0x140541829
   140541822:	48 85 db             	test   %rbx,%rbx
   140541825:	76 1d                	jbe    0x140541844
   140541827:	31 ff                	xor    %edi,%edi
   140541829:	48 85 ff             	test   %rdi,%rdi
   14054182c:	74 06                	je     0x140541834
   14054182e:	48 83 c4 10          	add    $0x10,%rsp
   140541832:	5d                   	pop    %rbp
   140541833:	c3                   	ret
   140541834:	bb 26 00 00 00       	mov    $0x26,%ebx
   140541839:	e8 02 12 b8 ff       	call   0x1400c2a40
   14054183e:	48 83 c4 10          	add    $0x10,%rsp
   140541842:	5d                   	pop    %rbp
   140541843:	c3                   	ret
   140541844:	e8 97 5b b4 ff       	call   0x1400873e0
   140541849:	90                   	nop
   14054184a:	48 89 44 24 08       	mov    %rax,0x8(%rsp)
   14054184f:	48 89 5c 24 10       	mov    %rbx,0x10(%rsp)
   140541854:	e8 47 3c b4 ff       	call   0x1400854a0
   140541859:	48 8b 44 24 08       	mov    0x8(%rsp),%rax
   14054185e:	48 8b 5c 24 10       	mov    0x10(%rsp),%rbx
   140541863:	eb 9b                	jmp    0x140541800
   140541865:	cc                   	int3
   140541866:	cc                   	int3
   140541867:	cc                   	int3
   140541868:	cc                   	int3
   140541869:	cc                   	int3
   14054186a:	cc                   	int3
   14054186b:	cc                   	int3
   14054186c:	cc                   	int3
   14054186d:	cc                   	int3
   14054186e:	cc                   	int3
   14054186f:	cc                   	int3
   140541870:	cc                   	int3
   140541871:	cc                   	int3
   140541872:	cc                   	int3
   140541873:	cc                   	int3
   140541874:	cc                   	int3
   140541875:	cc                   	int3
   140541876:	cc                   	int3
   140541877:	cc                   	int3
   140541878:	cc                   	int3
   140541879:	cc                   	int3
   14054187a:	cc                   	int3
   14054187b:	cc                   	int3
   14054187c:	cc                   	int3
   14054187d:	cc                   	int3
   14054187e:	cc                   	int3
   14054187f:	cc                   	int3
