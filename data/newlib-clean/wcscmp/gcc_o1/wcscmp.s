wcscmp:
mov x2, #0x0 // #0
.Ltmp0:
ldr w3, [x0, x2]
ldr w4, [x1, x2]
cmp w3, w4
b.ne .Ltmp1  // b.any
add x2, x2, #0x4
cbnz w3, .Ltmp0
mov w0, #0x0 // #0
b .Ltmp2
.Ltmp1:
sub w0, w3, w4
.Ltmp2:
ret
