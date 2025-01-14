iswxdigit_l:
sub sp, sp, #0x10
str w0, [sp, #12]
str x1, [sp]
ldr w0, [sp, #12]
cmp w0, #0x2f
b.ls .Ltmp0  // b.plast
ldr w0, [sp, #12]
cmp w0, #0x39
b.ls .Ltmp2  // b.plast
.Ltmp0:
ldr w0, [sp, #12]
cmp w0, #0x60
b.ls .Ltmp1  // b.plast
ldr w0, [sp, #12]
cmp w0, #0x66
b.ls .Ltmp2  // b.plast
.Ltmp1:
ldr w0, [sp, #12]
cmp w0, #0x40
b.ls .Ltmp3  // b.plast
ldr w0, [sp, #12]
cmp w0, #0x46
b.hi .Ltmp3  // b.pmore
.Ltmp2:
mov w0, #0x1 // #1
b .Ltmp4
.Ltmp3:
mov w0, #0x0 // #0
.Ltmp4:
add sp, sp, #0x10
ret