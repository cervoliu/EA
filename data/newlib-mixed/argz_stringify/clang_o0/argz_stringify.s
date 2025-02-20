argz_stringify:
sub sp, sp, #0x20
str x0, [sp, #24]
str x1, [sp, #16]
str w2, [sp, #12]
ldr x8, [sp, #16]
subs x8, x8, #0x1
cset w8, ls // ls = plast
tbnz w8, #0, .Ltmp7
b .Ltmp0
.Ltmp0:
str xzr, [sp]
b .Ltmp1
.Ltmp1:
ldr x8, [sp]
ldr x9, [sp, #16]
subs x9, x9, #0x1
subs x8, x8, x9
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp6
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #24]
ldr x9, [sp]
ldrb w8, [x8, x9]
subs w8, w8, #0x0
cset w8, ne // ne = any
tbnz w8, #0, .Ltmp4
b .Ltmp3
.Ltmp3:
ldr w8, [sp, #12]
ldr x9, [sp, #24]
ldr x10, [sp]
strb w8, [x9, x10]
b .Ltmp4
.Ltmp4:
b .Ltmp5
.Ltmp5:
ldr x8, [sp]
add x8, x8, #0x1
str x8, [sp]
b .Ltmp1
.Ltmp6:
b .Ltmp7
.Ltmp7:
add sp, sp, #0x20
ret