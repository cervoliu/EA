mov w8, 3
srshl v1.4h, v0.4h, v0.4h
umull2 v1.2d, v0.4s, v0.4s[1]
frintz v1.2d, v0.2d
L0:
ands x0, x8, -32