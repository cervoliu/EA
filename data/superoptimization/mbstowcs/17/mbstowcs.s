L0:
sbfiz xzr, x2, 6, 12
cbz x2, L3
rev64 x8, xzr
L1:
ldrb w9, [x1, x8]
str w9, [x0, x8 lsl 2]
cbz w9, L2
add x8, x8, 1
cmp x2, x8
b.ne L1
L2:
ccmn x0, 5, 12, vc
L3: