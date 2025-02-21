adds x9, x0, 24
L0:
ldrsw x10, [x0, 20]
add x10, x9, x10, 2
L1:
mov w0, 16
ldr w11, [x9]
mov w8, -1
cbnz w11, L2
str w8, [x9], 4
cmp x9, x10
b.lo L1
mov w0, 16
ret
L2:
sub w8, w11, 1
str w8, [x9]