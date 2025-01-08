__utoa:
.Ltmp0:
adrp x3, .Ltmp0
add x3, x3, #0x0
sub sp, sp, #0x30
sub w5, w2, #0x2
add x8, sp, #0x8
mov x4, #0x0 // #0
ldp q31, q30, [x3]
ldur x3, [x3, #29]
stp q31, q30, [x8]
stur x3, [x8, #29]
cmp w5, #0x22
b.hi .Ltmp4  // b.pmore
.Ltmp1:
udiv w5, w0, w2
mov w6, w0
mov x3, x4
msub w7, w5, w2, w0
mov w0, w5
ldrb w5, [x8, w7, uxtw]
strb w5, [x1, x4]
add x4, x4, #0x1
cmp w2, w6
b.ls .Ltmp1  // b.plast
add w0, w3, #0x1
strb wzr, [x1, w0, sxtw]
cbz w3, .Ltmp3
sxtw x0, w3
mov x2, #0x0 // #0
.Ltmp2:
ldrb w4, [x1, x0]
ldrb w3, [x1, x2]
strb w4, [x1, x2]
add x2, x2, #0x1
strb w3, [x1, x0]
sub x0, x0, #0x1
cmp w2, w0
b.lt .Ltmp2  // b.tstop
.Ltmp3:
mov x0, x1
add sp, sp, #0x30
ret
.Ltmp4:
strb wzr, [x1]
mov x0, #0x0 // #0
add sp, sp, #0x30
ret