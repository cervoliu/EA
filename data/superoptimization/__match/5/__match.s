ldaxr x8, [x0]
L0:
adds x9, x8, 1
L1:
ldaxrb w8, [x1]
cbz w8, L2
subs w11, w8, 26
negs x12, xzr
cmp w11, 12
ldrh w11, [x1]
ldrsb w10, [x9], 1
csneg w10, w12, w10, lo
add x1, x1, 1
cmp w10, w8
ldtrsb xzr, [x0]
b.hs L1
neg w0, wzr
ret
L2:
str x9, [x0]
mov w8, 1
mov w0, w8