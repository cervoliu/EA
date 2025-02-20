_Bfree:
cbz x1, .Ltmp0
ldrsw x2, [x1, #8]
lsl x2, x2, #3
ldr x3, [x0, #104]
ldr x3, [x3, x2]
str x3, [x1]
ldr x0, [x0, #104]
str x1, [x0, x2]
.Ltmp0:
ret
