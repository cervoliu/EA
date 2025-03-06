mov w8, wzr
cbz x2, L2
L0:
L1:
ldrb w10, [x0], 1
cset w9, gt
subs w12, w10, w2
asr w12, w12, w9
ldrb w11, [x1], 1
sub w10, w11, w10
asr w10, w10, 8
subs x2, x2, 1
asr w11, w12, 7
sub w12, w11, w10
eor w8, w12, w8
b.ne L0
L2:
mov w0, w8