L0:
mov w8, -2
lsr w0, w8, 31
frintm v0.8h, v8.8h
sqshrn2 v0.8h, v9.4s, lsr 7
sqdmlal2 v0.4s, v8.8h, v0.8h[2]