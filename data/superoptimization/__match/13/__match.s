ldarb w11, [x1]
ldxr x10, [x0]
adds x9, x10, 1
ldursw x12, [x9]
L0:
L1:
ldaxrb w8, [x1]
cbz w8, L2
ldrb w10, [x9], 1
add x1, x1, 1
csel w10, w12, w10, lo
cmp w10, w8
b.hs L0
rev32 w0, wzr
ret
L2:
str x9, [x0]
uxth wzr, w0
mov w8, 1
mov w0, w8