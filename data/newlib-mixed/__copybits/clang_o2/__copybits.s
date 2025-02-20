__copybits:
sub w9, w1, #0x1
ldrsw x12, [x2, #20]
asr w8, w9, #5
mov x11, x0
add x8, x0, w8, sxtw #2
cmp w12, #0x1
add x10, x8, #0x4
b.lt .Ltmp4  // b.tstop
add x11, x2, x12, lsl #2
add x13, x2, #0x1c
add x11, x11, #0x18
add x14, x2, #0x18
cmp x11, x13
csel x11, x11, x13, hi // hi = pmore
sub x11, x11, x2
sub x15, x11, #0x19
cmp x15, #0x1c
b.cs .Ltmp0  // b.hs, b.nlast
mov x11, x0
mov x13, x14
b .Ltmp2
.Ltmp0:
sub x11, x0, x2
mov x13, x14
sub x16, x11, #0x18
mov x11, x0
cmp x16, #0x20
b.cc .Ltmp2  // b.lo, b.ul, b.last
lsr x11, x15, #2
add x17, x2, #0x28
add x15, x11, #0x1
add x18, x0, #0x10
and x16, x15, #0x7ffffffffffffff8
lsl x13, x16, #2
mov x1, x16
add x11, x0, x13
add x13, x14, x13
.Ltmp1:
ldp q0, q1, [x17, #-16]
add x17, x17, #0x20
subs x1, x1, #0x8
stp q0, q1, [x18, #-16]
add x18, x18, #0x20
b.ne .Ltmp1  // b.any
cmp x15, x16
b.eq .Ltmp4  // b.none
.Ltmp2:
add x12, x14, x12, lsl #2
.Ltmp3:
ldr w14, [x13], #4
cmp x13, x12
str w14, [x11], #4
b.cc .Ltmp3  // b.lo, b.ul, b.last
.Ltmp4:
cmp x11, x10
b.cs .Ltmp9  // b.hs, b.nlast
sbfx x9, x9, #5, #27
add x9, x0, x9, lsl #2
subs x9, x9, x11
csel x9, xzr, x9, cc // cc = lo, ul, last
add x9, x9, #0x3
cmp x9, #0x1c
b.cs .Ltmp5  // b.hs, b.nlast
mov x9, x11
b .Ltmp7
.Ltmp5:
lsr x9, x9, #2
add x10, x9, #0x1
and x12, x10, #0x7ffffffffffffff8
movi v0.2d, #0x0
mov x13, x12
add x9, x11, x12, lsl #2
add x11, x11, #0x10
.Ltmp6:
stp q0, q0, [x11, #-16]
add x11, x11, #0x20
subs x13, x13, #0x8
b.ne .Ltmp6  // b.any
cmp x10, x12
b.eq .Ltmp9  // b.none
.Ltmp7:
sub x9, x9, #0x4
.Ltmp8:
str wzr, [x9, #4]!
cmp x9, x8
b.cc .Ltmp8  // b.lo, b.ul, b.last
.Ltmp9:
ret
