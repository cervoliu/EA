wmemset:
cbz x2, .Ltmp4
cmp x2, #0x8
b.cs .Ltmp0  // b.hs, b.nlast
mov x9, xzr
mov x8, x0
b .Ltmp2
.Ltmp0:
and x9, x2, #0xfffffffffffffff8
add x10, x0, #0x10
mov x11, x9
dup v0.4s, w1
add x8, x0, x9, lsl #2
.Ltmp1:
stp q0, q0, [x10, #-16]
add x10, x10, #0x20
subs x11, x11, #0x8
b.ne .Ltmp1  // b.any
cmp x9, x2
b.eq .Ltmp4  // b.none
.Ltmp2:
sub x9, x2, x9
.Ltmp3:
subs x9, x9, #0x1
str w1, [x8], #4
b.ne .Ltmp3  // b.any
.Ltmp4:
ret
