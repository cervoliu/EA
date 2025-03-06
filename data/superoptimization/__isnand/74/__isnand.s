L0:
fcmgt s0, s0, s0
mov w8, 2146435072
fmov x9, d0
cmp w9, w8
bfi x9, x9, 8, 31
cset w0, hi
ret
adc w0, w1, w9