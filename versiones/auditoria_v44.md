# Auditoría filosófica y formal · Estudio v0.44

El 12 de diciembre de 2026 se ejecutó `./verificar.sh` en el proyecto con Lean 4.19.0, Lake 5.0.0 y elan 4.5.0. Mathlib sigue fijada al commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. Las fuentes de v0.4 a v0.43 se conservan. Se compilaron con Lake las treinta y nueve bibliotecas (`Estudio_v06` a `Estudio_v44`) y la entrada común `lean/Estudio.lean`, se comprobaron `Estudio_v04.lean` y `Estudio_v05.lean`, y los cuarenta y un programas Python terminaron sin error (88 órdenes, 0 errores). [Registro de la verificación](resultados_v44.txt)

## Inventario lógico

Se cotejó el nombre de cada teorema nuevo con la salida efectiva de `#print axioms`. Hay 4 teoremas públicos nuevos, con lo que el total alcanza exactamente **524**. Ninguno depende de ningún axioma lógico: `ventaja_del_calculo_con_precios`, `hecho_no_basta_sin_premisa`, `cegueras_del_precio_solo` y `limites_morales_del_mercado`.

`Calculo` es completamente autocontenido. `HechoYValor` importa `Estudio_v44.Calculo` y `Estudio_v28.Moral` (`Estudio28.Objetivo`). `CeguerasPrecio` importa `Estudio_v43.Interdependencia` y `Estudio_v43.NoCooperantes`. `FueraDeMercado` importa `Estudio_v44.Calculo`, `Estudio_v38.Reparacion`, `Estudio_v40.JuezPropio` y `Estudio_v41.Esferas`. Ningún módulo nuevo importa Mathlib.

Una hipótesis filosófica pasada como argumento de un teorema no aparece en la lista de axiomas. Por eso, antes de citar un resultado, hay que leer junto a su enunciado las condiciones de la tabla siguiente.

| Resultado y clase | Premisas o elecciones de representación | Qué muestra retirar o variar una condición |
|---|---|---|
| `ventaja_del_calculo_con_precios`, teoremas generales para cualesquiera `cBajo`, `cAlto` y `r : Recurso` | `Recurso`, `costeReal`, `eligeConPrecio`, `planCiego` y `costeTotalDosEstados` | Con escasez cambiante (`cBajo < cAlto`), las señales de precio nunca empeoran en ningún estado y ahorran estrictamente más que cualquier plan fijo; si se retira la variación de escasez (`cBajo = cAlto`), la ventaja desaparece por completo. Python: 90/90 victorias con escasez cambiante y 20/20 empates sin variación. |
| `hecho_no_basta_sin_premisa`, teoremas generales sobre `CriterioValor` y `Estudio28.Objetivo` | `PremisaNoDesperdiciar`, `criterioNeutral`, `criterioAntieficiencia` y `criterioNoDesperdiciar` | Retirar la premisa de valor explícita deja el hecho `dCon < dSin` compatible con la neutralidad (`criterioNeutral`) e incluso con una valoración opuesta (`criterioAntieficiencia`); añadir `PremisaNoDesperdiciar` (N1) hace que el mundo con cálculo sea objetivamente preferible entre todos los observadores que la comparten. Python: en 56 casos donde `dCon < dSin`, 0/56 neutral, 0/56 antieficiencia y 56/56 bajo N1. |
| `cegueras_del_precio_solo`, teoremas generales y modelos enlazados con `Estudio_v43` | `apruebaSoloPrecioPrivado`, `FinAgente`, `impactoDe`, `SujetoMercado` y `visibleEnDemandaMonetaria` | Sin internalizar el daño a terceros (`costeCobrado = 0`), el cálculo privado aprueba el colapso de bienes comunes (`u + 1`); mejorar el cálculo amplifica igual el abuso que el bienestar; y la demanda puramente monetaria deja invisible a quien siente sin dinero mientras atiende a un objeto inerte con pago. Python: 50/50 colapsos con coste externo 0, 28/28 amplificaciones en bienestar y abuso, 1/2 sintiente invisible y 1/2 objeto visible. |
| `limites_morales_del_mercado`, teoremas generales enlazados con `Estudio_v38`, `Estudio_v40`, `Estudio_v41` y `Calculo` | `TipoBien`, `permitePrecioDeMercado` y `ventaDeCargo` | Llevar el precio fuera de bienes sustituibles corrompe el cargo común cuando puja más quien tiene menos mérito (viola `Estudio41.RespetaEsfera`), rompe la reciprocidad legal si se compra impunidad (`Estudio40`), y choca con daño moral, igualdad ante lesiones y muerte irreparable (`Estudio38`); dentro de bienes sustituibles, el precio reduce el desperdicio. Python: 225/225 subastas con menor mérito rompen el cargo (0/1296 fallos en selección imparcial), 105/105 precios finitos por muerte superados y 0/66 pagos sin reconocimiento reparan daño moral. |

## Circularidad, redundancia y alcance

1. **Definiciones.** Son inmediatas o cortas:
    - la cuarta parte de `cegueras_del_precio_solo` sobre `sintienteSinDinero` y `objetoConPago` (evaluación directa de las definiciones);
    - la etiqueta `permitePrecioDeMercado` en la cuarta parte de `limites_morales_del_mercado`.

    Lo sustantivo está en: (a) el teorema aritmético general que separa escasez cambiante (`cBajo < cAlto`) de escasez constante (`cBajo = cAlto`) frente a todos los planes fijos; (b) la demostración formal de que el mismo hecho económico soporta criterios neutrales, opuestos y objetivos según la premisa valorativa añadida; (c) la conexión directa entre cálculo privado sin coste externo y el teorema de colapso de bienes comunes de la v0.43; y (d) la prueba formal de que subastar cargos comunes viola el mismo requisito estructural de imparcialidad que el nepotismo (v0.41), junto con los enlaces a v0.38 y v0.40.
2. **Representación.** El modelo económico abstrae la coordinación mediante precios en un intercambio de dos recursos sustituibles con señales veraces; no pretende formalizar precios distorsionados por monopolios, inflación o asimetría informativa (que debilitan aún más la señal y ya se rozan en la v0.17). Precisamente por conceder al precio su mejor caso en `Calculo.lean`, las tres cegueras de `CeguerasPrecio.lean` y los límites de `FueraDeMercado.lean` resultan estructurales y no meros fallos accidentales.
3. **Premisas.** La v0.44 no altera el núcleo lógico de la v0.33–v0.34 ni el modelo unificado de la v0.42; sitúa el cálculo económico y el dinero en su lugar exacto dentro de las tres zonas de la Estudio.
4. **Lecturas de los autores.** Mises (1949), Hayek (1945), Mongin (2006), Anderson (1993), Sandel (2012) y Satz (2010) se citan según «Markets» de Lisa Herzog (revisión sustantiva del 27 de agosto de 2025) y «Friedrich Hayek» de David Schmidtz y Peter Boettke (revisión sustantiva del 28 de febrero de 2025), ambos en la *Stanford Encyclopedia of Philosophy*.
5. **Versiones anteriores.** Reutiliza directamente `Estudio_v28.Moral`, `Estudio_v38.Reparacion`, `Estudio_v40.JuezPropio`, `Estudio_v41.Esferas`, `Estudio_v43.Interdependencia` y `Estudio_v43.NoCooperantes`, y dialoga con los cárteles de la v0.17, la instrumentalidad del saber de la v0.20 y la información local de la v0.37.
6. **Registro.** La sección 8 de la entrega añade 4 supuestos al registro acumulado (v0.9 a v0.43), todos enlazados a resultados formales.
7. **Enumeraciones.** Python recorrió:
    - 90 comparaciones con escasez cambiante y 20 casos con escasez constante;
    - 56 casos de hecho descriptivo frente a tres criterios valorativos;
    - 50 escenarios de externalidades con coste externo cero, 28 pares de mejora de escala y 4 perfiles de sintiencia y dinero;
    - 1296 escenarios de subasta de cargo común, 105 pares de precio finito por muerte y 66 pagos sin reconocimiento.

    Son comprobaciones finitas independientes y no sustituyen a las pruebas de Lean.
8. **Citas.** Todas las citas literales del texto se cotejaron en las entradas citadas de la *Stanford Encyclopedia of Philosophy*.
