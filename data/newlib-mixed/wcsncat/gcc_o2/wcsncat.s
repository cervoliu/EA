wcsncat:
ldr w3, [x0]
cbz w3, .Ltmp4
mov x3, x0
.Ltmp0:
ldr w4, [x3, #4]!
cbnz w4, .Ltmp0
.Ltmp1:
ldr w4, [x1]
cmp x2, #0x0
ccmp w4, #0x0, #0x4, ne // ne = any
b.eq .Ltmp3  // b.none
.Ltmp2:
str w4, [x3], #4
sub x2, x2, #0x1
ldr w4, [x1, #4]!
cmp w4, #0x0
ccmp x2, #0x0, #0x4, ne // ne = any
b.ne .Ltmp2  // b.any
.Ltmp3:
str wzr, [x3]
ret
.Ltmp4:
mov x3, x0
b .Ltmp1