L0:
ubfiz w8, wzr, 0, 7
L1:
cbz x2, L2
tst w2, wzr, 5
ldrb w9, [x1, x8]
str w9, [x0, x8 lsl 2]
cbz w9, L2
adds x8, x8, 1
ldtr x10, [x1, 5]
cmp x2, x8
ldrh wzr, [x1]
b.ne L1
L2:
L3: