# Proyecto 2 – Implementación de Métodos Computacionales

**Autor:** Alejandro Benítez Bravo
**Matrícula:** A01712835

## Descripción

Este proyecto implementa un validador de cadenas utilizando un autómata finito en **Racket**, siguiendo un enfoque de **programación funcional**.

La función principal `validate` recibe un autómata y una lista de strings, y devuelve una lista de valores booleanos indicando si cada string es aceptado por el autómata.

---

## Estructura del Autómata

El autómata se representa como una lista con los siguientes elementos:

1. **Estados**
2. **Alfabeto**
3. **Transiciones**
4. **Estado inicial**
5. **Estados de aceptación**

---

## Funciones Principales

### `validate`

Función principal que evalúa múltiples cadenas contra el autómata.

### `in`

Verifica si un elemento pertenece a una lista.

* Complejidad: `O(n)`

### `transition`

Obtiene el siguiente estado basado en el estado actual y el símbolo.

* Complejidad: `O(n)`

### `test-aux`

Evalúa recursivamente una cadena carácter por carácter.

* Complejidad: `O(n * m)`

### `test`

Inicializa la evaluación de una cadena desde el estado inicial.

---

## Complejidad

* Evaluación de una cadena: `O(n * m)`
* Evaluación de múltiples cadenas: `O(n * m * s)`

Donde:

* `n` = longitud de la cadena
* `m` = número de transiciones
* `s` = número de strings

---

## Posibles Optimizaciones

Aunque la implementación es funcional y clara, no es la más eficiente:

* La función `in` podría optimizarse usando **hashing** para lograr complejidad `O(1)`
* Las transiciones podrían almacenarse en una estructura tipo mapa para acceso constante

Estas optimizaciones no se implementaron debido a:

* Limitaciones en el manejo avanzado del lenguaje
* Alcance del curso

---

## Reflexión

Este proyecto destaca por su simplicidad y elegancia, especialmente al utilizar programación funcional.

El proyecto no es sumamente eficiente, pero destaca y demustra las funcionalidades y ventajas que otorga el paradigma de programación funcional.
