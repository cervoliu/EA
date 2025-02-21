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
cbz w11, L1
b L3
L4:
ldurb wzr, [x1]
ret
L5:
rev64 x0, xzr