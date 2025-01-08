memcmp:
bti c
cmp x2, #0x10
b.cc .Ltmp5  // b.lo, b.ul, b.last
ldp x3, x5, [x0]
ldp x4, x6, [x1]
ccmp x3, x4, #0x0, ne // ne = any
ccmp x5, x6, #0x0, eq // eq = none
b.ne .Ltmp3  // b.any
add x7, x0, x2
add x8, x1, x2
cmp x2, #0x20
b.ls .Ltmp2  // b.plast
cmp x2, #0xa0
b.cs .Ltmp10  // b.hs, b.nlast
sub x2, x2, #0x20
nop
.Ltmp0:
ldp x3, x5, [x0, #16]
ldp x4, x6, [x1, #16]
cmp x3, x4
ccmp x5, x6, #0x0, eq // eq = none
b.ne .Ltmp3  // b.any
cmp x2, #0x10
b.ls .Ltmp2  // b.plast
ldp x3, x5, [x0, #32]
ldp x4, x6, [x1, #32]
cmp x3, x4
ccmp x5, x6, #0x0, eq // eq = none
b.ne .Ltmp3  // b.any
add x0, x0, #0x20
add x1, x1, #0x20
.Ltmp1:
subs x2, x2, #0x20
b.hi .Ltmp0  // b.pmore
.Ltmp2:
ldp x3, x5, [x7, #-16]
ldp x4, x6, [x8, #-16]
.Ltmp3:
cmp x3, x4
csel x3, x3, x5, ne // ne = any
csel x4, x4, x6, ne // ne = any
.Ltmp4:
rev x3, x3
rev x4, x4
cmp x3, x4
cset w0, ne // ne = any
cneg w0, w0, cc // cc = lo, ul, last
ret
nop
.Ltmp5:
add x7, x0, x2
add x8, x1, x2
tbz w2, #3, .Ltmp6
ldr x3, [x0]
ldr x4, [x1]
ldur x5, [x7, #-8]
ldur x6, [x8, #-8]
b .Ltmp3
.Ltmp6:
tbz w2, #2, .Ltmp7
ldr w3, [x0]
ldr w4, [x1]
ldur w5, [x7, #-4]
ldur w6, [x8, #-4]
b .Ltmp3
.Ltmp7:
tbz w2, #1, .Ltmp8
ldrh w3, [x0]
ldrh w4, [x1]
cmp w3, w4
b.ne .Ltmp4  // b.any
.Ltmp8:
mov w0, #0x0 // #0
tbz w2, #0, .Ltmp9
ldurb w3, [x7, #-1]
ldurb w4, [x8, #-1]
sub w0, w3, w4
.Ltmp9:
ret
.Ltmp10:
ldp x3, x5, [x0, #16]
ldp x4, x6, [x1, #16]
cmp x3, x4
ccmp x5, x6, #0x0, eq // eq = none
b.ne .Ltmp3  // b.any
and x6, x1, #0xf
sub x6, x6, #0x10
sub x1, x1, x6
add x2, x2, x6
sub x0, x0, x6
sub x2, x2, #0x50
.Ltmp11:
ldr q0, [x0, #16]
ldr q1, [x1, #16]
subs x2, x2, #0x40
ldr q2, [x0, #32]
ldr q3, [x1, #32]
eor v0.16b, v0.16b, v1.16b
eor v1.16b, v2.16b, v3.16b
ldr q2, [x0, #48]
ldr q3, [x1, #48]
umaxp v0.16b, v0.16b, v1.16b
ldr q4, [x0, #64]!
ldr q5, [x1, #64]!
eor v1.16b, v2.16b, v3.16b
eor v2.16b, v4.16b, v5.16b
umaxp v1.16b, v1.16b, v2.16b
umaxp v0.16b, v0.16b, v1.16b
umaxp v0.16b, v0.16b, v0.16b
fmov x6, d0
ccmp x6, #0x0, #0x0, hi // hi = pmore
b.eq .Ltmp11  // b.none
add x2, x2, #0x50
cbz x6, .Ltmp1
rev x6, x6
clz x6, x6
and x6, x6, #0xfffffffffffffff8
sub x6, x6, #0x30
ldr x3, [x0, x6]
ldr x4, [x1, x6]
rev x3, x3
rev x4, x4
mov w0, #0x1 // #1
cmp x3, x4
cneg w0, w0, cc // cc = lo, ul, last
ret