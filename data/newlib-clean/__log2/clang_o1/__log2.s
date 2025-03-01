__log2:
cmp w0, #0x2
b.cc .Ltmp1  // b.lo, b.ul, b.last
mov w8, w0
mov w0, wzr
mov w9, #0x1 // #1
.Ltmp0:
lsl w9, w9, #1
add w0, w0, #0x1
cmp w9, w8
b.cc .Ltmp0  // b.lo, b.ul, b.last
ret
.Ltmp1:
mov w0, wzr
ret