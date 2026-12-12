# TEMO v0.42 · Prueba conjunta unificada de la teoría (consistencia global, independencia y mapa de zonas)

Hasta la [v0.41](TEMO_Tratado_v41.md), los `512` teoremas del proyecto se habían comprobado en entregas separadas: núcleo lógico ([v0.33](TEMO_Tratado_v33.md)–[v0.34](TEMO_Tratado_v34.md)), libertad y cooperación ([v0.35](TEMO_Tratado_v35.md)–[v0.36](TEMO_Tratado_v36.md)), subsidiariedad ([v0.37](TEMO_Tratado_v37.md)), daño y reparación ([v0.38](TEMO_Tratado_v38.md)–[v0.39](TEMO_Tratado_v39.md)), control recíproco del árbitro ([v0.40](TEMO_Tratado_v40.md)) y vínculos cercanos frente a imparcialidad ([v0.41](TEMO_Tratado_v41.md)). ¿Caben todas esas piezas juntas en un mismo modelo sin contradecirse en secreto ni apoyarse en sumas interpersonales que autoricen dañar a terceros? **Sí —y además cada pilar es necesario, el modelo no es único y formaliza con exactitud la frontera entre lo objetivo y lo subjetivo. Primero, existe una sociedad concreta no vacía (`sociedadBase`) que satisface simultáneamente los siete pilares integrados. Segundo, ninguno de los siete pilares es redundante: en una prueba de estrés de 128 combinaciones (`2⁷`), retirar cualquiera de los siete hace fallar un teorema concreto de su versión correspondiente y sólo la configuración completa pasa todas las pruebas. Tercero, la consistencia no cierra la teoría en una receta única: existen sociedades TEMO distintas (`sociedadBase` y `sociedadAlternativa`) que cumplen todas las exigencias objetivas y deciden al revés en casos intermedios (pluralismo razonable, Rawls 1993). Cuarto, las tres zonas del proyecto quedan formalmente separadas: la zona objetiva se cumple en toda sociedad TEMO válida, la de solapamiento divide a las sociedades válidas según sus umbrales o acuerdos, y la subjetiva admite opciones privadas opuestas dentro de una misma sociedad.** [Demostraciones en Lean](../lean/TEMO_v42.lean)

La [v0.41](TEMO_Tratado_v41.md) se conserva íntegra.

## 1. El problema

Demostrar propiedades por separado no descarta una contradicción oculta al exigirlas todas a la vez: por ejemplo, que la imparcialidad institucional ([v0.40](TEMO_Tratado_v40.md)) choque con el cuidado cercano ([v0.41](TEMO_Tratado_v41.md)), o que la reparación social ([v0.39](TEMO_Tratado_v39.md)) choque con la libertad personal ([v0.35](TEMO_Tratado_v35.md)) o el límite de no forzar ([v0.34](TEMO_Tratado_v34.md)). En lógica y teoría de modelos (Tarski 1936; Hodges 2020), la consistencia conjunta se demuestra exhibiendo un **modelo no trivial** que cumpla todas las condiciones a la vez, y la independencia de cada pilar se demuestra exhibiendo un fallo concreto cuando se retira cada uno. Esta entrega realiza ambas comprobaciones sobre los módulos reales de la v0.33 a la v0.41 y formaliza el mapa final de las tres zonas.

## 2. Consistencia conjunta no trivial (`Mundo.lean`)

**Modelo.** Se define una estructura paramétrica `SociedadTEMO` (con orden de llegada en el puente estrecho, cuota y beneficio de un fondo compartido de actividad, transparencia y revocación ciudadana del control recíproco, sanción recíproca, capas y coste de control, y umbral de urgencia en ayuda) y el predicado unificado `CumpleTEMO s`, que importa directamente las definiciones reales de la v0.33 a la v0.41 y exige a la vez:

1. **Núcleo lógico no vacío (v0.33–v0.34):** deberes composibles, «no forzar sin deber» y existencia efectiva de deberes (`∃ j x, reglaPuente s.tiempos j x`), evitando la escapatoria trivial de la moral vacía.
2. **Cooperación libre y amor bajo justicia (v0.35–v0.36):** equilibrio de Nash y óptimo de Pareto por cuidado mutuo sin fuerza, y bloqueo de imposiciones aunque arrojen una suma mayor (`¬ elegible [imponer, acordar] imponer`).
3. **Subsidiariedad sana (v0.37 y v0.40):** arquitectura bajo control recíproco que supera estrictamente a la centralización uniforme y a la descentralización sin suelo.
4. **Responsabilidad individual (v0.38):** culpa separada de reparación, daño moral condicionado a reconocimiento y rechazo del daño usado como medio.
5. **Reparación social filtrada y respaldo (v0.39):** fondo compartido sin ruina ni perjuicio a ajenos, filtrado de imprudencias con equilibrio prudente y respaldo con derecho de recobro.
6. **Control recíproco proporcional (v0.40):** vigilancia mutua sin cima impune, simetría ante la norma, ausencia de colusión y coste de vigilancia menor que la corrupción evitada.
7. **Vínculos cercanos e imparcialidad (v0.41):** selección imparcial sin nepotismo en cargo común, muro negativo de N3 contra dañar terceros (`¬ AdmisibleN3 ⟨100, 1⟩`), parcialidad acotada ante urgencias extremas y casos comparables, y vínculos nacidos de aceptación o dependencia creada sin etiquetas impuestas.

**Resultado.**

- `sociedadBase` (`cuotaFondo = 2`, `beneficioActividad = 3`, `transparente = true`, `revocable = true`, `sancionReciproca = 5`, `capasControl = 1`, `costeCapa = 2`, `umbralUrgencia = 2`) satisface íntegramente `CumpleTEMO sociedadBase`.
- Queda probada la **consistencia conjunta no trivial** (`∃ s, CumpleTEMO s`) de todos los pilares de la TEMO sin sumas interpersonales que autoricen coacción ni daño a terceros.

[Modelo unificado](../lean/TEMO_v42/Mundo.lean)

## 3. Independencia y pruebas de estrés de los siete pilares (`Independencia.lean`)

**Modelo.** Se define `PerfilPilares` con siete interruptores booleanos correspondientes a los siete pilares integrados (`pNucleo`, `pCooperacion`, `pSubsidiariedad`, `pReparacion`, `pFondo`, `pControl`, `pEsferas`), enlazando cada interruptor en `false` con el contramodelo exacto probado en su entrega:

- sin pilar 1: deberes no composibles en el puente estrecho ([v0.34](TEMO_Tratado_v34.md));
- sin pilar 2: ciclo de Sen con preferencias entrometidas ([v0.35](TEMO_Tratado_v35.md));
- sin pilar 3: subsidiariedad con suelo común corrupto ([v0.37](TEMO_Tratado_v37.md));
- sin pilar 4: intento de unir principio de control y daño efectivo en una sola vara ([v0.38](TEMO_Tratado_v38.md));
- sin pilar 5: fondo ciego ante imprudencias ([v0.39](TEMO_Tratado_v39.md));
- sin pilar 6: contrapesos opacos expuestos a colusión ([v0.40](TEMO_Tratado_v40.md));
- sin pilar 7: nepotismo en cargo común ([v0.41](TEMO_Tratado_v41.md)).

**Resultado.**

- Cada uno de los siete contramodelos falla formalmente (`¬ pasaPilar1 false ∧ ... ∧ ¬ pasaPilar7 false`).
- Para todo perfil `p : PerfilPilares`, `CumpleTodosPilares p ↔ p = todosActivos`: exactamente **1** de las `128` configuraciones supera todas las pruebas, y retirar cualquier pilar individual rompe el conjunto.

[Independencia de pilares](../lean/TEMO_v42/Independencia.lean)

## 4. Pluralismo razonable y límites que permanecen (`Tensiones.lean`)

**Modelo.** Se construye una segunda sociedad válida (`sociedadAlternativa`: cuota `3`, beneficio `4`, sanción `6`, coste de control `3`, umbral de urgencia `3`), junto con `casoIntermedio` (`nivelC = 5`, `nivelA = 2`) de la [v0.41](TEMO_Tratado_v41.md), la moral vacía y el empate simétrico de la [v0.34](TEMO_Tratado_v34.md).

**Resultado.**

- **Brecha núcleo/propuesta:** la moral vacía sigue cumpliendo todo el núcleo lógico de la v0.33–v0.34, frente a los deberes efectivos no vacíos de `sociedadBase`.
- **Pluralismo razonable:** tanto `sociedadBase` como `sociedadAlternativa` cumplen íntegramente `CumpleTEMO`, difieren en sus parámetros y deciden al revés en `casoIntermedio` (`true` frente a `false`) sin violar ningún límite objetivo.
- **Empates simétricos:** ante `empateSimetrico`, el núcleo anónimo sigue absteniéndose de mandar y prohíbe forzar.

[Pluralismo y fronteras](../lean/TEMO_v42/Tensiones.lean)

**Lectura.** Como expone Leif Wenar (2025) sobre el **pluralismo razonable** de John Rawls (1993), compartir un marco común de justicia no impone una única forma de vida ni borra desacuerdos legítimos: ciudadanos razonables están «unwilling to impose their own worldviews on those who have reached conclusions different than their own». Probar que existen múltiples sociedades TEMO igualmente válidas confirma que el proyecto acota abusos sin derivar en un dogma único.

## 5. Mapa formal de las tres zonas (`MapaFrontera.lean`)

**Modelo.** Sobre el universo de sociedades válidas (`CumpleTEMO s`), se caracteriza formalmente qué separa la **zona objetiva**, la **zona de solapamiento** y la **zona subjetiva**.

**Resultado.**

- **Zona objetiva (invariante en toda sociedad válida):** para **toda** sociedad `s` que cumpla `CumpleTEMO s`, se demuestra que necesariamente `s.transparente = true` y `s.revocable = true` (deducido de mantener sano el suelo común), que ninguna vara única une control y daño efectivo, que ningún daño a terceros inocentes pasa N3 y que el nepotismo viola el cargo común.
- **Zona de solapamiento (fija tras el acuerdo o umbral, plural entre sociedades válidas):** existen dos sociedades válidas (`sociedadBase` y `sociedadAlternativa`) con veredictos opuestos sobre `casoIntermedio`.
- **Zona subjetiva (libertad dentro de una misma sociedad válida):** dentro de la propia `sociedadBase`, tanto `opcionPrivada true` como `opcionPrivada false` respetan la esfera privada sin nepotismo ni daño a terceros (`AdmisibleN3`).

[Mapa de las tres zonas](../lean/TEMO_v42/MapaFrontera.lean)

## 6. Enumeraciones

`TEMO_pruebas_v42.py` repite y amplía las comprobaciones sobre una rejilla finita de sociedades con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v42.py)

- **Consistencia y pluralidad.** De `5376` sociedades candidatas, `180` cumplen todos los pilares de la TEMO a la vez (incluidas `sociedadBase` y `sociedadAlternativa`). En el `100%` (`180/180`) se cumplen los invariantes objetivos (`0` excepciones); en la zona de solapamiento (caso intermedio) se reparten en `72` a favor del cercano y `108` a favor del ajeno; y en las `180` caben elecciones privadas opuestas sin daño (zona subjetiva).
- **Independencia de los 7 pilares.** De `128` configuraciones posibles (`2⁷`), exactamente `1` supera las 7 pruebas de estrés a la vez, `127` fallan al menos una prueba y retirar cualquiera de los `7` pilares en solitario rompe la sociedad unificada.

## 7. Qué cambia en la TEMO

**Cierre del hito de consistencia global.** La v0.42 convierte las entregas v0.33 a v0.41 en una arquitectura verificada de conjunto:

- **Consistencia demostrada:** los siete pilares no se contradicen entre sí y admiten modelos no vacíos sin sumas interpersonales coercitivas.
- **Independencia demostrada:** ningún pilar sobra; cada uno evita un fallo formal distinto ya probado.
- **Tesis central formalizada:** las tres zonas (objetiva, solapamiento y subjetiva) dejan de ser una metáfora divulgativa y pasan a ser propiedades demostradas sobre el espacio de sociedades válidas.

**Lo que queda abierto.** Siguen abiertos el límite de subsistencia y segunda oportunidad al recobrar deudas futuras de un culpable ([v0.39](TEMO_Tratado_v39.md)), cómo valorar la proporcionalidad de un daño colateral sin una escala numérica única ([v0.38](TEMO_Tratado_v38.md)), cómo trazar en la práctica los casos dudosos entre imprevisible e imprudente ([v0.39](TEMO_Tratado_v39.md)) y la frontera práctica entre asunto local y efecto sobre terceros ([v0.37](TEMO_Tratado_v37.md)).

## 8. Supuestos nuevos

La v0.42 no introduce ninguna premisa ética nueva respecto a la [v0.41](TEMO_Tratado_v41.md): reúne y pone a prueba de conjunto los supuestos ya registrados de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) a la [v0.41](TEMO_Tratado_v41.md#8-supuestos-nuevos), verificando su consistencia conjunta y la independencia de sus siete pilares.

## 9. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Consistencia conjunta e independencia de pilares (v0.42) | Tarski (1936), según Hodges (2020) | Aplica el método estándar de modelos y contramodelos para probar compatibilidad global e independencia de cada pilar. |
| Pluralidad de sociedades TEMO válidas (v0.42) | Rawls (1993), según Wenar (2025) | Formaliza el pluralismo razonable: varias sociedades igualmente justas difieren legítimamente en umbrales y acuerdos dentro de la zona de solapamiento. |
| Mapa formal de las tres zonas (v0.42) | Síntesis de v0.33 a v0.41 | Traduce la pregunta rectora de la investigación en propiedades cuantificadas sobre `CumpleTEMO`. |

## 10. Balance

La v0.42 cierra el mayor riesgo estructural acumulado tras treinta y ocho entregas: todas las piezas construidas desde la v0.33 hasta la v0.41 conviven sin contradicción en modelos concretos no vacíos, ninguno de los siete pilares resulta redundante, y el propio modelo separa con exactitud qué es invariante para toda sociedad válida (zona objetiva), qué admite pluralidad legítima tras fijar acuerdos o umbrales (solapamiento) y qué queda libre para cada persona dentro de esos límites (zona subjetiva).

## Fuentes

- Hodges, W. (2020 [2001]). «Model Theory». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 16 de octubre de 2020. [Entrada](https://plato.stanford.edu/entries/model-theory/)
- Rawls, J. (1993). *Political Liberalism*. Nueva York: Columbia University Press. Citado según Wenar.
- Tarski, A. (1936). «Über den Begriff der logischen Folgerung». Citado según Hodges.
- Wenar, L. (2025 [2008]). «John Rawls». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 3 de septiembre de 2025. [Entrada](https://plato.stanford.edu/entries/rawls/)
