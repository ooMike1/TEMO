# TEMO v0.41 · Vínculos cercanos frente a imparcialidad

¿Contradice la imparcialidad (N2) cuidar primero de tu hijo, pareja o amigo antes que de un desconocido? ¿Dónde acaba el cariño legítimo y empieza el favoritismo injusto? **La respuesta está en cuatro líneas claras sobre la frontera entre lo objetivo y lo subjetivo. Primero, el anonimato no exige borrar los vínculos (imparcialidad estricta de primer nivel): la regla «cada persona cuida especialmente de los suyos» es completamente anónima bajo cualquier cambio de nombres (imparcialidad de segundo nivel, Barry 1995; Hooker 2013), a diferencia del privilegio por nombre propio. Segundo, lo decisivo es separar esferas: favorecer a un cercano con tiempo y recursos propios sin dañar a terceros es legítimo, mientras hacerlo desde un cargo o fondo común perjudica a terceros con más mérito y rompe la reciprocidad (nepotismo), lo que exige recusación (enlazando con [v0.40](TEMO_Tratado_v40.md)). Tercero, incluso en la esfera privada rige un muro negativo absoluto: ningún vínculo autoriza a dañar a un tercero inocente (N3); ante la ayuda a terceros en urgencia extrema (objeción distributiva de Scheffler), preservar los vínculos sin abandonar la urgencia exige fijar un umbral, que pertenece a la zona de propuesta (como en la [v0.22](TEMO_Tratado_v22.md)). Cuarto, los deberes especiales legítimos nacen de la aceptación libre o de la dependencia creada por el propio acto ([v0.24](TEMO_Tratado_v24.md)–[v0.25](TEMO_Tratado_v25.md)), nunca de una mera etiqueta de grupo impuesta ni de complicidades que dañen a terceros.** [Demostraciones en Lean](../lean/TEMO_v41.lean)

La [v0.40](TEMO_Tratado_v40.md) se conserva íntegra.

## 1. El problema

La [v0.36](TEMO_Tratado_v36.md) mostró que el amor selectivo hacia una persona fija rompe el anonimato y puede perjudicar a terceros, mientras que el amor universal empata en choques simétricos. Por su parte, la [v0.40](TEMO_Tratado_v40.md) exigió estricta igualdad ante la norma para cualquier árbitro o autoridad común. Quedaba pendiente el choque más cotidiano de la frontera entre lo subjetivo y lo objetivo: si la moral exige imparcialidad, ¿resulta injusto priorizar a la propia familia o a los amigos? ¿Y qué separa exactamente ese cuidado legítimo del enchufe o el tribalismo?

## 2. Parcialidad relacional bajo reglas anónimas (dos niveles de imparcialidad)

**Modelo.** Sobre cualquier conjunto de personas `P` con una relación de vínculo cercano `vinc : P → P → Bool`, se comparan dos reglas: `reglaRelacional vinc a b := vinc a b` («cada cual cuida especialmente de quienes tienen vínculo cercano consigo») y `reglaNominal favorito _ b := (b == favorito)` («priorizar siempre a una persona fija por su nombre»). Se define además `ImparcialPrimerNivel` como exigir que cada agente trate igual a todas las personas sin distinguir vínculos. En un modelo concreto de 3 personas (`ana`, su hija `clara` y el desconocido `diego`) se aplica la permutación `trocaCD` que intercambia los nombres de `clara` y `diego`.

**Resultado.**

- **Anonimato general de segundo nivel:** para todo conjunto `P`, toda permutación de identidades `π` y todo renombramiento coherente del vínculo (`vinc' (π x) (π y) = vinc x y`), `reglaRelacional` da exactamente el mismo resultado tras cambiar los nombres.
- **Compatibilidad con el cuidado cercano:** en el modelo de 3 personas, `reglaRelacional` permite a Ana priorizar a Clara frente a Diego (`true` frente a `false`), rompiendo el empate de la [v0.36](TEMO_Tratado_v36.md) sin privilegios por nombre (niega `ImparcialPrimerNivel` sin violar el anonimato).
- **Fallo del privilegio nominal:** `reglaNominal` hacia Clara cambia de resultado al intercambiar los nombres de Clara y Diego, violando el anonimato.

[Dos niveles de imparcialidad](../lean/TEMO_v41/Niveles.lean)

**Lectura.** Como resume Troy Jollimore (2026), confundir toda imparcialidad con la imparcialidad estricta de primer nivel —en la que nadie puede preferir nunca a los suyos— distorsiona la vida corriente. Brian Barry (1995, p. 23, citado en Jollimore 2026) advierte que el imparcialismo estricto «is, in effect, to extend to the whole of conduct the requirements of impartiality that on the common-sense view are restricted to judges and bureaucrats acting in their official capacities». Brad Hooker (2013, p. 721, citado en Jollimore 2026) precisa que una regla se aplica imparcialmente incluso cuando legitima parcialidad —por ejemplo, cuidar de los propios hijos— siempre que las distinciones sigan la regla común y no el capricho ni el nombre propio.

## 3. Esfera privada frente a cargo común: cuidado personal frente a nepotismo

**Modelo.** Un caso de selección (`CasoSeleccion`) ocurre en una de dos esferas (`Esfera.privada` —tiempo y recursos propios— o `Esfera.comun` —cargo público, árbitro o fondo compartido de la [v0.39](TEMO_Tratado_v39.md)–[v0.40](TEMO_Tratado_v40.md)—), frente a un cercano con mérito `mCercano` y un ajeno con mérito `mAjeno`. `RespetaEsfera` exige en cargo común que no se elija al cercano si tiene menos mérito que el ajeno; `HayNepotismo` recoge el perjuicio objetivo cuando en cargo común se elige al cercano con `mCercano < mAjeno`. Se define la regla de recusación (`puedeDecidirEnCargo esCercano := !esCercano`) y la selección imparcial por un árbitro sin vínculo (`seleccionImparcial`), enlazando con `regimenReciproco` de la [v0.40](TEMO_Tratado_v40.md).

**Resultado.**

- **Legitimidad en esfera privada:** para cualesquiera méritos `mC` y `mA`, priorizar al cercano con tiempo o recursos propios respeta la esfera privada y nunca es nepotismo.
- **Nepotismo en cargo común:** siempre que `mC < mA`, elegir al cercano desde un cargo común constituye nepotismo y viola `RespetaEsfera`.
- **Recusación e imparcialidad:** la regla de recusación aparta al árbitro con vínculo cercano (`false`) y habilita al independiente (`true`), cuya selección imparcial respeta siempre el cargo común y evita todo nepotismo.
- **Conexión con la reciprocidad ([v0.40](TEMO_Tratado_v40.md)):** bajo un régimen recíproco (`g < s`), el árbitro sometido a la misma norma tiene incentivo estricto a cumplir en vez de favorecer ilícitamente a los suyos.

[Esfera privada y nepotismo](../lean/TEMO_v41/Esferas.lean)

**Lectura.** Aquí cae la frontera práctica más nítida entre afecto legítimo y corrupción: lo que es admirable con tus propios medios y tu propio tiempo se vuelve injusto en cuanto administras poder o recursos comunes. Por eso la recusación ante conflictos de interés no es una desconfianza hacia el afecto, sino la extensión natural de «nadie es juez en su propia causa» ([v0.40](TEMO_Tratado_v40.md)) al círculo cercano.

## 4. Límites frente a terceros y la objeción distributiva

**Modelo.** Se modelan dos situaciones distintas dentro de la esfera privada:
1. Un acto privado (`ActoPrivado`) con beneficio `beneficioCercano` y daño a un tercero inocente `danoTercero`, evaluado bajo el muro negativo de N3 (`AdmisibleN3`: `danoTercero = 0`).
2. Un escenario de ayuda con recurso escaso (`EscenarioAyuda`) entre un cercano (nivel inicial `nivelC`, ganancia `ganC`) y un desconocido (`nivelA`, `ganA`), comparando tres reglas: `parcialidadAbsoluta`, `imparcialidadEstricta` y `parcialidadAcotada umbral` (que cede ante el desconocido si está por debajo de `umbral` y el cercano está a salvo).

**Resultado.**

- **Muro negativo absoluto (N3):** cuidar sin dañar (`danoTercero = 0`) es siempre admisible; todo acto con `danoTercero > 0` queda vetado, incluso cuando el beneficio para el cercano supera con creces el daño al tercero (`100` frente a `1`).
- **Fallo de la parcialidad absoluta:** preserva los vínculos en casos comparables, pero desatiende la urgencia extrema del desconocido (`nivelA = 0` frente a `nivelC = 5`).
- **Fallo de la imparcialidad maximizadora estricta:** atiende la urgencia extrema, pero borra toda preferencia hacia el cercano incluso en situaciones comparables sin urgencia.
- **Parcialidad acotada y su coste:** con umbral `2`, satisface ambas exigencias a la vez; pero fijar el umbral pertenece a la zona de propuesta, porque dos umbrales distintos (`1` frente a `3`) deciden al revés en un caso intermedio (`nivelA = 2`).

[Límites frente a terceros](../lean/TEMO_v41/Terceros.lean)

**Lectura.** El resultado separa dos planos que suelen mezclarse en la **objeción distributiva** de Samuel Scheffler (1994, 1997, citada en Jeske 2026). Frente al daño directo no hay negociación posible: los deberes especiales suman cuidado hacia los cercanos, nunca restan el deber de no dañar a terceros (N3). En cambio, al repartir ayuda positiva con medios limitados entre los propios y desconocidos más necesitados, la tensión es real y reproduce exactamente la estructura del niño en el estanque frente a la granada de la [v0.22](TEMO_Tratado_v22.md): hace falta un umbral de urgencia que la lógica sola no calcula.

## 5. Origen de los vínculos: aceptación, dependencia creada y pertenencia impuesta

**Modelo.** Un perfil de vínculo (`PerfilVinculo`) registra cuatro rasgos: si fue libremente aceptado (`aceptado`), si el propio agente creó la dependencia o vulnerabilidad (`dependenciaCreada`), si descansa sólo en una etiqueta grupal no elegida (`soloEtiqueta`) y si exige dañar a terceros inocentes (`danaTerceros`). Se comparan tres criterios: `porEtiqueta`, `soloAcuerdo` (voluntarismo estricto) y `vinculoLegitimo` (`(aceptado || dependenciaCreada) && !danaTerceros`).

**Resultado.**

- **Exceso de la pertenencia impuesta:** `porEtiqueta` impone deberes especiales por mera etiqueta grupal sin aceptación ni dependencia creada, y además avala complicidades que dañan a terceros.
- **Insuficiencia del voluntarismo estricto:** `soloAcuerdo` rechaza las etiquetas impuestas, pero deja sin cubrir la dependencia creada por el propio agente sin contrato previo (`dependenciaSinContrato`).
- **Alcance del criterio mixto acotado por N3:** `vinculoLegitimo` rechaza toda supuesta obligación nacida sólo de etiqueta impuesta (`aceptado = false` y `dependenciaCreada = false`), reconoce tanto los vínculos aceptados como la dependencia creada, y jamás valida una lealtad que exija dañar a terceros inocentes (`danaTerceros = true`).

[Origen de los vínculos](../lean/TEMO_v41/Voluntad.lean)

**Lectura.** Este módulo responde a la **objeción voluntarista** de Scheffler (1994, citada en Jeske 2026) aprovechando dos piezas ya demostradas en la TEMO: los deberes aceptados ante otro ([v0.25](TEMO_Tratado_v25.md)) y la responsabilidad por dependencia generada ([v0.24](TEMO_Tratado_v24.md)). Así se explican sin tribalismo tanto la amistad y las promesas (aceptación libre) como la responsabilidad parental (dependencia creada), dejando fuera las lealtades impuestas por sangre, bando o facción —y bloqueando toda complicidad contra terceros.

## 6. Enumeraciones

`TEMO_pruebas_v41.py` repite y amplía los modelos por enumeración con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v41.py)

- **Dos niveles de imparcialidad.** Sobre `64` redes irreflexivas de vínculo × `6` permutaciones (`384` pruebas), la regla relacional es anónima en `384/384`, mientras sólo `1/64` cumplen imparcialidad estricta de primer nivel. El privilegio nominal fijo rompe el anonimato en `12/18` pares (favorito × permutación).
- **Esfera privada frente a cargo común.** En `36` pares de méritos (`0..5 × 0..5`), favorecer al cercano con recursos propios genera `0` casos de nepotismo, hacerlo en cargo común genera `15` casos de nepotismo, y aplicar recusación con selección imparcial respeta el cargo en `36/36` con `0` nepotismos.
- **Límites ante terceros.** De `36` actos privados, `6` no dañan a terceros y `30` quedan vetados por N3 (`15` incluso con mayor ganancia para el cercano). En `324` escenarios de ayuda, la parcialidad absoluta atiende `0/72` urgencias extremas ajenas, la imparcialidad estricta preserva vínculos en `0/12` casos comparables, y la parcialidad acotada (umbral `2`) cumple ambos (`72/72` y `12/12`), aunque cambiar el umbral de `1` a `3` invierte `72` casos.
- **Origen de los vínculos.** Sobre los `16` perfiles posibles, fundar deberes en etiquetas grupales aprueba `14` (incluidos `2` por mera etiqueta sin elección ni dependencia y `7` que dañan a terceros); el voluntarismo estricto aprueba `4` y deja fuera `2` casos de dependencia creada; el criterio de aceptación o dependencia creada sin dañar a terceros aprueba `6` (`0` por mera etiqueta y `0` dañinos).

## 7. Qué cambia en la TEMO

**Integración de los afectos particulares en el mapa objetivo/subjetivo.** La v0.41 completa el puente entre el amor de la [v0.36](TEMO_Tratado_v36.md) y la imparcialidad institucional de la [v0.40](TEMO_Tratado_v40.md):

- **Lado objetivo:** el anonimato de segundo nivel de las reglas relacionales frente al privilegio nominal, la separación entre esfera privada y cargo común (con deber de recusación ante conflicto de interés), el muro negativo absoluto contra dañar a terceros (N3) y el rechazo a obligaciones impuestas por mera etiqueta grupal.
- **Zona de solapamiento:** el origen de los vínculos legítimos en la aceptación libre o la dependencia creada ([v0.24](TEMO_Tratado_v24.md)–[v0.25](TEMO_Tratado_v25.md)), y el umbral de urgencia en la ayuda positiva frente a desconocidos necesitados.
- **Zona subjetiva:** a quién elegir querer, con quién trabar amistad y cómo priorizar el tiempo y los recursos propios dentro de los límites de no dañar y no capturar cargos comunes.

**Lo que queda abierto.** Siguen abiertos una prueba conjunta unificada que compruebe todas las piezas de la TEMO a la vez en un único modelo sin contradicciones ocultas, el límite de subsistencia y segunda oportunidad en el recobro futuro de deudas ([v0.39](TEMO_Tratado_v39.md)), cómo valorar la proporcionalidad de un daño colateral sin escala única ([v0.38](TEMO_Tratado_v38.md)) y cómo trazar la frontera práctica entre asunto local y efecto sobre terceros ([v0.37](TEMO_Tratado_v37.md)).

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.40](TEMO_Tratado_v40.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Distinción entre imparcialidad de segundo nivel (anonimato de la regla relacional) e imparcialidad estricta de primer nivel | Distinción conceptual, ante Barry y Hooker | [v0.41](../lean/TEMO_v41/Niveles.lean) | Exigir primer nivel borra el cuidado preferente a hijos o amigos; abandonar el segundo nivel deja pasar privilegios por nombre propio. [`parcialidad_bajo_anonimato`](../lean/TEMO_v41/Niveles.lean) |
| Separación entre esfera privada y cargo común, con deber de recusación ante conflicto de interés | Premisa normativa (N2, N3 y v0.40) | [v0.41](../lean/TEMO_v41/Esferas.lean) | Borrar la frontera entre esferas permite el nepotismo en cargos comunes o invade la esfera privada de cuidado personal. [`esfera_privada_y_nepotismo`](../lean/TEMO_v41/Esferas.lean) |
| Muro negativo de N3 frente a terceros y parcialidad acotada por umbral de urgencia en ayuda positiva | Premisa normativa (N3) y propuesta con umbral (v0.22, ante Scheffler) | [v0.41](../lean/TEMO_v41/Terceros.lean) | Sin muro negativo el afecto justificaría dañar a terceros; sin umbral la parcialidad absoluta abandona urgencias extremas, y el imparcialismo estricto borra todo vínculo cercano. [`limites_frente_a_terceros`](../lean/TEMO_v41/Terceros.lean) |
| Origen de deberes especiales en aceptación libre o dependencia creada, acotado por N3 (sin deberes por mera etiqueta grupal) | Premisa normativa (N3, N4, v0.24–v0.25, ante Scheffler) | [v0.41](../lean/TEMO_v41/Voluntad.lean) | Con etiquetas grupales se imponen lealtades no elegidas y complicidades dañinas; con voluntarismo estricto queda sin cubrir la dependencia creada sin contrato. [`origen_de_los_vinculos`](../lean/TEMO_v41/Voluntad.lean) |

## 9. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Parcialidad relacional bajo anonimato de segundo nivel (v0.41) | Barry (1995), Hooker (2013) y Jollimore (2026) | Formaliza la invarianza por permutaciones de las reglas relacionales frente al privilegio nominal y al imparcialismo estricto. |
| Esfera privada frente a cargo común y recusación (v0.41) | Barry (1995), Hooker (2013) y v0.40 | Traza la línea exacta entre cuidado personal legítimo y nepotismo, extendiendo «nadie juez en propia causa» mediante recusación. |
| Muro negativo (N3) y parcialidad acotada por umbral (v0.41) | Scheffler (1994, 1997), según Jeske (2026); v0.22 | Responde a la objeción distributiva separando daño directo (vetado siempre) de ayuda positiva (donde el umbral es propuesta explícita). |
| Aceptación libre y dependencia creada frente a etiqueta impuesta (v0.41) | Scheffler (1994), según Jeske (2026); v0.24 y v0.25 | Responde a la objeción voluntarista evitando tanto el tribalismo impuesto como el abandono de dependientes sin contrato. |

## 10. Balance

La v0.41 cierra la tensión cotidiana entre querer especialmente a los tuyos y ser justo con los demás: cuidar primero de quienes están ligados a ti por aceptación libre o dependencia creada es plenamente compatible con reglas anónimas dentro de tu esfera privada, siempre que respete tres muros objetivos: jamás dañar a un tercero inocente, jamás usar un cargo o fondo común para favorecerlos (recusación) y atender un suelo razonable ante urgencias extremas ajenas.

## Fuentes

- Barry, B. (1995). *Justice as Impartiality*. Oxford University Press. Citado según Jollimore.
- Hooker, B. (2013). «Egoism, Partiality, and Impartiality». En R. Crisp (ed.), *The Oxford Handbook of the History of Ethics*, pp. 719–728. Oxford University Press. Citado según Jollimore.
- Jeske, D. (2026 [2002]). «Special Obligations». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 18 de noviembre de 2026. [Entrada](https://plato.stanford.edu/entries/special-obligations/)
- Jollimore, T. (2026 [2002]). «Impartiality». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 17 de septiembre de 2026. [Entrada](https://plato.stanford.edu/entries/impartiality/)
- Scheffler, S. (1997). «Relationships and Responsibilities». *Philosophy & Public Affairs* 26: 189–209. Citado según Jeske.
