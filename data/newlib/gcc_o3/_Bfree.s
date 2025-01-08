_Bfree:
cbz x1, .Ltmp0
ldrsw x2, [x1, #8]
ldr x3, [x0, #104]
lsl x0, x2, #3
ldr x2, [x3, x0]
str x2, [x1]
str x1, [x3, x0]
.Ltmp0:
ret
