mov w8, 2139095040
cmp w9, w8
rev16 v0.8b, v0.8b
L0:
csetm w0, ge