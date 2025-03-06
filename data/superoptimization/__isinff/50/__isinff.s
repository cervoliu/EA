mov w8, 2139095040
cmp w0, w8
uxtl v0.4s, v0.4h
L0:
csetm w0, eq