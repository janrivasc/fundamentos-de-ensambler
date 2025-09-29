guardar_mayor:
; Programa en ensamblador x86_64 para Linux (NASM)
; Determina cuál es el mayor de tres números dados
; Autor: janrivasc
; Fecha: 29/09/2025

section .data
    num1 db 10        ; Primer número
    num2 db 25        ; Segundo número
    num3 db 15        ; Tercer número
    mensaje db "El mayor es: ", 0
    resultado db 0    ; Variable para guardar el mayor

section .text
    global _start

_start:
    ; Cargar los números en registros
    mov al, [num1]    ; AL = num1
    mov bl, [num2]    ; BL = num2
    mov cl, [num3]    ; CL = num3

    ; Comparar num1 y num2
    cmp al, bl
    jge num1_mayor    ; Si num1 >= num2, ir a num1_mayor
    mov al, bl        ; AL = num2

num1_mayor:
    ; Comparar el mayor actual (AL) con num3
    cmp al, cl
    jge guardar_mayor ; Si AL >= num3, guardar AL
    mov al, cl        ; AL = num3


    mov [resultado], al   ; Guardar el mayor en resultado

    ; Mostrar mensaje
    mov rdx, 13           ; Longitud del mensaje
    mov rsi, mensaje      ; Dirección del mensaje
    mov rdi, 1            ; File descriptor (stdout)
    mov rax, 1            ; syscall: write
    syscall

    ; Mostrar el resultado (como carácter)
    mov al, [resultado]
    add al, '0'           ; Convertir a carácter ASCII
    mov [resultado], al
    mov rdx, 1            ; Longitud: 1
    mov rsi, resultado    ; Dirección del resultado
    mov rdi, 1            ; stdout
    mov rax, 1            ; syscall: write
    syscall

    ; Salir del programa
    mov rax, 60           ; syscall: exit
    xor rdi, rdi          ; Código de salida 0
    syscall
    int 0x80
