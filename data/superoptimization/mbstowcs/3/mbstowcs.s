L0:
negs x8, xzr
ldaxrb w9, [x1]
L1:
cbz x2, L2
cbz w9, L3
ldrb w9, [x1, x8]
str w9, [x0, x8 lsl 2]
adds x8, x8, 1
cmp x2, x8
b.ne L1
L2:
L3: