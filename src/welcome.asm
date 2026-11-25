%include "asm_io.inc"
%define NAME_BUFFER 64

segment .data
	msg1	db	"Enter your name: ", 0
	msg2	db	"Enter the number of times you want your welcome message displayed: ", 0
	wel1	db	"Welcome, ", 0
	wel2	db	"!", 0
    err1    db  "ERROR: Number provided must be less than 100.", 0
    err2    db  "ERROR: Number provided must be greater than 50.", 0

segment .bss
	name	resb	NAME_BUFFER;
    num     resb    1;

segment .text
	global asm_main

	asm_main:
		pusha

		mov		eax, msg1		; move the pointer of the first message in eax
		call	print_string	; print first message, asking user to enter their name
		mov		ebx, 0			; set the index for the name buffer to zero

	read_string_loop:
		call    read_char
		cmp     eax, 0d10               ; check if the char inputted corresponds with ASCII code 10 (Line Feed in Unix)
		je      end_of_string
		cmp     ebx, NAME_BUFFER - 1    ; check if index is equal to size of buffer - 1
		je      end_of_string
		mov     [name + ebx], al        ; move the lower 8 bytes of eax (the ASCII character inputted to the start of the buffer + the offset from the index)
		inc     ebx                     ; increment the index
		jmp		read_string_loop            ; loop unconditionally until user presses enter, or has typed the buffer size - 1

	end_of_string:
		mov		[name + ebx], 0             ; null terminate the string so it can be printed later
		
	input_no_of_welcomes:
		mov		eax, msg2
		call	print_string				; print message asking user to input a number
		call	read_int
		cmp		eax, 50					; check input <= 50, else return error and ask for num again
		jl		err_too_small
		cmp		eax, 100					; check input < 100
		jg		err_too_big
		mov		[num], al					; store the value in eax in the memory location for num
		jmp		welcome_loop

	err_too_big:
		mov		eax, err1
		call	print_string
		jmp		input_no_of_welcomes

	err_too_small:
		mov		eax, err2
		call	print_string
		jmp		input_no_of_welcomes

	welcome_loop:
		cmp		[num], 0						; if num has been decremented to zero, terminate the program with the end subroutine
		je		end
		mov		eax, wel1
		call	print_string
		mov		eax, name
		call	print_string
		mov		eax, wel2
		call	print_string
		call	print_nl
		dec		[num]
		jmp		welcome_loop

	end:
		popa
		mov		eax, 0
		ret

