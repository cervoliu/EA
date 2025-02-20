__ascii_wctomb:
cbz x1, .Ltmp2
cmp w2, #0xff
b.hi .Ltmp1  // b.pmore
strb w2, [x1]
mov w0, #0x1 // #1
.Ltmp0:
ret
.Ltmp1:
mov w1, #0x8a // #138
str w1, [x0]
mov w0, #0xffffffff // #-1
b .Ltmp0
.Ltmp2:
mov w0, #0x0 // #0
b .Ltmp0