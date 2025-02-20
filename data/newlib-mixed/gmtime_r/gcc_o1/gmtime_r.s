gmtime_r:
ldr x3, [x0]
mov x2, #0x2957 // #10583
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
subs x4, x3, x0, lsl #7
b.mi .Ltmp3  // b.first
add x3, x2, #0xaf, lsl #12
add x3, x3, #0xa6c
.Ltmp0:
mov x2, #0x7c05 // #31749
movk x2, #0x6af3, lsl #16
movk x2, #0x59e2, lsl #32
movk x2, #0x48d1, lsl #48
smulh x2, x4, x2
asr x2, x2, #10
sub x2, x2, x4, asr #63
str w2, [x1, #8]
mov x0, #0xe10 // #3600
msub x2, x2, x0, x4
mov x4, #0x8888888888888888 // #-8608480567731124088
movk x4, #0x8889
smulh x4, x2, x4
add x4, x4, x2
asr x4, x4, #5
sub x4, x4, x2, asr #63
lsl x0, x4, #4
sub x0, x0, x4
sub x0, x2, x0, lsl #2
stp w0, w4, [x1]
add x2, x3, #0x3
mov x0, #0x4925 // #18725
movk x0, #0x2492, lsl #16
movk x0, #0x9249, lsl #32
movk x0, #0x4924, lsl #48
smulh x0, x2, x0
asr x0, x0, #1
sub x0, x0, x2, asr #63
lsl x4, x0, #3
sub x0, x4, x0
sub x2, x2, x0
tbnz w2, #31, .Ltmp4
str w2, [x1, #24]
tbnz x3, #63, .Ltmp5
mov x5, #0x62ed // #25325
movk x5, #0xc8f8, lsl #16
movk x5, #0x6bc, lsl #32
movk x5, #0x396b, lsl #48
smulh x5, x3, x5
asr x5, x5, #15
sub x5, x5, x3, asr #63
.Ltmp1:
sxtw x0, w5
mov x2, #0xffffffffffffc54f // #-15025
movk x2, #0xfffd, lsl #16
madd x0, x0, x2, x3
mov x2, #0x5ac9 // #23241
movk x2, #0xe, lsl #16
movk x2, #0x81fa, lsl #32
movk x2, #0xe5ac, lsl #48
umulh x2, x0, x2
add x3, x0, x2, lsr #15
lsr x4, x0, #2
mov x6, #0x33e7 // #13287
movk x6, #0x2ce, lsl #16
movk x6, #0x3e6c, lsl #32
movk x6, #0x2ce3, lsl #48
umulh x4, x4, x6
lsr x2, x2, #17
add x2, x2, x4, lsr #6
sub x3, x3, x2
mov x2, #0x9f37 // #40759
movk x2, #0x1671, lsl #16
movk x2, #0xf360, lsl #32
movk x2, #0x6719, lsl #48
umulh x2, x3, x2
sub x3, x3, x2
add x3, x2, x3, lsr #1
lsr x4, x3, #8
mov w2, #0x851f // #34079
movk w2, #0x51eb, lsl #16
umull x2, w4, w2
lsr x2, x2, #37
add w2, w2, w0
lsr w3, w4, #2
mov w0, #0x16d // #365
madd w0, w0, w4, w3
sub w2, w2, w0
add w6, w2, w2, lsl #2
add w6, w6, #0x2
mov w0, #0x80d7 // #32983
movk w0, #0xd62b, lsl #16
umull x0, w6, w0
lsr x0, x0, #39
add w7, w2, #0x1
add w3, w0, w0, lsl #3
add w3, w3, w3, lsl #4
add w3, w3, #0x2
mov w8, #0xcccd // #52429
movk w8, #0xcccc, lsl #16
umull x3, w3, w8
lsr x3, x3, #34
sub w7, w7, w3
cmp w6, #0x5f9
mov w3, #0xfffffff6 // #-10
mov w6, #0x2 // #2
csel w3, w3, w6, hi // hi = pmore
add w3, w3, w0
mov w0, #0x190 // #400
madd w0, w0, w5, w4
cmp w3, #0x1
cinc w0, w0, ls // ls = plast
cmp w2, #0x131
b.ls .Ltmp6  // b.plast
sub w2, w2, #0x132
.Ltmp2:
stp w2, wzr, [x1, #28]
sub w0, w0, #0x76c
str w0, [x1, #20]
stp w7, w3, [x1, #12]
mov x0, x1
ret
.Ltmp3:
add x4, x4, #0x15, lsl #12
add x4, x4, #0x180
add x3, x2, #0xaf, lsl #12
add x3, x3, #0xa6b
b .Ltmp0
.Ltmp4:
add w2, w2, #0x7
str w2, [x1, #24]
.Ltmp5:
sub x5, x3, #0x23, lsl #12
sub x5, x5, #0xab0
mov x0, #0x62ed // #25325
movk x0, #0xc8f8, lsl #16
movk x0, #0x6bc, lsl #32
movk x0, #0x396b, lsl #48
smulh x0, x5, x0
asr x0, x0, #15
sub x5, x0, x5, asr #63
b .Ltmp1
.Ltmp6:
tst x4, #0x3
b.ne .Ltmp7  // b.any
mov w5, #0x851f // #34079
movk w5, #0x51eb, lsl #16
umull x5, w4, w5
lsr x5, x5, #37
mov w6, #0x64 // #100
msub w5, w5, w6, w4
mov w6, #0x1 // #1
cbnz w5, .Ltmp8
.Ltmp7:
mov w5, #0x851f // #34079
movk w5, #0x51eb, lsl #16
umull x5, w4, w5
lsr x5, x5, #39
mov w6, #0x190 // #400
msub w4, w5, w6, w4
cmp w4, #0x0
cset w6, eq // eq = none
.Ltmp8:
add w2, w2, #0x3b
add w2, w2, w6
b .Ltmp2