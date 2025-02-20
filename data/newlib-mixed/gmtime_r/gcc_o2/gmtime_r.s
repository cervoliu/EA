gmtime_r:
mov x2, #0x2957 // #10583
ldr x3, [x0]
movk x2, #0xce51, lsl #16
movk x2, #0xc8a0, lsl #32
movk x2, #0x1845, lsl #48
smulh x2, x3, x2
asr x2, x2, #13
sub x2, x2, x3, asr #63
add x0, x2, x2, lsl #2
add x0, x2, x0, lsl #2
add x0, x2, x0, lsl #4
add x0, x2, x0, lsl #1
subs x3, x3, x0, lsl #7
b.mi .Ltmp8  // b.first
add x4, x2, #0xaf, lsl #12
add x4, x4, #0xa6c
.Ltmp0:
mov x8, #0x6f81 // #28545
lsr x0, x3, #4
movk x8, #0x4d5e, lsl #16
mov x2, #0x4925 // #18725
movk x8, #0x2b3c, lsl #32
movk x2, #0x2492, lsl #16
movk x8, #0x91a, lsl #48
add x6, x4, #0x3
movk x2, #0x9249, lsl #32
mov x7, #0xe10 // #3600
umulh x0, x0, x8
movk x2, #0x4924, lsl #48
mov x5, #0x8888888888888888 // #-8608480567731124088
smulh x2, x6, x2
movk x5, #0x8889
lsr x0, x0, #3
str w0, [x1, #8]
asr x2, x2, #1
msub x0, x0, x7, x3
sub x2, x2, x6, asr #63
lsl x3, x2, #3
sub x2, x3, x2
umulh x3, x0, x5
subs x2, x6, x2
lsr x3, x3, #5
lsl x5, x3, #4
sub x5, x5, x3
sub x0, x0, x5, lsl #2
stp w0, w3, [x1]
b.mi .Ltmp6  // b.first
str w2, [x1, #24]
tbnz x4, #63, .Ltmp7
mov x2, #0x62ed // #25325
movk x2, #0xc8f8, lsl #16
movk x2, #0x6bc, lsl #32
movk x2, #0x396b, lsl #48
smulh x2, x4, x2
asr x2, x2, #15
sub x2, x2, x4, asr #63
.Ltmp1:
mov x6, #0xffffffffffffc54f // #-15025
mov x3, #0x5ac9 // #23241
movk x6, #0xfffd, lsl #16
movk x3, #0xe, lsl #16
mov x13, #0x33e7 // #13287
movk x3, #0x81fa, lsl #32
madd x6, x2, x6, x4
movk x13, #0x2ce, lsl #16
movk x3, #0xe5ac, lsl #48
movk x13, #0x3e6c, lsl #32
movk x13, #0x2ce3, lsl #48
mov x9, #0x9f37 // #40759
lsr x7, x6, #2
movk x9, #0x1671, lsl #16
umulh x3, x6, x3
movk x9, #0xf360, lsl #32
movk x9, #0x6719, lsl #48
mov w4, #0x851f // #34079
umulh x7, x7, x13
movk w4, #0x51eb, lsl #16
lsr x13, x3, #17
add x3, x6, x3, lsr #15
mov w11, #0x16d // #365
mov w0, #0x190 // #400
add x7, x13, x7, lsr #6
mov w12, #0x2 // #2
sub x3, x3, x7
mov w10, #0x80d7 // #32983
movk w10, #0xd62b, lsl #16
mov w5, #0xfffffff6 // #-10
mov w8, #0xcccd // #52429
umulh x7, x3, x9
movk w8, #0xcccc, lsl #16
sub x3, x3, x7
add x3, x7, x3, lsr #1
lsr x3, x3, #8
lsr w7, w3, #2
umull x4, w3, w4
madd w0, w0, w2, w3
madd w2, w11, w3, w7
lsr x4, x4, #37
add w4, w4, w6
sub w4, w4, w2
add w6, w4, #0x1
add w2, w4, w4, lsl #2
add w2, w2, w12
cmp w2, #0x5f9
csel w5, w5, w12, hi // hi = pmore
umull x2, w2, w10
lsr x2, x2, #39
add w5, w5, w2
add w2, w2, w2, lsl #3
cmp w5, #0x1
cinc w0, w0, ls // ls = plast
add w2, w2, w2, lsl #4
add w2, w2, w12
umull x2, w2, w8
lsr x2, x2, #34
sub w6, w6, w2
cmp w4, #0x131
b.ls .Ltmp2  // b.plast
sub w2, w0, #0x76c
sub w4, w4, #0x132
mov x0, x1
stp w6, w5, [x1, #12]
str w2, [x1, #20]
stp w4, wzr, [x1, #28]
ret
.Ltmp2:
tst x3, #0x3
b.eq .Ltmp5  // b.none
.Ltmp3:
mov w2, #0x5c29 // #23593
mov w7, #0xd70a // #55050
movk w2, #0xc28f, lsl #16
movk w7, #0xa3, lsl #16
mul w2, w2, w3
ror w2, w2, #4
cmp w2, w7
cset w7, ls // ls = plast
.Ltmp4:
add w4, w4, #0x3b
sub w2, w0, #0x76c
add w4, w4, w7
mov x0, x1
stp w6, w5, [x1, #12]
str w2, [x1, #20]
stp w4, wzr, [x1, #28]
ret
.Ltmp5:
mov w2, #0x5c29 // #23593
mov w8, #0x5c28 // #23592
movk w2, #0xc28f, lsl #16
movk w8, #0x28f, lsl #16
mov w7, #0x1 // #1
mul w2, w2, w3
ror w2, w2, #2
cmp w2, w8
b.hi .Ltmp4  // b.pmore
b .Ltmp3
.Ltmp6:
add w2, w2, #0x7
str w2, [x1, #24]
.Ltmp7:
mov x0, #0x62ed // #25325
sub x2, x4, #0x23, lsl #12
movk x0, #0xc8f8, lsl #16
sub x2, x2, #0xab0
movk x0, #0x6bc, lsl #32
movk x0, #0x396b, lsl #48
smulh x0, x2, x0
asr x0, x0, #15
sub x2, x0, x2, asr #63
b .Ltmp1
.Ltmp8:
add x3, x3, #0x15, lsl #12
add x4, x2, #0xaf, lsl #12
add x3, x3, #0x180
add x4, x4, #0xa6b
b .Ltmp0