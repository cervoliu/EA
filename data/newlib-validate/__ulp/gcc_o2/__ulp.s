__ulp:
fmov x0, d0
mov w1, #0xfcc00000 // #-54525952
lsr x0, x0, #32
and w0, w0, #0x7ff00000
add w0, w0, w1
mov w1, #0x0 // #0
cmp w0, #0x0
b.le .Ltmp0
mov w1, w1
orr x0, x1, x0, lsl #32
fmov d0, x0
ret
.Ltmp0:
neg w0, w0
asr w0, w0, #20
cmp w0, #0x13
b.gt .Ltmp1
mov w2, #0x80000 // #524288
mov w1, #0x0 // #0
asr w0, w2, w0
mov w1, w1
orr x0, x1, x0, lsl #32
fmov d0, x0
ret
.Ltmp1:
sub w2, w0, #0x14
mov w1, #0x80000000 // #-2147483648
cmp w2, #0x1f
mov w0, #0x0 // #0
lsr w1, w1, w2
csinc w1, w1, wzr, lt // lt = tstop
mov w1, w1
orr x0, x1, x0, lsl #32
fmov d0, x0
ret
nop
nop
nop