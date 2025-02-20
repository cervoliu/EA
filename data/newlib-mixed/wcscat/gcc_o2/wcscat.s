wcscat:
ldr w2, [x0]
cbz w2, .Ltmp4
mov x2, x0
.Ltmp0:
ldr w3, [x2, #4]!
cbnz w3, .Ltmp0
.Ltmp1:
ldr w3, [x1]
cbz w3, .Ltmp3
nop
.Ltmp2:
str w3, [x2], #4
ldr w3, [x1, #4]!
cbnz w3, .Ltmp2
.Ltmp3:
str wzr, [x2]
ret
.Ltmp4:
mov x2, x0
b .Ltmp1