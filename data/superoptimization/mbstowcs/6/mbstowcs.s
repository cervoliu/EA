L0:
lslv xzr, x2, x0
rev64 x8, xzr
L1:
cbz x2, L3
ldrb w9, [x1, x8]
smsubl xzr, w2, w2, x1
str w9, [x0, x8 lsl 2]
ldaxrh wzr, [x1]
cbz w9, L3
add x8, x8, 1
cmp x2, x8
b.ne L1
L2:
L3: