L0:
mov w8, -2146435072
asr w8, w8, 31
add w0, w8, 1
fcmlt v0.8h, v0.8h, 0
uxtl v0.8h, v0.8b
frintx v0.2s, v0.2s