ULtox:
.Ltmp0:
and w4, w3, #0xf
cmp w4, #0x3
b.eq .Ltmp8  // b.none
tst w3, #0xc
b.eq .Ltmp1  // b.none
cmp w4, #0x5
b.eq .Ltmp3  // b.none
cmp w4, #0x6
b.eq .Ltmp2  // b.none
cmp w4, #0x4
b.ne .Ltmp5  // b.any
adrp x1, .Ltmp0
add x1, x1, #0x0
ldr q30, [x1]
str q30, [x0]
b .Ltmp5
.Ltmp1:
cmp w4, #0x1
b.eq .Ltmp3  // b.none
cmp w4, #0x2
b.eq .Ltmp7  // b.none
.Ltmp2:
strh wzr, [x0, #8]
strh wzr, [x0, #6]
strh wzr, [x0, #4]
strh wzr, [x0, #2]
strh wzr, [x0]
b .Ltmp5
.Ltmp3:
add w2, w2, #0x4, lsl #12
add w2, w2, #0x3e
and w2, w2, #0xffff
.Ltmp4:
strh w2, [x0, #8]
ldrh w2, [x1]
strh w2, [x0]
ldrh w2, [x1, #2]
strh w2, [x0, #2]
ldrh w2, [x1, #4]
strh w2, [x0, #4]
ldrh w1, [x1, #6]
strh w1, [x0, #6]
.Ltmp5:
tbz w3, #8, .Ltmp6
ldrh w1, [x0, #8]
orr w1, w1, #0xffff8000
strh w1, [x0, #8]
.Ltmp6:
ret
.Ltmp7:
mov w2, #0x0 // #0
b .Ltmp4
.Ltmp8:
mov w1, #0x7fff // #32767
strh w1, [x0, #8]
mov w1, #0xffff8000 // #-32768
strh w1, [x0, #6]
strh wzr, [x0]
strh wzr, [x0, #2]
strh wzr, [x0, #4]
b .Ltmp5