__stack_chk_init:
.Ltmp0:
adrp x0, .Ltmp0
add x0, x0, #0x0
ldr x0, [x0]
cmp x0, #0x0
b.ne .Ltmp1  // b.any
adrp x0, .Ltmp0
add x0, x0, #0x0
strb wzr, [x0]
adrp x0, .Ltmp0
add x0, x0, #0x0
strb wzr, [x0]
adrp x0, .Ltmp0
add x0, x0, #0x0
mov w1, #0xa // #10
strb w1, [x0]
adrp x0, .Ltmp0
add x0, x0, #0x0
mov w1, #0xffffffff // #-1
strb w1, [x0]
b .Ltmp2
.Ltmp1:
nop
.Ltmp2:
ret
