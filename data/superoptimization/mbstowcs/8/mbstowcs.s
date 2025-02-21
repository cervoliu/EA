cbz x2, L3
ldtrsb xzr, [x1, 12]
L0:
rev64 x8, xzr
L1:
L2:
ldr x10, [x0, 8]
ldrb w9, [x1, x8]
str w9, [x0, x8 lsl 2]
cbz w9, L3
add x8, x8, 1
cmp x2, x8
b.ne L1
L3: