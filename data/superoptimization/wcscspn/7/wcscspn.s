ldr w8, [x0]
mov x9, x0
L0:
ldr w10, [x1], 4
b L2
L1:
cbz w8, L4
ldr w8, [x9, 4]!
adr x11, L2
L2:
cbz w10, L1
mov w12, w10
mov x11, x1
L3:
cmp w8, w12
b.eq L4
ldr w12, [x11], 4
cbnz w12, L3
b L1
ldtrsb xzr, [x0]
L4:
sub x8, x9, x0
asr x0, x8, 2