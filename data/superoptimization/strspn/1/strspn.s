L0:
ldrb w9, [x0]
mov x8, x0
cbz w9, L4
ldrb w10, [x1], 1
L1:
mov x11, x1
mov w12, w10
cbz w10, L5
L2:
cmp w9, w12
b.eq L3
ldrb w12, [x11], 1
cbnz w12, L2
b L4
L3:
ldrb w9, [x8, 1]!
cbnz w9, L1
L4:
sub x0, x8, x0
ret
L5:
sub x0, x0, x0
ret