.data
cadena: .asciiz "Arquitectura de ComPutaDoras"
longitud: .word 0

.code
daddi $a0, $zero, 0 ;longitud
daddi $a1, $zero, 0 ;indice

jal loop
sd $v0, longitud($0)
halt

loop:
lbu $t2, cadena($a1)
beqz $t2, fin
daddi $a1, $a1, 1
j loop
fin: dadd $v0, $a1, $0
jr $ra