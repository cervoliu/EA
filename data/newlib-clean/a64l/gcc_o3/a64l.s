a64l:
mov x6, x0
cbz x0, .Ltmp8
ldrb w1, [x0]
mov x0, #0x0 // #0
cbz w1, .Ltmp5
ldrb w0, [x6, #1]
add x3, x6, #0x1
cbnz w0, .Ltmp6
.Ltmp0:
cmp x3, x6
b.ls .Ltmp8  // b.plast
mov x5, #0x0 // #0
b .Ltmp3
.Ltmp1:
sub w2, w1, #0x30
sub w0, w1, #0x2e
and w2, w2, #0xff
cmp w1, #0x40
b.hi .Ltmp7  // b.pmore
sxtw x0, w0
cmp w1, #0x2f
b.eq .Ltmp2  // b.none
cmp w2, #0xa
csel x4, x0, xzr, cc // cc = lo, ul, last
.Ltmp2:
add x5, x4, x5, lsl #6
cmp x6, x3
b.eq .Ltmp4  // b.none
.Ltmp3:
ldrb w1, [x3, #-1]!
mov x4, #0x1 // #1
cmp w1, #0x5a
b.ls .Ltmp1  // b.plast
sub w0, w1, #0x61
sub w1, w1, #0x3b
and w0, w0, #0xff
cmp w0, #0x1a
sxtw x1, w1
csel x4, x1, xzr, cc // cc = lo, ul, last
add x5, x4, x5, lsl #6
cmp x6, x3
b.ne .Ltmp3  // b.any
.Ltmp4:
tst x5, #0x80000000
mov x0, #0xffffffff00000000 // #-4294967296
add x0, x5, x0
csel x0, x0, x5, ne // ne = any
.Ltmp5:
ret
.Ltmp6:
ldrb w0, [x6, #2]
add x3, x6, #0x2
cbz w0, .Ltmp0
ldrb w0, [x6, #3]
add x3, x6, #0x3
cbz w0, .Ltmp0
ldrb w0, [x6, #4]
add x3, x6, #0x4
cbz w0, .Ltmp0
ldrb w0, [x6, #5]
cmp w0, #0x0
cinc x3, x6, ne // ne = any
add x3, x3, #0x5
b .Ltmp0
.Ltmp7:
sub w1, w1, #0x35
sxtw x4, w1
b .Ltmp2
.Ltmp8:
mov x0, #0x0 // #0
ret