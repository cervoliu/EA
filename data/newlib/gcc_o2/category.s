category:
.Ltmp0:
mov w1, #0x1ef // #495
movk w1, #0xe, lsl #16
cmp w0, w1
b.hi .Ltmp4  // b.pmore
adrp x7, .Ltmp0
mov w6, #0x0 // #0
add x7, x7, #0x0
mov w5, #0x8f9 // #2297
mov w8, #0x6 // #6
b .Ltmp3
.Ltmp1:
add w6, w1, #0x1
.Ltmp2:
cmp w5, w6
b.lt .Ltmp4  // b.tstop
.Ltmp3:
add w1, w6, w5
add w1, w1, w1, lsr #31
asr w1, w1, #1
smull x4, w1, w8
add x3, x7, x4
ldr w2, [x7, x4]
ldrh w3, [x3, #4]
lsr w2, w2, #8
add w3, w3, w2
cmp w0, w3
b.hi .Ltmp1  // b.pmore
sub w5, w1, #0x1
cmp w0, w2
b.cc .Ltmp2  // b.lo, b.ul, b.last
ldrb w0, [x7, x4]
ret
.Ltmp4:
mov w0, #0xffffffff // #-1
ret