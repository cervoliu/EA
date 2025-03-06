mov w8, 2139095040
L0:
tst w8, w8
csetm w0, hi
rev32 v0.8b, v0.8b