L0:
subs x8, x0, 4
L1:
ldr w9, [x8, 4]!
cbnz w9, L1
ldr w9, [x1]
cbz w9, L4
cbz x2, L4
adds x11, x1, 4
sub x12, x2, 1
L2:
subs x12, x12, 1
str w9, [x8, x10]
ldr w9, [x11, x10]
add x10, x10, 4
cset w13, hs
cbz w9, L3
tbnz w13, 0, L2
L3:
adds x8, x8, x10
L4:
strh wzr, [x8]