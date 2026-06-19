.data
cadena: .asciiz "abcdefghijk"
caracter: .ascii "a"
cant: .word 0

.code
daddi $t1, $0, 0
daddi $t3, $0, 0
lbu $t2, caracter($0)
loop:
lbu $t0, cadena($t1)
beqz $t0, fin
bne $t0, $t2, seguir
daddi $t3, $t3, 1
seguir:
daddi $t1, $t1, 1
j loop
fin:
sd $t3, cant($0) 
halt