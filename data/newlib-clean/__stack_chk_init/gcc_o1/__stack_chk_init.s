__stack_chk_init:
.Ltmp0:
adrp x0, .Ltmp0
ldr x0, [x0]
cbnz x0, .Ltmp1
adrp x1, .Ltmp0
add x0, x1, #0x0
strb wzr, [x1]
strb wzr, [x0, #1]
mov w1, #0xa // #10
strb w1, [x0, #2]
mov w1, #0xffffffff // #-1
strb w1, [x0, #3]
.Ltmp1:
ret
