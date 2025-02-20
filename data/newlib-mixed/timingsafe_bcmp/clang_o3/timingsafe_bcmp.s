timingsafe_bcmp:
cbz x2, .Ltmp0
cmp x2, #0x8
b.cs .Ltmp1  // b.hs, b.nlast
mov w12, wzr
mov x11, x1
mov x10, x0
mov x9, x2
b .Ltmp7
.Ltmp0:
mov w0, wzr
ret
.Ltmp1:
cmp x2, #0x20
b.cs .Ltmp2  // b.hs, b.nlast
mov w12, wzr
mov x8, xzr
b .Ltmp4
.Ltmp2:
and x8, x2, #0xffffffffffffffe0
add x9, x0, #0x10
movi v0.2d, #0x0
add x10, x1, #0x10
movi v2.2d, #0x0
mov x11, x8
movi v1.2d, #0x0
movi v3.2d, #0x0
movi v4.2d, #0x0
movi v6.2d, #0x0
movi v5.2d, #0x0
movi v7.2d, #0x0
.Ltmp3:
ldp q16, q17, [x9, #-16]
add x9, x9, #0x20
subs x11, x11, #0x20
ldp q18, q19, [x10, #-16]
add x10, x10, #0x20
eor v16.16b, v18.16b, v16.16b
uxtl v18.8h, v16.8b
eor v17.16b, v19.16b, v17.16b
uxtl2 v16.8h, v16.16b
uxtl v21.8h, v17.8b
uxtl2 v17.8h, v17.16b
uxtl v19.4s, v18.4h
uxtl2 v18.4s, v18.8h
uxtl v20.4s, v16.4h
uxtl2 v16.4s, v16.8h
uxtl v22.4s, v21.4h
uxtl2 v21.4s, v21.8h
uxtl v23.4s, v17.4h
uxtl2 v17.4s, v17.8h
orr v3.16b, v3.16b, v16.16b
orr v1.16b, v1.16b, v20.16b
orr v2.16b, v2.16b, v18.16b
orr v0.16b, v0.16b, v19.16b
orr v7.16b, v7.16b, v17.16b
orr v5.16b, v5.16b, v23.16b
orr v6.16b, v6.16b, v21.16b
orr v4.16b, v4.16b, v22.16b
b.ne .Ltmp3  // b.any
orr v2.16b, v6.16b, v2.16b
cmp x8, x2
orr v3.16b, v7.16b, v3.16b
orr v0.16b, v4.16b, v0.16b
orr v1.16b, v5.16b, v1.16b
orr v0.16b, v0.16b, v1.16b
orr v1.16b, v2.16b, v3.16b
orr v0.16b, v0.16b, v1.16b
ext v1.16b, v0.16b, v0.16b, #8
orr v0.8b, v0.8b, v1.8b
mov w9, v0.s[1]
fmov w10, s0
orr w12, w10, w9
b.eq .Ltmp8  // b.none
tst x2, #0x18
b.eq .Ltmp6  // b.none
.Ltmp4:
movi v0.2d, #0x0
and x13, x2, #0xfffffffffffffff8
movi v1.2d, #0x0
add x11, x1, x13
add x10, x0, x13
and x9, x2, #0x7
add x14, x1, x8
mov v0.s[0], w12
add x12, x0, x8
sub x8, x8, x13
.Ltmp5:
ldr d2, [x12], #8
ldr d3, [x14], #8
adds x8, x8, #0x8
eor v2.8b, v3.8b, v2.8b
uxtl v2.8h, v2.8b
uxtl2 v3.4s, v2.8h
uxtl v2.4s, v2.4h
orr v1.16b, v1.16b, v3.16b
orr v0.16b, v0.16b, v2.16b
b.ne .Ltmp5  // b.any
orr v0.16b, v0.16b, v1.16b
cmp x13, x2
ext v1.16b, v0.16b, v0.16b, #8
orr v0.8b, v0.8b, v1.8b
mov w8, v0.s[1]
fmov w12, s0
orr w12, w12, w8
b.ne .Ltmp7  // b.any
b .Ltmp8
.Ltmp6:
and x9, x2, #0x1f
add x10, x0, x8
add x11, x1, x8
.Ltmp7:
ldrb w8, [x10], #1
ldrb w13, [x11], #1
subs x9, x9, #0x1
eor w8, w13, w8
orr w12, w12, w8
b.ne .Ltmp7  // b.any
.Ltmp8:
cmp w12, #0x0
cset w0, ne // ne = any
ret