.code
daddi $t0, $0, 4
loop:
daddi $t0, $t0, -1
daddi $t2, $t0, 4
bnez $t0, loop
halt