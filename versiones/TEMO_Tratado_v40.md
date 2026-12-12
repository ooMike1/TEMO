# TEMO v0.40 · Control del árbitro, contrapesos y reciprocidad de la responsabilidad

Las tres entregas anteriores dejaron un punto vulnerable común: tanto la subsidiariedad ([v0.37](TEMO_Tratado_v37.md)) como el juicio sobre la previsibilidad ([v0.38](TEMO_Tratado_v38.md)) y el fondo social filtrado ([v0.39](TEMO_Tratado_v39.md)) dependen de un árbitro o suelo común que no se corrompa. ¿Cómo frenar la corrupción de quien vigila o gestiona las reglas comunes? **Exigiendo reciprocidad de la responsabilidad en toda la cadena de poder —y asumiendo sus límites estructurales. En cualquier organización finita, una vigilancia puramente jerárquica de arriba abajo deja necesariamente al menos una cima a la que nadie vigila; vigilar a todos sin que nadie se juzgue a sí mismo exige un ciclo recíproco (al menos dos instancias). Si quien arbitra decide sobre sus propios abusos o queda por encima de la norma que aplica a los ciudadanos (Locke 1689; Rundle 2026), abusar le resulta estrictamente ventajoso y se rompe la reciprocidad. Repartir el poder entre órganos que se vigilan mutuamente (Montesquieu 1748) frena la corrupción unilateral, pero sigue permitiendo que ambos pacten en secreto (colusión) si hay opacidad o si los afectados no pueden revocarlos ni salir; sólo cerrar el circuito con transparencia y capacidad de revocación ciudadana (Madison 1788) deja la honestidad como único equilibrio y devuelve su superioridad a la subsidiariedad. Por último, vigilar tiene coste: una capa proporcional mejora frente a la corrupción, pero apilar demasiadas capas de burocracia acaba costando más que el abuso que pretendía evitar.** [Demostraciones en Lean](../lean/TEMO_v40.lean)

La [v0.39](TEMO_Tratado_v39.md) se conserva íntegra.

## 1. El problema

La [v0.37](TEMO_Tratado_v37.md) demostró que si el suelo común se corrompe, la subsidiariedad pierde toda su ventaja; la [v0.38](TEMO_Tratado_v38.md) y la [v0.39](TEMO_Tratado_v39.md) dependen además de que un árbitro imparcial separe lo previsible de lo imprevisible y gestione el fondo compartido sin capturarlo. La pregunta clásica *«¿quién vigila al vigilante?»* se concreta aquí en cuatro pasos: qué estructura permite vigilar a todas las autoridades sin cima impune, por qué nadie puede ser juez en su propia causa, dónde falla el simple reparto entre dos órganos si no se cierra la reciprocidad con los ciudadanos, y hasta qué punto compensa el coste de vigilar.

## 2. Jerarquía frente a reciprocidad: imposibilidad de la vigilancia sin ciclo

**Modelo.** Una organización finita de `n + 1` posiciones (`Fin (n + 1)`) cuenta con una relación decidible de vigilancia `vigila : Fin (n + 1) → Fin (n + 1) → Bool`. Se dice que la vigilancia es una **jerarquía estricta** cuando nadie se vigila a sí mismo (`vigila i i = false`) y la cadena es transitiva (`vigila i j ∧ vigila j k → vigila i k`). Se compara con un anillo de vigilancia recíproca (`vigilaReciproco`) sobre `n + 2` posiciones (al menos `2`), donde cada posición vigila a la siguiente `sig n i`.

**Resultado.**

- **Imposibilidad general de la jerarquía sin cima impune:** para todo tamaño finito `n + 1`, toda vigilancia irreflexiva y transitiva deja al menos una posición `cima` tal que nadie la vigila (`∀ x, vigila x cima = false`).
- **Imposibilidad de la autoridad única:** con una sola posición (`Fin 1`) sin autojuicio, nadie puede vigilarla.
- **Suficiencia de la reciprocidad:** a partir de `2` posiciones (`n + 2`), la vigilancia recíproca en ciclo es irreflexiva (nadie es juez en su propia causa) y vigila a todas las posiciones sin excepción (`∀ j, ∃ i, vigilaReciproco n i j = true`).

[Jerarquía frente a reciprocidad](../lean/TEMO_v40/Jerarquia.lean)

**Lectura.** El teorema responde de forma puramente estructural al viejo dilema del vigilante: añadir pisos por encima de un árbitro corrupto nunca elimina la cima impune mientras la estructura siga siendo vertical y finita. Para que nadie quede fuera de control sin caer en una cadena infinita hace falta cerrar un circuito de **vigilancia recíproca**.

## 3. Nadie es juez en su propia causa y reciprocidad ante la norma

**Modelo.** Ante una norma común hay dos roles (`ciudadano` y `arbitro`) y dos decisiones (`cumplir` o `abusar` con ganancia ilícita `g > 0`). Un régimen de responsabilidad asigna la sanción o reparación efectiva a cada rol y decisión. Un régimen es **recíproco** (`EsReciproco`) si ambos roles responden bajo exactamente la misma regla. Se comparan `regimenAsimetrico` (el ciudadano paga `s` si abusa, el árbitro se juzga a sí mismo y paga `0`) y `regimenReciproco` (ambos pagan `0` al cumplir y `s` al abusar ante un control independiente).

**Resultado.**

- **Fallo de la asimetría:** para todo `0 < g < s`, el régimen asimétrico incentiva al ciudadano a cumplir, pero incentiva estrictamente al árbitro a abusar y viola la reciprocidad ante la norma.
- **Alineación bajo reciprocidad:** para todo `g < s`, el régimen recíproco cumple `EsReciproco` y hace que cumplir domine estrictamente a abusar tanto para el ciudadano como para el árbitro.
- **Imposibilidad de impunidad selectiva:** ningún régimen recíproco puede mantener impune al árbitro (`r arbitro abusar = 0`) sin dejar impune también al ciudadano.

[Nadie juez en propia causa](../lean/TEMO_v40/JuezPropio.lean)

**Lectura.** John Locke (1689, § 13) formuló la objeción clásica contra el poder sin reciprocidad: qué gobierno es aquel «where one man, commanding a multitude, has the liberty to be judge in his own case, and may do to all his subjects whatever he pleases, without the least liberty to any one to question or controul those who execute his pleasure». En el mismo sentido, Kristen Rundle (2026) resume la exigencia básica del imperio de la ley en que «the government should operate within a framework of law in everything it does, and that it should be accountable through law when there is a suggestion of unauthorized action by those in power». La responsabilidad recíproca traduce esa exigencia en simetría estricta: quien exige cuentas a otros responde bajo las mismas reglas.

## 4. Contrapesos, transparencia y el límite de la colusión

**Modelo.** Se compara un árbitro único (`pagoUnico`: `2` honesto, `6` corrupto) con dos órganos que se vigilan recíprocamente (`pagoA`, `pagoB`), bajo cuatro combinaciones de `transparente` (los afectados ven si hay captura conjunta) y `revocable` (los afectados pueden destituir o salir). Si un órgano intenta corromperse solo mientras el otro es honesto, queda denunciado y sancionado (`1 < 2`). Si ambos pactan corromperse juntos (colusión), se reparten el botín (`4 > 2`) salvo cuando coinciden transparencia y revocación ciudadana (`1 < 2`).

**Resultado.**

- **Árbitro único sin contrapeso:** prefiere estrictamente corromperse (`2 < 6`).
- **Contrapesos opacos (`false, false`):** frenan el abuso unilateral (`(honesto, honesto)` es equilibrio de Nash), pero admiten un equilibrio de **colusión** `(corrupto, corrupto)` que paga más a ambos órganos (`2 < 4`).
- **Insuficiencia de cada pieza aislada:** tanto la transparencia sin revocación (`true, false`) como la revocación sin transparencia (`false, true`) dejan intacto el equilibrio de colusión `(corrupto, corrupto)`.
- **Circuito completo de reciprocidad (`true, true`):** unir contrapesos mutuos, transparencia y revocación/salida ciudadana elimina la colusión y deja `(honesto, honesto)` como **único** equilibrio de Nash.

[Contrapesos y colusión](../lean/TEMO_v40/Contrapesos.lean)

**Lectura.** Montesquieu (1748, libro XI, cap. 4, citado según Bok 2014) observó que «constant experience shows us that every man invested with power is apt to abuse it ... it is necessary from the very nature of things that power should be a check to power». Pero el contramodelo de colusión muestra que frenar el poder entre élites opacas no basta: los vigilantes pueden ponerse de acuerdo contra los vigilados. Como subrayó James Madison (1788, *Federalist* n.º 51), «you must first enable the government to control the governed; and in the next place oblige it to control itself», combinando la rivalidad institucional («Ambition must be made to counteract ambition») con la dependencia real respecto a los ciudadanos. La reciprocidad sólo se cierra cuando los afectados pueden ver y revocar a quienes arbitran.

## 5. Reciprocidad en la subsidiariedad y límite de la burocracia

**Modelo.** Se enlaza directamente con `TEMO_v37.Subsidiariedad`: `arquitecturaConControl transparente revocable` conserva el perfil `subsidiaria` cuando se cierra la colusión (`transparente && revocable`) y cae en `subsidiariaCorrupta` cuando falta cualquiera de las dos piezas. Además se modela la pérdida social total (`perdidaSocial d c capas`) con `capas` de control de coste `c` cada una frente a una pérdida por corrupción `d`.

**Resultado.**

- **Recuperación de la subsidiariedad ([v0.37](TEMO_Tratado_v37.md)):** con contrapesos, transparencia y revocación (`true, true`), la subsidiariedad vuelve a superar estrictamente tanto a la centralización uniforme como a la descentralización sin suelo común.
- **Pérdida de ventaja ante huecos de control:** si falta transparencia o falta revocación (`(t && r) = false`), el suelo común queda vulnerable a la captura y la subsidiariedad pierde su superioridad frente a los dos extremos.
- **Límite de la burocracia:** una capa proporcional (`c < d`) reduce estrictamente la pérdida frente a no vigilar (`0` capas), pero para cualquier pérdida `d` y cualquier coste positivo `c > 0` por capa, apilar `d + 1` capas de control cuesta estrictamente más que la corrupción original (`perdidaSocial d c 0 < perdidaSocial d c (d + 1)`).

[Reciprocidad y burocracia](../lean/TEMO_v40/Reciprocidad.lean)

**Lectura.** El resultado cierra el círculo con la [v0.37](TEMO_Tratado_v37.md) y la [v0.39](TEMO_Tratado_v39.md) sin idealizar los controles: ni el árbitro sin vigilancia ni la burocracia ilimitada son solución. El control recíproco debe ser real (con transparencia y revocación), pero proporcionado al daño que previene.

## 6. Enumeraciones

`TEMO_pruebas_v40.py` repite y amplía los modelos por enumeración con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v40.py)

- **Jerarquía frente a reciprocidad.** En 3 posiciones (`64` grafos sin autojuicio) hay `19` jerarquías estrictas y `0` vigilan a todos, mientras `27` redes vigilan a todos (todas con ciclo recíproco, `0` sin ciclo). En 4 posiciones (`4096` grafos) hay `219` jerarquías estrictas y `0` vigilan a todos, frente a `2401` redes que vigilan a todos (`0` sin ciclo).
- **Nadie juez en propia causa.** En los `44` pares con `0 < g < s` (`g = 1..8`, `s = 1..10`), el régimen asimétrico incentiva el abuso del árbitro en `44/44`, mientras el recíproco incentiva el cumplimiento de ambos en `44/44`. De `81` regímenes posibles, `9` son recíprocos y `0` dejan impune al árbitro sancionando al ciudadano.
- **Contrapesos y colusión.** Sobre los `4` diseños de control (transparencia × revocación), el abuso unilateral se frena en los `4`, pero la colusión `(corrupto, corrupto)` sigue siendo equilibrio en `3/4` (cuando falta transparencia, revocación o ambas); sólo con circuito completo (`1/4`) queda `(honesto, honesto)` como único equilibrio.
- **Reciprocidad y burocracia.** La subsidiariedad conserva su superioridad sobre ambos extremos en `1/4` diseños (sólo con transparencia y revocación) y la pierde en `3/4`. En `50` escenarios de coste y corrupción (`d = 1..10`, `c = 1..5`), una capa proporcional mejora en `35`, pero apilar `d + 1` capas de burocracia empeora respecto a no vigilar en `50/50`.

## 7. Qué cambia en la TEMO

**Cierre del punto débil institucional de la v0.37–v0.39 sobre la frontera objetivo/subjetivo.** La v0.40 integra la **reciprocidad de la responsabilidad** como pieza estructural del suelo común y del fondo de reparación:

- **Lado objetivo (estructura del poder):** en toda organización finita, una jerarquía pura deja siempre una cima impune; los contrapesos opacos o sin revocación admiten equilibrio de colusión; y apilar capas de control sin límite acaba costando más que la corrupción evitada.
- **Zona de solapamiento:** el circuito completo de reciprocidad —igualdad ante la norma, órganos independientes, transparencia y revocación o salida ciudadana— depende del diseño institucional y de que los ciudadanos ejerzan de hecho la vigilancia, convirtiendo un compromiso práctico en un freno objetivo al abuso.
- **Límite que se mantiene:** ninguna arquitectura automática sustituye por completo la participación activa de los afectados si todos renuncian a vigilar o a revocar.

**Lo que queda abierto.** Siguen abiertos cómo articular los vínculos particulares legítimos (familia y amistad) con la imparcialidad hacia terceros ([v0.36](TEMO_Tratado_v36.md)), cómo valorar la proporcionalidad de un daño colateral sin escala única ([v0.38](TEMO_Tratado_v38.md)), cómo fijar un tope de subsistencia en el recobro futuro sobre un culpable ([v0.39](TEMO_Tratado_v39.md)), y una prueba conjunta unificada que compruebe todas las piezas de la TEMO a la vez en un único modelo.

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.39](TEMO_Tratado_v39.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Irreflexividad de la vigilancia (nadie es juez en su propia causa) en organizaciones finitas | Premisa estructural y normativa (Locke) | [v0.40](../lean/TEMO_v40/Jerarquia.lean) | Si se añade transitividad (jerarquía pura), aparece siempre una cima impune; para vigilar a todos sin autojuicio hace falta un ciclo recíproco con al menos 2 instancias. [`jerarquia_exige_reciprocidad`](../lean/TEMO_v40/Jerarquia.lean) |
| Reciprocidad formal ante la norma (ciudadanos y árbitros bajo la misma sanción y reparación) | Premisa normativa (N2 y Rundle) | [v0.40](../lean/TEMO_v40/JuezPropio.lean) | Retirarla (impunidad del árbitro) incentiva el abuso de quien manda y rompe la igualdad ante la norma; mantenerla impide proteger al árbitro sin eximir también al ciudadano. [`nadie_juez_en_propia_causa`](../lean/TEMO_v40/JuezPropio.lean) |
| Circuito completo de reciprocidad: contrapesos + transparencia + revocación o salida ciudadana | Condición institucional (Montesquieu y Madison) | [v0.40](../lean/TEMO_v40/Contrapesos.lean) | Sin contrapesos el árbitro único abusa; con contrapesos pero sin transparencia o sin revocación sobrevive el equilibrio de colusión `(corrupto, corrupto)`. [`contrapesos_y_colusion`](../lean/TEMO_v40/Contrapesos.lean) |
| Proporcionalidad del coste del control frente al daño de corrupción evitado | Condición de prudencia institucional | [v0.40](../lean/TEMO_v40/Reciprocidad.lean) | Con 1 capa proporcional (`c < d`) mejora respecto a no vigilar; apilar capas sin tope (`d + 1`) acaba costando más que la corrupción original. [`reciprocidad_en_subsidiariedad`](../lean/TEMO_v40/Reciprocidad.lean) |

## 9. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Imposibilidad de jerarquía sin cima impune y vigilancia recíproca (v0.40) | Problema clásico *Quis custodiet ipsos custodes?* | Prueba combinatoria general para cualquier tamaño finito `n + 1` frente al ciclo recíproco a partir de `2` instancias. |
| Nadie juez en propia causa y simetría ante la norma (v0.40) | Locke (1689) y Rundle (2026) | Formaliza por qué la responsabilidad asimétrica incentiva el abuso del árbitro y viola la igualdad ante la regla. |
| Contrapesos, transparencia, revocación y colusión (v0.40) | Montesquieu (1748, según Bok 2014) y Madison (1788) | Muestra que los contrapesos solos frenan el abuso unilateral pero no la colusión; cerrar el circuito con los afectados elimina la colusión. |
| Recuperación de la subsidiariedad y límite de la burocracia (v0.40) | v0.37 y v0.39 | Cierra el punto débil del suelo común corrupto y acota el control por su coste frente al abuso evitado. |

## 10. Balance

La v0.40 refuerza el principal flanco expuesto en las entregas recientes: la reciprocidad de la responsabilidad no es un adorno retórico, sino una necesidad estructural. En cualquier grupo finito sin vigilancia recíproca queda una cima impune; sin igualdad ante la regla el árbitro tiene incentivos a abusar; y sin transparencia ni revocación ciudadana los propios contrapesos pueden coludirse. Cerrar ese circuito de forma proporcionada devuelve solidez a la subsidiariedad y al fondo social de reparación.

## Fuentes

- Bok, H. (2014). «Baron de Montesquieu, Charles-Louis de Secondat». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 2 de abril de 2014. [Entrada](https://plato.stanford.edu/entries/montesquieu/)
- Locke, J. (1689). *Second Treatise of Government*, cap. II, § 13. [Project Gutenberg](https://www.gutenberg.org/ebooks/7370)
- Madison, J. (1788). *The Federalist*, n.º 51. [Project Gutenberg](https://www.gutenberg.org/ebooks/1404)
- Montesquieu, C.-L. de Secondat (1748). *De l'esprit des lois*, libro XI, cap. 4. Citado según Bok.
- Rundle, K. (2026 [2016]). «The Rule of Law». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 17 de junio de 2026. [Entrada](https://plato.stanford.edu/entries/rule-of-law/)
