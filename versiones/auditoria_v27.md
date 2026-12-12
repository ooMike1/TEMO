# Auditoría filosófica y formal · Estudio v0.27

El 11 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.26 se conservan. Se compilaron con Lake las veintidós raíces y cada fuente nueva por separado. Los veinticuatro programas Python terminaron correctamente. [Registro de la verificación](resultados_v27.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 9 teoremas nuevos, con lo que el total asciende a 447. Ninguno depende de ningún axioma, ni siquiera de `propext` o `Quot.sound`. Tampoco usan la lógica clásica:

- `cantor` construye la parte diagonal y llega a la contradicción sin tercero excluido;
- la primera parte de `la_isla_de_gaunilo` concluye que lo máximo «no puede no existir», con doble negación, en lugar de que existe;
- la segunda parte de `negar_la_verdad` concluye que es imposible que ninguna frase sea verdadera, también con doble negación.

Ningún módulo nuevo importa nada. El estudio cita resultados de la v0.4, la v0.7, la v0.18, la v0.25 y la v0.26, sin importarlos.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `el_problema_del_mal`, teorema en (1) y modelo en (2) y (3) | Dios hace real un mundo a su alcance y es bueno si ninguno a su alcance vale más; tres mundos con valores 1, 3 y 2; el mundo con criaturas libres que siempre eligen el bien queda fuera del alcance | Si ese mundo está al alcance, un Dios bueno no hace real el mundo con mal. Python: de 5.184 casos, 924 con Dios bueno y mal; en 117 el mundo sin mal mejor existe fuera del alcance, y en 807 ningún mundo sin mal vale más que todos los que tienen mal. Las libertades de las criaturas no se representan: sólo su efecto sobre el alcance. |
| `cantor`, teorema | Cualquier tipo A y una asignación de un elemento a cada parte de A que no repite elementos | Es el teorema clásico de Cantor. Python lo comprueba por la diagonal en 66.067 asignaciones con colecciones de hasta 4 elementos. |
| `saber_todo_sin_conjunto`, teorema en (1) y (2), definicional en (3) y (4) | En (1), los elementos son verdaderos; en (3) y (4), saber es un predicado | La hipótesis de (1) no se usa, y eso muestra que la verdad no interviene, como sostuvo Plantinga. (3) y (4) son definicionales: muestran que saber exactamente lo verdadero no exige formar una colección. En Lean, `Prop` identifica las proposiciones equivalentes; el modelo no decide qué son las proposiciones. |
| `basta_pensarlo`, teorema en (1) a (5) y modelos en (6) | Mundos accesibles entre sí, como en la lógica modal S5; «no puede faltar» como existir en todos los mundos si existe en uno; «pensable» como predicado abstracto | Con una accesibilidad más débil, la primera parte puede fallar; no se formaliza. (4) y (5) dependen de que todo lo pensable sea posible. Python: de 62 modelos con 1 a 5 mundos, en los 10 en que Dios no puede faltar existe en todos o en ninguno. |
| `la_isla_de_gaunilo`, teorema en (1) y (2) y contramodelos en (3) y (4) | Cosas ordenadas por una relación «mayor» cualquiera; la premisa de Anselmo como hipótesis | Sin la premisa, algo máximo puede no existir (Kant). Python: en 4.164 casos, la premisa obliga a que lo máximo exista; sin ella, algo máximo no existe en 737; 353 de 530 ordenaciones no tienen máximo. |
| `lo_general_y_lo_primero`, definicional en (1) y contramodelos en (2) a (4) | Un ser es primero si lo verdadero, o lo bueno, es exactamente lo que piensa | Sin la premisa de Tomás, hay verdades sin primero. Python: 11 modelos con verdad y sin seres, 430 con seres y sin primero y 140 con primero. |
| `eutifron`, teorema sobre un modelo concreto | Dos escenarios de aprobación y dos actos; «depende» como variación del bien al variar la aprobación; los datos son los del escenario real | Muestra que hay dos lecturas con los mismos datos y distinta dependencia; no se formaliza el caso general. Python: en las 12 aprobaciones con que el bien voluntarista depende, hay una lectura con los mismos datos en que no depende. |
| `negar_la_verdad`, teorema en (1) a (3) y contramodelo en (4) | La verdad como predicado sobre frases; la frase que dice «ninguna frase es verdadera» se da como hipótesis; perspectivas y frases para la objetividad | Si el lenguaje no puede decir «ninguna frase es verdadera», (2) no se aplica, pero (1) sigue valiendo. Si la tesis relativista no dice lo mismo para todos, (3) no se aplica. Python: 11 asignaciones coherentes, 92 tablas con la tesis relativista objetiva y falsa, 368 con objetividad local. |
| `negar_el_bien`, contramodelo en (1) y teorema en (2) | El puente «conocer la verdad, cuando la hay, es un bien» como hipótesis | Sin el puente, negar todo bien es coherente. Python: 12 modelos nihilistas con verdades; con el puente, los 28 modelos tienen algo bueno. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Muchas partes son definicionales o modelos. Así ocurre con la primera parte de `lo_general_y_lo_primero`, con las partes (3) y (4) de `saber_todo_sin_conjunto` y con los modelos de `basta_pensarlo`, `la_isla_de_gaunilo`, `eutifron` y `negar_el_bien`. Lo sustantivo está en lo que separan: las dos partes de la premisa de Mackie, la colección de Grim frente al saber, la premisa del argumento modal y su contraria, la verdad en general frente a la Verdad primera, y la verdad frente al bien. El estudio lo dice.
2. **Representación.** Los modelos son finitos, salvo los generales. La lógica modal se representa con mundos todos accesibles entre sí. «Pensable» es un predicado sin más estructura. La verdad se representa como un predicado sobre frases, y la objetividad, como no variar entre perspectivas. El bien de Eutifrón se representa con dos actos y dos escenarios.
3. **Premisas.** La versión no añade premisas normativas a la Estudio. El puente entre verdad y bien entra sólo como hipótesis de un teorema. Las tesis de la revisión se conservan con el alcance que dice el estudio; la identificación del bien objetivo con Dios, como hipótesis y no como definición.
4. **Lecturas de los autores.** El argumento de Mackie y la defensa de Plantinga se toman de la *Internet Encyclopedia of Philosophy*; las libertades de las criaturas y la «depravación transmundana» de Plantinga se reducen a qué mundos están al alcance de Dios. El intercambio entre Grim y Plantinga y la respuesta de Plantinga a Gaunilo se toman de la *Stanford Encyclopedia of Philosophy*. La versión modal se examina en su forma básica, sin la distinción entre excelencia y grandeza máximas. La tesis de Lewis se recoge de la cronología de la entrada «Ontological Arguments». El principio de los *Diálogos* de Hume lo enuncia Cleantes, y el estudio lo atribuye así.
5. **Versiones anteriores.** La v0.27 no contradice la objetividad de la v0.4, el testimonio de la v0.7, lo no refutado de la v0.18, el nihilismo de la v0.25 ni el dilema del origen de la v0.26. Precisa que la objetividad de la v0.4 no necesita a Dios y que sólo chocaría con un bien que dependiera de lo que Dios aprueba.
6. **Registro.** La sección 11 del estudio añade 11 supuestos a los de la v0.9 a la v0.26, y todos enlazan un resultado formal o el propio estudio. Se comprobó que cada teorema enlazado existe en el archivo indicado, y que existen las anclas de los estudios anteriores.
7. **Enumeraciones.** Python recorrió 5.184 casos del mal, 66.067 asignaciones de Cantor, 62 modelos modales, 4.164 casos del esquema de Anselmo, los modelos de lo general y lo primero, las 16 aprobaciones de Eutifrón, 30 asignaciones de verdad, de las que 11 son coherentes, 656 tablas por perspectivas y 56 combinaciones de verdad y bien. Son comprobaciones finitas y no sustituyen a las pruebas.
8. **Citas.** Se cotejaron las citas literales así:
    - las de Anselmo, Agustín (*Confesiones*) y Descartes, con el latín de The Latin Library;
    - las de Kant, con la edición de la Academia en korpora.org, III 401 y 426, y V 124;
    - las de Hume, con los textos ingleses de Project Gutenberg, libros 9662 y 4583;
    - las de Platón, con la traducción inglesa de Jowett en Project Gutenberg, y su numeración, con la de Perseus;
    - las de Mackie, con las que reproduce la *Internet Encyclopedia of Philosophy*, que también recoge el acuerdo general sobre la defensa de Plantinga;
    - las de la *Stanford Encyclopedia of Philosophy*, con sus entradas «Moral Anti-Realism», «Omniscience», «Ontological Arguments» y «Relativism»;
    - el resultado de Benzmüller y Woltzenlogel Paleo, con el resumen de arXiv 1308.4526.

    Las de Tomás de Aquino y la de los *Soliloquios* de Agustín se citan en traducción inglesa, cotejada en New Advent. El latín no pudo cotejarse: la página del Corpus Thomisticum que se probó no existía y augustinus.it rechazó la consulta. Las obras de Grim, Plantinga y Wielenberg se identificaron con Crossref; sus tesis se parafrasean sin cita literal.

    En respuestas previas a esta versión se atribuyó a Hume, sin más, la frase «Whatever we conceive as existent, we can also conceive as non-existent». En los *Diálogos* la dice Cleantes, y el estudio lo corrige.
