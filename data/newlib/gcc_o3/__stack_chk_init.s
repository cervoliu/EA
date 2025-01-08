__stack_chk_init:
.Ltmp0:
adrp x0, .Ltmp0
ldr x1, [x0]
cbnz x1, .Ltmp1
mov w1, #0xff0a0000 // #-16121856
str w1, [x0]
.Ltmp1:
ret
