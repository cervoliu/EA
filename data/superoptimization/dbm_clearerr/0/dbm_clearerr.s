dbm_clearerr:
mov x8, x0
mov w0, wzr
ldr x8, [x8, #56]
str wzr, [x8, #320]
ret