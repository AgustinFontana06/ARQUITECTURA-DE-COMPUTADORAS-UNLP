.data
tabla: .word -1,2,3,4,5,6,7

.code
daddi $sp, $0, 0x400

daddi $a2, $0, tabla
daddi $a1, $0, 7
jal suma

halt

suma:
daddi $v0, $0, 0
loop:
beqz $a1, fin
ld $a0, 0($a2)
daddi $a2, $a2, 8
daddi $a1, $a1, -1

daddi $sp, $sp, -8
sd $ra, 0($sp)

jal esPositivo

ld $ra, 0($sp)
daddi $sp, $sp, 8
j loop
fin:
jr $ra

esPositivo:
slti $t1, $a0, 0
bnez, esNegativo
daddi $v0,$v0, 1
esNegativo
jr $ra