L0:
movk w0, 8
mov w8, -64
ngcs w8, w8
smlsl v0.2d, v0.2s, v0.2s
cset w0, hi