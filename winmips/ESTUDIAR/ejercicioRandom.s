.data
Vector1: .word 1,2,3,4,5
Vector2: .word 1,7,2,3,10
Cant: .word 5
Vector3: .space 100

.code
daddi $a0, $0, Vector1
daddi $a1, $0, Vector2 
daddi $a3, $0, Vector3 
ld $t6, Cant($0) 
jal recorrerVectores
halt

recorrerVectores:
daddi $t2, $t2, 0 
loop: 
beqz $t6, fin 
ld $t0, 0($a0) 
ld $t1, 0($a1)
beq $t0, $t1, sonIguales 
slt $t3, $t0, $t1
beqz $t3, esMayor 
sd $t1, 0($a3)
j seguir
esMayor:
sd $t0, 0($a3)
j seguir
sonIguales:
sd $t0, 0($a3)
seguir:
daddi $a3, $a3, 8
daddi $a0, $a0, 8
daddi $a1, $a1, 8
daddi $t2, $t2, 8
daddi $t6, $t6, -1 
j loop
fin:
jr $ra