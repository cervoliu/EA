__stack_chk_init:
.Ltmp0:
sub sp, sp, #0x10
adrp x8, .Ltmp0
adrp x9, .Ltmp0
add x9, x9, #0x0
str x9, [sp, #8]
ldr x8, [x8]
subs x8, x8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
b .Ltmp3
.Ltmp2:
ldr x9, [sp, #8]
adrp x8, .Ltmp0
strb wzr, [x8]
strb wzr, [x9, #1]
mov w8, #0xa // #10
strb w8, [x9, #2]
mov w8, #0xff // #255
strb w8, [x9, #3]
b .Ltmp3
.Ltmp3:
add sp, sp, #0x10
ret