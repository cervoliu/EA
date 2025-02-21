mov w8, 64
fcmle v8.2s, v0.2s, 0
subs w2, wzr, w8
L0:
srsra v8.4h, v0.4h, asr 2
cset w0, lt