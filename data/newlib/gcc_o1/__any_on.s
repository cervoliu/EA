__any_on:
add x2, x0, #0x18
ldr w0, [x0, #20]
asr w3, w1, #5
cmp w0, w3
b.lt .Ltmp1  // b.tstop
b.le .Ltmp0
ands w1, w1, #0x1f
b.eq .Ltmp3  // b.none
ldr w4, [x2, w3, sxtw #2]
lsr w0, w4, w1
lsl w1, w0, w1
mov w0, #0x1 // #1
cmp w4, w1
b.ne .Ltmp5  // b.any
mov w0, w3
b .Ltmp1
.Ltmp0:
mov w0, w3
.Ltmp1:
add x0, x2, w0, sxtw #2
.Ltmp2:
cmp x0, x2
b.ls .Ltmp4  // b.plast
ldr w1, [x0, #-4]!
cbz w1, .Ltmp2
mov w0, #0x1 // #1
b .Ltmp5
.Ltmp3:
mov w0, w3
b .Ltmp1
.Ltmp4:
mov w0, #0x0 // #0
.Ltmp5:
ret
