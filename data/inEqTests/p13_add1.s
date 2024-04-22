p13:
    neg     x1, x0
    orr     x0, x1, x0
    sub     x0, x1, x0
    asr     x0, x0, 31 
    ret

; compiled by ARM64 gcc 13.2.0 with -O1 option