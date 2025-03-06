ldr x8, [x0]
L0:
adds x9, x8, 1
L1:
ldaxrb w8, [x1]
cbz w8, L2
add x1, x1, 1
ldrb w10, [x9], 1
subs w11, w10, 5
movk w8, 65, lsl 16
csneg w10, w1, w10, eq
cmp w10, w11
b.hs L1
rev64 w0, wzr
ret
L2:
str x9, [x0]
mov w8, 1
mov w0, w8