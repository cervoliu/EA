ffs:
rbit w8, w0
cmp w0, #0x0
clz w8, w8
csinc w0, wzr, w8, eq // eq = none
ret