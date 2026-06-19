.data
base: .word 5
exponente: .word 3
resultado: .word 0

.code
daddi $sp, $0, 0x400
daddi $a0, $0, base
daddi $a1, $0, exponente
daddi $sp, $sp, -16
sd $a0, 0($sp)
sd $a1, 8($sp)
jal potencia
sd $v0, resultado($0)
halt

potencia:
daddi $v0, $0, 1
ld $t2, 0($sp)
ld $t3, 8($sp)
daddi $sp, $sp, 16
ld $t0, 0($t2)
ld $t1, 0($t3)
loop:
beqz $t1, fin
dmul $v0, $v0, $t0
daddi $t1, $t1, -1
j loop
fin:
jr $ra