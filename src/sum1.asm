%include "asm_io.inc"

segment .data
    output_msg  db  "Sum of numbers from 1 to 100 inclusive is: ", 0

segment .bss
    array   resb    100

segment .text
    global asm_main

	asm_main:
		pusha
        mov     ebx, 0  ; initialise 0 for index used for tracking initialised numbers in array
        mov     ecx, 0  ; initialise 0 for index used for tracking numbers added

    initalise_array:
        cmp     ebx, 100                ; if 100 elements have been initalised:
        jge     add_numbers             ; go to add_loop

        mov     eax, ebx                ; else: copy index to temp register
        inc     eax                     ;       and increment eax (eax = ebx + 1)
        mov     [array + ebx], al       ;       and initialise the location at array + offset with its number
        inc     ebx                     ;       and increment ebx

        jmp     initalise_array         ; loop this subroutine

    add_numbers:
        mov     eax, 0                  ; reset eax to 0 as it will now store current total
    
    sum_loop:
        cmp     ecx, 100                ; if all numbers have been added (i.e. the offset ecx has reached 99) go to end
        jge     end

        movzx   edx, byte [array + ecx] 
        add     eax, edx
        inc     ecx
        jmp     sum_loop

    end:
        push    eax                     ; push eax on the stack temporarily
        mov     eax, output_msg
        call    print_string
        pop     eax                     ; restore final sum in eax to be printed
        call    print_int
        call    print_nl

        popa
		mov		eax, 0
		ret
