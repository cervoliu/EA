wmemset:
fmov s30, w1
cbz x2, .Ltmp2
sub x1, x2, #0x1
cmp x1, #0x2
b.ls .Ltmp3  // b.plast
dup v31.4s, v30.s[0]
lsr x4, x2, #2
mov x1, #0x0 // #0
.Ltmp0:
lsl x3, x1, #4
add x1, x1, #0x1
str q31, [x0, x3]
cmp x4, x1
b.ne .Ltmp0  // b.any
tst x2, #0x3
b.eq .Ltmp2  // b.none
and x1, x2, #0xfffffffffffffffc
add x4, x0, x1, lsl #2
.Ltmp1:
add x3, x1, #0x1
str s30, [x4]
cmp x2, x3
b.ls .Ltmp2  // b.plast
add x1, x1, #0x2
str s30, [x4, #4]
cmp x2, x1
b.ls .Ltmp2  // b.plast
str s30, [x4, #8]
.Ltmp2:
ret
.Ltmp3:
mov x4, x0
mov x1, #0x0 // #0
b .Ltmp1