gmtime_r:
sub sp, sp, #0x60
str x0, [sp, #8]
str x1, [sp]
ldr x0, [sp, #8]
ldr x0, [x0]
str x0, [sp, #64]
ldr x0, [sp, #64]
mov x1, #0x2957 // #10583
movk x1, #0xce51, lsl #16
movk x1, #0xc8a0, lsl #32
movk x1, #0x1845, lsl #48
smulh x1, x0, x1
asr x1, x1, #13
asr x0, x0, #63
sub x1, x1, x0
mov x0, #0xfa6c // #64108
movk x0, #0xa, lsl #16
add x0, x1, x0
str x0, [sp, #88]
ldr x2, [sp, #64]
mov x0, #0x2957 // #10583
movk x0, #0xce51, lsl #16
movk x0, #0xc8a0, lsl #32
movk x0, #0x1845, lsl #48
smulh x0, x2, x0
asr x1, x0, #13
asr x0, x2, #63
sub x1, x1, x0
mov x0, x1
lsl x0, x0, #2
add x0, x0, x1
lsl x0, x0, #2
add x0, x0, x1
lsl x0, x0, #4
add x0, x0, x1
lsl x0, x0, #1
add x0, x0, x1
lsl x0, x0, #7
sub x0, x2, x0
str x0, [sp, #80]
ldr x0, [sp, #80]
cmp x0, #0x0
b.ge .Ltmp0  // b.tcont
ldr x1, [sp, #80]
mov x0, #0x5180 // #20864
movk x0, #0x1, lsl #16
add x0, x1, x0
str x0, [sp, #80]
ldr x0, [sp, #88]
sub x0, x0, #0x1
str x0, [sp, #88]
.Ltmp0:
ldr x0, [sp, #80]
mov x1, #0x7c05 // #31749
movk x1, #0x6af3, lsl #16
movk x1, #0x59e2, lsl #32
movk x1, #0x48d1, lsl #48
smulh x1, x0, x1
asr x1, x1, #10
asr x0, x0, #63
sub x0, x1, x0
mov w1, w0
ldr x0, [sp]
str w1, [x0, #8]
ldr x0, [sp, #80]
mov x1, #0x7c05 // #31749
movk x1, #0x6af3, lsl #16
movk x1, #0x59e2, lsl #32
movk x1, #0x48d1, lsl #48
smulh x1, x0, x1
asr x2, x1, #10
asr x1, x0, #63
sub x2, x2, x1
mov x1, #0xe10 // #3600
mul x1, x2, x1
sub x0, x0, x1
str x0, [sp, #80]
ldr x0, [sp, #80]
mov x1, #0x8888888888888888 // #-8608480567731124088
movk x1, #0x8889
smulh x1, x0, x1
add x1, x1, x0
asr x1, x1, #5
asr x0, x0, #63
sub x0, x1, x0
mov w1, w0
ldr x0, [sp]
str w1, [x0, #4]
ldr x1, [sp, #80]
mov x0, #0x8888888888888888 // #-8608480567731124088
movk x0, #0x8889
smulh x0, x1, x0
add x0, x0, x1
asr x2, x0, #5
asr x0, x1, #63
sub x2, x2, x0
mov x0, x2
lsl x0, x0, #4
sub x0, x0, x2
lsl x0, x0, #2
sub x2, x1, x0
mov w1, w2
ldr x0, [sp]
str w1, [x0]
ldr x0, [sp, #88]
add x1, x0, #0x3
mov x0, #0x4925 // #18725
movk x0, #0x2492, lsl #16
movk x0, #0x9249, lsl #32
movk x0, #0x4924, lsl #48
smulh x0, x1, x0
asr x2, x0, #1
asr x0, x1, #63
sub x2, x2, x0
mov x0, x2
lsl x0, x0, #3
sub x0, x0, x2
sub x2, x1, x0
mov w0, w2
str w0, [sp, #76]
ldr w0, [sp, #76]
cmp w0, #0x0
b.ge .Ltmp1  // b.tcont
ldr w0, [sp, #76]
add w0, w0, #0x7
str w0, [sp, #76]
.Ltmp1:
ldr x0, [sp]
ldr w1, [sp, #76]
str w1, [x0, #24]
ldr x0, [sp, #88]
cmp x0, #0x0
b.ge .Ltmp2  // b.tcont
ldr x1, [sp, #88]
mov x0, #0xffffffffffffc550 // #-15024
movk x0, #0xfffd, lsl #16
add x0, x1, x0
mov x1, #0x62ed // #25325
movk x1, #0xc8f8, lsl #16
movk x1, #0x6bc, lsl #32
movk x1, #0x396b, lsl #48
smulh x1, x0, x1
asr x1, x1, #15
asr x0, x0, #63
sub x0, x1, x0
b .Ltmp3
.Ltmp2:
ldr x0, [sp, #88]
mov x1, #0x62ed // #25325
movk x1, #0xc8f8, lsl #16
movk x1, #0x6bc, lsl #32
movk x1, #0x396b, lsl #48
smulh x1, x0, x1
asr x1, x1, #15
asr x0, x0, #63
sub x0, x1, x0
.Ltmp3:
str w0, [sp, #60]
ldrsw x1, [sp, #60]
mov x0, #0xffffffffffffc54f // #-15025
movk x0, #0xfffd, lsl #16
mul x1, x1, x0
ldr x0, [sp, #88]
add x0, x1, x0
str x0, [sp, #48]
ldr x0, [sp, #48]
lsr x1, x0, #2
mov x0, #0x33e7 // #13287
movk x0, #0x2ce, lsl #16
movk x0, #0x3e6c, lsl #32
movk x0, #0x2ce3, lsl #48
umulh x0, x1, x0
lsr x0, x0, #6
ldr x1, [sp, #48]
sub x1, x1, x0
ldr x2, [sp, #48]
mov x0, #0x5ac9 // #23241
movk x0, #0xe, lsl #16
movk x0, #0x81fa, lsl #32
movk x0, #0xe5ac, lsl #48
umulh x0, x2, x0
lsr x0, x0, #15
add x1, x1, x0
ldr x2, [sp, #48]
mov x0, #0x5ac9 // #23241
movk x0, #0xe, lsl #16
movk x0, #0x81fa, lsl #32
movk x0, #0xe5ac, lsl #48
umulh x0, x2, x0
lsr x0, x0, #17
sub x1, x1, x0
mov x0, #0x9f37 // #40759
movk x0, #0x1671, lsl #16
movk x0, #0xf360, lsl #32
movk x0, #0x6719, lsl #48
umulh x0, x1, x0
sub x1, x1, x0
lsr x1, x1, #1
add x0, x0, x1
lsr x0, x0, #8
str w0, [sp, #44]
ldr x0, [sp, #48]
mov w3, w0
ldr w1, [sp, #44]
mov w0, #0x851f // #34079
movk w0, #0x51eb, lsl #16
umull x0, w1, w0
lsr x0, x0, #32
lsr w1, w0, #5
ldr w2, [sp, #44]
mov w0, #0x16d // #365
mul w2, w2, w0
ldr w0, [sp, #44]
lsr w0, w0, #2
add w0, w2, w0
sub w0, w1, w0
add w0, w3, w0
str w0, [sp, #40]
ldr w1, [sp, #40]
mov w0, w1
lsl w0, w0, #2
add w0, w0, w1
add w1, w0, #0x2
mov w0, #0x80d7 // #32983
movk w0, #0xd62b, lsl #16
umull x0, w1, w0
lsr x0, x0, #32
lsr w0, w0, #7
str w0, [sp, #36]
ldr w1, [sp, #36]
mov w0, w1
lsl w0, w0, #3
add w0, w0, w1
lsl w1, w0, #4
add w0, w0, w1
add w1, w0, #0x2
mov w0, #0xcccd // #52429
movk w0, #0xcccc, lsl #16
umull x0, w1, w0
lsr x0, x0, #32
lsr w0, w0, #2
ldr w1, [sp, #40]
sub w0, w1, w0
add w0, w0, #0x1
str w0, [sp, #32]
ldr w0, [sp, #36]
cmp w0, #0x9
b.hi .Ltmp4  // b.pmore
mov w0, #0x2 // #2
b .Ltmp5
.Ltmp4:
mov w0, #0xfffffff6 // #-10
.Ltmp5:
ldr w1, [sp, #36]
add w0, w1, w0
str w0, [sp, #36]
ldr w1, [sp, #60]
mov w0, #0x190 // #400
mul w0, w1, w0
mov w1, w0
ldr w0, [sp, #44]
add w0, w1, w0
ldr w1, [sp, #36]
cmp w1, #0x1
cset w1, ls // ls = plast
and w1, w1, #0xff
add w0, w0, w1
str w0, [sp, #28]
ldr w0, [sp, #40]
cmp w0, #0x131
b.ls .Ltmp6  // b.plast
ldr w0, [sp, #40]
sub w0, w0, #0x132
mov w1, w0
b .Ltmp11
.Ltmp6:
ldr w0, [sp, #44]
and w0, w0, #0x3
cmp w0, #0x0
b.ne .Ltmp7  // b.any
ldr w1, [sp, #44]
mov w0, #0x851f // #34079
movk w0, #0x51eb, lsl #16
umull x0, w1, w0
lsr x0, x0, #32
lsr w0, w0, #5
mov w2, #0x64 // #100
mul w0, w0, w2
sub w0, w1, w0
cmp w0, #0x0
b.ne .Ltmp8  // b.any
.Ltmp7:
ldr w1, [sp, #44]
mov w0, #0x851f // #34079
movk w0, #0x51eb, lsl #16
umull x0, w1, w0
lsr x0, x0, #32
lsr w0, w0, #7
mov w2, #0x190 // #400
mul w0, w0, w2
sub w0, w1, w0
cmp w0, #0x0
b.ne .Ltmp9  // b.any
.Ltmp8:
mov w0, #0x1 // #1
b .Ltmp10
.Ltmp9:
mov w0, #0x0 // #0
.Ltmp10:
mov w1, w0
ldr w0, [sp, #40]
add w0, w1, w0
add w0, w0, #0x3b
mov w1, w0
.Ltmp11:
ldr x0, [sp]
str w1, [x0, #28]
ldr w0, [sp, #28]
sub w1, w0, #0x76c
ldr x0, [sp]
str w1, [x0, #20]
ldr w1, [sp, #36]
ldr x0, [sp]
str w1, [x0, #16]
ldr w1, [sp, #32]
ldr x0, [sp]
str w1, [x0, #12]
ldr x0, [sp]
str wzr, [x0, #32]
ldr x0, [sp]
add sp, sp, #0x60
ret