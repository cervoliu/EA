ULtox:
.Ltmp0:
and w4, w3, #0xf
cmp w4, #0x3
b.eq .Ltmp8  // b.none
tst w3, #0xc
b.eq .Ltmp3  // b.none
cmp w4, #0x5
b.eq .Ltmp7  // b.none
cmp w4, #0x6
b.eq .Ltmp4  // b.none
cmp w4, #0x4
b.ne .Ltmp1  // b.any
adrp x1, .Ltmp0
add x1, x1, #0x0
ldr q30, [x1]
str q30, [x0]
nop
.Ltmp1:
tbz w3, #8, .Ltmp2
ldrh w1, [x0, #8]
orr w1, w1, #0xffff8000
strh w1, [x0, #8]
.Ltmp2:
ret
.Ltmp3:
cmp w4, #0x1
b.eq .Ltmp7  // b.none
cmp w4, #0x2
b.eq .Ltmp5  // b.none
.Ltmp4:
str xzr, [x0]
strh wzr, [x0, #8]
b .Ltmp1
.Ltmp5:
mov w2, #0x0 // #0
.Ltmp6:
ldp s31, s29, [x1]
strh w2, [x0, #8]
ushr v30.2s, v31.2s, #16
ushr v28.2s, v29.2s, #16
mov v31.s[1], v29.s[0]
mov v30.s[1], v28.s[0]
zip1 v31.4s, v31.4s, v30.4s
xtn v31.4h, v31.4s
str d31, [x0]
b .Ltmp1
.Ltmp7:
mov w4, #0x403e // #16446
add w2, w2, w4
and w2, w2, #0xffff
b .Ltmp6
.Ltmp8:
adrp x1, .Ltmp0
ldr d31, [x1]
mov w1, #0x7fff // #32767
strh w1, [x0, #8]
str d31, [x0]
b .Ltmp1