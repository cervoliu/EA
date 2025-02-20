__hi0bits:
mov w1, w0
mov w2, #0xffff // #65535
cmp w0, w2
b.hi .Ltmp3  // b.pmore
lsl w1, w0, #16
mov w3, #0x18 // #24
mov w0, #0x10 // #16
.Ltmp0:
mov w2, #0xffffff // #16777215
cmp w1, w2
b.hi .Ltmp1  // b.pmore
lsl w1, w1, #8
mov w0, w3
.Ltmp1:
mov w2, #0xfffffff // #268435455
cmp w1, w2
b.ls .Ltmp4  // b.plast
mov w2, #0x3fffffff // #1073741823
cmp w1, w2
b.hi .Ltmp5  // b.pmore
tbnz w1, #29, .Ltmp7
.Ltmp2:
add w0, w0, #0x3
ret
.Ltmp3:
mov w0, #0x0 // #0
mov w3, #0x8 // #8
b .Ltmp0
.Ltmp4:
lsl w2, w1, #4
add w0, w0, #0x4
mov w3, #0x3fffffff // #1073741823
cmp w2, w3
b.hi .Ltmp6  // b.pmore
lsl w2, w1, #6
tbnz w1, #25, .Ltmp7
tbnz w2, #30, .Ltmp2
mov w0, #0x20 // #32
ret
.Ltmp5:
mov w2, w1
.Ltmp6:
mvn w2, w2
add w0, w0, w2, lsr #31
ret
.Ltmp7:
add w0, w0, #0x2
ret