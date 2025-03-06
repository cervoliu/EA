shl v0.4s, v0.4s, lsl 10
cset w10, ne
sbfx w0, w10, 16, 10
L0:
sub v0.2s, v0.2s, v0.2s