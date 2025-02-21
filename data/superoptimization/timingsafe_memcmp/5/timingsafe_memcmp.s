mov w8, wzr
cbz x2, L2
bfm w9, wzr, 5, 5
L0:
ldrb w11, [x1], 1
ldrsb w10, [x0], 1
asrv w12, w10, w11
L1:
sub w10, w11, w10
subs x2, x2, 1
asr w11, w12, 8
asr w10, w10, 24
bic w12, w12, w9
sub w12, w11, w10
orr w8, w12, w8
orr w9, w10, w11
b.hi L0
L2:
mov w0, w8