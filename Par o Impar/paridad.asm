section .data
    fmt_in      db "%c", 0       ; Leemos como un solo caracter (un digito)
    msg_input   db "Introduce un numero entero (0-9): ", 0
    msg_par     db "Es par", 10, 0
    msg_impar   db "Es impar", 10, 0
    p_cmd       db "pause", 0

section .bss
    char_in     resb 1           ; Espacio para almacenar el caracter ingresado

section .text
    global _main
    extern _printf
    extern _scanf
    extern _system

_main:
    push ebp
    mov ebp, esp

    ; Solicitar el dígito
    push msg_input
    call _printf
    add esp, 4

    ; Leer el dígito
    push char_in
    push fmt_in
    call _scanf
    add esp, 8

    ; Mover el carácter leído al registro de 8 bits al
    mov al, [char_in]

    ; Evaluar el bit menos significativo usando la máscara lógica 1
    ; En código ASCII, '0' es 48 (binario ...00110000) y '1' es 49 (binario ...00110001).
    ; La paridad del número coincide perfectamente con la paridad de su representación ASCII.
    test al, 1
    
    ; Si el resultado del AND lógico es cero (ZF = 1), el número es PAR.
    ; Si el resultado es uno (ZF = 0), el número es IMPAR.
    jz es_par

es_impar:
    push msg_impar
    call _printf
    add esp, 4
    jmp finalizar

es_par:
    push msg_par
    call _printf
    add esp, 4

finalizar:
    ; Mantener abierta la ventana en entornos Windows
    push p_cmd
    call _system
    add esp, 4

    mov esp, ebp
    pop ebp
    xor eax, eax
    ret