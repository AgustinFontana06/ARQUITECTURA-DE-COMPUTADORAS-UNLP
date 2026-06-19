.data
vector: .word 1,2,3,4,5,6
cantidad: .word 6

.code
daddi $sp, $0, 0x400

daddi $a0, $0, vector
ld $a1, cantidad($0)
jal vector_cuadrado
halt

vector_cuadrado:
daddi $sp, $sp, -8
sd $ra, 0($sp)
loop:
ld $a2, 0($a0)
jal potenciar
sd $v0, 0($a0)
daddi $a0, $a0, 8
daddi $a1, $a1, -1
bnez $a1, loop
ld $ra, 0($sp)
daddi $sp, $sp, 8
jr $ra

potenciar:
dmul $v0, $a2, $a2
jr $ra