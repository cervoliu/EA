swab:
sub sp, sp, #0x40
str x0, [sp, #56]
str x1, [sp, #48]
str x2, [sp, #40]
ldr x8, [sp, #56]
str x8, [sp, #32]
ldr x8, [sp, #48]
str x8, [sp, #24]
mov x8, #0x1 // #1
str x8, [sp, #16]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #16]
ldr x9, [sp, #40]
subs x8, x8, x9
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp3
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #32]
ldr x9, [sp, #16]
add x8, x8, x9
ldrb w8, [x8]
strb w8, [sp, #15]
ldr x8, [sp, #32]
ldr x9, [sp, #16]
subs x9, x9, #0x1
add x8, x8, x9
ldrb w8, [x8]
strb w8, [sp, #14]
ldrb w8, [sp, #15]
ldr x9, [sp, #24]
ldr x10, [sp, #16]
subs x10, x10, #0x1
add x9, x9, x10
strb w8, [x9]
ldrb w8, [sp, #14]
ldr x9, [sp, #24]
ldr x10, [sp, #16]
add x9, x9, x10
strb w8, [x9]
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #16]
add x8, x8, #0x2
str x8, [sp, #16]
b .Ltmp0
.Ltmp3:
ldr x8, [sp, #16]
ldr x9, [sp, #40]
subs x8, x8, x9
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp5
b .Ltmp4
.Ltmp4:
ldr x8, [sp, #24]
ldr x9, [sp, #16]
subs x9, x9, #0x1
add x8, x8, x9
strb wzr, [x8]
b .Ltmp5
.Ltmp5:
add sp, sp, #0x40
ret