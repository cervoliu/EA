memcpy:
bti c
add x4, x1, x2
add x5, x0, x2
cmp x2, #0x80
b.hi .Ltmp7  // b.pmore
cmp x2, #0x20
b.hi .Ltmp4  // b.pmore
cmp x2, #0x10
b.cc .Ltmp0  // b.lo, b.ul, b.last
ldp x6, x7, [x1]
ldp x12, x13, [x4, #-16]
stp x6, x7, [x0]
stp x12, x13, [x5, #-16]
ret
.Ltmp0:
tbz w2, #3, .Ltmp1
ldr x6, [x1]
ldur x7, [x4, #-8]
str x6, [x0]
stur x7, [x5, #-8]
ret
.Ltmp1:
tbz w2, #2, .Ltmp2
ldr w6, [x1]
ldur w8, [x4, #-4]
str w6, [x0]
stur w8, [x5, #-4]
ret
.Ltmp2:
cbz x2, .Ltmp3
lsr x14, x2, #1
ldrb w6, [x1]
ldurb w10, [x4, #-1]
ldrb w8, [x1, x14]
strb w6, [x0]
strb w8, [x0, x14]
sturb w10, [x5, #-1]
.Ltmp3:
ret
nop
.Ltmp4:
ldp x6, x7, [x1]
ldp x8, x9, [x1, #16]
ldp x10, x11, [x4, #-32]
ldp x12, x13, [x4, #-16]
cmp x2, #0x40
b.hi .Ltmp5  // b.pmore
stp x6, x7, [x0]
stp x8, x9, [x0, #16]
stp x10, x11, [x5, #-32]
stp x12, x13, [x5, #-16]
ret
nop
.Ltmp5:
ldp x14, x15, [x1, #32]
ldp x16, x17, [x1, #48]
cmp x2, #0x60
b.ls .Ltmp6  // b.plast
ldp x2, x3, [x4, #-64]
ldp x1, x4, [x4, #-48]
stp x2, x3, [x5, #-64]
stp x1, x4, [x5, #-48]
.Ltmp6:
stp x6, x7, [x0]
stp x8, x9, [x0, #16]
stp x14, x15, [x0, #32]
stp x16, x17, [x0, #48]
stp x10, x11, [x5, #-32]
stp x12, x13, [x5, #-16]
ret
nop
.Ltmp7:
sub x14, x0, x1
cbz x14, .Ltmp3
cmp x14, x2
b.cc .Ltmp10  // b.lo, b.ul, b.last
ldp x12, x13, [x1]
and x14, x0, #0xf
and x3, x0, #0xfffffffffffffff0
sub x1, x1, x14
add x2, x2, x14
ldp x6, x7, [x1, #16]
stp x12, x13, [x0]
ldp x8, x9, [x1, #32]
ldp x10, x11, [x1, #48]
ldp x12, x13, [x1, #64]!
subs x2, x2, #0x90
b.ls .Ltmp9  // b.plast
.Ltmp8:
stp x6, x7, [x3, #16]
ldp x6, x7, [x1, #16]
stp x8, x9, [x3, #32]
ldp x8, x9, [x1, #32]
stp x10, x11, [x3, #48]
ldp x10, x11, [x1, #48]
stp x12, x13, [x3, #64]!
ldp x12, x13, [x1, #64]!
subs x2, x2, #0x40
b.hi .Ltmp8  // b.pmore
.Ltmp9:
ldp x14, x15, [x4, #-64]
stp x6, x7, [x3, #16]
ldp x6, x7, [x4, #-48]
stp x8, x9, [x3, #32]
ldp x8, x9, [x4, #-32]
stp x10, x11, [x3, #48]
ldp x10, x11, [x4, #-16]
stp x12, x13, [x3, #64]
stp x14, x15, [x5, #-64]
stp x6, x7, [x5, #-48]
stp x8, x9, [x5, #-32]
stp x10, x11, [x5, #-16]
ret
nop
.Ltmp10:
ldp x12, x13, [x4, #-16]
and x14, x5, #0xf
sub x4, x4, x14
sub x2, x2, x14
ldp x6, x7, [x4, #-16]
stp x12, x13, [x5, #-16]
ldp x8, x9, [x4, #-32]
ldp x10, x11, [x4, #-48]
ldp x12, x13, [x4, #-64]!
sub x5, x5, x14
subs x2, x2, #0x80
b.ls .Ltmp12  // b.plast
.Ltmp11:
stp x6, x7, [x5, #-16]
ldp x6, x7, [x4, #-16]
stp x8, x9, [x5, #-32]
ldp x8, x9, [x4, #-32]
stp x10, x11, [x5, #-48]
ldp x10, x11, [x4, #-48]
stp x12, x13, [x5, #-64]!
ldp x12, x13, [x4, #-64]!
subs x2, x2, #0x40
b.hi .Ltmp11  // b.pmore
.Ltmp12:
ldp x2, x3, [x1, #48]
stp x6, x7, [x5, #-16]
ldp x6, x7, [x1, #32]
stp x8, x9, [x5, #-32]
ldp x8, x9, [x1, #16]
stp x10, x11, [x5, #-48]
ldp x10, x11, [x1]
stp x12, x13, [x5, #-64]
stp x2, x3, [x0, #48]
stp x6, x7, [x0, #32]
stp x8, x9, [x0, #16]
stp x10, x11, [x0]
ret