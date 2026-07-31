bits 64

section .data
    win_line db 0,1,2  3,4,5  6,7,8  0,3,6  1,4,7  2,5,8  0,4,8  2,4,6

section .bss

section .text
    global check_win

;===========================================================================
;FUNCTION       : check_win
;DESCRIPTION    : Check the win lines and return the winner or 0 if there is no winner
;ARGUMENTS      : RDI - pointer to the 3x3 board
;RETURN         : 'X', 'O' or 0
;===========================================================================
check_win:
