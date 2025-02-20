timingsafe_bcmp:
movi v30.4s, #0x0
cbz x2, .Ltmp3
sub x3, x2, #0x1
cmp x3, #0xe
b.ls .Ltmp4  // b.plast
mov v26.16b, v30.16b
and x4, x2, #0xfffffffffffffff0
mov x3, #0x0 // #0
.Ltmp0:
ldr q29, [x1, x3]
ldr q31, [x0, x3]
add x3, x3, #0x10
eor v31.16b, v31.16b, v29.16b
zip1 v28.16b, v31.16b, v30.16b
zip2 v31.16b, v31.16b, v30.16b
zip1 v27.8h, v28.8h, v30.8h
zip1 v29.8h, v31.8h, v30.8h
zip2 v28.8h, v28.8h, v30.8h
zip2 v31.8h, v31.8h, v30.8h
orr v31.16b, v29.16b, v31.16b
orr v29.16b, v27.16b, v28.16b
orr v31.16b, v31.16b, v29.16b
orr v26.16b, v26.16b, v31.16b
cmp x3, x4
b.ne .Ltmp0  // b.any
movi v31.4s, #0x0
add x1, x1, x3
add x0, x0, x3
sub x5, x2, x3
ext v30.16b, v26.16b, v31.16b, #8
orr v30.16b, v30.16b, v26.16b
ext v31.16b, v30.16b, v31.16b, #4
orr v31.16b, v31.16b, v30.16b
fmov w4, s31
cmp x2, x3
b.eq .Ltmp2  // b.none
.Ltmp1:
ldrb w2, [x0]
ldrb w3, [x1]
eor w2, w2, w3
and w2, w2, #0xff
orr w4, w4, w2
cmp x5, #0x1
b.eq .Ltmp2  // b.none
ldrb w2, [x0, #1]
ldrb w3, [x1, #1]
eor w2, w2, w3
and w2, w2, #0xff
orr w4, w4, w2
cmp x5, #0x2
b.eq .Ltmp2  // b.none
ldrb w2, [x0, #2]
ldrb w3, [x1, #2]
eor w2, w2, w3
and w2, w2, #0xff
orr w4, w4, w2
cmp x5, #0x3
b.eq .Ltmp2  // b.none
ldrb w2, [x0, #3]
ldrb w3, [x1, #3]
eor w2, w2, w3
and w2, w2, #0xff
orr w4, w4, w2
cmp x5, #0x4
b.eq .Ltmp2  // b.none
ldrb w2, [x0, #4]
ldrb w3, [x1, #4]
eor w2, w2, w3
and w2, w2, #0xff
orr w4, w4, w2
cmp x5, #0x5
b.eq .Ltmp2  // b.none
ldrb w2, [x0, #5]
ldrb w3, [x1, #5]
eor w2, w2, w3
and w2, w2, #0xff
orr w4, w4, w2
cmp x5, #0x6
b.eq .Ltmp2  // b.none
ldrb w2, [x0, #6]
ldrb w3, [x1, #6]
eor w2, w2, w3
and w2, w2, #0xff
orr w4, w4, w2
cmp x5, #0x7
b.eq .Ltmp2  // b.none
ldrb w2, [x0, #7]
ldrb w3, [x1, #7]
eor w2, w2, w3
and w2, w2, #0xff
orr w4, w4, w2
cmp x5, #0x8
b.eq .Ltmp2  // b.none
ldrb w2, [x0, #8]
ldrb w3, [x1, #8]
eor w2, w2, w3
and w2, w2, #0xff
orr w4, w4, w2
cmp x5, #0x9
b.eq .Ltmp2  // b.none
ldrb w2, [x0, #9]
ldrb w3, [x1, #9]
eor w2, w2, w3
and w2, w2, #0xff
orr w4, w4, w2
cmp x5, #0xa
b.eq .Ltmp2  // b.none
ldrb w2, [x0, #10]
ldrb w3, [x1, #10]
eor w2, w2, w3
and w2, w2, #0xff
orr w4, w4, w2
cmp x5, #0xb
b.eq .Ltmp2  // b.none
ldrb w2, [x0, #11]
ldrb w3, [x1, #11]
eor w2, w2, w3
and w2, w2, #0xff
orr w4, w4, w2
cmp x5, #0xc
b.eq .Ltmp2  // b.none
ldrb w2, [x0, #12]
ldrb w3, [x1, #12]
eor w2, w2, w3
and w2, w2, #0xff
orr w4, w4, w2
cmp x5, #0xd
b.eq .Ltmp2  // b.none
ldrb w2, [x0, #13]
ldrb w3, [x1, #13]
eor w2, w2, w3
and w2, w2, #0xff
orr w4, w4, w2
cmp x5, #0xe
b.eq .Ltmp2  // b.none
ldrb w1, [x1, #14]
ldrb w0, [x0, #14]
eor w0, w1, w0
and w0, w0, #0xff
orr w4, w4, w0
.Ltmp2:
cmp w4, #0x0
cset w0, ne // ne = any
ret
.Ltmp3:
mov w0, #0x0 // #0
ret
.Ltmp4:
mov x5, x2
mov w4, #0x0 // #0
b .Ltmp1