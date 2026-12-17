format binary
use64

	mov ebx, 10
	mov rbp, rsp
	push 10
.loop:
	xor edx, edx
	div rbx
	add dl, '0'
	push rdx
	test rax, rax
	jnz .loop

	mov rax, 1
	mov rdi, 1
	mov rsi, rsp
	mov rdx, rbp
	sub rdx, rsp
	syscall
	mov rsp, rbp




