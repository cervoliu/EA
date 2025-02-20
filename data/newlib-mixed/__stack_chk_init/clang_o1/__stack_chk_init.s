__stack_chk_init:
.Ltmp0:
adrp x8, .Ltmp0
ldr x9, [x8]
cbz x9, .Ltmp1
ret
.Ltmp1:
mov w9, #0xff0a0000 // #-16121856
str w9, [x8]
ret