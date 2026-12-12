# Auditoría filosófica y formal · Estudio v0.39

El 12 de diciembre de 2026 se ejecutó `./verificar.sh` en el proyecto con Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.38 se conservan. Se compilaron con Lake las treinta y cuatro bibliotecas (`Estudio_v06` a `Estudio_v39`) y la entrada común `lean/Estudio.lean`, se comprobaron `Estudio_v04.lean` y `Estudio_v05.lean`, y los treinta y seis programas Python terminaron sin error (78 órdenes, 0 errores). [Registro de la verificación](resultados_v39.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 4 teoremas nuevos, con lo que el total alcanza exactamente **504**.

- `empate_entre_inocentes` y `quien_responde_por_el_dano` no dependen de ningún axioma lógico.
- `limite_del_fondo_ante_imprudencia` y `respaldo_sin_perdon` dependen únicamente de `propext`.

`Accidente` importa `Estudio_v38.Previsibilidad` (`Episodio`, `culpa` y `reparacion`). `Respaldo` importa `Estudio_v38.Reparacion` (`Dano`, `reparadoMoral` y `alcance_de_la_reparacion`). `QuienResponde` y `Abuso` son completamente autocontenidos. Ningún módulo nuevo importa Mathlib.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `empate_entre_inocentes`, teoremas generales en (1)–(4) y modelo en (5) | `Episodio` de v0.38 con `previsible = 0`; `RepartoBilateral`, `SinRuinaBilateral` con umbral `u` y `FondoCompartidoValido` con `n` participantes, cuota `c` y beneficio `b` | Si `d ≤ 2 * u`, sí caben repartos bilaterales sin ruina; en cuanto `2 * u < d`, ningún reparto entre dos inocentes evita arruinar al menos a uno, mientras que un fondo con `d ≤ n * c`, `c ≤ u` y `c ≤ b` repara a la víctima sin arruinar ni empeorar a nadie. Python: de 72 pares (daño 1..12 × umbral 1..6), 30 bloquean todo reparto bilateral y los 30 quedan resueltos por un fondo de 2 a 12 participantes. |
| `quien_responde_por_el_dano`, teoremas generales en (1)–(4) y modelo en (5) | `Miembro` con `participa`, `acuerdo` y `beneficio`; `esAjeno`, `RespetaAjenos`, `NoEmpeoraParticipantes`, `cobroUniversal` y `fondoActividad` | Retirar `RespetaAjenos` deja cobrar a terceros ajenos sin vínculo ni consentimiento (`cobroUniversal`); mantenerlo junto a `fondoActividad` cubre sin empeorar a participantes ni tocar a ajenos, pero recauda 0 ante un infortunio completamente ajeno a toda actividad y acuerdo (mostrando que ahí hace falta una premisa de ayuda como N1 o v0.36). Python: de 256 reglas sobre 4 perfiles, 64 respetan ajenos y 36 tampoco empeoran a participantes. |
| `limite_del_fondo_ante_imprudencia`, teorema general en (1) y juego finito en (2)–(3) | `Conducta`, `costeCiegoGeneral`, `costeFiltradoGeneral`, juego simétrico de 2 personas (`c = 4`, `q = 3`, `d = 6`, `f = 1`) y `EsEquilibrioCoste` | Siempre que `q < c < (m + 2) * q`, el fondo ciego hace que ser imprudente ahorre frente a ser prudente ante cualquier número `k` de compañeros imprudentes y empeora a todos cuando todos eligen imprudencia; filtrar por previsibilidad devuelve la prudencia como dominante y único equilibrio sin quitar la cobertura `f` de accidentes imprevisibles. Python: confirmado en los 196 escenarios con `n = 2..6` y en el juego de 2 personas. |
| `respaldo_sin_perdon`, teoremas generales en (1)–(4) | `Liquidacion`, `topePago`, `soloCulpable`, `fondoConPerdon`, `respaldoConRecobro`, `CumpleRespaldoJusto` y `reparadoMoral` de v0.38 | Cuando `recursos < dano`, `soloCulpable` deja daño sin reparar y `fondoConPerdon` borra la deuda del culpable; sólo `respaldoConRecobro` cumple los cuatro requisitos a la vez. Además, ningún pago `pago` del fondo repara el daño moral si el culpable no reconoce la falta. Python: verificado en los 55 pares con `dano = 1..10`, `recursos < dano`, y 55 combinaciones de daño moral sin reconocimiento. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Son inmediatas o cortas:
    - la primera y cuarta partes de `empate_entre_inocentes`;
    - la primera y cuarta partes de `quien_responde_por_el_dano`;
    - la cuarta parte de `respaldo_sin_perdon` (corolario directo del teorema de la v0.38 aplicado a pagos adelantados por un fondo).

    Lo sustantivo está en: (a) la imposibilidad bilateral general cuando `2 * u < d` frente a la viabilidad del fondo compartido; (b) la separación exacta entre el cobro universal sobre ajenos, el fondo de actividad/acuerdo y el límite ante infortunios sin vínculo; (c) el teorema general de riesgo moral en grupos de cualquier tamaño `n = m + 2` y el cambio de equilibrio único entre fondo ciego y fondo filtrado; y (d) la caracterización general del respaldo con recobro frente a los otros dos regímenes cuando `recursos < dano`.
2. **Representación.** El modelo asume cuotas iguales y costes aditivos para aislar la estructura de incentivos y umbrales; no introduce una medida escalar universal del bienestar ni resuelve la frontera práctica de casos dudosos entre imprevisible e imprudente bajo incertidumbre.
3. **Premisas.** La v0.39 no altera el núcleo lógico de la v0.33–v0.34 y cierra la pregunta sobre reparación en accidentes sin culpa abierta en la v0.38, enlazando el plano individual de la v0.38 con el plano colectivo de la v0.37.
4. **Lecturas de los autores.** Calabresi (1965) y Coleman (2001) se citan según «Theories of the Common Law of Torts» de Arthur Ripstein en la *Stanford Encyclopedia of Philosophy* (revisión del 15 de junio de 2026). La distinción entre *brute luck* y *option luck* de Dworkin (2000) se cita según «Justice and Bad Luck» de Kasper Lippert-Rasmussen en la SEP (revisión del 2 de febrero de 2023). La distinción entre culpa colectiva y responsabilidad compartida se cita según «Collective Responsibility» de Marion Smiley en la SEP (revisión del 19 de diciembre de 2022).
5. **Versiones anteriores.** Reutiliza directamente `Episodio`, `culpa`, `reparacion`, `Dano`, `reparadoMoral` y `alcance_de_la_reparacion` de la v0.38, y se articula con la ayuda con coste de la v0.22, «deber implica poder» de la v0.34, el cuidado mutuo de la v0.36 y la subsidiariedad de la v0.37.
6. **Registro.** La sección 8 del estudio añade 4 supuestos al registro acumulado (v0.9 a v0.38), todos enlazados a resultados formales.
7. **Enumeraciones.** Python recorrió:
    - 72 pares de daño y umbral y 11 repartos bilaterales del testigo;
    - 256 reglas de cuota sobre 4 perfiles de vínculo y 128 combinaciones de perfiles y cuotas;
    - 196 escenarios de grupo (`n = 2..6`) con riesgo moral y los 4 perfiles del juego de 2 personas;
    - 55 casos de culpable sin recursos suficientes y 55 combinaciones de pago del fondo sin reconocimiento moral.

    Son comprobaciones finitas independientes y no sustituyen a las pruebas de Lean.
8. **Citas.** Todas las citas literales del estudio se cotejaron en las entradas citadas de la *Stanford Encyclopedia of Philosophy*.
