.data
NUM1: .word 4

.code
ld $t1, NUM1($0)
dadd $t0, $0, $0
daddi $t2, $0, 2
loop:
dadd $t0, $t0, $t1
daddi $t2, $t2, -1
bnez $t2, loop
halt