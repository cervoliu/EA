__copybits:
sub w8, w1, #0x1
ldrsw x11, [x2, #20]
asr w8, w8, #5
add x8, x0, w8, sxtw #2
cmp w11, #0x1
add x9, x8, #0x4
b.lt .Ltmp1  // b.tstop
add x10, x2, #0x18
add x11, x10, x11, lsl #2
.Ltmp0:
ldr w12, [x10], #4
cmp x10, x11
str w12, [x0], #4
b.cc .Ltmp0  // b.lo, b.ul, b.last
.Ltmp1:
cmp x0, x9
b.cs .Ltmp3  // b.hs, b.nlast
sub x9, x0, #0x4
.Ltmp2:
str wzr, [x9, #4]!
cmp x9, x8
b.cc .Ltmp2  // b.lo, b.ul, b.last
.Ltmp3:
ret
