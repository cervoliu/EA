wcscpy:
ldr w9, [x1]
mov x8, x0
str wzr, [x0]
cbz w9, .Ltmp1
add x10, x1, #0x4
mov x8, x0
.Ltmp0:
str w9, [x8], #4
ldr w9, [x10], #4
cbnz w9, .Ltmp0
.Ltmp1:
str wzr, [x8]
ret