memset:
bti c
dup v0.16b, w1
add x4, x0, x2
cmp x2, #0x60
b.hi .Ltmp6  // b.pmore
cmp x2, #0x10
b.cs .Ltmp3  // b.hs, b.nlast
mov x1, v0.d[0]
tbz w2, #3, .Ltmp0
str x1, [x0]
stur x1, [x4, #-8]
ret
.Ltmp0:
tbz w2, #2, .Ltmp1
str w1, [x0]
stur w1, [x4, #-4]
ret
.Ltmp1:
cbz x2, .Ltmp2
strb w1, [x0]
tbz w2, #1, .Ltmp2
sturh w1, [x4, #-2]
.Ltmp2:
ret
.Ltmp3:
str q0, [x0]
tbnz w2, #6, .Ltmp5
stur q0, [x4, #-16]
tbz w2, #5, .Ltmp4
str q0, [x0, #16]
stur q0, [x4, #-32]
.Ltmp4:
ret
.Ltmp5:
str q0, [x0, #16]
stp q0, q0, [x0, #32]
stp q0, q0, [x4, #-32]
ret
.Ltmp6:
and w1, w1, #0xff
and x3, x0, #0xfffffffffffffff0
str q0, [x0]
cmp x2, #0xa0
ccmp w1, #0x0, #0x0, cs // cs = hs, nlast
b.ne .Ltmp8  // b.any
mrs x5, dczid_el0
and x5, x5, #0x1f
cmp x5, #0x4
b.ne .Ltmp8  // b.any
str q0, [x3, #16]
stp q0, q0, [x3, #32]
and x3, x3, #0xffffffffffffffc0
sub x2, x4, x3
sub x2, x2, #0x80
nop
.Ltmp7:
add x3, x3, #0x40
dc zva, x3
subs x2, x2, #0x40
b.hi .Ltmp7  // b.pmore
stp q0, q0, [x4, #-64]
stp q0, q0, [x4, #-32]
ret
.Ltmp8:
sub x2, x4, x3
sub x3, x3, #0x10
sub x2, x2, #0x50
.Ltmp9:
stp q0, q0, [x3, #32]
stp q0, q0, [x3, #64]!
subs x2, x2, #0x40
b.hi .Ltmp9  // b.pmore
stp q0, q0, [x4, #-64]
stp q0, q0, [x4, #-32]
ret