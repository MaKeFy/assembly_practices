\# Proyectos de Programación en Ensamblador



Este repositorio contiene una colección de 10 programas prácticos diseñados para ejercitar la lógica de bajo nivel, la manipulación de registros, el manejo de memoria y el control de flujo utilizando lenguaje Ensamblador.



\## Contenido del Repositorio



A continuación se detallan los módulos incluidos en este proyecto, junto con sus objetivos y requerimientos de funcionamiento:



\### 1. Generador de Pirámide Centrada de Asteriscos

\* \[cite\_start]\*\*Objetivo:\*\* Desarrollar un programa que solicite al usuario el número de filas (altura) y dibuje una pirámide centrada compuesta por caracteres asterisco (`\*`)\[cite: 3].

\* \[cite\_start]\*\*Entrada:\*\* Un número entero (ej. 1-9) ingresado mediante la consola\[cite: 5].

\* \[cite\_start]\*\*Salida:\*\* Una pirámide de filas perfectamente centrada en pantalla\[cite: 6, 7].



\### 2. Generador de la Secuencia de Fibonacci

\* \[cite\_start]\*\*Objetivo:\*\* Calcular y mostrar los primeros términos de la sucesión de Fibonacci de forma iterativa\[cite: 9, 10].

\* \[cite\_start]\*\*Entrada:\*\* Un número entero mayor a 0 que defina cuántos términos generar\[cite: 12].

\* \[cite\_start]\*\*Salida:\*\* La secuencia de números calculada separados por comas\[cite: 13].



\### 3. Validador de Palíndromos

\* \[cite\_start]\*\*Objetivo:\*\* Determinar si una palabra o número introducido se lee exactamente igual de izquierda a derecha que de derecha a izquierda\[cite: 17].

\* \[cite\_start]\*\*Entrada:\*\* Una cadena de caracteres introducida por teclado\[cite: 19].

\* \[cite\_start]\*\*Lógica:\*\* Implementa una comparación byte a byte cerrando punteros desde los extremos hacia el centro\[cite: 21].



\### 4. Conversor de Decimal a Binario

\* \[cite\_start]\*\*Objetivo:\*\* Convertir un número entero positivo de base decimal (Base 10) a su representación binaria (Base 2)\[cite: 23, 24].

\* \[cite\_start]\*\*Estructura:\*\* Aplica divisiones sucesivas entre 2, almacenando los residuos en memoria para luego imprimirlos en orden inverso\[cite: 28].



\### 5. Detector de Números Primos

\* \[cite\_start]\*\*Objetivo:\*\* Evaluar lógicamente si un número dado tiene únicamente dos divisores exactos: el 1 y sí mismo\[cite: 31].

\* \[cite\_start]\*\*Lógica:\*\* Implementa un bucle iterativo que intenta dividir el número entre 2 y su raíz cuadrada para determinar si es primo o compuesto\[cite: 35, 36].



\### 6. Búsqueda del Número Mayor en un Arreglo

\* \[cite\_start]\*\*Objetivo:\*\* Recorrer un bloque de memoria contiguo (arreglo unidimensional) para encontrar y guardar el valor máximo\[cite: 38, 39].

\* \[cite\_start]\*\*Estructura:\*\* Utiliza un registro como acumulador, comparando cada elemento y actualizándolo sólo si el elemento actual es mayor\[cite: 43].



\### 7. Multiplicación por Sumas Sucesivas

\* \[cite\_start]\*\*Objetivo:\*\* Implementar la operación de multiplicación sin utilizar la instrucción nativa del procesador, apoyándose únicamente en sumas y bucles\[cite: 46].

\* \[cite\_start]\*\*Lógica:\*\* Suma el multiplicando a un acumulador tantas veces como lo indique el registro contador (multiplicador)\[cite: 50, 51].



\### 8. Identificador de Número Par o Impar

\* \[cite\_start]\*\*Objetivo:\*\* Determinar la paridad de un número mediante manipulación directa a nivel de bits (operaciones lógicas)\[cite: 53, 54].

\* \[cite\_start]\*\*Estructura:\*\* Aplica una máscara lógica (`AND` con 1) en el bit menos significativo y evalúa las banderas resultantes\[cite: 58, 59].



\### 9. Contador de Vocales, Consonantes y Dígitos

\* \[cite\_start]\*\*Objetivo:\*\* Leer una frase compleja y clasificar de manera independiente los diferentes tipos de caracteres alfanuméricos\[cite: 61, 62].

\* \[cite\_start]\*\*Lógica:\*\* Evalúa el valor ASCII de cada byte para incrementar de forma independiente tres contadores numéricos\[cite: 65, 66].



\### 10. Conversor de Mayúsculas a Minúsculas

\* \[cite\_start]\*\*Objetivo:\*\* Modificar una cadena de texto predefinida aprovechando la estructura de la tabla de caracteres ASCII\[cite: 69, 71].

\* \[cite\_start]\*\*Lógica:\*\* Recorre la cadena en memoria sumando el valor correspondiente (32 en decimal o `20h`) a cada letra mayúscula\[cite: 73].



\---



\## Requisitos de Ejecución



Para compilar y ejecutar estos programas, asegúrate de contar con:

\* Un emulador o ensamblador compatible (como \*\*emu8086\*\*, \*\*NASM\*\* o \*\*MASM\*\* según la arquitectura del código).

\* Configuración adecuada de los registros de segmentos de datos y entorno de consola para las interrupciones de lectura/escritura en pantalla.

