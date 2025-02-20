decrement:
ldrsw x2, [x0, #20]
add x1, x0, #0x18
mov w3, #0xffffffff // #-1
add x2, x1, x2, lsl #2
b .Ltmp1
.Ltmp0:
str w3, [x1], #4
cmp x2, x1
b.ls .Ltmp2  // b.plast
.Ltmp1:
ldr w0, [x1]
cbz w0, .Ltmp0
sub w0, w0, #0x1
str w0, [x1]
.Ltmp2:
mov w0, #0x10 // #16
ret
nop
nop