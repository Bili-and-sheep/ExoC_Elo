section .text
global _start

print:
mov rax, 1
mov rdi, 1
push 0x30
mov rsi, rsp
mov rdx, 8
syscall
pop rax
ret

exit:
mov rax, 60
mov rdi, 0
syscall
ret

_start:
call print
call exit
