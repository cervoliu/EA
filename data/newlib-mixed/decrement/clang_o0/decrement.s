decrement:
sub sp, sp, #0x20
str x0, [sp, #24]
ldr x8, [sp, #24]
add x8, x8, #0x18
str x8, [sp, #16]
ldr x8, [sp, #16]
ldr x9, [sp, #24]
ldrsw x9, [x9, #20]
add x8, x8, x9, lsl #2
str x8, [sp, #8]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #16]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
ldr x9, [sp, #16]
ldr w8, [x9]
subs w8, w8, #0x1
str w8, [x9]
b .Ltmp4
.Ltmp2:
ldr x9, [sp, #16]
add x8, x9, #0x4
str x8, [sp, #16]
mov w8, #0xffffffff // #-1
str w8, [x9]
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #16]
ldr x9, [sp, #8]
subs x8, x8, x9
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp0
b .Ltmp4
.Ltmp4:
mov w0, #0x10 // #16
add sp, sp, #0x20
ret