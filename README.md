# Assignment 1 Numeric Data Inspector
# Serikbek Assanali, IT 2607

A. Overview

In this assignment 1 I wrote a program called Numeric Data Inspector in sasm in nasm x86-64. The goal is to write the code where I will see how numbers of different sizes are stored in the memory, and how basic arithmetic operations are done with CPU registers. The results of the operations I saw using the SASM debugger.
The program does:
1) Declares variable of 4 sizes( byte, word, doubleword, quadword) in . data section and one constant MULTIPLIER.
2) Loads these variables from memory to the registers through movzx operation for byte and word, and mov operation for doubleword and quadword.
3) Stores the values from register into another variables that was declared in .bss section, it was made to check that the values did not change then I move them to the registers
4) Does arithmetic operations such as addition, subtraction, multiplication, division with first_number and second_number. The results of the operations was stored in memory to verify in the debugger that the results are correct. 
5) Calculates the sum of -37 and 8, which shows that the negative numbers arithmetic operations works too.

B. Environment and Program Structure 

My Environment:

OS: Windows 11

IDE: SASM


Assembler: NASM

Mode: x86-64

Main program sections:
1) section .data holds variables that already have a value when the program start
2) section .bss holds variables that only get reserved space( no initial value, filled with zero)
3) section .text hold the actual instructions, the code.
The constant MULTIPLIER equ 3 is written outside of any sections, because it is the constant and it is not stored in the memory

The entry point of the program is

    global main
    main:
        ; code
        xor rax, rax
        ret

global main makes the label main visible to the linker. When the SASM builds the program, it calls main, and in the end of the main function it returns 0 to go back to the runtime.

Registers are tiny storage cells inside the CPU. They are very fast, but there are only 16 general purpose ones, each is 64 bit.
Memory is the RAM, it is much bigger but slower than registers. In NASM every variable has an address, and to read the value of it we use square brackets [].
Instructions in x64 does not allow to do memory to memory operations, at least one of them should be register. I used rax, rcx, rdx, r8, r9, r10, r11 registers in my work. I didn't use callee-saved registers, because in that case we need to store and return their initial value.

C. Data Representation

db, dw, dd and dq reserve 1, 2, 4 and 8 bytes (8, 16, 32 and 64 bits). byte_value = 0x2A, word_value = 0x1234, dword_value = 0x12345678, qword_value = 0x1122334455667788, and first_number, second_number and signed_number are 8 byte values 125, 8 and -37. A variable has an address and can change, but an equ constant is just a name that NASM replaces with 3. One hex digit is 4 bits, so 42 = 0x2A = 0010 1010, 125 = 0x7D = 0111 1101 and 8 = 0x08 = 0000 1000. Negative numbers use two’s complement: flip the bits and add 1. 37 = 0010 0101, flipped 1101 1010, plus 1 is 1101 1011 = 0xDB, so -37 in 64 bits is 0xFFFFFFFFFFFFFFDB. In the same way -29 = 0xFFFFFFFFFFFFFFE3. x64 is little-endian, so the lowest byte comes first in memory: qword_value is stored as 88, 77, 66, 55, 44, 33, 22, 11, and [qword_value] reads it back as 0x1122334455667788.

D. Implementation and Results

For data transfer I used MOVZX for the byte and the word, because it copies a small value into a 64 bit register and fills the upper bits with zeros. For the dword I used mov ecx, because writing a 32 bit register clears the upper half automatically. For 8 byte values a plain mov is enough. Then I stored every register into its own .bss variable, which shows the difference between register and memory operands. For arithmetic I used ADD and SUB (like += and -=), and IMUL rax, src for multiplication. DIV divides rdx:rax by a register, so I cleared rdx first and put the divisor 8 into r11. After DIV, rax holds the quotient and rdx holds the remainder. The signed result uses the same add, and two’s complement makes -37 + 8 come out as -29.

Table:

| Check | Expected | Actual |
|---|---|---|
| Registers after load | rax = 0x2A, r8 = 0x1234, rcx = 0x12345678, rdx = qword_value, r9 = 125, r10 = 8 | rax = 0x2A, r8 = 0x1234, rcx = 0x12345678, rdx = qword_value, r9 = 125, r10 = 8 |
| add_result | 133 | 133 |
| sub_result | 117 | 117 |
| mul_result | 1000 | 1000 |
| div_quotient | 15 | 15 |
| div_remainder | 5 | 5 |
| signed_result | -29 | -29 |

Screenshots:

1. Registers after loading the values

![Registers after load](docs/screenshots/01_registers_loaded.png)

2. Values stored in memory

![Memory stored](docs/screenshots/02_memory_stored.png)

3. Results of the arithmetic operations

![Arithmetic results](docs/screenshots/03_arithmetic_results.png)

4. Quotient and remainder after division

![Division](docs/screenshots/04_division.png)

5. Negative result -29

![Negative result](docs/screenshots/05_negative_result.png)

E. Instructions to Assemble and Run

Clone the repository and open src/numeric_inspector.asm in SASM. In Settings, Build, set Mode to x64 and Assembler to NASM. Build and run by pressing the green triangle button in the upper section menubar. The program prints nothing and returns 0. To check the values, put a breakpoint on xor rax, rax, start Debug, and open Show Registers and Show Memory.

F. Reflection: 

Before this I only wrote C++ for competitive programming, where a + b is one line. But in assembly I needed to write every step by hand. Load the value from memory to register, do the operation, and store the result back. It showed me that every instruction moves data between registers and memory.

The hardest part for me was to understand how the division works. In C++ I just wrote a/b for the division, or a%b for the remainder. But in assembly division concatenates rdx:rax, and divides it by r11 in my code. rdx will be the remainder, rax will be the quotient. Before the division we should make rdx equal to 0. It also suprised me, how complex is the operation of the division in the low level languages. Assembly code is much longer than C++, but it teaches how we manage the memory.

Answers to the questions:

1. Binary, decimal and hexadecimal are three ways to write the same number, with base 2, 10 and 16. Decimal uses digits 0-9 and is what people use. Binary uses only 0 and 1, Hex uses 0-9 and A-F (A = 10 … F = 15).
2. To get binary, divide by 2 and read the remainders from bottom to top: 42 / 2 = 21, remainder 0. 21 / 2 = 10, remainder 1. 10 / 2 = 5, remainder 0. 5 / 2 = 2, remainder 1. 2 / 2 = 1, remainder 0. 1 / 2 = 0, remainder 1. Reading from the bottom gives 101010, it is 0010 1010 as a full byte. To get hex, split the bits into groups of 4: 0010 = 2 and 1010 = A, so 42 = 0x2A.
3. ⁠A byte is 8 bits (db), a word is 16 bits (dw), a doubleword is 32 bits (dd) and a quadword is 64 bits (dq).
4. ⁠Unsigned numbers can only be 0 or positive, and all bits are used for the value. With 64 bits the range is 0 to 2^64 - 1. Signed numbers can also be negative, the highest bit shows the sign (1 means negative), and the 64-bit range is -2^63 to 2^63 - 1.
5. ⁠In two's complement flip all the bits and add 1. For example, 3 is 0011, after flipping the bits it is 1100, after adding one is 1101. 1101 is -3 in two’s complement.
6. ⁠Little-endian means the lowest byte is stored at the lowest address, so 0x1234 is stored as 34 12. It is used because the low part of a number is then always at its start address, whatever size we read.
7. ⁠A register is inside the CPU. It is very fast, has a name, and there are only a few of them. Memory is in RAM. It is slower and much bigger, and every location has an address.
8. ⁠MOVZX copies an 8 bit or 16 bit value into the low part of the register and fills the rest with zeros.
9. ⁠MOV copies between operands of the same size. MOVZX copies a smaller value into a bigger register with zero extension.
10. ⁠The instruction pointer holds the address of the next instruction to execute. General purpose registers hold the data the CPU is working on right now.
