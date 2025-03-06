negs w8, wzr
cbz x2, L2
rev32 w9, w1
L0:
L1:
ldrb w10, [x0], 1
ldrb w11, [x1], 1
sub w12, w10, w11
sub w10, w11, w10
lsrv w12, w12, w9
asr w10, w10, 8
asr w11, w12, 8
sub w12, w11, w10
subs x2, x2, 1
eor w8, w12, w8
b.gt L1
L2:
mov w0, w8