bits 64

extern ft_write

section .data
    newline db 10

section .bss

section .text
    global display_board

;===========================================================================
;FUNCTION       : display_board
;DESCRIPTION    : Display a 3x3 board from a 9-character buffer.
;ARGUMENTS      : RDI - pointer to the 9-character array
;RETURN         : None
;===========================================================================
display_board:
    push r12
    push r13

    mov r12, rdi
    mov r13, 0
.loop:
    mov rdi, 1
    lea rsi, [r12 + r13]
    mov rdx, 3

    call ft_write

    cmp rax, 0
    js .error

    mov rdi, 1
    mov rsi, newline
    mov rdx, 1

    call ft_write

    cmp rax, 0
    js .error
    
    add r13, 3
    cmp r13, 9
    je .done

    jmp .loop

.error:
    pop r13
    pop r12
    ret

.done:
    pop r13
    pop r12
    ret
