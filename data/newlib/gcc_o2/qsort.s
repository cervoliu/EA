qsort:
.Ltmp0:
stp x29, x30, [sp, #-256]!
mov x29, sp
stp x23, x24, [sp, #48]
mov x24, x2
orr x2, x0, x2
cmp x24, #0x8
stp x19, x20, [sp, #16]
mov x19, x0
stp x21, x22, [sp, #32]
mov x0, x1
mov x20, x3
stp x25, x26, [sp, #64]
cset w21, ne // ne = any
stp x27, x28, [sp, #80]
tst x2, #0x7
b.eq .Ltmp1  // b.none
mov w21, #0x2 // #2
.Ltmp1:
sxtw x23, w24
str xzr, [sp, #120]
lsr x23, x23, #3
.Ltmp2:
add x1, x19, x24
str x1, [sp, #96]
madd x1, x0, x24, x19
str x1, [sp, #104]
cmp x0, #0x6
b.ls .Ltmp12  // b.plast
.Ltmp3:
lsr x3, x0, #1
sub x2, x0, #0x1
madd x26, x3, x24, x19
madd x27, x2, x24, x19
cmp x0, #0x7
b.eq .Ltmp5  // b.none
mov x22, x27
mov x25, x19
cmp x0, #0x28
b.hi .Ltmp59  // b.pmore
.Ltmp4:
mov x1, x26
mov x0, x25
blr x20
mov x1, x22
tbnz w0, #31, .Ltmp57
mov x0, x26
blr x20
cmp w0, #0x0
b.le .Ltmp28
.Ltmp5:
cbnz w21, .Ltmp30
.Ltmp6:
ldr x1, [x26]
ldr x0, [x19]
str x1, [x19]
str x0, [x26]
.Ltmp7:
ldr x0, [sp, #96]
mov x26, x27
neg x22, x24
mov w25, #0x0 // #0
mov x28, x0
str x0, [sp, #112]
.Ltmp8:
cmp x28, x27
b.ls .Ltmp21  // b.plast
.Ltmp9:
cbz w25, .Ltmp40
ldr x0, [sp, #112]
sub x1, x28, x0
sub x0, x0, x19
cmp x0, x1
csel x0, x0, x1, le
cbnz x0, .Ltmp53
ldr x0, [sp, #104]
sub x22, x26, x27
sub x0, x0, x26
sub x0, x0, x24
cmp x0, x22
csel x0, x0, x22, ls // ls = plast
cbnz x0, .Ltmp65
.Ltmp10:
ldr x0, [sp, #104]
sub x28, x0, x22
cmp x1, x22
b.cc .Ltmp11  // b.lo, b.ul, b.last
mov x2, x22
mov x0, x28
mov x22, x1
mov x28, x19
mov x1, x2
mov x19, x0
.Ltmp11:
cmp x1, x24
b.ls .Ltmp50  // b.plast
ldr x6, [sp, #120]
cmp x6, #0x7
b.hi .Ltmp64  // b.pmore
lsl x2, x6, #4
add x3, sp, #0x80
udiv x0, x1, x24
mov x1, x2
add x4, sp, #0x88
udiv x5, x22, x24
str x28, [x3, x1]
add x1, x19, x24
str x1, [sp, #96]
madd x1, x0, x24, x19
str x1, [sp, #104]
str x5, [x4, x2]
add x2, x6, #0x1
str x2, [sp, #120]
cmp x0, #0x6
b.hi .Ltmp3  // b.pmore
.Ltmp12:
add x0, x19, x24
neg x27, x24
cmp x0, x1
b.cs .Ltmp19  // b.hs, b.nlast
.Ltmp13:
ldr x0, [sp, #96]
cmp x19, x0
b.cs .Ltmp18  // b.hs, b.nlast
mov x22, x0
b .Ltmp16
.Ltmp14:
ldr x1, [x25, x27]
ldr x0, [x25]
str x1, [x25]
str x0, [x25, x27]
.Ltmp15:
cmp x22, x19
b.ls .Ltmp18  // b.plast
.Ltmp16:
mov x25, x22
sub x22, x22, x24
mov x1, x25
mov x0, x22
blr x20
cmp w0, #0x0
b.le .Ltmp18
cbz w21, .Ltmp14
sxtw x1, w24
mov x0, #0x0 // #0
cmp w21, #0x1
b.eq .Ltmp49  // b.none
.Ltmp17:
ldrb w3, [x22, x0]
sub x1, x1, #0x1
ldrb w2, [x25, x0]
strb w3, [x25, x0]
strb w2, [x22, x0]
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp17
cmp x22, x19
b.hi .Ltmp16  // b.pmore
.Ltmp18:
ldp x0, x1, [sp, #96]
add x0, x0, x24
str x0, [sp, #96]
cmp x1, x0
b.hi .Ltmp13  // b.pmore
.Ltmp19:
ldr x0, [sp, #120]
cbz x0, .Ltmp47
.Ltmp20:
ldr x0, [sp, #120]
add x1, sp, #0x88
add x2, sp, #0x80
sub x0, x0, #0x1
str x0, [sp, #120]
lsl x0, x0, #4
ldr x19, [x2, x0]
ldr x0, [x1, x0]
b .Ltmp2
.Ltmp21:
mov x1, x19
mov x0, x28
blr x20
cmp w0, #0x0
b.gt .Ltmp25
b .Ltmp38
.Ltmp22:
ldr x1, [x26]
ldr x0, [x27]
str x1, [x27]
str x0, [x26]
.Ltmp23:
add x26, x26, x22
mov w25, #0x1 // #1
.Ltmp24:
add x27, x27, x22
cmp x28, x27
b.hi .Ltmp9  // b.pmore
.Ltmp25:
mov x1, x19
mov x0, x27
blr x20
cmp w0, #0x0
b.lt .Ltmp32  // b.tstop
b.ne .Ltmp24  // b.any
cbz w21, .Ltmp22
sxtw x1, w24
mov x0, #0x0 // #0
cmp w21, #0x1
b.eq .Ltmp27  // b.none
nop
nop
.Ltmp26:
ldrb w6, [x26, x0]
sub x1, x1, #0x1
ldrb w5, [x27, x0]
strb w6, [x27, x0]
strb w5, [x26, x0]
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp26
b .Ltmp23
.Ltmp27:
ldr x5, [x26, x0, lsl #3]
ldr x1, [x27, x0, lsl #3]
str x5, [x27, x0, lsl #3]
str x1, [x26, x0, lsl #3]
add x0, x0, #0x1
sub x1, x23, x0
cmp x1, #0x0
b.le .Ltmp23
ldr x5, [x26, x0, lsl #3]
ldr x1, [x27, x0, lsl #3]
str x5, [x27, x0, lsl #3]
str x1, [x26, x0, lsl #3]
add x0, x0, #0x1
sub x1, x23, x0
cmp x1, #0x0
b.gt .Ltmp27
b .Ltmp23
.Ltmp28:
mov x1, x22
mov x0, x25
blr x20
tbnz w0, #31, .Ltmp58
.Ltmp29:
mov x26, x22
cbz w21, .Ltmp6
.Ltmp30:
sxtw x1, w24
mov x0, #0x0 // #0
cmp w21, #0x1
b.eq .Ltmp70  // b.none
.Ltmp31:
ldrb w5, [x26, x0]
sub x1, x1, #0x1
ldrb w4, [x19, x0]
strb w5, [x19, x0]
strb w4, [x26, x0]
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp31
b .Ltmp7
.Ltmp32:
cbnz w21, .Ltmp35
ldr x1, [x27]
ldr x0, [x28]
str x1, [x28]
str x0, [x27]
.Ltmp33:
add x27, x27, x22
mov w25, #0x1 // #1
.Ltmp34:
add x28, x28, x24
b .Ltmp8
.Ltmp35:
sxtw x1, w24
mov x0, #0x0 // #0
cmp w21, #0x1
b.eq .Ltmp37  // b.none
.Ltmp36:
ldrb w6, [x27, x0]
sub x1, x1, #0x1
ldrb w5, [x28, x0]
strb w6, [x28, x0]
strb w5, [x27, x0]
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp36
b .Ltmp33
.Ltmp37:
ldr x5, [x27, x0, lsl #3]
ldr x1, [x28, x0, lsl #3]
str x5, [x28, x0, lsl #3]
str x1, [x27, x0, lsl #3]
add x0, x0, #0x1
sub x1, x23, x0
cmp x1, #0x0
b.le .Ltmp33
ldr x5, [x27, x0, lsl #3]
ldr x1, [x28, x0, lsl #3]
str x5, [x28, x0, lsl #3]
str x1, [x27, x0, lsl #3]
add x0, x0, #0x1
sub x1, x23, x0
cmp x1, #0x0
b.gt .Ltmp37
b .Ltmp33
.Ltmp38:
b.ne .Ltmp34  // b.any
cbnz w21, .Ltmp51
ldr x2, [sp, #112]
ldr x1, [x28]
ldr x0, [x2]
str x1, [x2]
str x0, [x28]
.Ltmp39:
ldr x0, [sp, #112]
add x28, x28, x24
mov w25, #0x1 // #1
add x0, x0, x24
str x0, [sp, #112]
b .Ltmp8
.Ltmp40:
ldp x0, x1, [sp, #96]
neg x27, x24
cmp x0, x1
b.cs .Ltmp19  // b.hs, b.nlast
.Ltmp41:
ldr x0, [sp, #96]
cmp x19, x0
b.cs .Ltmp46  // b.hs, b.nlast
mov x22, x0
b .Ltmp44
.Ltmp42:
ldr x1, [x25, x27]
ldr x0, [x25]
str x1, [x25]
str x0, [x25, x27]
.Ltmp43:
cmp x22, x19
b.ls .Ltmp46  // b.plast
.Ltmp44:
mov x25, x22
sub x22, x22, x24
mov x1, x25
mov x0, x22
blr x20
cmp w0, #0x0
b.le .Ltmp46
cbz w21, .Ltmp42
sxtw x1, w24
mov x0, #0x0 // #0
cmp w21, #0x1
b.eq .Ltmp48  // b.none
.Ltmp45:
ldrb w3, [x22, x0]
sub x1, x1, #0x1
ldrb w2, [x25, x0]
strb w3, [x25, x0]
strb w2, [x22, x0]
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp45
cmp x22, x19
b.hi .Ltmp44  // b.pmore
nop
nop
.Ltmp46:
ldp x0, x1, [sp, #96]
add x0, x0, x24
str x0, [sp, #96]
cmp x1, x0
b.hi .Ltmp41  // b.pmore
ldr x0, [sp, #120]
cbnz x0, .Ltmp20
.Ltmp47:
ldp x19, x20, [sp, #16]
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
ldp x27, x28, [sp, #80]
ldp x29, x30, [sp], #256
ret
.Ltmp48:
ldr x2, [x22, x0, lsl #3]
ldr x1, [x25, x0, lsl #3]
str x2, [x25, x0, lsl #3]
str x1, [x22, x0, lsl #3]
add x0, x0, #0x1
sub x1, x23, x0
cmp x1, #0x0
b.le .Ltmp43
ldr x2, [x22, x0, lsl #3]
ldr x1, [x25, x0, lsl #3]
str x2, [x25, x0, lsl #3]
str x1, [x22, x0, lsl #3]
add x0, x0, #0x1
sub x1, x23, x0
cmp x1, #0x0
b.gt .Ltmp48
b .Ltmp43
.Ltmp49:
ldr x2, [x22, x0, lsl #3]
ldr x1, [x25, x0, lsl #3]
str x2, [x25, x0, lsl #3]
str x1, [x22, x0, lsl #3]
add x0, x0, #0x1
sub x1, x23, x0
cmp x1, #0x0
b.le .Ltmp15
ldr x2, [x22, x0, lsl #3]
ldr x1, [x25, x0, lsl #3]
str x2, [x25, x0, lsl #3]
str x1, [x22, x0, lsl #3]
add x0, x0, #0x1
sub x1, x23, x0
cmp x1, #0x0
b.gt .Ltmp49
b .Ltmp15
.Ltmp50:
cmp x22, x24
b.ls .Ltmp19  // b.plast
udiv x0, x22, x24
mov x19, x28
b .Ltmp2
.Ltmp51:
sxtw x1, w24
mov x0, #0x0 // #0
cmp w21, #0x1
b.eq .Ltmp68  // b.none
.Ltmp52:
ldr x2, [sp, #112]
sub x1, x1, #0x1
ldrb w6, [x28, x0]
ldrb w5, [x2, x0]
strb w6, [x2, x0]
strb w5, [x28, x0]
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp52
b .Ltmp39
.Ltmp53:
sub x6, x28, x0
mov x5, #0x0 // #0
sxtw x0, w0
cmp w21, #0x2
b.ne .Ltmp76  // b.any
.Ltmp54:
ldrb w8, [x6, x5]
sub x0, x0, #0x1
ldrb w7, [x19, x5]
strb w8, [x19, x5]
strb w7, [x6, x5]
add x5, x5, #0x1
cmp x0, #0x0
b.gt .Ltmp54
ldr x0, [sp, #104]
sub x22, x26, x27
sub x0, x0, x26
sub x0, x0, x24
cmp x0, x22
csel x0, x0, x22, ls // ls = plast
cbz x0, .Ltmp10
ldr x2, [sp, #104]
sub x3, x2, x0
.Ltmp55:
sxtw x0, w0
mov x2, #0x0 // #0
.Ltmp56:
ldrb w6, [x3, x2]
sub x0, x0, #0x1
ldrb w5, [x28, x2]
strb w6, [x28, x2]
strb w5, [x3, x2]
add x2, x2, #0x1
cmp x0, #0x0
b.gt .Ltmp56
b .Ltmp10
.Ltmp57:
mov x0, x26
blr x20
tbnz w0, #31, .Ltmp5
mov x1, x22
mov x0, x25
blr x20
tbnz w0, #31, .Ltmp29
.Ltmp58:
mov x26, x25
b .Ltmp5
.Ltmp59:
lsr x1, x0, #3
mov x0, x19
mul x22, x1, x24
add x25, x19, x22
lsl x2, x22, #1
mov x1, x25
add x28, x19, x22, lsl #1
str x2, [sp, #112]
blr x20
mov x1, x28
tbnz w0, #31, .Ltmp78
mov x0, x25
blr x20
cmp w0, #0x0
b.le .Ltmp74
.Ltmp60:
add x0, x26, x22
sub x28, x26, x22
mov x1, x26
str x0, [sp, #112]
mov x0, x28
blr x20
add x1, x26, x22
tbnz w0, #31, .Ltmp80
.Ltmp61:
mov x0, x26
blr x20
cmp w0, #0x0
b.le .Ltmp72
.Ltmp62:
lsl x0, x22, #1
sub x28, x27, x0
add x22, x28, x22
mov x0, x28
mov x1, x22
blr x20
mov x1, x27
tbnz w0, #31, .Ltmp82
.Ltmp63:
mov x0, x22
blr x20
cmp w0, #0x0
b.gt .Ltmp4
mov x1, x27
mov x0, x28
mov x22, x28
blr x20
tbnz w0, #31, .Ltmp4
mov x22, x27
b .Ltmp4
.Ltmp64:
udiv x1, x1, x24
mov x0, x19
mov x3, x20
mov x2, x24
bl .Ltmp0
cmp x22, x24
b.ls .Ltmp20  // b.plast
udiv x0, x22, x24
mov x19, x28
b .Ltmp2
.Ltmp65:
ldr x2, [sp, #104]
sub x3, x2, x0
cmp w21, #0x2
b.eq .Ltmp55  // b.none
.Ltmp66:
sxtw x0, w0
mov x2, #0x0 // #0
lsr x0, x0, #3
.Ltmp67:
ldr x6, [x3, x2, lsl #3]
ldr x5, [x28, x2, lsl #3]
str x6, [x28, x2, lsl #3]
str x5, [x3, x2, lsl #3]
add x2, x2, #0x1
sub x5, x0, x2
cmp x5, #0x0
b.gt .Ltmp67
b .Ltmp10
.Ltmp68:
lsr x1, x1, #3
nop
nop
.Ltmp69:
ldr x2, [sp, #112]
ldr x6, [x28, x0, lsl #3]
ldr x5, [x2, x0, lsl #3]
str x6, [x2, x0, lsl #3]
str x5, [x28, x0, lsl #3]
add x0, x0, #0x1
sub x5, x1, x0
cmp x5, #0x0
b.gt .Ltmp69
b .Ltmp39
.Ltmp70:
lsr x1, x1, #3
.Ltmp71:
ldr x5, [x26, x0, lsl #3]
ldr x4, [x19, x0, lsl #3]
str x5, [x19, x0, lsl #3]
str x4, [x26, x0, lsl #3]
add x0, x0, #0x1
sub x4, x1, x0
cmp x4, #0x0
b.gt .Ltmp71
b .Ltmp7
.Ltmp72:
ldr x1, [sp, #112]
mov x0, x28
blr x20
tbnz w0, #31, .Ltmp81
.Ltmp73:
ldr x26, [sp, #112]
b .Ltmp62
.Ltmp74:
mov x1, x28
mov x0, x19
blr x20
tbnz w0, #31, .Ltmp79
.Ltmp75:
mov x25, x28
b .Ltmp60
.Ltmp76:
lsr x0, x0, #3
.Ltmp77:
ldr x8, [x6, x5, lsl #3]
ldr x7, [x19, x5, lsl #3]
str x8, [x19, x5, lsl #3]
str x7, [x6, x5, lsl #3]
add x5, x5, #0x1
sub x7, x0, x5
cmp x7, #0x0
b.gt .Ltmp77
ldr x0, [sp, #104]
sub x22, x26, x27
sub x0, x0, x26
sub x0, x0, x24
cmp x0, x22
csel x0, x0, x22, ls // ls = plast
cbz x0, .Ltmp10
ldr x2, [sp, #104]
sub x3, x2, x0
b .Ltmp66
.Ltmp78:
mov x0, x25
blr x20
tbnz w0, #31, .Ltmp60
mov x1, x28
mov x0, x19
blr x20
tbnz w0, #31, .Ltmp75
.Ltmp79:
add x0, x26, x22
sub x28, x26, x22
mov x1, x26
str x0, [sp, #112]
mov x0, x28
blr x20
mov x25, x19
add x1, x26, x22
tbz w0, #31, .Ltmp61
.Ltmp80:
mov x0, x26
blr x20
tbnz w0, #31, .Ltmp62
ldr x1, [sp, #112]
mov x0, x28
blr x20
tbnz w0, #31, .Ltmp73
.Ltmp81:
lsl x0, x22, #1
mov x26, x28
sub x28, x27, x0
add x22, x28, x22
mov x0, x28
mov x1, x22
blr x20
mov x1, x27
tbz w0, #31, .Ltmp63
.Ltmp82:
mov x0, x22
blr x20
tbnz w0, #31, .Ltmp4
mov x1, x27
mov x0, x28
mov x22, x28
blr x20
tbz w0, #31, .Ltmp4
mov x22, x27
b .Ltmp4