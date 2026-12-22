.code
cond_750 PROC
    REPT 750
        cmp rcx, 1
        jne cond_fail_750
        cmp rdx, 2
        jne cond_fail_750
    ENDM
    mov eax, 1
    ret
    cond_fail_750:
    xor eax, eax
    ret
cond_750 ENDP

cond_1000 PROC
    REPT 1000
        cmp rcx, 1
        jne cond_fail_1000
        cmp rdx, 2
        jne cond_fail_1000
    ENDM
    mov eax, 1
    ret
    cond_fail_1000:
    xor eax, eax
    ret
cond_1000 ENDP

cond_1250 PROC
    REPT 1250
        cmp rcx, 1
        jne cond_fail_1250
        cmp rdx, 2
        jne cond_fail_1250
    ENDM
    mov eax, 1
    ret
    cond_fail_1250:
    xor eax, eax
    ret
cond_1250 ENDP

cond_1500 PROC
    REPT 1500
        cmp rcx, 1
        jne cond_fail_1500
        cmp rdx, 2
        jne cond_fail_1500
    ENDM
    mov eax, 1
    ret
    cond_fail_1500:
    xor eax, eax
    ret
cond_1500 ENDP

cond_1750 PROC
    REPT 1750
        cmp rcx, 1
        jne cond_fail_1750
        cmp rdx, 2
        jne cond_fail_1750
    ENDM
    mov eax, 1
    ret
    cond_fail_1750:
    xor eax, eax
    ret
cond_1750 ENDP

entry PROC
    sub rsp, 28h
    call cond_750
    call cond_1000
    call cond_1250
    call cond_1500
    call cond_1750
    add rsp, 28h
    ret
entry ENDP
END
