wcsncat:
sub x8, x0, #0x4
.Ltmp0:
ldr w9, [x8, #4]!
cbnz w9, .Ltmp0
ldr w9, [x1]
cbz w9, .Ltmp3
cbz x2, .Ltmp3
mov x10, xzr
add x11, x1, #0x4
sub x12, x2, #0x1
.Ltmp1:
str w9, [x8, x10]
ldr w9, [x11, x10]
subs x12, x12, #0x1
add x10, x10, #0x4
cset w13, cs // cs = hs, nlast
cbz w9, .Ltmp2
tbnz w13, #0, .Ltmp1
.Ltmp2:
add x8, x8, x10
.Ltmp3:
str wzr, [x8]
ret