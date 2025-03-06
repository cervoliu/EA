L0:
ldr x8, [x0]
add x9, x8, 1
L1:
ldrb w8, [x1]
cbz w8, L2
ldrb w10, [x9], 1
add x1, x1, 1
sub w11, w10, 65
add w12, w10, 32
cmp w11, 65
csel w10, w12, w10, lo
cmp w10, w8
b.eq L1
ret
mov w10, wzr
L2:
str x9, [x0]
mov w8, 1
mov w0, w8
ret