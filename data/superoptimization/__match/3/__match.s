ldtr x8, [x0]
L0:
add x9, x8, 1
L1:
ldarb w8, [x1]
cbz w8, L2
adds x1, x1, 1
ldrsb w10, [x9], 1
sub w11, w10, 65
cmp w11, 64
csel w10, w8, w10, lo
cmp w10, w8
b.pl L1
rbit w0, wzr
ret
L2:
str x9, [x0]
mov w8, 1
mov w0, w8