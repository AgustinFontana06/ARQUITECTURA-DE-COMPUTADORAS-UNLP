.data
cadena: .asciiz "hola"
caracter: .ascii "a"
encontre: .word 0
cantM: .word 0

.code
daddi $sp, $0, 0x400
daddi $a0, $0, cadena ;guardo dir de cadena
lbu $a1, carácter($0) ;guardo carácter a buscar

jal contiene

sd $v0, encontre($0) ;guardo resultado en encontré
sd $v1, cantM($0)
halt

contiene:
daddi $v1, $0, 0
daddi $v0, $0, 0 ;mi variable empieza en 0 (o sea q no encontré el caracter)

loop: lbu $a2, 0($a0) 
beqz $a2, fin

daddi $sp, $sp, -8
sd $ra, 0($sp)

jal esMayus	

ld $ra, 0($sp)
daddi $sp, $sp, 8
beq $a2, $a1, encontrado 
daddi $a0, $a0, 1 
j loop

encontrado:
daddi $v0, $v0, 1 
fin:
jr $ra 

esMayus:
slti $t0, $a2, 65 
bne $t0, noEs
slti $t0, $a2, 91
beqz $t0, noEs
daddi $v1, $v1, 1 
noEs:
jr $ra