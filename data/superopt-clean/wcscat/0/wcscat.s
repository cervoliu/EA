wcscat:
sub x8, x0, #0x4
.Ltmp0:
ldr w9, [x8, #4]!
cbnz w9, .Ltmp0
ldr w9, [x1]
cbz w9, .Ltmp2
mov x10, xzr
add x11, x1, #0x4
.Ltmp1:
str w9, [x8, x10]
ldr w9, [x11, x10]
add x10, x10, #0x4
cbnz w9, .Ltmp1
add x8, x8, x10
.Ltmp2:
str wzr, [x8]
ret