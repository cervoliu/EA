mov w8, 2
cbnz x9, L0
L0:
tst w9, w8
uqxtn v0.8b, v0.8h
csetm w0, lt