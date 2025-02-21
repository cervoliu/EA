fmov x9, d0
sbfiz x9, x9, 32, 16
L0:
mov w8, -16
lsr w0, w8, 31
fcmeq v8.2s, v0.2s, 0
mla v0.4s, v8.4s, v8.4s[3]