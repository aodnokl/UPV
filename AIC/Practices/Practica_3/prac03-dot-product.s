# ============================================================
# Practica 3 - AIC-IA: La memoria cache
# ============================================================
.data 0x10000000
    vec1:   .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16  # Vector 1
    vec2:   .word 16, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6, 5, 4, 3, 2, 1  # Vector 2
    result: .word 0
.text
    .globl main
main:
    li      t0, 0            # Inicializa el indice i = 0
    li      t1, 0            # Acumulador para el producto escalar
loop:
    li      t2, 16           # Tamano del vector = 16
    bge     t0, t2, end      # Si i >= 16, sale del bucle

    la      t3, vec1         # Carga la direccion base de vec1
    la      t4, vec2         # Carga la direccion base de vec2

    slli    t5, t0, 2        # t5 = i * 4 (offset de palabra para el elemento i)
    add     t6, t3, t5       # t6 = &vec1[i]
    lw      t3, 0(t6)        # Carga vec1[i] en t3 (reutilizando t3)

    add     t6, t4, t5       # t6 = &vec2[i]
    lw      t4, 0(t6)        # Carga vec2[i] en t4 (reutilizando t4)

    mul     t3, t3, t4       # t3 = vec1[i] * vec2[i]
    add     t1, t1, t3       # Acumula: t1 += vec1[i] * vec2[i]

    addi    t0, t0, 1        # Incrementa el indice i
    j       loop             # Salta de vuelta al inicio del bucle

	end:
    la      t6, result       # Carga la direccion de result
    sw      t1, 0(t6)        # Almacena el producto escalar en result
		addi  a7, zero, 93         # carga el numero de syscall
		addi  a0, zero, 0          # carga el argumento de estado
		ecall                      # salir