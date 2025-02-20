swab:
subs x8, x2, #0x2
b.lt .Ltmp0  // b.tstop
cmp x8, #0x3e
b.cs .Ltmp1  // b.hs, b.nlast
mov w8, #0x1 // #1
b .Ltmp4
.Ltmp0:
mov w8, #0x1 // #1
b .Ltmp5
.Ltmp1:
and x9, x2, #0xfffffffffffffffe
add x10, x0, x9
cmp x10, x1
b.ls .Ltmp2  // b.plast
add x9, x1, x9
cmp x9, x0
b.ls .Ltmp2  // b.plast
mov w8, #0x1 // #1
b .Ltmp4
.Ltmp2:
lsr x8, x8, #1
add x11, x1, #0x20
add x9, x8, #0x1
mov w8, #0x1 // #1
and x10, x9, #0xffffffffffffffe0
lsr x12, x10, #5
mov x13, x10
bfi x8, x12, #6, #58
add x12, x0, #0x20
.Ltmp3:
ld2 {v0.16b, v1.16b}, [x12]
sub x14, x12, #0x20
add x12, x12, #0x40
subs x13, x13, #0x20
ld2 {v3.16b, v4.16b}, [x14]
sub x14, x11, #0x20
mov v2.16b, v0.16b
st2 {v1.16b, v2.16b}, [x11]
add x11, x11, #0x40
mov v5.16b, v3.16b
st2 {v4.16b, v5.16b}, [x14]
b.ne .Ltmp3  // b.any
cmp x9, x10
b.eq .Ltmp5  // b.none
.Ltmp4:
add x9, x0, x8
add x10, x1, x8
add x8, x8, #0x2
cmp x8, x2
ldrb w11, [x9]
ldurb w9, [x9, #-1]
sturb w11, [x10, #-1]
strb w9, [x10]
b.lt .Ltmp4  // b.tstop
.Ltmp5:
cmp x8, x2
b.ne .Ltmp6  // b.any
add x8, x2, x1
sturb wzr, [x8, #-1]
.Ltmp6:
ret
