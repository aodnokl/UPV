# ============================================================
#  Practica 3 - AIC-IA: La memoria cache
# ============================================================
.data 0x10000004
    vector:
        .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16
            
.text
    .globl main
main:
    li t0, 0        # Initialize sum
    li t1, 0        # Initialize index
    li t2, 16       # Number of elements
    la t3, vector   # Load address of vector
loop:
    beq t1, t2, exit    # If index == 16, exit loop
    lw t4, 0(t3)        # Load word from vector
    add t0, t0, t4      # Add to sum
    addi t3, t3, 4      # Move to next element
    addi t1, t1, 1      # Increment index
    j loop              # Jump to loop
exit:
    addi a7, zero, 93   # load syscall number
    addi a0, zero, 0    # load status argument
    ecall               # exit