scalbnf:
fmov w1, s0
ands w2, w1, #0x7fffffff
b.eq .Ltmp1  // b.none
mov w3, #0x7f7fffff // #2139095039
cmp w2, w3
b.hi .Ltmp2  // b.pmore
tst w1, #0x7f800000
b.ne .Ltmp3  // b.any
movi v31.2s, #0x4c, lsl #24
mov w1, #0xffff3cb0 // #-50000
fmul s0, s0, s31
cmp w0, w1
b.lt .Ltmp5  // b.tstop
fmov w1, s0
mov w3, #0xc350 // #50000
ubfx x2, x1, #23, #8
sub w2, w2, #0x19
cmp w0, w3
b.le .Ltmp4
.Ltmp0:
movi v30.2s, #0x80, lsl #24
mov w0, #0xf2ca // #62154
movk w0, #0x7149, lsl #16
fmov s31, w0
bif v0.8b, v31.8b, v30.8b
fmul s0, s0, s31
.Ltmp1:
ret
.Ltmp2:
fadd s0, s0, s0
ret
.Ltmp3:
lsr w2, w2, #23
mov w3, #0xc350 // #50000
cmp w0, w3
b.gt .Ltmp0
.Ltmp4:
add w2, w2, w0
cmp w2, #0xfe
b.gt .Ltmp0
cmp w2, #0x0
b.gt .Ltmp6
cmn w2, #0x16
b.lt .Ltmp7  // b.tstop
movi v0.2s, #0x33, lsl #24
add w2, w2, #0x19
and w1, w1, #0x807fffff
orr w2, w1, w2, lsl #23
fmov s31, w2
fmul s0, s31, s0
ret
.Ltmp5:
mov w0, #0x4260 // #16992
movk w0, #0xda2, lsl #16
fmov s31, w0
fmul s0, s0, s31
ret
.Ltmp6:
and w1, w1, #0x807fffff
orr w0, w1, w2, lsl #23
fmov s0, w0
ret
.Ltmp7:
movi v30.2s, #0x80, lsl #24
mov w0, #0x4260 // #16992
movk w0, #0xda2, lsl #16
fmov s31, w0
bif v0.8b, v31.8b, v30.8b
fmul s0, s0, s31
ret