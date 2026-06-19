.code
daddi $t1,$0,30 ; a = 30
daddi $t2,$0,4 ; b = 4
ddiv $t3,$t1,$t2 ; c = a div b = 7
dmul $t3, $t3, $t2 ; c*b = 7*4 = 28
dsub $t4, $t1,$t3 ; resto = a-c*b = 2
halt