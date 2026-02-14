strpbrk:
L0:
ldrb w8, [x0]
cbz w8, L4
ldrb w9, [x1]
cbz w9, L4
add x10, x1, 1
L1:
mov x11, x10
mov w12, w9
L2:
cmp w8, w12
b.eq L3
ldrb w12, [x11], 1
cbnz w12, L2
ldrb w8, [x0, 1]!
mov x1, xzr
cbnz w8, L1
mov x0, x1
L3:
ret
L4:
mov x0, xzr
ret
