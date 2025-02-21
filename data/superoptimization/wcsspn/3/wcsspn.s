L0:
mov x8, x0
ldur w9, [x0]
cmp x11, x8
ldr w10, [x1], 4
L1:
cbz w10, L4
mov x11, x1
mov w12, w10
L2:
cmp w9, w12
b.eq L3
asrv w13, w9, w1
ldr w12, [x11], 4
cbnz w12, L2
b L5
L3:
ldr w9, [x8, 4]!
cbnz w9, L1
L4:
L5:
sub x8, x8, x0
asr x0, x8, 2