__bsd_qsort_r:
.Ltmp0:
stp x29, x30, [sp, #-272]!
mov x29, sp
stp x25, x26, [sp, #64]
mov x25, x2
orr x2, x0, x2
cmp x25, #0x8
stp x19, x20, [sp, #16]
mov x19, x0
stp x21, x22, [sp, #32]
mov x0, x1
mov x20, x3
stp x23, x24, [sp, #48]
mov x21, x4
cset w22, ne // ne = any
stp x27, x28, [sp, #80]
tst x2, #0x7
b.eq .Ltmp1  // b.none
mov w22, #0x2 // #2
.Ltmp1:
sxtw x24, w25
str xzr, [sp, #136]
lsr x24, x24, #3
nop
nop
nop
.Ltmp2:
add x1, x19, x25
str x1, [sp, #112]
madd x1, x0, x25, x19
str x1, [sp, #120]
cmp x0, #0x6
b.ls .Ltmp12  // b.plast
.Ltmp3:
lsr x4, x0, #1
sub x3, x0, #0x1
madd x26, x4, x25, x19
madd x27, x3, x25, x19
cmp x0, #0x7
b.eq .Ltmp5  // b.none
str x19, [sp, #104]
mov x23, x27
cmp x0, #0x28
b.hi .Ltmp59  // b.pmore
.Ltmp4:
ldr x28, [sp, #104]
mov x2, x26
mov x0, x20
mov x1, x28
blr x21
mov x2, x23
mov x1, x26
tbnz w0, #31, .Ltmp57
mov x0, x20
blr x21
cmp w0, #0x0
b.le .Ltmp21
.Ltmp5:
cbnz w22, .Ltmp23
.Ltmp6:
ldr x1, [x26]
ldr x0, [x19]
str x1, [x19]
str x0, [x26]
.Ltmp7:
ldr x0, [sp, #112]
mov x26, x27
neg x23, x25
str wzr, [sp, #104]
mov x28, x0
str x0, [sp, #128]
nop
.Ltmp8:
cmp x28, x27
b.ls .Ltmp25  // b.plast
.Ltmp9:
ldr w0, [sp, #104]
cbz w0, .Ltmp40
ldr x0, [sp, #128]
sub x1, x28, x0
sub x0, x0, x19
cmp x0, x1
csel x0, x0, x1, le
cbnz x0, .Ltmp53
ldr x0, [sp, #120]
sub x23, x26, x27
sub x0, x0, x26
sub x0, x0, x25
cmp x0, x23
csel x0, x0, x23, ls // ls = plast
cbnz x0, .Ltmp63
.Ltmp10:
ldr x0, [sp, #120]
sub x26, x0, x23
cmp x1, x23
b.cc .Ltmp11  // b.lo, b.ul, b.last
mov x2, x23
mov x0, x26
mov x23, x1
mov x26, x19
mov x1, x2
mov x19, x0
.Ltmp11:
cmp x1, x25
b.ls .Ltmp50  // b.plast
ldr x6, [sp, #136]
cmp x6, #0x7
b.hi .Ltmp62  // b.pmore
lsl x2, x6, #4
add x3, sp, #0x90
udiv x0, x1, x25
mov x1, x2
add x4, sp, #0x98
udiv x5, x23, x25
str x26, [x3, x1]
add x1, x19, x25
str x1, [sp, #112]
madd x1, x0, x25, x19
str x1, [sp, #120]
str x5, [x4, x2]
add x2, x6, #0x1
str x2, [sp, #136]
cmp x0, #0x6
b.hi .Ltmp3  // b.pmore
.Ltmp12:
add x0, x19, x25
neg x28, x25
cmp x0, x1
b.cs .Ltmp19  // b.hs, b.nlast
.Ltmp13:
ldr x0, [sp, #112]
cmp x19, x0
b.cs .Ltmp18  // b.hs, b.nlast
mov x23, x0
b .Ltmp16
.Ltmp14:
ldr x1, [x26, x28]
ldr x0, [x26]
str x1, [x26]
str x0, [x26, x28]
.Ltmp15:
cmp x23, x19
b.ls .Ltmp18  // b.plast
.Ltmp16:
mov x26, x23
sub x23, x23, x25
mov x2, x26
mov x1, x23
mov x0, x20
blr x21
cmp w0, #0x0
b.le .Ltmp18
cbz w22, .Ltmp14
sxtw x1, w25
mov x0, #0x0 // #0
cmp w22, #0x1
b.eq .Ltmp49  // b.none
.Ltmp17:
ldrb w3, [x23, x0]
sub x1, x1, #0x1
ldrb w2, [x26, x0]
strb w3, [x26, x0]
strb w2, [x23, x0]
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp17
cmp x23, x19
b.hi .Ltmp16  // b.pmore
nop
nop
.Ltmp18:
ldp x0, x1, [sp, #112]
add x0, x0, x25
str x0, [sp, #112]
cmp x1, x0
b.hi .Ltmp13  // b.pmore
.Ltmp19:
ldr x0, [sp, #136]
cbz x0, .Ltmp47
.Ltmp20:
ldr x0, [sp, #136]
add x1, sp, #0x98
add x2, sp, #0x90
sub x0, x0, #0x1
str x0, [sp, #136]
lsl x0, x0, #4
ldr x19, [x2, x0]
ldr x0, [x1, x0]
b .Ltmp2
.Ltmp21:
ldr x1, [sp, #104]
mov x2, x23
mov x0, x20
blr x21
tbnz w0, #31, .Ltmp58
.Ltmp22:
mov x26, x23
cbz w22, .Ltmp6
.Ltmp23:
sxtw x1, w25
mov x0, #0x0 // #0
cmp w22, #0x1
b.eq .Ltmp68  // b.none
.Ltmp24:
ldrb w5, [x26, x0]
sub x1, x1, #0x1
ldrb w2, [x19, x0]
strb w5, [x19, x0]
strb w2, [x26, x0]
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp24
b .Ltmp7
.Ltmp25:
mov x2, x19
mov x1, x28
mov x0, x20
blr x21
cmp w0, #0x0
b.gt .Ltmp29
b .Ltmp38
.Ltmp26:
ldr x1, [x26]
ldr x0, [x27]
str x1, [x27]
str x0, [x26]
.Ltmp27:
add x26, x26, x23
mov w0, #0x1 // #1
str w0, [sp, #104]
.Ltmp28:
add x27, x27, x23
cmp x28, x27
b.hi .Ltmp9  // b.pmore
.Ltmp29:
mov x2, x19
mov x1, x27
mov x0, x20
blr x21
cmp w0, #0x0
b.lt .Ltmp32  // b.tstop
b.ne .Ltmp28  // b.any
cbz w22, .Ltmp26
sxtw x1, w25
mov x0, #0x0 // #0
cmp w22, #0x1
b.eq .Ltmp31  // b.none
.Ltmp30:
ldrb w6, [x26, x0]
sub x1, x1, #0x1
ldrb w2, [x27, x0]
strb w6, [x27, x0]
strb w2, [x26, x0]
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp30
b .Ltmp27
.Ltmp31:
ldr x2, [x26, x0, lsl #3]
ldr x1, [x27, x0, lsl #3]
str x2, [x27, x0, lsl #3]
str x1, [x26, x0, lsl #3]
add x0, x0, #0x1
sub x1, x24, x0
cmp x1, #0x0
b.le .Ltmp27
ldr x2, [x26, x0, lsl #3]
ldr x1, [x27, x0, lsl #3]
str x2, [x27, x0, lsl #3]
str x1, [x26, x0, lsl #3]
add x0, x0, #0x1
sub x1, x24, x0
cmp x1, #0x0
b.gt .Ltmp31
b .Ltmp27
.Ltmp32:
cbnz w22, .Ltmp35
ldr x1, [x27]
ldr x0, [x28]
str x1, [x28]
str x0, [x27]
.Ltmp33:
add x27, x27, x23
mov w0, #0x1 // #1
str w0, [sp, #104]
.Ltmp34:
add x28, x28, x25
b .Ltmp8
.Ltmp35:
sxtw x1, w25
mov x0, #0x0 // #0
cmp w22, #0x1
b.eq .Ltmp37  // b.none
.Ltmp36:
ldrb w6, [x27, x0]
sub x1, x1, #0x1
ldrb w2, [x28, x0]
strb w6, [x28, x0]
strb w2, [x27, x0]
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp36
b .Ltmp33
.Ltmp37:
ldr x2, [x27, x0, lsl #3]
ldr x1, [x28, x0, lsl #3]
str x2, [x28, x0, lsl #3]
str x1, [x27, x0, lsl #3]
add x0, x0, #0x1
sub x1, x24, x0
cmp x1, #0x0
b.le .Ltmp33
ldr x2, [x27, x0, lsl #3]
ldr x1, [x28, x0, lsl #3]
str x2, [x28, x0, lsl #3]
str x1, [x27, x0, lsl #3]
add x0, x0, #0x1
sub x1, x24, x0
cmp x1, #0x0
b.gt .Ltmp37
b .Ltmp33
.Ltmp38:
b.ne .Ltmp34  // b.any
cbnz w22, .Ltmp51
ldr x2, [sp, #128]
ldr x1, [x28]
ldr x0, [x2]
str x1, [x2]
str x0, [x28]
.Ltmp39:
ldr x0, [sp, #128]
add x28, x28, x25
add x0, x0, x25
str x0, [sp, #128]
mov w0, #0x1 // #1
str w0, [sp, #104]
b .Ltmp8
.Ltmp40:
ldp x0, x1, [sp, #112]
neg x28, x25
cmp x0, x1
b.cs .Ltmp19  // b.hs, b.nlast
.Ltmp41:
ldr x0, [sp, #112]
cmp x19, x0
b.cs .Ltmp46  // b.hs, b.nlast
mov x23, x0
b .Ltmp44
.Ltmp42:
ldr x1, [x26, x28]
ldr x0, [x26]
str x1, [x26]
str x0, [x26, x28]
.Ltmp43:
cmp x23, x19
b.ls .Ltmp46  // b.plast
.Ltmp44:
mov x26, x23
sub x23, x23, x25
mov x2, x26
mov x1, x23
mov x0, x20
blr x21
cmp w0, #0x0
b.le .Ltmp46
cbz w22, .Ltmp42
sxtw x1, w25
mov x0, #0x0 // #0
cmp w22, #0x1
b.eq .Ltmp48  // b.none
nop
nop
nop
.Ltmp45:
ldrb w3, [x23, x0]
sub x1, x1, #0x1
ldrb w2, [x26, x0]
strb w3, [x26, x0]
strb w2, [x23, x0]
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp45
cmp x23, x19
b.hi .Ltmp44  // b.pmore
.Ltmp46:
ldp x0, x1, [sp, #112]
add x0, x0, x25
str x0, [sp, #112]
cmp x1, x0
b.hi .Ltmp41  // b.pmore
ldr x0, [sp, #136]
cbnz x0, .Ltmp20
.Ltmp47:
ldp x19, x20, [sp, #16]
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
ldp x27, x28, [sp, #80]
ldp x29, x30, [sp], #272
ret
.Ltmp48:
ldr x2, [x23, x0, lsl #3]
ldr x1, [x26, x0, lsl #3]
str x2, [x26, x0, lsl #3]
str x1, [x23, x0, lsl #3]
add x0, x0, #0x1
sub x1, x24, x0
cmp x1, #0x0
b.le .Ltmp43
ldr x2, [x23, x0, lsl #3]
ldr x1, [x26, x0, lsl #3]
str x2, [x26, x0, lsl #3]
str x1, [x23, x0, lsl #3]
add x0, x0, #0x1
sub x1, x24, x0
cmp x1, #0x0
b.gt .Ltmp48
b .Ltmp43
.Ltmp49:
ldr x2, [x23, x0, lsl #3]
ldr x1, [x26, x0, lsl #3]
str x2, [x26, x0, lsl #3]
str x1, [x23, x0, lsl #3]
add x0, x0, #0x1
sub x1, x24, x0
cmp x1, #0x0
b.le .Ltmp15
ldr x2, [x23, x0, lsl #3]
ldr x1, [x26, x0, lsl #3]
str x2, [x26, x0, lsl #3]
str x1, [x23, x0, lsl #3]
add x0, x0, #0x1
sub x1, x24, x0
cmp x1, #0x0
b.gt .Ltmp49
b .Ltmp15
.Ltmp50:
cmp x23, x25
b.ls .Ltmp19  // b.plast
udiv x0, x23, x25
mov x19, x26
b .Ltmp2
.Ltmp51:
sxtw x1, w25
mov x0, #0x0 // #0
cmp w22, #0x1
b.eq .Ltmp66  // b.none
.Ltmp52:
ldr x3, [sp, #128]
sub x1, x1, #0x1
ldrb w6, [x28, x0]
ldrb w2, [x3, x0]
strb w6, [x3, x0]
strb w2, [x28, x0]
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp52
b .Ltmp39
.Ltmp53:
sub x6, x28, x0
mov x2, #0x0 // #0
sxtw x0, w0
cmp w22, #0x2
b.ne .Ltmp74  // b.any
.Ltmp54:
ldrb w8, [x6, x2]
sub x0, x0, #0x1
ldrb w7, [x19, x2]
strb w8, [x19, x2]
strb w7, [x6, x2]
add x2, x2, #0x1
cmp x0, #0x0
b.gt .Ltmp54
ldr x0, [sp, #120]
sub x23, x26, x27
sub x0, x0, x26
sub x0, x0, x25
cmp x0, x23
csel x0, x0, x23, ls // ls = plast
cbz x0, .Ltmp10
ldr x2, [sp, #120]
sub x3, x2, x0
.Ltmp55:
sxtw x0, w0
mov x2, #0x0 // #0
nop
nop
nop
.Ltmp56:
ldrb w6, [x3, x2]
sub x0, x0, #0x1
ldrb w4, [x28, x2]
strb w6, [x28, x2]
strb w4, [x3, x2]
add x2, x2, #0x1
cmp x0, #0x0
b.gt .Ltmp56
b .Ltmp10
.Ltmp57:
mov x0, x20
blr x21
tbnz w0, #31, .Ltmp5
mov x2, x23
mov x1, x28
mov x0, x20
blr x21
tbnz w0, #31, .Ltmp22
.Ltmp58:
ldr x26, [sp, #104]
b .Ltmp5
.Ltmp59:
lsr x2, x0, #3
mov x1, x19
mov x0, x20
mul x23, x2, x25
add x2, x19, x23
str x2, [sp, #104]
lsl x3, x23, #1
add x28, x19, x23, lsl #1
str x3, [sp, #128]
blr x21
ldr x1, [sp, #104]
mov x2, x28
tbnz w0, #31, .Ltmp76
mov x0, x20
blr x21
cmp w0, #0x0
b.le .Ltmp72
.Ltmp60:
sub x0, x26, x23
mov x2, x26
mov x1, x0
add x28, x26, x23
str x0, [sp, #128]
mov x0, x20
blr x21
mov x2, x28
mov x1, x26
tbnz w0, #31, .Ltmp79
mov x0, x20
blr x21
cmp w0, #0x0
b.le .Ltmp70
.Ltmp61:
lsl x0, x23, #1
sub x28, x27, x0
mov x0, x20
add x23, x28, x23
mov x1, x28
mov x2, x23
blr x21
mov x2, x27
mov x1, x23
tbnz w0, #31, .Ltmp78
mov x0, x20
blr x21
cmp w0, #0x0
b.gt .Ltmp4
mov x2, x27
mov x1, x28
mov x0, x20
mov x23, x28
blr x21
tbnz w0, #31, .Ltmp4
mov x23, x27
b .Ltmp4
.Ltmp62:
udiv x1, x1, x25
mov x0, x19
mov x4, x21
mov x3, x20
mov x2, x25
bl .Ltmp0
cmp x23, x25
b.ls .Ltmp20  // b.plast
udiv x0, x23, x25
mov x19, x26
b .Ltmp2
.Ltmp63:
ldr x2, [sp, #120]
sub x3, x2, x0
cmp w22, #0x2
b.eq .Ltmp55  // b.none
.Ltmp64:
sxtw x0, w0
mov x2, #0x0 // #0
lsr x0, x0, #3
.Ltmp65:
ldr x6, [x3, x2, lsl #3]
ldr x4, [x28, x2, lsl #3]
str x6, [x28, x2, lsl #3]
str x4, [x3, x2, lsl #3]
add x2, x2, #0x1
sub x4, x0, x2
cmp x4, #0x0
b.gt .Ltmp65
b .Ltmp10
.Ltmp66:
lsr x1, x1, #3
.Ltmp67:
ldr x3, [sp, #128]
ldr x6, [x28, x0, lsl #3]
ldr x2, [x3, x0, lsl #3]
str x6, [x3, x0, lsl #3]
str x2, [x28, x0, lsl #3]
add x0, x0, #0x1
sub x2, x1, x0
cmp x2, #0x0
b.gt .Ltmp67
b .Ltmp39
.Ltmp68:
lsr x1, x1, #3
nop
.Ltmp69:
ldr x5, [x26, x0, lsl #3]
ldr x2, [x19, x0, lsl #3]
str x5, [x19, x0, lsl #3]
str x2, [x26, x0, lsl #3]
add x0, x0, #0x1
sub x2, x1, x0
cmp x2, #0x0
b.gt .Ltmp69
b .Ltmp7
.Ltmp70:
ldr x1, [sp, #128]
mov x2, x28
mov x0, x20
blr x21
tbnz w0, #31, .Ltmp80
.Ltmp71:
mov x26, x28
b .Ltmp61
.Ltmp72:
mov x2, x28
mov x1, x19
mov x0, x20
blr x21
tbnz w0, #31, .Ltmp77
.Ltmp73:
str x28, [sp, #104]
b .Ltmp60
.Ltmp74:
lsr x0, x0, #3
.Ltmp75:
ldr x8, [x6, x2, lsl #3]
ldr x7, [x19, x2, lsl #3]
str x8, [x19, x2, lsl #3]
str x7, [x6, x2, lsl #3]
add x2, x2, #0x1
sub x7, x0, x2
cmp x7, #0x0
b.gt .Ltmp75
ldr x0, [sp, #120]
sub x23, x26, x27
sub x0, x0, x26
sub x0, x0, x25
cmp x0, x23
csel x0, x0, x23, ls // ls = plast
cbz x0, .Ltmp10
ldr x2, [sp, #120]
sub x3, x2, x0
b .Ltmp64
.Ltmp76:
mov x0, x20
blr x21
tbnz w0, #31, .Ltmp60
mov x2, x28
mov x1, x19
mov x0, x20
blr x21
tbnz w0, #31, .Ltmp73
.Ltmp77:
str x19, [sp, #104]
b .Ltmp60
.Ltmp78:
mov x0, x20
blr x21
tbnz w0, #31, .Ltmp4
mov x2, x27
mov x1, x28
mov x0, x20
mov x23, x28
blr x21
tbz w0, #31, .Ltmp4
mov x23, x27
b .Ltmp4
.Ltmp79:
mov x0, x20
blr x21
tbnz w0, #31, .Ltmp61
ldr x1, [sp, #128]
mov x2, x28
mov x0, x20
blr x21
tbnz w0, #31, .Ltmp71
.Ltmp80:
ldr x26, [sp, #128]
b .Ltmp61