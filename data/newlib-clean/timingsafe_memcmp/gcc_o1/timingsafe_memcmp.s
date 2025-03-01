timingsafe_memcmp:
mov x8, x0
cbz x2, .Ltmp2
mov w7, #0x0 // #0
mov w0, #0x0 // #0
mov x5, #0x0 // #0
.Ltmp0:
ldrb w6, [x8, x5]
ldrb w3, [x1, x5]
sub w4, w6, w3
asr w4, w4, #8
sub w3, w3, w6
asr w3, w3, #8
sub w6, w4, w3
bic w6, w6, w7
orr w0, w0, w6
orr w4, w4, w3
orr w7, w7, w4
add x5, x5, #0x1
cmp x2, x5
b.ne .Ltmp0  // b.any
.Ltmp1:
ret
.Ltmp2:
mov w0, #0x0 // #0
b .Ltmp1