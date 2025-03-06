L0:
fmov x9, d0
mov w8, 2146435072
ubfx x9, x9, 32, 31
suqadd v0.2s, v0.2s
cmp w9, w8
csetm w0, hi
ret