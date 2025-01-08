category:
.Ltmp0:
mov w1, #0x1ef // #495
movk w1, #0xe, lsl #16
cmp w0, w1
b.hi .Ltmp7  // b.pmore
mov w4, #0x0 // #0
mov w5, #0x8f9 // #2297
adrp x6, .Ltmp0
add x6, x6, #0x0
b .Ltmp3
.Ltmp1:
add w4, w1, #0x1
.Ltmp2:
cmp w5, w4
b.lt .Ltmp5  // b.tstop
.Ltmp3:
add w1, w4, w5
add w1, w1, w1, lsr #31
asr w1, w1, #1
sbfiz x2, x1, #1, #32
add x2, x2, w1, sxtw
lsl x7, x2, #1
add x2, x6, x2, lsl #1
ldr w3, [x6, x7]
lsr w3, w3, #8
ldrh w2, [x2, #4]
add w2, w2, w3
cmp w0, w2
b.hi .Ltmp1  // b.pmore
cmp w0, w3
b.cs .Ltmp4  // b.hs, b.nlast
sub w5, w1, #0x1
b .Ltmp2
.Ltmp4:
ldrb w0, [x6, x7]
b .Ltmp6
.Ltmp5:
mov w0, #0xffffffff // #-1
.Ltmp6:
ret
.Ltmp7:
mov w0, #0xffffffff // #-1
b .Ltmp6