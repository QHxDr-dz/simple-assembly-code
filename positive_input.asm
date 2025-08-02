section .data
    prompt db "enter your positive integer: ", 0
    format db "%d", 0

section .bss
    number resd 1

section .text
    global main
    extern printf, scanf

main:
    push ebp
    mov ebp, esp

input_loop:
    ; printf("enter your positive integer: ");
    push prompt
    call printf
    add esp, 4

    ; scanf("%d", &number);
    push number
    push format
    call scanf
    add esp, 8

    ; if (number < 0) goto input_loop;
    mov eax, [number]
    cmp eax, 0
    jl input_loop

    mov eax, 0
    leave
    ret
