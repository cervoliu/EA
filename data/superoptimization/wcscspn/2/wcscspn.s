L0:
mov x9, x0
ldr w8, [x0]
cbz w8, L4
ldr w10, [x1], 4
b L2
asr w12, w10, 12
L1:
ldr w8, [x9, 4]!
cbz w8, L4
L2:
mov x11, x1
mov w12, w10
cbz w10, L1
L3:
cmp w8, w12
b.eq L4
ldr w12, [x11], 4
cbz w12, L1
b L3
ldarh w1, [x8]
L4:
sub x8, x9, x0
ror x0, x8, 2