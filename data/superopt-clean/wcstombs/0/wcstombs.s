wcstombs:
cbz x2, .Ltmp1
mov x8, xzr
.Ltmp0:
ldr w9, [x1, x8, lsl #2]
strb w9, [x0, x8]
tst w9, #0xff
b.eq .Ltmp2  // b.none
add x8, x8, #0x1
cmp x2, x8
b.ne .Ltmp0  // b.any
.Ltmp1:
sxtw x0, w2
ret
.Ltmp2:
mov w2, w8
sxtw x0, w2
ret