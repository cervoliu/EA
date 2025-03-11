L0:
mov x8, x0
ldnp x9, x12, [x8]
L1:
mov x11, x1
L2:
cmp w9, w12
b.eq L4
ldr w12, [x11], 4
cbnz w12, L2
b L5
ldxp w11, w8, [x0]
ldtrsw x13, [x11]
csel x11, x10, x9, hi
ldtrsb x0, [x11]
bfc w2, 3, 3
L3:
L4:
ldr w9, [x8, 4]!
cbnz w9, L1
L5:
sub x8, x8, x0
asr x0, x8, 2