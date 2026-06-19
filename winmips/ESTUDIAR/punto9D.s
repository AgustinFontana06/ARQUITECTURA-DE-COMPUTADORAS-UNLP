.data
vector1: .word 1,2,3,4,5,6,7,8,9,10,11,12,13,14,15,16,17,18,19,20
cant: .word 20
vector2: .space 200

.code
daddi $sp, $0, 0x400
daddi $a0, $0, vector1
ld $a1, cant($0)
jal recorrer
halt

recorrer:
daddi $sp, $sp, -8
sd $ra, 0($sp)
daddi $t0, $0, 0 ;desplazamiento segundo vector
loop: 
beqz $a1, fin
ld $t1, 0($a0)
jal esImpar 
beqz $v0, seguir
sd $t1, vector2($t0)
daddi $t0, $t0, 8
seguir:
daddi $a0, $a0, 8
daddi $a1, $a1, -1
j loop
fin:
ld $ra, 0($sp)
daddi $sp,$sp, 8
jr $ra

esImpar:
andi $v0, $t1, 1
jr $ra