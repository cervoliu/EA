wcscpy:
ldr w2, [x1]
mov x3, x0
str wzr, [x0]
cbz w2, .Ltmp1
.Ltmp0:
str w2, [x3], #4
ldr w2, [x1, #4]!
cbnz w2, .Ltmp0
.Ltmp1:
str wzr, [x3]
ret