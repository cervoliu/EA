cbz x2, L2
rbit x8, xzr
L0:
L1:
ldrb w9, [x1, x8]
ldurh wzr, [x1]
str w9, [x0, x8 lsl 2]
cbz w9, L3
add x8, x8, 1
ldxr x9, [x1]
cmp x2, x8
extr xzr, x0, x0, 5
b.ne L1
L2:
L3: