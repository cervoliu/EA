gmtime_r:
mov x9, #0x2957 // #10583
ldr x8, [x0]
movk x9, #0xce51, lsl #16
mov w11, #0x5180 // #20864
movk x9, #0xc8a0, lsl #32
movk w11, #0x1, lsl #16
movk x9, #0x1845, lsl #48
mov x16, #0x5ac9 // #23241
movk x16, #0xe, lsl #16
smulh x9, x8, x9
movk x16, #0x81fa, lsl #32
movk x16, #0xe5ac, lsl #48
asr x10, x9, #13
add x9, x10, x9, lsr #63
mov w10, #0xfa6b // #64107
movk w10, #0xa, lsl #16
msub x8, x9, x11, x8
cmp x8, #0x0
add x11, x8, x11
cinc x10, x10, ge // ge = tcont
csel x11, x11, x8, lt // lt = tstop
add x9, x10, x9
mov x10, #0x4925 // #18725
movk x10, #0x2492, lsl #16
add x12, x9, #0x3
movk x10, #0x9249, lsl #32
sub x8, x9, #0x23, lsl #12
movk x10, #0x4924, lsl #48
sub x8, x8, #0xab1
smulh x10, x12, x10
lsr x13, x10, #63
lsr x10, x10, #1
add w10, w10, w13
mov w13, #0x3ab0 // #15024
movk w13, #0x2, lsl #16
sub w10, w10, w10, lsl #3
add w10, w12, w10
add w12, w10, #0x7
cmp w10, #0x0
csel w14, w12, w10, lt // lt = tstop
cmp x9, #0x0
orr x10, x13, #0x1
csinc x8, x9, x8, ge // ge = tcont
mov w12, #0xc54f // #50511
sdiv x8, x8, x10
mov x10, #0x7c05 // #31749
movk x10, #0x6af3, lsl #16
movk w12, #0xfffd, lsl #16
movk x10, #0x59e2, lsl #32
str w14, [x1, #24]
movk x10, #0x48d1, lsl #48
smulh x10, x11, x10
asr x13, x10, #10
smaddl x12, w8, w12, x9
add x10, x13, x10, lsr #63
mov x13, #0x33e7 // #13287
movk x13, #0x2ce, lsl #16
mov w9, #0xe10 // #3600
movk x13, #0x3e6c, lsl #32
lsr x15, x12, #2
movk x13, #0x2ce3, lsl #48
msub x11, x10, x9, x11
umulh x9, x15, x13
mov x13, #0x8888888888888888 // #-8608480567731124088
umulh x15, x12, x16
movk x13, #0x8889
lsr x16, x15, #17
smulh x13, x11, x13
add x15, x12, x15, lsr #15
add x9, x16, x9, lsr #6
sub x9, x15, x9
mov x15, #0x9f37 // #40759
movk x15, #0x1671, lsl #16
add x13, x13, x11
movk x15, #0xf360, lsl #32
lsr x16, x13, #63
movk x15, #0x6719, lsl #48
lsr x13, x13, #5
add w13, w13, w16
mov w16, #0x3c // #60
umulh x15, x9, x15
msub w16, w13, w16, w11
mov w11, #0xfffffe93 // #-365
sub x9, x9, x15
stp w13, w10, [x1, #4]
add x9, x15, x9, lsr #1
mov w15, #0x851f // #34079
lsr x9, x9, #8
movk w15, #0x51eb, lsl #16
str w16, [x1]
umull x15, w9, w15
sub w12, w12, w9, lsr #2
madd w11, w9, w11, w12
lsr x12, x15, #37
add w10, w11, w12
subs w11, w10, #0x132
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