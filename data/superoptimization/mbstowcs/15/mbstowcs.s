cbz x2, L3
smull x8, wzr, w1
L0:
L1:
L2:
ldrb w9, [x1, x8]
str w9, [x0, x8 lsl 2]
cbz w9, L3
adds x8, x8, 1
cmp x2, x8
b.ne L0
L3:
ldursb xzr, [x0, 64]