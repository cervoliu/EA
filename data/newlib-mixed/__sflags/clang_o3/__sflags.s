__sflags:
ldrb w9, [x1]
cmp w9, #0x61
b.eq .Ltmp0  // b.none
cmp w9, #0x72
b.eq .Ltmp1  // b.none
cmp w9, #0x77
b.ne .Ltmp6  // b.any
mov w8, #0x600 // #1536
mov w9, #0x1 // #1
mov w0, #0x8 // #8
b .Ltmp3
.Ltmp0:
mov w8, #0x208 // #520
mov w9, #0x1 // #1
mov w0, #0x108 // #264
b .Ltmp3
.Ltmp1:
mov w9, wzr
mov w8, wzr
mov w0, #0x4 // #4
b .Ltmp3
.Ltmp2:
mov w10, #0x10000 // #65536
orr w9, w9, w10
.Ltmp3:
ldrb w10, [x1, #1]!
cmp w10, #0x61
b.gt .Ltmp4
cbz w10, .Ltmp5
cmp w10, #0x2b
b.ne .Ltmp3  // b.any
and w10, w0, #0xffffffe3
and w9, w9, #0xfffffffc
orr w0, w10, #0x10
orr w9, w9, #0x2
b .Ltmp3
.Ltmp4:
cmp w10, #0x62
b.eq .Ltmp2  // b.none
cmp w10, #0x78
b.ne .Ltmp3  // b.any
mov w10, #0x800 // #2048
orr w9, w9, w10
b .Ltmp3
.Ltmp5:
orr w8, w9, w8
str w8, [x2]
ret
.Ltmp6:
mov x8, x0
mov w9, #0x16 // #22
mov w0, wzr
str w9, [x8]
ret