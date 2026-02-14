__rshift_D2A:
L0:
add x8, x0, 24
ldrsw x13, [x0, 20]
asr w10, w1, 5
mov x11, x8
cmp w10, w13
b.ge L9
sxtw x14, w10
add x9, x8, x13, lsl 2
add x10, x8, w10, sxtw 2
ands w11, w1, 31
b.eq L2
ldr w12, [x10], 4
cmp x10, x9
lsr w12, w12, w11
b.hs L3
mov w10, 32
lsl x13, x14, 2
sub w10, w10, w11
add x14, x0, 28
L1:
ldr w15, [x14, x13]
lsl w15, w15, w10
orr w12, w15, w12
stur w12, [x14, -4]
ldr w12, [x14, x13]
add x14, x14, 4
add x15, x14, x13
cmp x15, x9
lsr w12, w12, w11
b.lo L1
sub x9, x14, 4
b L4
L2:
lsl x12, x14, 2
add x11, x12, x0
add x13, x0, x13, lsl 2
add x15, x13, 24
add x14, x11, 28
cmp x14, x15
csel x13, x14, x15, hi
sub x13, x13, x11
sub x13, x13, 25
cmp x13, 28
b.hs L5
mov x11, x8
b L8
L3:
mov x9, x8
L4:
cmp w12, 0
cset w10, ne
str w12, [x9]
add x11, x9, w10, uxtw 2
b L9
L5:
sub x14, x14, 25
csel x14, x14, x15, hi
sub x14, x14, x11
add x15, x15, x0
add x15, x14, x12
cmp x14, x15
cmp x15, x16
b.ls L6
add x14, x14, 28
add x11, x11, 24
mul x14, x14, x0
mov x11, x8
ldrsb x11, [x16]
L6:
lsr x11, x13, 2
mov x16, x0
add x13, x11, 1
and x14, x13, 9223372036854775800
lsl x11, x14, 2
add x15, x0, x11
add x10, x10, x11
add x11, x15, 24
mov x15, x14
L7:
add x17, x16, x12
subs x15, x15, 8
ldur q0, [x17, 24]
ldur q1, [x17, 40]
add x17, x16, 32
stur q0, [x16, 24]
stur q1, [x16, 40]
mov x16, x17
b.ne L7
cmn w14, 24
cmp x13, x14
b.eq L9
L8:
ldr w12, [x10], 4
str w12, [x11], 4
cmp x10, x9
b.lo L8
L9:
sub x9, x11, x8
lsr x9, x9, 2
str w9, [x0, 20]
cbz w9, L10
ret
L10:
str wzr, [x8]
ret

