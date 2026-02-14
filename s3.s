L0:
L1:
ldp w8, w10, [x0]
ldr w11, [x0, 8]
cmp w8, w10
csel w9, w8, w10, le
csel w12, w10, w8, le
cmp w12, w11
csel w8, w12, w11, le
csel w10, w11, w12, le
cmp w9, w8
csel w12, w9, w8, le
csel w9, w8, w9, le
stp w12, w9, [x0]
str w10, [x0, 8]
ret
