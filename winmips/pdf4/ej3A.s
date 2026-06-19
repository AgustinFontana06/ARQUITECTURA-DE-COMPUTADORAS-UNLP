.data
cadena: .asciiz "hola"
largo: .word 0
.code
daddi $a0, $0, cadena
jal longitud	
sd $v0, largo($0)
halt

longitud:
daddi $v0, $0, 0	

loop:
lbu $t0, 0($a0)
beqz $t0, fin
daddi $v0, $v0, 1
daddi $a0, $a0, 1
j loop

fin:
jr $ra 