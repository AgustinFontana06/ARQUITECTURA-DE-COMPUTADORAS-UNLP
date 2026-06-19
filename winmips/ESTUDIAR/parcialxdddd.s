.data
cadena: .asciiz "H0L4C0M05ST4S"
carácter: .ascii "X"
punto: .ascii "."

.code
daddi $sp, $0, 0x400
daddi $a0, $0, cadena
lbu $a1, caracter($0)
lbu $a2, punto($0)
jal PROCESAR
halt

PROCESAR:
daddi $sp, $sp, -16
ld $ra, 8($sp)
ld $s0, 0($sp)

loop:
lbu $s0, 0($a0)
beq $s0, $a2, FIN
jal ES_DIGITO
beqz $v0, seguir
sb $a1, 0($a0)
seguir:
daddi $a0, $a0, 1
j loop
FIN:
ld $s0, 0($sp) 
ld $ra, 8($sp)
daddi $sp, $sp, 16 
jr $ra


ES_DIGITO:
daddi $v0, $0, 0
slti $t0, $s0, 58
beqz $t0 fuera
slti $t0, $s0, 48
bnez $t0, fuera
daddi $v0, $0, 1
fuera:
jr $ra