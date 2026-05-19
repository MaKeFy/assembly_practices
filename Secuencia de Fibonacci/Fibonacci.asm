section .data
    fmt_in     db "%d", 0
    fmt_term   db "%u", 0
    fmt_comma  db ", ", 0
    msg_input  db "Cantidad de terminos (n > 0): ", 0
    newline    db 10, 0

section .bss
    n          resd 1
    val_n      resd 1
    val_prev   resd 1

section .text
    global _main
    extern _printf
    extern _scanf
    extern _system

_main:
    push ebp
    mov ebp, esp

    ; Solicitar n
    push msg_input
    call _printf
    add esp, 4

    ; Leer n
    push n
    push fmt_in
    call _scanf
    add esp, 8

    ; Validar n > 0
    mov ecx, [n]
    cmp ecx, 0
    jle finalizar

    ; Inicializar valores: F(0)=0, F(1)=1
    mov eax, 0      ; Termino actual
    mov ebx, 1      ; Termino siguiente
    mov edi, 1      ; Contador de terminos procesados

bucle_fibonacci:
    mov [val_n], eax    ; Guardar actual para imprimir
    mov [val_prev], ebx ; Guardar siguiente

    ; Imprimir el numero actual
    push eax
    push fmt_term
    call _printf
    add esp, 8

    ; ¿Es el último término? (Para no poner la coma final)
    mov ecx, [n]
    cmp edi, ecx
    jge salto_linea

    ; Imprimir coma
    push fmt_comma
    call _printf
    add esp, 4

    ; Calcular siguiente: temp = actual + siguiente
    mov eax, [val_n]
    mov ebx, [val_prev]
    mov edx, eax
    add edx, ebx    ; edx = F(n) + F(n-1)

    ; Rotar valores
    mov eax, ebx    ; El actual ahora es el que era siguiente
    mov ebx, edx    ; El siguiente es la suma calculada

    inc edi
    jmp bucle_fibonacci

salto_linea:
    push newline
    call _printf
    add esp, 4

finalizar:
    ; Pausa para que no se cierre la ventana
    push p_cmd
    call _system
    add esp, 4

    mov esp, ebp
    pop ebp
    xor eax, eax
    ret

section .data
    p_cmd db "pause", 0