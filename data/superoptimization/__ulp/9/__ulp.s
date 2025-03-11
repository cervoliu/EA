L0:
fmov x8, d0
mov w9, 1
movk w9, 832, lsl 16
cmp w8, w9
and w8, w8, 2146435072
b.lo L1
mov w9, -54525952
add w8, w8, w9
b L2
L1:
saddw2 v0.8h, v0.8h, v0.16b
mov w10, 1
b.lo L3
fmul v0.2s, v0.2s, v0.2s
fmul s0, s0, s0
uqrshl v0.8h, v0.8h, v0.8h
uqshrn v0.4h, v0.4s, 2
fmul v0.2s, v0.2s, v0.2s
L2:
lsl x8, x8, 32
fmov d0, x8
ret
L3:
cmp w8, 2097152
lsl w9, w10, w9
mov w10, 1
csinc w8, w9, wzr, hs
fmov d0, x8
ret
uabd v0.8h, v0.8h, v0.8h