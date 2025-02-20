wmemcmp:
cbz x2, .Ltmp2
mov x3, #0x0 // #0
b .Ltmp1
.Ltmp0:
cmp x2, x3
b.eq .Ltmp2  // b.none
.Ltmp1:
ldr w5, [x0, x3, lsl #2]
ldr w4, [x1, x3, lsl #2]
add x3, x3, #0x1
cmp w5, w4
b.eq .Ltmp0  // b.none
mov w0, #0x1 // #1
csinv w0, w0, wzr, hi // hi = pmore
ret
.Ltmp2:
mov w0, #0x0 // #0
ret