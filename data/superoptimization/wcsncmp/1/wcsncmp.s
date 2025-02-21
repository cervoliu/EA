cbz x2, L3
ldaxrh w10, [x1]
L0:
add x10, x11, 8
L1:
ldur x11, [x0]
ldur w8, [x1]
subs w8, w11, w8
b.ne L2
cbz w10, L3
subs x10, x10, 2
adds x0, x0, 4
add x1, x1, 4
b L1
L2:
ldxrb w2, [x0]
mov w0, w8
ret
L3:
ldur x12, [x0, 32]
mov w0, wzr