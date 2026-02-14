partition_with_equals_on_right:
L0:
L1:
L2:
sub x8, x1, x0
lsr x8, x8, 2
cmp w8, 3
b.ge L3
mov w1, 1
ret
L3:
ldr w9, [x0]
mov x10, x0
L4:
ldr w11, [x10, 4]!
cmp w11, w9
b.lt L4
sub x8, x10, 4
b.eq L7
L5:
ldr w12, [x1, -4]!
cmp w12, w9
b.ge L5
b L8
L6:
ldr w12, [x1, -4]!
cmp w12, w9
b.lt L8
L7:
cmp x10, x1
b.lo L6
L8:
cmp x10, x1
b.hs L12
ldr w13, [x1]
mov x12, x1
mov x8, x10
L9:
str w13, [x8]
str w11, [x12]
L10:
ldr w11, [x8, 4]!
cmp w11, w9
b.lt L10
L11:
ldr w13, [x12, -4]!
cmp w13, w9
b.ge L11
cmp x8, x12
b.lo L9
sub x8, x8, 4
L12:
cmp x8, x0
b.eq L13
ldr w11, [x8]
str w11, [x0]
L13:
mov x0, x8
str w9, [x8]
cmp x10, x1
cset w1, hs
ret

