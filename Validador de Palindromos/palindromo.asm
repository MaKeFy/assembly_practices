section .data
    fmt_in      db "%s", 0
    msg_input   db "Introduce una palabra o numero: ", 0
    msg_es      db "Es palindromo", 10, 0
    msg_no      db "No es palindromo", 10, 0
    p_cmd       db "pause", 0

section .bss
    cadena      resb 100    ; Reserva 100 bytes para la cadena

section .text
    global _main
    extern _printf
    extern _scanf
    extern _strlen
    extern _system

_main:
    push ebp
    mov ebp, esp

    ; Mostrar mensaje de entrada
    push msg_input
    call _printf
    add esp, 4

    ; Leer la cadena del usuario
    push cadena
    push fmt_in
    call _scanf
    add esp, 8

    ; Calcular la longitud de la cadena para ubicar el puntero final
    push cadena
    call _strlen
    add esp, 4
    ; eax contiene ahora la longitud de la cadena

    ; Si la longitud es 0 o 1, por definición es palíndromo
    cmp eax, 1
    jle es_palindromo

    ; Inicializar los punteros (índices)
    mov esi, 0          ; esi = Puntero Izquierdo (0)
    mov edi, eax
    dec edi             ; edi = Puntero Derecho (longitud - 1)

bucle_validacion:
    ; Condición de parada: si el izquierdo es mayor o igual al derecho, terminamos
    cmp esi, edi
    jge es_palindromo

    ; Cargar los caracteres en registros de 8 bits
    mov al, [cadena + esi]
    mov bl, [cadena + edi]

    ; Comparar los caracteres de los extremos
    cmp al, bl
    jne no_es_palindromo

    ; Mover los punteros hacia el centro
    inc esi             ; Avanza el puntero izquierdo
    dec edi             ; Retrocede el puntero derecho
    jmp bucle_validacion

es_palindromo:
    push msg_es
    call _printf
    add esp, 4
    jmp finalizar

no_es_palindromo:
    push msg_no
    call _printf
    add esp, 4

finalizar:
    ; Pausa para evitar que la ventana se cierre de golpe
    push p_cmd
    call _system
    add esp, 4

    mov esp, ebp
    pop ebp
    xor eax, eax
    ret