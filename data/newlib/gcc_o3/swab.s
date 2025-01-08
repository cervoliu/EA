swab:
cmp x2, #0x1
b.le .Ltmp9
sub x6, x2, #0x2
cmp x6, #0x5
b.ls .Ltmp7  // b.plast
mvn x3, x0
add x3, x3, x1
cmp x3, #0x1e
b.ls .Ltmp7  // b.plast
lsr x9, x2, #1
sub x10, x9, #0x1
cmp x6, #0x1d
b.ls .Ltmp10  // b.plast
and x5, x2, #0xffffffffffffffe0
lsr x8, x2, #5
add x7, x0, x5
mov x3, x0
mov x4, x1
.Ltmp0:
ld2 {v30.16b, v31.16b}, [x3], #32
mov v29.16b, v31.16b
st2 {v29.16b, v30.16b}, [x4], #32
cmp x3, x7
b.ne .Ltmp0  // b.any
lsl x4, x8, #4
add x3, x5, #0x1
cmp x4, x9
b.eq .Ltmp4  // b.none
sub x5, x10, x4
add x9, x5, #0x1
cmp x5, #0x2
b.ls .Ltmp3  // b.plast
.Ltmp1:
lsl x5, x4, #1
lsr x7, x9, #2
add x8, x0, x4, lsl #1
add x4, x1, x4, lsl #1
ldr d28, [x0, x5]
rev16 v28.8b, v28.8b
str d28, [x1, x5]
cmp x7, #0x1
b.eq .Ltmp2  // b.none
ldr d27, [x8, #8]
rev16 v27.8b, v27.8b
str d27, [x4, #8]
cmp x7, #0x2
b.eq .Ltmp2  // b.none
ldr d26, [x8, #16]
rev16 v26.8b, v26.8b
str d26, [x4, #16]
.Ltmp2:
and x4, x9, #0xfffffffffffffffc
add x3, x3, x4, lsl #1
tst x9, #0x3
b.eq .Ltmp4  // b.none
.Ltmp3:
sub x4, x3, #0x1
ldrb w8, [x0, x3]
add x5, x3, #0x2
ldrb w7, [x0, x4]
strb w8, [x1, x4]
strb w7, [x1, x3]
cmp x2, x5
b.le .Ltmp4
add x4, x3, #0x1
ldrb w9, [x0, x5]
add x7, x3, #0x4
ldrb w8, [x0, x4]
strb w9, [x1, x4]
strb w8, [x1, x5]
cmp x2, x7
b.le .Ltmp4
add x3, x3, #0x3
ldrb w4, [x0, x7]
ldrb w0, [x0, x3]
strb w4, [x1, x3]
strb w0, [x1, x7]
.Ltmp4:
and x6, x6, #0xfffffffffffffffe
add x6, x6, #0x3
.Ltmp5:
cmp x2, x6
b.eq .Ltmp6  // b.none
ret
.Ltmp6:
add x1, x1, x2
sturb wzr, [x1, #-1]
ret
.Ltmp7:
sub x8, x0, #0x1
sub x7, x1, #0x1
mov x3, #0x1 // #1
.Ltmp8:
ldrb w5, [x0, x3]
ldrb w4, [x8, x3]
strb w5, [x7, x3]
strb w4, [x1, x3]
add x3, x3, #0x2
cmp x2, x3
b.gt .Ltmp8
b .Ltmp4
.Ltmp9:
mov x6, #0x1 // #1
b .Ltmp5
.Ltmp10:
mov x4, #0x0 // #0
mov x3, #0x1 // #1
b .Ltmp1