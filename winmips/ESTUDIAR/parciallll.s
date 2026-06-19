.data
datos: .word 12, 42, 51, 23, 17, 37, -8, 16, 21, 33
filtrados: .word 0

.code
daddi $sp, $0, 0x400
daddi $a0, $0, datos
daddi $a1, $0, filtrados
daddi $a2, $0, 5
jal FILTRAR
halt

FILTRAR:
daddi $sp, $sp, -8
sd $ra, 0($sp)

loop: 
daddi $t0, $0, 2

ciclo:
ld $t1, 0($a0)
jal EN_RANGO
daddi $t0, $t0, -1
beqz $v0, NoRango
beqz $t0, EsRango
dadd $t2, $0, $t1
daddi $a0, $a0, 8
j ciclo

termine: 
ld $ra, 0($sp)
daddi $sp, $sp, 8
jr $ra

NoRango:
daddi $a0, $a0, 8
beqz $t0, seguir
daddi $a0, $a0, 8
seguir:
daddi $a2, $a2, -1
beqz $a2, termine
j loop
EsRango:
sd $t2, 0($a1)
sd $t1, 8($a1)
daddi $a1, $a1, 16
daddi $a0, $a0, 8
j seguir

EN_RANGO:
slti $v0, $t1, 41
beqz $v0, fuera
slti $v0, $t1, 0
bnez $v0, fuera
daddi $v0, $0, 1
j volver
fuera:
daddi $v0, $0, 0
volver:
jr $ra