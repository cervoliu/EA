__match:
ldr x8, [x0]
.Ltmp0:
ldrb w9, [x1]
cbz w9, .Ltmp1
ldrb w10, [x8, #1]!
add x1, x1, #0x1
sub w11, w10, #0x41
add w12, w10, #0x20
cmp w11, #0x1a
csel w10, w12, w10, cc // cc = lo, ul, last
cmp w10, w9
b.eq .Ltmp0  // b.none
mov w0, wzr
ret
.Ltmp1:
add x9, x8, #0x1
mov w8, #0x1 // #1
str x9, [x0]
mov w0, w8
ret