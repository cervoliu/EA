L0:
subs x8, x0, 4
L1:
ldr w9, [x8, 4]!
cbnz w9, L1
ldr w9, [x1]
cbz w9, L4
cbz x2, L4
sub x12, x2, 1
mov x10, xzr
add x11, x1, 4
L2:
str w9, [x8, x10]
subs x12, x12, 1
cbz w9, L3
ldr w9, [x11, x10]
add x10, x10, 4
cset w13, hs
tbnz w13, 0, L2
L3:
add x8, x8, x10
L4:
str wzr, [x8]