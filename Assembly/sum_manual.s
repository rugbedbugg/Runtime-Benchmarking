    .text
    .global sum
    .type sum, @function

sum:
    xor     %rax, %rax        # uint64_t sum = 0
    test    %rsi, %rsi        # if n == 0
    je      .done

.loop:
    movl    (%rdi), %edx      # load uint32_t
    addq    %rdx, %rax        # zero-extended add
    addq    $4, %rdi          # advance pointer
    dec     %rsi              # n--
    jne     .loop

.done:
    ret


