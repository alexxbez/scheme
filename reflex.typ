#set text(size: 12pt)
#set par(justify: true)

Alejandro Benítez Bravo A01712835

Implementación de Métodos Computacionales | Proyecto 2

= Reflexiones
#linebreak()

Personalmente este proyecto me gusto. Me agradó la simplicidad de este, y el hecho de que una solución que utiliza programación funcional es mucho mucho más elegante. Personalmente también me gustan los lenguajes inspirados en lisp, y mi paradigma de programación favorito es el paradigma funcional, por lo que este proyecto fue bastante agradable.

En cuanto a la complejidad asintótica del proyecto, mi solución no es la más óptima. La función `in` que desarrolla es constante. Esta se podría optimizar, especialmente porque el conjunto en el que busca yo lo conozco previo a comparar los strings, por lo que esta se podria hashear para convertirlo en constante $O(1)$.

Lo mismo se podría aplicar con las transiciones en `transition`, ya que también las conozco previamente, por lo que se podría simplificar esta parte también de modo que se volviera constante. 

La razón por la que no se optó por esta forma fue debido a que no tengo un manejo del lenguaje lo suficientemente bueno como para implementar mis propios algoritmos para hashear y generar un mapa. El curso tampoco revisó cosas más avanzadas en cuanto al lenguaje de racket, por lo que decidí dejar esta implementación incluso cuando no fuera la más eficiente.

Las funciones `test-aux`, `test` y la función principal `validate` no podrían ser optimizadas más, debido a que para validar un string es necesario recorrer el string y el autómata. Debido al problema, también en necesario probar cada string, por lo que no se podría obtener una complejidad menor a $O(m times n)$ donde $m$ es el número de strings y $n$ el largo de los strings.

En cuanto al paradigma, me parece muy interesante y, como lo mencioné anteriormente, es mi paradigma favorito. Creo que se presta para hacer cosas muy interesantes y elegantes, y aunque es un paradigma de muy alto nivel y yo prefiero las cosas de bajo nivel, creo que las ideas que presenta puden ser incorporadas en otros lenguajes de programación como Rust.
