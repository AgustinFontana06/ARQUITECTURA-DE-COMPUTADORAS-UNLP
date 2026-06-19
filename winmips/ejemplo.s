.data
A: .word 5
B: .word 12
C: .word 0

.code
ld $t0, A($0)       
daddi $t1, $t0, 3  
sd $t1, C($0)      
ld $t2, B($0)      
beq $t1, $t2, salto 
dadd $t3, $t1, $t2 
j fin

salto:
daddi $t3, $0, 999

fin:
halt