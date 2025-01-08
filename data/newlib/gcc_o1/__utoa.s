__utoa:
.Ltmp0:
sub sp, sp, #0x30
mov w4, w0
mov x0, x1
adrp x1, .Ltmp0
add x1, x1, #0x0
add x3, sp, #0x8
ldp q31, q30, [x1]
ldur x1, [x1, #29]
stp q31, q30, [x3]
stur x1, [sp, #37]
sub w3, w2, #0x2
mov x1, #0x0 // #0
add x6, sp, #0x8
cmp w3, #0x22
b.hi .Ltmp4  // b.pmore
.Ltmp1:
udiv w3, w4, w2
msub w5, w3, w2, w4
ldrb w5, [x6, w5, uxtw]
strb w5, [x0, x1]
mov w5, w4
mov w4, w3
mov x3, x1
add x1, x1, #0x1
cmp w2, w5
b.ls .Ltmp1  // b.plast
add w1, w3, #0x1
strb wzr, [x0, w1, sxtw]
cmp w3, #0x0
b.le .Ltmp3
sxtw x2, w3
mov x1, #0x0 // #0
.Ltmp2:
ldrb w3, [x0, x1]
ldrb w4, [x0, x2]
strb w4, [x0, x1]
strb w3, [x0, x2]
add x1, x1, #0x1
sub x2, x2, #0x1
cmp w1, w2
b.lt .Ltmp2  // b.tstop
.Ltmp3:
add sp, sp, #0x30
ret
.Ltmp4:
strb wzr, [x0]
mov x0, #0x0 // #0
b .Ltmp3