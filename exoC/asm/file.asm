section .text
    global _start

_start:
    mov rax, 4      ; rax = 4
    mov rbx, 4      ; rbx = 4
    add rax, rbx    ; rax = rax + rbx
    
    mov rdi, rax    ; code de retour = somme
    mov rax, 60     ; syscall exit
    syscall
