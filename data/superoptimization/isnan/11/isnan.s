mov w8, 4
ngcs w8, w8
sbfm w9, w8, 7, 7
cset w0, hi
saddlp v0.2s, v0.4h
L0: