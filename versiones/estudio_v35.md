# Estudio v0.35 · ¿Chocan la libertad propia y «no desperdiciar»?

¿Pueden sostenerse a la vez la protección de una esfera personal donde decide cada uno (N3) y la regla de «no desperdiciar» (no elegir algo peor para todos que otra opción disponible)? **No siempre. Con preferencias individuales racionales pero entrometidas, ambos principios chocan y no dejan ninguna opción sin superar, como probó Amartya Sen. El choque exige que al menos dos personas se entrometan: basta que una sea tolerante para que ambos principios encajen sin ciclos. Leer N3 como un juego de decisiones libres evita el ciclo con preferencias separables, pero el equilibrio desperdicia; un pacto voluntario (N4) recupera «no desperdiciar» sin imponer nada, aunque es inestable si puede romperse sin vínculo. Y si las preferencias se invierten según lo que haga el otro —uno quiere coincidir y el otro diferenciarse, como en Gibbard—, las esferas privadas chocan incluso sin invocar «no desperdiciar»: no hay equilibrio en el juego ni pacto que mejore a ambos.** [Demostraciones en Lean](../lean/Estudio_v35.lean)

La [v0.34](estudio_v34.md) se conserva íntegra.

## 1. El problema

El estudio apoya sus resultados en dos piezas que hasta ahora no había enfrentado directamente entre sí:

- **No desperdiciar (dominancia / Pareto débil).** La [v0.4](estudio_v04.md#9-comparación-sin-perfección-ni-suma-interpersonal) propuso comparar sin sumar personas mediante mejoras unánimes, y la [v0.22](estudio_v22.md) estudió la regla de no elegir una opción cuando otra es mejor para todos (o no peor para nadie y mejor para alguien).
- **Esfera personal (N3).** Nadie puede sustituir por sus propios fines la dirección que otro da a su existencia sin una justificación independiente. En asuntos propios que no lesionan a terceros, cada persona decide su propia opción.

La [v0.7](estudio_v07.md) mencionó de paso la paradoja del liberal de Amartya Sen (1970), pero no la formalizó ni examinó qué implica para N3, N4 y «no desperdiciar». Esta versión somete a prueba ese cruce interno del estudio y traza el mapa completo de sus salidas y límites.

## 2. El choque entre libertad propia y «no desperdiciar»

**Modelo.** Cada persona tiene una preferencia estricta sobre las opciones. Una relación moral `mejor` cumple «no desperdiciar» (`NoDesperdiciar`) si pone `x` por delante de `y` siempre que todos prefieran estrictamente `x` a `y`. Una persona es decisiva (`Decisivo`) sobre un par `(x, y)` —su esfera personal— si su preferencia estricta fija `mejor` en ambos sentidos entre `x` e `y`.

Para conectar los derechos con decisiones concretas se usa un modelo de dos esferas independientes, `Bool × Bool`: Ana elige su propia coordenada y Bruno elige la suya. Cada uno es decisivo cuando sólo cambia su coordenada (`RespetaEsferas`). En el perfil entrometido, ambos tienen preferencias estrictas, transitivas y totales: cada uno prefiere elegir `true` en su propia esfera, pero le importa aún más que el otro elija `false`.

**Resultado.**

- **Con 3 opciones (esferas con una opción común):** si Ana decide `(x, y)` y prefiere `x`, Bruno decide `(y, z)` y prefiere `y`, y todos prefieren `z` a `x`, ninguna relación que cumpla «no desperdiciar» y ambas esferas deja una opción sin superar en `[x, y, z]`.
- **Con 4 opciones (esferas disjuntas):** si Ana decide `(x, y)` y prefiere `x`, Bruno decide `(z, w)` y prefiere `z`, todos prefieren `y` a `z` y todos prefieren `w` a `x`, ninguna relación así deja una opción sin superar en `[x, y, z, w]`.
- **En `Bool × Bool`:** el perfil entrometido consta de órdenes estrictos racionales para ambos, y ninguna relación que respete las esferas privadas (N3) y «no desperdiciar» deja alguna opción sin superar (`MejorConocido`, de la [v0.32](estudio_v32.md)).

[Choque de libertad y Pareto](../lean/Estudio_v35/Choque.lean)

**Lectura.** El choque no proviene de ninguna irracionalidad individual ni de falta de medida común. Como resumió List a propósito de Sen (1970): «There exists no preference aggregation rule satisfying universal domain, acyclicity of social preferences, the weak Pareto principle, and minimal liberalism». En el modelo de `Bool × Bool`, `(false, false)` es superado por `(true, false)` en la esfera de Ana, `(true, false)` es superado por `(true, true)` en la esfera de Bruno, y `(true, true)` es superado por `(false, false)` por «no desperdiciar». Para el estudio significa que N3 (leída como orden sobre estados completos) y «no desperdiciar» no pueden exigirse a la vez para cualquier perfil de preferencias sin producir ciclos.

## 3. Tolerancia: cuándo caben juntas

**Modelo.** Una persona es tolerante (`Tolerante`) en su esfera si su preferencia entre dos estados depende únicamente de su propia coordenada, sin valorar lo que el otro haga en la suya. Se construye la relación mínima `mejorMinimo`, que reúne únicamente «no desperdiciar» y las esferas privadas de Ana y Bruno sobre cualquier producto `A × B`.

**Resultado.**

- Si Ana es tolerante con una opción propia óptima `a0`, y Bruno tiene una mejor respuesta `b0` cuando Ana elige `a0` —aunque Bruno sea completamente entrometido—, entonces en `mejorMinimo` (que cumple «no desperdiciar» y las esferas de ambos) el estado `(a0, b0)` queda sin superar, es óptimo de Pareto y es equilibrio de Nash.
- En particular, cuando ambos son tolerantes con óptimos propios `a0` y `b0`, `(a0, b0)` cumple todas esas propiedades a la vez.

[Tolerancia](../lean/Estudio_v35/Tolerancia.lean)

**Lectura.** El choque de Sen no exige que nadie sea entrometido en general: exige que **al menos dos personas** se entrometan a la vez. Basta que una sola persona valore sólo lo suyo (sin querer imponer al otro qué elegir en su esfera) para que N3 y «no desperdiciar» sean plenamente compatibles y coincidan con el equilibrio de decisiones libres.

## 4. El juego de derechos y el pacto libre (N4)

**Modelo.** Siguiendo la crítica de Nozick (1974) y de Gaertner, Pattanaik y Suzumura (1992), en lugar de exigir un orden social único que respete a la vez las esferas privadas y «no desperdiciar», las esferas de N3 se leen como restricciones laterales y decisiones independientes: cada uno elige su propia coordenada en `Bool × Bool`. Un estado es equilibrio de Nash (`Equilibrio`) si nadie mejora cambiando sólo su propia coordenada.

**Resultado.**

- En el perfil entrometido, `(true, true)` es el **único** equilibrio de Nash: leer N3 como juego de decisiones libres elimina el ciclo, pero el resultado desperdicia, porque ambos prefieren estrictamente `(false, false)`.
- Un pacto voluntario (N4) hacia `(false, false)` mejora estrictamente a ambos respecto al equilibrio sin pacto y es óptimo de Pareto: recupera «no desperdiciar» sin imponer nada a nadie.
- Sin embargo, `(false, false)` **no** es equilibrio de Nash: tanto Ana como Bruno salen ganando si rompen el pacto mientras el otro cumple (`(true, false)` es mejor para Ana y `(false, true)` es mejor para Bruno).

[Juego y pacto](../lean/Estudio_v35/Acuerdo.lean)

**Lectura.** Este resultado muestra el lugar estructural de las tres normas en el estudio:

- Si se aplica N3 sola como restricción lateral —en las palabras de Nozick citadas por Wenar, «Individuals have rights, and there are things no person or group may do to them (without violating their rights)»—, desaparece el ciclo de Sen, pero las partes quedan atrapadas en un resultado peor para ambas (`(true, true)`).
- La **N4 (consentimiento válido)** permite salir de ese desperdicio sin violar N3: cada cual consiente libremente renunciar a su opción privada a cambio de que el otro haga lo mismo, llegando a `(false, false)`.
- Pero esa salida no se sostiene sola: como en los granjeros de Hume de la [v0.24](estudio_v24.md), el pacto sólo alcanza el resultado mejor si es vinculante o cuenta con confianza. Sin compromiso exigible, cada parte tiene incentivo para incumplir y el juego vuelve al desperdicio.

## 5. El choque interno de la propia N3 sin usar «no desperdiciar»

**Modelo.** Se ensaya el perfil condicional enfrentado de Allan Gibbard (1974) sobre `Bool × Bool`: Ana quiere coincidir con Bruno (`(true, true) > (false, false) > (true, false) > (false, true)`) y Bruno quiere diferenciarse de Ana (`(false, true) > (true, false) > (false, false) > (true, true)`). Se define además la separabilidad (`Separable`): cada persona tiene una opción propia dominante que nunca es superada al cambiar sólo su propia coordenada, haga lo que haga el otro.

**Resultado.**

- El perfil condicional consta de órdenes estrictos racionales para Ana y Bruno.
- **Sin usar «no desperdiciar»**, respetar sólo las esferas privadas de ambos (N3) ya forma un ciclo sobre los cuatro estados y no deja ninguna opción sin superar.
- Leído como juego de derechos independientes, **no existe ningún equilibrio de Nash puro**: en los cuatro estados alguien quiere cambiar su decisión.
- Los cuatro estados son óptimos de Pareto: desde ninguno existe un pacto (N4) que mejore estrictamente a ambos.
- Por el contrario, siempre que las preferencias son separables (como en el perfil entrometido anterior), el juego de derechos tiene un equilibrio de Nash puro.

[Choque sin Pareto](../lean/Estudio_v35/Inestable.lean)

**Lectura.** Renunciar a «no desperdiciar» no basta para salvar a N3 de todo ciclo. Cuando lo que una persona prefiere en su propia esfera cambia de signo según lo que haga el otro, las dos esferas privadas chocan entre sí por sí solas. El contraste entre los módulos 2 a 5 fija tres regímenes exactos:

| Preferencias | N3 + «no desperdiciar» sin ciclos | Juego libre de N3 con equilibrio | Pacto libre (N4) mejora a ambos |
|---|---|---|---|
| Al menos uno tolerante | Sí | Sí (y no desperdicia) | No hace falta |
| Separables, ambos entrometidos | No (Sen) | Sí, pero desperdicia | Sí, pero inestable sin vínculo |
| Condicionales enfrentadas | No (Gibbard, sin Pareto) | No (sin equilibrio puro) | No (todos son óptimos de Pareto) |

## 6. Enumeraciones

`pruebas_v35.py` recorre exhaustivamente los perfiles finitos con la biblioteca estándar de Python. [Enumeraciones](pruebas_v35.py)

- **Tres opciones (Sen).** De los 36 perfiles de órdenes estrictos entre dos personas cuyas esferas comparten una opción, en 2 chocan N3 y «no desperdiciar» sin dejar ninguna opción sin superar.
- **Cuatro opciones (`Bool × Bool`).** De los 576 perfiles completos de órdenes estrictos:
  - 476 dejan al menos una opción sin superar bajo N3 y «no desperdiciar»;
  - 28 presentan un choque puro de Sen (el juego de N3 tiene equilibrio, pero desperdicia): en los 28 existe un pacto óptimo de Pareto que mejora a ambos, y en los 28 ese pacto es inestable si puede romperse sin vínculo;
  - 72 presentan un choque interno de N3 sin usar Pareto (Gibbard: sin equilibrio puro), y en 8 de ellos los cuatro estados son óptimos de Pareto.
  - En los 144 perfiles separables, el juego de N3 siempre tiene un único equilibrio.
- **Tolerancia.** En los 48 perfiles donde Ana es tolerante y Bruno tiene cualquiera de los 24 órdenes estrictos (incluso entrometidos), y en los 4 perfiles donde ambos son tolerantes, siempre existe una opción sin superar bajo N3 y «no desperdiciar» que es a la vez óptimo de Pareto y equilibrio de Nash (0 choques).

## 7. Qué cambia en el estudio

**Relación entre N3, N4 y «no desperdiciar».** La v0.35 demuestra que las piezas internas del estudio tienen tensiones precisas y muestra cómo se coordinan:

1. **N3 no puede formularse como un orden social completo junto con «no desperdiciar» para preferencias arbitrarias.** Si se exige aciclicidad en dominio universal, hay que restringir las preferencias (al menos uno tolerante) o abandonar esa formulación.
2. **Leer N3 como esfera de decisión libre (restricción lateral) más N4 (pacto vinculante)** concilia autonomía y eficiencia en todos los perfiles separables entrometidos (los 28 choques puros de Sen en `Bool × Bool`), pero vuelve indispensable la exigibilidad de los acuerdos o la confianza ([v0.24](estudio_v24.md)).
3. **Los perfiles condicionales enfrentados (Gibbard) marcan un límite de N3 sola:** cuando las preferencias sobre la propia esfera dependen de forma opuesta de la ajena, ni la lectura en forma de juego tiene equilibrio puro ni un pacto puede mejorar a ambos. Hace falta entonces aceptar turnos, decisiones simultáneas sin equilibrio puro o procedimientos externos.

**Lo que queda abierto.** Quedan abiertos cómo extender el análisis a decisiones colectivas con tres o más personas sin unanimidad (voto por mayoría y teorema de Arrow) y la distinción formal entre daño, intención, error previsible y responsabilidad.

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.34](estudio_v34.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Leer la esfera personal de N3 como decisividad sobre pares de estados completos (`Decisivo`) | Elección de representación, de Sen (1970) | [v0.35](../lean/Estudio_v35/Choque.lean) | Junto con «no desperdiciar» y preferencias entrometidas produce ciclos. Leerla como juego de decisiones independientes evita el ciclo con preferencias separables a costa de desperdiciar. [`choque_libertad_y_pareto`](../lean/Estudio_v35/Choque.lean), [`juego_y_pacto`](../lean/Estudio_v35/Acuerdo.lean) |
| Tolerancia de al menos una parte: sus preferencias dependen sólo de su propia esfera (`Tolerante`) | Restricción de dominio | [v0.35](../lean/Estudio_v35/Tolerancia.lean) | Con ella, N3 y «no desperdiciar» son siempre compatibles; sin ella (entrometimiento mutuo), surge el choque de Sen. [`tolerancia_concilia`](../lean/Estudio_v35/Tolerancia.lean) |
| Acuerdos vinculantes sobre derechos privados (N4 sobre esferas de N3) | Premisa normativa, de N4 y v0.24 | [v0.35](../lean/Estudio_v35/Acuerdo.lean) | Permite pasar del equilibrio desperdiciado al óptimo de Pareto sin violar N3. Sin carácter vinculante o confianza, ambas partes ganan rompiendo el acuerdo. [`juego_y_pacto`](../lean/Estudio_v35/Acuerdo.lean) |
| Separabilidad de preferencias en la propia esfera (`Separable`) | Restricción de dominio | [v0.35](../lean/Estudio_v35/Inestable.lean) | Garantiza equilibrio puro en el juego de derechos. Al retirarla (preferencias condicionales enfrentadas), N3 cicla por sí sola sin usar Pareto y ningún pacto mejora a ambos. [`choque_sin_pareto`](../lean/Estudio_v35/Inestable.lean) |

## 9. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Choque entre libertad propia y «no desperdiciar» (v0.35) | Sen (1970), según List (2022) | Formaliza la imposibilidad del liberal paretiano para 3 opciones, 4 opciones y `Bool × Bool` con órdenes estrictos racionales, vinculándola directamente con N3 y la regla de no desperdiciar de la v0.22. |
| Tolerancia de una sola persona (v0.35) | Blau (1975) y Sen (1983), según List (2022) | Prueba en un marco general `A × B` que basta que una sola persona sea tolerante para eliminar el choque y hacer coincidir N3, Pareto y el equilibrio de Nash. |
| Juego de derechos y pacto (v0.35) | Nozick (1974), según Wenar (2025); Gaertner, Pattanaik y Suzumura (1992), según List (2022) | Muestra que leer los derechos como juego de restricciones laterales elimina el ciclo de Sen a costa de desperdiciar, y que N4 recupera la eficiencia sólo si el acuerdo es vinculante (enlazando con la v0.24). |
| Choque sin usar Pareto (v0.35) | Gibbard (1974) | Confirma en Lean que, con preferencias condicionales enfrentadas, las esferas de N3 forman un ciclo sin invocar Pareto, carecen de equilibrio puro y no admiten mejora paretiana por pacto. |

## 10. Balance

La v0.35 somete a prueba la compatibilidad interna entre tres pilares del estudio: N3, «no desperdiciar» y N4. Muestra que el comportamiento conjunto depende de tres regímenes de preferencias:

- con al menos una persona tolerante, N3 y «no desperdiciar» coinciden sin fricción;
- con preferencias separables y entrometimiento mutuo, chocan como orden social (Sen), el juego libre desperdicia (Nozick) y sólo un pacto vinculante (N4) reconcilia libertad y eficiencia;
- con preferencias condicionales enfrentadas, N3 falla por sí sola sin usar «no desperdiciar» (Gibbard), sin equilibrio puro ni pacto que mejore a ambos.

## Fuentes

- Gaertner, W., Pattanaik, P. K. y Suzumura, K. (1992). «Individual Rights Revisited». *Economica* 59: 161–177. Citado según List.
- Gibbard, A. (1974). «A Pareto-Consistent Libertarian Claim». *Journal of Economic Theory* 7 (4): 388–410.
- List, C. (2022). «Social Choice Theory». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 14 de octubre de 2022. [Entrada](https://plato.stanford.edu/entries/social-choice/)
- Nozick, R. (1974). *Anarchy, State, and Utopia*. Nueva York: Basic Books. Citado según Wenar.
- Sen, A. (1970). «The Impossibility of a Paretian Liberal». *Journal of Political Economy* 78 (1): 152–157. Citado según List.
- Wenar, L. (2025). «Rights». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 7 de junio de 2025. [Entrada](https://plato.stanford.edu/entries/rights/)
