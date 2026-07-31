bits 64

extern ft_write
extern ft_read

section .data
    PROMPT_MSG db "Enter your move: "
    PROMPT_LEN equ $ - PROMPT_MSG

section .bss
    buffer resb 2
    trash resb 1

section .text
    global get_move

;===========================================================================
;FUNCTION       : get_move
;DESCRIPTION    : Prompt the user for a move and reads the input from stdin.
;ARGUMENTS      : None
;RETURN         : RAX - ASCII character entered by the user
;===========================================================================
get_move:
    mov rdi, 1
    mov rsi, PROMPT_MSG
    mov rdx, PROMPT_LEN

    call ft_write

    cmp rax, 0
    js .error

    mov rdi, 0
    mov rsi, buffer
    mov rdx, 2

    call ft_read

    cmp rax, 0
    js .error

    cmp byte [buffer + rax - 1], 10
    jne .flush

    cmp rax, 2
    jne .error

    movzx rax, byte [buffer]
    ret

.flush:
    mov rdi, 0
    mov rsi, trash
    mov rdx, 1

    call ft_read

    cmp rax, 0
    js .error

    cmp byte [trash], 10
    jne .flush

.error:
    mov rax, -1
    ret
