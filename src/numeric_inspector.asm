MULTIPLIER equ 3
section .data
    byte_value    db 0x2A                 ; 1 byte
    word_value    dw 0x1234               ; 2 byte
    dword_value   dd 0x12345678           ; 4 byte
    qword_value   dq 0x1122334455667788   ; 8 byte
    first_number  dq 125                  ; 8 byte
    second_number dq 8                    ; 8 byte
    signed_number dq -37                  ; 8 byte
section .bss
    stored_byte    resq 1      ; copy of byte_value
    stored_word    resq 1      ; copy of word_value
    stored_dword   resq 1      ; copy of dword_value
    stored_qword   resq 1      ; copy of qword_value
    stored_first   resq 1      ; copy of first_number
    stored_second  resq 1      ; copy of second_number
section .text
global main
main:
    ;task 1 Load values into registers
    movzx rax, byte [byte_value]   ; need to use movzx to use zero ext
    movzx rbx, word [word_value]   ; need to use movzx to use zero ext
    mov   ecx, [dword_value]       ; extends zero itself
    mov   rdx, [qword_value]       ; no need to place zero, full bytes
    mov   rsi, [first_number]      ; 125
    mov   rdi, [second_number]     ; 8
    ;task 2  Store and inspect values
    mov [stored_byte],   rax
    mov [stored_word],   rbx
    mov [stored_dword],  rcx
    mov [stored_qword],  rdx
    mov [stored_first],  rsi
    mov [stored_second], rdi
    xor rax, rax
    ret