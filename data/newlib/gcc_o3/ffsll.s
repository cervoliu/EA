ffsll:
mov x1, x0
rbit x0, x0
cmp x1, #0x0
clz x0, x0
csinc x0, xzr, x0, eq // eq = none
ret