__sccl:
mov x8, x1
ldrb w9, [x8], #1
cmp w9, #0x5e
b.ne .Ltmp0  // b.any
add x8, x1, #0x2
ldrb w9, [x1, #1]
mov w10, #0x1 // #1
b .Ltmp1
.Ltmp0:
mov w10, wzr
.Ltmp1:
mov x11, xzr
.Ltmp2:
strb w10, [x0, x11]
add x11, x11, #0x1
cmp x11, #0x100
b.ne .Ltmp2  // b.any
cbz w9, .Ltmp7
eor w10, w10, #0x1
add x11, x0, #0x1
.Ltmp3:
mov x12, x8
mov w13, w9
strb w10, [x0, w9, uxtw]
.Ltmp4:
ldrb w9, [x8], #1
cmp w9, #0x2d
b.ne .Ltmp6  // b.any
ldrb w14, [x8]
cmp w14, #0x5d
b.eq .Ltmp3  // b.none
cmp w13, w14
b.gt .Ltmp3
sxtw x8, w13
.Ltmp5:
add x13, x8, #0x1
strb w10, [x11, x8]
mov x8, x13
cmp x13, x14
b.lt .Ltmp5  // b.tstop
add x12, x12, #0x2
mov x8, x12
b .Ltmp4
.Ltmp6:
cbz w9, .Ltmp8
cmp w9, #0x5d
b.ne .Ltmp3  // b.any
mov x0, x8
ret
.Ltmp7:
sub x0, x8, #0x1
ret
.Ltmp8:
mov x8, x12
mov x0, x8
ret