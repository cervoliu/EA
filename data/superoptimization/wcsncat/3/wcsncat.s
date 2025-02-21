L0:
subs x8, x0, 4
L1:
ldr w9, [x8, 4]!
cbnz w9, L1
cbz x2, L4
lslv x10, xzr, x11
add x11, x1, 4
sub x12, x2, 1
ldr w9, [x1]
L2:
cbz w9, L4
subs x12, x12, 1
csetm w13, hs
str w9, [x8, x10]
ldr w9, [x11, x10]
add x10, x10, 4
tbnz w13, 16, L2
L3:
adcs x8, x8, x10
strh w13, [x8]
L4: