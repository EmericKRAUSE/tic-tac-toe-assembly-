# Tic-Tac-Toe in x86-64 Assembly

A 2-player Tic-Tac-Toe implementation in pure x86-64 Assembly (NASM) for Linux, built using custom system calls (`ft_read`, `ft_write`).

## Features
- **Zero Standard C Library**: Relies directly on custom system call wrappers (`sys_read`, `sys_write`).
- **Input Sanitization**: Handles overflow, invalid ASCII inputs, and automatically flushes extra characters in `stdin` buffer.
- **Lookup-Table Win Check**: Efficient win verification iterating through 8 winning line combinations.

## Building & Running

```bash
make
./tictactoe