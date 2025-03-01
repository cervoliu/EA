__isnand:
sub sp, sp, #0x20
str d0, [sp, #24]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #24]
str x8, [sp, #8]
ldr w8, [sp, #12]
str w8, [sp, #20]
ldr w8, [sp, #8]
str w8, [sp, #16]
b .Ltmp1
.Ltmp1:
ldr w8, [sp, #20]
and w8, w8, #0x7fffffff
str w8, [sp, #20]
ldr w8, [sp, #16]
ldr w10, [sp, #16]
mov w9, wzr
subs w9, w9, w10
orr w9, w8, w9
ldr w8, [sp, #20]
orr w8, w8, w9, lsr #31
str w8, [sp, #20]
ldr w9, [sp, #20]
mov w8, #0x7ff00000 // #2146435072
subs w8, w8, w9
str w8, [sp, #20]
ldr w8, [sp, #20]
lsr w0, w8, #31
add sp, sp, #0x20
ret