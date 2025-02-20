__rshift_D2A:
add x8, x0, #0x18
ldrsw x12, [x0, #20]
asr w10, w1, #5
mov x11, x8
cmp w10, w12
b.ge .Ltmp5  // b.tcont
add x9, x8, x12, lsl #2
sxtw x13, w10
ands w11, w1, #0x1f
b.eq .Ltmp1  // b.none
add x12, x8, w10, sxtw #2
ldr w10, [x12], #4
cmp x12, x9
lsr w10, w10, w11
b.cs .Ltmp3  // b.hs, b.nlast
mov w12, #0x20 // #32
lsl x13, x13, #2
sub w12, w12, w11
add x14, x0, #0x1c
.Ltmp0:
ldr w15, [x14, x13]
lsl w15, w15, w12
orr w10, w15, w10
stur w10, [x14, #-4]
ldr w10, [x14, x13]
add x14, x14, #0x4
add x15, x14, x13
cmp x15, x9
lsr w10, w10, w11
b.cc .Ltmp0  // b.lo, b.ul, b.last
sub x9, x14, #0x4
b .Ltmp4
.Ltmp1:
mov x11, x8
cmp w10, w12
b.ge .Ltmp5  // b.tcont
lsl x10, x13, #2
mov x12, x8
.Ltmp2:
ldr w13, [x12, x10]
add x11, x12, #0x4
str w13, [x12]
mov x12, x11
add x13, x11, x10
cmp x13, x9
b.cc .Ltmp2  // b.lo, b.ul, b.last
b .Ltmp5
.Ltmp3:
mov x9, x8
.Ltmp4:
cmp w10, #0x0
str w10, [x9]
cset w11, ne // ne = any
add x11, x9, w11, uxtw #2
.Ltmp5:
sub x9, x11, x8
lsr x9, x9, #2
str w9, [x0, #20]
cbz w9, .Ltmp6
ret
.Ltmp6:
str wzr, [x8]
ret