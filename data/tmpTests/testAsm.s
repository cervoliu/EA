ld1 {v0.16b}, [x1]
ld1 {v0.16b, v1.16b}, [x1]
ld1 {v0.16b, v1.16b, v2.16b}, [x1]
ld1 {v1.16b, v2.16b, v3.16b, v4.16b}, [x1]
ld1 {v0.16b}, [x1], x2
ld1 {v0.16b, v1.16b, v2.16b}, [x1], x2
ld1 {v0.8b}, [x1]
ld1 {v1.8h, v2.8h}, [x1]
ld1 {v0.4h, v1.4h, v2.4h}, [x1]
ld1 {v1.4s, v2.4s, v3.4s, v4.4s}, [x1]
ld1 {v1.2s, v2.2s}, [x1], x3
ld1 {v1.2d, v2.2d, v3.2d, v4.2d}, [x1], x4
movz x3, #0x10
movz x4, #0x20