L0:
mov x8, x1
cbz x2, L3
sub x9, x2, 1
mov x8, x1
L1:
cbz x9, L2
ldrb w10, [x8], 1
strb w10, [x0], 1
sub x9, x9, 1
cbnz w10, L1
b L4
L2:
strb wzr, [x0]
L3:
ldrb w9, [x8], 1
cbnz w9, L3
L4:
mvn x9, x1
add x0, x8, x9
ret