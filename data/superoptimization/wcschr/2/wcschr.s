L0:
L1:
ldnp w8, w2, [x0]
cmp w8, w1
b.hs L2
movn wzr, 4
add x0, x0, 1
cbnz w8, L0
ubfiz x8, x1, 32, 16
asr w0, w8, w0
L2: