argz_count:
cbz x1, .Ltmp0
cmp x1, #0x8
b.cs .Ltmp1  // b.hs, b.nlast
mov x9, xzr
mov x8, xzr
b .Ltmp6
.Ltmp0:
mov x0, xzr
ret
.Ltmp1:
cmp x1, #0x20
b.cs .Ltmp2  // b.hs, b.nlast
mov x8, xzr
mov x9, xzr
b .Ltmp4
.Ltmp2:
mov w11, #0x1 // #1
and x9, x1, #0xffffffffffffffe0
movi v0.2d, #0x0
add x8, x0, #0x10
movi v4.2d, #0x0
mov x10, x9
movi v2.2d, #0x0
movi v7.2d, #0x0
movi v1.2d, #0x0
movi v5.2d, #0x0
movi v3.2d, #0x0
movi v17.2d, #0x0
movi v6.2d, #0x0
movi v20.2d, #0x0
movi v18.2d, #0x0
movi v22.2d, #0x0
movi v16.2d, #0x0
movi v21.2d, #0x0
movi v19.2d, #0x0
movi v23.2d, #0x0
dup v24.2d, x11
.Ltmp3:
ldur q25, [x8, #-16]
subs x10, x10, #0x20
cmeq v25.16b, v25.16b, #0
uxtl2 v26.8h, v25.16b
uxtl v25.8h, v25.8b
uxtl2 v27.4s, v26.8h
uxtl v26.4s, v26.4h
uxtl2 v28.2d, v27.4s
uxtl v27.2d, v27.2s
and v28.16b, v28.16b, v24.16b
and v27.16b, v27.16b, v24.16b
add v3.2d, v3.2d, v27.2d
uxtl2 v27.2d, v26.4s
uxtl v26.2d, v26.2s
add v17.2d, v17.2d, v28.2d
uxtl v28.4s, v25.4h
uxtl2 v25.4s, v25.8h
and v26.16b, v26.16b, v24.16b
and v27.16b, v27.16b, v24.16b
add v1.2d, v1.2d, v26.2d
ldr q26, [x8], #32
add v5.2d, v5.2d, v27.2d
uxtl2 v27.2d, v25.4s
uxtl v25.2d, v25.2s
and v27.16b, v27.16b, v24.16b
cmeq v26.16b, v26.16b, #0
add v7.2d, v7.2d, v27.2d
uxtl v27.2d, v28.2s
uxtl2 v28.2d, v28.4s
and v25.16b, v25.16b, v24.16b
add v2.2d, v2.2d, v25.2d
uxtl v25.8h, v26.8b
uxtl2 v26.8h, v26.16b
and v28.16b, v28.16b, v24.16b
add v4.2d, v4.2d, v28.2d
uxtl v28.4s, v26.4h
uxtl2 v26.4s, v26.8h
and v27.16b, v27.16b, v24.16b
add v0.2d, v0.2d, v27.2d
uxtl2 v27.2d, v26.4s
uxtl v26.2d, v26.2s
and v27.16b, v27.16b, v24.16b
add v23.2d, v23.2d, v27.2d
uxtl2 v27.2d, v28.4s
and v26.16b, v26.16b, v24.16b
add v19.2d, v19.2d, v26.2d
uxtl2 v26.4s, v25.8h
and v27.16b, v27.16b, v24.16b
add v21.2d, v21.2d, v27.2d
uxtl2 v27.2d, v26.4s
uxtl v26.2d, v26.2s
uxtl v25.4s, v25.4h
and v26.16b, v26.16b, v24.16b
uxtl v28.2d, v28.2s
add v18.2d, v18.2d, v26.2d
uxtl2 v26.2d, v25.4s
uxtl v25.2d, v25.2s
and v27.16b, v27.16b, v24.16b
add v22.2d, v22.2d, v27.2d
and v27.16b, v28.16b, v24.16b
and v26.16b, v26.16b, v24.16b
and v25.16b, v25.16b, v24.16b
add v16.2d, v16.2d, v27.2d
add v20.2d, v20.2d, v26.2d
add v6.2d, v6.2d, v25.2d
b.ne .Ltmp3  // b.any
add v7.2d, v22.2d, v7.2d
cmp x9, x1
add v17.2d, v23.2d, v17.2d
add v4.2d, v20.2d, v4.2d
add v5.2d, v21.2d, v5.2d
add v2.2d, v18.2d, v2.2d
add v0.2d, v6.2d, v0.2d
add v1.2d, v16.2d, v1.2d
add v3.2d, v19.2d, v3.2d
add v0.2d, v0.2d, v1.2d
add v1.2d, v2.2d, v3.2d
add v2.2d, v4.2d, v5.2d
add v3.2d, v7.2d, v17.2d
add v0.2d, v0.2d, v1.2d
add v1.2d, v2.2d, v3.2d
add v0.2d, v0.2d, v1.2d
addp d0, v0.2d
fmov x8, d0
b.eq .Ltmp8  // b.none
tst x1, #0x18
b.eq .Ltmp6  // b.none
.Ltmp4:
movi v0.2d, #0x0
mov w11, #0x1 // #1
mov x10, x9
and x9, x1, #0xfffffffffffffff8
movi v1.2d, #0x0
movi v2.2d, #0x0
mov v0.d[0], x8
add x8, x0, x10
movi v3.2d, #0x0
sub x10, x10, x9
dup v4.2d, x11
.Ltmp5:
ldr d5, [x8], #8
adds x10, x10, #0x8
cmeq v5.8b, v5.8b, #0
uxtl v5.8h, v5.8b
uxtl v6.4s, v5.4h
uxtl2 v5.4s, v5.8h
uxtl v7.2d, v6.2s
uxtl2 v6.2d, v6.4s
uxtl v16.2d, v5.2s
uxtl2 v5.2d, v5.4s
and v7.16b, v7.16b, v4.16b
and v6.16b, v6.16b, v4.16b
and v16.16b, v16.16b, v4.16b
and v5.16b, v5.16b, v4.16b
add v3.2d, v3.2d, v5.2d
add v2.2d, v2.2d, v16.2d
add v1.2d, v1.2d, v6.2d
add v0.2d, v0.2d, v7.2d
b.ne .Ltmp5  // b.any
add v0.2d, v0.2d, v2.2d
cmp x9, x1
add v1.2d, v1.2d, v3.2d
add v0.2d, v0.2d, v1.2d
addp d0, v0.2d
fmov x8, d0
b.eq .Ltmp8  // b.none
.Ltmp6:
add x10, x0, x9
sub x9, x1, x9
.Ltmp7:
ldrb w11, [x10], #1
cmp w11, #0x0
cinc x8, x8, eq // eq = none
subs x9, x9, #0x1
b.ne .Ltmp7  // b.any
.Ltmp8:
mov x0, x8
ret