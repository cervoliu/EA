iswdigit_l:
sub sp, sp, #0x10
str w0, [sp, #12]
str x1, [sp]
ldr w0, [sp, #12]
cmp w0, #0x2f
b.ls .Ltmp0  // b.plast
ldr w0, [sp, #12]
cmp w0, #0x39
b.hi .Ltmp0  // b.pmore
mov w0, #0x1 // #1
b .Ltmp1
.Ltmp0:
mov w0, #0x0 // #0
.Ltmp1:
add sp, sp, #0x10
ret