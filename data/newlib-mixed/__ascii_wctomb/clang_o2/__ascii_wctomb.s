__ascii_wctomb:
cbz x1, .Ltmp0
cmp w2, #0x100
b.cc .Ltmp1  // b.lo, b.ul, b.last
mov x8, x0
mov w9, #0x8a // #138
mov w0, #0xffffffff // #-1
str w9, [x8]
ret
.Ltmp0:
mov w0, wzr
ret
.Ltmp1:
mov w0, #0x1 // #1
strb w2, [x1]
ret