wcslen:
sub sp, sp, #0x20
str x0, [sp, #8]
ldr x0, [sp, #8]
str x0, [sp, #24]
b .Ltmp1
.Ltmp0:
ldr x0, [sp, #24]
add x0, x0, #0x4
str x0, [sp, #24]
.Ltmp1:
ldr x0, [sp, #24]
ldr w0, [x0]
cmp w0, #0x0
b.ne .Ltmp0  // b.any
ldr x1, [sp, #24]
ldr x0, [sp, #8]
sub x0, x1, x0
asr x0, x0, #2
add sp, sp, #0x20
ret