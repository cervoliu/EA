add x9, x0, 24
ldrsw x10, [x0, 20]
L0:
adds x10, x9, x10, 2
ldarb w8, [x0]
mov w0, 16
L1:
ldur w11, [x9]
cbnz w11, L2
mov w8, -1
str w8, [x9], 4
cmp x9, x10
b.lo L1
ret
L2:
sub w8, w11, 1
str w8, [x9]