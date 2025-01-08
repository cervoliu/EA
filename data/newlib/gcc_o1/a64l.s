a64l:
cbz x0, .Ltmp8
mov x2, x0
mov w1, #0x6 // #6
.Ltmp0:
ldrb w3, [x2]
cmp w3, #0x0
cinc x2, x2, ne // ne = any
subs w1, w1, #0x1
b.ne .Ltmp0  // b.any
cmp x2, x0
b.ls .Ltmp7  // b.plast
mov x4, #0x0 // #0
mov w5, #0x0 // #0
mov w6, #0x1 // #1
b .Ltmp3
.Ltmp1:
sub w3, w1, #0x61
and w3, w3, #0xff
sub w1, w1, #0x3b
cmp w3, #0x1a
csel w3, w1, w5, cc // cc = lo, ul, last
.Ltmp2:
sxtw x3, w3
add x4, x3, x4, lsl #6
cmp x0, x2
b.eq .Ltmp4  // b.none
.Ltmp3:
ldrb w1, [x2, #-1]!
cmp w1, #0x5a
b.hi .Ltmp1  // b.pmore
sub w3, w1, #0x35
cmp w1, #0x40
b.hi .Ltmp2  // b.pmore
mov w3, w6
cmp w1, #0x2f
b.eq .Ltmp2  // b.none
sub w3, w1, #0x30
and w3, w3, #0xff
sub w1, w1, #0x2e
cmp w3, #0xa
csel w3, w1, w5, cc // cc = lo, ul, last
b .Ltmp2
.Ltmp4:
mov x0, #0xffffffff00000000 // #-4294967296
add x0, x4, x0
tbnz w4, #31, .Ltmp6
.Ltmp5:
mov x0, x4
.Ltmp6:
ret
.Ltmp7:
mov x4, #0x0 // #0
b .Ltmp5
.Ltmp8:
mov x0, #0x0 // #0
b .Ltmp6