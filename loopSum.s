.section .data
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

.section .text
.globl  intalize

main:
intalize:
	pushq	%rbp
	movq	%rsp, %rbp
	subq	$16, %rsp

    movq    $Numbers, %rsi
	movl	$0, %ecx
    movl    $0, %eax

	jmp     condition

loop_code:
    addl    (%rsi, %rcx, 4), %eax

increment:
	addl	$1, %ecx

condition:
	cmpl	Array_length, %ecx
    jl      loop_code

end:
    leave
    ret
