# Auditoría filosófica y formal · Estudio v0.21

El 10 de diciembre de 2026 se ejecutaron en el proyecto Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.20 se conservan. Se compilaron con Lake las dieciséis raíces y cada fuente nueva por separado. Los dieciocho programas Python terminaron correctamente. [Registro de la verificación](resultados_v21.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 7 teoremas nuevos, con lo que el total asciende a 390. Ninguno es un lema auxiliar. Todos dependen sólo de `propext` y `Quot.sound`, axiomas lógicos estándar:

- en `ni_cambiar_ni_mantener_ganan_siempre`, que se prueba sólo con `decide`, los introducen las instancias de decisión de la biblioteca básica;
- en los demás, también las tácticas de simplificación, la aritmética `omega` y los resultados importados de la v0.19 y la v0.20.

Ninguno usa `Classical.choice`. En una primera redacción de la prueba de `romper_pagando` lo introducía `omega` al cerrar una igualdad con una hipótesis de la vía personal en el contexto. Ese paso se reescribió con `Int.le_antisymm` sin cambiar el enunciado.

`Juicio` y `Revision` importan `Estudio_v20.Saber`; `Resolucion` importa `Estudio_v20.Difusion`, y `Compromiso`, `Estudio_v19.Poblacion`. `mantener_con_toda_la_verdad` usa `el_saber_sirve_a_quien_lo_tiene`, y `la_tentacion_no_se_ve` usa `la_voluntad_no_se_ve`, los dos de la v0.20. El estudio cita sin importarlo `omision_informada_con_y_sin_deber`, de la v0.7.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `mantener_con_toda_la_verdad`, definicional | Opciones con un efecto creído y uno real; juzgar qué es lo mejor es elegir con lo que se cree; cualquier fin | Que con toda la verdad quedarse con una opción nunca gane es definicional. Lo que añade es la condición exacta de la pérdida. Si preferir se identifica con juzgar mejor, como en Sócrates, el caso desaparece por definición. |
| `solo_obliga_lo_mejor_en_todo`, teorema con un ejemplo | Dos aspectos medidos con enteros; fines monótonos | Con un solo aspecto, la condición es trivial. Con fines no monótonos, ni siquiera ser mejor en todo obliga. Con más aspectos, el argumento es el mismo aspecto por aspecto, pero no está formalizado. |
| `cambiar_a_peor_exige_un_error`, teorema | Creencias puntuales; se elige una opción que, según lo que se cree, ninguna otra supera | No depende de cómo llegó la información ni de cuántas creencias corrigió. Los errores sobre las demás opciones sólo deciden cuál se elige. Sin error sobre la nueva ni sobre la vieja, cambiar nunca empeora. |
| `el_error_comun_no_da_razon_para_cambiar`, teorema | Un mismo error para todas las opciones, medido con el fin de quien elige | Si el error es propio de la elegida y la nueva se estimaba sin error, cambiar nunca empeora: Python lo comprueba en todos los casos enumerados. Con errores propios de cada opción, ninguna regla gana siempre. |
| `ni_cambiar_ni_mantener_ganan_siempre`, contramodelo doble | Quien quiere el bien; dos opciones | Cambiar con el dato gana con un error propio y pierde con uno común; mantener, al revés. |
| `la_tentacion_no_se_ve`, teorema obtenido en parte de la v0.20 | Episodios de una misma persona; G y L positivos; el fin con calma es el de la persona; la regla sólo depende de lo que se siente | Si con calma se separan los cambios reales de las tentaciones, esperar a la calma domina a mantener cuando hay algún cambio real, salvo que esperar cueste toda la ganancia. Si el fin del momento contara como el de la persona, el modelo no se aplica. Sin sumar episodios, sólo queda la dominación. |
| `romper_pagando`, teorema | Dos personas; ganancia g positiva y daño l no negativo; la compensación pasa íntegra de uno a otro | Sin compensación, la vía personal sólo aprueba romper si l es 0. La suma no depende de la compensación. Si el principio de fidelidad exige además el consentimiento, romper requiere pedir permiso; el resultado coincide cuando se puede pedir y quien confió acepta un pago que cubra su daño. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Es definicional `mantener_con_toda_la_verdad`, y el estudio lo dice. También lo es el caso en que la tesis de la revisión vale: con toda la verdad, para el propio fin y sin compromisos.
2. **Resultados reutilizados.** Las dos primeras partes de `la_tentacion_no_se_ve` son `la_voluntad_no_se_ve` de la v0.20 con otra lectura: episodios de una persona en lugar de receptores, y cambios reales y tentaciones en lugar de voluntades. La tercera parte es nueva. El estudio lo dice.
3. **Fines.** `mantener_con_toda_la_verdad`, `cambiar_a_peor_exige_un_error` y `el_error_comun_no_da_razon_para_cambiar` valen para cualquier fin. Los ejemplos usan querer el bien. `solo_obliga_lo_mejor_en_todo` usa dos aspectos y fines monótonos.
4. **Errores.** Lean sólo trata los extremos: el error común y el que queda sobre la opción nueva o la vieja. Los porcentajes con errores propios de cada opción sólo están en Python y dependen de los intervalos elegidos.
5. **El fin con calma.** Que la tentación cambie lo que parece y no el fin es una premisa normativa propuesta. Sumar los episodios de una persona no compara a personas distintas, pero es una elección de representación, y la dominación no la necesita.
6. **El compromiso.** El modelo supone que hay compromiso y no representa el fin de dar seguridad que la v0.17, con Scanlon, exige para que lo haya. Tampoco representa los costes de pagar la compensación ni de pedir permiso.
7. **Registro.** La sección 10 del estudio añade 9 supuestos a los de la v0.9 a la v0.20, y todos enlazan un resultado formal. Se comprobó que cada teorema enlazado existe en el archivo indicado, y que existen las anclas de los estudios anteriores.
8. **Enumeraciones.** Python recorrió 96.300 casos de elección con toda la verdad, 625 pares de opciones con dos aspectos y 18 fines monótonos, 33.600 cambios a una opción peor, 1.550 problemas con un error común, los casos de las reglas de revisión, 1.368 casos de tentación indistinguible, 3.069 sumas de episodios, 6.138 casos de esperar a la calma y 180 casos de romper una promesa. Son comprobaciones finitas y no sustituyen a las pruebas.
9. **Citas.** No hay citas literales. Las paráfrasis se cotejaron así:
    - la de Sócrates, con la cita del *Protágoras* (358b–c) en la entrada «Weakness of Will» de la *Stanford Encyclopedia of Philosophy*, como en la v0.20;
    - las de Davidson y Holton, con la misma entrada, no con sus textos;
    - la de Hume, con la entrada «Hume's Moral Philosophy», no con el *Tratado*;
    - la de Smith y Winkler, con el resumen del artículo en RePEc;
    - la del incumplimiento eficiente y la de Friedmann, con la entrada «The Philosophy of Contract Law», sección 1.1, no con el artículo;
    - la del principio de fidelidad de Scanlon, con el estudio de la v0.17, y la N4, con el de la v0.6.
