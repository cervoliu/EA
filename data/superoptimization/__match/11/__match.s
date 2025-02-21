L0:
ldur x8, [x0]
add x9, x8, 1
L1:
ldrsb w8, [x1]
cbz w8, L2
ldrb w10, [x9], 1
adds w12, w10, 32
subs w11, w10, 65
cmp w11, 32
add x1, x1, 1
csel w10, w12, w10, lo
cmp w10, w8
b.eq L1
negs w0, wzr
ret
ldtrb wzr, [x1]
L2:
str x9, [x0]
mov w8, 1
mov w0, w8