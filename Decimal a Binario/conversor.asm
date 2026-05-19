section .data
    fmt_in      db "%d", 0
    fmt_str     db "%s", 0
    msg_input   db "Introduce un numero entero positivo: ", 0
    msg_res     db "El resultado en binario es: ", 0
    newline     db 10, 0
    p_cmd       db "pause", 0

section .bss
    numero      resd 1
    ; Buffer para guardar los caracteres binarios (32 bits maximo + fin de cadena)
    bin_str     resb 33 

section .text
    global _main
    extern _printf
    extern _scanf
    extern _system

_main:
    push ebp
    mov ebp, esp

    ; Solicitar número decimal
    push msg_input
    call _printf
    add esp, 4

    ; Leer número
    push numero
    push fmt_in
    call _scanf
    add esp, 8

    mov eax, [numero]   ; eax = Dividendo
    mov ebx, 2          ; ebx = Divisor constante (base 2)
    mov edi, 0          ; edi = Contador de dígitos generados

    ; Caso especial: si el número introducido es 0
    cmp eax, 0
    jne bucle_division
    mov byte [bin_str], '0'
    mov edi, 1
    jmp imprimir_resultado

bucle_division:
    cmp eax, 0
    jle preparar_inversion
    
    xor edx, edx        ; Limpiar edx antes de la división (esencial para 32 bits)
    div ebx             ; Divide edx:eax entre ebx(2). Cociente en eax, Residuo en edx

    ; Convertir el residuo numérico (0 o 1) a su carácter ASCII ('0' o '1')
    add dl, '0'
    
    ; Almacenar temporalmente en la pila para invertir el orden fácilmente
    push edx
    inc edi             ; Incrementar contador de dígitos
    jmp bucle_division

preparar_inversion:
    ; Ahora sacamos los elementos de la pila y los colocamos en nuestro buffer
    mov ecx, 0          ; Índice para el buffer bin_str

bucle_vaciado:
    cmp ecx, edi
    jge terminar_string
    
    pop edx             ; Recuperar el carácter (en orden inverso al que entró)
    mov [bin_str + ecx], dl
    inc ecx
    jmp bucle_vaciado

terminar_string:
    mov byte [bin_str + ecx], 0 ; Añadir el carácter nulo de fin de cadena (\0)

imprimir_resultado:
    ; Mostrar mensaje de resultado
    push msg_res
    call _printf
    add esp, 4

    ; Imprimir la cadena binaria construida
    push bin_str
    push fmt_str
    call _printf
    add esp, 8

    ; Imprimir salto de línea final
    push newline
    call _printf
    add esp, 4

finalizar:
    ; Pausa para evitar el cierre repentino de la ventana
    push p_cmd
    call _system
    add esp, 4

    mov esp, ebp
    pop ebp
    xor eax, eax
    ret