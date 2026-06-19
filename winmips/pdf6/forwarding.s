.data
A: .word 3
B: .space 64        

.text
loop:
    daddi $t0, $t0, 1
    dadd $t1, $t0, $t0
    ld $t1, A($zero)
    daddi $t2, $t2, 4
    sd $t1, B($t2)
    j loop
halt