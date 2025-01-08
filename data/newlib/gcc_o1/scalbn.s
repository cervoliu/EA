scalbn:
.Ltmp0:
fmov d31, d0
fmov x1, d0
lsr x1, x1, #32
mov w3, w1
ubfx w2, w1, #20, #11
cbnz w2, .Ltmp2
and w1, w1, #0x7fffffff
fmov x2, d0
orr w1, w1, w2
cbz w1, .Ltmp6
mov x1, #0x4350000000000000 // #4850376798678024192
fmov d30, x1
fmul d31, d0, d30
mov w1, #0xffff3cb0 // #-50000
cmp w0, w1
b.lt .Ltmp1  // b.tstop
fmov x2, d31
lsr x2, x2, #32
mov w3, w2
ubfx w2, w2, #20, #11
sub w2, w2, #0x36
b .Ltmp3
.Ltmp1:
adrp x0, .Ltmp0
ldr d0, [x0]
fmul d0, d31, d0
b .Ltmp6
.Ltmp2:
cmp w2, #0x7ff
b.eq .Ltmp4  // b.none
.Ltmp3:
mov w1, #0xc350 // #50000
cmp w0, w1
b.gt .Ltmp5
add w0, w0, w2
cmp w0, #0x7fe
b.gt .Ltmp7
cmp w0, #0x0
b.gt .Ltmp8
cmn w0, #0x35
b.lt .Ltmp9  // b.tstop
fmov x1, d31
add w0, w0, #0x36
and w3, w3, #0x800fffff
orr w0, w3, w0, lsl #20
bfi x1, x0, #32, #32
fmov d31, x1
mov x0, #0x3c90000000000000 // #4363988038922010624
fmov d0, x0
fmul d0, d31, d0
b .Ltmp6
.Ltmp4:
fadd d0, d0, d0
b .Ltmp6
.Ltmp5:
adrp x0, .Ltmp0
ldr d0, [x0]
movi v30.4s, #0x0
fneg v30.2d, v30.2d
bif v31.8b, v0.8b, v30.8b
fmul d0, d31, d0
.Ltmp6:
ret
.Ltmp7:
adrp x0, .Ltmp0
ldr d0, [x0]
movi v30.4s, #0x0
fneg v30.2d, v30.2d
bif v31.8b, v0.8b, v30.8b
fmul d0, d31, d0
b .Ltmp6
.Ltmp8:
fmov x1, d31
and w3, w3, #0x800fffff
orr w0, w3, w0, lsl #20
bfi x1, x0, #32, #32
fmov d0, x1
b .Ltmp6
.Ltmp9:
adrp x0, .Ltmp0
ldr d0, [x0]
movi v30.4s, #0x0
fneg v30.2d, v30.2d
bif v31.8b, v0.8b, v30.8b
fmul d0, d31, d0
b .Ltmp6