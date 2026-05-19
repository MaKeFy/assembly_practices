section .data
    fmt_in          db "%d %d", 0
    msg_input       db "Introduce el multiplicando y el multiplicador (ej. 5 4): ", 0
    fmt_res         db "El producto es: %d", 10, 0
    p_cmd           db "pause", 0

section .bss
    multiplicando   resd 1
    multiplicador   resd 1

section .text
    global _main
    extern _printf
    extern _scanf
    extern _system

_main:
    push ebp
    mov ebp, esp

    ; Solicitar los dos números
    push msg_input
    call _printf
    add esp, 4

    ; Leer los dos números en una sola llamada a scanf
    push multiplicador
    push multiplicando
    push fmt_in
    call _scanf
    add esp, 12

    ; Inicializar registros para la operación
    mov edx, [multiplicando]    ; edx = El valor que se va a sumar repetidamente
    mov ecx, [multiplicador]    ; ecx = Registro contador (multiplicador)
    mov eax, 0                  ; eax = Acumulador inicializado en cero

    ; Validación técnica: si el multiplicador es 0, el resultado es 0
    cmp ecx, 0
    je imprimir_resultado

bucle_suma:
    add eax, edx                ; Sumar el multiplicando al acumulador
    loop bucle_suma             ; Decrementa ecx y salta si ecx != 0

imprimir_resultado:
    ; Imprimir el producto final almacenado en eax
    push eax
    push fmt_res
    call _printf
    add esp, 8

finalizar:
    ; Pausa institucional de Windows para que la consola persista
    push p_cmd
    call _system
    add esp, 4

    mov esp, ebp
    pop ebp
    xor eax, eax
    ret