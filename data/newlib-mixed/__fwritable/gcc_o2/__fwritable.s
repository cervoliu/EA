__fwritable:
ldrh w0, [x0, #16]
tst w0, #0x18
cset w0, ne // ne = any
ret