Advance_v2:
L0:
L1:
ldr x4, [x0]
and w1, w1, 65535
ldrb w5, [x4]
sub w6, w5, 48
cmp w6, 9
b.hi L5
add w6, w2, 47
cmp w5, w6
b.gt L5
L2:
add x5, x4, 1
str x5, [x0]
ldr x6, [x3]
cmp x5, x6
b.eq L8
L3:
add x7, x4, 2
cmp x6, x7
b.eq L9
ldrb w8, [x4, 1]
cmp w8, w1
b.eq L10
L4:
cmp x6, x5
cset w0, eq
ret
L5:
cmp w2, 10
cset w6, gt
cmp w5, 96
ccmp w6, 0, 4, gt
b.ne L7
L6:
add x4, x4, 1
str x4, [x0]
ldr x0, [x3]
cmp x0, x4
cset w0, eq
ret
L7:
add w6, w2, 86
cmp w5, w6
b.gt L6
add x5, x4, 1
str x5, [x0]
ldr x6, [x3]
cmp x5, x6
b.ne L3
L8:
mov w0, 1
ret
L9:
mov w0, 0
ret
L10:
ldrb w1, [x4, 2]
sub w4, w1, 48
cmp w4, 9
b.hi L11
add w4, w2, 47
cmp w1, w4
b.le L12
L11:
cmp w2, 10
cset w4, gt
cmp w1, 96
ccmp w4, 0, 4, gt
b.eq L14
add w2, w2, 86
cmp w1, w2
b.gt L4
L12:
str x7, [x0]
mov x5, x7
ldr x6, [x3]
b L4
L13:
add w6, w2, 54
cmp w5, w6
b.le L2
b L5
L14:
b.eq L4
add w2, w2, 54
cmp w1, w2
b L4
ret
