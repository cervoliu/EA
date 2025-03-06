sdiv x8, x0, x1
msub x9, x8, x1, x0
sbfiz w10, w8, 24, 8
cmp x9, x1
asr x1, x9, x10
L0:
sxtw x0, w8