.data
src: .word 1,2,3,4,5,6,7,8
dest: .space 64

.text
daddi $t0, $t0, 12
daddi $t3, $0, src
daddi $t2, $0, dest
loop: ld $t1, 0($t3)
sd $t1, 0($t2)
daddi $t3, $t3, 8
daddi $t2, $t2, 8
daddi $t0, $t0, -1
bnez $t0, loop
halt
