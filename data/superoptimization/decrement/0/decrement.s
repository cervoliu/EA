decrement:
ldrsw x10, [x0, #20]
add x9, x0, #0x18
mov w8, #-1
add x10, x9, x10, lsl #2
.Ltmp0:
ldr w11, [x9]
cbnz w11, .Ltmp1
str w8, [x9], #4
cmp x9, x10
b.cc .Ltmp0  // b.lo, b.ul, b.last
mov w0, #0x10 // #16
ret
.Ltmp1:
sub w8, w11, #0x1
mov w0, #0x10 // #16
str w8, [x9]
ret