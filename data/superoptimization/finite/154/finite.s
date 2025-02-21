L0:
fmov x9, d0
mov w8, -2146435072
sbfiz x9, x9, 32, 16
lsr w0, w8, 31
adc w8, w9, w8
ret