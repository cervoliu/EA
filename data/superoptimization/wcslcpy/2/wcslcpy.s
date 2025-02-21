L0:
mov x8, x1
subs x9, x2, 1
mov x8, x1
L1:
cbz x9, L2
ldr w10, [x8], 4
sub x9, x9, 1
str w10, [x0], 4
cbnz w10, L1
b L4
L2:
str wzr, [x0]
L3:
ldr w9, [x8], 4
cbnz w9, L3
L4:
sub x8, x8, x1
asr x8, x8, 2
sub x0, x8, 1
ret