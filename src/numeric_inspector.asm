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
section .text
global main
main:
    ;write your code here
    xor rax, rax
    ret