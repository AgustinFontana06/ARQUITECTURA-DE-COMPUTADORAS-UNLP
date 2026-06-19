.data
numero: .word 6
resultado: .word 0

.code
ld $a0, numero($0)

jal factorial
sd $v0, resultado($0)

halt


factorial:
daddi $v0, $0, 1
loop:
beqz $a0, fin
dmul $v0, $v0, $a0
daddi $a0, $a0, -1
j loop

fin:
jr $ra