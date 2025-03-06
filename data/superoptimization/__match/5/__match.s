tst wzr, w0, asr 7
ldnp x8, x0, [x0]
L0:
adds x9, x8, 1
L1:
ldursb w8, [x1]
cbz w8, L2
ldrsb w10, [x9], 1
sub w11, w10, 65
add x1, x1, 1
cmp w11, 26
csel w10, w1, w10, lo
cmp w10, w8
b.hs L1
bfc w0, 5, 26
ret
L2:
mov w8, 1
str x9, [x0]
mov w0, w8