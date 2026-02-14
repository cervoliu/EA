L0:
cmp x2, x3
b.eq L7
cmp x0, x1
b.eq L6
sub x13, x3, x2
ldr w8, [x2]
mov x9, x0
mov x0, x1
L1:
ldr w10, [x9]
cmp w10, w8
b.eq L3
L2:
add x9, x9, 4
cmp x9, x1
b.ne L1
b L6
L3:
mov w10, 4
L4:
cmp x10, x13
b.eq L5
add x12, x9, x10
cmp x12, x1
b.eq L6
ldr w12, [x12]
ldr w11, [x2, x10]
add x10, x10, 4
cmp w12, w11
b.eq L4
b L2
L5:
mov x0, x9
b L2
L6:
mov x1, x0
L7:
mov x0, x1
ret
