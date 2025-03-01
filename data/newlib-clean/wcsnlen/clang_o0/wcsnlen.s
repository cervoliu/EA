wcsnlen:
sub sp, sp, #0x20
str x0, [sp, #24]
str x1, [sp, #16]
ldr x8, [sp, #24]
str x8, [sp, #8]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #8]
ldr w8, [x8]
subs w8, w8, #0x0
cset w8, eq // eq = none
mov w9, #0x0 // #0
str w9, [sp, #4]
tbnz w8, #0, .Ltmp2
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #16]
subs x9, x8, #0x1
str x9, [sp, #16]
subs x8, x8, #0x0
cset w8, hi // hi = pmore
str w8, [sp, #4]
b .Ltmp2
.Ltmp2:
ldr w8, [sp, #4]
tbz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
ldr x8, [sp, #8]
add x8, x8, #0x4
str x8, [sp, #8]
b .Ltmp0
.Ltmp4:
ldr x8, [sp, #8]
ldr x9, [sp, #24]
subs x8, x8, x9
mov x9, #0x4 // #4
sdiv x0, x8, x9
add sp, sp, #0x20
ret