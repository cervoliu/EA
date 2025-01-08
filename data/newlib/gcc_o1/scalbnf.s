scalbnf:
.Ltmp0:
fmov w1, s0
ands w2, w1, #0x7fffffff
b.eq .Ltmp2  // b.none
mov w3, #0x7f7fffff // #2139095039
cmp w2, w3
b.hi .Ltmp1  // b.pmore
tst w1, #0x7f800000
b.ne .Ltmp4  // b.any
movi v31.2s, #0x4c, lsl #24
fmul s0, s0, s31
mov w1, #0xffff3cb0 // #-50000
cmp w0, w1
b.lt .Ltmp3  // b.tstop
fmov w1, s0
ubfx x2, x1, #23, #8
sub w2, w2, #0x19
b .Ltmp5
.Ltmp1:
fadd s0, s0, s0
.Ltmp2:
ret
.Ltmp3:
mov w0, #0x4260 // #16992
movk w0, #0xda2, lsl #16
fmov s31, w0
fmul s0, s0, s31
b .Ltmp2
.Ltmp4:
lsr w2, w2, #23
.Ltmp5:
mov w3, #0xc350 // #50000
cmp w0, w3
b.gt .Ltmp6
add w2, w2, w0
cmp w2, #0xfe
b.gt .Ltmp7
cmp w2, #0x0
b.gt .Ltmp8
cmn w2, #0x16
b.lt .Ltmp9  // b.tstop
add w2, w2, #0x19
and w1, w1, #0x807fffff
orr w2, w1, w2, lsl #23
movi v0.2s, #0x33, lsl #24
fmov s31, w2
fmul s0, s31, s0
b .Ltmp2
.Ltmp6:
adrp x0, .Ltmp0
ldr s31, [x0]
movi v30.2s, #0x80, lsl #24
bif v0.8b, v31.8b, v30.8b
fmul s0, s0, s31
b .Ltmp2
.Ltmp7:
adrp x0, .Ltmp0
ldr s31, [x0]
movi v30.2s, #0x80, lsl #24
bif v0.8b, v31.8b, v30.8b
fmul s0, s0, s31
b .Ltmp2
.Ltmp8:
and w1, w1, #0x807fffff
orr w0, w1, w2, lsl #23
fmov s0, w0
b .Ltmp2
.Ltmp9:
adrp x0, .Ltmp0
ldr s31, [x0]
movi v30.2s, #0x80, lsl #24
bif v0.8b, v31.8b, v30.8b
fmul s0, s0, s31
b .Ltmp2