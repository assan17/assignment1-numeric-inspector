MULTIPLIER equ 3                          ; constant
section .data
    byte_value    db 0x2A                 ; 1 byte
    word_value    dw 0x1234               ; 2 bytes
    dword_value   dd 0x12345678           ; 4 bytes
    qword_value   dq 0x1122334455667788   ; 8 bytes
    first_number  dq 125                  ; 8 bytes
    second_number dq 8                    ; 8 bytes
    signed_number dq -37                  ; 8 bytes
section .bss
    stored_byte    resq 1      ; copy of byte_value
    stored_word    resq 1      ; copy of word_value
    stored_dword   resq 1      ; copy of dword_value
    stored_qword   resq 1      ; copy of qword_value
    stored_first   resq 1      ; copy of first_number
    stored_second  resq 1      ; copy of second_number
    add_result     resq 1      ; 125 + 8  = 133
    sub_result     resq 1      ; 125 - 8  = 117
    mul_result     resq 1      ; 125 * 8  = 1000
    div_quotient   resq 1      ; 125 / 8  = 15
    div_remainder  resq 1      ; 125 % 8  = 5
    signed_result  resq 1      ; -37 + 8  = -29
section .text
global main
main:
    ; task 1: load values into registers
    movzx rax, byte [byte_value]   ; 1 byte -> 64 bit, zero extension
    movzx r8,  word [word_value]   ; 2 bytes -> 64 bit, zero extension
    mov   ecx, [dword_value]       ; 4 bytes, upper 32 bits cleared automatically
    mov   rdx, [qword_value]       ; 8 bytes, full register
    mov   r9,  [first_number]      ; 125
    mov   r10, [second_number]     ; 8
    ; task 2: store and inspect values
    mov [stored_byte],   rax
    mov [stored_word],   r8
    mov [stored_dword],  rcx
    mov [stored_qword],  rdx
    mov [stored_first],  r9
    mov [stored_second], r10
    ; part C: arithmetic operations
    ; addition
    mov  rax, [first_number]       ; rax = 125
    add  rax, [second_number]      ; rax = 125 + 8 = 133
    mov  [add_result], rax
    ; subtraction
    mov  rax, [first_number]       ; rax = 125
    sub  rax, [second_number]      ; rax = 125 - 8 = 117
    mov  [sub_result], rax
    ; multiplication
    mov  rax, [first_number]       ; rax = 125
    imul rax, [second_number]      ; rax = 125 * 8 = 1000
    mov  [mul_result], rax
    ; unsigned division
    mov  rax, [first_number]       ; dividend low part = 125
    xor  rdx, rdx                  ; dividend high part = 0
    mov  r11, [second_number]      ; divisor = 8
    div  r11                       ; rax = quotient, rdx = remainder
    mov  [div_quotient], rax       ; 15
    mov  [div_remainder], rdx      ; 5
    ; signed operation
    mov  rax, [signed_number]      ; rax = -37
    add  rax, [second_number]      ; rax = -37 + 8 = -29
    mov  [signed_result], rax      ; -29
    xor  rax, rax                  ; return 0
    ret