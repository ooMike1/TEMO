# TEMO · Estudi formal i comprovable de l'ètica

**v0.42** · [Español](README.md) · **Català** · [English](README.en.md)

Aquesta **recerca oberta i verificada** és un **estudi formal i comprovable de l'ètica** que mostra **quins principis es contradiuen sols i quines actuacions se sostenen un cop triades unes premisses explícites**, traçant a més **on cau la frontera —i on se solapen— l'objectiu i el subjectiu en la moral**. Avança per lliuraments revisables, amb cada resultat formal demostrat en Lean 4 i cada model finit comprovat per enumeració en Python. *(La sigla TEMO conserva el nom original del projecte, Teoria Existencial de la Moral Objectiva; els noms de fitxer mantenen «Tratado» per continuïtat.)* La [síntesi](TEMO_Tratado.md) reuneix els resultats, i les [versions](versiones/README.md) conserven cada pas (en castellà).

## La teoria

La TEMO parteix de l'experiència conscient. El bé inclou la continuïtat d'aquesta experiència, el benestar, l'autonomia i la integritat. No hi ha cap mesura única que els redueixi a un nombre ni que compari unes persones amb unes altres. La justícia limita els mitjans: el benefici de la majoria, la necessitat o el coneixement no donen per si sols autoritat sobre ningú. Cinc normes, N1 a N5, proposen:

- tenir en compte el sofriment;
- la imparcialitat;
- no sotmetre ningú sense justificació;
- el consentiment vàlid;
- i la defensa limitada.

Són propostes, no veritats demostrades. La [v0.33](versiones/TEMO_Tratado_v33.md) en separa un nucli sobre els límits de l'autoritat, que una moral objectiva no pot negar sense contradir-se, i la [v0.34](versiones/TEMO_Tratado_v34.md) en fixa l'abast real en creuar-lo amb l'anonimat i «deure implica poder».

Vist en conjunt —i comprovat com a sistema únic a la [v0.42](versiones/TEMO_Tratado_v42.md)—, el projecte traça tres zones:
- **Objectiva:** la lògica, els límits que impedeixen mandats contradictoris, tiranies o deures incompatibles ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md)), i les conseqüències estructurals de cooperar, tenir cura, descentralitzar, repartir risc, controlar el poder o separar esfera privada i càrrec comú ([v0.35](versiones/TEMO_Tratado_v35.md)–[v0.41](versiones/TEMO_Tratado_v41.md)).
- **De solapament:** el sofriment i el benestar (viscuts per subjectes, però reals amb independència de qui els jutja), el consentiment, la confiança i els vincles nascuts d'acceptació o dependència creada (decisions i actes que passen a lligar objectivament), la prudència segons allò que cadascú coneix i la responsabilitat per dany, risc compartit i vigilància recíproca ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md), [v0.32](versiones/TEMO_Tratado_v32.md), [v0.38](versiones/TEMO_Tratado_v38.md)–[v0.41](versiones/TEMO_Tratado_v41.md)).
- **Subjectiva:** els projectes de vida propis, l'elecció d'afectes i cura preferent amb recursos propis dins els límits de justícia ([v0.36](versiones/TEMO_Tratado_v36.md), [v0.41](versiones/TEMO_Tratado_v41.md)), el lliurament per sobre del deure i el compromís inicial amb les propostes amb contingut ([v0.22](versiones/TEMO_Tratado_v22.md)).

El mètode no busca demostrar la teoria a qualsevol preu, sinó esbrinar en quines condicions val i on falla. Cada enunciat es classifica com a definició, premissa, teorema, contramodel o pregunta oberta. A més, es comprova què passa en retirar cada premissa.

## Troballes

- **De les meves raons a les teves.** Qui reconeix que un altre pateix pot continuar sense cap raó per evitar-ho, encara que raoni amb lògica, persegueixi els seus propis fins i no li importin els noms. Cada argument per passar de les raons pròpies a les alienes afegeix una premissa: la identitat personal de Parfit, el fonament de la raó, la interpel·lació o l'exigència. I que un resultat sigui millor per al conjunt no diu qui pot decidir per qui. ([v0.6](versiones/TEMO_Tratado_v06.md), [v0.7](versiones/TEMO_Tratado_v07.md), [v0.9](versiones/TEMO_Tratado_v09.md))
- **Danys de gravetat diferent.** Sense premisses que canviïn un dany per un altre, només se'n segueix la dominància: és pitjor allò que no és millor en res i és pitjor en alguna cosa. Sostenir que cap quantitat de molèsties pesa més que una mort té un preu, i n'hi ha tres per triar:
  - acceptar que prou danys lleus superen un de greu;
  - admetre un salt entre gravetats;
  - o renunciar a la transitivitat (Norcross 1997; Temkin 1996; Scanlon 1998).

  Si una mort pesa pel futur que treu, una classe de danys que no se sumen conté totes les morts o cap; només se salva mesurant la voluntat de viure (Harris 1985). Si quins danys compten depèn de la distància entre ells, sempre hi ha algun menú en què allò triat depèn de quines altres opcions s'ofereixen (Voorhoeve 2014). ([v0.10](versiones/TEMO_Tratado_v10.md), [v0.14](versiones/TEMO_Tratado_v14.md), [v0.16](versiones/TEMO_Tratado_v16.md))
- **Pactes i tercers.** Si el consentiment és l'únic criteri, un càrtel sense força ni engany és lícit. Per condemnar-lo cal admetre que un pacte pot ser injust encara que cadascun dels seus actes sigui lícit per separat, i cada criteri que ho admet té un cost. ([v0.17](versiones/TEMO_Tratado_v17.md))
- **Saber i no saber.**
  - Quan l'experiència no decideix, donar per cert allò que ningú no ha refutat porta a acceptar alhora una afirmació i la contrària.
  - Un senyal només és indici si és més freqüent on l'afirmació és veritable.
  - Cap experiment no decideix si un altre sent, i tractar com algú que sent qui l'experiència no descarta és la regla segura més estreta (Birch 2024).
  - Per a qui l'escolta, tota la veritat no és mai pitjor que una mentida, però una veritat solta entre creences falses pot empitjorar una elecció.
  - Per a qui decideix bé, saber alguna cosa debades no empitjora mai allò que cap esperar (Good 1967), encara que pot empitjorar un cas concret.

  ([v0.18](versiones/TEMO_Tratado_v18.md), [v0.20](versiones/TEMO_Tratado_v20.md), [v0.29](versiones/TEMO_Tratado_v29.md))
- **Més vides.** Més vides milloren el món, sense sumar el bé dels uns amb el dels altres, quan la cooperació voluntària millora els qui ja existeixen sense empitjorar ningú. Aquesta via s'atura quan més gent deixa menys per a cadascú. A partir d'aquí només la suma demana més vides, fins a la conclusió repugnant de Parfit (1984). Afegir algú que no canvia la vida de ningú no és ni millor ni pitjor, i aquesta neutralitat no pot ser igualtat (Broome 2004). ([v0.19](versiones/TEMO_Tratado_v19.md))
- **El millor i el degut.**
  - Allò objectivament millor no obliga sense una altra premissa. Amb deu miners atrapats en un de dos pous, el degut és un acte que se sap que no és el millor (Kolodny i MacFarlane 2010).
  - La regla de no malbaratar no obliga a treure el nen de l'estany si mullar-se costa alguna cosa (Singer 1972). La de sumar obliga també a llançar-se sobre una granada i no deixa res per sobre del deure (Urmson 1958).
  - Si el degut és coherent en treure i afegir opcions, en surt un únic «millor», i aquest «millor» retorna el mateix deure. Tots dos es defineixen l'un per l'altre (Arrow 1959; Sen 1971).

  ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.23](versiones/TEMO_Tratado_v23.md))
- **Confiança i deures acceptats.** Confiar en algú no basta per exigir-li res si no es veu què hi guanya. Sí que pot crear un deure callat de tenir cura de qui ha confiat (Løgstrup 1956), i l'acceptació el torna exigible. Acceptar que hi ha deures només descarta el nihilisme i no resol cap cas. I allò que un accepta només davant seu ho pot deixar anar (Hobbes 1651). ([v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md))
- **Intuïcions.** Una intuïció només és indici d'una veritat si és més freqüent on aquesta veritat es compleix. Si surt només d'un origen evolutiu i cultural que no segueix la veritat, no n'és indici, per molts que coincideixin (Street 2006). Les coincidències només sumen si vénen de fonts independents (Sidgwick 1907). ([v0.26](versiones/TEMO_Tratado_v26.md))
- **Déu, la veritat i el bé.**
  - Ni l'existència de Déu ni la seva impossibilitat estan demostrades. El mal no contradiu un Déu bo si Déu no pot fer que criatures lliures triïn sempre el bé (Plantinga davant Mackie). Pensar en un ésser que no pot faltar tampoc decideix res, perquè es pot pensar que existeix i que falta.
  - Negar que hi hagi alguna veritat es refuta a si mateix. Negar tot bé no es refuta, llevat que conèixer la veritat es tingui per un bé. I no poder negar Déu no prova que existeixi.
  - Que hi hagi un bé objectiu encaixa millor amb Déu que amb una teoria sense valors, però no millor que amb un realisme sense Déu. Cap hipòtesi encaixa millor que una altra amb tot allò que podria passar (Hume 1779; Draper 1989).
  - Que el bo sigui millor no fa bo el millor ni garanteix un bé suprem (Brogan 1919; Chisholm i Sosa 1966; Leibniz 1710).
  - «El millor és bo» fa bona la veritat, però esborra el mal menor; «bo és millor que dolent» el respecta. Si el millor en termes absoluts és allò davant el qual tot allò conegut comparable és dolent o pitjor, sempre existeix entre opcions finites sense empats. Però exigir que sigui bo només afegeix alguna cosa on no es coneix res bo comparable, i allà fa bo el dolent (Hansson i Grüne-Yanoff 2022).
  - Si el millor en termes objectius és el millor bé conegut, sempre és bo i cap mal passa per bo, però pot faltar. El millor conegut, allò que res del que es coneix supera, pot ser el menys dolent fins que es conegui alguna cosa millor. És objectiu si el judici és igual per a tothom, encara que cadascú conegui coses diferents.

  ([v0.27](versiones/TEMO_Tratado_v27.md), [v0.28](versiones/TEMO_Tratado_v28.md), [v0.29](versiones/TEMO_Tratado_v29.md), [v0.30](versiones/TEMO_Tratado_v30.md), [v0.31](versiones/TEMO_Tratado_v31.md), [v0.32](versiones/TEMO_Tratado_v32.md))
- **Allò que no es pot negar i els seus límits.** Una moral objectiva no pot manar a ningú una cosa i la contrària (Kant 1797). Amb aquesta condició, res que puguin tenir alhora dues parts enfrontades no dona autoritat per si sol: ni poder fer alguna cosa, ni necessitar-la, ni saber més, ni voler-la per als propis fins, ni prendre-la pel mal menor. Les premisses de la TEMO que ho diuen en formen el nucli. Allò que compta com a bé, la imparcialitat i la defensa continuen com a propostes, perquè negar-los no porta a contradicció (Mill 1863). Qui admeti dilemes veurà dilemes allà on aquí hi ha contradiccions (Marcus 1980). Tanmateix, no deure obeir no prohibeix encara forçar: passar a la prohibició de sotmetre exigeix una premissa pont, i la lògica sola admet la moral buida. En afegir-hi l'anonimat cau el privilegi d'un sol tirà, però cap precedència anònima no desempata un xoc simètric. Amb mons possibles, «deure implica poder» (Kant 1793) separa l'ésser incapaç de l'agent moral, l'aglomeració marca la frontera exacta amb els dilemes (Williams 1965) i la realitzabilitat conjunta entre diverses persones atrapa els xocs físics entre agents diferents (Steiner 1994). ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md))
- **Llibertat pròpia i «no malbaratar».** Protegir una esfera personal (N3) i no triar res pitjor per a tothom que una altra opció xoquen si almenys dues persones s'entremeten en allò aliè (Sen 1970). N'hi ha prou que una sigui tolerant perquè coincideixin sense cicles. Llegir N3 com a joc de decisions lliures evita el cicle amb preferències separables però malbarata (Nozick 1974); un pacte voluntari (N4) recupera «no malbaratar» sense imposar res, encara que es desfà sense compromís vinculant. I si les preferències s'inverteixen segons què faci l'altre, N3 forma un cicle per si sola sense usar «no malbaratar», sense equilibri pur ni pacte que millori tots dos (Gibbard 1974). ([v0.35](versiones/TEMO_Tratado_v35.md))
- **L'amor com a proposta de valor.** La TEMO adopta l'amor universal pràctic (cura voluntària de tota consciència) com a proposta explícita subordinada a la justícia (N3–N4), no deduïble per lògica. La cura mútua estabilitza sense força l'acord de la v0.35 i mou a ajudar més enllà del deure (Frankfurt 1999), però la cura unilateral exposa a l'explotació. L'amor selectiu pot perjudicar tercers i trenca l'anonimat (Williams 1981); l'universal és anònim però empata en xocs simètrics. Cap amor no autoritza a imposar «el bé» per la força (Mill 1859), i sota «deure implica poder» només es pot exigir la cura voluntària, mai un sentiment involuntari (Kant 1785). ([v0.36](versiones/TEMO_Tratado_v36.md))
- **Decisions en grup i descentralització.** Sense unanimitat, el vet converteix el punt de partida en un privilegi ocult, mentre que la majoria entra en cicles on decideix qui fixa l'ordre de votació (Condorcet 1785) i pot perjudicar minories. La descentralització guanya en assumptes separables, coneixement local (Hayek 1945) i sortida voluntària (N4), però falla sola davant danys a tercers, béns compartits i minories atrapades sense sortida. La subsidiarietat —decisió local en allò separable més un sòl comú mínim— supera tots dos extrems mentre el sòl comú no es corrompi. ([v0.37](versiones/TEMO_Tratado_v37.md))
- **Dany, reparació, previsibilitat i responsabilitat.** Mesurar el dany pel seu cost de reparació a preu de mercat aporta objectivitat en béns materials substituïbles, però falla si omet el **dany moral** —que a més no es repara només amb diners, sense reconeixement—, si taxa danys corporals per ingressos (contra N2) o si posa un preu finit a la mort (superat per prou danys lleus, v0.15). Sota «deure implica poder» (v0.34), una mort irreparable exigeix mitigació i reconeixement, no allò impossible. Barrejar el principi de control amb el dany efectiu en una sola mesura és contradictori (sort moral: Williams 1976; Nagel 1979), i desdoblar *culpa* i *deure de reparar* ho resol. A més, l'estructura causal separa fer servir el dany com a mitjà (N3) de causar-lo com a efecte col·lateral previst —que encara exigeix necessitat, proporcionalitat i reparació (McIntyre 2023)—, i la responsabilitat per abús previsible resol la cadena davant un tercer lliure sense eximir-lo mai (Hart i Honoré 1959). ([v0.38](versiones/TEMO_Tratado_v38.md))
- **Reparació social, accidents sense culpa i risc compartit.** Davant un accident imprevisible gran, cap repartiment entre els dos innocents no evita arruïnar-ne almenys un, mentre que un fons compartit entre participants de l'activitat comuna repara el dany sense arruïnar ni empitjorar ningú (Calabresi 1965; Ripstein 2026). Aquesta càrrega es fonamenta a compartir l'activitat o un acord previ (N4) sense tocar tercers aliens (N3) ni atribuir culpa col·lectiva (Smiley 2022); en infortunis totalment aliens a tota activitat o pacte, la solidaritat exigeix una proposta addicional (N1 o v0.36). Un fons cec que cobreixi també imprudències evitables fa dominant ser imprudent i empitjora tothom, mentre que filtrar-lo per previsibilitat —només mala sort bruta (Dworkin 2000)— torna la prudència com a únic equilibri. I si un culpable no pot pagar, el suport amb dret de recobrament repara la víctima sense esborrar el deute ni suplir el reconeixement moral (Coleman 2001). ([v0.39](versiones/TEMO_Tratado_v39.md))
- **Control de l'àrbitre i reciprocitat de la responsabilitat.** En qualsevol organització finita, una vigilància purament jeràrquica deixa sempre almenys un cim sense vigilant; vigilar tothom sense autojudici exigeix un cicle recíproc. Si l'àrbitre jutja els seus propis abusos o queda fora de la norma que exigeix als ciutadans, abusar li convé estrictament (Locke 1689; Rundle 2026). Els contrapesos mutus frenen la corrupció unilateral (Montesquieu 1748), però permeten la col·lusió si falta transparència o capacitat ciutadana de revocar; tancar el circuit complet (Madison 1788) deixa l'honestedat com a únic equilibri i retorna el seu avantatge a la subsidiarietat, amb el límit que massa capes de burocràcia acaben costant més que la corrupció evitada. ([v0.40](versiones/TEMO_Tratado_v40.md))
- **Vincles propers davant la imparcialitat.** Prioritzar els propis éssers estimats sota una regla relacional («cadascú té cura dels seus») compleix l'anonimat sota qualsevol canvi de noms (imparcialitat de segon nivell: Barry 1995; Hooker 2013), a diferència del privilegi nominal. La frontera pràctica separa l'esfera privada —legítima amb recursos propis sense danyar tercers— del càrrec comú, on afavorir un proper amb menys mèrit és nepotisme i exigeix recusació (v0.40). Cap vincle no autoritza a danyar un tercer innocent (N3); davant urgències extremes alienes (Scheffler 1997), conciliar vincles i ajuda exigeix fixar un llindar explícit, i els deures especials legítims neixen d'acceptació lliure o dependència creada, mai d'etiquetes grupals imposades (Jeske 2026). ([v0.41](versiones/TEMO_Tratado_v41.md))
- **Prova conjunta unificada i mapa de les tres zones.** Els set pilars construïts de la v0.33 a la v0.41 conviuen sense contradicció en un únic model no buit i sense sumes interpersonals coercitives (Tarski 1936; Hodges 2020). Cap pilar no és redundant: en una prova d'estrès de 128 combinacions (`2⁷`), retirar qualsevol pilar trenca un teorema concret i només la configuració completa passa les set proves. Alhora, existeixen múltiples societats TEMO igualment vàlides que discrepen legítimament a la zona de solapament (pluralisme raonable: Rawls 1993; Wenar 2025), separant formalment la zona objectiva (invariant en tota societat vàlida), la de solapament (plural entre societats) i la subjectiva (opcions privades oposades dins la mateixa societat). ([v0.42](versiones/TEMO_Tratado_v42.md))

## Què no s'afirma

- **La TEMO no queda demostrada.** Els teoremes valen sota les seves premisses. Cada auditoria diu quines són i què passa en retirar-les.
- **Molts resultats són gairebé immediats** un cop fixat el model. Allò substantiu són els contramodels, que mostren quina premissa cal, i els resultats generals.
- **No es reclama originalitat per a cada resultat.** Gairebé totes les idees són d'autors coneguts. L'aportació és comprovar-les juntes, amb les premisses a la vista.
- **Els models són petits i finits**, llevat dels teoremes generals.

## Comprovació

- **Lean.** Hi ha 516 teoremes en Lean 4.19.0, amb Mathlib fixada en una versió concreta. Cap no fa servir `sorry` ni declara axiomes propis. Com a molt, depenen dels tres axiomes lògics estàndard de Lean: `propext`, `Classical.choice` i `Quot.sound`. [`lean/TEMO.lean`](lean/TEMO.lean) reuneix els 107 resultats principals.
- **Python.** Hi ha 39 programes que només fan servir la biblioteca estàndard i repeteixen els models finits cas per cas.
- **Registre.** L'última verificació completa va executar 84 ordres, totes sense error, i és al [registre](versiones/TEMO_resultados_v42.txt).

Per repetir-la, amb [elan](https://lean-lang.org/install/manual/) instal·lat:

```bash
lake exe cache get Mathlib.Logic.Equiv.Basic Mathlib.Order.Bounds.Basic Mathlib.Data.Finset.Card
lake build
./verificar.sh
```

## Estructura

- [`TEMO_Tratado.md`](TEMO_Tratado.md): la síntesi.
- [`versiones/`](versiones/README.md): desenvolupament, auditoria, proves i registre de cada lliurament, de la v0.4 a la v0.42, i l'historial.
- [`lean/`](lean/TEMO.lean): una carpeta de mòduls i una arrel per versió, i l'entrada comuna `TEMO.lean`.
- [`verificar.sh`](verificar.sh): compila i executa tot.

## Llicència i autoria

Els textos són sota [CC BY 4.0](LICENSE-CC-BY-4.0.txt). El codi (Lean, Python i scripts) és sota [Apache 2.0](LICENSE). Les citacions d'altres autors no queden cobertes per aquestes llicències.

Recerca de Miquel Rodríguez Gámez (`ooMike1`), construïda sobre l'obra dels autors citats i desenvolupada en diàleg amb assistents d'IA. Lean comprova les demostracions; les premisses i la lectura dels autors queden a criteri del lector.

## Fonts principals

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
- Gibbard, A. (1974). «A Pareto-Consistent Libertarian Claim». *Journal of Economic Theory* 7 (4): 388–410.
- Good, I. J. (1967). «On the Principle of Total Evidence». *The British Journal for the Philosophy of Science* 17 (4): 319–321. [DOI 10.1093/bjps/17.4.319](https://doi.org/10.1093/bjps/17.4.319)
- Hansson, S. O. i Grüne-Yanoff, T. (2022). «Preferences». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/preferences/)
- Harris, J. (1985). *The Value of Life: An Introduction to Medical Ethics*. Londres: Routledge.
- Hart, H. L. A. i Honoré, T. (1985 [1959]). *Causation in the Law*, 2a ed. Oxford University Press. Citat segons Moore (2024), «Causation in the Law», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/causation-law/)
- Hayek, F. A. (1945). «The Use of Knowledge in Society». *American Economic Review* 35 (4): 519–530. Citat segons Schmidtz i Boettke (2025), «Friedrich Hayek», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/friedrich-hayek/)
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
- Voorhoeve, A. (2014). «How Should We Aggregate Competing Claims?». *Ethics* 125 (1): 64–87.
- Wenar, L. (2025 [2008]). «John Rawls». *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/rawls/)
- Williams, B. (1965). «Ethical Consistency». *Proceedings of the Aristotelian Society*, vol. supl. 39: 103–124. Citat segons McConnell (2022), «Moral Dilemmas», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/moral-dilemmas/)
- Williams, B. (1976). «Moral Luck». *Proceedings of the Aristotelian Society*, vol. supl. 50: 115–135. Citat segons Nelkin (2025), «Moral Luck», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/moral-luck/)
- Williams, B. (1981). «Persons, Character and Morality». A *Moral Luck*. Cambridge University Press. Citat segons Jollimore (2026), «Impartiality», *Stanford Encyclopedia of Philosophy*. [Entrada](https://plato.stanford.edu/entries/impartiality/)

Cada tractat de [`versiones/`](versiones/README.md) cita la resta de les seves fonts, amb les citacions literals acarades.
