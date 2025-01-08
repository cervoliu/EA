wcsncpy:
mov x3, x0
.Ltmp0:
cbz x2, .Ltmp2
sub x2, x2, #0x1
ldr w4, [x1], #4
str w4, [x3], #4
cbnz w4, .Ltmp0
mov x1, #0x0 // #0
cbz x2, .Ltmp2
.Ltmp1:
str wzr, [x3, x1, lsl #2]
add x1, x1, #0x1
cmp x2, x1
b.ne .Ltmp1  // b.any
.Ltmp2:
ret
