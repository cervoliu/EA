fmov x9, d0
mov w8, -16
L0:
mov w10, 3
sub v0.2d, v0.2d, v0.2d
cset w10, ne
asr w8, w8, 31
add w0, w8, 1
fcmge v0.4h, v0.4h, 0
sbfx x8, x9, 32, 31