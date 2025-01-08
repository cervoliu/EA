wcsncmp:
cbz x2, .Ltmp2
mov x3, #0x0 // #0
b .Ltmp1
.Ltmp0:
cbz w4, .Ltmp2
cmp x2, x3
b.eq .Ltmp2  // b.none
.Ltmp1:
ldr w4, [x0, x3, lsl #2]
ldr w5, [x1, x3, lsl #2]
add x3, x3, #0x1
cmp w4, w5
b.eq .Ltmp0  // b.none
sub w0, w4, w5
ret
.Ltmp2:
mov w0, #0x0 // #0
ret