# Auditoría filosófica y formal · Estudio v0.43

El 12 de diciembre de 2026 se ejecutó `./verificar.sh` en el proyecto con Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.42 se conservan. Se compilaron con Lake las treinta y ocho bibliotecas (`Estudio_v06` a `Estudio_v43`) y la entrada común `lean/Estudio.lean`, se comprobaron `Estudio_v04.lean` y `Estudio_v05.lean`, y los cuarenta programas Python terminaron sin error (86 órdenes, 0 errores). [Registro de la verificación](resultados_v43.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 4 teoremas públicos nuevos, con lo que el total alcanza exactamente **520**. Ninguno depende de ningún axioma lógico: `reciprocidad_entre_generaciones`, `proteccion_de_no_cooperantes`, `danos_por_interdependencia` y `sintesis_mozi_y_mencio`.

`NoCooperantes` importa `Estudio_v34.Poder` (`DeberImplicaPoder`). `MoziYMencio` importa `Estudio_v41.Terceros` y `Estudio_v41.Esferas`. `Generaciones` e `Interdependencia` son completamente autocontenidos. Ningún módulo nuevo importa Mathlib.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `reciprocidad_entre_generaciones`, teoremas generales sobre `k : Nat` y `s : SituacionGeneracional` | `Etapa`, `SituacionGeneracional`, `intercambioSimultaneo`, `obedienciaCiega`, `reciprocidadDiferida` y `sostenidaEnTodasGeneraciones` | Exigir retorno inmediato (`intercambioSimultaneo`) abandona a niños y mayores vulnerables; quitar el límite de no dañar a terceros (`obedienciaCiega`) avala órdenes injustas; `reciprocidadDiferida` sostiene todas las generaciones bloqueando cualquier daño a terceros. Python: de 24 situaciones, 0/2 niños y 0/1 mayores bajo intercambio simultáneo, 8/12 órdenes dañinas bajo obediencia ciega, y 2/2 niños + 1/1 mayores con 0 daños bajo reciprocidad diferida. |
| `proteccion_de_no_cooperantes`, modelos y teoremas generales sobre `Ser` y `DeberImplicaPoder` | `Ser` (`siente`, `puedePactar`, `puedeCooperar`, `puedeCumplirNormas`), `proteccionSoloPacto`, `proteccionSoloCooperacion`, `proteccionPorSintiencia` y `cumpleSegunCapacidad` | Retirar la sintiencia como base y quedarse sólo en pacto o cooperación deja desprotegidos a seres sintientes vulnerables; adoptar `proteccionPorSintiencia` (N1) protege a todos los que sienten sin imponer deberes a quienes no pueden cumplir normas (v0.34). Python: sobre 16 perfiles (8 sintientes), pacto y cooperación dejan fuera 4/8 cada uno (2/8 fuera de ambos), mientras sintiencia cubre 8/8 sin deberes en los 4 incapaces. |
| `danos_por_interdependencia`, teoremas generales para todo `u ≥ 1`, `n`, `q` | `colapsa u carga`, `permiteReglaIndividual` y `EsCuotaSostenible u n q` (`n * q ≤ u`) | Para cualquier capacidad `u ≥ 1`, un acto aislado `1` no colapsa el sistema pero `u + 1` actos idénticos lo colapsan siempre; toda cuota sostenible evita el colapso. Muestra que el daño bilateral aislado (v0.38) no basta en sistemas interdependientes. Python: verificado en 10 capacidades, 120 pares de extracción libre (65 colapsos) y 600 planes de cuota (0 colapsos en los 225 sostenibles). |
| `sintesis_mozi_y_mencio`, modelos y enlace con `Estudio_v41` | `PropuestaCuidado`, `PasaTresPruebas`, `parcialidadTribal`, `cuidadoPlano`, `cuidadoGradualJusto` y `seleccionImparcial` de v0.41 | `parcialidadTribal` falla las dos exigencias de Mozi (agresión y urgencia); `cuidadoPlano` falla la raíz familiar de Mencio; `cuidadoGradualJusto` supera las tres pruebas manteniendo 0 nepotismos en cargos comunes. Python: 1 de 8 firmas supera las tres pruebas, con 0/36 nepotismos. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Son inmediatas o cortas:
    - la primera y segunda partes de `proteccion_de_no_cooperantes` (consecuencia directa de la definición de cada criterio de alcance);
    - el enlace de `sintesis_mozi_y_mencio` con `seleccionImparcial` de la v0.41.

    Lo sustantivo está en: (a) la separación formal entre intercambio simultáneo, obediencia ciega y reciprocidad diferida justa sobre una cadena generacional infinita; (b) la articulación entre protección pasiva por sintiencia y ausencia de deberes bajo `DeberImplicaPoder`; (c) el teorema aritmético general de colapso por acumulación para cualquier capacidad `u ≥ 1`; y (d) la formalización del contraste Mozi–Mencio junto a la v0.41.
2. **Representación.** Los modelos simplifican tradiciones muy ricas (confucianismo, mohismo, budismo indio y ética comunitaria africana) en cuatro tensiones estructurales concretas; no pretenden agotar esas filosofías ni hablar en su nombre, sino someter los supuestos del estudio a objeciones reales procedentes de ellas.
3. **Premisas.** La v0.43 no altera el núcleo lógico de la v0.33–v0.34 y cierra el hueco de la v0.19 sobre seres que no pueden cooperar, ampliando la parte sustantiva del estudio ante la dependencia inicial y la interdependencia colectiva.
4. **Lecturas de los autores.** Mozi se cita según «Mohism» de Chris Fraser en la *Stanford Encyclopedia of Philosophy* (revisión del 1 de septiembre de 2024). Mencio (*Mengzi* 3B9) se cita según «Mencius» de Bryan Van Norden en la SEP (revisión del 27 de septiembre de 2024). Śāntideva (*Śikṣā-samuccaya*) se cita según «Ethics in Indian and Tibetan Buddhism» de Charles Goodman en la SEP (revisión del 1 de febrero de 2024). La ética comunitaria africana y el proverbio akan se citan según «African Ethics» de Kwame Gyekye en la SEP (publicado el 9 de septiembre de 2010).
5. **Versiones anteriores.** Reutiliza directamente `Estudio_v34.Poder`, `Estudio_v41.Terceros` y `Estudio_v41.Esferas`, y dialoga con la cooperación de la v0.19, la dependencia de la v0.24, el amor universal de la v0.36, el suelo común de la v0.37 y el daño bilateral de la v0.38.
6. **Registro.** La sección 8 de la entrega añade 4 supuestos al registro acumulado (v0.9 a v0.41), todos enlazados a resultados formales.
7. **Enumeraciones.** Python recorrió:
    - las 24 situaciones generacionales;
    - los 16 perfiles de seres sintientes y no cooperantes;
    - 10 umbrales de capacidad, 120 pares de extracción libre y 600 planes con cuota sostenible;
    - las 8 combinaciones del debate Mozi–Mencio y 36 pares de méritos en cargo común.

    Son comprobaciones finitas independientes y no sustituyen a las pruebas de Lean.
8. **Citas.** Todas las citas literales del texto se cotejaron en las entradas citadas de la *Stanford Encyclopedia of Philosophy*.
