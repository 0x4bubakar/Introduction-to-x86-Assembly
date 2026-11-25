%include "asm_io.inc"

segment .data
    msg1    db  "Enter the smaller of the two positive integers in the range you would like to sum.", 0
    msg2    db  "Enter the larger of the two positive integers.", 0
    out1    db  "Sum of numbers from ", 0
    out2    db  " to ", 0
    out3    db  " inclusive is ", 0
    err     db  "Error: Invalid range! Must be between 1 and 100, and start <= end.", 0

segment .bss
    input1      resb    4
    input2      resb    4
    array       resb    100
    num_items   resb    4


segment .text
    global asm_main

	asm_main:
		pusha

        mov     eax, msg1
        call    print_string
        call    read_int
        mov     [input1], eax
        call    print_nl
        mov     eax, msg2
        call    print_string
        call    read_int
        mov     [input2], eax
        call    print_nl

    validate_range:
        mov     eax, [input1]           ; load one of the inputs into a register as memory to memory comparison (cmp [in1], [in2]) in x86 assembly is forbidden
        cmp     eax, [input2]           ; if lower bound is greater than upper bound, throw error
        jg      range_error
        cmp     [input1], 1             ; if lower bound is less than 1, throw error
        jl      range_error
        cmp     [input1], 100           ; if lower bound is greater than 100, throw error
        jg      range_error
        cmp     [input2], 1             ; if upper bound is less than 1, throw error
        jl      range_error
        cmp     [input2], 100           ; if upper bound is greater than 100, throw error
        jg      range_error

        mov     eax, [input2]           ; calculate the number of items to sum as upper bound - lower bound + 1 
        sub     eax, [input1]
        add     eax, 1
        mov     [num_items], eax        ; move number of items to sum in num_items

        mov     ebx, 0                  ; before initialising array, set ebx to 0. ebx will be our "index"
        mov     ecx, [input1]           ; let ecx be the value of the item - in this case the lower bound
        jmp     initalise_array         ; jump unconditionally to the initialise array subroutine

    range_error:
        mov     eax, err                ; move address of error message into eax and call print string function
        call    print_string
        jmp     end                     ; jump to end function and terminate program

    initalise_array:
        mov     eax, [num_items]        ; move # of items (array length) to temporary register eax
        cmp     ebx, eax                ; if: all items are initialised (ebx = num_items -> has reached num items)
        jge     add_numbers             ;       go to add_numbers
                                        ;
        mov     [array + ebx], cl       ; else: store current number (stored in lower 8 bits of ecx) into array[ebx] 
        inc     ebx                     ;       and move to next index
        inc     ecx                     ;       and move to next value in array
        jmp     initalise_array         ; loop this subroutine

    add_numbers:
        mov     ecx, 0                  ; reset eax to 0 so it can act as an index
        mov     eax, 0                  ; reset eax to 0 as it will now store current total
    
    sum_loop:
        cmp     ecx, [input2]            ; if all numbers have been added (i.e. the offset ecx has reached UB) go to end
        jge     sum_print

        movzx   edx, byte [array + ecx]  ; move the 8-bit value into 32-bit register edx, padding the upper bits with zeroes 
        add     eax, edx                 ; add the current number to be summed to our running total
        inc     ecx                      ; increment the offset so we can move to the next number in our "array"
        jmp     sum_loop

    sum_print:
        push    eax                     ; push eax (the sum) on the stack temporarily
        mov     eax, out1               ; "Sum of numbers from "
        call    print_string
        mov     eax, [input1]           ; [lower bound]
        call    print_int
        mov     eax, out2               ; " to "
        call    print_string
        mov     eax, [input2]           ; [upper bound]
        call    print_int
        mov     eax, out3               ; " inclusive is "
        call    print_string
        pop     eax                     ; pop sum from stack into eax to be printed
        call    print_int
    
    end:
        call    print_nl
        popa
		mov		eax, 0
		ret
