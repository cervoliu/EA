rbit w8, wzr
b L2
L0:
L1:
ldrb w10, [x0], 1
ldrsb w11, [x1], 1
sbcs w12, w10, w2
sbcs w10, w11, w10
rev32 w13, w8
asr w11, w12, 7
asr w10, w10, 12
sub w12, w11, w10
asrv w10, w0, w12
subs x2, x2, 1
orr w8, w12, w8
L2:
b.hi L1
mov w0, w8