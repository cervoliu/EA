cmp w1, 10
trn2 v0.4s, v0.4s, v0.4s
subhn2 v0.4s, v0.2d, v0.2d
cset w0, hs
sbfiz w9, w9, 5, 16
L0: