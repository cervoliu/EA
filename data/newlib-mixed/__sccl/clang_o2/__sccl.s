__sccl:
mov x12, x1
ldrb w13, [x12], #1
cmp w13, #0x5e
b.ne .Ltmp0  // b.any
add x12, x1, #0x2
ldrb w13, [x1, #1]
mov w8, #0x1 // #1
b .Ltmp1
.Ltmp0:
mov w8, wzr
.Ltmp1:
dup v0.16b, w8
stp q0, q0, [x0]
stp q0, q0, [x0, #32]
stp q0, q0, [x0, #64]
stp q0, q0, [x0, #96]
stp q0, q0, [x0, #128]
stp q0, q0, [x0, #160]
stp q0, q0, [x0, #192]
stp q0, q0, [x0, #224]
cbz w13, .Ltmp10
eor w9, w8, #0x1
add x10, x0, #0x11
add x11, x0, #0x1
dup v0.16b, w9
.Ltmp2:
mov x8, x12
mov w14, w13
strb w9, [x0, w13, uxtw]
b .Ltmp4
.Ltmp3:
add x8, x8, #0x2
mov x12, x8
.Ltmp4:
ldrb w13, [x12], #1
cmp w13, #0x2d
b.ne .Ltmp8  // b.any
ldrb w15, [x12]
cmp w15, #0x5d
b.eq .Ltmp2  // b.none
cmp w14, w15
b.gt .Ltmp2
sxtw x16, w14
add x12, x16, #0x1
mov x14, x16
cmp x12, x15
csinc x12, x15, x16, le
sub x12, x12, x16
cmp x12, #0x20
b.cc .Ltmp6  // b.lo, b.ul, b.last
and x13, x12, #0xffffffffffffffe0
add x14, x13, x16
add x16, x10, x16
mov x17, x13
.Ltmp5:
stp q0, q0, [x16, #-16]
subs x17, x17, #0x20
add x16, x16, #0x20
b.ne .Ltmp5  // b.any
cmp x12, x13
b.eq .Ltmp3  // b.none
.Ltmp6:
mov x12, x14
.Ltmp7:
add x14, x12, #0x1
strb w9, [x11, x12]
mov x12, x14
cmp x14, x15
b.lt .Ltmp7  // b.tstop
b .Ltmp3
.Ltmp8:
cbz w13, .Ltmp9
cmp w13, #0x5d
b.ne .Ltmp2  // b.any
mov x8, x12
.Ltmp9:
mov x0, x8
ret
.Ltmp10:
sub x0, x12, #0x1
ret