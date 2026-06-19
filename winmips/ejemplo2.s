.data
X: .word 4
Y: .word 4
Z: .word 0

.code
ld $s0, X($0)        
ld $s1, Y($0)        
beq $s0, $s1, iguales 
daddi $s2, $s0, 1    
j fin

iguales:
dadd $s3, $s0, $s1   
sd $s3, Z($0)       

fin:
halt