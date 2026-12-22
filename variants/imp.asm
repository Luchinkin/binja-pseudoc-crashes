EXTERN __imp_TotallyMadeUpLimit:QWORD
EXTERN __imp_MadeUpFunction:QWORD
.code
imp_sbb PROC
    mov rax, __imp_TotallyMadeUpLimit
    cmp rcx, [rax]
    sbb eax, eax
    add eax, -37
    ret
imp_sbb ENDP

imp_add PROC
    mov rax, __imp_TotallyMadeUpLimit
    add eax, 1
    ret
imp_add ENDP

imp_mov PROC
    mov rax, __imp_TotallyMadeUpLimit
    mov eax, eax
    ret
imp_mov ENDP

imp_movreg PROC
    mov rdx, __imp_TotallyMadeUpLimit
    mov eax, edx
    ret
imp_movreg ENDP

imp_xor PROC
    mov rax, __imp_TotallyMadeUpLimit
    xor eax, ecx
    ret
imp_xor ENDP

imp_neg PROC
    mov rax, __imp_TotallyMadeUpLimit
    neg eax
    ret
imp_neg ENDP

imp_test PROC
    mov rax, __imp_TotallyMadeUpLimit
    test eax, eax
    setz al
    movzx eax, al
    ret
imp_test ENDP

imp_cmp PROC
    mov rax, __imp_TotallyMadeUpLimit
    cmp eax, ecx
    sete al
    movzx eax, al
    ret
imp_cmp ENDP

imp_store PROC
    mov rax, __imp_TotallyMadeUpLimit
    mov dword ptr [rcx], eax
    xor eax, eax
    ret
imp_store ENDP

imp_adc PROC
    mov rax, __imp_TotallyMadeUpLimit
    cmp rcx, rdx
    adc eax, eax
    ret
imp_adc ENDP

imp_ax16 PROC
    mov rax, __imp_TotallyMadeUpLimit
    movzx eax, ax
    ret
imp_ax16 ENDP

imp_al8 PROC
    mov rax, __imp_TotallyMadeUpLimit
    movzx eax, al
    ret
imp_al8 ENDP

imp_load32 PROC
    mov eax, dword ptr __imp_TotallyMadeUpLimit
    ret
imp_load32 ENDP

imp_q_add PROC
    mov rax, __imp_TotallyMadeUpLimit
    add rax, 1
    ret
imp_q_add ENDP

imp_q_shr PROC
    mov rax, __imp_TotallyMadeUpLimit
    shr rax, 32
    ret
imp_q_shr ENDP

impfn_add PROC
    mov rax, __imp_MadeUpFunction
    add eax, 1
    ret
impfn_add ENDP

impfn_sbb PROC
    mov rax, __imp_MadeUpFunction
    cmp rcx, rax
    sbb eax, eax
    add eax, -37
    ret
impfn_sbb ENDP

entry PROC
    sub rsp, 28h
    call imp_sbb
    call imp_add
    call imp_mov
    call imp_movreg
    call imp_xor
    call imp_neg
    call imp_test
    call imp_cmp
    call imp_store
    call imp_adc
    call imp_ax16
    call imp_al8
    call imp_load32
    call imp_q_add
    call imp_q_shr
    call impfn_add
    call impfn_sbb
    add rsp, 28h
    ret
entry ENDP
END
