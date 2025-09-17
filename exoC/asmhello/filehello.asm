section .text
    global _start

_start:
    mov rax, 0A21216F6C6C6568h
    push rax
    mov rax, 1      ; rax = 1
    mov rdi, 1      ; rbx = 2
    mov rsi, rsp    ; rax = rax + rbx
    mov rdx, 8    ; code de retour = somme
    syscall
    mov rax, 60
    syscall
    mov rdi, 0
    syscall
