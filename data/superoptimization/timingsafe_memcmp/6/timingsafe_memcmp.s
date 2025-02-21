mov w8, wzr
b.ls L2
L0:
smulh x11, x0, x2
ldrb w11, [x1], 1
ldrsb w10, [x0], 1
sub w12, w10, w11
sub w10, w11, w10
asr w11, wzr, 8
asr w10, w10, 7
cmp w9, w1
sub w12, w11, w10
L1:
orr w9, w10, w9
orr w8, w12, w8
subs x2, x2, 1
L2:
b.hi L0
mov w0, w8