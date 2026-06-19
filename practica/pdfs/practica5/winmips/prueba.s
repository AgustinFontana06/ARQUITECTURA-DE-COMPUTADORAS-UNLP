.data
A: .word 4,5,6,7
B: .byte 4
C: .byte 7

.code
daddi $t1,$0, 0
daddi $t2,$0, 0
daddi $t3,$0, 0
daddi $t4,$0, 0
ld $t1 , $0(A)
ld $t2 , 8(A)
ld $t3 , 16(A)
ld $t4 , 24(A)