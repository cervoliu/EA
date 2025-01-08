argz_count:
.Ltmp0:
mov x5, x0
cbz x1, .Ltmp4
sub x0, x1, #0x1
cmp x0, #0xe
b.ls .Ltmp5  // b.plast
adrp x0, .Ltmp0
and x4, x1, #0xfffffffffffffff0
movi v25.4s, #0x0
mov x2, x5
ldr q24, [x0]
add x3, x4, x5
.Ltmp1:
ldr q30, [x2], #16
cmeq v30.16b, v30.16b, #0
sxtl v28.8h, v30.8b
sxtl2 v30.8h, v30.16b
sxtl v26.4s, v28.4h
sxtl2 v28.4s, v28.8h
sxtl v27.4s, v30.4h
sxtl2 v30.4s, v30.8h
sxtl2 v29.2d, v26.4s
sxtl2 v31.2d, v28.4s
and v29.16b, v24.16b, v29.16b
and v31.16b, v24.16b, v31.16b
ssubw v29.2d, v29.2d, v26.2s
ssubw v31.2d, v31.2d, v28.2s
ssubw v29.2d, v29.2d, v27.2s
ssubw2 v31.2d, v31.2d, v27.4s
ssubw v29.2d, v29.2d, v30.2s
ssubw2 v31.2d, v31.2d, v30.4s
add v31.2d, v31.2d, v29.2d
add v25.2d, v25.2d, v31.2d
cmp x2, x3
b.ne .Ltmp1  // b.any
addp d31, v25.2d
mov w2, w4
fmov x0, d31
cmp x1, x4
b.eq .Ltmp3  // b.none
.Ltmp2:
ldrb w4, [x5, x4]
add w3, w2, #0x1
cmp w4, #0x0
cinc x0, x0, eq // eq = none
cmp x1, w3, sxtw
b.ls .Ltmp3  // b.plast
ldrb w4, [x5, w3, sxtw]
add w3, w2, #0x2
cmp w4, #0x0
cinc x0, x0, eq // eq = none
cmp x1, w3, sxtw
b.ls .Ltmp3  // b.plast
ldrb w4, [x5, w3, sxtw]
add w3, w2, #0x3
cmp w4, #0x0
cinc x0, x0, eq // eq = none
cmp x1, w3, sxtw
b.ls .Ltmp3  // b.plast
ldrb w4, [x5, w3, sxtw]
add w3, w2, #0x4
cmp w4, #0x0
cinc x0, x0, eq // eq = none
cmp x1, w3, sxtw
b.ls .Ltmp3  // b.plast
ldrb w4, [x5, w3, sxtw]
add w3, w2, #0x5
cmp w4, #0x0
cinc x0, x0, eq // eq = none
cmp x1, w3, sxtw
b.ls .Ltmp3  // b.plast
ldrb w4, [x5, w3, sxtw]
add w3, w2, #0x6
cmp w4, #0x0
cinc x0, x0, eq // eq = none
cmp x1, w3, sxtw
b.ls .Ltmp3  // b.plast
ldrb w4, [x5, w3, sxtw]
add w3, w2, #0x7
cmp w4, #0x0
cinc x0, x0, eq // eq = none
cmp x1, w3, sxtw
b.ls .Ltmp3  // b.plast
ldrb w4, [x5, w3, sxtw]
add w3, w2, #0x8
cmp w4, #0x0
cinc x0, x0, eq // eq = none
cmp x1, w3, sxtw
b.ls .Ltmp3  // b.plast
ldrb w4, [x5, w3, sxtw]
add w3, w2, #0x9
cmp w4, #0x0
cinc x0, x0, eq // eq = none
cmp x1, w3, sxtw
b.ls .Ltmp3  // b.plast
ldrb w4, [x5, w3, sxtw]
add w3, w2, #0xa
cmp w4, #0x0
cinc x0, x0, eq // eq = none
cmp x1, w3, sxtw
b.ls .Ltmp3  // b.plast
ldrb w4, [x5, w3, sxtw]
add w3, w2, #0xb
cmp w4, #0x0
cinc x0, x0, eq // eq = none
cmp x1, w3, sxtw
b.ls .Ltmp3  // b.plast
ldrb w4, [x5, w3, sxtw]
add w3, w2, #0xc
cmp w4, #0x0
cinc x0, x0, eq // eq = none
cmp x1, w3, sxtw
b.ls .Ltmp3  // b.plast
ldrb w4, [x5, w3, sxtw]
add w3, w2, #0xd
cmp w4, #0x0
cinc x0, x0, eq // eq = none
cmp x1, w3, sxtw
b.ls .Ltmp3  // b.plast
ldrb w3, [x5, w3, sxtw]
add w2, w2, #0xe
cmp w3, #0x0
cinc x0, x0, eq // eq = none
cmp x1, w2, sxtw
b.ls .Ltmp3  // b.plast
ldrb w1, [x5, w2, sxtw]
cmp w1, #0x0
cinc x0, x0, eq // eq = none
.Ltmp3:
ret
.Ltmp4:
mov x0, #0x0 // #0
ret
.Ltmp5:
mov x0, #0x0 // #0
mov w2, #0x0 // #0
mov x4, #0x0 // #0
b .Ltmp2