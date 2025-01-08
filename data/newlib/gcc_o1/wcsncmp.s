wcsncmp:
cbz x2, .Ltmp2
mov x3, #0x0 // #0
.Ltmp0:
ldr w4, [x0, x3, lsl #2]
ldr w5, [x1, x3, lsl #2]
cmp w4, w5
b.ne .Ltmp1  // b.any
cbz w4, .Ltmp4
add x3, x3, #0x1
cmp x2, x3
b.ne .Ltmp0  // b.any
mov w0, #0x0 // #0
b .Ltmp3
.Ltmp1:
sub w0, w4, w5
b .Ltmp3
.Ltmp2:
mov w0, #0x0 // #0
.Ltmp3:
ret
.Ltmp4:
mov w0, #0x0 // #0
b .Ltmp3