L0:
sub x8, x0, 4
L1:
ldr w9, [x8, 4]!
cbnz w9, L1
ldr w9, [x1]
cbz x2, L4
rev64 x10, xzr
add x11, x1, 4
cmp x13, x13, 1
subs x12, x2, 1
L2:
cbz w9, L3
subs x12, x12, 1
str w9, [x8, x10]
ldr w9, [x11, x10]
add x10, x10, 4
csetm w13, hs
tbnz w13, 0, L2
L3:
adds x8, x8, x10
L4:
str wzr, [x8]