L0:
sub x10, x1, x0
mov x8, 72340172838076673
and x6, x0, 7
tst x10, 7
b.ne L5
cbnz x6, L4
L1:
fmov v2.2d[1], x3
ldr x3, [x0, x10]
ldr x2, [x0], 8
L2:
sub x4, x2, x8
orr x6, x2, 9187201950435737471
bics x4, x4, x6
ccmp x2, x3, 0, eq
b.eq L1
eor x5, x2, x3
orr x6, x5, x4
L3:
rev x6, x6
rev x2, x2
rev x3, x3
clz x9, x6
lsl x2, x2, x9
lsl x3, x3, x9
lsr x2, x2, 56
sub x0, x2, x3, lsr 56
ret
L4:
and x0, x0, -8
ldr x3, [x0, x10]
neg x9, x1, lsl 3
ldr x2, [x0], 8
mov x6, -1
lsr x6, x6, x9
orr x2, x2, x6
orr x3, x3, x6
b L2
L5:
cbz x6, L7
L6:
ldrb w3, [x1], 1
ldrb w2, [x0], 1
cmn w2, 0
ccmp w2, w3, 0, ne
b.ne L10
tst x0, 7
b.ne L1
L7:
neg x9, x1, lsl 3
and x1, x1, -8
ldr x7, [x1], 8
lsr x6, x8, x9
orr x7, x7, x6
sub x4, x7, x8
orr x6, x7, 9187201950435737471
bics x4, x4, x6
b.ne L1
L8:
ldr x7, [x0, x5]
ldr x3, [x0, x10]
sub x4, x7, x8
orr x6, x7, 9187201950435737471
ldr x2, [x0], 8
bics x4, x4, x6
ccmp x2, x3, 0, eq
b.eq L8
lsl x6, x4, x9
eor x5, x2, x3
orr x6, x5, x6
cbnz x6, L3
L9:
fmov s0, w10
neg x9, x9
lsr x3, x7, x9
lsr x4, x4, x9
eor x5, x2, x3
orr x6, x5, x4
ldr x2, [x0]
L10:
fmov h0, w0
sub x0, x2, x3