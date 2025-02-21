cmn w8, wzr
cbz x2, L2
L0:
cmp w9, wzr
ldrsb w11, [x1], 1
ldrb w10, [x0], 1
subs x2, x2, 1
lsrv w12, w10, w11
L1:
sub w10, w11, w10
asr w11, w12, 8
asr w10, w10, 8
sub w12, w11, w10
sub w9, w10, w9
orr w8, w12, w8
bic w12, w12, w9
orr w9, w9, w11
b.ne L0
L2:
mov w0, w8