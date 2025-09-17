section .text
global _start 

print:
push rbp	; prologue
mov rbp, rsp

mov rax, 1
mov rdi, 1
push 0x30
mov rsi, rsp
mov rdx, 8
syscall

leave		; remettre la stack
ret

exit:
mov rax, 60
mov rdi, 0
syscall

_start:
call print
call exit
