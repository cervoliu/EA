div:
sub sp, sp, #0x20
str w0, [sp, #12]
str w1, [sp, #8]
ldr w1, [sp, #12]
ldr w0, [sp, #8]
sdiv w0, w1, w0
str w0, [sp, #24]
ldr w0, [sp, #12]
ldr w1, [sp, #8]
sdiv w2, w0, w1
ldr w1, [sp, #8]
mul w1, w2, w1
sub w0, w0, w1
str w0, [sp, #28]
ldr w0, [sp, #12]
cmp w0, #0x0
b.lt .Ltmp0  // b.tstop
ldr w0, [sp, #28]
cmp w0, #0x0
b.ge .Ltmp0  // b.tcont
ldr w0, [sp, #24]
add w0, w0, #0x1
str w0, [sp, #24]
ldr w1, [sp, #28]
ldr w0, [sp, #8]
sub w0, w1, w0
str w0, [sp, #28]
b .Ltmp1
.Ltmp0:
ldr w0, [sp, #12]
cmp w0, #0x0
b.ge .Ltmp1  // b.tcont
ldr w0, [sp, #28]
cmp w0, #0x0
b.le .Ltmp1
ldr w0, [sp, #24]
sub w0, w0, #0x1
str w0, [sp, #24]
ldr w1, [sp, #28]
ldr w0, [sp, #8]
add w0, w1, w0
str w0, [sp, #28]
.Ltmp1:
ldr x0, [sp, #24]
add sp, sp, #0x20
ret