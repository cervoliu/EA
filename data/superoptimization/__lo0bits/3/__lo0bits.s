L0:
ldr w8, [x0]
tst w8, 7
b.le L1
tbnz w8, 0, L2
lsr w9, w8, 2
mov w10, 2
tst w8, 2
lsr w11, w8, 1
csel w9, w9, w11, eq
mov w12, 1
csel w8, w10, w12, eq
b L4
L1:
mov w11, 8
tst w8, 65535
lsr w9, w8, 16
csel w8, w9, w8, eq
cset w10, eq
lsr w9, w8, 8
tst w8, 255
csel w8, w9, w8, eq
rbit w12, w9
lsl w9, w10, 4
lsr w10, w8, 4
csel w9, w11, w9, eq
tst w8, 15
orr w11, w9, 4
csel w8, w10, w8, eq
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
neg w0, wzr
ret
L3:
adds w8, w8, 1
ror w9, w9, 1
L4:
str w9, [x0]
mov w0, w8