timingsafe_memcmp:
mov x8, x0
cbz x2, .Ltmp1
mov w7, #0x0 // #0
mov w0, #0x0 // #0
mov x5, #0x0 // #0
nop
nop
nop
.Ltmp0:
ldrb w6, [x8, x5]
ldrb w3, [x1, x5]
add x5, x5, #0x1
sub w4, w6, w3
sub w3, w3, w6
asr w4, w4, #8
asr w3, w3, #8
sub w6, w4, w3
orr w4, w4, w3
bic w3, w6, w7
orr w7, w7, w4
orr w0, w0, w3
cmp x2, x5
b.ne .Ltmp0  // b.any
ret
.Ltmp1:
mov w0, #0x0 // #0
ret