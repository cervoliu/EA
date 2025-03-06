mov w8, 2147483647
b.ne L0
negs w9, w8
fmov w9, s0
rev32 w0, w0
smull2 v0.4s, v0.8h, v0.8h
L0:
csetm w0, eq