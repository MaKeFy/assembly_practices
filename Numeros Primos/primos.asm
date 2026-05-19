section .data
    fmt_in      db "%d", 0
    msg_input   db "Introduce un numero entero (mayor a 1): ", 0
    msg_primo   db "El numero es primo", 10, 0
    msg_comp    db "El numero es compuesto", 10, 0
    p_cmd       db "pause", 0

section .bss
    numero      resd 1
    raiz        resd 1

section .text
    global _main
    extern _printf
    extern _scanf
    extern _system

_main:
    push ebp
    mov ebp, esp

    ; Solicitar número
    push msg_input
    call _printf
    add esp, 4

    ; Leer número
    push numero
    push fmt_in
    call _scanf
    add esp, 8

    mov ecx, [numero]

    ; Validar que sea mayor a 1
    cmp ecx, 1
    jle es_compuesto

    ; Caso especial: El 2 y el 3 son primos por definición
    cmp ecx, 3
    jle es_primo

    ; Calcular la raíz cuadrada de N usando la FPU
    fild dword [numero]     ; Cargar el entero N en la pila de la FPU
    fsqrt                   ; Calcular la raíz cuadrada
    fistp dword [raiz]      ; Almacenar el resultado redondeado como entero en 'raiz'

    ; Inicializar el bucle
    mov esi, 2              ; Divisor inicial = 2

bucle_division:
    ; Condición de parada: si divisor > raiz, el número es primo
    mov eax, [raiz]
    cmp esi, eax
    jg es_primo

    ; Realizar la división: N / divisor
    mov eax, [numero]       ; Dividendo en eax
    xor edx, edx            ; Limpiar edx para la división de 32 bits
    div esi                 ; edx = residuo, eax = cociente

    ; Si el residuo (edx) es 0, encontramos un divisor exacto -> compuesto
    cmp edx, 0
    je es_compuesto

    inc esi                 ; Siguiente divisor
    jmp bucle_division

es_primo:
    push msg_primo
    call _printf
    add esp, 4
    jmp finalizar

es_compuesto:
    push msg_comp
    call _printf
    add esp, 4

finalizar:
    ; Pausa para mantener abierta la ventana
    push p_cmd
    call _system
    add esp, 4

    mov esp, ebp
    pop ebp
    xor eax, eax
    ret