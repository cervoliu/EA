L0:
ldaxr x8, [x0]
adds x9, x8, 1
ldr w10, [x1]
L1:
ldursb w8, [x1]
cbz w8, L2
ldrsb w10, [x9], 1
sub w11, w10, 65
cmp w11, 26
add w12, w10, 32
add x1, x1, 1
csel w10, w12, w10, lo
cmp w10, w8
b.eq L1
rev32 w0, wzr
ret
L2:
ldtrsh xzr, [x1, 24]
mov w8, 1
str x9, [x0]
mov w0, w8
csetm x2, hi