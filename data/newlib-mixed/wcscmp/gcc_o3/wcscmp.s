wcscmp:
mov x2, #0x0 // #0
b .Ltmp1
.Ltmp0:
cbz w3, .Ltmp2
.Ltmp1:
ldr w3, [x0, x2]
ldr w4, [x1, x2]
add x2, x2, #0x4
cmp w3, w4
b.eq .Ltmp0  // b.none
sub w0, w3, w4
ret
.Ltmp2:
mov w0, #0x0 // #0
ret