L0:
fmov x9, d0
sbfiz x9, x9, 32, 31
mov w8, -2146435072
lsr w0, w8, 31
ret
usubw v9.8h, v9.8h, v0.8b