section .text
    global _start

_start:
mov rax, 4      ; rax = 2
mov rbx, 3      ; rbx = 2
add rax, rbx    ; rax = rax + rbx

add rax, 0x30	; transformation du chiffre en code ascii avec addition 0 + 4 + j'ai pris partie du code du hello
push rax
mov rax, 1      ; rax = 1 permets ecriture
mov rdi, 1      
mov rsi, rsp   	; rax = rax + rbx
mov rdx, 1	; longeur de 1 caractère
syscall

mov rax, 60
syscall
mov rdi, 0
syscall




