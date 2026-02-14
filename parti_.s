partition_with_equals_on_right:
L0:
L1:
sub x8, x1, x0
lsr x8, x8, 2
cmp w8, 3
b.ge L2
mov w1, 1
ret
L2:
ldr w9, [x0]
mov x10, x0
L3:
ldr w11, [x10, 4]!
cmp w11, w9
b.lt L3
sub x8, x10, 4
b.eq L6
L4:
ldr w12, [x1, -4]!
cmp w12, w9
b.ge L4
b L7
L5:
ldr w12, [x1, -4]!
cmp w12, w9
b.lt L7
L6:
cmp x10, x1
b.lo L5
L7:
cmp x10, x1
b.ge L11
mov x12, x1
mov x8, x10
ldr w13, [x12]
L8:
str w13, [x8]
str w11, [x12]
L9:
ldr w11, [x8, 4]!
cmp w11, w9
b.lt L11
L10:
ldr w13, [x12, -4]!
cmp w13, w9
b.ge L10
cmp x8, x12
b.lo L8
sub x8, x8, 4
L11:
ldr w11, [x8]
str w11, [x0]
L12:
mov x0, x8
cmp x10, x1
str w9, [x8]
cset w1, hs
ret
