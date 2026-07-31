bits 64

extern get_move
extern display_board

section .data
    board times 9 db '.'

section .bss
    dummy_errno resd 1

section .text
    global _start
    global __errno_location

_start:
    push r12
    mov r12, 0

.loop:
    call get_move
    cmp rax, -1
    je .loop

    sub rax, 48
    dec rax

    test r12, 1
    je .set_x
    jmp .set_o

.set_x:
    mov byte [board + rax], 'X'
    jmp .after_place

.set_o:
    mov byte [board + rax], 'O'
    jmp .after_place

.after_place:
    mov rdi, board
    call display_board
    inc r12
    cmp r12, 9
    je .exit
    jmp .loop

.exit:
    pop r12
    mov rax, 60
    mov rdi, 0
    syscall

__errno_location:
    mov rax, dummy_errno
    ret
