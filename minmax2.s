L0:
L1:
cmp x1, 2
mov x9, x0
mov x8, x0
b.lo L4
mov x8, x0
ldr w12, [x0]
ldr w11, [x8, 4]!
cmp w11, w12
csel x9, x8, x0, lt
csel x8, x0, x8, lt
cmp x1, 2
b.eq L4
lsl x14, x1, 2
add x10, x0, 8
csel w13, w11, w12, gt
csel w12, w11, w12, lt
sub x11, x14, 12
b L3
L2:
cmp w16, w12
csel w12, w16, w12, lt
csel x9, x10, x9, lt
cmp w15, w13
csel w13, w15, w13, gt
csel x8, x8, x14, lt
sub x11, x11, 8
add x10, x10, 8
cmn x11, 4
b.eq L4
L3:
cbz x11, L5
ldp w16, w15, [x10]
add x14, x10, 4
cmp w15, w16
b.ge L2
cmp w15, w12
csel w12, w15, w12, lt
csel x9, x14, x9, lt
cmp w16, w13
csel w13, w16, w13, gt
csel x8, x8, x10, lt
sub x11, x11, 8
add x10, x10, 8
cmn x11, 4
b.ne L3
L4:
ldr w9, [x9]
ldr w8, [x8]
orr x0, x9, x8, lsl 32
ret
L5:
ldr w11, [x10]
ldr w12, [x9]
cmp w11, w12
b.ge L6
ldr w9, [x10]
ldr w8, [x8]
orr x0, x9, x8, lsl 32
ret
L6:
ldr w12, [x8]
cmp w11, w12
csel x8, x8, x10, lt
ldr w9, [x9]
ldr w8, [x8]
orr x0, x9, x8, lsl 32
ret
