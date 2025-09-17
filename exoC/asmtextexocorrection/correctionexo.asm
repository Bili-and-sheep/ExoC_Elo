section .text
	global _start

_start:
	mov rax, 4
	add rax, 2	; 2 = immédiate

	add rax, 30h	; 30h = 0 en hexa on peut aussi ecrire 0x30
	push rax	; maj rsp

	mov rax, 1	; pour dire qu c'est write
	mov rdi, 1	; pour dire que c'est stdout
	mov rsi, rsp	; adresse
	mov rdx, 8	; erreur pas de 8 en longeuer mais 1 vu qu'il y a un octet
	syscall		; moyen de com = registre

	mov rax, 60	; 60 = exit mais il manque un parametre donc celui de rdi qui est le code d'erreur 
	mov rdi, 0
	syscall
