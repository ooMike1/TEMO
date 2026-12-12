# TEMO v0.43 · Dependencia inicial, interdependencia y tradiciones no occidentales

Hasta la [v0.42](TEMO_Tratado_v42.md), casi todas las fuentes citadas en este proyecto eran europeas o anglosajonas, y muchos modelos partían de adultos autosuficientes que luego firman acuerdos (N3–N4). ¿Qué ocurre cuando se somete la TEMO a cuatro objeciones centrales de las tradiciones china, budista y africana? **Aparecen tres límites reales del enfoque puramente contractualista —y cuatro encajes precisos que amplían el estudio sin romper su núcleo. Primero, nadie nace firmando contratos: el intercambio simultáneo deja abandonados a niños pequeños y mayores vulnerables, mientras la obediencia jerárquica ciega avala órdenes que dañan a terceros; la reciprocidad diferida acotada por justicia sostiene a todas las generaciones sin exigir sometimiento ciego (Confucio, Mencio y ética comunitaria africana, Gyekye 2010). Segundo, restringir la protección a contratantes o cooperadores deja fuera a seres que sienten pero no pueden pactar ni cooperar (cerrando el hueco abierto desde la [v0.19](TEMO_Tratado_v19.md)); proteger por sintiencia (N1 y no dañar budista, Śāntideva / Goodman 2024) les da protección pasiva sin imponerles deberes imposibles ([v0.34](TEMO_Tratado_v34.md)). Tercero, en bienes compartidos interdependientes, una regla bilateral aislada es ciega a los daños por acumulación: ningún acto aislado colapsa el sistema, pero `u + 1` actos «inofensivos» lo derrumban, exigiendo cuotas sostenibles conjuntas. Cuarto, el debate de hace 2.500 años entre Mozi (cuidado inclusivo) y Mencio (cuidado gradual con raíz familiar) converge directamente con la [v0.41](TEMO_Tratado_v41.md): sólo el cuidado gradual acotado por justicia evita a la vez la agresión tribal, el borrado de la familia y el nepotismo en cargos comunes.** [Demostraciones en Lean](../lean/TEMO_v43.lean)

La [v0.42](TEMO_Tratado_v42.md) se conserva íntegra.

## 1. El problema

Un punto ciego reconocido de las entregas anteriores es su **sesgo de origen**: las fuentes provenían casi todas de Europa y el mundo anglosajón, donde la ética suele empezar imaginando adultos independientes que acuerdan reglas entre sí. Las tradiciones confuciana y mohista en China, la ética budista en India y Tíbet y la ética comunitaria africana parten de hechos distintos: **nacemos vulnerables y dependientes dentro de relaciones previas**, convivimos con **seres sintientes que no pueden firmar pactos**, formamos parte de **sistemas interdependientes** donde pequeños actos se acumulan, y el debate entre cuidado imparcial y cuidado familiar es milenario. Esta entrega pone a prueba la TEMO frente a esos cuatro desafíos.

## 2. Dependencia inicial y reciprocidad diferida entre generaciones

**Modelo.** Se modelan tres etapas vitales (`nino`, `adulto`, `mayor`) y situaciones generacionales (`SituacionGeneracional`) con `puedeDevolverHoy`, `cuidadoRecibidoAntes` y `exigeDanarTerceros`. Se comparan tres reglas: `intercambioSimultaneo` (sólo cuida si el otro puede devolver hoy), `obedienciaCiega` (atiende y obedece siempre a los mayores, incluso si exigen dañar a terceros) y `reciprocidadDiferida` (cuida a niños por dependencia inicial y corresponde a mayores que cuidaron antes, bloqueando cualquier exigencia que dañe a terceros inocentes).

**Resultado.**

- **Fallo del intercambio simultáneo:** abandona tanto al niño pequeño (`casoNino`) como al mayor que cuidó antes (`casoMayorJusto`), y no logra sostener ninguna generación.
- **Riesgo de la obediencia jerárquica ciega:** avala órdenes que exigen dañar a terceros inocentes (`casoOrdenInjusta`), en choque directo con N3.
- **Suficiencia de la reciprocidad diferida justa:** sostiene a **todas** las generaciones `k : Nat` (niños y mayores cuidados) y rechaza sin excepción cualquier exigencia que dañe a terceros inocentes (`exigeDanarTerceros = true`).

[Reciprocidad entre generaciones](../lean/TEMO_v43/Generaciones.lean)

**Lectura.** Como recoge Kwame Gyekye (2010) a partir del proverbio akan «The well-being of man depends on his fellow man (*onipa yieye firi onipa*)», la vida humana descansa en la interdependencia y en obligaciones recíprocas que no caben en un intercambio instantáneo entre adultos. Al mismo tiempo, separar la **gratitud recíproca diferida** de la **obediencia ciega** integra la crítica comunitaria sin sacrificar el límite de justicia frente a terceros (N3).

## 3. Quien siente pero no puede cooperar ni pactar

**Modelo.** Un ser (`Ser`) se describe por cuatro rasgos: `siente`, `puedePactar`, `puedeCooperar` y `puedeCumplirNormas`. Se comparan tres criterios de protección: `proteccionSoloPacto`, `proteccionSoloCooperacion` y `proteccionPorSintiencia` (`s.siente`). Además, enlazando con `TEMO_v34.DeberImplicaPoder`, se modela `cumpleSegunCapacidad` para los deberes morales.

**Resultado.**

- **Ceguera del pacto y la cooperación aislados:** tanto `proteccionSoloPacto` como `proteccionSoloCooperacion` dejan desprotegido a `sintienteNoCooperante` (un bebé, una persona con discapacidad severa o un animal sintiente).
- **Alcance de la sintiencia (N1 y no dañar):** `proteccionPorSintiencia` protege a todo ser que siente (`s.siente = true`), tanto a `agenteCooperante` como a `sintienteNoCooperante`, sin atribuir experiencia a `objetoInerte`.
- **Protección pasiva sin deberes imposibles ([v0.34](TEMO_Tratado_v34.md)):** bajo `DeberImplicaPoder`, ningún ser incapaz de cumplir normas (`puedeCumplirNormas = false`) tiene deberes morales, aunque conserve plena protección contra el daño evitable.

[Protección de no cooperantes](../lean/TEMO_v43/NoCooperantes.lean)

**Lectura.** Este módulo cierra el hueco abierto en la [v0.19](TEMO_Tratado_v19.md) («el valor de quien no puede cooperar»). Como recoge Charles Goodman (2024) citando el *Śikṣā-samuccaya* de Śāntideva, la ética budista dirige la compasión a detener «all the present and future pain and suffering of all sentient beings», sin exigir capacidad de contrato ni de cooperación mutua. A la vez, el modelo deja claro en la frontera objetivo/subjetivo que proteger a quien no puede devolver nada no sale del intercambio interesado ni de N4 sola: exige asumir expresamente N1 (consideración por el sufrimiento) o el cuidado universal práctico ([v0.36](TEMO_Tratado_v36.md)).

## 4. Daños colectivos por interdependencia

**Modelo.** Un recurso o sistema compartido soporta hasta un umbral finito de carga `u ≥ 1`, colapsando si `u < carga` (`colapsa u carga`). Cada persona puede realizar una acción pequeña de carga `1`. Se comparan `permiteReglaIndividual` (sólo prohíbe un acto si por sí solo causa colapso) y `EsCuotaSostenible u n q` (`n * q ≤ u`).

**Resultado.**

- **Ceguera del daño bilateral aislado:** para todo umbral `u ≥ 1`, un acto aislado de carga `1` nunca colapsa el sistema (`colapsa u 1 = false`), de modo que la regla individualista aprueba a cada persona por separado.
- **Colapso inevitable por acumulación:** para todo umbral `u ≥ 1`, si `u + 1` personas realizan ese mismo acto «inofensivo», el sistema colapsa (`colapsa u (u + 1) = true`), perjudicando a todos.
- **Necesidad y suficiencia del límite compartido:** toda cuota sostenible (`n * q ≤ u`) impide el colapso (`colapsa u (n * q) = false`).

[Daños por interdependencia](../lean/TEMO_v43/Interdependencia.lean)

**Lectura.** El resultado muestra un límite claro del modelo bilateral de daño de la [v0.38](TEMO_Tratado_v38.md) (un causante concreto frente a una víctima concreta): en sistemas interdependientes (acuíferos, pesca, contaminación, clima), cada gesto pequeño parece inocuo aislado pero la suma cruza un umbral irreversible. Frenarlo exige reglas de límite compartido en el suelo común de la [v0.37](TEMO_Tratado_v37.md).

## 5. El debate Mozi–Mencio y su síntesis con la v0.41

**Modelo.** Se enlaza directamente con `TEMO_v41.Terceros` y `TEMO_v41.Esferas` para contrastar tres posturas clásicas frente a tres pruebas simultáneas (`PasaTresPruebas`): bloquear la agresión contra terceros inocentes (`¬ admiteActo ⟨100, 1⟩`), atender una urgencia extrema ajena (`RespetaUrgencia`) y preservar el cuidado hacia la propia familia en casos comparables (`PreservaVinculos`). Se comparan `parcialidadTribal`, `cuidadoPlano` y `cuidadoGradualJusto` (`AdmisibleN3` + `parcialidadAcotada 2`).

**Resultado.**

- **Parcialidad tribal excluyente (crítica de Mozi):** preserva el favor al propio clan, pero aprueba dañar a terceros por ganancia del clan y desatiende urgencias extremas ajenas.
- **Cuidado plano sin gradación (crítica de Mencio):** evita dañar a terceros y atiende urgencias, pero borra la raíz familiar incluso en situaciones comparables.
- **Cuidado gradual acotado por justicia (síntesis Mozi–Mencio–v0.41):** supera las tres pruebas a la vez, y en los cargos comunes mantiene la selección imparcial por mérito sin nepotismo ([v0.41](TEMO_Tratado_v41.md)).

[Síntesis Mozi y Mencio](../lean/TEMO_v43/MoziYMencio.lean)

**Lectura.** Hace 2.500 años, Mozi defendió el cuidado inclusivo —«having as much concern for others' lives, families, and communities as for their own», resumido por Chris Fraser (2024)— y condenó tanto la agresión entre clanes como el favoritismo de origen en los cargos públicos. Mencio (*Mengzi* 3B9, citado en Van Norden 2024) replicó que borrar la diferencia con la propia familia («Mozi is 'impartial caring.' This is to not have a father») arranca la raíz real del cuidado. El resultado formal muestra que ambos apuntaban a defectos distintos y que el cuidado gradual acotado por N3, umbral de urgencia y mérito imparcial en cargos públicos responde a las dos críticas a la vez.

## 6. Enumeraciones

`TEMO_pruebas_v43.py` repite y amplía los modelos por enumeración con la biblioteca estándar de Python. [Enumeraciones](TEMO_pruebas_v43.py)

- **Generaciones.** De `24` situaciones vitales, el intercambio simultáneo protege `0/2` niños vulnerables y `0/1` mayores que cuidaron antes; la obediencia ciega avala `8/12` órdenes que dañan a terceros; la reciprocidad diferida protege `2/2` niños y `1/1` mayores con `0` órdenes dañinas.
- **Seres no cooperantes.** De `16` perfiles (`8` sintientes), proteger sólo a contratantes desprotege a `4/8` sintientes y sólo a cooperadores a `4/8` (`2/8` ni pactan ni cooperan). Proteger por sintiencia cubre `8/8` sintientes (`0/8` inertes), dando protección pasiva sin deberes morales a `4` incapaces de seguir normas.
- **Interdependencia colectiva.** En los `10` umbrales de capacidad (`1..10`), `1` acto aislado nunca provoca colapso (`10/10`) pero `u + 1` actos lo provocan siempre (`10/10`). En `120` pares (capacidad × grupo `1..12`), la extracción libre colapsa en `65`; de `600` planes con cuota, los `225` que respetan `n·q ≤ u` tienen `0` colapsos.
- **Debate Mozi–Mencio.** De `8` combinaciones sobre las tres pruebas (no agresión, urgencia extrema y raíz familiar), la parcialidad tribal falla `2`, el cuidado plano falla `1` y sólo el cuidado gradual acotado por justicia supera las `3` (`1/8`), manteniendo `0/36` nepotismos en cargos comunes.

## 7. Qué cambia en la TEMO

**Corrección sustantiva del sesgo individualista-contractual.** La v0.43 amplía el mapa de la TEMO en tres direcciones que el enfoque puramente contractual dejaba cortas:

- **Más allá del contrato simultáneo:** incorpora la dependencia inicial y la reciprocidad diferida entre generaciones (sin caer en obediencia ciega).
- **Cierre del hueco de la v0.19:** fija la protección pasiva de seres sintientes que no pueden pactar ni cooperar (fundada explícitamente en N1 y acotada por «deber implica poder»).
- **Más allá del daño bilateral de la v0.38:** muestra formalmente por qué los daños colectivos por acumulación en sistemas interdependientes requieren límites sostenibles compartidos.
- **Convergencia intercultural:** muestra que la solución de la [v0.41](TEMO_Tratado_v41.md) converge con el viejo debate chino entre Mozi y Mencio.

**Lo que queda abierto.** Siguen abiertos el límite de subsistencia y segunda oportunidad al recobrar deudas futuras de un culpable ([v0.39](TEMO_Tratado_v39.md)), cómo repartir de forma justa las cuotas sostenibles cuando los participantes tienen necesidades muy desiguales, cómo valorar la proporcionalidad de un daño colateral sin escala única ([v0.38](TEMO_Tratado_v38.md)) y cómo trazar la frontera práctica entre asunto local y efecto sobre terceros ([v0.37](TEMO_Tratado_v37.md)).

## 8. Supuestos nuevos

Siguen vigentes el registro de la [v0.9](TEMO_Tratado_v09.md#7-registro-de-supuestos) y las filas añadidas de la v0.10 a la [v0.41](TEMO_Tratado_v41.md#8-supuestos-nuevos). Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Reciprocidad diferida entre generaciones acotada por no dañar a terceros | Premisa normativa (N1, N3 y v0.24, ante Confucio y Gyekye) | [v0.43](../lean/TEMO_v43/Generaciones.lean) | Con intercambio simultáneo se abandona a niños y mayores vulnerables; con obediencia ciega se avalan órdenes dañinas contra terceros. [`reciprocidad_entre_generaciones`](../lean/TEMO_v43/Generaciones.lean) |
| Protección pasiva basada en sintiencia (sin exigir capacidad de pactar, cooperar ni cumplir normas) | Premisa normativa (N1 y v0.34, ante Śāntideva) | [v0.43](../lean/TEMO_v43/NoCooperantes.lean) | Restringir la protección a contratantes o cooperadores deja desprotegidos a seres sintientes vulnerables; exigir sintiencia cubre a todos sin imponer deberes a quien no puede cumplirlos. [`proteccion_de_no_cooperantes`](../lean/TEMO_v43/NoCooperantes.lean) |
| Límites sostenibles compartidos (`n * q ≤ u`) en bienes interdependientes con umbral de colapso | Condición estructural y de suelo común (v0.37) | [v0.43](../lean/TEMO_v43/Interdependencia.lean) | Con una regla puramente individual («prohibir sólo lo que colapsa por sí solo»), `u + 1` actos «inofensivos» derrumban siempre el sistema. [`danos_por_interdependencia`](../lean/TEMO_v43/Interdependencia.lean) |
| Cuidado gradual acotado por N3, umbral de urgencia y mérito imparcial en cargos comunes | Síntesis normativa (v0.41, ante Mozi y Mencio) | [v0.43](../lean/TEMO_v43/MoziYMencio.lean) | La parcialidad tribal falla ante terceros y urgencias (Mozi); el cuidado plano borra la raíz familiar (Mencio). [`sintesis_mozi_y_mencio`](../lean/TEMO_v43/MoziYMencio.lean) |

## 9. Interlocutores

| Resultado de la TEMO | Interlocutor | Relación |
|---|---|---|
| Dependencia inicial y reciprocidad diferida (v0.43) | Gyekye (2010) y tradición confuciana | Corrige el sesgo del contrato instantáneo entre adultos manteniendo el límite de N3 frente a la obediencia ciega. |
| Protección pasiva de sintientes no cooperantes (v0.43) | Śāntideva, según Goodman (2024); v0.19 y v0.34 | Cierra el hueco de la v0.19 combinando el alcance universal hacia todo ser sintiente con «deber implica poder». |
| Daños colectivos por acumulación (v0.43) | Interdependencia y bienes comunes; v0.37 y v0.38 | Muestra dónde falla el enfoque bilateral de daño aislado y enlaza la sostenibilidad con el suelo común. |
| Síntesis Mozi–Mencio (v0.43) | Mozi (según Fraser 2024) y Mencio (según Van Norden 2024); v0.41 | Conecta la separación de esferas y la parcialidad acotada de la v0.41 con el debate clásico chino sobre cuidado inclusivo frente a gradual. |

## 10. Balance

La v0.43 corrige el sesgo occidental e individualista más visible del estudio sometiéndolo a pruebas formales reales desde las tradiciones china, budista y africana: la vida humana arranca en la dependencia entre generaciones, los seres sintientes que no pueden cooperar requieren protección pasiva fundada en N1, los sistemas interdependientes exigen límites colectivos frente al daño por acumulación, y el cuidado gradual acotado por justicia concilia el antiguo debate entre Mozi y Mencio.

## Fuentes

- Fraser, C. (2024 [2002]). «Mohism». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 1 de septiembre de 2024. [Entrada](https://plato.stanford.edu/entries/mohism/)
- Goodman, C. (2024 [2010]). «Ethics in Indian and Tibetan Buddhism». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 1 de febrero de 2024. [Entrada](https://plato.stanford.edu/entries/ethics-indian-buddhism/)
- Gyekye, K. (2010). «African Ethics». *Stanford Encyclopedia of Philosophy*, publicado el 9 de septiembre de 2010. [Entrada](https://plato.stanford.edu/entries/african-ethics/)
- Van Norden, B. (2024 [2004]). «Mencius». *Stanford Encyclopedia of Philosophy*, revisión sustantiva del 27 de septiembre de 2024. [Entrada](https://plato.stanford.edu/entries/mencius/)
