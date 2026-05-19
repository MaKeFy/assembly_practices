section .data
    fmt_str db "%s", 0
    fmt_int db "%d", 0
    msg_in  db "Introduce la altura (1-9): ", 0
    char_s  db " ", 0
    char_a  db "*", 0
    newline db 10, 0

section .bss
    altura  resd 1

section .text
    global _main
    extern _printf
    extern _scanf

_main:
    push ebp
    mov ebp, esp

    ; Solicitar altura
    push msg_in
    call _printf
    add esp, 4

    ; Leer altura
    push altura
    push fmt_int
    call _scanf
    add esp, 8

    mov esi, [altura] ; esi = N (filas totales)
    mov edi, 1        ; edi = i (fila actual)

bucle_filas:
    cmp edi, esi
    jg finalizar

    ; Espacios: N - i
    mov ebx, esi
    sub ebx, edi
bucle_espacios:
    cmp ebx, 0
    jle preparar_asteriscos
    push ebx
    push char_s
    call _printf
    add esp, 4
    pop ebx
    dec ebx
    jmp bucle_espacios

preparar_asteriscos:
    ; Asteriscos: 2*i - 1
    mov eax, edi
    add eax, eax
    dec eax
    mov ebx, eax
bucle_asteriscos:
    cmp ebx, 0
    jle sig_fila
    push ebx
    push char_a
    call _printf
    add esp, 4
    pop ebx
    dec ebx
    jmp bucle_asteriscos

sig_fila:
    push newline
    call _printf
    add esp, 4
    inc edi
    jmp bucle_filas

finalizar:
    mov esp, ebp
    pop ebp
    xor eax, eax
    ret