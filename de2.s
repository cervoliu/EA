// adpcm_decoder_optimized:
// 优化思路:
// 1. 循环展开: 每个循环迭代处理一个完整的字节 (2个样本)，而不是半个字节。
//    这使得循环总次数减半，显著降低了 b.ne 指令带来的分支开销。
// 2. 消除分支: 完全移除了用于在高、低半字节之间切换的 w8 寄存器和 cbnz 分支。
// 3. 预处理: 在主循环开始前，处理好单数样本的情况，使得主循环逻辑更整洁。
//
// 寄存器分配:
//   x0: 输入ADPCM数据指针 (src)
//   x1: 输出PCM数据指针 (dst)
//   w2: 剩余样本数量 (count)
//   x3: 状态指针 (predictor, index)
//   w4: 当前步长索引 (index)
//   w5: 当前预测器/样本值 (predictor)
//   x13: g_info 表基地址
//   x17: g_info + 0x170 表基地址

adpcm_decoder_optimized:
    // --- Prologue: 初始化 ---
    ldrb    w4, [x3, #2]            // 加载初始 index
    adrp    x13, g_info
    add     x13, x13, :lo12:g_info  // 加载 g_info 的地址
    ldrsh   w5, [x3]                // 加载初始 predictor (16-bit signed)
    add     x17, x13, #0x170        // 设置第二个查找表的地址

    cmp     w2, #0x0
    b.le    L_exit                  // 如果没有样本需要解码，直接退出

    // --- 主循环设置 ---
    mov     w16, #0x58              // index 最大值 (88)
    mov     w15, #0xffff8000        // PCM 最小值 (-32768)
    mov     w9, #0x7fff             // PCM 最大值 (32767)
    
    // 将样本数除以2，得到主循环的迭代次数
    lsr     w8, w2, #1              
    cmp     w8, #0x0
    b.eq    L_handle_single         // 如果少于2个样本，直接跳转到单样本处理

L_main_loop:
    // 每个循环处理一个字节 (2个样本)
    subs    w8, w8, #1              // 循环计数器减1，并设置标志位
    ldrb    w14, [x0], #1           // 加载一个ADPCM字节，并使指针前进

    // --- 解码第一个半字节 (Low Nibble) ---
    and     w6, w14, #0xf           // 提取低4位 (nibble)
    ldr     w7, [x13, w4, sxtw #2]  // step = step_table[index]
    
    // 计算差值 (diff)
    asr     w10, w7, #3
    add     w11, w10, w7
    tst     w6, #4
    csel    w10, w11, w10, ne
    tst     w6, #2
    add     w11, w10, w7, asr #1
    csel    w10, w11, w10, ne
    tst     w6, #1
    add     w11, w10, w7, asr #2
    csel    w10, w11, w10, ne
    
    // 更新 predictor
    tst     w6, #8
    sub     w11, w5, w10
    add     w10, w5, w10
    csel    w5, w10, w11, eq        // if (sign_bit) predictor -= diff else predictor += diff

    // predictor 裁剪到 [-32768, 32767]
    cmn     w5, #0x8000
    csel    w5, w5, w15, ge
    cmp     w5, w9
    csel    w5, w5, w9, le

    // 更新 index
    ldr     w11, [x17, w6, sxtw #2] // adjustment = index_table[nibble]
    add     w4, w4, w11
    cmp     w4, #0x58
    csel    w4, w4, w16, le         // index = min(index, 88)
    cmp     w4, #0x0
    csel    w4, w4, wzr, ge         // index = max(index, 0)
    
    strh    w5, [x1], #2            // 存储第一个PCM样本，并使指针前进

    // --- 解码第二个半字节 (High Nibble) ---
    ubfx    w6, w14, #4, #4         // 提取高4位 (nibble)
    ldr     w7, [x13, w4, sxtw #2]  // step = step_table[new_index]
    
    // 重复计算差值的过程
    asr     w10, w7, #3
    add     w11, w10, w7
    tst     w6, #4
    csel    w10, w11, w10, ne
    tst     w6, #2
    add     w11, w10, w7, asr #1
    csel    w10, w11, w10, ne
    tst     w6, #1
    add     w11, w10, w7, asr #2
    csel    w10, w11, w10, ne

    // 更新 predictor
    tst     w6, #8
    sub     w11, w5, w10
    add     w10, w5, w10
    csel    w5, w10, w11, eq

    // predictor 裁剪
    cmn     w5, #0x8000
    csel    w5, w5, w15, ge
    cmp     w5, w9
    csel    w5, w5, w9, le

    // 更新 index
    ldr     w11, [x17, w6, sxtw #2]
    add     w4, w4, w11
    cmp     w4, #0x58
    csel    w4, w4, w16, le
    cmp     w4, #0x0
    csel    w4, w4, wzr, ge
    
    strh    w5, [x1], #2            // 存储第二个PCM样本

    b.ne    L_main_loop             // 如果循环计数器不为0，继续循环

L_handle_single:
    // --- 清理: 处理剩余的单个样本 (如果总数为奇数) ---
    tst     w2, #1                  // 检查原始样本数是否为奇数
    b.eq    L_exit                  // 如果是偶数，直接退出

    ldrb    w14, [x0]               // 加载最后一个字节
    and     w6, w14, #0xf           // 我们只处理它的低4位
    ldr     w7, [x13, w4, sxtw #2]
    
    // 再次执行单次解码逻辑
    asr     w10, w7, #3
    add     w11, w10, w7
    tst     w6, #4
    csel    w10, w11, w10, ne
    tst     w6, #2
    add     w11, w10, w7, asr #1
    csel    w10, w11, w10, ne
    tst     w6, #1
    add     w11, w10, w7, asr #2
    csel    w10, w11, w10, ne
    
    tst     w6, #8
    sub     w11, w5, w10
    add     w10, w5, w10
    csel    w5, w10, w11, eq
    
    cmn     w5, #0x8000
    csel    w5, w5, w15, ge
    cmp     w5, w9
    csel    w5, w5, w9, le

    ldr     w11, [x17, w6, sxtw #2]
    add     w4, w4, w11
    cmp     w4, #0x58
    csel    w4, w4, w16, le
    cmp     w4, #0x0
    csel    w4, w4, wzr, ge
    
    strh    w5, [x1], 2                // 存储最后一个样本

L_exit:
    // --- Epilogue: 保存状态 ---
    strh    w5, [x3]                // 保存最终的 predictor
    strb    w4, [x3, #2]            // 保存最终的 index
    ret

.data
g_info:
.size g_info, 256
