ffs:
cmp w0, #0x0
rbit w0, w0
clz w0, w0
csinc w0, wzr, w0, eq // eq = none
ret