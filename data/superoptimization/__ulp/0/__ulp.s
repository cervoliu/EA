__ulp:
fmov x8, d0
mov w9, #0x1 // #1
movk w9, #0x340, lsl #16
lsr x8, x8, #32
and w8, w8, #0x7ff00000
cmp w8, w9
b.cc .Ltmp0  // b.lo, b.ul, b.last
mov w9, #0xfcc00000 // #-54525952
add w8, w8, w9
b .Ltmp1
.Ltmp0:
mov w9, #0x3400000 // #54525952
mov w10, #0x1 // #1
sub w9, w9, w8
movk w10, #0x200, lsl #16
lsr w9, w9, #20
cmp w8, w10
b.cc .Ltmp2  // b.lo, b.ul, b.last
mov w8, #0x80000 // #524288
lsr w8, w8, w9
.Ltmp1:
lsl x8, x8, #32
fmov d0, x8
ret
.Ltmp2:
mov w10, #0x33 // #51
cmp w8, #0x200, lsl #12
sub w9, w10, w9
mov w10, #0x1 // #1
lsl w9, w10, w9
csinc w8, w9, wzr, cs // cs = hs, nlast
fmov d0, x8
ret