# Auditoría filosófica y formal · Estudio v0.38

El 12 de diciembre de 2026 se ejecutó `./verificar.sh` en el proyecto con Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.37 se conservan. Se compilaron con Lake las treinta y tres bibliotecas (`Estudio_v06` a `Estudio_v38`) y la entrada común `lean/Estudio.lean`, se comprobaron `Estudio_v04.lean` y `Estudio_v05.lean`, y los treinta y cinco programas Python terminaron sin error (76 órdenes, 0 errores). [Registro de la verificación](resultados_v38.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 4 teoremas nuevos, con lo que el total alcanza exactamente **500**. Ninguno depende de ningún axioma lógico: `alcance_de_la_reparacion`, `culpa_y_reparacion`, `medio_y_colateral` y `responsabilidad_en_cadena`.

`Reparacion` importa `Estudio_v34.Poder` (`DeberImplicaPoder`, `Composible` y `jerarquia_del_poder`). `Previsibilidad`, `Intencion` y `Cadena` son completamente autocontenidos. Ningún módulo nuevo importa Mathlib.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `alcance_de_la_reparacion`, modelos en (1), (3) y (5) y teoremas en (2), (4) y (5) | `Dano` con `material`, `moral` e `irreparable`; `reparadoMoral` exigiendo pago y reconocimiento; `costePorIngreso`; `cumpleAnteMuerte` con `devolverVida` imposible y `mitigar` posible | Sin incluir `moral`, daños con humillación empatan con daños puramente materiales. Sin exigir `reconoce = true`, el dinero solo bastaría para reparar cualquier daño moral. Medir daños corporales por ingresos de mercado rompe la igualdad ante sufrimientos equivalentes (N2). Con precio finito `M` para la muerte, `(M + 1) * d > M` para todo `d > 0`. Con `DeberImplicaPoder`, no cabe exigir devolver la vida, pero sí mitigar. Python: en 48 de 256 comparaciones empatan en coste material y difieren en daño moral (y en 11 se invierte el orden); 60 de 75 casos por ingresos asignan distinto valor al mismo daño corporal. |
| `culpa_y_reparacion`, teoremas en (1), (2) y (4) y modelo en (3) | `Episodio` con `previsible` y `dano`; `DependeDeControl` y `MideDanoEfectivo`; `culpa`, `reparacion` y `reprocheAgravado` | Retirar cualquiera de las dos exigencias permite una medida única; exigir ambas a una sola función lleva a contradicción (suerte moral). Desdoblarlas en `culpa` y `reparacion` satisface ambas y permite que la previsibilidad agrave el reproche a igualdad de daño positivo. Python: de 256 funciones sobre 8 episodios, 16 cumplen control, 1 mide el daño efectivo y 0 cumplen ambos; en los 30 pares ordenados de previsibilidad con daño positivo, el reproche crece estrictamente. |
| `medio_y_colateral`, teoremas en (1) y (4) y modelos en (2) y (3) | `PlanCausal` con contrafactual `finSinDano`, `hayAlternativa` y magnitudes `valorFin` y `gravedadDano`; `EsMedio`, `EsColateral` y `AdmisibleDobleEfecto` | Sin el contrafactual `finSinDano`, no se separa medio de efecto colateral. Sin exigir ausencia de alternativa ni proporcionalidad, un daño colateral evitable o desproporcionado quedaría permitido. Aun cumpliendo doble efecto, el daño objetivo a la víctima sigue existiendo (`dano = true`). Python: de 144 planes causales, 18 usan el daño como medio (0 admisibles) y 18 son colaterales (12 prohibidos por evitables o desproporcionados y 6 admisibles con daño real). |
| `responsabilidad_en_cadena`, modelos en (1) y (2) y teoremas en (3) y (4) | `Transmision` con `causaNecesaria`, `abusoPrevisible`, `abusaB` y `libreB`; `soloCausa`, `cortePorTercero`, `responsabilidadPrevisible` y `respondeB` | Sin previsibilidad (`soloCausa`), se culpa al transmisor prudente; con ruptura total por tercero libre (`cortePorTercero`), se absuelve al cómplice que prevé el abuso. Con `responsabilidadPrevisible`, ambos se corrigen y responsabilizar a A nunca libera a B cuando B actúa libremente. Python: sobre 16 escenarios de transmisión, confirma la separación exacta entre las tres reglas y la responsabilidad compartida. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Son inmediatas o cortas:
    - la segunda parte de `alcance_de_la_reparacion` (consecuencia directa de exigir `reconoce = true`);
    - la primera y cuarta partes de `medio_y_colateral`;
    - la tercera y cuarta partes de `responsabilidad_en_cadena`.

    Lo sustantivo está en: (a) la prueba aritmética general de que ningún precio finito impide que daños leves superen a una muerte y la conciliación de la muerte irreparable con `DeberImplicaPoder`; (b) la prueba de imposibilidad de unir el principio de control con el daño efectivo en una sola medida (paradoja de la suerte moral) y su resolución desdoblando culpa y reparación; (c) el contraste contrafactual entre medio y efecto colateral con sus límites de necesidad y proporcionalidad; y (d) el contraste de las tres reglas de responsabilidad en cadena ante un tercero libre.
2. **Representación.** La suma `material + moral` en `Reparacion.lean` y la comparación `gravedadDano ≤ valorFin` en `Intencion.lean` son modelos finitos simples para exhibir la ceguera al daño moral y la necesidad de proporcionalidad; el estudio mantiene en su marco general que el daño moral no tiene precio único de mercado y que la proporcionalidad sin medida común sigue siendo un problema abierto.
3. **Premisas.** La v0.38 mantiene intacto el núcleo lógico de la v0.33–v0.34 y formaliza las distinciones prácticas pendientes desde la v0.4 y la v0.20, integrando la propuesta de reparación material y moral con sus límites explícitos.
4. **Lecturas de los autores.** El principio de control y la paradoja de la suerte moral (Williams 1976; Nagel 1979) se citan según la entrada «Moral Luck» de Dana K. Nelkin en la *Stanford Encyclopedia of Philosophy* (revisión del 20 de enero de 2025). La doctrina del doble efecto se cita según «Doctrine of Double Effect» de Alison McIntyre en la SEP (revisión del 17 de julio de 2023). La discusión sobre intervención de un tercero libre y previsibilidad (Hart y Honoré 1959, 1985) se cita según «Causation in the Law» de Michael Moore en la SEP (revisión del 4 de febrero de 2024).
5. **Versiones anteriores.** Reutiliza `DeberImplicaPoder`, `Composible` y `jerarquia_del_poder` de la v0.34, y se conecta con la reparación de la v0.12–v0.13, el coste tendiente a infinito de la v0.15, los precios de mercado de la v0.17 y el problema abierto de transmisión de doble uso de la v0.20.
6. **Registro.** La sección 8 del estudio añade 4 supuestos al registro acumulado (v0.9 a v0.37), todos enlazados a resultados formales.
7. **Enumeraciones.** Python recorrió:
    - 256 comparaciones de daños materiales y morales, 75 casos de coste por ingresos y 4 morales ante la muerte irreparable;
    - 256 funciones sobre 8 episodios de suerte moral y 30 pares ordenados de agravación por previsibilidad;
    - 144 planes causales de medio frente a efecto colateral;
    - 16 escenarios de transmisión en cadena ante un tercero.

    Son comprobaciones finitas independientes y no sustituyen a las pruebas de Lean.
8. **Citas.** Todas las citas literales del estudio se cotejaron en las entradas citadas de la *Stanford Encyclopedia of Philosophy*.
