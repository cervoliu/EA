mempcpy:
cmp x2, #0x20
b.cc .Ltmp3  // b.lo, b.ul, b.last
orr w8, w1, w0
tst x8, #0x7
b.ne .Ltmp3  // b.any
cmp x2, #0x20
b.cc .Ltmp1  // b.lo, b.ul, b.last
.Ltmp0:
ldr x8, [x1]
add x9, x0, #0x20
sub x2, x2, #0x20
cmp x2, #0x1f
str x8, [x0]
ldr x8, [x1, #8]
str x8, [x0, #8]
ldr x8, [x1, #16]
str x8, [x0, #16]
add x8, x1, #0x20
ldr x10, [x1, #24]
mov x1, x8
str x10, [x0, #24]
mov x0, x9
b.hi .Ltmp0  // b.pmore
mov x0, x9
mov x1, x8
.Ltmp1:
cmp x2, #0x8
b.cc .Ltmp3  // b.lo, b.ul, b.last
.Ltmp2:
ldr x8, [x1], #8
sub x2, x2, #0x8
cmp x2, #0x7
str x8, [x0], #8
b.hi .Ltmp2  // b.pmore
.Ltmp3:
cbz x2, .Ltmp5
.Ltmp4:
ldrb w8, [x1], #1
subs x2, x2, #0x1
strb w8, [x0], #1
b.ne .Ltmp4  // b.any
.Ltmp5:
ret
