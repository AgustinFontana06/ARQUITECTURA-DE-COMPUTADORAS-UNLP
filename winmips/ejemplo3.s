.data
N: .word 10
SUM: .word 0

.code
ld $t0, N($0)       
daddi $t1, $0, 0    
daddi $t2, $0, 0    

loop:
dadd $t2, $t2, $t1 
daddi $t1, $t1, 1   
bne $t1, $t0, loop  
sd $t2, SUM($0)

halt