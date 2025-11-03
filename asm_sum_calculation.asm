section .data
    value1 dd 30        ; First number
    value2 dd 40        ; Second number
    total dd 0          ; Storage for result

section .text
    global _start

_start:
    ; Load the first number into EAX register
    mov eax, [value1]
    
    ; Load the second number into EBX register
    mov ebx, [value2]
    
    ; Add the two numbers (EAX = EAX + EBX)
    add eax, ebx
    
    ; Store the result in the memory location
    mov [total], eax
    
    ; Exit the program
    mov ebx, 0          ; Exit status
    mov eax, 1          ; System call number for exit
    int 0x80            ; Call kernel