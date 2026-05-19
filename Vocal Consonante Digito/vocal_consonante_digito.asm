; -----------------------------------------------------------------------------
; Programa: vocal_consonante_digito.asm
; Objetivo: Contar vocales, consonantes y dígitos en una frase.
; Plataforma: Windows 32-bit (MinGW32 / NASM)
; -----------------------------------------------------------------------------

extern _printf
extern _gets
extern _system

section .data
    prompt      db "Ingrese una frase: ", 0
    fmt_res     db 10, "Resultados:", 10, \
                   "Vocales: %d", 10, \
                   "Consonantes: %d", 10, \
                   "Numeros: %d", 10, 0
    pause_cmd   db "pause", 0

section .bss
    buffer      resb 255
    vowels      resd 1
    consonants  resd 1
    digits      resd 1

section .text
    global _main

_main:
    ; Mostrar prompt
    push prompt
    call _printf
    add esp, 4

    ; Leer frase (usando gets para simplificar, aunque sea inseguro es común en ejercicios de clase)
    push buffer
    call _gets
    add esp, 4

    ; Inicializar contadores
    mov dword [vowels], 0
    mov dword [consonants], 0
    mov dword [digits], 0

    mov esi, buffer         ; ESI apunta al inicio de la cadena

next_char:
    mov al, [esi]           ; Cargar el carácter actual
    cmp al, 0               ; ¿Es el fin de la cadena (null terminator)?
    je print_results
    inc esi                 ; Apuntar al siguiente carácter

    ; --- Clasificación ---

    ; ¿Es número? (0-9: ASCII 48-57)
    cmp al, '0'
    jb check_letter         ; Si es menor que '0', no es número
    cmp al, '9'
    ja check_letter         ; Si es mayor que '9', no es número (podría ser letra)
    inc dword [digits]
    jmp next_char

check_letter:
    ; Convertir a minúscula para facilitar la comparación de vocales
    ; Solo si es una letra A-Z
    cmp al, 'A'
    jb next_char            ; Menor que 'A', no es letra (ignorar)
    cmp al, 'Z'
    ja is_lowercase_check
    add al, 32              ; Convertir A-Z a a-z
    jmp classify_letter

is_lowercase_check:
    cmp al, 'a'
    jb next_char            ; Entre 'Z' y 'a', no es letra (ignorar)
    cmp al, 'z'
    ja next_char            ; Mayor que 'z', no es letra (ignorar)

classify_letter:
    ; AL ahora contiene la letra en minúscula
    ; Comprobar vocales: a, e, i, o, u
    cmp al, 'a'
    je is_vowel
    cmp al, 'e'
    je is_vowel
    cmp al, 'i'
    je is_vowel
    cmp al, 'o'
    je is_vowel
    cmp al, 'u'
    je is_vowel

    ; Si llegó aquí, es consonante
    inc dword [consonants]
    jmp next_char

is_vowel:
    inc dword [vowels]
    jmp next_char

print_results:
    ; Imprimir los resultados
    push dword [digits]
    push dword [consonants]
    push dword [vowels]
    push fmt_res
    call _printf
    add esp, 16

    ; Pausa antes de salir
    push pause_cmd
    call _system
    add esp, 4

    ; Salida del programa
    mov eax, 0
    ret
