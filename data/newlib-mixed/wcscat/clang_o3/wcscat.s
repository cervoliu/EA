wcscat:
sub x8, x0, #0x4
.Ltmp0:
ldr w9, [x8, #4]!
cbnz w9, .Ltmp0
ldr w9, [x1]
cbz w9, .Ltmp2
add x10, x1, #0x4
.Ltmp1:
str w9, [x8], #4
ldr w9, [x10], #4
cbnz w9, .Ltmp1
.Ltmp2:
str wzr, [x8]
ret