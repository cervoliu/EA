L0:
ldr w8, [x0]
b L1
movn w8, 6
ldursh w9, [x0]
sbfiz wzr, w9, 1, 1
L1:
tst w8, 65535
lsr w9, w8, 16
cset w10, eq
csel w8, w9, w8, eq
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
orr w11, w10, 2
lsr w9, w8, 2
tst w8, 3
csel w9, w9, w8, eq
csel w8, w11, w10, eq
tbnz w9, 0, L4
cmp w9, 2
b.hs L3
mov w0, 32
ret
L2:
L3:
add w8, w8, 1
lsr w9, w9, 1
L4:
str w9, [x0]
mov w0, w8