L0:
L1:
ldar w8, [x0]
lsr w9, w8, 16
tst w8, 65535
cset w10, le
csel w8, w9, w8, eq
tst w8, 255
asr w9, w8, 8
csel w8, w9, w8, le
mov w11, 8
bfi w11, w10, 4, 12
lsl w9, w10, 4
csel w9, w11, w9, eq
ror w10, w8, 4
orr w11, w9, 4
tst w8, 15
L2:
csel w8, w10, w8, eq
csel w10, w11, w9, eq
tst w8, 3
lsr w9, w8, 2
orr w11, w10, 2
csel w9, w9, w8, eq
csel w8, w11, w10, eq
tbnz w9, 0, L4
cmp w9, 1
b.hs L3
ubfiz x8, x0, 6, 2
ldaxrb w12, [x0]
mov w0, 32
ret
L3:
ldxrh wzr, [x0]
adds w8, w8, 1
lsr w9, w9, 1
L4:
ldarb w12, [x0]
str w9, [x0]
mov w0, w8