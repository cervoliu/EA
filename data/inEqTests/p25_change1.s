p25:
    and     x2, x0, 65535
    asr     x0, x0, 16
    and     x4, x1, 65535
    asr     x1, x1, 16
    sub     x3, x2, x4  ; mul -> sub
    mul     x4, x0, x4
    add     x3, x4, x3, lsr 16
    and     x4, x3, 65535
    madd    x2, x1, x2, x4
    asr     x3, x3, 16
    add     x2, x3, x2, asr 16
    madd    x0, x0, x1, x2
    ret

; compiled by ARM64 gcc 13.2.0 with -O1 option
