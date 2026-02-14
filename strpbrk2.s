L0:
L1:
ldrb w8, [x0]
cbz w8, L4
mov x2, x1
ldrb w9, [x2]
cbz w9, L4
add x10, x2, 1
L2:
mov x11, x10
mov w12, w9
L3:
cmp w8, w12
b.eq L5
ldrb w12, [x11], 1
cbnz w12, L3
ldrb w8, [x0, 1]!
cbnz w8, L2
L4:
mov x0, xzr
L5:
ret
