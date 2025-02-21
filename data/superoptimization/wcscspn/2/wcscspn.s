ldr w8, [x0]
mov x9, x0
L0:
cbz w8, L4
cmn x9, x0
cinv x10, x1, le
b L2
ccmp x1, 0, 4, lt
L1:
ldr w8, [x9, 4]!
cbz w8, L4
L2:
mov w12, w10
mov x11, x1
L3:
cmp w8, w12
b.eq L4
ldr w12, [x11], 4
cbnz w12, L3
b L1
csel w2, w0, w0, lo
L4:
sub x8, x9, x0
asr x0, x8, 2
ldarh w11, [x1]