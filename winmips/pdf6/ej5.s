.data
A: .word 3
B: .word 5
MULT: .word 0
SUMA: .word 0

.code
ld $t1, A($0)
ld $t2, B($0)
dmul $t3,$t2,$t1
sd $t3, MULT($0)
dadd $t3, $t1, $t2
sd $t3, SUMA($0)
halt