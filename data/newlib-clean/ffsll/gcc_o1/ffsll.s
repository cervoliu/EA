ffsll:
cmp x0, #0x0
rbit x0, x0
clz x0, x0
csinc x0, xzr, x0, eq // eq = none
ret