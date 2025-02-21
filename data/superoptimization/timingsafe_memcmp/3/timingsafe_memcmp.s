L0:
mov w8, wzr
adds w13, w8, w8, asr 3
mov w9, wzr
L1:
cbz x2, L2
ldrb w10, [x0], 1
ldrb w11, [x1], 1
sub w12, w10, w11
subs x2, x2, 1
sub w10, w11, w10
asr w11, w13, 8
asr w10, w10, 8
sub w12, w11, w10
orr w9, w10, wzr
orr w8, w12, w8
orr w9, w9, w11
b.ne L1
L2:
mov w0, w8