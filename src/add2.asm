%include "asm_io.inc"

segment .data
	msg1	db	"Enter a number: ", 0
	msg2	db	"The sum of ", 0
	msg3	db	" and ", 0
	msg4	db	" is: ", 0

segment .bss
	integer1	resd	1; first integer
	integer2	resd	1; second integer
	result		resd	1; result

segment .text
	global asm_main

asm_main:
	pusha

	mov		eax,msg1		; move the pointer of the first message in eax
	call	print_string	; print first message, asking user to enter a number
	call 	read_int		; calls read_int routine from asm_io 
	mov		[integer1], eax	; stores the integer entered by user as the value of integer1
	mov 	eax, msg1		; moves pointer of first message to eax again
	call print_string
	call read_int			; read the second integer from user input
	mov		[integer2],eax	; store the second integer in memory
	mov		eax, [integer1]	; eax = first int
	add		eax, [integer2]	; 	eax += second int
	mov		[result], eax	; store contents of eax in result
	mov		eax, msg2		; move the address of the second message in eax 
	call print_string		; print the message of the address stored in eax
	mov		eax, [integer1]	; move value of first number to eax
	call print_int 			; print first number
	mov		eax, msg3
	call print_string		; print " and "
	mov		eax, [integer2]	; move second number to eax
	call print_int			; print second number 
	mov		eax, msg4		; move address of fourth message to eax
	call print_string		; print " is "
	mov		eax, [result]	; move value of result to eax
	call print_int			; print result
	call print_nl			; print a new line
	
	popa
	mov		eax, 0
	ret
