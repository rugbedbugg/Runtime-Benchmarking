	.file	"sum.cpp"
	.text
	.p2align 4
	.globl	sum
	.type	sum, @function
sum:
.LFB15:
	.cfi_startproc
	testq	%rsi, %rsi
	je	.L9
	leaq	-1(%rsi), %rax
	cmpq	$6, %rax
	jbe	.L10
	movq	%rsi, %rdx
	movq	%rdi, %rax
	vpxor	%xmm1, %xmm1, %xmm1
	shrq	$3, %rdx
	salq	$5, %rdx
	addq	%rdi, %rdx
	.p2align 6
	.p2align 4
	.p2align 3
.L4:
	vmovdqu	(%rax), %ymm0
	addq	$32, %rax
	vpmovsxdq	%xmm0, %ymm2
	vextracti128	$0x1, %ymm0, %xmm0
	vpaddq	%ymm1, %ymm2, %ymm1
	vpmovsxdq	%xmm0, %ymm0
	vpaddq	%ymm1, %ymm0, %ymm1
	cmpq	%rdx, %rax
	jne	.L4
	vextracti128	$0x1, %ymm1, %xmm0
	vpaddq	%xmm1, %xmm0, %xmm1
	vpsrldq	$8, %xmm1, %xmm0
	vpaddq	%xmm0, %xmm1, %xmm0
	vmovq	%xmm0, %rax
	testb	$7, %sil
	je	.L18
	movq	%rsi, %rdx
	andq	$-8, %rdx
	vzeroupper
.L3:
	movq	%rsi, %rcx
	subq	%rdx, %rcx
	leaq	-1(%rcx), %r8
	cmpq	$2, %r8
	jbe	.L7
	vmovdqu	(%rdi,%rdx,4), %xmm0
	vpmovsxdq	%xmm0, %xmm2
	vpsrldq	$8, %xmm0, %xmm0
	vpmovsxdq	%xmm0, %xmm0
	vpaddq	%xmm1, %xmm2, %xmm1
	vpaddq	%xmm1, %xmm0, %xmm0
	vpsrldq	$8, %xmm0, %xmm1
	vpaddq	%xmm1, %xmm0, %xmm0
	vmovq	%xmm0, %rax
	testb	$3, %cl
	je	.L1
	andq	$-4, %rcx
	addq	%rcx, %rdx
.L7:
	movslq	(%rdi,%rdx,4), %r8
	leaq	0(,%rdx,4), %rcx
	addq	%r8, %rax
	leaq	1(%rdx), %r8
	cmpq	%rsi, %r8
	jnb	.L1
	movslq	4(%rdi,%rcx), %r8
	addq	$2, %rdx
	addq	%r8, %rax
	cmpq	%rsi, %rdx
	jnb	.L1
	movslq	8(%rdi,%rcx), %rdx
	addq	%rdx, %rax
	ret
	.p2align 4
	.p2align 3
.L18:
	vzeroupper
.L1:
	ret
	.p2align 4
	.p2align 3
.L9:
	xorl	%eax, %eax
	ret
.L10:
	vpxor	%xmm1, %xmm1, %xmm1
	xorl	%edx, %edx
	xorl	%eax, %eax
	jmp	.L3
	.cfi_endproc
.LFE15:
	.size	sum, .-sum
	.ident	"GCC: (GNU) 15.2.1 20251112"
	.section	.note.GNU-stack,"",@progbits
