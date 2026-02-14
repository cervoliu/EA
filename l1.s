L0:
cmp w0, 1
b.lt L2
mov w8, w0
mov w0, wzr
mov w9, wzr
L1:
ldrb w10, [x1], 1
ldrb w11, [x2], 1
sub w12, w10, w11
sub w10, w11, w10
asr w11, w12, 8
asr w10, w10, 8
sub w12, w11, w10
bic w12, w12, w9
orr w9, w10, w9
orr w0, w12, w0
orr w9, w9, w11
subs x8, x8, 1
b.ne L1
ret
L2:
mov w0, wzr
ret
