ffs:
rbit w1, w0
cmp w0, #0x0
clz w1, w1
csinc w0, wzr, w1, eq // eq = none
ret