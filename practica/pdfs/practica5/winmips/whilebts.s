.data
A: .word 1,3,2,0
RES: .word 0
.code
daddi $t1, $0, 0
daddi $t2, $0, 0
loop: ld $t3, A($t1)
      beqz $t3, fin
      dadd $t2, $t2, $t3
      daddi $t1, $t1, 8
      j loop
fin: sd $t2, RES($0)
     halt