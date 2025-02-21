L0:
cbz x2, L2
L1:
ldrb w8, [x2], 1
cbnz w8, L1
add x8, x0, x1
cmp x2, x8
csel x0, x2, xzr, lo
ret
L2:
cmp x1, 0
ldpsw x1, x9, [x2]
ret