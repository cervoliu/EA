L0:
neg w8, wzr
cbz x2, L2
neg w9, w8
L1:
subs x2, x2, 1
ldrb w10, [x0], 1
ldrb w11, [x1], 1
sub w12, w10, w11
sub w10, w11, w10
asr w11, w12, 8
asr w10, w10, 8
sub w12, w11, w10
asrv xzr, x10, x12
orr w9, w11, w9
orr w8, w12, w8
L2:
mov w0, w8