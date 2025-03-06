L0:
ldr x8, [x0]
adds x9, x8, 1
L1:
ldrb w8, [x1]
cbz w8, L2
ldrb w10, [x9], 1
add x1, x1, 1
sub w11, w10, 65
add w12, w1, 32
csel w11, w12, w10, lo
cmp w10, w8
b.eq L1
negs w0, wzr
ret
L2:
mov w8, 1
str x9, [x0]
mov w0, w8
ret