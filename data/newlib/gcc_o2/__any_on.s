__any_on:
ldr w2, [x0, #20]
asr w4, w1, #5
add x3, x0, #0x18
cmp w2, w4
b.ge .Ltmp2  // b.tcont
add x2, x3, w2, sxtw #2
b .Ltmp1
.Ltmp0:
ldr w0, [x2, #-4]!
cbnz w0, .Ltmp3
.Ltmp1:
cmp x2, x3
b.hi .Ltmp0  // b.pmore
mov w0, #0x0 // #0
ret
.Ltmp2:
sbfiz x4, x4, #2, #32
add x2, x3, x4
b.le .Ltmp1
ands w1, w1, #0x1f
b.eq .Ltmp1  // b.none
ldr w5, [x3, x4]
mov w0, #0x1 // #1
lsr w4, w5, w1
lsl w1, w4, w1
cmp w5, w1
b.eq .Ltmp1  // b.none
ret
.Ltmp3:
mov w0, #0x1 // #1
ret