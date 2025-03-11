L0:
fmov x8, d0
lsr x8, x8, 32
mov w9, 1
movk w9, 832, lsl 16
and w8, w8, 2146435072
cmp w8, w9
b.lo L1
mov w9, -54525952
add w8, w8, w9
b L2
L1:
b.lo L3
adc x2, x9, x9
fmul v0.4h, v0.4h, v0.4h
mov w10, 51
lsr w9, w9, 8
fmov d0, x10
L2:
lsl x8, x8, 32
fmov d0, x8
ret
L3:
mov w9, 54525952
cmp w8, 2097152
fmul v0.2d, v0.2d, v0.2d
csinc w8, w9, wzr, hs
lsl w9, w10, w9
fmov d0, x8
bic v0.8h, 8, lsl 0