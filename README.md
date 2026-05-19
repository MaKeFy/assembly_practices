# Proyectos de Programación en Ensamblador

Este repositorio contiene una colección de 10 programas prácticos diseñados para ejercitar la lógica de bajo nivel, la manipulación de registros, el manejo de memoria y el control de flujo utilizando lenguaje Ensamblador.

## Contenido del Repositorio

A continuación se detallan los módulos incluidos en este proyecto, junto con sus objetivos y requerimientos de funcionamiento:

### 1. Generador de Pirámide Centrada de Asteriscos
* **Objetivo:** Desarrollar un programa que solicite al usuario el número de filas (altura) y dibuje una pirámide centrada compuesta por caracteres asterisco (*).
* **Entrada:** El programa debe pedir al usuario un número entero (ej. 1-9) mediante la consola.
* **Salida:** Mostrar en pantalla una pirámide de filas perfectamente centrada, precedida por espacios en blanco.

### 2. Generador de la Secuencia de Fibonacci
* **Objetivo:** Desarrollar un programa que calcule y muestre los primeros términos de la famosa serie matemática de Fibonacci de forma iterativa.
* **Entrada:** Un número entero (mayor a 0) ingresado por el usuario que defina cuántos términos generar.
* **Salida:** La secuencia de números separados por comas.

### 3. Validador de Palíndromos
* **Objetivo:** Crear un programa que determine si una palabra o número se lee exactamente igual de izquierda a derecha que de derecha a izquierda.
* **Entrada:** Una cadena de caracteres introducida por teclado.
* **Salida:** Un mensaje en pantalla indicando: "Es palíndromo" o "No es palíndromo" mediante la comparación de caracteres cerrando los punteros hacia el centro.

### 4. Conversor de Decimal a Binario
* **Objetivo:** Implementar un algoritmo matemático que convierta un número entero positivo de base decimal a su representación binaria.
* **Entrada:** Un número entero positivo.
* **Salida:** Una cadena de unos (1) y ceros (0) representando el valor en binario, obtenida mediante divisiones sucesivas entre 2 e imprimiendo el arreglo de residuos en orden inverso.

### 5. Detector de Números Primos
* **Objetivo:** Diseñar un programa que evalúe lógicamente si un número dado tiene únicamente dos divisores exactos: el 1 y sí mismo.
* **Entrada:** Un número entero positivo mayor a 1.
* **Salida:** Un mensaje confirmando: "El número es primo" o "El número es compuesto", tras evaluar divisiones iterativas entre 2 y su raíz cuadrada.

### 6. Búsqueda del Número Mayor en un Arreglo
* **Objetivo:** Desarrollar un programa que recorra un bloque de memoria contiguo (arreglo) para encontrar y guardar el valor máximo.
* **Entrada:** Un arreglo de números enteros predefinido en la sección de datos y una constante con la longitud del arreglo.
* **Salida:** Impresión en pantalla del número mayor encontrado utilizando un registro como acumulador.

### 7. Multiplicación por Sumas Sucesivas
* **Objetivo:** Implementar la operación de multiplicación de dos números sin utilizar la instrucción nativa de multiplicación, apoyándose únicamente en sumas y bucles.
* **Entrada:** Dos números enteros pequeños (el multiplicando y el multiplicador).
* **Salida:** El producto exacto obtenido al sumar el multiplicando a un acumulador tantas veces como indique el contador.

### 8. Identificador de Número Par o Impar
* **Objetivo:** Determinar si un número dado es par o impar utilizando manipulación directa a nivel de bits (operaciones lógicas).
* **Entrada:** Un número entero de un solo dígito ingresado por teclado.
* **Salida:** Un mensaje en pantalla que indique "Es par" o "Es impar" tras aplicar una máscara lógica AND con 1 o testear el bit menos significativo.

### 9. Contador de Vocales, Consonantes y Dígitos
* **Objetivo:** Leer una frase compleja ingresada por el usuario y clasificar de manera independiente los diferentes tipos de caracteres.
* **Entrada:** Una cadena de texto libre terminada en un delimitador.
* **Salida:** Tres conteos numéricos totales: cantidad de vocales, cantidad de consonantes y cantidad de números, evaluando el valor ASCII de cada carácter.

### 10. Conversor de Mayúsculas a Minúsculas
* **Objetivo:** Modificar una cadena de texto carácter por carácter aprovechando la estructura de la tabla de caracteres ASCII.
* **Entrada:** Una cadena de texto en mayúsculas predefinida en memoria.
* **Salida:** La misma cadena impresa en pantalla convertida a minúsculas, sumando 32 en decimal (20h) a cada byte correspondiente a una letra mayúscula.

---

## Requisitos de Ejecución

Para compilar y ejecutar estos programas, asegúrate de contar con:
* Un emulador o ensamblador compatible (como **emu8086**, **NASM** o **MASM**).
* Configuración adecuada de los segmentos de datos y el entorno de consola para las interrupciones del sistema.
