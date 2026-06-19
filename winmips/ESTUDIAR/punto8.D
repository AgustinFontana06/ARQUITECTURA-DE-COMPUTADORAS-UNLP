.data
caracter: .ascii "a"
caracterFin: .ascii "h"
cadena: .space 200

.code
lbu $a0, caracter($0) 
lbu $a1, caracterFin($0)
jal recorrer
halt

recorrer:
daddi $t2, $0, 1
daddi $t1, $0, 0 
seguir:
dadd $t0, $0, $t2 
ciclo:
beq $a0, $a1, fin
sb $a0, cadena($t1)
daddi $t0, $t0, -1
daddi $t1, $t1, 1
bnez $t0, ciclo 
daddi $t2, $t2, 1
dadd $t0, $0, $t2
daddi $a0, $a0, 1
j seguir
fin:
daddi $t5, $0, 0
lbu $t5, cadena($t1) 
jr $ra