__b2d:
ldrsw x2, [x0, #20]
add x9, x0, #0x18
mov w3, #0xffff // #65535
add x2, x9, x2, lsl #2
sub x5, x2, #0x4
ldur w6, [x2, #-4]
cmp w6, w3
b.hi .Ltmp4  // b.pmore
lsl w0, w6, #16
mov w7, #0x18 // #24
mov w4, #0x10 // #16
.Ltmp0:
mov w3, #0xffffff // #16777215
cmp w0, w3
b.hi .Ltmp1  // b.pmore
lsl w0, w0, #8
mov w4, w7
.Ltmp1:
mov w3, #0xfffffff // #268435455
cmp w0, w3
b.ls .Ltmp5  // b.plast
mov w3, #0x3fffffff // #1073741823
cmp w0, w3
b.hi .Ltmp7  // b.pmore
tbnz w0, #29, .Ltmp13
add w3, w4, #0x3
mov w0, #0x20 // #32
sub w0, w0, w3
str w0, [x1]
cmp w3, #0xa
b.le .Ltmp23
cmp x9, x5
b.cs .Ltmp24  // b.hs, b.nlast
.Ltmp2:
ldur w0, [x2, #-8]
subs w3, w3, #0xb
b.ne .Ltmp9  // b.any
.Ltmp3:
orr w6, w6, #0x3ff00000
mov x1, #0x0 // #0
bfi x1, x6, #32, #32
bfxil x1, x0, #0, #32
fmov d0, x1
ret
.Ltmp4:
mov w0, w6
mov w4, #0x0 // #0
mov w7, #0x8 // #8
b .Ltmp0
.Ltmp5:
lsl w7, w0, #4
add w3, w4, #0x4
mov w8, #0x3fffffff // #1073741823
cmp w7, w8
b.hi .Ltmp8  // b.pmore
lsl w7, w0, #6
tbnz w0, #25, .Ltmp14
tbnz w7, #30, .Ltmp25
str wzr, [x1]
cmp x9, x5
b.cs .Ltmp22  // b.hs, b.nlast
ldur w0, [x2, #-8]
sub x2, x2, #0x8
mov w4, #0xb // #11
mov w3, #0x15 // #21
.Ltmp6:
lsr w5, w0, w4
mov x1, #0x0 // #0
lsl w6, w6, w3
orr w6, w6, w5
orr w6, w6, #0x3ff00000
lsl w0, w0, w3
bfi x1, x6, #32, #32
cmp x9, x2
b.cs .Ltmp18  // b.hs, b.nlast
ldur w2, [x2, #-4]
lsr w2, w2, w4
orr w0, w0, w2
bfxil x1, x0, #0, #32
fmov d0, x1
ret
.Ltmp7:
mov w3, w4
mov w7, w0
.Ltmp8:
tbnz w7, #31, .Ltmp10
add w0, w3, #0x1
mov w4, #0x20 // #32
sub w4, w4, w0
str w4, [x1]
cmp w0, #0xa
b.le .Ltmp16
cmp x9, x5
b.cs .Ltmp20  // b.hs, b.nlast
ldur w0, [x2, #-8]
sub w3, w3, #0xa
.Ltmp9:
mov w4, #0x20 // #32
sub x2, x2, #0x8
sub w4, w4, w3
b .Ltmp6
.Ltmp10:
mov w0, #0x20 // #32
sub w0, w0, w3
str w0, [x1]
cmp w3, #0xa
b.le .Ltmp15
.Ltmp11:
cmp x9, x5
b.cc .Ltmp2  // b.lo, b.ul, b.last
.Ltmp12:
sub w0, w3, #0xb
mov x1, #0x0 // #0
lsl w0, w6, w0
orr w0, w0, #0x3ff00000
bfi x1, x0, #32, #32
mov w0, #0x0 // #0
b .Ltmp18
.Ltmp13:
mov w3, w4
.Ltmp14:
add w0, w3, #0x2
mov w4, #0x20 // #32
sub w7, w4, w0
str w7, [x1]
cmp w0, #0xa
b.le .Ltmp16
sub w3, w3, #0x9
cmp x9, x5
b.cs .Ltmp21  // b.hs, b.nlast
ldur w0, [x2, #-8]
sub w4, w4, w3
sub x2, x2, #0x8
b .Ltmp6
.Ltmp15:
mov w0, w3
.Ltmp16:
mov w3, #0xb // #11
sub w3, w3, w0
mov x1, #0x0 // #0
mov w7, #0x0 // #0
lsr w4, w6, w3
orr w4, w4, #0x3ff00000
bfi x1, x4, #32, #32
cmp x9, x5
b.cc .Ltmp19  // b.lo, b.ul, b.last
.Ltmp17:
add w0, w0, #0x15
lsl w0, w6, w0
orr w0, w0, w7
.Ltmp18:
bfxil x1, x0, #0, #32
fmov d0, x1
ret
.Ltmp19:
ldur w7, [x2, #-8]
lsr w7, w7, w3
b .Ltmp17
.Ltmp20:
sub w3, w3, #0xa
.Ltmp21:
lsl w3, w6, w3
orr w3, w3, #0x3ff00000
mov x1, #0x0 // #0
mov w0, #0x0 // #0
bfi x1, x3, #32, #32
b .Ltmp18
.Ltmp22:
mov w3, #0x15 // #21
b .Ltmp21
.Ltmp23:
mov w0, #0x3 // #3
b .Ltmp16
.Ltmp24:
cmp w3, #0xb
b.ne .Ltmp12  // b.any
mov w0, #0x0 // #0
b .Ltmp3
.Ltmp25:
add w3, w4, #0x7
mov w0, #0x20 // #32
sub w0, w0, w3
str w0, [x1]
cmp w3, #0xa
b.gt .Ltmp11
mov w0, #0x7 // #7
b .Ltmp16