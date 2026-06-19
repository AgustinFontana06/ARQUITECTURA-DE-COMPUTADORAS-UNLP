.data
cadena: .asciiz "holacomoestas?"
longitud: .word 0

.code
daddi $sp, $0, 0x400
daddi $a0, $0, cadena

daddi $sp, $sp, -16
sd $a0, 8($sp)

jal recorrer

sd $v0, longitud($0)

daddi $sp, $sp, 16
halt

recorrer:
sd $ra, 0($sp)
ld $t0, 8($sp)
daddi $v0, $0, 0
jal verificar
ld $ra, 0($sp)
jr $ra

verificar:
loop:
lbu $t1, 0($t0)
beqz $t1, fin
daddi $v0, $v0, 1
daddi $t0, $t0, 1
j loop
fin:
jr $ra