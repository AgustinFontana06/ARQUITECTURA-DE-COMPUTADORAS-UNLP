.data
cadena: .asciiz "HolaqUeTal"
punto: .ascii "."

.code
daddi $sp, $0,0x400
daddi $a0, $0, cadena
lbu $a1, punto($0)
jal RECORRER
halt

RECORRER:
daddi $sp, $sp, -8
sd $ra, 0($sp)
loop:
lbu $t0, 0($a0)
beq $t0, $a1, fin
jal ESMINUSCULA
beqz $v0, SEGUIR
dadd $t1, $0, $t0
daddi $t1, $t1, 32
sb $t1, 0($a0)
SEGUIR:
daddi $a0, $a0, 1
j loop
fin:
ld $ra, 0($sp)
daddi $sp, $sp, 8
jr $ra

ESMINUSCULA:
daddi $v0, $0, 0
slti $v0, $t0, 64
bnez $v0, fuera
slti $v0, $t0, 91
beqz $v0, fuera
daddi $v0, $0, 1
fuera:
jr $ra