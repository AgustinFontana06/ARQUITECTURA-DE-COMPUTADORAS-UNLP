.data
A: .word 0
B: .word 0
C: .word 0

.code
ld $t1, A($0)
ld $t2, B($0)
bne $t1, $t2, NO
daddi $t3, $0, 1
j FIN
NO: daddi $t3, $0, 0
FIN: sd $t3, C($0)
halt