.data
g_limit     dq 0000800000000000h
g_ptr_data  dq g_limit              ; writable pointer
.const
g_ptr_const dq g_limit              ; read-only pointer to data
g_fn_const  dq target_fn            ; read-only pointer to code
.data?
g_ptr_bss   dq ?                    ; uninitialised pointer
.code
target_fn PROC
    xor eax, eax
    ret
target_fn ENDP

data_sbb PROC
    mov rax, g_ptr_data
    cmp rcx, [rax]
    sbb eax, eax
    add eax, -37
    ret
data_sbb ENDP

data_add PROC
    mov rax, g_ptr_data
    add eax, 1
    ret
data_add ENDP

const_sbb PROC
    mov rax, g_ptr_const
    cmp rcx, [rax]
    sbb eax, eax
    add eax, -37
    ret
const_sbb ENDP

const_add PROC
    mov rax, g_ptr_const
    add eax, 1
    ret
const_add ENDP

const_ax16 PROC
    mov rax, g_ptr_const
    movzx eax, ax
    ret
const_ax16 ENDP

constfn_sbb PROC
    mov rax, g_fn_const
    cmp rcx, rax
    sbb eax, eax
    add eax, -37
    ret
constfn_sbb ENDP

constfn_add PROC
    mov rax, g_fn_const
    add eax, 1
    ret
constfn_add ENDP

bss_sbb PROC
    mov rax, g_ptr_bss
    cmp rcx, [rax]
    sbb eax, eax
    add eax, -37
    ret
bss_sbb ENDP

lea_data_sbb PROC
    lea rax, g_limit
    cmp rcx, [rax]
    sbb eax, eax
    add eax, -37
    ret
lea_data_sbb ENDP

lea_code_add PROC
    lea rax, target_fn
    add eax, 1
    ret
lea_code_add ENDP

lea_code_sbb PROC
    lea rax, target_fn
    cmp rcx, rax
    sbb eax, eax
    add eax, -37
    ret
lea_code_sbb ENDP

imm64_sbb PROC
    mov rax, 0140003000h
    cmp rcx, [rax]
    sbb eax, eax
    add eax, -37
    ret
imm64_sbb ENDP

entry PROC
    sub rsp, 28h
    call target_fn
    call data_sbb
    call data_add
    call const_sbb
    call const_add
    call const_ax16
    call constfn_sbb
    call constfn_add
    call bss_sbb
    call lea_data_sbb
    call lea_code_add
    call lea_code_sbb
    call imm64_sbb
    add rsp, 28h
    ret
entry ENDP
END
