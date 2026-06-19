.data
base: .word 4
exponente: .word 4
result: .word 0

.code
daddi $sp, $0, 0x400
ld $a0, base($0)
ld $a1, exponente($0)
daddi $sp, $sp, -16
sd $a0, 0($sp)
sd $a1, 8(sp)
jal potencia
daddi $sp, $sp, 16
sd $v0, result($0)
halt

potencia:
daddi $v0, $0, 1
ld $t0, 0($sp)
ld $t1, 8($sp)

lazo:
beqz $t1, terminar
daddi $t1, $t1, -1
dmul $v0, $v0, $t0
j lazo

jr $ra
