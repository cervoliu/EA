ffsll:
rbit x8, x0
cmp x0, #0x0
clz x8, x8
csinc w0, wzr, w8, eq // eq = none
ret