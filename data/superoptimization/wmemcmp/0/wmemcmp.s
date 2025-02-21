wmemcmp:
cbz x2, .Ltmp1
.Ltmp0:
ldr w8, [x0]
ldr w9, [x1]
cmp w8, w9
b.ne .Ltmp2  // b.any
add x0, x0, #0x4
add x1, x1, #0x4
subs x2, x2, #0x1
b.ne .Ltmp0  // b.any
.Ltmp1:
mov w0, wzr
ret
.Ltmp2:
mov w8, #0x1 // #1
cneg w0, w8, ls // ls = plast
ret