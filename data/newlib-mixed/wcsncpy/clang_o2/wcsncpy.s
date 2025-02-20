wcsncpy:
cbz x2, .Ltmp3
mov x9, xzr
.Ltmp0:
ldr w8, [x1, x9]
str w8, [x0, x9]
add x9, x9, #0x4
cmp w8, #0x0
ccmp x2, #0x1, #0x4, ne // ne = any
sub x2, x2, #0x1
b.ne .Ltmp0  // b.any
cbz x2, .Ltmp3
add x8, x0, x9
cmp x2, #0x8
b.cc .Ltmp2  // b.lo, b.ul, b.last
lsr x12, x2, #3
add x11, x8, #0x10
movi v0.2d, #0x0
and x10, x2, #0xfffffffffffffff8
add x8, x0, x12, lsl #5
lsl x12, x12, #3
add x8, x8, x9
and x9, x2, #0x7
.Ltmp1:
stp q0, q0, [x11, #-16]
add x11, x11, #0x20
subs x12, x12, #0x8
b.ne .Ltmp1  // b.any
cmp x2, x10
mov x2, x9
b.eq .Ltmp3  // b.none
.Ltmp2:
subs x2, x2, #0x1
str wzr, [x8], #4
b.ne .Ltmp2  // b.any
.Ltmp3:
ret
