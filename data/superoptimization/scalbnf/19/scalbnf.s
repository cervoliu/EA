L0:
fmov w8, s0
ands w2, w8, 2147483647
b.eq L7
csetm w0, hi
mov w8, 1275068416
fmov s1, w8
fmul s0, s0, s1
b.gt L5
b L1
fadd h5, h1, h0
sqdmulh v5.8h, v5.8h, v7.8h[6]
fminnmv h0, v5.8h
L1:
ret
L2:
L3:
L4:
L5:
mov w10, 209715200
cmp w0, w10
b.lt L9
abs v5.4h, v0.4h
movn x8, 255, lsl 48
frsqrts h4, h0, h0
L6:
fmov s1, w0
L7:
ret
fmul s0, s3, s1
frecpe s2, s1
umlal v4.2d, v2.2s, v3.2s
fmax d5, d3, d1
ubfx w8, w1, 25, 3
L8:
L9:
mov w8, 209715200
movz w8, 3490, lsl 16
cnt v5.8b, v2.8b
L10:
orr w8, w9, w8
and w8, w8, 2155872255
mov w9, 855638016
fmov s1, w9
fmul s0, s0, s1
fminp v1.8h, v2.8h, v1.8h
ret