__any_on:
ldr w10, [x0, #20]
add x8, x0, #0x18
asr w9, w1, #5
cmp w9, w10
b.gt .Ltmp1
b.ge .Ltmp0  // b.tcont
ands w10, w1, #0x1f
b.eq .Ltmp0  // b.none
ldr w11, [x8, w9, sxtw #2]
mov w12, #0xffffffff // #-1
lsl w12, w12, w10
mov w10, w9
bics wzr, w11, w12
b.eq .Ltmp1  // b.none
b .Ltmp3
.Ltmp0:
mov w10, w9
.Ltmp1:
add x9, x8, w10, sxtw #2
.Ltmp2:
cmp x9, x8
b.ls .Ltmp4  // b.plast
ldr w10, [x9, #-4]!
cbz w10, .Ltmp2
.Ltmp3:
mov w0, #0x1 // #1
ret
.Ltmp4:
mov w0, wzr
ret