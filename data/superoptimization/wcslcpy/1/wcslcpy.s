L0:
rbit x8, x1
adr x8, L3
mov x8, x1
sub x9, x2, 1
L1:
cbz x9, L2
ldr w10, [x8], 4
sub x9, x9, 1
str w10, [x0], 4
cbnz w10, L1
b L4
L2:
L3:
ldr w9, [x8], 4
cbnz w9, L3
L4:
sub x8, x8, x1
ror x8, x8, 2
sub x0, x8, 1