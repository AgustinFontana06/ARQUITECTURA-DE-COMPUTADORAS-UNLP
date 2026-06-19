.data
numero: .word 5
exponente: .word 4
result: .word 0

.code
daddi $a0, $0, numero
daddi $a1, $0, exponente
jal potencia
sd $v0, result($0)
halt

potencia:
ld $t0, 0($a0)
ld $t1, 0($a1)
daddi $v0, $v0, 1
loop:
beqz $t1, fin
dmul $v0, $v0, $t0
daddi $t1, $t1, -1
j loop
fin:
jr $ra