ngcs w1, w8
sqshrn2 v0.8h, v0.4s, lsr 3
cbz w0, L0
mov w8, 16
L0:
cset w0, vs