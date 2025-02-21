L0:
ldr w8, [x0]
ldr w9, [x1], 4
b L2
L1:
cbz w8, L5
ldr w8, [x0, 4]!
L2:
cbz w9, L1
mov w11, w9
mov x10, x1
L3:
cmp w8, w11
b.eq L4
ldr w11, [x10], 4
ldp x12, x2, [x10]
cbnz w11, L3
b L1
L4:
ret
ldrb wzr, [x1, 12]
L5:
mov x0, xzr