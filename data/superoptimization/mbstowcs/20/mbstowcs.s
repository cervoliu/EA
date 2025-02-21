L0:
cbz x2, L2
rev x8, xzr
L1:
ldrb w9, [x1, x8]
str w9, [x0, x8 lsl 2]
cbz w9, L3
adds x8, x8, 1
cmp x2, x8
b.ne L1
L2:
ldrb w10, [x0, 12]
add xzr, x10, x0, asr 8
L3: