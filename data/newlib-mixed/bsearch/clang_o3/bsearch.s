bsearch:
stp x29, x30, [sp, #-80]!
stp x26, x25, [sp, #16]
stp x24, x23, [sp, #32]
stp x22, x21, [sp, #48]
stp x20, x19, [sp, #64]
mov x29, sp
mov x24, xzr
cbz x2, .Ltmp3
mov x20, x3
cbz x3, .Ltmp3
mov x19, x4
mov x23, x2
mov x21, x1
mov x22, x0
mov x25, xzr
b .Ltmp1
.Ltmp0:
mov x23, x26
cmp x25, x26
b.cs .Ltmp2  // b.hs, b.nlast
.Ltmp1:
add x8, x25, x23
mov x0, x22
lsr x26, x8, #1
madd x24, x26, x20, x21
mov x1, x24
blr x19
tbnz w0, #31, .Ltmp0
cbz w0, .Ltmp3
add x25, x26, #0x1
cmp x25, x23
b.cc .Ltmp1  // b.lo, b.ul, b.last
.Ltmp2:
mov x24, xzr
.Ltmp3:
mov x0, x24
ldp x20, x19, [sp, #64]
ldp x22, x21, [sp, #48]
ldp x24, x23, [sp, #32]
ldp x26, x25, [sp, #16]
ldp x29, x30, [sp], #80
ret