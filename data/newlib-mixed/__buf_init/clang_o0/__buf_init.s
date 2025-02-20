__buf_init:
sub sp, sp, #0x20
str x0, [sp, #24]
str w1, [sp, #20]
ldr x8, [sp, #24]
add x8, x8, #0x258
str x8, [sp, #8]
ldr w8, [sp, #20]
ldr x9, [sp, #24]
ldr w9, [x9, #12]
add w8, w8, w9
subs w8, w8, #0x1
ldr x9, [sp, #24]
ldr w9, [x9, #16]
asr w8, w8, w9
str w8, [sp, #4]
ldr w8, [sp, #4]
subs w8, w8, #0x6
cset w8, le
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #4]
str w8, [sp]
b .Ltmp2
.Ltmp1:
mov w8, #0x6 // #6
str w8, [sp]
b .Ltmp2
.Ltmp2:
ldr w8, [sp]
str w8, [sp, #4]
ldr w8, [sp, #4]
ldr x9, [sp, #24]
str w8, [x9, #596]
ldr x8, [sp, #8]
ldr x9, [sp, #8]
str x8, [x9, #8]
ldr x8, [sp, #8]
ldr x9, [sp, #8]
str x8, [x9]
add sp, sp, #0x20
ret