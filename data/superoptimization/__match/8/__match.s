L0:
ldxr x8, [x0]
add x9, x8, 1
L1:
ldaxrb w8, [x1]
cbz w8, L2
ldrsb w10, [x9], 1
subs w11, w10, 65
add w12, w10, 32
adds x1, x1, 1
cmp w11, 32
csel w10, w12, w10, lo
cmp w10, w8
b.ge L1
ldrh wzr, [x1]
asr w0, wzr, 12
ret
L2:
mov w8, 1
str x9, [x0]
mov w0, w8