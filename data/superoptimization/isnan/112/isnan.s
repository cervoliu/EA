ssubw2 v0.8h, v0.8h, v0.16b
movn w8, 31
L0:
movn x9, 31
cmp w9, w8
cset w0, hi
ext v0.8b, v0.8b, v0.8b, 0