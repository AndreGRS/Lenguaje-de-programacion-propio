; ============================================================
; Codigo ensamblador generado automaticamente
; Arquitectura : x86-64  |  SO: Linux  |  Formato: NASM
;
; Compilar:
;   nasm -f elf64 salida.asm -o salida.o
;   gcc  salida.o -o salida -no-pie
; Ejecutar:
;   ./salida
; ============================================================

section .note.GNU-stack noalloc noexec nowrite progbits

    extern printf
    extern scanf
    global main

section .data
    fmt_int  db "%ld", 10, 0   ; formato para printf (entero + newline)
    fmt_read db "%ld", 0        ; formato para scanf

section .bss
    a                    resq 1          ; int
    b                    resq 1          ; int
    c                    resq 1          ; int

section .text

main:
    push rbp
    mov  rbp, rsp
    and  rsp, -16            ; alinear stack a 16 bytes (ABI x86-64)

    mov  rax, 10
    push rax
    ; --- a = expr ---
    pop  rax
    mov  [a], rax

    mov  rax, 3
    push rax
    ; --- b = expr ---
    pop  rax
    mov  [b], rax

    mov  rax, 0
    push rax
    ; --- c = expr ---
    pop  rax
    mov  [c], rax

    mov  rax, [a]
    push rax
    mov  rax, [b]
    push rax
    mov  rax, 2
    push rax
    pop  rbx
    pop  rax
    imul rax, rbx
    push rax
    pop  rbx
    pop  rax
    add  rax, rbx
    push rax
    mov  rax, 4
    push rax
    pop  rbx
    pop  rax
    sub  rax, rbx
    push rax
    ; --- c = expr ---
    pop  rax
    mov  [c], rax

    mov  rax, [c]
    push rax
    ; --- out ---
    pop  rsi
    lea  rdi, [rel fmt_int]
    xor  eax, eax
    call printf

    mov  rax, [c]
    push rax
    mov  rax, 10
    push rax
    pop  rbx
    pop  rax
    cmp  rax, rbx
    jle L0

    mov  rax, [a]
    push rax
    ; --- out ---
    pop  rsi
    lea  rdi, [rel fmt_int]
    xor  eax, eax
    call printf

L0:

L1:
    mov  rax, [a]
    push rax
    mov  rax, [b]
    push rax
    pop  rbx
    pop  rax
    cmp  rax, rbx
    jle L2

    mov  rax, [a]
    push rax
    mov  rax, 1
    push rax
    pop  rbx
    pop  rax
    sub  rax, rbx
    push rax
    ; --- a = expr ---
    pop  rax
    mov  [a], rax

    mov  rax, [b]
    push rax
    mov  rax, 1
    push rax
    pop  rbx
    pop  rax
    add  rax, rbx
    push rax
    ; --- b = expr ---
    pop  rax
    mov  [b], rax

    jmp  L1
L2:

    mov  rax, [a]
    push rax
    mov  rax, [b]
    push rax
    pop  rbx
    pop  rax
    add  rax, rbx
    push rax
    mov  rax, [a]
    push rax
    mov  rax, [b]
    push rax
    pop  rbx
    pop  rax
    sub  rax, rbx
    push rax
    pop  rbx
    pop  rax
    imul rax, rbx
    push rax
    ; --- c = expr ---
    pop  rax
    mov  [c], rax

    mov  rax, [c]
    push rax
    ; --- out ---
    pop  rsi
    lea  rdi, [rel fmt_int]
    xor  eax, eax
    call printf

    jmp  L3       ; saltar el cuerpo del procedimiento

proc_test:
    push rbp
    mov  rbp, rsp

    mov  rax, [a]
    push rax
    ; --- out ---
    pop  rsi
    lea  rdi, [rel fmt_int]
    xor  eax, eax
    call printf

    mov  rax, [b]
    push rax
    ; --- out ---
    pop  rsi
    lea  rdi, [rel fmt_int]
    xor  eax, eax
    call printf

    pop  rbp
    ret

L3:             ; fin procedimiento

    ; --- fin del programa ---
    xor  eax, eax
    leave
    ret
