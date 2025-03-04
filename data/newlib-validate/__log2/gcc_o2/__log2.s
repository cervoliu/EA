__log2:
mov w2, w0
mov w0, #0x0 // #0
cmp w2, #0x1
b.ls .Ltmp1  // b.plast
mov w1, #0x1 // #1
nop
nop
nop
.Ltmp0:
lsl w1, w1, #1
add w0, w0, #0x1
cmp w2, w1
b.hi .Ltmp0  // b.pmore
.Ltmp1:
ret
