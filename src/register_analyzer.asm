default rel

section .data
    value_a     dq 100
    value_b     dq 250
    value_c     dq 500
    byte_data   db 0x3A
    word_data   dw 0x1234
    numbers     dq 10, 20, 30, 40, 50
    bit_a       db 0x3C
    bit_b       db 0x0F

section .bss
    first_direct    resq 1
    first_indirect  resq 1
    third_indexed   resq 1
    second_element  resq 1
    third_element   resq 1
    fifth_element   resq 1
    and_result      resb 1
    or_result       resb 1
    xor_result      resb 1
    not_result      resb 1

section .text
global main

main:
    mov rbp, rsp            ; for correct debugging
    push rbx

    ; load variables
    mov rax, [value_a]
    mov rbx, [value_b]
    mov rcx, [value_c]
    mov al, [byte_data]
    mov dx, [word_data]

    ; change small parts of rax
    mov rax, 0x123456789ABCDEF0
    mov al, 0x55                ; BP 3
    mov ax, 0x1122              ; BP 4
    mov eax, 0xAABBCCDD         ; BP 5, 

    ; same with other registers
    mov rbx, 0x1111111111111111 ; BP 6
    mov rcx, 0x2222222222222222
    mov rdx, 0x3333333333333333
    mov bh, 0xAB
    mov cx, 0xCDEF
    mov edx, 0x44444444

    ; register and immediate
    mov rax, rbx
    mov rcx, 100
    mov rdx, 0x1234

    ; direct
    mov rax, [numbers]
    mov [first_direct], rax

    ; indirect
    lea rbx, [numbers]          ; get address
    mov rax, [rbx]
    mov [first_indirect], rax

    ; base + index
    mov rcx, 2
    mov rax, [rbx + rcx*8]      ; 8 bytes each
    mov [third_indexed], rax

    ; displacement
    mov rax, [rbx + 8]
    mov [second_element], rax
    mov rcx, 1
    mov rax, [rbx + rcx*8 + 8]
    mov [third_element], rax
    mov rcx, 4
    mov rax, [rbx + rcx*8]
    mov [fifth_element], rax

    ; zero flag
    mov rax, 25                 ; BP 9
    sub rax, 25

    ; carry and sign flags
    mov ax, 3                   ; BP 10
    sub ax, 5

    ; overflow flag
    mov al, 127                 ; BP 11
    add al, 1

    ; and
    mov al, [bit_a]             ; BP 12
    and al, [bit_b]
    mov [and_result], al        ; BP 13

    ; or
    mov al, [bit_a]
    or al, [bit_b]
    mov [or_result], al         ; BP 14

    ; xor
    mov al, [bit_a]
    xor al, [bit_b]
    mov [xor_result], al        ; BP 15

    ; not
    mov al, [bit_a]
    not al
    mov [not_result], al        ; BP 16

    pop rbx                     ; BP 17
    xor eax, eax
    ret
