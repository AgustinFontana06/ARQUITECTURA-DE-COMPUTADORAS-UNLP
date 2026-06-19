.data
tabla1: .word 11,22,32,10,4,5,77,1
cant: .word 8
res: .word 0
tabla2: .word 0

.code
ld $t0, cant($0)
dadd $t1, $0, $0
daddi $t2, $0, 0
dadd $t4, $0, $0

loop:
ld $t4, tabla1($t2)
andi $t5, $t4, 1
bnez $t5, fuera
daddi $t1, $t1, 1
sd $t4, tabla2($t3)
daddi $t3, $t3, 8
fuera:
daddi $t2, $t2, 8
daddi $t0, $t0, -1
bnez $t0, loop
sd $t1, res($0)
halt