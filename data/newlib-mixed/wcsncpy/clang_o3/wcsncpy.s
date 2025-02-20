wcsncpy:
cbz x2, .Ltmp4
mov x9, x0
.Ltmp0:
ldr w10, [x1], #4
sub x8, x2, #0x1
str w10, [x9], #4
cbz w10, .Ltmp1
cmp x2, #0x1
mov x2, x8
b.ne .Ltmp0  // b.any
.Ltmp1:
cbz x8, .Ltmp4
cmp x8, #0x8
b.cc .Ltmp3  // b.lo, b.ul, b.last
and x10, x8, #0xfffffffffffffff8
and x11, x8, #0x7
movi v0.2d, #0x0
mov x13, x10
add x12, x9, x10, lsl #2
add x9, x9, #0x10
.Ltmp2:
stp q0, q0, [x9, #-16]
add x9, x9, #0x20
subs x13, x13, #0x8
b.ne .Ltmp2  // b.any
cmp x8, x10
mov x9, x12
mov x8, x11
b.eq .Ltmp4  // b.none
.Ltmp3:
subs x8, x8, #0x1
str wzr, [x9], #4
b.ne .Ltmp3  // b.any
.Ltmp4:
ret
