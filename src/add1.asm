%include "asm_io.inc"

segment .data
	integer1 dd 15	; define a doubleword (32 bits/4 bytes on a 32 bit system) named "integer1" with the value 15
	integer2 dd 6	; define a doubleword named "integer2" with the value 6

segment .bss
	result	resd 1	; reserve one doubleword for the result

segment .text
	global asm_main
asm_main:
	pusha
	mov eax, [integer1]	; eax = int1
	add eax, [integer2]	; eax = int1 + int2
	mov [result], eax	; result = eax = int1 + int2
	call print_int		; print result
	popa
	mov eax, 0
	leave
	ret
