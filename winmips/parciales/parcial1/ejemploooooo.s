.data
numeros: .word 1,2,3

.code
daddi $t2, $0, numeros
sd $t1, 0($t2)
ld $t1, 0($t2)
halt