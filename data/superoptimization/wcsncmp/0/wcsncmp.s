wcsncmp:
cbz x2, .Ltmp2
sub x10, x2, #0x1
.Ltmp0:
ldr w11, [x0]
ldr w8, [x1]
subs w8, w11, w8
b.ne .Ltmp1  // b.any
cbz w11, .Ltmp1
mov x9, x10
add x1, x1, #0x4
add x0, x0, #0x4
sub x10, x10, #0x1
cbnz x9, .Ltmp0
.Ltmp1:
mov w0, w8
ret
.Ltmp2:
mov w0, wzr
ret