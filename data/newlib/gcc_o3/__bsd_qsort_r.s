__bsd_qsort_r:
.Ltmp0:
stp x29, x30, [sp, #-320]!
mov x29, sp
stp x25, x26, [sp, #64]
mov x25, x2
orr x2, x0, x2
cmp x25, #0x8
stp x19, x20, [sp, #16]
stp x21, x22, [sp, #32]
mov x21, x0
mov x22, x3
stp x23, x24, [sp, #48]
mov x0, x1
mov x23, x4
stp x27, x28, [sp, #80]
cset w24, ne // ne = any
tst x2, #0x7
b.eq .Ltmp1  // b.none
mov w24, #0x2 // #2
.Ltmp1:
cmp w25, #0x0
sxtw x2, w25
mov x1, #0x10 // #16
sub x1, x1, x25
str x2, [sp, #128]
csinc x2, x2, xzr, gt
neg x20, x25
cmp x1, #0x0
and x19, x2, #0xfffffffffffffff0
cset w1, le
str x2, [sp, #112]
stp w25, w1, [sp, #144]
str xzr, [sp, #176]
nop
.Ltmp2:
mul x1, x0, x25
add x2, x21, x25
str x2, [sp, #120]
str x1, [sp, #184]
add x1, x21, x1
str x1, [sp, #152]
cmp x0, #0x6
b.ls .Ltmp12  // b.plast
.Ltmp3:
lsr x4, x0, #1
sub x3, x0, #0x1
madd x26, x4, x25, x21
madd x27, x3, x25, x21
cmp x0, #0x7
b.eq .Ltmp5  // b.none
str x21, [sp, #104]
mov x28, x27
cmp x0, #0x28
b.hi .Ltmp98  // b.pmore
.Ltmp4:
ldr x1, [sp, #104]
mov x2, x26
mov x0, x22
blr x23
mov x2, x28
mov x1, x26
tbnz w0, #31, .Ltmp96
mov x0, x22
blr x23
cmp w0, #0x0
b.le .Ltmp23
.Ltmp5:
cbnz w24, .Ltmp25
.Ltmp6:
ldr x1, [x26]
ldr x0, [x21]
str x1, [x21]
str x0, [x26]
.Ltmp7:
ldr x0, [sp, #120]
mov x26, x27
str wzr, [sp, #104]
mov x28, x0
str x0, [sp, #160]
nop
.Ltmp8:
cmp x28, x27
b.ls .Ltmp29  // b.plast
.Ltmp9:
ldr w0, [sp, #104]
cbz w0, .Ltmp56
ldr x0, [sp, #160]
sub x1, x28, x0
sub x0, x0, x21
cmp x0, x1
csel x0, x0, x1, le
cbnz x0, .Ltmp87
ldr x0, [sp, #152]
sub x27, x26, x27
sub x0, x0, x26
sub x0, x0, x25
cmp x0, x27
csel x0, x0, x27, ls // ls = plast
cbnz x0, .Ltmp102
.Ltmp10:
ldr x0, [sp, #152]
sub x28, x0, x27
cmp x1, x27
b.cc .Ltmp11  // b.lo, b.ul, b.last
mov x2, x27
mov x0, x28
mov x27, x1
mov x28, x21
mov x1, x2
mov x21, x0
.Ltmp11:
cmp x1, x25
b.ls .Ltmp80  // b.plast
ldr x5, [sp, #176]
cmp x5, #0x7
b.hi .Ltmp101  // b.pmore
lsl x2, x5, #4
add x3, sp, #0xc0
udiv x0, x1, x25
mov x1, x2
add x4, sp, #0xc8
udiv x6, x27, x25
str x28, [x3, x1]
mul x1, x0, x25
str x1, [sp, #184]
str x6, [x4, x2]
add x2, x5, #0x1
add x1, x21, x1
str x1, [sp, #152]
str x2, [sp, #176]
add x2, x21, x25
str x2, [sp, #120]
cmp x0, #0x6
b.hi .Ltmp3  // b.pmore
.Ltmp12:
cmp x2, x1
b.cs .Ltmp21  // b.hs, b.nlast
.Ltmp13:
ldr x26, [sp, #120]
cmp x21, x26
b.cs .Ltmp20  // b.hs, b.nlast
ldr x0, [sp, #128]
add x27, x26, #0x10
lsr x0, x0, #3
str x0, [sp, #104]
sub x0, x0, #0x5
str x0, [sp, #136]
b .Ltmp16
.Ltmp14:
ldr x2, [x26]
ldur x0, [x27, #-16]
stur x2, [x27, #-16]
str x0, [x26]
.Ltmp15:
sub x27, x27, x25
cmp x26, x21
b.ls .Ltmp20  // b.plast
.Ltmp16:
mov x28, x26
add x26, x26, x20
mov x2, x28
mov x1, x26
mov x0, x22
blr x23
cmp w0, #0x0
b.le .Ltmp20
cbz w24, .Ltmp14
cmp w24, #0x1
b.eq .Ltmp71  // b.none
ldr w0, [sp, #144]
sxtw x4, w0
cmp w0, #0x7
b.le .Ltmp75
ldr w1, [sp, #148]
cmp w1, #0x0
ccmp x26, x27, #0x2, eq // eq = none
b.cc .Ltmp75  // b.lo, b.ul, b.last
cmp w0, #0xf
b.le .Ltmp77
mov x6, x19
mov x0, #0x0 // #0
.Ltmp17:
ldr q30, [x26, x0]
ldr q31, [x28, x0]
str q30, [x28, x0]
str q31, [x26, x0]
add x0, x0, #0x10
cmp x19, x0
b.ne .Ltmp17  // b.any
ldr x1, [sp, #112]
sub x4, x4, x19
add x0, x26, x19
add x5, x28, x19
cmp x19, x1
b.eq .Ltmp15  // b.none
.Ltmp18:
ldr x1, [sp, #112]
sub x7, x1, x6
sub x8, x7, #0x1
cmp x8, #0x6
b.ls .Ltmp19  // b.plast
sub x9, x6, x25
ldr d31, [x28, x6]
and x8, x7, #0xfffffffffffffff8
add x0, x0, x8
add x5, x5, x8
ldr d30, [x28, x9]
sub x4, x4, x8
str d30, [x28, x6]
str d31, [x28, x9]
tst x7, #0x7
b.eq .Ltmp15  // b.none
.Ltmp19:
ldrb w6, [x0]
ldrb w2, [x5]
strb w6, [x5]
strb w2, [x0]
cmp x4, #0x1
b.le .Ltmp15
ldrb w6, [x0, #1]
ldrb w2, [x5, #1]
strb w6, [x5, #1]
strb w2, [x0, #1]
cmp x4, #0x2
b.eq .Ltmp15  // b.none
ldrb w6, [x0, #2]
ldrb w2, [x5, #2]
strb w6, [x5, #2]
strb w2, [x0, #2]
cmp x4, #0x3
b.eq .Ltmp15  // b.none
ldrb w6, [x0, #3]
ldrb w2, [x5, #3]
strb w6, [x5, #3]
strb w2, [x0, #3]
cmp x4, #0x4
b.eq .Ltmp15  // b.none
ldrb w6, [x0, #4]
ldrb w2, [x5, #4]
strb w6, [x5, #4]
strb w2, [x0, #4]
cmp x4, #0x5
b.eq .Ltmp15  // b.none
ldrb w6, [x0, #5]
ldrb w2, [x5, #5]
strb w6, [x5, #5]
strb w2, [x0, #5]
cmp x4, #0x6
b.eq .Ltmp15  // b.none
ldrb w4, [x0, #6]
sub x27, x27, x25
ldrb w2, [x5, #6]
strb w4, [x5, #6]
strb w2, [x0, #6]
cmp x26, x21
b.hi .Ltmp16  // b.pmore
.Ltmp20:
ldr x0, [sp, #120]
ldr x1, [sp, #152]
add x0, x0, x25
str x0, [sp, #120]
cmp x0, x1
b.cc .Ltmp13  // b.lo, b.ul, b.last
.Ltmp21:
ldr x0, [sp, #176]
cbz x0, .Ltmp65
.Ltmp22:
ldr x0, [sp, #176]
add x2, sp, #0xc0
add x1, sp, #0xc8
sub x0, x0, #0x1
str x0, [sp, #176]
lsl x0, x0, #4
ldr x21, [x2, x0]
ldr x0, [x1, x0]
b .Ltmp2
.Ltmp23:
ldr x1, [sp, #104]
mov x2, x28
mov x0, x22
blr x23
tbnz w0, #31, .Ltmp97
.Ltmp24:
mov x26, x28
cbz w24, .Ltmp6
.Ltmp25:
cmp w24, #0x1
b.eq .Ltmp110  // b.none
ldr w1, [sp, #144]
sxtw x2, w1
cmp w1, #0x7
b.le .Ltmp133
add x0, x21, #0xf
sub x0, x0, x26
cmp x0, #0x1e
b.ls .Ltmp133  // b.plast
cmp w1, #0xf
b.le .Ltmp142
ldr x1, [sp, #112]
mov x0, #0x0 // #0
and x1, x1, #0xfffffffffffffff0
.Ltmp26:
ldr q30, [x26, x0]
ldr q31, [x21, x0]
str q30, [x21, x0]
str q31, [x26, x0]
add x0, x0, #0x10
cmp x0, x1
b.ne .Ltmp26  // b.any
ldr x3, [sp, #112]
sub x2, x2, x1
add x0, x26, x1
add x5, x21, x1
cmp x3, x1
b.eq .Ltmp7  // b.none
.Ltmp27:
ldr x3, [sp, #112]
sub x6, x3, x1
sub x7, x6, #0x1
cmp x7, #0x6
b.ls .Ltmp28  // b.plast
ldr d30, [x26, x1]
and x7, x6, #0xfffffffffffffff8
ldr d31, [x21, x1]
add x0, x0, x7
add x5, x5, x7
sub x2, x2, x7
str d30, [x21, x1]
str d31, [x26, x1]
tst x6, #0x7
b.eq .Ltmp7  // b.none
.Ltmp28:
ldrb w4, [x0]
ldrb w1, [x5]
strb w4, [x5]
strb w1, [x0]
cmp x2, #0x1
b.le .Ltmp7
ldrb w4, [x0, #1]
ldrb w1, [x5, #1]
strb w4, [x5, #1]
strb w1, [x0, #1]
cmp x2, #0x2
b.eq .Ltmp7  // b.none
ldrb w4, [x0, #2]
ldrb w1, [x5, #2]
strb w4, [x5, #2]
strb w1, [x0, #2]
cmp x2, #0x3
b.eq .Ltmp7  // b.none
ldrb w4, [x0, #3]
ldrb w1, [x5, #3]
strb w4, [x5, #3]
strb w1, [x0, #3]
cmp x2, #0x4
b.eq .Ltmp7  // b.none
ldrb w4, [x0, #4]
ldrb w1, [x5, #4]
strb w4, [x5, #4]
strb w1, [x0, #4]
cmp x2, #0x5
b.eq .Ltmp7  // b.none
ldrb w4, [x0, #5]
ldrb w1, [x5, #5]
strb w4, [x5, #5]
strb w1, [x0, #5]
cmp x2, #0x6
b.eq .Ltmp7  // b.none
ldrb w2, [x0, #6]
ldrb w1, [x5, #6]
strb w2, [x5, #6]
strb w1, [x0, #6]
b .Ltmp7
.Ltmp29:
mov x2, x21
mov x1, x28
mov x0, x22
blr x23
cmp w0, #0x0
b.le .Ltmp48
ldr x0, [sp, #128]
lsr x0, x0, #3
str x0, [sp, #136]
sub x0, x0, #0x5
str x0, [sp, #168]
b .Ltmp33
.Ltmp30:
ldr x1, [x26]
ldr x0, [x27]
str x1, [x27]
str x0, [x26]
.Ltmp31:
add x26, x26, x20
mov w0, #0x1 // #1
str w0, [sp, #104]
.Ltmp32:
add x27, x27, x20
cmp x28, x27
b.hi .Ltmp9  // b.pmore
.Ltmp33:
mov x2, x21
mov x1, x27
mov x0, x22
blr x23
cmp w0, #0x0
b.lt .Ltmp37  // b.tstop
b.ne .Ltmp32  // b.any
cbz w24, .Ltmp30
cmp w24, #0x1
b.eq .Ltmp40  // b.none
ldr w2, [sp, #144]
sxtw x1, w2
cmp w2, #0x7
b.le .Ltmp50
add x0, x26, #0xf
sub x0, x0, x27
cmp x0, #0x1e
b.ls .Ltmp50  // b.plast
cmp w2, #0xf
b.le .Ltmp70
mov x6, x19
mov x0, #0x0 // #0
.Ltmp34:
ldr q30, [x26, x0]
ldr q31, [x27, x0]
str q30, [x27, x0]
str q31, [x26, x0]
add x0, x0, #0x10
cmp x19, x0
b.ne .Ltmp34  // b.any
ldr x3, [sp, #112]
sub x1, x1, x19
add x0, x26, x19
add x2, x27, x19
cmp x3, x19
b.eq .Ltmp31  // b.none
.Ltmp35:
ldr x3, [sp, #112]
sub x7, x3, x6
sub x8, x7, #0x1
cmp x8, #0x6
b.ls .Ltmp36  // b.plast
ldr d30, [x26, x6]
and x8, x7, #0xfffffffffffffff8
ldr d31, [x27, x6]
add x0, x0, x8
add x2, x2, x8
sub x1, x1, x8
str d30, [x27, x6]
str d31, [x26, x6]
tst x7, #0x7
b.eq .Ltmp31  // b.none
.Ltmp36:
ldrb w7, [x0]
ldrb w6, [x2]
strb w7, [x2]
strb w6, [x0]
cmp x1, #0x1
b.le .Ltmp31
ldrb w7, [x0, #1]
ldrb w6, [x2, #1]
strb w7, [x2, #1]
strb w6, [x0, #1]
cmp x1, #0x2
b.eq .Ltmp31  // b.none
ldrb w7, [x0, #2]
ldrb w6, [x2, #2]
strb w7, [x2, #2]
strb w6, [x0, #2]
cmp x1, #0x3
b.eq .Ltmp31  // b.none
ldrb w7, [x0, #3]
ldrb w6, [x2, #3]
strb w7, [x2, #3]
strb w6, [x0, #3]
cmp x1, #0x4
b.eq .Ltmp31  // b.none
ldrb w7, [x0, #4]
ldrb w6, [x2, #4]
strb w7, [x2, #4]
strb w6, [x0, #4]
cmp x1, #0x5
b.eq .Ltmp31  // b.none
ldrb w7, [x0, #5]
ldrb w6, [x2, #5]
strb w7, [x2, #5]
strb w6, [x0, #5]
cmp x1, #0x6
b.eq .Ltmp31  // b.none
ldrb w6, [x0, #6]
ldrb w1, [x2, #6]
strb w6, [x2, #6]
strb w1, [x0, #6]
b .Ltmp31
.Ltmp37:
cbnz w24, .Ltmp44
ldr x1, [x27]
ldr x0, [x28]
str x1, [x28]
str x0, [x27]
.Ltmp38:
add x27, x27, x20
mov w0, #0x1 // #1
str w0, [sp, #104]
.Ltmp39:
add x28, x28, x25
b .Ltmp8
.Ltmp40:
ldr x0, [sp, #168]
mov x1, #0xfffffffffffffffa // #-6
movk x1, #0x7fff, lsl #48
cmp x0, x1
b.hi .Ltmp42  // b.pmore
add x0, x26, #0xf
sub x0, x0, x27
cmp x0, #0x1e
mov x0, #0x0 // #0
b.ls .Ltmp43  // b.plast
ldr x1, [sp, #128]
lsr x2, x1, #4
and x1, x1, #0xfffffffffffffff0
.Ltmp41:
ldr q30, [x26, x0]
ldr q31, [x27, x0]
str q30, [x27, x0]
str q31, [x26, x0]
add x0, x0, #0x10
cmp x1, x0
b.ne .Ltmp41  // b.any
ldr x0, [sp, #136]
cmp x0, x2, lsl #1
b.eq .Ltmp31  // b.none
ldr x2, [x26, x1]
ldr x0, [x27, x1]
str x2, [x27, x1]
str x0, [x26, x1]
b .Ltmp31
.Ltmp42:
mov x0, #0x0 // #0
.Ltmp43:
ldr x2, [x26, x0, lsl #3]
ldr x1, [x27, x0, lsl #3]
str x2, [x27, x0, lsl #3]
str x1, [x26, x0, lsl #3]
add x0, x0, #0x1
ldr x1, [sp, #136]
sub x1, x1, x0
cmp x1, #0x0
b.gt .Ltmp43
b .Ltmp31
.Ltmp44:
cmp w24, #0x1
b.eq .Ltmp52  // b.none
ldr w2, [sp, #144]
sxtw x1, w2
cmp w2, #0x7
b.le .Ltmp85
add x0, x28, #0xf
sub x0, x0, x27
cmp x0, #0x1e
b.ls .Ltmp85  // b.plast
cmp w2, #0xf
b.le .Ltmp114
mov x6, x19
mov x0, #0x0 // #0
.Ltmp45:
ldr q30, [x27, x0]
ldr q31, [x28, x0]
str q30, [x28, x0]
str q31, [x27, x0]
add x0, x0, #0x10
cmp x19, x0
b.ne .Ltmp45  // b.any
ldr x3, [sp, #112]
sub x1, x1, x19
add x0, x27, x19
add x2, x28, x19
cmp x19, x3
b.eq .Ltmp38  // b.none
.Ltmp46:
ldr x3, [sp, #112]
sub x7, x3, x6
sub x8, x7, #0x1
cmp x8, #0x6
b.ls .Ltmp47  // b.plast
ldr d30, [x27, x6]
and x8, x7, #0xfffffffffffffff8
ldr d31, [x28, x6]
add x0, x0, x8
add x2, x2, x8
sub x1, x1, x8
str d30, [x28, x6]
str d31, [x27, x6]
tst x7, #0x7
b.eq .Ltmp38  // b.none
.Ltmp47:
ldrb w7, [x0]
ldrb w6, [x2]
strb w7, [x2]
strb w6, [x0]
cmp x1, #0x1
b.le .Ltmp38
ldrb w7, [x0, #1]
ldrb w6, [x2, #1]
strb w7, [x2, #1]
strb w6, [x0, #1]
cmp x1, #0x2
b.eq .Ltmp38  // b.none
ldrb w7, [x0, #2]
ldrb w6, [x2, #2]
strb w7, [x2, #2]
strb w6, [x0, #2]
cmp x1, #0x3
b.eq .Ltmp38  // b.none
ldrb w7, [x0, #3]
ldrb w6, [x2, #3]
strb w7, [x2, #3]
strb w6, [x0, #3]
cmp x1, #0x4
b.eq .Ltmp38  // b.none
ldrb w7, [x0, #4]
ldrb w6, [x2, #4]
strb w7, [x2, #4]
strb w6, [x0, #4]
cmp x1, #0x5
b.eq .Ltmp38  // b.none
ldrb w7, [x0, #5]
ldrb w6, [x2, #5]
strb w7, [x2, #5]
strb w6, [x0, #5]
cmp x1, #0x6
b.eq .Ltmp38  // b.none
ldrb w6, [x0, #6]
ldrb w1, [x2, #6]
strb w6, [x2, #6]
strb w1, [x0, #6]
b .Ltmp38
.Ltmp48:
b.ne .Ltmp39  // b.any
cbnz w24, .Ltmp81
ldr x2, [sp, #160]
ldr x1, [x28]
ldr x0, [x2]
str x1, [x2]
str x0, [x28]
.Ltmp49:
ldr x0, [sp, #160]
add x28, x28, x25
add x0, x0, x25
str x0, [sp, #160]
mov w0, #0x1 // #1
str w0, [sp, #104]
b .Ltmp8
.Ltmp50:
mov x0, #0x0 // #0
.Ltmp51:
ldrb w6, [x26, x0]
sub x1, x1, #0x1
ldrb w2, [x27, x0]
strb w6, [x27, x0]
strb w2, [x26, x0]
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp51
b .Ltmp31
.Ltmp52:
ldr x1, [sp, #128]
mov x3, #0xfffffffffffffffa // #-6
movk x3, #0x7fff, lsl #48
lsr x2, x1, #3
sub x0, x2, #0x5
cmp x0, x3
b.hi .Ltmp54  // b.pmore
add x0, x28, #0xf
sub x0, x0, x27
cmp x0, #0x1e
mov x0, #0x0 // #0
b.ls .Ltmp55  // b.plast
lsr x6, x1, #4
and x1, x1, #0xfffffffffffffff0
.Ltmp53:
ldr q30, [x27, x0]
ldr q31, [x28, x0]
str q30, [x28, x0]
str q31, [x27, x0]
add x0, x0, #0x10
cmp x1, x0
b.ne .Ltmp53  // b.any
cmp x2, x6, lsl #1
b.eq .Ltmp38  // b.none
ldr x2, [x27, x1]
ldr x0, [x28, x1]
str x2, [x28, x1]
str x0, [x27, x1]
b .Ltmp38
.Ltmp54:
mov x0, #0x0 // #0
.Ltmp55:
ldr x6, [x27, x0, lsl #3]
ldr x1, [x28, x0, lsl #3]
str x6, [x28, x0, lsl #3]
str x1, [x27, x0, lsl #3]
add x0, x0, #0x1
sub x1, x2, x0
cmp x1, #0x0
b.le .Ltmp38
ldr x6, [x27, x0, lsl #3]
ldr x1, [x28, x0, lsl #3]
str x6, [x28, x0, lsl #3]
str x1, [x27, x0, lsl #3]
add x0, x0, #0x1
sub x1, x2, x0
cmp x1, #0x0
b.gt .Ltmp55
b .Ltmp38
.Ltmp56:
ldr x0, [sp, #120]
ldr x1, [sp, #152]
cmp x0, x1
b.cs .Ltmp21  // b.hs, b.nlast
.Ltmp57:
ldr x26, [sp, #120]
cmp x21, x26
b.cs .Ltmp64  // b.hs, b.nlast
ldr x0, [sp, #128]
add x27, x26, #0x10
lsr x0, x0, #3
str x0, [sp, #104]
sub x0, x0, #0x5
str x0, [sp, #136]
b .Ltmp60
.Ltmp58:
ldr x2, [x26]
ldur x0, [x27, #-16]
stur x2, [x27, #-16]
str x0, [x26]
.Ltmp59:
sub x27, x27, x25
cmp x26, x21
b.ls .Ltmp64  // b.plast
.Ltmp60:
mov x28, x26
add x26, x26, x20
mov x2, x28
mov x1, x26
mov x0, x22
blr x23
cmp w0, #0x0
b.le .Ltmp64
cbz w24, .Ltmp58
cmp w24, #0x1
b.eq .Ltmp66  // b.none
ldr w0, [sp, #144]
sxtw x4, w0
cmp w0, #0x7
b.le .Ltmp78
ldr w1, [sp, #148]
cmp w1, #0x0
ccmp x26, x27, #0x2, eq // eq = none
b.cc .Ltmp78  // b.lo, b.ul, b.last
cmp w0, #0xf
b.le .Ltmp105
mov x6, x19
mov x0, #0x0 // #0
nop
.Ltmp61:
ldr q30, [x26, x0]
ldr q31, [x28, x0]
str q30, [x28, x0]
str q31, [x26, x0]
add x0, x0, #0x10
cmp x0, x19
b.ne .Ltmp61  // b.any
ldr x1, [sp, #112]
sub x4, x4, x19
add x0, x26, x19
add x5, x28, x19
cmp x1, x19
b.eq .Ltmp59  // b.none
.Ltmp62:
ldr x1, [sp, #112]
sub x7, x1, x6
sub x8, x7, #0x1
cmp x8, #0x6
b.ls .Ltmp63  // b.plast
sub x9, x6, x25
ldr d31, [x28, x6]
and x8, x7, #0xfffffffffffffff8
add x0, x0, x8
add x5, x5, x8
ldr d30, [x28, x9]
sub x4, x4, x8
str d30, [x28, x6]
str d31, [x28, x9]
tst x7, #0x7
b.eq .Ltmp59  // b.none
.Ltmp63:
ldrb w6, [x0]
ldrb w2, [x5]
strb w6, [x5]
strb w2, [x0]
cmp x4, #0x1
b.le .Ltmp59
ldrb w6, [x0, #1]
ldrb w2, [x5, #1]
strb w6, [x5, #1]
strb w2, [x0, #1]
cmp x4, #0x2
b.eq .Ltmp59  // b.none
ldrb w6, [x0, #2]
ldrb w2, [x5, #2]
strb w6, [x5, #2]
strb w2, [x0, #2]
cmp x4, #0x3
b.eq .Ltmp59  // b.none
ldrb w6, [x0, #3]
ldrb w2, [x5, #3]
strb w6, [x5, #3]
strb w2, [x0, #3]
cmp x4, #0x4
b.eq .Ltmp59  // b.none
ldrb w6, [x0, #4]
ldrb w2, [x5, #4]
strb w6, [x5, #4]
strb w2, [x0, #4]
cmp x4, #0x5
b.eq .Ltmp59  // b.none
ldrb w6, [x0, #5]
ldrb w2, [x5, #5]
strb w6, [x5, #5]
strb w2, [x0, #5]
cmp x4, #0x6
b.eq .Ltmp59  // b.none
ldrb w4, [x0, #6]
sub x27, x27, x25
ldrb w2, [x5, #6]
strb w4, [x5, #6]
strb w2, [x0, #6]
cmp x26, x21
b.hi .Ltmp60  // b.pmore
.Ltmp64:
ldr x0, [sp, #120]
ldr x1, [sp, #152]
add x0, x0, x25
str x0, [sp, #120]
cmp x0, x1
b.cc .Ltmp57  // b.lo, b.ul, b.last
ldr x0, [sp, #176]
cbnz x0, .Ltmp22
.Ltmp65:
ldp x19, x20, [sp, #16]
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
ldp x27, x28, [sp, #80]
ldp x29, x30, [sp], #320
ret
.Ltmp66:
ldr x0, [sp, #136]
mov x1, #0xfffffffffffffffa // #-6
movk x1, #0x7fff, lsl #48
cmp x0, x1
b.hi .Ltmp68  // b.pmore
ldr w0, [sp, #148]
cmp w0, #0x0
mov x0, #0x0 // #0
ccmp x26, x27, #0x2, eq // eq = none
b.cc .Ltmp69  // b.lo, b.ul, b.last
ldr x1, [sp, #128]
and x4, x1, #0xfffffffffffffff0
lsr x5, x1, #4
.Ltmp67:
ldr q30, [x26, x0]
ldr q31, [x28, x0]
str q30, [x28, x0]
str q31, [x26, x0]
add x0, x0, #0x10
cmp x4, x0
b.ne .Ltmp67  // b.any
ldr x0, [sp, #104]
cmp x0, x5, lsl #1
b.eq .Ltmp59  // b.none
ldr x5, [x26, x4]
ldr x0, [x28, x4]
str x5, [x28, x4]
str x0, [x26, x4]
b .Ltmp59
.Ltmp68:
mov x0, #0x0 // #0
.Ltmp69:
ldr x5, [x26, x0, lsl #3]
ldr x1, [sp, #104]
ldr x4, [x28, x0, lsl #3]
str x5, [x28, x0, lsl #3]
str x4, [x26, x0, lsl #3]
add x0, x0, #0x1
sub x4, x1, x0
cmp x4, #0x0
b.gt .Ltmp69
b .Ltmp59
.Ltmp70:
mov x0, x26
mov x2, x27
mov x6, #0x0 // #0
b .Ltmp35
.Ltmp71:
ldr x0, [sp, #136]
mov x1, #0xfffffffffffffffa // #-6
movk x1, #0x7fff, lsl #48
cmp x0, x1
b.hi .Ltmp73  // b.pmore
ldr w0, [sp, #148]
cmp w0, #0x0
mov x0, #0x0 // #0
ccmp x26, x27, #0x2, eq // eq = none
b.cc .Ltmp74  // b.lo, b.ul, b.last
ldr x1, [sp, #128]
and x4, x1, #0xfffffffffffffff0
lsr x5, x1, #4
nop
.Ltmp72:
ldr q30, [x26, x0]
ldr q31, [x28, x0]
str q30, [x28, x0]
str q31, [x26, x0]
add x0, x0, #0x10
cmp x4, x0
b.ne .Ltmp72  // b.any
ldr x0, [sp, #104]
cmp x0, x5, lsl #1
b.eq .Ltmp15  // b.none
ldr x5, [x26, x4]
ldr x0, [x28, x4]
str x5, [x28, x4]
str x0, [x26, x4]
b .Ltmp15
.Ltmp73:
mov x0, #0x0 // #0
.Ltmp74:
ldr x5, [x26, x0, lsl #3]
ldr x1, [sp, #104]
ldr x4, [x28, x0, lsl #3]
str x5, [x28, x0, lsl #3]
str x4, [x26, x0, lsl #3]
add x0, x0, #0x1
sub x4, x1, x0
cmp x4, #0x0
b.gt .Ltmp74
b .Ltmp15
.Ltmp75:
mov x0, #0x0 // #0
.Ltmp76:
ldrb w6, [x26, x0]
sub x4, x4, #0x1
ldrb w5, [x28, x0]
strb w6, [x28, x0]
strb w5, [x26, x0]
add x0, x0, #0x1
cmp x4, #0x0
b.gt .Ltmp76
b .Ltmp15
.Ltmp77:
mov x0, x26
mov x5, x28
mov x6, #0x0 // #0
b .Ltmp18
.Ltmp78:
mov x0, #0x0 // #0
.Ltmp79:
ldrb w6, [x26, x0]
sub x4, x4, #0x1
ldrb w5, [x28, x0]
strb w6, [x28, x0]
strb w5, [x26, x0]
add x0, x0, #0x1
cmp x4, #0x0
b.gt .Ltmp79
b .Ltmp59
.Ltmp80:
cmp x27, x25
b.ls .Ltmp21  // b.plast
udiv x0, x27, x25
mov x21, x28
b .Ltmp2
.Ltmp81:
cmp w24, #0x1
b.eq .Ltmp106  // b.none
ldr w1, [sp, #144]
sxtw x2, w1
cmp w1, #0x7
b.le .Ltmp131
ldr x0, [sp, #160]
add x0, x0, #0xf
sub x0, x0, x28
cmp x0, #0x1e
b.ls .Ltmp131  // b.plast
cmp w1, #0xf
b.le .Ltmp141
ldr x1, [sp, #112]
mov x0, #0x0 // #0
and x1, x1, #0xfffffffffffffff0
nop
.Ltmp82:
ldr x3, [sp, #160]
ldr q30, [x28, x0]
ldr q31, [x3, x0]
str q30, [x3, x0]
str q31, [x28, x0]
add x0, x0, #0x10
cmp x1, x0
b.ne .Ltmp82  // b.any
add x6, x3, x1
sub x2, x2, x1
ldr x3, [sp, #112]
add x0, x28, x1
cmp x3, x1
b.eq .Ltmp49  // b.none
.Ltmp83:
ldr x3, [sp, #112]
sub x7, x3, x1
sub x8, x7, #0x1
cmp x8, #0x6
b.ls .Ltmp84  // b.plast
ldr x3, [sp, #160]
and x8, x7, #0xfffffffffffffff8
ldr d30, [x28, x1]
add x0, x0, x8
add x6, x6, x8
sub x2, x2, x8
ldr d31, [x3, x1]
str d30, [x3, x1]
str d31, [x28, x1]
tst x7, #0x7
b.eq .Ltmp49  // b.none
.Ltmp84:
ldrb w7, [x0]
ldrb w1, [x6]
strb w7, [x6]
strb w1, [x0]
cmp x2, #0x1
b.le .Ltmp49
ldrb w7, [x0, #1]
ldrb w1, [x6, #1]
strb w7, [x6, #1]
strb w1, [x0, #1]
cmp x2, #0x2
b.eq .Ltmp49  // b.none
ldrb w7, [x0, #2]
ldrb w1, [x6, #2]
strb w7, [x6, #2]
strb w1, [x0, #2]
cmp x2, #0x3
b.eq .Ltmp49  // b.none
ldrb w7, [x0, #3]
ldrb w1, [x6, #3]
strb w7, [x6, #3]
strb w1, [x0, #3]
cmp x2, #0x4
b.eq .Ltmp49  // b.none
ldrb w7, [x0, #4]
ldrb w1, [x6, #4]
strb w7, [x6, #4]
strb w1, [x0, #4]
cmp x2, #0x5
b.eq .Ltmp49  // b.none
ldrb w7, [x0, #5]
ldrb w1, [x6, #5]
strb w7, [x6, #5]
strb w1, [x0, #5]
cmp x2, #0x6
b.eq .Ltmp49  // b.none
ldrb w2, [x0, #6]
ldrb w1, [x6, #6]
strb w2, [x6, #6]
strb w1, [x0, #6]
b .Ltmp49
.Ltmp85:
mov x0, #0x0 // #0
.Ltmp86:
ldrb w6, [x27, x0]
sub x1, x1, #0x1
ldrb w2, [x28, x0]
strb w6, [x28, x0]
strb w2, [x27, x0]
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp86
b .Ltmp38
.Ltmp87:
sub x6, x28, x0
cmp w24, #0x2
b.ne .Ltmp119  // b.any
sxtw x8, w0
cmp w0, #0x7
b.le .Ltmp137
sub x2, x28, x0
add x7, x21, #0x10
add x2, x2, #0x10
cmp x21, x2
ccmp x6, x7, #0x2, cc // cc = lo, ul, last
b.cc .Ltmp137  // b.lo, b.ul, b.last
mov x9, x8
cmp w0, #0xf
b.le .Ltmp129
and x7, x8, #0xffffffff0
mov x2, #0x0 // #0
.Ltmp88:
ldr q30, [x6, x2]
ldr q31, [x21, x2]
str q30, [x21, x2]
str q31, [x6, x2]
add x2, x2, #0x10
cmp x7, x2
b.ne .Ltmp88  // b.any
add x2, x21, x7
add x6, x6, x7
sub x8, x8, x7
mov x10, x2
cmp x9, x7
b.eq .Ltmp91  // b.none
sub x9, x9, x7
sub x11, x9, #0x1
cmp x11, #0x6
b.ls .Ltmp90  // b.plast
.Ltmp89:
sub x7, x7, x0
ldr d31, [x2]
and x0, x9, #0xfffffffffffffff8
add x6, x6, x0
add x10, x10, x0
ldr d30, [x28, x7]
sub x8, x8, x0
str d30, [x2]
str d31, [x28, x7]
tst x9, #0x7
b.eq .Ltmp91  // b.none
.Ltmp90:
ldrb w2, [x6]
ldrb w0, [x10]
strb w2, [x10]
strb w0, [x6]
cmp x8, #0x1
b.le .Ltmp91
ldrb w2, [x6, #1]
ldrb w0, [x10, #1]
strb w2, [x10, #1]
strb w0, [x6, #1]
cmp x8, #0x2
b.eq .Ltmp91  // b.none
ldrb w2, [x6, #2]
ldrb w0, [x10, #2]
strb w2, [x10, #2]
strb w0, [x6, #2]
cmp x8, #0x3
b.eq .Ltmp91  // b.none
ldrb w2, [x6, #3]
ldrb w0, [x10, #3]
strb w2, [x10, #3]
strb w0, [x6, #3]
cmp x8, #0x4
b.eq .Ltmp91  // b.none
ldrb w2, [x6, #4]
ldrb w0, [x10, #4]
strb w2, [x10, #4]
strb w0, [x6, #4]
cmp x8, #0x5
b.eq .Ltmp91  // b.none
ldrb w2, [x6, #5]
ldrb w0, [x10, #5]
strb w2, [x10, #5]
strb w0, [x6, #5]
cmp x8, #0x6
b.eq .Ltmp91  // b.none
ldrb w2, [x6, #6]
ldrb w0, [x10, #6]
strb w2, [x10, #6]
strb w0, [x6, #6]
.Ltmp91:
ldr x0, [sp, #152]
sub x27, x26, x27
sub x0, x0, x26
sub x0, x0, x25
cmp x0, x27
csel x0, x0, x27, ls // ls = plast
cbz x0, .Ltmp10
ldr x3, [sp, #152]
neg x2, x0
sub x4, x3, x0
.Ltmp92:
sxtw x6, w0
cmp w0, #0x7
b.le .Ltmp135
ldr x3, [sp, #184]
add x7, x28, #0x10
add x2, x2, x3
add x8, x2, #0x10
add x3, x21, x2
add x8, x21, x8
cmp x28, x8
ccmp x7, x3, #0x0, cc // cc = lo, ul, last
b.hi .Ltmp135  // b.pmore
mov x8, x6
cmp w0, #0xf
b.le .Ltmp130
and x7, x6, #0xffffffff0
mov x0, #0x0 // #0
.Ltmp93:
ldr q30, [x3, x0]
ldr q31, [x28, x0]
str q30, [x28, x0]
str q31, [x3, x0]
add x0, x0, #0x10
cmp x7, x0
b.ne .Ltmp93  // b.any
add x0, x28, x7
add x4, x4, x7
sub x6, x6, x7
mov x5, x0
cmp x8, x7
b.eq .Ltmp10  // b.none
sub x8, x8, x7
sub x3, x8, #0x1
cmp x3, #0x6
b.ls .Ltmp95  // b.plast
.Ltmp94:
add x2, x2, x7
ldr d31, [x0]
and x3, x8, #0xfffffffffffffff8
add x4, x4, x3
add x5, x5, x3
ldr d30, [x21, x2]
sub x6, x6, x3
str d30, [x0]
str d31, [x21, x2]
tst x8, #0x7
b.eq .Ltmp10  // b.none
.Ltmp95:
ldrb w2, [x4]
ldrb w0, [x5]
strb w2, [x5]
strb w0, [x4]
cmp x6, #0x1
b.le .Ltmp10
ldrb w2, [x4, #1]
ldrb w0, [x5, #1]
strb w2, [x5, #1]
strb w0, [x4, #1]
cmp x6, #0x2
b.eq .Ltmp10  // b.none
ldrb w2, [x4, #2]
ldrb w0, [x5, #2]
strb w2, [x5, #2]
strb w0, [x4, #2]
cmp x6, #0x3
b.eq .Ltmp10  // b.none
ldrb w2, [x4, #3]
ldrb w0, [x5, #3]
strb w2, [x5, #3]
strb w0, [x4, #3]
cmp x6, #0x4
b.eq .Ltmp10  // b.none
ldrb w2, [x4, #4]
ldrb w0, [x5, #4]
strb w2, [x5, #4]
strb w0, [x4, #4]
cmp x6, #0x5
b.eq .Ltmp10  // b.none
ldrb w2, [x4, #5]
ldrb w0, [x5, #5]
strb w2, [x5, #5]
strb w0, [x4, #5]
cmp x6, #0x6
b.eq .Ltmp10  // b.none
ldrb w2, [x4, #6]
ldrb w0, [x5, #6]
strb w2, [x5, #6]
strb w0, [x4, #6]
b .Ltmp10
.Ltmp96:
mov x0, x22
blr x23
tbnz w0, #31, .Ltmp5
ldr x1, [sp, #104]
mov x2, x28
mov x0, x22
blr x23
tbnz w0, #31, .Ltmp24
.Ltmp97:
ldr x26, [sp, #104]
b .Ltmp5
.Ltmp98:
lsr x2, x0, #3
mov x1, x21
mov x0, x22
mul x28, x2, x25
add x2, x21, x28
str x2, [sp, #104]
add x3, x21, x28, lsl #1
str x3, [sp, #136]
blr x23
ldr x1, [sp, #104]
add x2, x21, x28, lsl #1
tbnz w0, #31, .Ltmp127
mov x0, x22
blr x23
cmp w0, #0x0
b.le .Ltmp115
.Ltmp99:
sub x0, x26, x28
add x1, x26, x28
mov x2, x26
str x0, [sp, #136]
str x1, [sp, #160]
mov x1, x0
mov x0, x22
blr x23
add x2, x26, x28
mov x1, x26
tbnz w0, #31, .Ltmp125
mov x0, x22
blr x23
cmp w0, #0x0
b.le .Ltmp117
.Ltmp100:
lsl x0, x28, #1
sub x1, x27, x0
mov x0, x22
add x28, x1, x28
str x1, [sp, #136]
mov x2, x28
blr x23
mov x2, x27
mov x1, x28
tbnz w0, #31, .Ltmp124
mov x0, x22
blr x23
cmp w0, #0x0
b.gt .Ltmp4
ldr x28, [sp, #136]
mov x2, x27
mov x0, x22
mov x1, x28
blr x23
tbnz w0, #31, .Ltmp4
mov x28, x27
b .Ltmp4
.Ltmp101:
udiv x1, x1, x25
mov x0, x21
mov x4, x23
mov x3, x22
mov x2, x25
bl .Ltmp0
cmp x27, x25
b.ls .Ltmp22  // b.plast
udiv x0, x27, x25
mov x21, x28
b .Ltmp2
.Ltmp102:
ldr x3, [sp, #152]
neg x2, x0
sub x4, x3, x0
cmp w24, #0x2
b.eq .Ltmp92  // b.none
.Ltmp103:
sxtw x0, w0
mov x3, #0xfffffffffffffffa // #-6
movk x3, #0x7fff, lsl #48
lsr x8, x0, #3
sub x6, x8, #0x5
cmp x6, x3
b.hi .Ltmp139  // b.pmore
ldr x3, [sp, #184]
add x6, x28, #0x10
add x2, x2, x3
add x7, x2, #0x10
add x3, x21, x2
add x2, x21, x7
cmp x28, x2
ccmp x6, x3, #0x0, cc // cc = lo, ul, last
b.hi .Ltmp139  // b.pmore
lsr x6, x0, #4
and x0, x0, #0xfffffffffffffff0
mov x2, #0x0 // #0
.Ltmp104:
ldr q30, [x3, x2]
ldr q31, [x28, x2]
str q30, [x28, x2]
str q31, [x3, x2]
add x2, x2, #0x10
cmp x0, x2
b.ne .Ltmp104  // b.any
cmp x8, x6, lsl #1
b.eq .Ltmp10  // b.none
ldr x3, [x4, x0]
ldr x2, [x28, x0]
str x3, [x28, x0]
str x2, [x4, x0]
b .Ltmp10
.Ltmp105:
mov x0, x26
mov x5, x28
mov x6, #0x0 // #0
b .Ltmp62
.Ltmp106:
ldr x3, [sp, #128]
mov x0, #0xfffffffffffffffa // #-6
movk x0, #0x7fff, lsl #48
lsr x2, x3, #3
sub x1, x2, #0x5
cmp x1, x0
b.hi .Ltmp108  // b.pmore
ldr x0, [sp, #160]
add x0, x0, #0xf
sub x0, x0, x28
cmp x0, #0x1e
mov x0, #0x0 // #0
b.ls .Ltmp109  // b.plast
lsr x6, x3, #4
and x1, x3, #0xfffffffffffffff0
.Ltmp107:
ldr x3, [sp, #160]
ldr q30, [x28, x0]
ldr q31, [x3, x0]
str q30, [x3, x0]
str q31, [x28, x0]
add x0, x0, #0x10
cmp x1, x0
b.ne .Ltmp107  // b.any
cmp x2, x6, lsl #1
b.eq .Ltmp49  // b.none
ldr x2, [x28, x1]
ldr x0, [x3, x1]
str x2, [x3, x1]
str x0, [x28, x1]
b .Ltmp49
.Ltmp108:
mov x0, #0x0 // #0
.Ltmp109:
ldr x3, [sp, #160]
ldr x6, [x28, x0, lsl #3]
ldr x1, [x3, x0, lsl #3]
str x6, [x3, x0, lsl #3]
str x1, [x28, x0, lsl #3]
add x0, x0, #0x1
sub x1, x2, x0
cmp x1, #0x0
b.gt .Ltmp109
b .Ltmp49
.Ltmp110:
ldr x3, [sp, #128]
mov x0, #0xfffffffffffffffa // #-6
movk x0, #0x7fff, lsl #48
lsr x2, x3, #3
sub x1, x2, #0x5
cmp x1, x0
b.hi .Ltmp112  // b.pmore
add x0, x21, #0xf
sub x0, x0, x26
cmp x0, #0x1e
mov x0, #0x0 // #0
b.ls .Ltmp113  // b.plast
lsr x5, x3, #4
and x1, x3, #0xfffffffffffffff0
.Ltmp111:
ldr q30, [x26, x0]
ldr q31, [x21, x0]
str q30, [x21, x0]
str q31, [x26, x0]
add x0, x0, #0x10
cmp x1, x0
b.ne .Ltmp111  // b.any
cmp x2, x5, lsl #1
b.eq .Ltmp7  // b.none
ldr x2, [x26, x1]
ldr x0, [x21, x1]
str x2, [x21, x1]
str x0, [x26, x1]
b .Ltmp7
.Ltmp112:
mov x0, #0x0 // #0
.Ltmp113:
ldr x5, [x26, x0, lsl #3]
ldr x1, [x21, x0, lsl #3]
str x5, [x21, x0, lsl #3]
str x1, [x26, x0, lsl #3]
add x0, x0, #0x1
sub x1, x2, x0
cmp x1, #0x0
b.le .Ltmp7
ldr x5, [x26, x0, lsl #3]
ldr x1, [x21, x0, lsl #3]
str x5, [x21, x0, lsl #3]
str x1, [x26, x0, lsl #3]
add x0, x0, #0x1
sub x1, x2, x0
cmp x1, #0x0
b.gt .Ltmp113
b .Ltmp7
.Ltmp114:
mov x0, x27
mov x2, x28
mov x6, #0x0 // #0
b .Ltmp46
.Ltmp115:
add x2, x21, x28, lsl #1
mov x1, x21
mov x0, x22
blr x23
tbnz w0, #31, .Ltmp128
.Ltmp116:
add x0, x21, x28, lsl #1
str x0, [sp, #104]
b .Ltmp99
.Ltmp117:
ldr x1, [sp, #136]
mov x0, x22
ldr x2, [sp, #160]
blr x23
tbnz w0, #31, .Ltmp126
.Ltmp118:
ldr x26, [sp, #160]
b .Ltmp100
.Ltmp119:
sxtw x2, w0
mov x8, #0xfffffffffffffffa // #-6
movk x8, #0x7fff, lsl #48
lsr x7, x2, #3
sub x9, x7, #0x5
cmp x9, x8
b.hi .Ltmp122  // b.pmore
add x8, x6, #0x10
add x0, x21, #0x10
cmp x21, x8
ccmp x6, x0, #0x2, cc // cc = lo, ul, last
mov x0, #0x0 // #0
b.cc .Ltmp123  // b.lo, b.ul, b.last
lsr x8, x2, #4
and x2, x2, #0xfffffffffffffff0
.Ltmp120:
ldr q30, [x6, x0]
ldr q31, [x21, x0]
str q30, [x21, x0]
str q31, [x6, x0]
add x0, x0, #0x10
cmp x2, x0
b.ne .Ltmp120  // b.any
cmp x7, x8, lsl #1
b.eq .Ltmp121  // b.none
ldr x7, [x6, x2]
ldr x0, [x21, x2]
str x7, [x21, x2]
str x0, [x6, x2]
.Ltmp121:
ldr x0, [sp, #152]
sub x27, x26, x27
sub x0, x0, x26
sub x0, x0, x25
cmp x0, x27
csel x0, x0, x27, ls // ls = plast
cbz x0, .Ltmp10
ldr x3, [sp, #152]
neg x2, x0
sub x4, x3, x0
b .Ltmp103
.Ltmp122:
mov x0, #0x0 // #0
.Ltmp123:
ldr x8, [x6, x0, lsl #3]
ldr x2, [x21, x0, lsl #3]
str x8, [x21, x0, lsl #3]
str x2, [x6, x0, lsl #3]
add x0, x0, #0x1
sub x2, x7, x0
cmp x2, #0x0
b.le .Ltmp121
ldr x8, [x6, x0, lsl #3]
ldr x2, [x21, x0, lsl #3]
str x8, [x21, x0, lsl #3]
str x2, [x6, x0, lsl #3]
add x0, x0, #0x1
sub x2, x7, x0
cmp x2, #0x0
b.gt .Ltmp123
b .Ltmp121
.Ltmp124:
mov x0, x22
blr x23
tbnz w0, #31, .Ltmp4
ldr x28, [sp, #136]
mov x2, x27
mov x0, x22
mov x1, x28
blr x23
tbz w0, #31, .Ltmp4
mov x28, x27
b .Ltmp4
.Ltmp125:
mov x0, x22
blr x23
tbnz w0, #31, .Ltmp100
ldr x1, [sp, #136]
mov x0, x22
ldr x2, [sp, #160]
blr x23
tbnz w0, #31, .Ltmp118
.Ltmp126:
ldr x26, [sp, #136]
b .Ltmp100
.Ltmp127:
mov x0, x22
blr x23
tbnz w0, #31, .Ltmp99
add x2, x21, x28, lsl #1
mov x1, x21
mov x0, x22
blr x23
tbnz w0, #31, .Ltmp116
.Ltmp128:
str x21, [sp, #104]
b .Ltmp99
.Ltmp129:
mov x10, x21
mov x2, x21
mov x7, #0x0 // #0
b .Ltmp89
.Ltmp130:
mov x5, x28
mov x0, x28
mov x7, #0x0 // #0
b .Ltmp94
.Ltmp131:
mov x0, #0x0 // #0
.Ltmp132:
ldr x3, [sp, #160]
sub x2, x2, #0x1
ldrb w6, [x28, x0]
ldrb w1, [x3, x0]
strb w6, [x3, x0]
strb w1, [x28, x0]
add x0, x0, #0x1
cmp x2, #0x0
b.gt .Ltmp132
b .Ltmp49
.Ltmp133:
mov x0, #0x0 // #0
.Ltmp134:
ldrb w5, [x26, x0]
sub x2, x2, #0x1
ldrb w1, [x21, x0]
strb w5, [x21, x0]
strb w1, [x26, x0]
add x0, x0, #0x1
cmp x2, #0x0
b.gt .Ltmp134
b .Ltmp7
.Ltmp135:
mov x0, #0x0 // #0
.Ltmp136:
ldrb w3, [x4, x0]
sub x6, x6, #0x1
ldrb w2, [x28, x0]
strb w3, [x28, x0]
strb w2, [x4, x0]
add x0, x0, #0x1
cmp x6, #0x0
b.gt .Ltmp136
b .Ltmp10
.Ltmp137:
mov x0, #0x0 // #0
.Ltmp138:
ldrb w7, [x6, x0]
sub x8, x8, #0x1
ldrb w2, [x21, x0]
strb w7, [x21, x0]
strb w2, [x6, x0]
add x0, x0, #0x1
cmp x8, #0x0
b.gt .Ltmp138
b .Ltmp91
.Ltmp139:
mov x0, #0x0 // #0
.Ltmp140:
ldr x3, [x4, x0, lsl #3]
ldr x2, [x28, x0, lsl #3]
str x3, [x28, x0, lsl #3]
str x2, [x4, x0, lsl #3]
add x0, x0, #0x1
sub x2, x8, x0
cmp x2, #0x0
b.gt .Ltmp140
b .Ltmp10
.Ltmp141:
ldr x6, [sp, #160]
mov x0, x28
mov x1, #0x0 // #0
b .Ltmp83
.Ltmp142:
mov x0, x26
mov x5, x21
mov x1, #0x0 // #0
b .Ltmp27