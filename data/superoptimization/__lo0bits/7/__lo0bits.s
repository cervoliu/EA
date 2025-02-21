L0:
ldr w8, [x0]
tst w8, 7
b L1
ngc w11, w9
csel w9, w9, w11, eq
lsr w9, w8, 2
tst w8, 2
mov w12, 1
lsr w11, w8, 1
mov w10, 2
csel w8, w10, w12, eq
b L4
L1:
tst w8, 65535
lsr w9, w8, 16
csel w8, w9, w8, eq
cset w10, eq
ror w9, w8, 8
tst w8, 255
mov w11, 8
csel w8, w9, w8, eq
lsl w9, w10, 4
bfi w11, w10, 4, 1
csel w9, w11, w9, eq
lsr w10, w8, 4
tst w8, 15
csel w8, w10, w8, eq
orr w11, w9, 4
csel w10, w11, w9, eq
lsr w9, w8, 2
tst w8, 3
orr w11, w10, 2
csel w9, w9, w8, eq
csel w8, w11, w10, eq
tbnz w9, 0, L4
cmp w9, 2
b.hs L3
mov w0, 32
ret
L2:
mov w9, wzr
ldr w9, [x0, x10]
L3:
lsr w9, w9, 1
adds w8, w8, 1
L4:
str w9, [x0]
mov w0, w8