wcpncpy:
b .Ltmp1
.Ltmp0:
ldr w3, [x1], #4
sub x5, x2, #0x1
str w3, [x0], #4
cbz w3, .Ltmp3
mov x2, x5
.Ltmp1:
mov x4, x0
cbnz x2, .Ltmp0
mov x0, x4
.Ltmp2:
ret
.Ltmp3:
sub x2, x2, #0x2
cbz x5, .Ltmp7
cmp x2, #0x2
b.ls .Ltmp8  // b.plast
movi v31.4s, #0x0
lsr x6, x5, #2
mov x1, #0x0 // #0
.Ltmp4:
lsl x3, x1, #4
add x1, x1, #0x1
str q31, [x0, x3]
cmp x6, x1
b.ne .Ltmp4  // b.any
and x1, x5, #0xfffffffffffffffc
sub x3, x2, x1
add x1, x0, x1, lsl #2
tst x5, #0x3
b.eq .Ltmp6  // b.none
.Ltmp5:
str wzr, [x1]
cbz x3, .Ltmp6
str wzr, [x1, #4]
cmp x3, #0x1
b.eq .Ltmp6  // b.none
str wzr, [x1, #8]
.Ltmp6:
add x1, x0, x2, lsl #2
add x0, x1, #0x4
.Ltmp7:
cbz x4, .Ltmp2
mov x0, x4
b .Ltmp2
.Ltmp8:
mov x3, x2
mov x1, x0
b .Ltmp5