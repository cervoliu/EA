L0:
L1:
L2:
ldp x9, x10, [x0]
mov x11, x9
ldr w8, [x11], 4
cmp x11, x10
b.eq L5
ldr w12, [x9, 4]
add x11, x9, 8
cmp w12, w8
csel w9, w12, w8, lt
csel w8, w12, w8, gt
cmp x11, x10
b.eq L4
L3:
ldr w12, [x11], 4
cmp x11, x10
b.eq L6
ldr w13, [x11], 4
cmp w13, w12
csel w14, w13, w12, lt
csel w12, w13, w12, gt
cmp w14, w9
csel w9, w14, w9, lt
cmp w12, w8
csel w8, w12, w8, gt
cmp x11, x10
b.ne L3
L4:
orr x0, x9, x8, lsl 32
ret
L5:
mov w9, w8
orr x0, x9, x8, lsl 32
ret
L6:
cmp w12, w9
csel w9, w12, w9, lt
cmp w12, w8
csel w8, w12, w8, gt
orr x0, x9, x8, lsl 32
ret
