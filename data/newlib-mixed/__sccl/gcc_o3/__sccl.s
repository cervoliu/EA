__sccl:
ldrb w3, [x1]
mov x2, x0
cmp w3, #0x5e
b.eq .Ltmp6  // b.none
movi v31.2d, #0x0
add x0, x1, #0x1
mov w1, #0x0 // #0
.Ltmp0:
dup v31.16b, v31.b[0]
eor w1, w1, #0x1
stp q31, q31, [x2]
stp q31, q31, [x2, #32]
stp q31, q31, [x2, #64]
stp q31, q31, [x2, #96]
stp q31, q31, [x2, #128]
stp q31, q31, [x2, #160]
stp q31, q31, [x2, #192]
stp q31, q31, [x2, #224]
cbz w3, .Ltmp4
.Ltmp1:
strb w1, [x2, w3, sxtw]
.Ltmp2:
mov x4, x0
ldrb w5, [x4], #1
cmp w5, #0x2d
b.eq .Ltmp8  // b.none
cmp w5, #0x5d
b.eq .Ltmp7  // b.none
cbz w5, .Ltmp5
.Ltmp3:
mov w3, w5
mov x0, x4
b .Ltmp1
.Ltmp4:
sub x0, x0, #0x1
.Ltmp5:
ret
.Ltmp6:
movi v31.2s, #0x1
ldrb w3, [x1, #1]
add x0, x1, #0x2
fmov w1, s31
b .Ltmp0
.Ltmp7:
mov x0, x4
ret
.Ltmp8:
ldrb w6, [x0, #1]
cmp w6, #0x5d
ccmp w3, w6, #0x0, ne // ne = any
b.gt .Ltmp3
sub w4, w6, w3
cmp w3, w6
sub w8, w4, #0x1
cset w10, lt // lt = tstop
csinc w4, w4, wzr, lt // lt = tstop
add x0, x0, #0x2
ccmp w8, #0xe, #0x0, ne // ne = any
b.ls .Ltmp13  // b.plast
dup v30.16b, w1
add w9, w3, #0x1
lsr w5, w4, #4
add x7, x2, w9, sxtw
str q30, [x2, w9, sxtw]
cmp w5, #0x1
b.eq .Ltmp9  // b.none
str q30, [x7, #16]
cmp w5, #0x2
b.eq .Ltmp9  // b.none
str q30, [x7, #32]
cmp w5, #0x3
b.eq .Ltmp9  // b.none
str q30, [x7, #48]
cmp w5, #0x4
b.eq .Ltmp9  // b.none
str q30, [x7, #64]
cmp w5, #0x5
b.eq .Ltmp9  // b.none
str q30, [x7, #80]
cmp w5, #0x6
b.eq .Ltmp9  // b.none
str q30, [x7, #96]
cmp w5, #0x7
b.eq .Ltmp9  // b.none
str q30, [x7, #112]
cmp w5, #0x8
b.eq .Ltmp9  // b.none
str q30, [x7, #128]
cmp w5, #0x9
b.eq .Ltmp9  // b.none
str q30, [x7, #144]
cmp w5, #0xa
b.eq .Ltmp9  // b.none
str q30, [x7, #160]
cmp w5, #0xb
b.eq .Ltmp9  // b.none
str q30, [x7, #176]
cmp w5, #0xc
b.eq .Ltmp9  // b.none
str q30, [x7, #192]
cmp w5, #0xd
b.eq .Ltmp9  // b.none
str q30, [x7, #208]
cmp w5, #0xe
b.eq .Ltmp9  // b.none
str q30, [x7, #224]
.Ltmp9:
and w5, w4, #0xfffffff0
add w3, w5, w3
tst x4, #0xf
b.eq .Ltmp12  // b.none
.Ltmp10:
sub w4, w4, w5
sub w7, w4, #0x1
cmp w7, #0x6
b.ls .Ltmp11  // b.plast
dup v29.8b, w1
add x7, x2, w9, sxtw
and w11, w4, #0xfffffff8
add w3, w3, w11
str d29, [x7, w5, uxtw]
tst x4, #0x7
b.eq .Ltmp12  // b.none
.Ltmp11:
add w4, w3, #0x1
strb w1, [x2, w4, sxtw]
cmp w4, w6
b.ge .Ltmp12  // b.tcont
add w4, w3, #0x2
strb w1, [x2, w4, sxtw]
cmp w4, w6
b.ge .Ltmp12  // b.tcont
add w4, w3, #0x3
strb w1, [x2, w4, sxtw]
cmp w6, w4
b.le .Ltmp12
add w4, w3, #0x4
strb w1, [x2, w4, sxtw]
cmp w6, w4
b.le .Ltmp12
add w4, w3, #0x5
strb w1, [x2, w4, sxtw]
cmp w6, w4
b.le .Ltmp12
add w4, w3, #0x6
strb w1, [x2, w4, sxtw]
cmp w6, w4
b.le .Ltmp12
add w3, w3, #0x7
strb w1, [x2, w3, sxtw]
.Ltmp12:
cmp w10, #0x0
csel w8, w8, wzr, ne // ne = any
add w3, w8, w9
b .Ltmp2
.Ltmp13:
add w9, w3, #0x1
mov w5, #0x0 // #0
b .Ltmp10