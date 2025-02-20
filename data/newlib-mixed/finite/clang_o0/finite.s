finite:
sub sp, sp, #0x20
str d0, [sp, #24]
b .Ltmp0
.Ltmp0:
ldr x8, [sp, #24]
str x8, [sp, #8]
ldr w8, [sp, #12]
str w8, [sp, #20]
b .Ltmp1
.Ltmp1:
ldr w8, [sp, #20]
and w8, w8, #0x7fffffff
mov w9, #0x7ff00000 // #2146435072
subs w8, w8, w9
lsr w0, w8, #31
add sp, sp, #0x20
ret