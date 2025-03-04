__hi0bits:
str x19, [sp, #-16]!
mov w19, #0x0 // #0
mov w1, #0xffff // #65535
cmp w0, w1
b.hi .Ltmp0  // b.pmore
mov w19, #0x10 // #16
lsl w0, w0, #16
.Ltmp0:
mov w1, #0xffffff // #16777215
cmp w0, w1
b.hi .Ltmp1  // b.pmore
add w19, w19, #0x8
lsl w0, w0, #8
.Ltmp1:
mov w1, #0xfffffff // #268435455
cmp w0, w1
b.hi .Ltmp2  // b.pmore
add w19, w19, #0x4
lsl w0, w0, #4
.Ltmp2:
mov w1, #0x3fffffff // #1073741823
cmp w0, w1
b.hi .Ltmp3  // b.pmore
add w19, w19, #0x2
lsl w0, w0, #2
.Ltmp3:
mov w1, w0
cmp w1, #0x0
b.lt .Ltmp4  // b.tstop
add w19, w19, #0x1
and w0, w0, #0x40000000
cmp w0, #0x0
b.ne .Ltmp4  // b.any
mov w0, #0x20 // #32
b .Ltmp5
.Ltmp4:
mov w0, w19
.Ltmp5:
ldr x19, [sp], #16
ret