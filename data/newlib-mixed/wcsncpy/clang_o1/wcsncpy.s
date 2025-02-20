wcsncpy:
cbz x2, .Ltmp4
mov x8, x0
.Ltmp0:
ldr w10, [x1], #4
sub x9, x2, #0x1
str w10, [x8], #4
cbz w10, .Ltmp1
cmp x2, #0x1
mov x2, x9
b.ne .Ltmp0  // b.any
.Ltmp1:
cbz x9, .Ltmp3
.Ltmp2:
subs x9, x9, #0x1
str wzr, [x8], #4
b.ne .Ltmp2  // b.any
.Ltmp3:
ret
.Ltmp4:
mov x9, xzr
mov x8, x0
cbnz x9, .Ltmp2
b .Ltmp3