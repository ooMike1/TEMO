# Estudio v0.5 — Auditoría lógica de la moral reflexiva

6 de diciembre de 2026 · Complemento de la versión 0.4

## Resumen

La v0.5 distingue autonomía constitutiva de la voluntad, autonomía de ejecución, legitimidad jurídica, conocimiento moral, integración reflexiva, motivación y elección. Añade un orden parcial de bienes y una elección sujeta a restricciones de justicia. No reemplaza ni demuestra el núcleo normativo N1–N5 de la v0.4.

**Estado de verificación:** 18 enunciados con demostraciones propuestas en Lean 4; 23 comprobaciones finitas en Python ejecutadas con éxito. No hay compilador Lean en el entorno y la descarga de GitHub falló por resolución DNS. Las pruebas Lean no se presentan como certificadas. Python enumera modelos acotados, no verifica el código Lean ni prueba que las premisas filosóficas sean verdaderas.

## 1. Definiciones y decisiones de modelado

- Conciencia experiencial: capacidad de experimentar. La autopercepción es una capacidad reflexiva adicional; no se presupone que todo sujeto sintiente la posea.
- Voluntad activa: deseo unido a una capacidad de autodirección. Esta definición excluye la voluntad sin autonomía volitiva, pero no demuestra que esa sea la única definición admisible. No exige libre albedrío metafísico, independencia causal, poder material ni un derecho jurídico.
- Conocimiento moral factivo: conocer que una acción es mala implica que es mala. Esta condición no demuestra la existencia de verdades morales ni que cualquier juicio subjetivo sea conocimiento.
- Integración reflexiva: incorporar una verdad moral y, si corresponde, la propia autoría al conocimiento de sí. Distinguir la verdad integrada, el juicio de valor sobre uno mismo, el malestar afectivo y la modificación de las preferencias.
- Bien multidimensional: continuidad de la experiencia, bienestar, autonomía e integridad. Se utilizan escalas ordinales naturales por dimensión para ilustrar un orden parcial, sin suma interpersonal ni pesos universales.
- Justicia: restricción candidata sobre medios legítimos. No se identifica con la mera reducción del sufrimiento.

## 2. Resultados y dependencias

| Resultado | Tipo de resultado | Dependencia o límite |
|---|---|---|
| Voluntad implica autodirección | Definicional | Definición activa de voluntad |
| Voluntad sin ejecución ni derecho | Contramodelo | Capacidad y legitimidad se mantienen separadas |
| Anticipar el mal sin vivirlo | Consistencia de modelo | No prueba conocimiento a priori de toda moral |
| Conocer el mal y la autoría fija ambos hechos | Lógico | Factividad |
| Integrar el mal no implica sentirlo ni rechazarlo | Contramodelo | No incluye una teoría completa de racionalidad reflexiva |
| Dominancia irreflexiva y transitiva | Matemático | Orden componente a componente |
| No escoger una alternativa dominada conocida | Condicional | Principio de dominancia y alternativa factible |
| Compensación material/moral | Contramodelo | Dominancia no determina el orden de bienes en conflicto |
| Coherencia práctica excluye una elección mala | Condicional | Puente: toda elección mala tiene una alternativa factible juzgada mejor |
| Óptimo legítimo y factible | Definicional | Justicia como restricción previa |
| Conjunto admisible vacío no tiene óptimo | Lógico | No resuelve tragedias sin alternativa legítima |
| Óptimo con daño residual | Contramodelo | Mal inevitable no equivale a elección dominada |
| Necesidad no fija permiso | Independencia en el modelo | Norma de no sometimiento requiere fundamento |
| Adversidad no fija razón normativa | Independencia en el modelo | Sigue abierto el puente normativo N1 |

Los 18 enunciados de Lean detallan estas familias, algunos como propiedades auxiliares. Las 23 comprobaciones de Python incluyen enumeraciones de 81 perfiles de bienes, 531.441 ternas por prueba de transitividad, 256 configuraciones reflexivas y 144 configuraciones de factibilidad, justicia y pérdida. El registro exacto está en `resultados_v05.txt`.

## 3. El contramodelo central

Dos opciones factibles:

| Opción | Continuidad | Bienestar material/experiencial | Autonomía | Integridad moral |
|---|---:|---:|---:|---:|
| A: conservar la integridad | 1 | 1 | 1 | 2 |
| B: beneficio a costa de la integridad | 1 | 3 | 1 | 0 |

Los números son ilustrativos, no mediciones. Ninguna opción domina a la otra. Una voluntad que maximiza el bienestar material puede elegir B sin violar el principio de dominancia. Este agente no es necesariamente plenamente racional en el sentido fuerte del estudio: el contramodelo demuestra que **dominancia y conocimiento no bastan** para excluirlo. No demuestra que la racionalidad reflexiva fuerte y la inmoralidad sean compatibles.

La cuestión filosófica es si existe una razón no circular por la que una ganancia material obtenida injustamente no pueda compensar la pérdida de integridad. La autopercepción verídica garantiza reconocer la autoría del acto, no garantiza un sentimiento de culpa ni una prioridad práctica determinada. Debe distinguirse el conocimiento objetivo incorporado de su valoración subjetiva.

## 4. Teorema condicional de la motivación moral

Sea F(a) la factibilidad, J(b,a) el juicio de que b es estrictamente preferible en la evaluación racional completa, M(a) que a es una elección moralmente mala. Sea c la elección.

C — Coherencia práctica: no existe b tal que F(b) y J(b,c).

P — Puente normativo: si M(c), existe b tal que F(b) y J(b,c).

De C y P se sigue que no M(c), por contradicción. El fichero Lean separa ambas premisas. P no es una verdad demostrada; expresa la exigencia de conectar la evaluación moral con la preferencia racional total. C excluye elegir una opción reconocida como estrictamente inferior, no implica por sí sola el deseo efectivo de toda opción buena ni resuelve empates. No presupone omnipotencia ni un mundo perfecto.

Una vía de investigación: demostrar primero que una injusticia evitable constituye un deterioro objetivo del ser reflexivo; después, que ese deterioro hace inferior la elección global cuando se dispone de una alternativa legítima. No asumir el segundo paso a partir del primero. El criterio de mal menor debe aplicarse a las posibilidades efectivas y a la información disponible; la corrección objetiva y la responsabilidad subjetiva pueden diferir.

## 5. Restricciones materiales y justicia

Sea F el conjunto de acciones factibles y J el de acciones legítimas. Se busca una elección en F ∩ J. Si se proporciona una función de pérdida ordinal escalar, la minimización se efectúa únicamente allí. La función es una simplificación local; la teoría no ha justificado una escala universal que compare autonomía, sufrimiento e integridad.

- Si hay una opción legítima con menor mal, una opción ilegítima con menor pérdida agregada no entra automáticamente en la comparación.
- Si todas las opciones legítimas tienen coste positivo, la elección óptima puede seguir produciendo mal existencial y un coste reflexivo. No es automáticamente falta de integridad.
- Si F ∩ J es vacío, el criterio no da una solución. No se deduce permiso para imponer; tampoco se deduce una respuesta a todos los dilemas trágicos. Debe estudiarse la diferencia entre causar daño, impedir una agresión, omitir auxilio, asumir un coste propio y coaccionar a un tercero.
- La necesidad de A no basta por sí sola para fundamentar un derecho contra B. Esta es una norma candidata independiente de la capacidad material.

## 6. Qué se mantiene abierto

1. **Fundamento normativo:** ¿la adversidad fenomenológica es ya una razón para evitar el sufrimiento, o hace falta un principio adicional? Probarlo sin definir adversidad como obligación.
2. **Integridad:** ¿por qué la pérdida moral no puede ser compensada por una ganancia injusta? Investigar el orden de razones y el carácter constitutivo de la integridad; no introducir la conclusión como definición de racionalidad.
3. **Imparcialidad:** la simetría formal admite criterios relativos al agente. Se requiere justificar cuándo las diferencias son moralmente relevantes.
4. **Justicia:** justificar el derecho a la autonomía a partir de la capacidad de autodirección y la igualdad, no confundir propiedad constitutiva con derecho natural.
5. **Autopercepción:** distinguir el conocimiento de la propia condición moral de su valencia afectiva y sus consecuencias motivacionales; explicar la integración del conocimiento inferido sin exigir experiencia directa del mal.

## 7. Reproducción

Desde el directorio que contiene los archivos:

```sh
python3 pruebas_v05.py
lean --version
lean Estudio_v04.lean
lean Estudio_v05.lean
```

Lean 4 debe estar instalado. Los módulos sólo importan `Std`; no necesitan Mathlib. Las órdenes `#print axioms` incluidas permiten inspeccionar dependencias una vez ejecutado el compilador. No se han introducido declaraciones `axiom` ni pruebas admitidas `sorry`. Se conserva la v0.4 para comparación. La versión concreta del compilador no se ha fijado porque no se ha podido probar ninguna.

## Conclusión

El estudio puede progresar sin postular una moral perfecta como parte de la definición de racionalidad. Lo que se ha aislado es un principio de conexión entre la verdad moral integrada en la autoconciencia y la evaluación racional completa de las opciones. Si puede justificarse independientemente, la tesis central ganará fuerza; si no, habrá que conservarlo como premisa explícita y revisable. La verificación finita apoya la consistencia de las distinciones modeladas, no certifica toda la teoría filosófica.
