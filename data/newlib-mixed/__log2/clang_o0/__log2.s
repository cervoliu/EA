__log2:
sub sp, sp, #0x10
str w0, [sp, #12]
mov w8, #0x1 // #1
str w8, [sp, #4]
str wzr, [sp, #8]
b .Ltmp0
.Ltmp0:
ldr w8, [sp, #4]
ldr w9, [sp, #12]
subs w8, w8, w9
cset w8, cs // cs = hs, nlast
tbnz w8, #0, .Ltmp3
b .Ltmp1
.Ltmp1:
b .Ltmp2
.Ltmp2:
ldr w8, [sp, #4]
lsl w8, w8, #1
str w8, [sp, #4]
ldr w8, [sp, #8]
add w8, w8, #0x1
str w8, [sp, #8]
b .Ltmp0
.Ltmp3:
ldr w0, [sp, #8]
add sp, sp, #0x10
ret