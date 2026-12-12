# Estudio v0.17 · ¿Qué hace justo un intercambio: el consentimiento, el precio o el juego limpio?

¿Es injusto que varios vendedores pacten un precio sin usar la fuerza ni el engaño? **Si el único criterio es el consentimiento, no. Para condenarlo hay que admitir que un pacto puede ser injusto aunque cada uno de sus actos, hecho por separado, sea lícito.** Cuatro criterios lo admiten, y cada uno tiene un coste exacto. Exigir que nadie ajeno quede peor condena también la competencia. El precio justo condena también al vendedor único y, si se mide por el precio que daría la competencia, impide inventar lo que cuesta inventar. El juego limpio sólo condena lo que prohíbe una regla común, y con la regla de un gremio condena a quien baja el precio. El último condena pactar un precio fuera del margen del mercado y recoge la forma final de unas tesis propuestas durante la revisión. Es el único de los cinco que condena los cárteles sin condenar la competencia, al vendedor único ni al inventor. Su coste es que condena igual a un sindicato ante empresas que compiten y que necesita tratar la competencia como un bien común. [Demostraciones en Lean](../lean/Estudio_v17.lean)

La [v0.16](estudio_v16.md) se conserva íntegra. Esta versión precisa la cláusula de la N4 según la cual un acuerdo debe respetar a terceros.

## 1. El problema

La [v0.6](estudio_v06.md) propuso como N4: «La autoridad contractual requiere información, competencia, aceptación libre y rechazo efectivo. El acuerdo tiene un ámbito y debe respetar a terceros.» El registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) leyó la última cláusula como compatibilidad con los derechos de terceros. La v0.6 mostró además que dos personas pueden coordinarse en un equilibrio que ninguna quiere abandonar y que un tercero veta. [Equilibrio con veto](../lean/Estudio_v06/Juegos.lean) No dijo cuándo tiene un tercero ese veto.

Un cártel plantea la cuestión con precisión. Varios vendedores pactan no vender por debajo de un precio. No usan la fuerza ni el engaño, y los compradores no son parte del pacto. Durante la revisión se propusieron cuatro tesis para condenarlo:

1. reduce el acceso a un bien que existe para satisfacer una necesidad;
2. exigir un precio distinto del de mercado es injusto;
3. los vendedores pueden haberse comprometido de forma tácita a servir a un precio;
4. el cártel se aprovecha de un mercado que creó la sociedad para anular la competencia que le permitió crecer.

## 2. Dos premisas que permiten el cártel

*Abstención*: cada vendedor puede negarse a vender por debajo de un precio. Se apoya en la N3: sustituir la dirección de otra vida por fines ajenos requiere un fundamento independiente, y el beneficio del conjunto no basta.

*Composición*: si cada parte de un pacto es lícita por separado y el pacto respeta a terceros, el pacto es lícito.

Si respetar a terceros es no violar sus derechos, el cártel sin fuerza cumple las dos premisas. Cada vendedor podría negarse por su cuenta, y el pacto no fuerza ni engaña a nadie. Por tanto, es lícito. El mismo razonamiento vale para un sindicato.

**Resultado.** De los cinco criterios de la sección 3, sólo el consentimiento cumple la composición. Los otros cuatro condenan algún pacto cuyas partes son lícitas por separado: cada miembro, solo, no mueve el precio ni perjudica a nadie. [Los casos](../lean/Estudio_v17/Pacto.lean)

**Lectura.** Quien condena el cártel sin fuerza tiene que situar la falta en el pacto, no en lo que hace cada vendedor. Es lo que dice la cuarta tesis: el cártel no perjudica por lo que hace cada uno, sino por lo que hacen juntos.

## 3. Cinco criterios y nueve casos

**Modelo.** Cada caso es un acto descrito por cinco rasgos: si es un pacto, si saca el precio del margen del mercado, si lo prohíbe una regla común, si usa fuerza, engaño o privilegio o rompe una garantía, y si deja peor que antes a alguien ajeno. Los rasgos de cada caso son una elección de representación. Los cinco criterios condenan la fuerza, el engaño, el privilegio y la garantía rota, y se distinguen por lo que añaden:

- *consentimiento*: nada más;
- *no dañar*: lo que deja peor a alguien ajeno;
- *precio justo*: lo que saca el precio del margen del mercado;
- *juego limpio*: lo que prohíbe una regla común que los demás cumplen, a quien aceptó sus beneficios;
- *pacto fuera del margen*: el pacto que saca el precio del margen.

| Caso | Consentimiento | No dañar | Precio justo | Juego limpio | Pacto fuera del margen |
|---|---|---|---|---|---|
| Entra un competidor y el precio baja | · | ✗ | · | · | · |
| El único bar de un pueblo sube el precio | · | ✗ | ✗ | · | · |
| Cártel sin regla que lo prohíba | · | ✗ | ✗ | · | ✗ |
| Cártel donde una regla común prohíbe pactar precios | · | ✗ | ✗ | ✗ | ✗ |
| Un miembro de un gremio baja el precio que el gremio prohíbe bajar | · | ✗ | · | ✗ | · |
| Sindicato ante empresas que compiten | · | ✗ | ✗ | · | ✗ |
| Sindicato que lleva el salario al margen ante un único empleador | · | ✗ | · | · | · |
| Quien inventa un medicamento, y es el único que sabe hacerlo, cobra más de lo que cuesta fabricarlo | · | · | ✗ | · | · |
| Un pacto sube un precio que los vendedores habían garantizado | ✗ | ✗ | ✗ | ✗ | ✗ |

✗: injusto. ·: lícito.

**Resultado.** Lean comprueba la tabla. Comprueba además que sólo el pacto fuera del margen distingue el cártel sin regla del bar único. Sólo el precio justo y el pacto fuera del margen condenan los dos cárteles sin condenar al competidor, y de los dos, sólo el segundo deja libres al bar único y al inventor. Ningún criterio que sólo mire estos rasgos distingue el sindicato ante empresas que compiten del cártel sin regla. [Los casos](../lean/Estudio_v17/Pacto.lean)

## 4. El acceso

**Resultado.** Supongamos que la oferta crece con el precio y la demanda baja, y que se vende lo menor de las dos. Ningún precio vende más que el del cruce, y por encima del cruce subir el precio nunca vende más. [El cruce](../lean/Estudio_v17/Mercado.lean)

**Lectura.** La primera tesis acierta en el precio: el de mercado es el que más compradores atiende. Pero el acceso no distingue quién sube el precio.

**Resultado.** Un cártel perfecto reparte entre sus miembros lo que se vende al precio pactado. A cada precio, su beneficio conjunto es el de un vendedor único con el mismo coste, así que les convienen los mismos precios. [El cártel imita al vendedor único](../lean/Estudio_v17/Mercado.lean)

**Lectura.** Por sus efectos, un cártel perfecto y un vendedor único son iguales: el mismo precio y las mismas ventas. Todo criterio que sólo mire el precio y las ventas los juzga igual. Por eso la primera tesis condena también al único bar del pueblo cuando sube el precio.

**Resultado.** Inventar cuesta una cantidad fija y fabricar, una cantidad por unidad. Sólo se inventa si el margen a ese precio cubre el coste de inventar. Entonces ningún precio que no pase del coste de fabricar permite inventar, y cualquier precio que cubra el coste de inventar da más acceso que todos ellos. [El precio que impide inventar](../lean/Estudio_v17/Mercado.lean)

**Lectura.** El acceso juzgado cuando el bien ya existe y el juzgado antes de inventarlo dan veredictos opuestos. En un ejemplo de Python, la demanda es 10 menos el precio, fabricar cuesta 2 e inventar, 12. Permiten inventar los precios de 4 a 8, y el de más acceso es 4, con 6 ventas. A precio 2 se venderían 8 si el medicamento existiera, pero nadie lo inventaría.

## 5. El precio justo

Luis de Molina, de la Escuela de Salamanca, sostuvo que «cuando en alguna región o lugar se suele vender un bien, de forma general, por un determinado precio, sin que en ello exista fraude, monopolio ni otras astucias o trampas, ese precio debe tenerse por medida y regla para juzgar el justo precio de dicho bien en esa región o lugar». Examinó el caso de los comerciantes que pactan no vender por debajo de un precio, o no comprar por encima, y concluyó: «si la actuación de los comerciantes fuera causa de que las personas particulares compren por encima del justo precio riguroso que, en caso contrario, existiría, o de que vendan por debajo del precio justo ínfimo, no hay duda de que estarían obligados a restituir, por lo menos, hasta alcanzar el límite del justo precio». El precio justo tiene así un margen entre un mínimo y un máximo.

Alan Wertheimer sostiene que un trato voluntario y ventajoso para ambos puede explotar a una de las partes. Mide el precio equitativo por el que tendría el bien en un mercado competitivo imaginario, sin información desigual ni presión indebida. Advierte que ese precio puede no ser el justo considerado todo, aunque bien puede ser uno que no explota.

**Lectura.** La segunda tesis es el precio justo. En la tabla condena los dos cárteles y no al competidor. Condena también al bar único, al inventor y al sindicato ante empresas que compiten, y aprueba el sindicato que lleva el salario al margen ante un único empleador. Como el de Molina, vale en los dos sentidos: condena también a los compradores que pactan pagar por debajo del margen. Su medida es un contrafáctico, lo que se pagaría con competencia, y donde no la hay alguien tiene que estimarlo. Si la medida es el precio de un mercado con competencia y el bien cuesta inventarlo, ningún precio justo permite inventar. Molina medía por la estimación común de cada lugar, y para un bien nuevo esa estimación aún no se ha formado.

## 6. El juego limpio

H. L. A. Hart propuso que, cuando varios llevan adelante una empresa común según reglas y limitan así su libertad, quienes se sometieron a ellas tienen derecho a que se sometan igual quienes se beneficiaron. John Rawls llamó deber de juego limpio a la obligación resultante. Robert Nozick objetó que el principio permitiría a otros obligarnos con sólo concedernos un beneficio. A. John Simmons distinguió entre recibir un beneficio y aceptarlo: recibirlo no basta para obligar.

**Resultado.** Sea alguien que aceptó los beneficios de una empresa común cuya regla cumplen los demás. Para esa persona, el juego limpio prohíbe exactamente lo que prohíbe la regla. A quien sólo recibió los beneficios no le prohíbe nada. Con una ley que prohíbe pactar precios condena el cártel, y con la regla de un gremio que prohíbe bajarlos condena a quien baja el precio. [El juego limpio depende de la regla](../lean/Estudio_v17/Pacto.lean)

**Lectura.** La cuarta tesis es un argumento de juego limpio, y la objeción de Nozick no la alcanza: quien crece compitiendo ha aceptado los beneficios del mercado. Pero el juego limpio no dice qué reglas debe tener un mercado. Protege la competencia si la regla la protege, y el cártel si la regla es la del gremio. Sin una ley expresa, la regla sería tácita. La v0.8 fijó cuándo el silencio acredita la aceptación: cuando cada uno habría objetado de no aceptar. Para eso hace falta saber que callar cuenta, un plazo conocido, medios para objetar y que objetar no se castigue. [Silencio y aceptación](../lean/Estudio_v08/Silencio.lean) Quien entra en un mercado sin que nadie le diga que entrar le obliga a no pactar no cumple la primera condición.

## 7. El compromiso tácito

Thomas Scanlon formula un principio de fidelidad que, en lo esencial, dice así. Supongamos que alguien lleva a otro, voluntaria e intencionadamente, a esperar que hará algo, que sabe que el otro quiere esa seguridad y que actúa con el fin de dársela. Entonces, salvo una justificación especial, debe hacerlo, a menos que el otro consienta lo contrario.

**Lectura.** La tercera tesis cabe en el consentimiento. Vender durante años a un precio no basta para comprometerse a mantenerlo, porque falta el fin de dar esa seguridad. Si bastara, cualquier subida sería una promesa rota, también la que se debe a que fabricar cuesta más. Por la v0.8, que nadie avise de que el precio puede cambiar sólo acredita un compromiso si cada vendedor habría avisado de no comprometerse. [Silencio y aceptación](../lean/Estudio_v08/Silencio.lean) Cuando hay garantía, los cinco criterios condenan el pacto que la rompe, también el consentimiento.

## 8. El pacto fuera del margen

**Lectura.** Las tesis segunda y cuarta juntas dan el quinto criterio: es injusto pactar un precio fuera del margen del mercado. Recoge los juicios expresados en la revisión. Condena los cárteles, y por igual el de diamantes y el de insulina, porque no mira la necesidad, y no condena la competencia. Además, deja libres al bar único y al inventor. Tiene tres costes.

- Condena igual al sindicato ante empresas que compiten, porque con estos rasgos ningún criterio lo distingue del cártel sin regla. Distinguirlos exige otro rasgo, como que se venda el propio trabajo o el poder de la otra parte. [Los casos](../lean/Estudio_v17/Pacto.lean)
- Necesita el margen del mercado, que es un contrafáctico.
- Necesita explicar por qué un pacto es injusto cuando el mismo resultado, alcanzado por un vendedor único, no lo es. El juego limpio lo explica si la competencia es una empresa común con una regla que la protege. La v0.8 ofrece una imagen: cercar el único manantial suprime las alternativas de los demás, y la condición de Locke exige dejar suficiente e igual de bueno. [Silencio, acuerdo tácito y adquisición](estudio_v08.md#5-silencio-acuerdo-tácito-y-adquisición) El cártel suprime las ofertas que habría dado la competencia. Pero, sin una ley expresa, la regla tácita sólo obliga en las condiciones de la v0.8.

## 9. Enumeraciones

Python comprueba el cruce en los 43.190 pares de oferta y demanda con seis precios que tienen cruce, de 44.100. Comprueba el cártel en 23.310 repartos entre dos miembros y el invento en 10.560 modelos, en 6.106 de los cuales algún precio permite inventar. Con demanda 10 menos el precio y coste 2, el cártel y el vendedor único fijan 6 y venden 4; con competencia, el precio baja a 2 y se venden 8. Si entra un competidor, el vendedor que ya estaba pasa de ganar 16 a ganar 0. Python recalcula también la tabla de casos con código propio. [Enumeración independiente](pruebas_v17.py)

## 10. Qué cambia en el estudio

**La N4.** Su cláusula sobre terceros admite al menos cinco lecturas, y cada una tiene ahora su coste. El estudio conserva la de la v0.9: respetar a terceros es no violar sus derechos. Con ella, un cártel sin fuerza, engaño, privilegio ni garantía rota es lícito, aunque perjudique a los compradores. Las otras cuatro se mantienen como hipótesis alternativas.

**No dañar.** Condena la entrada de un competidor, porque perjudica al vendedor que ya estaba. Borra la distinción entre dañar y violar un derecho, que el estudio sostiene. Se conserva como lectura examinada.

**Lo que queda abierto.** Si la competencia es un bien común cuya regla obliga sin una ley expresa, qué distingue al sindicato del cártel y si la solidaridad de la v0.6 da una razón añadida cuando el bien es vital, como la insulina.

## 11. Supuestos nuevos

El registro de la [v0.9](estudio_v09.md#7-registro-de-supuestos) y las filas de la [v0.10](estudio_v10.md#9-supuestos-nuevos), la [v0.11](estudio_v11.md#7-supuestos-nuevos), la [v0.12](estudio_v12.md#8-supuestos-nuevos), la [v0.13](estudio_v13.md#7-supuestos-nuevos), la [v0.14](estudio_v14.md#8-supuestos-nuevos), la [v0.15](estudio_v15.md#7-supuestos-nuevos) y la [v0.16](estudio_v16.md#8-supuestos-nuevos) siguen vigentes. Se añaden estas filas.

| Supuesto | Clase | Origen | Al retirarlo o variarlo |
|---|---|---|---|
| Composición: si cada parte de un pacto es lícita por separado y el pacto respeta a terceros, el pacto es lícito | Premisa normativa examinada | [v0.17](../lean/Estudio_v17/Pacto.lean) | Sólo el consentimiento la cumple. Los otros cuatro criterios condenan algún pacto cuyas partes son lícitas. [`los_casos`](../lean/Estudio_v17/Pacto.lean) |
| Respetar a terceros: no dañarlos, no sacar el precio del margen, cumplir la regla común o no pactar fuera del margen | Hipótesis alternativas a la lectura de la v0.9 | [v0.17](../lean/Estudio_v17/Pacto.lean) | Cada lectura condena el cártel sin fuerza y paga un coste distinto: la competencia, el vendedor único y el inventor, el gremio o el sindicato. [`los_casos`](../lean/Estudio_v17/Pacto.lean) |
| Rasgos de los nueve casos | Elección de representación | [v0.17](../lean/Estudio_v17/Pacto.lean) | Otros rasgos cambian los veredictos, no lo que mira cada criterio. Con estos, el sindicato ante empresas que compiten y el cártel sin regla no se distinguen. [`los_casos`](../lean/Estudio_v17/Pacto.lean) |
| Oferta creciente, demanda decreciente; se vende lo menor de las dos | Elección de representación | [v0.17](../lean/Estudio_v17/Mercado.lean) | El cruce es el precio que más vende. [`el_cruce_maximiza_las_ventas`](../lean/Estudio_v17/Mercado.lean) |
| Cártel perfecto: sus miembros se reparten todo lo que se vende al precio pactado | Supuesto descriptivo idealizado | [v0.17](../lean/Estudio_v17/Mercado.lean) | Le convienen los mismos precios que a un vendedor único. Si no se repartiera toda la demanda, el beneficio conjunto podría ser menor. [`el_cartel_imita_al_vendedor_unico`](../lean/Estudio_v17/Mercado.lean) |
| El precio justo se mide por el de un mercado con competencia | Hipótesis alternativa (Molina, Wertheimer) | [v0.17](../lean/Estudio_v17/Mercado.lean) | Si el bien cuesta inventarlo, ningún precio que no pase del coste de fabricar permite inventar. [`el_precio_que_impide_inventar`](../lean/Estudio_v17/Mercado.lean) |
| Juego limpio: obliga a quien aceptó los beneficios de una empresa común cuya regla cumplen los demás | Hipótesis alternativa (Hart, Rawls, Simmons) | [v0.17](../lean/Estudio_v17/Pacto.lean) | Prohíbe exactamente lo que prohíbe la regla, sea la ley o la del gremio. [`el_juego_limpio_depende_de_la_regla`](../lean/Estudio_v17/Pacto.lean) |
| Un compromiso exige el fin de dar seguridad, y uno tácito, que el silencio sea fiable | Premisa normativa propuesta (Scanlon; v0.8) | [v0.17](estudio_v17.md) | Sin esas condiciones, vender a un precio no compromete a mantenerlo. [`cuando_el_silencio_acredita_acuerdo`](../lean/Estudio_v08/Silencio.lean) |

## 12. Interlocutores

| Resultado del estudio | Interlocutor | Relación |
|---|---|---|
| Dos premisas que permiten el cártel (v0.17) | Smith 1776 | Smith escribió que la gente del mismo oficio rara vez se reúne sin acabar conspirando contra el público o maquinando subir los precios. Añadió que ninguna ley que pudiera aplicarse y fuera compatible con la libertad y la justicia podría impedir esas reuniones. Separa la condena moral del permiso para impedir por la fuerza, como la Estudio. |
| El precio justo (v0.17) | Molina; Wertheimer 1996 | Molina mide el precio justo por la estimación común sin fraude ni monopolio y obliga a restituir a quienes, pactando, hacen pagar más de su máximo. Wertheimer lo mide por un mercado competitivo imaginario. La v0.17 muestra que esa medida condena también al vendedor único y, aplicada a lo que cuesta inventar, impide inventarlo. |
| El juego limpio depende de la regla (v0.17) | Hart 1955; Rawls 1964; Nozick 1974; Simmons 1979 | La distinción de Simmons responde a Nozick en el caso del cártel, porque sus miembros aceptaron los beneficios. Pero el principio prohíbe exactamente lo que prohíbe la regla, y protege igual la competencia que el gremio. |
| El compromiso tácito (v0.17) | Scanlon 1998 | El principio de fidelidad exige el fin de dar seguridad, y vender a un precio no lo acredita. Con la v0.8, el silencio sólo cuenta si cada uno habría avisado de no comprometerse. |

## 13. Balance

La aportación principal es localizar la falta de un cártel sin fuerza. No está en lo que hace cada vendedor, sino en el pacto. Por eso el consentimiento, que juzga el pacto por sus partes, no lo condena. Cada criterio que lo condena paga un precio distinto: condenar la competencia, condenar al vendedor único y al inventor, o depender de una regla que también puede proteger a un gremio. Pactar fuera del margen recoge las tesis de la revisión sin esos tres costes, pero condena igual al sindicato y necesita que la competencia sea un bien común.

Siguen abiertos si la competencia es un bien común cuya regla obliga sin ley, qué distingue al sindicato del cártel y los puntos pendientes de las versiones anteriores.

## Fuentes

- Hart, H. L. A. (1955). «Are There Any Natural Rights?». *The Philosophical Review* 64: 175–191.
- Molina, L. de (2021). *La teoría del justo precio*. New Direction y Fundación Civismo. Disputas 345 y 348 de *De iustitia et iure*, publicado desde 1593. [PDF de la edición](https://newdirection.online/2018-publications-pdf/ND-LaTeoriaDelJustoPrecio.pdf)
- Nozick, R. (1974). *Anarchy, State, and Utopia*. Nueva York: Basic Books.
- Rawls, J. (1964). «Legal Obligation and the Duty of Fair Play». En S. Hook (ed.), *Law and Philosophy*. Nueva York: New York University Press, 3–18.
- Scanlon, T. M. (1998). *What We Owe to Each Other*. Cambridge (Massachusetts): Harvard University Press, 304.
- Simmons, A. J. (1979). *Moral Principles and Political Obligations*. Princeton: Princeton University Press, 129.
- Smith, A. (1776). *An Inquiry into the Nature and Causes of the Wealth of Nations*. Libro I, cap. 10, parte 2. [Texto en Project Gutenberg](https://www.gutenberg.org/ebooks/3300)
- Wertheimer, A. (1996). *Exploitation*. Princeton: Princeton University Press, 232.
- *Stanford Encyclopedia of Philosophy*: [«Exploitation»](https://plato.stanford.edu/entries/exploitation/), [«Political Obligation»](https://plato.stanford.edu/entries/political-obligation/) y [«Promises»](https://plato.stanford.edu/entries/promises/).
