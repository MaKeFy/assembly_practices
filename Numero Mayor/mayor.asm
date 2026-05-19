section .data
    ; Arreglo de números enteros predefinido
    arreglo     dd 14, 45, 8, 92, 34, 67, 12, 89, 23, 50
    ; Constante con la longitud del arreglo (10 elementos)
    LONGITUD    equ ($ - arreglo) / 4

    fmt_res     db "El numero mayor en el arreglo es: %d", 10, 0
    p_cmd       db "pause", 0

section .text
    global _main
    extern _printf
    extern _system

_main:
    push ebp
    mov ebp, esp

    ; Inicializar registros
    mov ecx, LONGITUD        ; Contador de elementos restantes
    mov esi, arreglo         ; Dirección base del arreglo
    
    ; Tomar el primer elemento como el mayor inicial (Acumulador)
    mov eax, [esi]           
    
    ; Ajustar contador y puntero para apuntar al segundo elemento
    dec ecx                  
    add esi, 4               

bucle_busqueda:
    cmp ecx, 0
    jle imprimir_resultado   ; Si ya recorrimos todo el arreglo, salir del bucle

    ; Comparar el elemento actual contra nuestro acumulador (eax)
    cmp [esi], eax
    jle siguiente_elemento   ; Si el elemento actual es menor o igual, saltar

    ; Actualizar el acumulador si encontramos un número mayor
    mov eax, [esi]

siguiente_elemento:
    add esi, 4               ; Avanzar al siguiente entero (4 bytes en 32 bits)
    dec ecx                  ; Decrementar contador de elementos
    jmp bucle_busqueda

imprimir_resultado:
    ; Imprimir el valor máximo encontrado
    push eax                 ; Pasar el número mayor como argumento
    push fmt_res
    call _printf
    add esp, 8

finalizar:
    ; Pausa para evitar que la ventana de la consola se cierre
    push p_cmd
    call _system
    add esp, 4

    mov esp, ebp
    pop ebp
    xor eax, eax
    ret