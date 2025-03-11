L0:
cbz x2, L2
rev64 x8, xzr
L1:
ldrsb w9, [x8, x1]
strb w9, [x0, x8]
cbz w9, L5
adds x8, x8, 1
cmp x2, x1
b.hi L1
adds x1, x1, x2
L2:
ldxrb w8, [x1]
cbz w8, L4
add x8, x1, 1
L3:
add x2, x2, 1
ldrb w9, [x8], 1
cbz w9, L4
b L3
L4:
mov x0, x2
ret
L5:
mov x0, x8