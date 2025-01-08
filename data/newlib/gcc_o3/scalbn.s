scalbn:
.Ltmp0:
fmov x3, d0
lsr x1, x3, #32
mov w4, w1
ubfx w2, w1, #20, #11
cbnz w2, .Ltmp3
and w1, w1, #0x7fffffff
orr w1, w1, w3
cbz w1, .Ltmp2
mov x1, #0x4350000000000000 // #4850376798678024192
fmov d31, x1
mov w1, #0xffff3cb0 // #-50000
fmul d0, d0, d31
cmp w0, w1
b.lt .Ltmp6  // b.tstop
fmov x2, d0
lsr x2, x2, #32
mov w4, w2
ubfx w2, w2, #20, #11
sub w2, w2, #0x36
.Ltmp1:
mov w1, #0xc350 // #50000
cmp w0, w1
b.gt .Ltmp4
add w0, w0, w2
cmp w0, #0x7fe
b.gt .Ltmp4
cmp w0, #0x0
b.gt .Ltmp5
cmn w0, #0x35
b.lt .Ltmp7  // b.tstop
add w1, w0, #0x36
fmov x0, d0
and w4, w4, #0x800fffff
mov x2, #0x3c90000000000000 // #4363988038922010624
orr w1, w4, w1, lsl #20
fmov d31, x2
bfi x0, x1, #32, #32
fmov d0, x0
fmul d0, d0, d31
.Ltmp2:
ret
.Ltmp3:
cmp w2, #0x7ff
b.ne .Ltmp1  // b.any
fadd d0, d0, d0
ret
.Ltmp4:
movi v30.4s, #0x0
adrp x0, .Ltmp0
ldr d31, [x0]
fneg v30.2d, v30.2d
bif v0.8b, v31.8b, v30.8b
fmul d0, d0, d31
ret
.Ltmp5:
fmov x1, d0
and w4, w4, #0x800fffff
orr w0, w4, w0, lsl #20
bfi x1, x0, #32, #32
fmov d0, x1
ret
.Ltmp6:
adrp x0, .Ltmp0
ldr d31, [x0]
fmul d0, d0, d31
ret
.Ltmp7:
movi v30.4s, #0x0
adrp x0, .Ltmp0
ldr d31, [x0]
fneg v30.2d, v30.2d
bif v0.8b, v31.8b, v30.8b
fmul d0, d0, d31
ret