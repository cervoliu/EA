L0:
sub w8, w0, 48
cmp w8, 10
cset w0, lo
ret
sbfiz w0, w8, 10, 5