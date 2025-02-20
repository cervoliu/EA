__ascii_wctomb:
sub sp, sp, #0x30
str x0, [sp, #32]
str x1, [sp, #24]
str w2, [sp, #20]
str x3, [sp, #8]
ldr w8, [sp, #20]
str w8, [sp, #4]
ldr x8, [sp, #24]
subs x8, x8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
str wzr, [sp, #44]
b .Ltmp4
.Ltmp1:
ldrsw x8, [sp, #4]
subs x8, x8, #0x100
cset w8, cc // cc = lo, ul, last
tbnz w8, #0, .Ltmp3
b .Ltmp2
.Ltmp2:
ldr x9, [sp, #32]
mov w8, #0x8a // #138
str w8, [x9]
mov w8, #0xffffffff // #-1
str w8, [sp, #44]
b .Ltmp4
.Ltmp3:
ldr w8, [sp, #4]
ldr x9, [sp, #24]
strb w8, [x9]
mov w8, #0x1 // #1
str w8, [sp, #44]
b .Ltmp4
.Ltmp4:
ldr w0, [sp, #44]
add sp, sp, #0x30
ret