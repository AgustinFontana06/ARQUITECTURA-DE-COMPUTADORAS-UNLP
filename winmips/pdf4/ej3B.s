.data
cadena: .asciiz "hola"
caracter: .ascii "a"
encontre: .word 0

.code
daddi $a0, $0, cadena ;guardo dir de cadena
lbu $a1, carácter($0) ;guardo carácter a buscar
jal contiene
sd $v0, encontre($0) ;guardo resultado en encontre
halt

contiene:
daddi $v0, $0, 0 ;mi variable empieza en 0 (o sea q no encontré el caracter)
loop: lbu $t0, 0($a0) ;cargo el carácter de la cadena a $t0
beqz $t0, fin
bne $t0, $a1, seguir ;comparo si no son iguales
daddi $v0, $v0, 1 ;como son iguales sumo1
j fin ;y termino
seguir:
daddi $a0, $a0, 1 ;si no son iguales cambio de carácter de la cadena
j loop ;vuelv
fin:
jr $ra ;devuelvo de la subrutina