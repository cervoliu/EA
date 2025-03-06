scalbn:
.Ltmp0:
fmov x10, d0
ubfx x9, x10, #52, #11
cmp w9, #0x7ff
b.eq .Ltmp1  // b.none
lsr x8, x10, #32
cbnz w9, .Ltmp3
and w8, w8, #0x7fffffff
orr w8, w8, w10
cbz w8, .Ltmp9
mov x8, #0x4350000000000000 // #4850376798678024192
fmov d1, x8
mov w8, #0xffff3caf // #-50001
cmp w0, w8
fmul d0, d0, d1
b.gt .Ltmp2
adrp x8, .Ltmp0
ldr d1, [x8]
fmul d0, d0, d1
ret
.Ltmp1:
fadd d0, d0, d0
ret
.Ltmp2:
fmov x8, d0
lsr x10, x8, #32
ubfx x8, x8, #52, #11
sub w9, w8, #0x36
mov w8, w10
.Ltmp3:
mov w10, #0xc351 // #50001
cmp w0, w10
b.ge .Ltmp4  // b.tcont
add w9, w9, w0
cmp w9, #0x7ff
b.lt .Ltmp6  // b.tstop
.Ltmp4:
adrp x8, .Ltmp0
movi v1.2d, #0x0
ldr d2, [x8]
.Ltmp5:
fneg v1.2d, v1.2d
mov v3.16b, v2.16b
bit v3.16b, v0.16b, v1.16b
fmul d0, d3, d2
ret
.Ltmp6:
cmp w9, #0x1
b.lt .Ltmp7  // b.tstop
and w8, w8, #0x800fffff
orr w8, w8, w9, lsl #20
fmov x9, d0
bfi x9, x8, #32, #32
fmov d0, x9
ret
.Ltmp7:
cmn w9, #0x36
b.gt .Ltmp8
adrp x8, .Ltmp0
movi v1.2d, #0x0
ldr d2, [x8]
b .Ltmp5
.Ltmp8:
mov w10, #0x3600000 // #56623104
and w8, w8, #0x800fffff
add w9, w10, w9, lsl #20
orr w8, w9, w8
fmov x9, d0
bfi x9, x8, #32, #32
mov x8, #0x3c90000000000000 // #4363988038922010624
fmov d0, x9
fmov d1, x8
fmul d0, d0, d1
.Ltmp9:
ret
