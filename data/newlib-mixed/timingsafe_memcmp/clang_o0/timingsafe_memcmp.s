timingsafe_memcmp:
sub sp, sp, #0x50
str x0, [sp, #72]
str x1, [sp, #64]
str x2, [sp, #56]
ldr x8, [sp, #72]
str x8, [sp, #48]
ldr x8, [sp, #64]
str x8, [sp, #40]
str wzr, [sp, #28]
str wzr, [sp, #24]
str xzr, [sp, #32]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #32]
ldr x9, [sp, #56]
subs x8, x8, x9
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp3
b .Ltmp1
.Ltmp1:
ldr x8, [sp, #48]
ldr x9, [sp, #32]
ldrb w8, [x8, x9]
ldr x9, [sp, #40]
ldr x10, [sp, #32]
ldrb w9, [x9, x10]
subs w8, w8, w9
asr w8, w8, #8
str w8, [sp, #20]
ldr x8, [sp, #40]
ldr x9, [sp, #32]
ldrb w8, [x8, x9]
ldr x9, [sp, #48]
ldr x10, [sp, #32]
ldrb w9, [x9, x10]
subs w8, w8, w9
asr w8, w8, #8
str w8, [sp, #16]
ldr w8, [sp, #20]
ldr w9, [sp, #16]
subs w8, w8, w9
str w8, [sp, #12]
ldr w8, [sp, #12]
ldr w9, [sp, #24]
bic w9, w8, w9
ldr w8, [sp, #28]
orr w8, w8, w9
str w8, [sp, #28]
ldr w8, [sp, #20]
ldr w9, [sp, #16]
orr w9, w8, w9
ldr w8, [sp, #24]
orr w8, w8, w9
str w8, [sp, #24]
b .Ltmp2
.Ltmp2:
ldr x8, [sp, #32]
add x8, x8, #0x1
str x8, [sp, #32]
b .Ltmp0
.Ltmp3:
ldr w0, [sp, #28]
add sp, sp, #0x50
ret