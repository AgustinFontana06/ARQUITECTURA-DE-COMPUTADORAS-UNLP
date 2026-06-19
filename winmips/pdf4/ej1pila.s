.data
cadena: .asciiz "Arquitectura de ComPutaDoras"
longitud: .word 0

.code
daddi $sp, $0, 0x400
daddi $a0, $zero, 0 ;longitud
daddi $sp, $sp, -8
sd $a0, 0($sp)
daddi $a1, $zero, 0 ;índice
daddi $sp, $sp, -8
sd $a1, 0($sp)

jal loop
sd $v0, longitud($0)
halt

loop:
daddi $sp, $sp, -8
sd $ra, 0($sp)
lbu $t2, cadena($a1)
beqz $t2, fin
daddi $a0, $a0, 1
daddi $a1, $a1, 1
j loop
fin: dadd $v0, $a1, $0
ld $a1, 0($sp)
daddi $sp, $sp, 8
ld $a0, 0($sp)
daddi $sp, $sp, 8
ld $ra, 0($sp)
daddi $sp, $sp, 8
jr $ra