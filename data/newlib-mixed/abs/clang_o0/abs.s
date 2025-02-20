abs:
sub sp, sp, #0x10
str w0, [sp, #12]
ldr w8, [sp, #12]
subs w8, w8, #0x0
cset w8, ge // ge = tcont
tbnz w8, #0, .Ltmp1
b .Ltmp0
.Ltmp0:
ldr w9, [sp, #12]
mov w8, wzr
subs w8, w8, w9
str w8, [sp, #8]
b .Ltmp2
.Ltmp1:
ldr w8, [sp, #12]
str w8, [sp, #8]
b .Ltmp2
.Ltmp2:
ldr w0, [sp, #8]
add sp, sp, #0x10
ret