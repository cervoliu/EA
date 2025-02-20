wcsncpy:
mov x3, x0
cbz x2, .Ltmp1
.Ltmp0:
ldr w4, [x1], #4
sub x5, x2, #0x1
str w4, [x3], #4
cbz w4, .Ltmp2
mov x2, x5
cbnz x2, .Ltmp0
.Ltmp1:
ret
.Ltmp2:
sub x2, x2, #0x2
cbz x5, .Ltmp1
cmp x2, #0x2
b.ls .Ltmp4  // b.plast
movi v31.4s, #0x0
lsr x6, x5, #2
mov x1, #0x0 // #0
.Ltmp3:
lsl x4, x1, #4
add x1, x1, #0x1
str q31, [x3, x4]
cmp x6, x1
b.ne .Ltmp3  // b.any
and x1, x5, #0xfffffffffffffffc
sub x2, x2, x1
add x3, x3, x1, lsl #2
tst x5, #0x3
b.eq .Ltmp1  // b.none
.Ltmp4:
str wzr, [x3]
cbz x2, .Ltmp1
str wzr, [x3, #4]
cmp x2, #0x1
b.eq .Ltmp1  // b.none
str wzr, [x3, #8]
ret