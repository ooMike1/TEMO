# TEMO v0.37 · Decisiones en grupo: unanimidad, mayoría y descentralización

¿Tiende un sistema descentralizado de decisiones a ser más justo que uno centralizado cuando un grupo discrepa? **Depende del tipo de problema. Si un grupo debe elegir una única regla común, exigir unanimidad convierte el punto de partida en un privilegio oculto, mientras que la mayoría por pares entra en ciclos donde decide quien fija el orden de votación (Condorcet) y puede perjudicar a minorías. La descentralización supera a la centralización uniforme en asuntos separables, aprovecha la información local (Hayek) y permite salir si una comunidad falla (N4). Sin embargo, sin un suelo común mínimo falla en tres casos: efectos sobre terceros sin voto (contaminar aguas arriba), bienes compartidos donde decidir por separado desperdicia (v0.35), y tiranías locales sobre minorías que no pueden salir. Combinar decisión local en lo separable con un suelo común mínimo de justicia —subsidiariedad— supera estrictamente a ambos extremos, pero pierde esa ventaja si el suelo común se corrompe.** [Demostraciones en Lean](../lean/TEMO_v37.lean)

La [v0.36](TEMO_Tratado_v36.md) se conserva íntegra.

## 1. El problema

Hasta la [v0.36](TEMO_Tratado_v36.md), la TEMO había tratado conflictos entre personas principalmente mediante acuerdos libres (N4) o precedencias ([v0.33](TEMO_Tratado_v33.md)–[v0.34](TEMO_Tratado_v34.md)). Pero un acuerdo sólo ata a quien consiente, y en la convivencia aparecen situaciones en las que un grupo debe organizarse sin acuerdo de todos.

Se planteó entonces la hipótesis de que un **sistema descentralizado** puede tender a ser más justo que uno **centralizado**. Siguiendo el método de la TEMO, esta versión examina primero los límites de las dos reglas centrales clásicas (unanimidad y mayoría), prueba luego en qué condiciones gana la descentralización, construye tres contramodelos donde la descentralización sola falla, y compara ambos extremos con la subsidiariedad.

## 2. Unanimidad (veto) y regla de mayoría

**Modelo.** Tres votantes (`v1`, `v2`, `v3`) tienen órdenes estrictos racionales sobre tres opciones (`a`, `b`, `c`). Bajo **unanimidad** respecto a un punto de partida `s0`, sólo se cambia a `x` si todos prefieren estrictamente `x` a `s0`. Bajo **mayoría simple por pares**, `x` vence a `y` si al menos dos votantes prefieren `x` a `y`. Se analiza el perfil de Condorcet (`v1: a > b > c`, `v2: b > c > a`, `v3: c > a > b`), una votación en dos rondas según agenda (`agendaCondorcet`), y un perfil con mayoría estable (`v1`, `v2: a > b > c`; `v3: b > a > c`).

**Resultado.**

- **Veto y punto de partida:** si un solo votante no prefiere `x` al estado actual `s0`, la unanimidad bloquea el cambio. Con exactamente las mismas preferencias (`prefMayoria`), si se parte de `b` se bloquea el paso a `a`, y si se parte de `a` se bloquea el paso a `b`: el punto de partida funciona como un privilegio oculto.
- **Ciclo de Condorcet:** en el perfil de Condorcet los tres votantes son racionales (órdenes estrictos), pero la mayoría cicla (`a > b > c > a`) y no existe ningún ganador de Condorcet (`MejorConocido`, de la [v0.32](TEMO_Tratado_v32.md)).
- **Poder oculto de la agenda:** con los mismos votos del perfil de Condorcet, votar primero `(b, c)` y luego contra `a` hace ganar a `a`; empezar por `(c, a)` hace ganar a `b`; y empezar por `(a, b)` hace ganar a `c`.
- **Minoría perjudicada:** incluso sin ciclo (`prefMayoria`), la mayoría impone `a` sobre `b` aunque la minoría (`v3`) pierda estrictamente.

[Unanimidad y mayoría](../lean/TEMO_v37/Mayoria.lean)

**Lectura.** Cuando se intenta fijar una sola regla común para un grupo que discrepa, ninguna de las dos reglas extremas evita el problema de justicia. La unanimidad protege a cada persona frente a imposiciones nuevas (N3–N4), pero congela cualquier situación de partida injusta. La mayoría desbloquea el empate, pero hereda la paradoja señalada por Condorcet en 1785 —como resume List (2022), «majority preferences can be ‘irrational’ (specifically, intransitive)» sin ningún *Condorcet winner*— y traslada un poder decisivo a quien controla el orden del día, además de poder perjudicar a una minoría (y, bajo las condiciones de Arrow de 1951 ya mencionadas en la [v0.7](TEMO_Tratado_v07.md), exigir una ordenación central transitiva, paretiana e independiente devuelve a un dictador).

## 3. Cuándo gana la descentralización

**Modelo.** Dos comunidades (Norte y Sur) tienen necesidades locales separables `necesidadOpuesta` (Norte necesita `true`, Sur necesita `false`). Se compara una política central uniforme (`politicaCentral u`) con una decisión descentralizada. Además se formaliza la asimetría de información entre un centro que sólo observa una señal global `senalCentro` y decisores locales que observan su propio estado `estadoLocal`, y el efecto de poder cambiar de comunidad cuando falla una sola frente a cuando falla el único centro.

**Resultado.**

- **Asuntos separables:** toda política central uniforme falla al menos en una de las dos comunidades, mientras que la decisión descentralizada acierta en ambas y evita imponer una norma innecesaria a la minoría.
- **Información local (Hayek 1945):** siempre que dos mundos produzcan la misma señal global para el centro pero requieran respuestas distintas, ningún decisor central basado en esa señal acierta en ambos mundos; decisores locales con acceso a su propio estado aciertan en todos.
- **Error concentrado frente a salida voluntaria (N4):** cuando el único centro falla, todas las comunidades soportan el error sin alternativa; cuando falla una comunidad local y otra acierta, quien puede salir evita el error.

[Ventaja descentralizada](../lean/TEMO_v37/Centralizado.lean)

**Lectura.** El resultado confirma la intuición en su terreno propio. Descentralizar asuntos que no afectan a terceros suprime de raíz muchos conflictos de mayoría contra minoría, respeta el derecho a rechazar mediante la salida voluntaria (N4) y evita el cuello de botella informativo formulado por Friedrich Hayek (1945, citado según Schmidtz y Boettke 2025): «the “data” from which the economic calculus starts are never for the whole society “given” to a single mind which could work out the implications and can never be so given».

## 4. Cuándo falla la descentralización sola

**Modelo.** Se construyen tres contramodelos donde decidir por separado sin un suelo común mínimo produce injusticia o desperdicio:

1. **Río compartido:** Aguas Arriba elige entre verter residuos (`true`: gana `2`, deja `0` a Aguas Abajo) o depurar (`false`: gana `1`, deja `4` a Aguas Abajo).
2. **Bien compartido / dilema de cooperación:** el perfil entrometido sobre `Bool × Bool` de la [v0.35](TEMO_Tratado_v35.md).
3. **Minoría atrapada (`tiraniaLocal`):** una comunidad local donde 2 votos aprueban cargar un abuso sobre 1 votante minoritario que no puede salir (`puedeSalir = false`).

**Resultado.**

- **Efectos sobre terceros:** mirando sólo su beneficio local, Aguas Arriba elige verter, infligiendo un daño grave a Aguas Abajo (`0 < 4`) —que no tuvo voto— y empeorando el conjunto (`2 < 5`).
- **Bienes compartidos:** en el dilema de la [v0.35](TEMO_Tratado_v35.md), decidir por separado lleva al equilibrio único `(true, true)`, que desperdicia para ambos frente a la coordinación `(false, false)`.
- **Tiranía local sin salida:** sin un suelo común de límites (N3–N4), la mayoría local aprueba someter a la minoría atrapada.

[Fallos locales](../lean/TEMO_v37/FalloLocal.lean)

**Lectura.** Descentralizar sin límites comunes no garantiza justicia: simplemente cambia la escala del problema. Donde las decisiones de una comunidad invaden a un tercero sin voz (como en los pactos contra terceros de la [v0.17](TEMO_Tratado_v17.md)), donde un bien compartido exige coordinación ([v0.34](TEMO_Tratado_v34.md), [v0.35](TEMO_Tratado_v35.md)) o donde una minoría no puede marcharse por vulnerabilidad o coste prohibitivo (como Madison advirtió sobre las facciones locales, recogido en Follesdal 2022), la descentralización pura falla.

## 5. Subsidiariedad frente a ambos extremos

**Modelo.** Se define una regla subsidiaria concreta (`subsidiariaLocal`, `subsidiariaRio`, `subsidiariaMinoria`) que aplica decisión local en asuntos separables y un suelo común mínimo ante daños a terceros y abuso sobre minorías sin salida. Se comparan además los perfiles de acierto en las tres pruebas (`separable`, `terceros`, `atrapada`) usando la relación `supera` de la [v0.33](TEMO_Tratado_v33.md) y `MejorBienConocido` de la [v0.32](TEMO_Tratado_v32.md): `centralUniforme = (false, true, true)`, `descentralSinSuelo = (true, false, false)`, `subsidiaria = (true, true, true)` y `subsidiariaCorrupta = (true, false, false)`.

**Resultado.**

- La regla subsidiaria concreta acierta a la vez en los tres escenarios: coincide con cada necesidad local en asuntos separables, impide contaminar el río protegiendo a Aguas Abajo y bloquea el abuso contra la minoría sin salida (mientras respeta la decisión local cuando sí existe salida efectiva).
- Sobre las tres pruebas, la subsidiariedad justa supera estrictamente tanto a la centralización uniforme como a la descentralización sin suelo común, y es el mejor bien conocido del conjunto de las tres.
- Entre los dos extremos solos, ninguno supera al otro: cada uno acierta donde el otro falla.
- **Límite:** si el suelo común falla o se corrompe (`subsidiariaCorrupta`), la subsidiariedad pierde su superioridad y vuelve al perfil de la descentralización sin suelo.

[Subsidiariedad](../lean/TEMO_v37/Subsidiariedad.lean)

**Lectura.** El principio de subsidiariedad (tratado en Follesdal 2022 dentro del debate sobre el federalismo) recoge exactamente lo que sobrevive a los contramodelos de las secciones 3 y 4: **decidir lo más cerca posible de los afectados en asuntos separables, reservando el marco común para daños a terceros, bienes indivisibles y protección de quienes no pueden salir.** A la vez, el último punto impide idealizarla: esa ventaja depende de que el suelo común no se corrompa ni invada lo local, y en la práctica queda siempre la disputa fronteriza de qué cuenta como daño suficiente a terceros (el mismo problema que la [v0.17](TEMO_Tratado_v17.md)).

## 6. Enumeraciones

`TEMO_pruebas_v37.py` repite y amplía los modelos por enumeración con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v37.py)

- **Unanimidad y mayoría.** De los 216 perfiles de 3 votantes sobre 3 opciones, 12 forman ciclos de Condorcet sin ganador —y en los 12 el orden de votación permite hacer ganar a cualquiera de las 3 opciones—; en los 204 con ganador, en 180 gana una opción a pesar de perjudicar a alguna minoría. Bajo unanimidad (veto), el punto de partida bloquea todo cambio en 510 de 648 casos y el resultado cambia según el punto de partida en los 216 perfiles.
- **Ventaja descentralizada.** Con 4 comunidades en asuntos separables (16 perfiles), en 14 toda regla central uniforme falla al menos en una comunidad, mientras la decisión descentralizada acierta en todas. Cuando el centro sólo observa la suma agregada de 2 comunidades, 0 de 64 reglas centrales aciertan en los 4 mundos, frente al acierto pleno con información local.
- **Fallos locales y subsidiariedad.** En 24 casos de río compartido, la decisión puramente local contamina en todos y causa al tercero un daño mayor que su ahorro en 14. En 16 escenarios locales de 3 votantes con o sin salida, la mayoría local impone pérdidas a una minoría atrapada en 3 casos sin suelo común y en 0 bajo subsidiariedad. Sobre las tres pruebas, la subsidiariedad justa supera estrictamente a ambos extremos, que no se superan entre sí.

## 7. Qué cambia en la TEMO

**Extensión a decisiones colectivas.** La TEMO incorpora un mapa formal para pasar de tratos entre dos personas a decisiones en grupo sin unanimidad:

- Ni la unanimidad absoluta (privilegio del statu quo) ni la mayoría centralizada (ciclos de Condorcet, poder de agenda, imposición a minorías) garantizan justicia por sí solas.
- La intuición a favor de la descentralización queda acotada con precisión: **gana en asuntos separables, con información local y salida real**, pero **necesita un suelo común mínimo** (subsidiariedad) ante efectos sobre terceros, bienes indivisibles y personas sin salida.
- La subsidiariedad no es un axioma lógico del núcleo de la v0.33–v0.34, sino una **propuesta institucional condicionada** a que el suelo común respete los límites de justicia y se acote la frontera entre asunto local y efecto sobre terceros.

**Lo que queda abierto.** Quedan abiertos la distinción formal entre daño, intención, error previsible y responsabilidad (pendiente desde la [v0.20](TEMO_Tratado_v20.md)), cómo trazar sin arbitrariedad la frontera entre asuntos locales y efectos sobre terceros (enlazando con la [v0.17](TEMO_Tratado_v17.md)), y cómo diseñar controles que frenen la corrupción del suelo común.

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.36](TEMO_Tratado_v36.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Separabilidad de asuntos locales (una decisión comunitaria no daña a terceros) | Supuesto descriptivo de ámbito | [v0.37](../lean/TEMO_v37/Centralizado.lean), [v0.37](../lean/TEMO_v37/FalloLocal.lean) | Cuando se cumple, la descentralización supera a la regla central uniforme; al retirarla (río compartido o dilema de cooperación), la decisión puramente local perjudica a terceros o desperdicia. [`ventaja_descentralizada`](../lean/TEMO_v37/Centralizado.lean), [`limites_descentralizacion`](../lean/TEMO_v37/FalloLocal.lean) |
| Salida voluntaria efectiva (`puedeSalir = true`) | Condición práctica de N4 | [v0.37](../lean/TEMO_v37/Centralizado.lean), [v0.37](../lean/TEMO_v37/FalloLocal.lean) | Con salida efectiva, quien sufre un error local puede evitarlo cambiando de comunidad; sin ella, la descentralización sola permite tiranías locales sobre minorías atrapadas. [`ventaja_descentralizada`](../lean/TEMO_v37/Centralizado.lean), [`limites_descentralizacion`](../lean/TEMO_v37/FalloLocal.lean) |
| Principio de subsidiariedad con suelo común justo | Propuesta institucional | [v0.37](../lean/TEMO_v37/Subsidiariedad.lean) | Supera estrictamente a la centralización uniforme y a la descentralización sin suelo sobre las tres pruebas; si el suelo común se corrompe, pierde su superioridad. [`subsidiariedad_supera_extremos`](../lean/TEMO_v37/Subsidiariedad.lean) |

## 9. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Ciclos de mayoría y poder de agenda (v0.37) | Condorcet (1785) y Arrow (1951), según List (2022) | Formaliza la paradoja de Condorcet y la sensibilidad al orden de votación en Lean (0 axiomas) y enumera los 216 perfiles de 3 votantes sobre 3 opciones. |
| Conocimiento local (v0.37) | Hayek (1945), según Schmidtz y Boettke (2025) | Prueba en un marco general que un centro con señal agregada que confunde mundos distintos no puede acertar en todos, frente a decisores locales. |
| Subsidiariedad, salida y tiranías locales (v0.37) | Debate sobre el federalismo y la subsidiariedad, según Follesdal (2022) | Contrasta la ventaja de la descentralización con salida frente al riesgo de facciones y minorías atrapadas, concluyendo a favor de la subsidiariedad condicionada a un suelo común justo. |

## 10. Balance

La v0.37 somete a prueba formal las decisiones colectivas sin unanimidad y la intuición a favor de la descentralización. Confirma que ni la unanimidad ni la mayoría centralizada bastan por sí solas, demuestra en qué condiciones gana la descentralización (asuntos separables, información local y salida real), fija con tres contramodelos dónde falla sin suelo común (daños a terceros, bienes compartidos y minorías atrapadas), y prueba que la subsidiariedad supera a ambos extremos siempre que el suelo común no se corrompa.

## Fuentes

- Arrow, K. J. (1951). *Social Choice and Individual Values*. Nueva York: Wiley. Citado según List.
- Condorcet, N. de (1785). *Essai sur l'application de l'analyse à la probabilité des décisions rendues à la pluralité des voix*. París. Citado según List.
- Follesdal, A. (2022). «Federalism». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 2 de noviembre de 2022. [Entrada](https://plato.stanford.edu/entries/federalism/)
- Hayek, F. A. (1945). «The Use of Knowledge in Society». *American Economic Review* 35 (4): 519–530. Citado según Schmidtz y Boettke.
- List, C. (2022). «Social Choice Theory». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 14 de octubre de 2022. [Entrada](https://plato.stanford.edu/entries/social-choice/)
- Schmidtz, D. y Boettke, P. (2025). «Friedrich Hayek». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 28 de febrero de 2025. [Entrada](https://plato.stanford.edu/entries/friedrich-hayek/)
