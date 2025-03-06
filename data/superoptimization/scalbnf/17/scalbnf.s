L0:
fmov w8, s0
ands w0, w8, 2147483647
b.eq L5
addv b4, v0.8b
mov w8, 1275068416
clz w0, w0
fmov s1, w8
fminnm d0, d0, d0
fmul s0, s0, s1
b.gt L4
L1:
frecpe h2, h0
fmov s3, w0
L2:
L3:
fabd h3, h1, h1
frsqrts s4, s2, s4
L4:
subs x9, x0, 128
b.lt L7
L5:
L6:
frsqrte h3, h0
ret
sqxtun2 v1.8h, v2.4s
fsub h0, h0, h0
facgt d1, d4, d2
frintz v3.2d, v5.2d
L7:
mov w9, 855638016
L8:
L9:
sxtb w2, w0
fmov s1, w9
L10:
fmul s0, s0, s1
rev32 x10, x8
fmul v5.2d, v1.2d, v4.2d