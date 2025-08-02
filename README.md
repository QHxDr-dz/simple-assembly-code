🧠 Assembly Code Explanation: Positive Integer Input Loop

This program is written in x86 assembly (NASM syntax) and compiled for Linux systems. It prompts the user to enter a positive integer. If the input is negative, it keeps looping until the user enters a valid (positive) number.
🧩 Code Breakdown

section .data
    prompt db "enter your positive integer: ", 0
    format db "%d", 0

    This section defines constant strings used by printf and scanf.

        prompt is the message shown to the user.

        format is the C-style format string for reading an integer (%d).

section .bss
    number resd 1

    Reserves 4 bytes (1 dword) in memory to store the user's input (number).

section .text
    global main
    extern printf, scanf

    Defines the main entry point (main) and declares external C functions printf and scanf.

🔄 Main Logic:

main:
    push ebp
    mov ebp, esp

    Standard function prologue: saving the base pointer.

input_loop:
    ; printf("enter your positive integer: ");
    push prompt
    call printf
    add esp, 4

    Calls printf(prompt) to display the message.

    Cleans the stack after the call by adjusting esp.

    ; scanf("%d", &number);
    push number
    push format
    call scanf
    add esp, 8

    Calls scanf("%d", &number) to read an integer from the user.

    Two values are pushed: the address of number and the format string.

    Stack is cleaned after the call.

    ; if (number < 0) goto input_loop;
    mov eax, [number]
    cmp eax, 0
    jl input_loop

    Checks if the input is less than zero.

    If so, the program jumps back to re-prompt the user.

    mov eax, 0
    leave
    ret

    Function epilogue and return.

⚙️ How to Assemble and Run (Linux)

nasm -f elf32 input_loop.asm -o input_loop.o
gcc -m32 input_loop.o -o input_loop
./input_loop

    Note: This code is 32-bit, so you must have 32-bit libraries installed (gcc-multilib on Ubuntu).

✅ Summary

This program demonstrates:

    Loop control with labels

    Calling C functions (printf, scanf) from assembly

    Conditional branching

    User input validation

It's a great starting point for learning I/O and loops in NASM using Linux system calls and C library interop.
