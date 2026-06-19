.data
cadena: .asciiz "Arquitectura de ComPutaDoras"
longitud: .word 0

.code
daddi $t0, $zero, 0 ;longitud
daddi $t1, $zero, 0 ;indice

loop:
lbu $t2, cadena($t1)
beqz $t2, fin
daddi $t1, $t1, 1
j loop

fin: sd $t1, longitud($0)
halt
