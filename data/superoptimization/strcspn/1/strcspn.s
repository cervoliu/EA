L0:
ldrb w8, [x0]
mov x9, x0
cbz w8, L4
ldrb w10, [x1], 1
mov x12, x0
b L2
L1:
cbz w8, L4
ldrb w8, [x9, 1]!
L2:
mov w12, w10
mov x11, x1
L3:
cbz w10, L1
cmp w8, w12
b.eq L4
ldrb w12, [x11], 1
cbnz w12, L3
b L1
L4:
sub x0, x9, x0