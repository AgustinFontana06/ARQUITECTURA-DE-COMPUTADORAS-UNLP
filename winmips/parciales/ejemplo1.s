.data
suma: .word 24
cant: .word 3
prom: .word 0

.code
ld $t1, suma($0)
ld $t2, cant($0)
ddiv $t3, $t1, $t2
sd $t3, prom($0)
halt