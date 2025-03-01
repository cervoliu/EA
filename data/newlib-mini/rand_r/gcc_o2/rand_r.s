rand_r:
ldr w3, [x0]
mov x2, x0
cbz x3, .Ltmp1
mov x0, #0xfb79 // #64377
mov w1, #0xce3 // #3299
movk x0, #0x1fe3, lsl #16
movk w1, #0xfffe, lsl #16
movk x0, #0x5af, lsl #32
mov w5, #0xfffff4ec // #-2836
movk x0, #0x41a7, lsl #48
mov x4, #0x41a7 // #16807
umulh x0, x3, x0
lsr x0, x0, #15
smaddl x1, w0, w1, x3
smull x0, w0, w5
madd x1, x1, x4, x0
tbz x1, #63, .Ltmp0
mov x0, #0x7fffffff // #2147483647
add x1, x1, x0
.Ltmp0:
mov w3, w1
and w0, w1, #0x7fffffff
str w3, [x2]
ret
.Ltmp1:
mov w0, #0xb767 // #46951
movk w0, #0x2ae1, lsl #16
mov w3, w0
str w3, [x2]
ret