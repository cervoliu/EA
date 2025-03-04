a64l:
cbz x0, .Ltmp6
mov x2, x0
mov w1, #0x6 // #6
.Ltmp0:
ldrb w3, [x2]
cmp w3, #0x0
cinc x2, x2, ne // ne = any
subs w1, w1, #0x1
b.ne .Ltmp0  // b.any
cmp x0, x2
b.cs .Ltmp6  // b.hs, b.nlast
mov x5, #0x0 // #0
b .Ltmp3
.Ltmp1:
sub w3, w1, #0x30
sub w6, w1, #0x2e
and w3, w3, #0xff
cmp w1, #0x40
b.hi .Ltmp5  // b.pmore
sxtw x6, w6
cmp w1, #0x2f
b.eq .Ltmp2  // b.none
cmp w3, #0xa
csel x4, x6, xzr, cc // cc = lo, ul, last
.Ltmp2:
add x5, x4, x5, lsl #6
cmp x0, x2
b.eq .Ltmp4  // b.none
.Ltmp3:
ldrb w1, [x2, #-1]!
mov x4, #0x1 // #1
cmp w1, #0x5a
b.ls .Ltmp1  // b.plast
sub w3, w1, #0x61
sub w1, w1, #0x3b
and w3, w3, #0xff
cmp w3, #0x1a
sxtw x1, w1
csel x4, x1, xzr, cc // cc = lo, ul, last
add x5, x4, x5, lsl #6
cmp x0, x2
b.ne .Ltmp3  // b.any
.Ltmp4:
tst x5, #0x80000000
mov x0, #0xffffffff00000000 // #-4294967296
add x0, x5, x0
csel x0, x0, x5, ne // ne = any
ret
.Ltmp5:
sub w1, w1, #0x35
sxtw x4, w1
b .Ltmp2
.Ltmp6:
mov x0, #0x0 // #0
ret