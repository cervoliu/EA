_Bfree:
sub sp, sp, #0x10
str x0, [sp, #8]
str x1, [sp]
ldr x0, [sp]
cmp x0, #0x0
b.eq .Ltmp0  // b.none
ldr x0, [sp, #8]
ldr x1, [x0, #104]
ldr x0, [sp]
ldr w0, [x0, #8]
sxtw x0, w0
lsl x0, x0, #3
add x0, x1, x0
ldr x1, [x0]
ldr x0, [sp]
str x1, [x0]
ldr x0, [sp, #8]
ldr x1, [x0, #104]
ldr x0, [sp]
ldr w0, [x0, #8]
sxtw x0, w0
lsl x0, x0, #3
add x0, x1, x0
ldr x1, [sp]
str x1, [x0]
.Ltmp0:
nop
add sp, sp, #0x10
ret