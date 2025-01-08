__bsd_qsort_r:
.Ltmp0:
stp x29, x30, [sp, #-272]!
mov x29, sp
stp x19, x20, [sp, #16]
stp x21, x22, [sp, #32]
stp x23, x24, [sp, #48]
stp x25, x26, [sp, #64]
stp x27, x28, [sp, #80]
mov x23, x0
str x1, [sp, #120]
mov x21, x2
mov x24, x3
mov x25, x4
orr x0, x0, x2
mov w26, #0x2 // #2
tst x0, #0x7
b.eq .Ltmp2  // b.none
.Ltmp1:
str w21, [sp, #108]
sxtw x27, w21
lsr x27, x27, #3
str xzr, [sp, #136]
b .Ltmp68
.Ltmp2:
cmp x2, #0x8
cset w26, ne // ne = any
b .Ltmp1
.Ltmp3:
add x22, x23, x21
madd x28, x0, x21, x23
cmp x22, x28
b.cc .Ltmp10  // b.lo, b.ul, b.last
b .Ltmp66
.Ltmp4:
ldrsw x1, [sp, #108]
mov x0, #0x0 // #0
cmp w26, #0x1
b.le .Ltmp8
.Ltmp5:
ldrb w2, [x20, x0]
ldrb w3, [x19, x0]
strb w3, [x20, x0]
strb w2, [x19, x0]
sub x1, x1, #0x1
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp5
.Ltmp6:
cmp x19, x23
b.ls .Ltmp9  // b.plast
.Ltmp7:
mov x20, x19
sub x19, x19, x21
mov x2, x20
mov x1, x19
mov x0, x24
blr x25
cmp w0, #0x0
b.le .Ltmp9
cbnz w26, .Ltmp4
ldr x0, [x19, x21]
ldr x1, [x19]
str x1, [x19, x21]
str x0, [x19]
b .Ltmp6
.Ltmp8:
ldr x1, [x20, x0, lsl #3]
ldr x2, [x19, x0, lsl #3]
str x2, [x20, x0, lsl #3]
str x1, [x19, x0, lsl #3]
add x0, x0, #0x1
sub x1, x27, x0
cmp x1, #0x0
b.gt .Ltmp8
b .Ltmp6
.Ltmp9:
add x22, x22, x21
cmp x22, x28
b.cs .Ltmp66  // b.hs, b.nlast
.Ltmp10:
mov x19, x22
cmp x23, x22
b.cc .Ltmp7  // b.lo, b.ul, b.last
b .Ltmp9
.Ltmp11:
lsr x0, x1, #3
mul x28, x0, x21
add x22, x23, x28
lsl x0, x28, #1
str x0, [sp, #128]
add x0, x23, x28, lsl #1
str x0, [sp, #96]
mov x2, x22
mov x1, x23
mov x0, x24
blr x25
tbnz w0, #31, .Ltmp14
ldr x2, [sp, #96]
mov x1, x22
mov x0, x24
blr x25
cmp w0, #0x0
b.le .Ltmp15
.Ltmp12:
sub x0, x19, x28
add x1, x19, x28
str x1, [sp, #96]
mov x2, x19
str x0, [sp, #112]
mov x1, x0
mov x0, x24
blr x25
tbnz w0, #31, .Ltmp16
ldr x2, [sp, #96]
mov x1, x19
mov x0, x24
blr x25
cmp w0, #0x0
b.le .Ltmp17
.Ltmp13:
ldr x0, [sp, #128]
sub x0, x20, x0
add x28, x0, x28
mov x2, x28
str x0, [sp, #96]
mov x1, x0
mov x0, x24
blr x25
tbnz w0, #31, .Ltmp18
mov x2, x20
mov x1, x28
mov x0, x24
blr x25
cmp w0, #0x0
b.le .Ltmp19
mov x20, x28
b .Ltmp69
.Ltmp14:
ldr x2, [sp, #96]
mov x1, x22
mov x0, x24
blr x25
tbnz w0, #31, .Ltmp12
ldr x22, [sp, #96]
mov x2, x22
mov x1, x23
mov x0, x24
blr x25
cmp w0, #0x0
csel x22, x23, x22, ge // ge = tcont
b .Ltmp12
.Ltmp15:
ldr x22, [sp, #96]
mov x2, x22
mov x1, x23
mov x0, x24
blr x25
cmp w0, #0x0
csel x22, x22, x23, ge // ge = tcont
b .Ltmp12
.Ltmp16:
ldr x2, [sp, #96]
mov x1, x19
mov x0, x24
blr x25
tbnz w0, #31, .Ltmp13
ldr x2, [sp, #96]
ldr x19, [sp, #112]
mov x1, x19
mov x0, x24
blr x25
cmp w0, #0x0
ldr x1, [sp, #96]
csel x19, x19, x1, ge // ge = tcont
b .Ltmp13
.Ltmp17:
ldr x19, [sp, #96]
mov x2, x19
ldr x1, [sp, #112]
mov x0, x24
blr x25
cmp w0, #0x0
ldr x1, [sp, #112]
csel x19, x19, x1, ge // ge = tcont
b .Ltmp13
.Ltmp18:
mov x2, x20
mov x1, x28
mov x0, x24
blr x25
tbnz w0, #31, .Ltmp20
mov x2, x20
ldr x28, [sp, #96]
mov x1, x28
mov x0, x24
blr x25
cmp w0, #0x0
csel x20, x20, x28, lt // lt = tstop
b .Ltmp69
.Ltmp19:
mov x2, x20
ldr x28, [sp, #96]
mov x1, x28
mov x0, x24
blr x25
cmp w0, #0x0
csel x20, x20, x28, ge // ge = tcont
b .Ltmp69
.Ltmp20:
mov x20, x28
b .Ltmp69
.Ltmp21:
mov x2, x20
mov x1, x19
mov x0, x24
blr x25
tbnz w0, #31, .Ltmp70
mov x2, x20
mov x1, x22
mov x0, x24
blr x25
cmp w0, #0x0
csel x19, x22, x20, ge // ge = tcont
b .Ltmp70
.Ltmp22:
mov x2, x20
mov x1, x22
mov x0, x24
blr x25
cmp w0, #0x0
csel x19, x20, x22, ge // ge = tcont
b .Ltmp70
.Ltmp23:
ldrsw x1, [sp, #108]
mov x0, #0x0 // #0
cmp w26, #0x1
b.le .Ltmp25
.Ltmp24:
ldrb w2, [x23, x0]
ldrb w3, [x19, x0]
strb w3, [x23, x0]
strb w2, [x19, x0]
sub x1, x1, #0x1
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp24
b .Ltmp71
.Ltmp25:
ldr x1, [x23, x0, lsl #3]
ldr x2, [x19, x0, lsl #3]
str x2, [x23, x0, lsl #3]
str x1, [x19, x0, lsl #3]
add x0, x0, #0x1
sub x1, x27, x0
cmp x1, #0x0
b.gt .Ltmp25
b .Ltmp71
.Ltmp26:
ldrsw x1, [sp, #108]
mov x0, #0x0 // #0
cmp w26, #0x1
b.le .Ltmp28
.Ltmp27:
ldr x4, [sp, #112]
ldrb w2, [x4, x0]
ldrb w3, [x22, x0]
strb w3, [x4, x0]
strb w2, [x22, x0]
sub x1, x1, #0x1
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp27
b .Ltmp39
.Ltmp28:
ldr x2, [sp, #112]
ldr x1, [x2, x0, lsl #3]
ldr x3, [x22, x0, lsl #3]
str x3, [x2, x0, lsl #3]
str x1, [x22, x0, lsl #3]
add x0, x0, #0x1
sub x1, x27, x0
cmp x1, #0x0
b.gt .Ltmp28
b .Ltmp39
.Ltmp29:
ldrsw x1, [sp, #108]
mov x0, #0x0 // #0
cmp w26, #0x1
b.le .Ltmp34
.Ltmp30:
ldrb w2, [x19, x0]
ldrb w3, [x20, x0]
strb w3, [x19, x0]
strb w2, [x20, x0]
sub x1, x1, #0x1
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp30
.Ltmp31:
sub x20, x20, x21
mov w0, #0x1 // #1
str w0, [sp, #96]
.Ltmp32:
sub x19, x19, x21
cmp x22, x19
b.hi .Ltmp43  // b.pmore
.Ltmp33:
mov x2, x23
mov x1, x19
mov x0, x24
blr x25
tbnz w0, #31, .Ltmp35
cbnz w0, .Ltmp32
cbnz w26, .Ltmp29
ldr x0, [x19]
ldr x1, [x20]
str x1, [x19]
str x0, [x20]
b .Ltmp31
.Ltmp34:
ldr x1, [x19, x0, lsl #3]
ldr x2, [x20, x0, lsl #3]
str x2, [x19, x0, lsl #3]
str x1, [x20, x0, lsl #3]
add x0, x0, #0x1
sub x1, x27, x0
cmp x1, #0x0
b.gt .Ltmp34
b .Ltmp31
.Ltmp35:
cmp x19, x22
b.cc .Ltmp43  // b.lo, b.ul, b.last
cbnz w26, .Ltmp40
ldr x0, [x22]
ldr x1, [x19]
str x1, [x22]
str x0, [x19]
.Ltmp36:
sub x19, x19, x21
mov w0, #0x1 // #1
str w0, [sp, #96]
.Ltmp37:
add x28, x28, x21
.Ltmp38:
mov x22, x28
cmp x28, x19
b.hi .Ltmp43  // b.pmore
mov x2, x23
mov x1, x28
mov x0, x24
blr x25
cmp w0, #0x0
b.gt .Ltmp33
cbnz w0, .Ltmp37
cbnz w26, .Ltmp26
ldr x1, [sp, #112]
ldr x0, [x1]
ldr x2, [x22]
str x2, [x1]
str x0, [x22]
.Ltmp39:
ldr x0, [sp, #112]
add x0, x0, x21
str x0, [sp, #112]
mov w0, #0x1 // #1
str w0, [sp, #96]
b .Ltmp37
.Ltmp40:
ldrsw x1, [sp, #108]
mov x0, #0x0 // #0
cmp w26, #0x1
b.le .Ltmp42
.Ltmp41:
ldrb w2, [x22, x0]
ldrb w3, [x19, x0]
strb w3, [x22, x0]
strb w2, [x19, x0]
sub x1, x1, #0x1
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp41
b .Ltmp36
.Ltmp42:
ldr x1, [x22, x0, lsl #3]
ldr x2, [x19, x0, lsl #3]
str x2, [x22, x0, lsl #3]
str x1, [x19, x0, lsl #3]
add x0, x0, #0x1
sub x1, x27, x0
cmp x1, #0x0
b.gt .Ltmp42
b .Ltmp36
.Ltmp43:
ldr w0, [sp, #96]
cbz w0, .Ltmp46
ldr x0, [sp, #120]
madd x3, x0, x21, x23
ldr x0, [sp, #112]
sub x2, x22, x0
sub x0, x0, x23
cmp x0, x2
csel x0, x0, x2, le
cbnz x0, .Ltmp54
sub x19, x20, x19
sub x0, x3, x20
sub x0, x0, x21
cmp x0, x19
csel x0, x0, x19, ls // ls = plast
cbnz x0, .Ltmp60
.Ltmp44:
mov x1, x2
sub x20, x3, x19
cmp x2, x19
b.cc .Ltmp45  // b.lo, b.ul, b.last
mov x1, x19
mov x19, x2
mov x0, x20
mov x20, x23
mov x23, x0
.Ltmp45:
cmp x1, x21
b.ls .Ltmp65  // b.plast
ldr x4, [sp, #136]
cmp x4, #0x7
b.hi .Ltmp63  // b.pmore
lsl x0, x4, #4
add x2, sp, #0x90
str x20, [x2, x0]
udiv x3, x19, x21
add x2, sp, #0x98
str x3, [x2, x0]
add x0, x4, #0x1
str x0, [sp, #136]
udiv x0, x1, x21
str x0, [sp, #120]
b .Ltmp68
.Ltmp46:
ldr x0, [sp, #120]
madd x22, x0, x21, x23
ldr x0, [sp, #128]
cmp x0, x22
b.cc .Ltmp53  // b.lo, b.ul, b.last
b .Ltmp66
.Ltmp47:
ldrsw x1, [sp, #108]
mov x0, #0x0 // #0
cmp w26, #0x1
b.le .Ltmp51
.Ltmp48:
ldrb w2, [x20, x0]
ldrb w3, [x19, x0]
strb w3, [x20, x0]
strb w2, [x19, x0]
sub x1, x1, #0x1
add x0, x0, #0x1
cmp x1, #0x0
b.gt .Ltmp48
.Ltmp49:
cmp x19, x23
b.ls .Ltmp52  // b.plast
.Ltmp50:
mov x20, x19
sub x19, x19, x21
mov x2, x20
mov x1, x19
mov x0, x24
blr x25
cmp w0, #0x0
b.le .Ltmp52
cbnz w26, .Ltmp47
ldr x0, [x19, x21]
ldr x1, [x19]
str x1, [x19, x21]
str x0, [x19]
b .Ltmp49
.Ltmp51:
ldr x1, [x20, x0, lsl #3]
ldr x2, [x19, x0, lsl #3]
str x2, [x20, x0, lsl #3]
str x1, [x19, x0, lsl #3]
add x0, x0, #0x1
sub x1, x27, x0
cmp x1, #0x0
b.gt .Ltmp51
b .Ltmp49
.Ltmp52:
ldr x0, [sp, #128]
add x0, x0, x21
str x0, [sp, #128]
cmp x0, x22
b.cs .Ltmp66  // b.hs, b.nlast
.Ltmp53:
ldr x0, [sp, #128]
mov x19, x0
cmp x23, x0
b.cc .Ltmp50  // b.lo, b.ul, b.last
b .Ltmp52
.Ltmp54:
sub x4, x22, x0
sxtw x5, w0
mov x1, #0x0 // #0
cmp w26, #0x1
b.le .Ltmp56
.Ltmp55:
ldrb w0, [x23, x1]
ldrb w6, [x4, x1]
strb w6, [x23, x1]
strb w0, [x4, x1]
sub x5, x5, #0x1
add x1, x1, #0x1
cmp x5, #0x0
b.gt .Ltmp55
sub x19, x20, x19
sub x0, x3, x20
sub x0, x0, x21
cmp x0, x19
csel x0, x0, x19, ls // ls = plast
cbz x0, .Ltmp44
sub x4, x3, x0
b .Ltmp61
.Ltmp56:
lsr x0, x5, #3
.Ltmp57:
ldr x5, [x23, x1, lsl #3]
ldr x6, [x4, x1, lsl #3]
str x6, [x23, x1, lsl #3]
str x5, [x4, x1, lsl #3]
add x1, x1, #0x1
sub x5, x0, x1
cmp x5, #0x0
b.gt .Ltmp57
sub x19, x20, x19
sub x0, x3, x20
sub x0, x0, x21
cmp x0, x19
csel x0, x0, x19, ls // ls = plast
cbz x0, .Ltmp44
sub x4, x3, x0
.Ltmp58:
sxtw x0, w0
lsr x0, x0, #3
mov x1, #0x0 // #0
.Ltmp59:
ldr x5, [x22, x1, lsl #3]
ldr x6, [x4, x1, lsl #3]
str x6, [x22, x1, lsl #3]
str x5, [x4, x1, lsl #3]
add x1, x1, #0x1
sub x5, x0, x1
cmp x5, #0x0
b.gt .Ltmp59
b .Ltmp44
.Ltmp60:
sub x4, x3, x0
cmp w26, #0x1
b.le .Ltmp58
.Ltmp61:
sxtw x0, w0
mov x1, #0x0 // #0
.Ltmp62:
ldrb w5, [x22, x1]
ldrb w6, [x4, x1]
strb w6, [x22, x1]
strb w5, [x4, x1]
sub x0, x0, #0x1
add x1, x1, #0x1
cmp x0, #0x0
b.gt .Ltmp62
b .Ltmp44
.Ltmp63:
mov x4, x25
mov x3, x24
mov x2, x21
udiv x1, x1, x21
mov x0, x23
bl .Ltmp0
cmp x19, x21
b.ls .Ltmp67  // b.plast
.Ltmp64:
udiv x0, x19, x21
str x0, [sp, #120]
mov x23, x20
b .Ltmp68
.Ltmp65:
cmp x19, x21
b.hi .Ltmp64  // b.pmore
.Ltmp66:
ldr x0, [sp, #136]
cbz x0, .Ltmp72
.Ltmp67:
ldr x0, [sp, #136]
sub x0, x0, #0x1
str x0, [sp, #136]
lsl x0, x0, #4
add x1, sp, #0x90
ldr x23, [x1, x0]
add x1, sp, #0x98
ldr x0, [x1, x0]
str x0, [sp, #120]
.Ltmp68:
ldr x0, [sp, #120]
cmp x0, #0x6
b.ls .Ltmp3  // b.plast
ldr x1, [sp, #120]
lsr x19, x1, #1
madd x19, x19, x21, x23
cmp x1, #0x7
b.ls .Ltmp70  // b.plast
sub x0, x1, #0x1
madd x20, x0, x21, x23
mov x22, x23
cmp x1, #0x28
b.hi .Ltmp11  // b.pmore
.Ltmp69:
mov x2, x19
mov x1, x22
mov x0, x24
blr x25
tbnz w0, #31, .Ltmp21
mov x2, x20
mov x1, x19
mov x0, x24
blr x25
cmp w0, #0x0
b.le .Ltmp22
.Ltmp70:
cbnz w26, .Ltmp23
ldr x0, [x23]
ldr x1, [x19]
str x1, [x23]
str x0, [x19]
.Ltmp71:
add x0, x23, x21
str x0, [sp, #128]
ldr x1, [sp, #120]
sub x19, x1, #0x1
madd x19, x19, x21, x23
mov x28, x0
mov x20, x19
str x0, [sp, #112]
str wzr, [sp, #96]
b .Ltmp38
.Ltmp72:
ldp x19, x20, [sp, #16]
ldp x21, x22, [sp, #32]
ldp x23, x24, [sp, #48]
ldp x25, x26, [sp, #64]
ldp x27, x28, [sp, #80]
ldp x29, x30, [sp], #272
ret