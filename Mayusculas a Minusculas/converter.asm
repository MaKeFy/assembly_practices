; -----------------------------------------------------------------------------
; Nombre: Alternador de Caso (Case Converter)
; Objetivo: Convertir una cadena de mayúsculas a minúsculas en x86 (32 bits).
; Arquitectura: Windows x86 (Win32)
; Herramientas: NASM y Linker (MinGW o MSVC)
; -----------------------------------------------------------------------------

extern _GetStdHandle@4
extern _WriteFile@20
extern _ExitProcess@4

section .data
    ; Entrada: Cadena de texto predefinida en memoria
    msg_input  db 'ESTA ES UNA PRUEBA DE CONVERSION A MINUSCULAS', 10, 0
    len_input  equ $ - msg_input
    
    stdout_query equ -11    ; STD_OUTPUT_HANDLE

section .bss
    bytes_written resd 1    ; Variable para almacenar bytes escritos por WriteFile

section .text
    global _main

_main:
    ; --- PROCESO DE CONVERSIÓN ---
    ; Usamos ESI como puntero para recorrer la cadena byte a byte
    mov esi, msg_input

convert_loop:
    mov al, [esi]           ; Cargamos el carácter actual en AL
    test al, al             ; Verificamos si es el fin de la cadena (null terminator)
    jz print_result         ; Si es 0, saltamos a la impresión

    ; Verificamos si el carácter está en el rango 'A' (65) a 'Z' (90)
    cmp al, 'A'
    jl next_char            ; Si es menor a 'A', no es una letra mayúscula
    cmp al, 'Z'
    jg next_char            ; Si es mayor a 'Z', no es una letra mayúscula

    ; Transformación: Sumar 32 (20h) para convertir a minúscula
    add al, 32
    mov [esi], al           ; Guardamos el cambio de vuelta en la memoria

next_char:
    inc esi                 ; Movemos el puntero al siguiente byte
    jmp convert_loop        ; Repetimos el ciclo

print_result:
    ; --- IMPRESIÓN EN CONSOLA (Win32 API) ---
    ; 1. Obtener el Handle de la salida estándar (stdout)
    ; hStdOut = GetStdHandle(STD_OUTPUT_HANDLE)
    push stdout_query
    call _GetStdHandle@4
    mov ebx, eax            ; Guardamos el handle en EBX

    ; 2. Escribir la cadena modificada en la consola
    ; WriteFile(hStdOut, msg_input, len_input, &bytes_written, NULL)
    push 0                  ; lpOverlapped
    push bytes_written      ; lpNumberOfBytesWritten
    push len_input          ; nNumberOfBytesToWrite
    push msg_input          ; lpBuffer
    push ebx                ; hFile
    call _WriteFile@20

    ; --- SALIDA DEL PROGRAMA ---
    ; ExitProcess(0)
    push 0
    call _ExitProcess@4
