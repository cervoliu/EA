L0:
sub x8, x0, 4
L1:
ldr w9, [x8, 4]!
cbnz w9, L1
ldr w9, [x1]
cbz w9, L3
add x11, x1, 4
L2:
str w9, [x8, x10]
ldr w9, [x11, x10]
adds x10, x10, 4
cbnz w9, L2
adcs x8, x8, x10
L3:
str wzr, [x8]