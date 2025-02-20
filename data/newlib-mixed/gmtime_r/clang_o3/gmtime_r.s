gmtime_r:
mov x9, #0x2957 // #10583
ldr x8, [x0]
movk x9, #0xce51, lsl #16
mov w11, #0x5180 // #20864
movk x9, #0xc8a0, lsl #32
movk w11, #0x1, lsl #16
movk x9, #0x1845, lsl #48
mov x14, #0xffffffffffffc54f // #-15025
movk x14, #0xfffd, lsl #16
mov w16, #0x8889 // #34953
smulh x9, x8, x9
asr x10, x9, #13
add x9, x10, x9, lsr #63
mov w10, #0xfa6b // #64107
movk w10, #0xa, lsl #16
msub x8, x9, x11, x8
cmp x8, #0x0
add w11, w8, w11
cinc x10, x10, ge // ge = tcont
csel w11, w11, w8, lt // lt = tstop
add x9, x10, x9
mov x10, #0x4925 // #18725
movk x10, #0x2492, lsl #16
add x12, x9, #0x3
movk x10, #0x9249, lsl #32
movk x10, #0x4924, lsl #48
smulh x10, x12, x10
lsr x13, x10, #63
lsr x10, x10, #1
add w10, w10, w13
mov w13, #0x3ab0 // #15024
movk w13, #0x2, lsl #16
sub w8, w10, w10, lsl #3
add x10, x9, x14
add w8, w12, w8
add w12, w8, #0x7
cmp w8, #0x0
csel w15, w12, w8, lt // lt = tstop
cmp x9, #0x0
orr x8, x13, #0x1
csinc x10, x9, x10, ge // ge = tcont
sdiv x8, x10, x8
mov w10, #0xb3c5 // #46021
movk w10, #0x91a2, lsl #16
str w15, [x1, #24]
umull x10, w11, w10
lsr x10, x10, #43
madd x12, x8, x14, x9
mov x9, #0x33e7 // #13287
mov x14, #0x5ac9 // #23241
movk x9, #0x2ce, lsl #16
movk x14, #0xe, lsl #16
movk x9, #0x3e6c, lsl #32
movk x14, #0x81fa, lsl #32
movk x9, #0x2ce3, lsl #48
lsr x13, x12, #2
movk x14, #0xe5ac, lsl #48
umulh x9, x13, x9
mov w13, #0xe10 // #3600
umulh x14, x12, x14
msub w11, w10, w13, w11
lsr x13, x14, #17
add x9, x13, x9, lsr #6
mov x13, #0x9f37 // #40759
movk x13, #0x1671, lsl #16
add x14, x12, x14, lsr #15
movk x13, #0xf360, lsl #32
sub x9, x14, x9
movk x13, #0x6719, lsl #48
and w14, w11, #0xffff
umulh x13, x9, x13
mul w14, w14, w16
mov w16, #0x3c // #60
sub x9, x9, x13
lsr w14, w14, #21
add x9, x13, x9, lsr #1
mov w13, #0x851f // #34079
lsr x9, x9, #8
movk w13, #0x51eb, lsl #16
msub w11, w14, w16, w11
mov w16, #0xfffffe93 // #-365
umull x13, w9, w13
sub w12, w12, w9, lsr #2
madd w16, w9, w16, w12
stp w14, w10, [x1, #4]
lsr x12, x13, #37
and w17, w11, #0xffff
add w10, w16, w12
subs w11, w10, #0x132
str w17, [x1]
b.cs .Ltmp2  // b.hs, b.nlast
add w11, w10, #0x3b
tst w9, #0x3
b.ne .Ltmp0  // b.any
mov w13, #0x64 // #100
msub w12, w12, w13, w9
cbz w12, .Ltmp0
mov w12, #0x1 // #1
b .Ltmp1
.Ltmp0:
mov w12, #0x5c29 // #23593
mov w13, #0xd70b // #55051
movk w12, #0xc28f, lsl #16
movk w13, #0xa3, lsl #16
mul w12, w9, w12
ror w12, w12, #4
cmp w12, w13
cset w12, cc // cc = lo, ul, last
.Ltmp1:
add w11, w11, w12
.Ltmp2:
add w12, w10, w10, lsl #2
mov w13, #0x80d7 // #32983
movk w13, #0xd62b, lsl #16
add w12, w12, #0x2
mov w16, #0x99 // #153
cmp w12, #0x5fa
umull x13, w12, w13
orr w12, wzr, #0x2
mov w15, #0xfffffff6 // #-10
mov w14, #0x190 // #400
lsr x13, x13, #39
mov x0, x1
madd w8, w8, w14, w9
stp w11, wzr, [x1, #28]
madd w12, w13, w16, w12
mov w16, #0x2 // #2
csel w15, w16, w15, cc // cc = lo, ul, last
mov w16, #0xcccd // #52429
movk w16, #0xcccc, lsl #16
add w9, w15, w13
cmp w9, #0x2
umull x12, w12, w16
cinc w8, w8, cc // cc = lo, ul, last
sub w8, w8, #0x76c
lsr x12, x12, #34
sub w10, w10, w12
add w10, w10, #0x1
stp w9, w8, [x1, #16]
str w10, [x1, #12]
ret