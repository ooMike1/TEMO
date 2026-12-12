# Auditoría filosófica y formal · Estudio v0.41

El 12 de diciembre de 2026 se ejecutó `./verificar.sh` en el proyecto con Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.40 se conservan. Se compilaron con Lake las treinta y seis bibliotecas (`Estudio_v06` a `Estudio_v41`) y la entrada común `lean/Estudio.lean`, se comprobaron `Estudio_v04.lean` y `Estudio_v05.lean`, y los treinta y ocho programas Python terminaron sin error (82 órdenes, 0 errores). [Registro de la verificación](resultados_v41.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 4 teoremas públicos nuevos, con lo que el total alcanza exactamente **512**. Ninguno depende de ningún axioma lógico: `parcialidad_bajo_anonimato`, `esfera_privada_y_nepotismo`, `limites_frente_a_terceros` y `origen_de_los_vinculos`.

`Esferas` importa `Estudio_v40.JuezPropio` (`beneficioNetoDominaCumplir`, `regimenReciproco` y `nadie_juez_en_propia_causa`). `Niveles`, `Terceros` y `Voluntad` son completamente autocontenidos. Ningún módulo nuevo importa Mathlib.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `parcialidad_bajo_anonimato`, teorema general en (1) y modelos en (2)–(3) | `reglaRelacional` sobre cualquier tipo `P` y permutación `π`; `reglaNominal`, `ImparcialPrimerNivel` y `Persona3` con `trocaCD` | Renombrar coherentemente la relación de vínculo conserva intacta `reglaRelacional` (anonimato de segundo nivel) permitiendo distinguir entre cercanos y desconocidos; en cambio, fijar un nombre (`reglaNominal`) rompe el anonimato al intercambiar identidades. Python: `reglaRelacional` es anónima en las 384 pruebas (64 redes × 6 permutaciones), mientras sólo 1/64 cumple primer nivel y `reglaNominal` falla en 12/18 pares. |
| `esfera_privada_y_nepotismo`, teoremas generales en (1)–(4) | `Esfera` (`privada`, `comun`), `CasoSeleccion`, `RespetaEsfera`, `HayNepotismo`, `puedeDecidirEnCargo`, `seleccionImparcial` y `regimenReciproco` de v0.40 | Sin separar esferas, o bien se prohíbe cuidar a los cercanos con recursos propios o bien se legitima el nepotismo en cargos comunes. Con recusación (`puedeDecidirEnCargo`) y selección imparcial, ningún caso de cargo común incurre en nepotismo, y bajo reciprocidad (v0.40) el árbitro tiene incentivo estricto a cumplir. Python: en 36 pares de méritos, 0 nepotismos en esfera privada, 15 en cargo común sin recusación y 0 tras recusación imparcial. |
| `limites_frente_a_terceros`, teoremas generales en (1) y modelos en (2)–(4) | `ActoPrivado`, `AdmisibleN3`, `EscenarioAyuda`, `parcialidadAbsoluta`, `imparcialidadEstricta` y `parcialidadAcotada umbral` | Retirar `AdmisibleN3` permitiría dañar a un tercero inocente por mayor ganancia de un cercano (`100 > 1`). En ayuda positiva, `parcialidadAbsoluta` desatiende urgencias extremas ajenas y `imparcialidadEstricta` borra vínculos comparables; `parcialidadAcotada` satisface ambas pero depende del umbral elegido (`1` frente a `3` invierten casos intermedios). Python: 30/36 actos vetados por N3 (15 con mayor ganancia); en 324 escenarios de ayuda, `parcialidadAcotada(2)` acierta 72/72 urgencias y 12/12 comparables, cambiando 72 casos entre umbrales 1 y 3. |
| `origen_de_los_vinculos`, modelos en (1)–(3) y teoremas generales en (3)–(4) | `PerfilVinculo` (`aceptado`, `dependenciaCreada`, `soloEtiqueta`, `danaTerceros`), `porEtiqueta`, `soloAcuerdo` y `vinculoLegitimo` | `porEtiqueta` impone obligaciones por etiquetas no elegidas y avala complicidades dañinas; `soloAcuerdo` deja fuera la dependencia creada sin contrato previo; `vinculoLegitimo` excluye toda obligación por mera etiqueta o dañina con terceros y cubre aceptación y dependencia creada. Python: sobre los 16 perfiles, 14 aprobados por etiqueta (2 puros y 7 dañinos), 4 por voluntarismo estricto (pierde 2 de dependencia) y 6 por `vinculoLegitimo` (0 puros y 0 dañinos). |

## Circularidad, redundancia y alcance

1. **Definiciones.** Son inmediatas o cortas:
    - la primera parte de `parcialidad_bajo_anonimato` (aplicación directa de la hipótesis de renombramiento coherente `vinc' (π x) (π y) = vinc x y`);
    - la primera parte de `esfera_privada_y_nepotismo` y la cuarta de `origen_de_los_vinculos`.

    Lo sustantivo está en: (a) la separación formal entre anonimato de segundo nivel (regla relacional), imparcialidad estricta de primer nivel y privilegio nominal; (b) la articulación de esfera privada, nepotismo en cargo común, recusación y régimen recíproco de la v0.40; (c) el contraste entre el muro negativo absoluto de N3 y el papel del umbral de urgencia ante la objeción distributiva de Scheffler; y (d) el contraste de los tres criterios de origen frente a la objeción voluntarista.
2. **Representación.** El umbral único de `parcialidadAcotada` en `Terceros.lean` y la comparación escalar de méritos en `Esferas.lean` sirven para aislar la estructura de los conflictos; el estudio mantiene que la valoración concreta de méritos y del umbral de urgencia no se deduce de una escala numérica universal única.
3. **Premisas.** La v0.41 mantiene intacto el núcleo lógico de la v0.33–v0.34 y cierra el puente entre el amor particular de la v0.36 y la imparcialidad institucional de la v0.40.
4. **Lecturas de los autores.** Barry (1995) y Hooker (2013) se citan según «Impartiality» de Troy Jollimore en la *Stanford Encyclopedia of Philosophy* (revisión del 17 de septiembre de 2026). Las objeciones voluntarista y distributiva de Scheffler (1994, 1997) se citan según «Special Obligations» de Diane Jeske en la SEP (revisión del 18 de noviembre de 2026).
5. **Versiones anteriores.** Reutiliza directamente `Estudio_v40.JuezPropio` y se enlaza con el anonimato de la v0.7 y v0.34, el umbral de ayuda de la v0.22, la confianza y dependencia de la v0.24, los deberes aceptados de la v0.25 y el amor selectivo frente al universal de la v0.36.
6. **Registro.** La sección 8 de la entrega añade 4 supuestos al registro acumulado (v0.9 a v0.40), todos enlazados a resultados formales.
7. **Enumeraciones.** Python recorrió:
    - 64 redes irreflexivas de vínculo × 6 permutaciones (384 pruebas) y 18 pares de privilegio nominal;
    - 36 pares de méritos en esfera privada, cargo común y recusación imparcial;
    - 36 actos privados bajo N3 y 324 escenarios de ayuda positiva con comparación de umbrales;
    - los 16 perfiles de origen de vínculos especiales.

    Son comprobaciones finitas independientes y no sustituyen a las pruebas de Lean.
8. **Citas.** Todas las citas literales se cotejaron en las entradas citadas de la *Stanford Encyclopedia of Philosophy*.
