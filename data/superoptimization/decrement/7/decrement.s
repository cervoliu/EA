ldrsw x10, [x0, 20]
adds x9, x0, 24
add x10, x9, x10, 2
L0:
L1:
ldtr w11, [x9]
mov w0, 16
cbnz w11, L2
mov w8, -1
movn w2, 128
str w8, [x9], 4
cmp x9, x10
b.lt L1
ret
L2:
sub w8, w11, 1
str w8, [x9]