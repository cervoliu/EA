__fwritable:
ldrh w8, [x0, #16]
tst w8, #0x18
cset w0, ne // ne = any
ret