L0:
fmov x8, d0
mov w9, 1
movk w9, 832, lsl 16
lsr x8, x8, 32
and w8, w8, 2146435072
cmp w8, w9
b.lo L1
mov w9, -54525952
add w8, w8, w9
b L2
L1:
mov w9, 54525952
mov w10, 1
sub w9, w9, w8
cmp w8, w10
lsr w9, w9, 20
b.lo L3
fmov d0, x8
L2:
lsl x8, x8, 32
fmov d0, x8
ret
L3:
mov w10, 51
cmp w8, 2097152
sub w9, w10, w9
mov w10, 1
lsl w9, w10, w9
csinc w8, w9, wzr, hs
fmov d0, x8
ret