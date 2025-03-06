scalbnf:
fmov w8, s0
ands w9, w8, #0x7fffffff
b.eq .Ltmp9  // b.none
lsr w9, w9, #23
cmp w9, #0xff
b.cs .Ltmp0  // b.hs, b.nlast
cbnz w9, .Ltmp1
mov w8, #0x4c000000 // #1275068416
fmov s1, w8
mov w8, #0xffff3caf // #-50001
cmp w0, w8
fmul s0, s0, s1
b.gt .Ltmp2
mov w8, #0x4260 // #16992
movk w8, #0xda2, lsl #16
fmov s1, w8
fmul s0, s0, s1
ret
.Ltmp0:
fadd s0, s0, s0
ret
.Ltmp1:
ubfx w9, w8, #23, #8
b .Ltmp3
.Ltmp2:
fmov w8, s0
ubfx w9, w8, #23, #8
sub w9, w9, #0x19
.Ltmp3:
mov w10, #0xc351 // #50001
cmp w0, w10
b.ge .Ltmp4  // b.tcont
add w9, w9, w0
cmp w9, #0xff
b.lt .Ltmp6  // b.tstop
.Ltmp4:
mov w8, #0xf2ca // #62154
movk w8, #0x7149, lsl #16
.Ltmp5:
fmov s1, w8
movi v2.4s, #0x80, lsl #24
mov v3.16b, v1.16b
bit v3.16b, v0.16b, v2.16b
fmul s0, s3, s1
ret
.Ltmp6:
cmp w9, #0x1
b.lt .Ltmp7  // b.tstop
and w8, w8, #0x807fffff
orr w8, w8, w9, lsl #23
fmov s0, w8
ret
.Ltmp7:
cmn w9, #0x17
b.gt .Ltmp8
mov w8, #0x4260 // #16992
movk w8, #0xda2, lsl #16
b .Ltmp5
.Ltmp8:
mov w10, #0xc800000 // #209715200
and w8, w8, #0x807fffff
add w9, w10, w9, lsl #23
orr w8, w9, w8
mov w9, #0x33000000 // #855638016
fmov s0, w8
fmov s1, w9
fmul s0, s0, s1
.Ltmp9:
ret
