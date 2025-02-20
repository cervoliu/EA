__ascii_wctomb:
mov x3, x0
cbz x1, .Ltmp1
cmp w2, #0xff
b.hi .Ltmp0  // b.pmore
mov w0, #0x1 // #1
strb w2, [x1]
ret
.Ltmp0:
mov w1, #0x8a // #138
mov w0, #0xffffffff // #-1
str w1, [x3]
ret
.Ltmp1:
mov w0, #0x0 // #0
ret