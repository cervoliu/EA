decrement:
add x1, x0, #0x18
ldrsw x2, [x0, #20]
add x2, x1, x2, lsl #2
mov w3, #0xffffffff // #-1
.Ltmp0:
ldr w0, [x1]
cbnz w0, .Ltmp1
str w3, [x1], #4
cmp x2, x1
b.hi .Ltmp0  // b.pmore
b .Ltmp2
.Ltmp1:
sub w0, w0, #0x1
str w0, [x1]
.Ltmp2:
mov w0, #0x10 // #16
ret