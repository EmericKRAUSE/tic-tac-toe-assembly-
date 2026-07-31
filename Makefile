NAME		=	tic-tac-toe
NASM		=	nasm
NASMFLAGS	=	-f elf64
LD			=	ld

LIBASM_DIR	=	libasm
LIBASM		=	${LIBASM_DIR}/libasm.a
LDFLAGS		=	-L${LIBASM_DIR} -lasm

SRCS		=	src/entry.asm \
				src/input.asm \
				src/display.asm
OBJS		=	${SRCS:.asm=.o}

all: ${NAME}

${LIBASM}:
	make -C ${LIBASM_DIR}

${NAME}: ${OBJS} ${LIBASM}
	${LD} ${OBJS} ${LDFLAGS} -o ${NAME}

%.o: %.asm
	${NASM} ${NASMFLAGS} $< -o $@

clean:
	rm -f ${OBJS}
	make -C ${LIBASM_DIR} clean

fclean: clean
	rm -f ${NAME}
	make -C ${LIBASM_DIR} fclean

re: fclean all

.PHONY: all clean fclean re
