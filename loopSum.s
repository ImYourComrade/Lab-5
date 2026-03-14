.data
Numbers:
    .long 1
    .long 15
    .long 4
    .long 2
    .long 7
    .long 9
    .long 23
    .long 7
    .long 3
    .long 11
Array_length:
    .long 10

main:
intalize:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp
	movl	$0, -4(%rbp)
    movq $Numbers, %rsi
    movl (%rsi), %eax

	jmp	condition

increment:
	addl	$1, -4(%rbp)
condition:
	cmpl	$Array_length, -4(%rbp)
    jge end

    movl (%rsi, %rcx, 4), %ebx
    cmpl %eax, %ebx
	jle	.increment

    movl %ebx, $ebx

end:
    leave
    ret