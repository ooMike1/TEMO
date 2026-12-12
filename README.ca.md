# L'objectiu i el subjectiu en la moral · Estudi comprovable (TEMO)

**v0.44** · [Español](README.md) · **Català** · [English](README.en.md) · [中文](README.zh.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [日本語](README.ja.md)

Aquest projecte és un **estudi formal i comprovable de l'ètica**: mostra **quins principis es contradiuen sols**, **quines actuacions se sostenen un cop triades unes premisses clares** i **on cau la frontera —i on se solapen— l'objectiu i el subjectiu en la moral**. Avança per lliuraments revisables, amb cada demostració comprovada per ordinador en Lean 4 i cada model finit repassat cas per cas en Python. *(La sigla TEMO conserva el nom original del projecte, Teoria Existencial de la Moral Objectiva; els fitxers mantenen «Tratado» per continuïtat.)* La [síntesi](TEMO_Tratado.md) ho reuneix en detall i les [versions](versiones/README.md) guarden cada entrega (en castellà).

## Què examina la TEMO

El punt de partida és l'experiència conscient: poder sentir, viure sense patir debades, triar el propi rumb i conservar la integritat. Aquí no es redueixen totes les persones ni tots els béns a un sol nombre: que alguna cosa beneficiï la majoria, que algú ho necessiti o que en sàpiga més no li dona per si sol dret a manar sobre un altre.

Sobre aquesta base es proposen cinc normes revisables (N1 a N5):

- tenir en compte el sofriment i el benestar;
- tractar casos iguals sense privilegis per nom;
- no sotmetre ningú sense justificació independent;
- exigir acords lliures, informats i que respectin tercers;
- permetre la defensa limitada.

No es presenten com a veritats demostrades, sinó com a premisses a prova. La [v0.33](versiones/TEMO_Tratado_v33.md) i la [v0.34](versiones/TEMO_Tratado_v34.md) separen quina part no es pot negar sense contradicció (els límits bàsics de l'autoritat) i quina part continua sent proposta.

Vist en conjunt —i comprovat com un sol sistema a la [v0.42](versiones/TEMO_Tratado_v42.md)—, el mapa queda dividit en tres zones:

- **Zona objectiva:** allò que no depèn del gust de ningú: la lògica, els límits que impedeixen mandats contradictoris o impossibles ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md)), i les conseqüències inevitables de cooperar, descentralitzar, repartir riscos, vigilar el poder, separar l'àmbit privat dels càrrecs comuns o fer servir preus davant l'escassetat canviant ([v0.35](versiones/TEMO_Tratado_v35.md)–[v0.44](versiones/TEMO_Tratado_v44.md)).
- **Zona de solapament:** coses que neixen de subjectes o acords humans però passen a ser fets o lligams reals: el sofriment i el benestar, les promeses, la confiança, els vincles nascuts d'acceptació o dependència creada, la prudència amb el que cadascú sap, els fons d'activitat i la vigilància exercida pels afectats ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md), [v0.32](versiones/TEMO_Tratado_v32.md), [v0.38](versiones/TEMO_Tratado_v38.md)–[v0.41](versiones/TEMO_Tratado_v41.md)).
- **Zona subjectiva:** on la lògica no mana ni ha d'entrar: els projectes de vida propis, a qui triar estimar i cuidar amb els propis mitjans sense danyar tercers, la generositat per sobre del deure i el compromís inicial amb les normes amb contingut ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.36](versiones/TEMO_Tratado_v36.md), [v0.41](versiones/TEMO_Tratado_v41.md)).

El mètode no busca donar la raó a la teoria a qualsevol preu, sinó descobrir en quines condicions funciona i on es trenca en retirar cada premissa.

## Resultats principals

- **Què fixa la lògica sola — i on s'atura.** Reconèixer que un altre pateix no obliga per si sol a evitar-ho: passar de les teves raons a les alienes exigeix sempre una premissa més ([v0.6](versiones/TEMO_Tratado_v06.md), [v0.7](versiones/TEMO_Tratado_v07.md), [v0.9](versiones/TEMO_Tratado_v09.md)). Una moral coherent no pot manar a algú fer una cosa i la contrària, ni manar coses impossibles o que dues persones no puguin complir alhora (com creuar simultàniament un pont estret); per això poder, necessitar, saber més o triar un mal menor no donen autoritat per si sols. Tanmateix, la lògica sola sempre deixa cabre una moral sense cap deure: per prohibir forçar o fixar què és bo cal afegir premisses explícites ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md)). Passa el mateix amb Déu i els valors últims: ni l'existència de Déu ni la seva impossibilitat estan demostrades, i les primeres premisses no surten de deduir ([v0.27](versiones/TEMO_Tratado_v27.md)–[v0.32](versiones/TEMO_Tratado_v32.md)).
- **Saber, intuir, comparar danys i ajudar sense certeses.** Sense reduir vides a nombres, sostenir que cap quantitat de molèsties lleus supera una mort obliga a acceptar un salt entre gravetats o que la decisió canviï segons quines opcions hi hagi sobre la taula ([v0.10](versiones/TEMO_Tratado_v10.md)–[v0.16](versiones/TEMO_Tratado_v16.md)). Cap experiment no prova si un altre ésser sent, de manera que la precaució és la regla segura més estreta ([v0.18](versiones/TEMO_Tratado_v18.md)); i una intuïció només val com a senyal si encerta més on alguna cosa és veritat, no per simple costum ([v0.26](versiones/TEMO_Tratado_v26.md)). Tota la veritat no és mai pitjor que mentir a qui decideix, encara que una dada solta entre idees falses pot empitjorar la seva elecció ([v0.20](versiones/TEMO_Tratado_v20.md), [v0.29](versiones/TEMO_Tratado_v29.md)). A més, allò millor de debò no sempre obliga: amb deu miners atrapats sense saber en quin pou són, el degut és una opció que se sap que no és la millor; i per exigir treure un nen d'un estany sense exigir llançar-se sobre una granada cal fixar un llindar de cost ([v0.19](versiones/TEMO_Tratado_v19.md), [v0.22](versiones/TEMO_Tratado_v22.md), [v0.23](versiones/TEMO_Tratado_v23.md)).
- **Llibertat, acords, cura i vincles propers.** Si dues persones s'entremeten en la vida de l'altra, protegir la seva esfera privada xoca amb evitar malbarataments; n'hi ha prou que una sigui tolerant —o un acord lliure amb compromís— per sortir del xoc ([v0.35](versiones/TEMO_Tratado_v35.md)). Un pacte sense força ni engany pot continuar sent injust si perjudica tercers, com un càrtel ([v0.17](versiones/TEMO_Tratado_v17.md)). Allò que un només accepta davant seu ho pot deixar anar; lliguen de debò les promeses acceptades davant un altre i la dependència que un crea amb els seus actes ([v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md)). La cura mútua estabilitza la cooperació sense fer servir força, però cap amor no autoritza a imposar «el seu bé» a un altre ni obliga a sentir afecte a la força ([v0.36](versiones/TEMO_Tratado_v36.md)). Tenir cura primer dels teus encaixa amb regles iguals per a tothom si fas servir el teu propi temps i mitjans sense danyar ningú; en canvi, afavorir un proper des d'un càrrec o fons comú davant algú amb més mèrit és favoritisme injust (nepotisme) i obliga a apartar-se del cas ([v0.41](versiones/TEMO_Tratado_v41.md)).
- **Dany, culpa, reparació i accidents sense culpa.** El preu de mercat ajuda a mesurar danys en coses substituïbles, però falla si ignora el **dany moral** (que exigeix reconeixement, no només diners), si taxa lesions segons ingressos o si posa un preu finit a la mort; davant una mort irreparable no es pot exigir allò impossible, però sí mitigar i reconèixer. Ajuntar allò que un controlava amb el dany ocorregut per atzar porta a contradicció: separar **culpa** (agreujada per la previsibilitat) i **deure de reparar** (lligat al dany real) ho resol. Fer servir el dany com a mitjà queda prohibit; un dany col·lateral previst només cap si és inevitable i proporcionat, i continua demanant reparació ([v0.38](versiones/TEMO_Tratado_v38.md)). En un accident imprevisible gran hi ha dos innocents: repartir-lo només entre ells arruïna almenys un, mentre que un fons entre qui comparteix aquesta activitat cobreix el cop sense arruïnar ningú ni cobrar a desconeguts. Aquest fons ha de cobrir només allò imprevisible (si cobreix imprudències, premia el descuit) i, si un culpable no pot pagar, avançar la reparació a la víctima sense perdonar el deute ni substituir el reconeixement moral ([v0.39](versiones/TEMO_Tratado_v39.md)).
- **Decisions en grup i control de qui arbitra.** Sense unanimitat, exigir vet privilegia no canviar res i votar per majoria pot entrar en bucles on mana qui tria l'ordre. Decidir en local guanya en assumptes propis i aprofita el que se sap de prop, però falla sola davant danys a veïns (com contaminar un riu) i minories sense sortida; combinar autonomia local amb un sòl comú mínim supera tots dos extrems ([v0.37](versiones/TEMO_Tratado_v37.md)). Vigilar només de dalt a baix deixa sempre un cim sense vigilant: cal vigilància recíproca i que qui arbitra respongui sota la mateixa regla que els altres. Els contrapesos frenen l'abús en solitari, però només afegir transparència i poder ciutadà de revocació evita que els vigilants pactin en secret —recordant que apilar burocràcia sense límit acaba costant més que la corrupció evitada ([v0.40](versiones/TEMO_Tratado_v40.md)).
- **Tot comprovat alhora.** Els set pilars anteriors conviuen sense contradicció en un únic model no buit i sense sacrificar ningú per la suma del grup. Cap pilar no sobra (retirar-ne qualsevol trenca alguna prova) i hi caben diverses societats igual de vàlides que difereixen legítimament en llindars o acords, deixant separades la zona objectiva, la de solapament i la subjectiva ([v0.42](versiones/TEMO_Tratado_v42.md)).
- **Dependència inicial, interdependència i altres tradicions.** Sotmès a objeccions de la filosofia xinesa, budista i africana, l'estudi mostra on es queda curt un enfocament purament contractual: ningú no neix signant contractes (cal reciprocitat diferida entre generacions, però sense obediència cega que danyi tercers); els qui senten però no poden cooperar ni pactar necessiten protecció passiva basada en el seu sofriment sense imposar-los deures; en béns interdependents, petits actes «inofensius» per separat col·lapsen junts el sistema i exigeixen quotes sostenibles; i la cura gradual acotada per justícia convergeix amb el debat de fa 2.500 anys entre Mozi i Menci ([v0.43](versiones/TEMO_Tratado_v43.md)).
- **Càlcul econòmic, diners i els seus límits.** Amb regles justes i en béns materials, perdre capacitat de càlcul econòmic augmenta la incertesa i el malbaratament, i fa pitjor el món per a qui vol evitar escassetat i sofriment innecessaris. En béns substituïbles amb escassetat canviant, els preus malbaraten menys que qualsevol pla fix (si l'escassetat no varia, l'avantatge desapareix), tot i que declarar pitjor un món sense diners exigeix explicitar aquesta premissa de valor (N1). A més, el preu aïllat té tres cegueses —col·lapsa béns comuns, serveix igual per a l'abús que per al benestar i ignora éssers sentents sense diners— i corromp la imparcialitat, la llei i la dignitat si es posen en venda càrrecs públics, impunitat o vides humanes ([v0.44](versiones/TEMO_Tratado_v44.md)).

## Què no s'afirma

- **La TEMO no queda demostrada com a veritat absoluta.** Cada teorema val sota les seves premisses, i cada auditoria diu quines són i què passa en treure-les.
- **No es reclama originalitat per a cada idea.** Gairebé totes vénen de filòsofs coneguts; allò propi del projecte és comprovar-les juntes amb ordinador i amb les premisses a la vista.
- **Molts models són petits i esquemàtics**, pensats per aïllar cada tensió (llevat dels teoremes generals).
- **Biaix d'origen en les fonts.** La major part dels lliuraments (v0.4 a v0.42) parteixen sobretot de bibliografia europea i anglosaxona; a partir de la [v0.43](versiones/TEMO_Tratado_v43.md) s'hi incorporen proves directes des de tradicions xinesa, budista i africana, però l'estudi continua obert a crítica des d'altres cultures.

## Comprovació

- **Lean 4:** 524 teoremes en Lean 4.19.0 (amb Mathlib fixada en una versió concreta), sense `sorry` ni axiomes propis; com a molt depenen dels axiomes lògics estàndard de Lean (`propext`, `Classical.choice` i `Quot.sound`). [`lean/TEMO.lean`](lean/TEMO.lean) reuneix els 115 resultats principals.
- **Python:** 41 programes (només biblioteca estàndard) que repassen els models finits cas per cas.
- **Registre:** l'última comprovació va executar 88 ordres sense cap error i és al [registre](versiones/TEMO_resultados_v44.txt).

Per repetir-la, amb [elan](https://lean-lang.org/install/manual/) instal·lat:

```bash
lake exe cache get Mathlib.Logic.Equiv.Basic Mathlib.Order.Bounds.Basic Mathlib.Data.Finset.Card
lake build
./verificar.sh
```

## Estructura

- [`TEMO_Tratado.md`](TEMO_Tratado.md): síntesi completa en llenguatge clar (en castellà).
- [`versiones/`](versiones/README.md): desenvolupament, auditoria, proves i registre de cada lliurament (de la v0.4 a la v0.44) i l'historial.
- [`lean/`](lean/TEMO.lean): mòduls per versió i fitxer comú `TEMO.lean`.
- [`verificar.sh`](verificar.sh): compila i comprova tot.

## Llicència i autoria

Els textos són sota [CC BY 4.0](LICENSE-CC-BY-4.0.txt). El codi (Lean, Python i scripts) és sota [Apache 2.0](LICENSE). Les citacions d'altres autors no queden cobertes per aquestes llicències.

Recerca de Miquel Rodríguez Gámez (`ooMike1`), construïda sobre l'obra dels autors citats i desenvolupada en diàleg amb assistents d'IA. Lean comprova les demostracions; les premisses i la lectura dels autors queden a criteri del lector.

## Fonts principals

- Anderson, E. (1993). *Values in Ethics and Economics*. Cambridge, MA: Harvard University Press. Citat segons Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Arrow, K. J. (1959). «Rational Choice Functions and Orderings». *Economica*, nova sèrie, 26: 121–127.
- Barry, B. (1995). *Justice as Impartiality*. Oxford University Press. Citat segons Jollimore (2026), «Impartiality», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/impartiality/)
- Birch, J. (2024). *The Edge of Sentience: Risk and Precaution in Humans, Other Animals, and AI*. Oxford University Press. [Accés obert](https://researchonline.lse.ac.uk/id/eprint/126246)
- Bok, H. (2014). «Baron de Montesquieu, Charles-Louis de Secondat». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/montesquieu/)
- Brogan, A. P. (1919). «The Fundamental Value Universal». *The Journal of Philosophy, Psychology and Scientific Methods* 16 (4): 96–104. [DOI 10.2307/2940361](https://doi.org/10.2307/2940361)
- Broome, J. (2004). *Weighing Lives*. Oxford University Press.
- Calabresi, G. (1965). «The Decision for Accidents: An Approach to Nonfault Allocation of Costs». *Harvard Law Review* 78 (4): 713–745. Citat segons Ripstein (2026), «Theories of the Common Law of Torts», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/tort-theories/)
- Chisholm, R. M. i Sosa, E. (1966). «On the Logic of "Intrinsically Better"». *American Philosophical Quarterly* 3: 244–249.
- Coleman, J. L. (2001). *The Practice of Principle: In Defence of a Pragmatist Approach to Legal Theory*. Oxford University Press. Citat segons Ripstein (2026), «Theories of the Common Law of Torts», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/tort-theories/)
- Condorcet, N. de (1785). *Essai sur l'application de l'analyse à la probabilité des décisions rendues à la pluralité des voix*. París. Citat segons List (2022), «Social Choice Theory», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/social-choice/)
- Draper, P. (1989). «Pain and Pleasure: An Evidential Problem for Theists». *Noûs* 23 (3): 331–350. [DOI 10.2307/2215486](https://doi.org/10.2307/2215486)
- Dworkin, R. (2000). *Sovereign Virtue*. Cambridge, MA: Harvard University Press. Citat segons Lippert-Rasmussen (2023), «Justice and Bad Luck», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/justice-bad-luck/)
- Follesdal, A. (2022). «Federalism». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/federalism/)
- Frankfurt, H. (1999). «Autonomy, Necessity, and Love». A *Necessity, Volition, and Love*, p. 129–141. Cambridge University Press. Citat segons Helm (2021), «Love», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/love/)
- Fraser, C. (2024 [2002]). «Mohism». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/mohism/)
- Gibbard, A. (1974). «A Pareto-Consistent Libertarian Claim». *Journal of Economic Theory* 7 (4): 388–410.
- Good, I. J. (1967). «On the Principle of Total Evidence». *The British Journal for the Philosophy of Science* 17 (4): 319–321. [DOI 10.1093/bjps/17.4.319](https://doi.org/10.1093/bjps/17.4.319)
- Goodman, C. (2024 [2010]). «Ethics in Indian and Tibetan Buddhism». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/ethics-indian-buddhism/)
- Gyekye, K. (2010). «African Ethics». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/african-ethics/)
- Hansson, S. O. i Grüne-Yanoff, T. (2022). «Preferences». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/preferences/)
- Harris, J. (1985). *The Value of Life: An Introduction to Medical Ethics*. Londres: Routledge.
- Hart, H. L. A. i Honoré, T. (1985 [1959]). *Causation in the Law*, 2a ed. Oxford University Press. Citat segons Moore (2024), «Causation in the Law», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/causation-law/)
- Hayek, F. A. (1945). «The Use of Knowledge in Society». *American Economic Review* 35 (4): 519–530. Citat segons Schmidtz i Boettke (2025), «Friedrich Hayek», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/friedrich-hayek/)
- Herzog, L. (2025 [2013]). «Markets». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Hobbes, T. (1651). *Leviathan*, cap. 14 i 26. [Project Gutenberg](https://www.gutenberg.org/ebooks/3207)
- Hodges, W. (2020 [2001]). «Model Theory». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/model-theory/)
- Hooker, B. (2013). «Egoism, Partiality, and Impartiality». A R. Crisp (ed.), *The Oxford Handbook of the History of Ethics*, p. 719–728. Oxford University Press. Citat segons Jollimore (2026), «Impartiality», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/impartiality/)
- Hume, D. (1779). *Dialogues Concerning Natural Religion*, part XI. [Project Gutenberg](https://www.gutenberg.org/ebooks/4583)
- Jeske, D. (2026 [2002]). «Special Obligations». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/special-obligations/)
- Jollimore, T. (2026 [2002]). «Impartiality». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/impartiality/)
- Kant, I. (1785). *Grundlegung zur Metaphysik der Sitten*, secció primera. Akademie-Ausgabe IV, 399. [korpora.org](https://korpora.org/kant/aa04/399.html)
- Kant, I. (1793). *Die Religion innerhalb der Grenzen der bloßen Vernunft*, primer tractat. Akademie-Ausgabe VI, 50. [korpora.org](https://korpora.org/kant/aa06/050.html)
- Kant, I. (1797). *Die Metaphysik der Sitten*, Einleitung. Akademie-Ausgabe VI, 224. [korpora.org](https://korpora.org/kant/aa06/224.html)
- Kolodny, N. i MacFarlane, J. (2010). «Ifs and Oughts». *The Journal of Philosophy* 107: 115–143.
- Leibniz, G. W. (1710). *Theodicy*, part I, § 8. Trad. d'E. M. Huggard. [Project Gutenberg](https://www.gutenberg.org/ebooks/17147)
- Lippert-Rasmussen, K. (2023). «Justice and Bad Luck». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/justice-bad-luck/)
- Locke, J. (1689). *Second Treatise of Government*, cap. II, § 13. [Project Gutenberg](https://www.gutenberg.org/ebooks/7370)
- Løgstrup, K. E. (2020 [1956]). *The Ethical Demand*. Trad. de B. Rabjerg i R. Stern. Oxford University Press.
- Madison, J. (1788). *The Federalist*, núm. 51. [Project Gutenberg](https://www.gutenberg.org/ebooks/1404)
- Marcus, R. B. (1980). «Moral Dilemmas and Consistency». *The Journal of Philosophy* 77: 121–136.
- McIntyre, A. (2023). «Doctrine of Double Effect». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/double-effect/)
- Mill, J. S. (1859). *On Liberty*, cap. 3. Citat segons Dworkin (2020), «Paternalism», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/paternalism/)
- Mill, J. S. (1863). *Utilitarianism*, cap. 1. 7a ed., Londres, Longmans, Green, and Co., 1879. [Project Gutenberg](https://www.gutenberg.org/ebooks/11224)
- Mises, L. v. (1949). *Human Action: A Treatise on Economics*. New Haven: Yale University Press. Citat segons Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Mongin, P. (2006). «Value Judgments and Value Neutrality in Economics». *Economica* 73: 257–286. Citat segons Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Montesquieu, C.-L. de Secondat (1748). *De l'esprit des lois*, llibre XI, cap. 4. Citat segons Bok (2014), «Baron de Montesquieu, Charles-Louis de Secondat», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/montesquieu/)
- Moore, M. (2024). «Causation in the Law». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/causation-law/)
- Nagel, T. (1979). «Moral Luck». A *Mortal Questions*. Cambridge University Press. Citat segons Nelkin (2025), «Moral Luck», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/moral-luck/)
- Nelkin, D. K. (2025). «Moral Luck». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/moral-luck/)
- Norcross, A. (1997). «Comparing Harms: Headaches and Human Lives». *Philosophy & Public Affairs* 26 (2): 135–167.
- Nozick, R. (1974). *Anarchy, State, and Utopia*. Nova York: Basic Books. Citat segons Wenar (2025), «Rights», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/rights/)
- Parfit, D. (1984). *Reasons and Persons*. Oxford: Clarendon Press.
- Plantinga i Mackie, segons la *Internet Encyclopedia of Philosophy*: [«The Logical Problem of Evil»](https://iep.utm.edu/evil-log/).
- Rawls, J. (1993). *Political Liberalism*. Nova York: Columbia University Press. Citat segons Wenar (2025), «John Rawls», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/rawls/)
- Ripstein, A. (2026 [2022]). «Theories of the Common Law of Torts». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/tort-theories/)
- Rundle, K. (2026 [2016]). «The Rule of Law». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/rule-of-law/)
- Sandel, M. J. (2012). *What Money Can't Buy: The Moral Limits of Markets*. Nova York: Farrar Straus Giroux. Citat segons Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Satz, D. (2010). *Why Some Things Should Not Be for Sale: The Moral Limits of Markets*. Oxford: Oxford University Press. Citat segons Herzog (2025), «Markets», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/markets/)
- Scanlon, T. M. (1998). *What We Owe to Each Other*. Harvard University Press.
- Scheffler, S. (1997). «Relationships and Responsibilities». *Philosophy & Public Affairs* 26: 189–209. Citat segons Jeske (2026), «Special Obligations», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/special-obligations/)
- Sen, A. (1970). «The Impossibility of a Paretian Liberal». *Journal of Political Economy* 78 (1): 152–157. Citat segons List (2022), «Social Choice Theory», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/social-choice/)
- Sen, A. (1971). «Choice Functions and Revealed Preference». *Review of Economic Studies* 38: 307–317.
- Sidgwick, H. (1907). *The Methods of Ethics*, 7a ed., llibre III, cap. XI. [Project Gutenberg](https://www.gutenberg.org/ebooks/46743)
- Singer, P. (1972). «Famine, Affluence, and Morality». *Philosophy & Public Affairs* 1: 229–243.
- Smiley, M. (2022). «Collective Responsibility». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/collective-responsibility/)
- Steiner, H. (1994). *An Essay on Rights*. Oxford: Blackwell. Citat segons Wenar (2025), «Rights», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/rights/)
- Street, S. (2006). «A Darwinian Dilemma for Realist Theories of Value». *Philosophical Studies* 127 (1): 109–166. [DOI 10.1007/s11098-005-1726-6](https://doi.org/10.1007/s11098-005-1726-6)
- Temkin, L. S. (1996). «A Continuum Argument for Intransitivity». *Philosophy & Public Affairs* 25: 175–210.
- Urmson, J. O. (1958). «Saints and Heroes». A A. I. Melden (ed.), *Essays in Moral Philosophy*. University of Washington Press.
- Van Norden, B. (2024 [2004]). «Mencius». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/mencius/)
- Voorhoeve, A. (2014). «How Should We Aggregate Competing Claims?». *Ethics* 125 (1): 64–87.
- Wenar, L. (2025 [2008]). «John Rawls». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/rawls/)
- Williams, B. (1965). «Ethical Consistency». *Proceedings of the Aristotelian Society*, vol. supl. 39: 103–124. Citat segons McConnell (2022), «Moral Dilemmas», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/moral-dilemmas/)
- Williams, B. (1976). «Moral Luck». *Proceedings of the Aristotelian Society*, vol. supl. 50: 115–135. Citat segons Nelkin (2025), «Moral Luck», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/moral-luck/)
- Williams, B. (1981). «Persons, Character and Morality». A *Moral Luck*. Cambridge University Press. Citat segons Jollimore (2026), «Impartiality», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/impartiality/)

Cada tractat de [`versiones/`](versiones/README.md) cita la resta de les seves fonts, amb les citacions literals acarades.
