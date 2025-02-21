L0:
ldtr x8, [x0]
adds x9, x8, 1
L1:
ldurb w8, [x1]
cbz w8, L2
ldrb w10, [x9], 1
adds w12, w10, 32
sub w11, w10, 65
cmp w11, 26
add x1, x1, 1
csel w10, w12, w10, ls
cmp w10, w8
b.hs L1
ldr w9, [x0]
rev32 w0, wzr
ret
ldr xzr, [x1], 6
L2:
mov w8, 1
str x9, [x0]
mov w0, w8