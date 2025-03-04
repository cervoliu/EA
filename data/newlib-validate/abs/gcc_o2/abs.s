abs:
cmp w0, #0x0
cneg w0, w0, lt // lt = tstop
ret