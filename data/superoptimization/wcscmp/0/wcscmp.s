wcscmp:
.Ltmp0:
ldr w9, [x0]
ldr w8, [x1]
subs w8, w9, w8
b.ne .Ltmp1  // b.any
add x1, x1, #0x4
add x0, x0, #0x4
cbnz w9, .Ltmp0
mov w8, wzr
.Ltmp1:
mov w0, w8
ret