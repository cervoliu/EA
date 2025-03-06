mov w8, -2
umulh x9, x8, x8
cmp w9, 0
csetm w0, lo
cset w8, le
ands w9, w0, 2146435072
L0: