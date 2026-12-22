.code
deref_500 PROC
    mov rax, rcx
    REPT 500
        mov rax, [rax+8]
    ENDM
    ret
deref_500 ENDP

deref_2000 PROC
    mov rax, rcx
    REPT 2000
        mov rax, [rax+8]
    ENDM
    ret
deref_2000 ENDP

deref_6000 PROC
    mov rax, rcx
    REPT 6000
        mov rax, [rax+8]
    ENDM
    ret
deref_6000 ENDP

deref_15000 PROC
    mov rax, rcx
    REPT 15000
        mov rax, [rax+8]
    ENDM
    ret
deref_15000 ENDP

arith_500 PROC
    mov rax, rcx
    REPT 500
        add rax, rdx
        imul rax, r8
    ENDM
    ret
arith_500 ENDP

arith_2000 PROC
    mov rax, rcx
    REPT 2000
        add rax, rdx
        imul rax, r8
    ENDM
    ret
arith_2000 ENDP

arith_9000 PROC
    mov rax, rcx
    REPT 9000
        add rax, rdx
        imul rax, r8
    ENDM
    ret
arith_9000 ENDP

cond_500 PROC
    REPT 500
        cmp rcx, 1
        jne cond_fail_500
        cmp rdx, 2
        jne cond_fail_500
    ENDM
    mov eax, 1
    ret
    cond_fail_500:
    xor eax, eax
    ret
cond_500 ENDP

cond_2000 PROC
    REPT 2000
        cmp rcx, 1
        jne cond_fail_2000
        cmp rdx, 2
        jne cond_fail_2000
    ENDM
    mov eax, 1
    ret
    cond_fail_2000:
    xor eax, eax
    ret
cond_2000 ENDP

cond_6000 PROC
    REPT 6000
        cmp rcx, 1
        jne cond_fail_6000
        cmp rdx, 2
        jne cond_fail_6000
    ENDM
    mov eax, 1
    ret
    cond_fail_6000:
    xor eax, eax
    ret
cond_6000 ENDP

sink PROC
    mov rax, rcx
    ret
sink ENDP

struct_init PROC
    sub rsp, 48h
    mov dword ptr [rsp+20h], 1
    mov dword ptr [rsp+24h], 2
    mov qword ptr [rsp+28h], 3
    lea rcx, [rsp+20h]
    call sink
    add rsp, 48h
    ret
struct_init ENDP

entry PROC
    sub rsp, 28h
    call deref_500
    call deref_2000
    call deref_6000
    call deref_15000
    call arith_500
    call arith_2000
    call arith_9000
    call cond_500
    call cond_2000
    call cond_6000
    call sink
    call struct_init
    add rsp, 28h
    ret
entry ENDP
END
