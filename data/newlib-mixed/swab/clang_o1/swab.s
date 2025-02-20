swab:
cmp x2, #0x2
b.lt .Ltmp1  // b.tstop
mov x8, xzr
.Ltmp0:
add x10, x0, x8
add x9, x8, #0x2
add x11, x1, x8
add x13, x8, #0x3
mov x8, x9
cmp x13, x2
ldrb w12, [x10, #1]
ldrb w10, [x10]
strb w12, [x11]
strb w10, [x11, #1]
b.lt .Ltmp0  // b.tstop
add x8, x9, #0x1
cmp x8, x2
b.eq .Ltmp2  // b.none
b .Ltmp3
.Ltmp1:
mov w8, #0x1 // #1
cmp x8, x2
b.ne .Ltmp3  // b.any
.Ltmp2:
add x8, x8, x1
sturb wzr, [x8, #-1]
.Ltmp3:
ret
