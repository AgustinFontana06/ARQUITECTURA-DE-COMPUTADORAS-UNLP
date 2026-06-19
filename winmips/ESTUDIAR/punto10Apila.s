.data
cadena: .asciiz "holacomoestas?"
longitud: .word 0

.code
daddi $sp, $0, 0x400
daddi $a0, $0, cadena

daddi $sp, $sp, -8
sd $a0, 0($sp)

jal recorrer

sd $v0, longitud($0)

daddi $sp, $sp, 8
halt

recorrer:
ld $t0, 0($sp)
daddi $v0, $0, 0
loop:
lbu $t1, 0($t0)
beqz $t1, fin
daddi $v0, $v0, 1
daddi $t0, $t0, 1
j loop
fin:
jr $ra