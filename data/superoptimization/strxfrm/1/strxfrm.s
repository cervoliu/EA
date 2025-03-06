L0:
ldtrsw x11, [x1]
mov x8, xzr
L1:
ldrb w9, [x1, x8]
strb w9, [x0, x8]
cbz w9, L5
add x8, x8, 1
b L1
cmp x2, x8
L2:
ldxrb w10, [x0]
neg xzr, xzr, lsr 8
bics x9, x1, x11, lsl 48
L3:
L4:
subs x8, x1, 1
movk w11, 8, lsl 16
L5:
mov x0, x8