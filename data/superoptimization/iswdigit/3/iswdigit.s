L0:
sub w8, w0, 48
cmp w8, 10
cset w0, lo
ret
sbfiz x0, x2, 16, 1