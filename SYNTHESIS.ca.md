# Ètica comprovable · Síntesi

**v0.63** · [English](SYNTHESIS.md) · [Español](SYNTHESIS.es.md) · **Català** · [中文](SYNTHESIS.zh.md) · [Français](SYNTHESIS.fr.md) · [Deutsch](SYNTHESIS.de.md) · [日本語](SYNTHESIS.ja.md)

**On acaba la lògica i comença l'elecció. Estat després de la v0.63, 16 de desembre de 2026.**

Miquel Rodríguez Gámez · [Crèdits](README.ca.md#crèdits)

Aquest document resumeix, en llenguatge clar, què ha comprovat aquesta recerca, amb quines premisses val cada resultat i quines preguntes continuen obertes. El seu objectiu és mostrar **quins principis es contradiuen sols**, **quines actuacions se sostenen un cop triades unes premisses explícites** i **on cau la frontera —i on se solapen— allò objectiu i allò subjectiu en la moral**. Cada apartat enllaça amb les versions que guarden les demostracions, les auditories i les fonts. Els resultats principals es comproven junts a [`lean/Estudio.lean`](lean/Estudio.lean).

**Marc mínim de regles per a una societat oberta.** Sota les premisses de l'estudi, una societat lliure sosté cada pilar amb el mitjà més lleuger que funcioni: deixa preus, acords, idees debatibles i convivència quotidiana a la iniciativa, els acords voluntaris i la moral compartida, i reserva la llei només per a allò on això no basta. Aquest sòl mínim assegura reparació davant força, robatori i engany, tractes clars entre desconeguts, judicis amb proves que separin culpa i atzar, un operador identificable amb suport darrere de tot sistema autònom d'IA, i límits davant danys a tercers, violència i esgotament de béns comuns. Alhora, manté oberta l'entrada davant privilegis, càrtels i monopolis (amb xarxes obertes i canvi fàcil de proveïdor), deixa fora del mercat càrrecs públics, justícia, vides humanes i éssers sense contracte, sotmet els àrbitres a control recíproc, comptes clars, revocació i poques lleis amb caducitat, i millora en el temps amb pilots reversibles i segona oportunitat respectant allò vital. Sobre aquest sòl hi caben múltiples societats lliures ([v0.37](versiones/estudio_v37.md)–[v0.60](versiones/study_v60.md)), sempre dins la franja sana en què les garanties mínimes no sobrepassin la capacitat ciutadana d'auditar-les i amb frens equilibrats davant el creixement inercial del poder ([v0.53](versiones/estudio_v53.md), [v0.54](versiones/estudio_v54.md)).

## 1. La teoria

**Idees de partida.**
- La consciència és la capacitat de sentir i viure experiències. Mirar-se a un mateix n'és la part reflexiva.
- No tot ésser que sent pot respondre dels seus actes com a agent moral.
- Tenir voluntat pròpia exigeix poder triar el propi rumb, no tenir-ho tot sota control.
- Poder fer alguna cosa no dona dret a fer-la.
- Imaginar alguna cosa no és desitjar-la, aprovar-la ni fer-la. Comprendre el mal no exigeix viure'l ni cometre'l.

**El bé.** Inclou continuar existint com a ésser conscient, estar bé, decidir el propi rumb i conservar la integritat. L'estudi no ho redueix tot a una sola xifra ni suma el bé d'unes persones per compensar el mal fet a unes altres.

**La justícia.** Una societat és justa quan compleix quatre punts: ningú, tampoc qui mana, no imposa a un altre una càrrega sense una raó vàlida, la mateixa per a qualsevol en el seu lloc; el dany causat es repara; tots els seus membres tenen almenys un mínim acceptable d'oportunitats, sigui quin sigui el seu origen; i respecta les societats diferents de la pròpia, sense imposar-los la seva manera de viure. A partir d'aquí, cada societat decideix quantes oportunitats ofereix i què fa obligatori ([v0.62](versiones/study_v62.md)). Que una cosa beneficiï la majoria, que algú ho necessiti o que en sàpiga més no li dona per si sol autoritat sobre un altre. Aquí es distingeixen coses que se solen barrejar:
- defensar-se i sotmetre un altre;
- acceptar un acord de debò i cedir sense alternativa;
- no danyar i estar obligat a ajudar;
- tenir un deure i que un altre te'l pugui exigir per la força.

Triar un mal menor no dona dret a imposar-lo a ningú.

**Les cinc normes proposades.** La [v0.4](versiones/estudio_v04.md#22-núcleo-normativo-mínimo-propuesto) va plantejar cinc regles revisables:

- **N1. Importa qui sent.** El sofriment compta com a raó per reduir-lo, llevat de raons de pes en contra. El benestar i continuar vivint quan es desitja compten a favor.
- **N2. Sense privilegis per nom.** Sofriments iguals reben igual consideració: ningú val més només per ser qui és.
- **N3. No sotmetre un altre.** Ningú pot fer servir la vida d'un altre per als seus propis fins sense una justificació independent. Que sumi més per al grup no basta.
- **N4. Acords vàlids.** Un acord només val si qui accepta entén, decideix lliurement, pot dir que no i no perjudica drets de tercers.
- **N5. Defensa limitada.** És admissible defensar-se o defensar un altre dins de límits clars.

Són propostes explícites, no veritats demostrades. Les persones reals saben poc i poden poc; aquestes normes orienten, però no garanteixen que tothom coincideixi.

**Què no es pot negar (el nucli) i què continua sent proposta.** La [v0.33](versiones/estudio_v33.md) va separar allò que una moral coherent no pot negar sense manar a algú fer una cosa i la contrària alhora:
- poder fer alguna cosa, necessitar-la, saber-ne més, voler-la o veure-la com a mal menor no donen autoritat per si sols quan xoquen dues persones;
- un fi bo no justifica qualsevol mitjà;
- ningú té deure d'obeir títols enfrontats (primera meitat de N3);
- un acord imposat o que trepitja drets de tercers no val (N4);
- imaginar no és aprovar.

La [v0.34](versiones/estudio_v34.md) va mesurar l'abast real d'aquest nucli en quatre passos:
- **No obeir no basta per prohibir forçar:** passar de «no has d'obeir» a «ningú et pot obligar» exigeix afegir la regla pont «no forçar qui no té deure». La lògica sola sempre deixa cabre una moral sense cap deure.
- **Sense privilegis per nom:** creuar coherència amb el fet que els noms no importin ([v0.7](versiones/estudio_v07.md)) elimina el tirà únic i deixa sense desempatar els xocs totalment simètrics, però encara no obliga a la igualtat de fons (N2 continua a part).
- **Només obliga allò que es pot complir:** si ningú té deures impossibles, un ésser incapaç de seguir normes no és agent moral. Per tancar dilemes i promeses incompatibles cal exigir a més que dos deures es puguin complir junts.
- **Xocs entre persones diferents:** exigir que tothom pugui complir els seus deures alhora en el mateix món atrapa conflictes físics —com creuar alhora un pont estret— que la v0.33 no veia.

Tot la resta continua com a proposta explícita (què compta com a bé, N1, N2, N5, la regla de no forçar i l'amor pràctic de la [v0.36](versiones/estudio_v36.md)): negar-ho no produeix contradicció lògica, i sense un jutge comú cap proposta pot declarar-se «la millor coneguda» amb la seva pròpia vara.

**Les tres zones de la moral.** Comprovat com un únic sistema a la [v0.42](versiones/estudio_v42.md), el mapa separa tres terrenys:
- **Zona objectiva (no depèn del gust de ningú):** la lògica, que existeixi alguna veritat ([v0.27](versiones/estudio_v27.md)), els límits que impedeixen ordres contradictòries o impossibles ([v0.33](versiones/estudio_v33.md), [v0.34](versiones/estudio_v34.md)), i les conseqüències provades sobre cooperació sense sumar persones, decisió local davant centres adaptatius, repartiment de riscos, control del poder davant costos ciutadans, preus amb soroll i lliure entrada, lleis sobrants, defensa sense censura, raons públiques auditables, límits del codi digital, sostre ecològic amb prioritat vital, reforma reversible amb caducitat normativa, responsabilitat per sistemes autònoms d'IA, tensions entre protecció i transparència, frens mínims al creixement del poder amb els seus límits, precaució justa sense biaix de substrat davant ments incertes, límits a l'apropiació privada originària sobre recursos naturals, allò que una dada pot i no pot resoldre sobre una premissa, quan cal un poder obligatori, a quin Estat porta cada ordre de prioritats i quines mides d'Estat es poden descartar ([v0.35](versiones/estudio_v35.md)–[v0.60](versiones/study_v60.md)).
- **Zona de solapament (neix en subjectes, però fixa fets o lligams reals):** el sofriment i el benestar ([v0.4](versiones/estudio_v04.md), [v0.7](versiones/estudio_v07.md)), que només existeixen viscuts per algú però són reals t'agradin o no; els acords, la confiança i els vincles nascuts d'acceptació o dependència creada ([v0.24](versiones/estudio_v24.md), [v0.25](versiones/estudio_v25.md), [v0.41](versiones/estudio_v41.md)); la prudència amb allò que cadascú sap ([v0.22](versiones/estudio_v22.md), [v0.32](versiones/estudio_v32.md)); i la responsabilitat per dany, els fons compartits i la vigilància exercida pels afectats ([v0.38](versiones/estudio_v38.md)–[v0.40](versiones/estudio_v40.md)).
- **Zona subjectiva (on la lògica no decideix ni ha d'entrar):** els projectes de vida propis, a qui triar estimar i cuidar amb els propis mitjans sense danyar ningú ([v0.36](versiones/estudio_v36.md), [v0.41](versiones/estudio_v41.md)), donar més del que es deu, triar entre béns justos incompatibles ([v0.22](versiones/estudio_v22.md)) i comprometre's amb les normes amb contingut.

## 2. El mètode

No es busca donar la raó a l'estudi a qualsevol preu, sinó esbrinar en quines condicions funciona i on falla.

- **Classificar cada pas.** Es distingeix què és definició, què és premissa triada, què és teorema, què és contraexemple i què continua obert.
- **Buscar contraexemples.** Un contraexemple compleix gairebé totes les premisses i tot i així trenca la conclusió; així es veu quina premissa era indispensable.
- **Comprovar per ordinador.** Lean 4 verifica cada demostració i Python repassa els models finits cas per cas. Cada lliurament guarda la seva auditoria i el registre d'allò executat.
- **Portar el compte de les premisses.** La [v0.9](versiones/estudio_v09.md#7-registro-de-supuestos) va reunir tots els supòsits en una taula, que cada lliurament posterior amplia. La [v0.57](versiones/study_v57.md) contrasta 30 premisses de fet amb dades publicades. La [v0.58](versiones/study_v58.md) fa el mateix amb 15 preguntes de fet sobre quan cal un Estat; la [v0.59](versiones/study_v59.md), amb 17 sobre quin Estat; i la [v0.60](versiones/study_v60.md), amb 20 sobre la seva mida.
- **Separar teoremes generals de models esquemàtics.** Des de l'auditoria interna de la [v0.53](versiones/estudio_v53.md) es distingeixen explícitament els resultats estructurals generals (sense números fixos: lògica, vigilància en cicle, col·lapse per acumulació, separació culpa/reparació i condicions paramètriques de control, preus i subsidiarietat) dels models esquemàtics i llistes de criteris amb valors il·lustratius (`v0.37`–`v0.52`), que mostren coherència o contraexemples concrets però no demostren per si sols quins valors regeixen en el món real.

## 3. De les meves raons a les teves

Adonar-se que un altre pateix no obliga per si sol a evitar-ho: algú ho pot saber i tot i així triar danyar-lo. I que una opció convingui al conjunt no diu qui té dret a decidir per qui ([v0.6](versiones/estudio_v06.md)).

Si algú només parteix de cuidar el seu propi sofriment, ni la lògica, ni buscar els seus propis fins, ni canviar els noms li creen raons envers un altre ésser. Passar a preocupar-se pels altres exigeix afegir una premissa més ([v0.7](versiones/estudio_v07.md)). La [v0.9](versiones/estudio_v09.md) analitza quatre intents clàssics de fer aquest salt i fixa exactament quina premissa necessita cadascun.

La [v0.8](versiones/estudio_v08.md) va mostrar a més que cuidar del teu jo futur i cuidar d'un altre exigeixen el mateix tipus de pas lògic, i va precisar quatre casos pràctics:
- quan importa rescatar més persones;
- quan es pot suposar el permís per ajudar algú inconscient;
- quan el silenci val com a acceptació;
- quan preveure un problema obliga a actuar abans.

## 4. Danys de diferent gravetat

Com comparar danys molt diferents sense sumar persones com si fossin números? Sense regles extra, només és clar quina opció és pitjor quan empitjora alguna cosa sense millorar res. Si a més es vol impedir que força molèsties lleus pesin més que una mort, cal pagar un de tres preus ([v0.10](versiones/estudio_v10.md)):
- acceptar que prou molèsties lleus acaben superant un dany greu;
- marcar un salt brusc entre danys de diferent tipus;
- o acceptar que l'ordre de preferències no sempre s'encadena en línia recta.

Aquest salt entre tipus de dany funciona si es recolza en si el dany es pot compensar de debò ([v0.11](versiones/estudio_v11.md), [v0.12](versiones/estudio_v12.md)), sempre que pagui qui consent ([v0.13](versiones/estudio_v13.md)). Però té un límit: si una mort es mesura pels anys de futur que treu, les morts van canviant a poc a poc i la frontera es desfà; només resisteix si es mesura per la voluntat de continuar vivint ([v0.14](versiones/estudio_v14.md)).

D'altra banda, que hi hagi consciència a l'univers només val a través dels qui la viuen; donar-li un valor infinit a part fa que allò que deus a algú depengui d'éssers als quals el teu acte ni toca ([v0.15](versiones/estudio_v15.md)). I si només compten els danys propers en gravetat, sempre apareix algun menú on la teva elecció canvia segons quines altres opcions hi hagi presents ([v0.16](versiones/estudio_v16.md)).

## 5. Pactes i tercers

Si bastés amb l'acord lliure entre participants, un càrtel sense força ni engany seria vàlid. Per considerar-lo injust cal admetre que un pacte pot ser injust encara que cada acte per separat sigui lliure. Les quatre regles clàssiques que intenten frenar-lo tenen totes un preu ([v0.17](versiones/estudio_v17.md)):
- **No perjudicar tercers** també prohibiria la competència normal.
- **Exigir el preu de la competència** desincentiva inventar coses cares de crear.
- **El joc net** depèn de quines regles donis per bones d'entrada.
- **Prohibir pactes de preu** condemna per igual un càrtel i un sindicat.

## 6. Saber, dir i canviar d'opinió

**Què es pot saber** ([v0.18](versiones/estudio_v18.md)):
- Donar per cert tot allò que ningú ha refutat porta a acceptar alhora una afirmació i la seva contrària quan l'experiència no decideix.
- Un senyal només serveix de pista si apareix més sovint quan alguna cosa és veritat que quan és fals.
- Cadascú sap per experiència que sent, però cap experiment demostra amb certesa si un altre ésser sent; tractar amb precaució qui l'experiència no descarta és la regla segura més prudent.

**Explicar allò que se sap** ([v0.20](versiones/estudio_v20.md), [v0.29](versiones/estudio_v29.md)):
- El coneixement serveix a l'objectiu de qui el rep: ajuda a fer el bé o a fer dany.
- Per a qui decideix, conèixer tota la veritat mai és pitjor que ser enganyat (mentir és decidir en lloc seu), però una veritat solta entre creences falses li pot fer triar pitjor, i dir-la a un agressor pot danyar la seva víctima.
- Per a qui decideix bé, rebre informació gratis mai empitjora el resultat esperat, encara que pugui sortir malament en un cas concret.

**Canviar d'opinió** ([v0.21](versiones/estudio_v21.md)): mantenir una preferència només va contra la raó quan coneixes tota la veritat, l'altra opció serveix millor al teu propi fi i cap compromís previ et lliga.

## 7. Més vides

Que existeixin més consciències no fa millor el món automàticament. Que neixin noves vides millora el món —sense sumar el benestar d'unes persones amb el d'unes altres— quan la cooperació lliure millora els qui ja viuen, no empitjora ningú i les noves vides mereixen ser viscudes.

Aquest camí s'atura quan més gent deixa menys per a cadascú. A partir d'aquí, només sumar el benestar de tothom demana continuar afegint vides fins i tot empobrint cada persona. I afegir algú que no canvia la vida de ningú no és millor ni pitjor, però aquesta neutralitat no es pot tractar com a simple igualtat sense contradir-se ([v0.19](versiones/estudio_v19.md)).

## 8. Deures, cooperació, dany, poder i afectes

**Allò millor i allò degut** ([v0.22](versiones/estudio_v22.md), [v0.23](versiones/estudio_v23.md)):
- Allò millor en realitat pot no saber-se: amb deu miners atrapats en un de dos pous sense saber quin, allò degut és una acció segura que saps que no és la millor possible.
- Tres regles per ajudar donen resultats molt diferents: **no malbaratar** només obliga si no et costa res (no obliga a treure un nen d'un estany si et mulles); **fer allò que més suma** obliga fins i tot a llançar-se sobre una granada i no deixa espai a la generositat lliure; **posar un llindar** obliga a l'estany i no a la granada, però requereix triar on cau el tall.
- Si allò degut és coherent en afegir i treure opcions, defineix un «millor» únic i aquest «millor» retorna el mateix deure: la lògica sola no decideix quin va primer.

**Confiança i deures acceptats** ([v0.24](versiones/estudio_v24.md), [v0.25](versiones/estudio_v25.md)):
- Confiar en algú no basta per exigir-li alguna cosa per la força si no es veu què rep, però crea un deure callat de cura que es torna exigible en acceptar; i qui fa que un altre depengui d'ell ha de complir o avisar a temps.
- Acceptar que «existeixen deures» només descarta que tot sigui igual, però no decideix cap cas. Allò que un només es promet a si mateix ho pot deixar anar; lliguen els compromisos acceptats davant un altre.

**Llibertat personal davant evitar malbarataments** ([v0.35](versiones/estudio_v35.md)):
- Si dues persones s'entremeten en allò que fa l'altra, protegir la seva esfera privada (N3) xoca amb evitar resultats pitjors per a tots dos. Basta que una sigui tolerant perquè no hi hagi bucle.
- Un acord voluntari (N4) permet cooperar sense imposicions, però es trenca si no hi ha compromís real. I si allò que cadascú vol canvia a l'inrevés segons allò que faci l'altre, les mateixes esferes privades xoquen entre si sense solució estable.

**L'amor pràctic com a proposta** ([v0.36](versiones/estudio_v36.md)):
- L'estudi adopta la cura voluntària envers tota consciència com a proposta explícita, subordinada a la justícia (N3–N4) i no deduïble per lògica.
- La cura mútua estabilitza la cooperació sense fer servir força i mou a ajudar més enllà d'allò obligatori, però cuidar en solitari davant un egoista exposa a l'abús.
- Cap amor dona dret a imposar a algú «el seu bé» per la força, i ningú pot estar obligat a sentir un afecte involuntari, només a actuar amb cura.

**Decisions en grup i descentralització** ([v0.37](versiones/estudio_v37.md)):
- Sense acord de tothom, donar vet a qualsevol privilegia no canviar res, mentre que votar per majoria pot entrar en bucles on decideix qui fixa l'ordre de votació i pot perjudicar minories. Aquests bucles són possibles però molt rars: un cas en 253 eleccions reals ([v0.57](versiones/study_v57.md)).
- En el model, decidir en local funciona millor en assumptes propis quan els de prop en saben més, i permet marxar si alguna cosa va malament (N4). Els programes reals de descentralització donen resultats mixtos ([v0.57](versiones/study_v57.md)).
- Tot i així, allò local falla sol davant tres casos: danys a veïns sense vot (com contaminar un riu), béns compartits i minories atrapades sense sortida. Combinar autonomia local amb un sòl comú mínim supera tots dos extrems, mentre aquest sòl comú no es corrompi.

**Dany, reparació, previsibilitat i responsabilitat** ([v0.38](versiones/estudio_v38.md)):
- Mesurar el dany pel seu cost de reparació a preu de mercat aporta objectivitat en béns substituïbles, però falla si oblida el **dany moral** (que exigeix reconeixement sincer, no només diners), si taxa lesions segons el sou de la víctima (contra N2) o si posa un preu finit a la mort.
- Com que una mort no es pot desfer, el deure no és allò impossible, sinó mitigar i reconèixer la falta.
- Cap vara única no pot mesurar alhora allò que un controlava i el dany ocorregut per atzar: separar **culpa** (agreujada per la previsibilitat) i **deure de reparar** (lligat al dany real) resol la paradoxa.
- Fer servir el dany com a mitjà queda vetat (N3); un dany col·lateral previst només cap si no hi ha alternativa neta i és proporcionat, i tot i així deixa un dany real a reparar. Si algú lliura un mitjà a un tercer lliure i l'abús era previsible, tots dos responen sense eximir mai el tercer.

**Reparació social, accidents sense culpa i risc compartit** ([v0.39](versiones/estudio_v39.md)):
- En un accident imprevisible gran hi ha dos innocents (víctima i causant sense culpa): repartir el cop només entre ells arruïna almenys un dels dos, mentre que un fons comú entre els qui participen en aquella activitat repara el dany sense arruïnar ningú.
- Aquesta contribució es legitima per compartir l'activitat o un acord previ (N4), sense cobrar a tercers aliens (N3) ni culpar el grup; davant infortunis sense cap vincle compartit, ajudar depèn de les propostes (N1 o v0.36).
- El fons ha de cobrir només allò imprevisible: si paga igual les imprudències evitables, premia el descuit i empitjora tothom. I quan un culpable no pot pagar avui, un fons de suport que avança el pagament a la víctima mantenint el deute del culpable protegeix la víctima sense perdonar la falta ni substituir el reconeixement moral.

**Control de l'àrbitre i reciprocitat de la responsabilitat** ([v0.40](versiones/estudio_v40.md)):
- En qualsevol grup finit, vigilar només de dalt a baix deixa sempre un cim sense vigilància; perquè ningú es jutgi a si mateix cal un cicle de control recíproc (almenys dues instàncies).
- Si qui arbitra jutja els seus propis abusos o queda fora de la norma que exigeix als ciutadans, abusar li convé sempre; la responsabilitat ha de ser recíproca.
- Els contrapesos mutus frenen l'abús en solitari, però permeten que els vigilants pactin en secret si hi ha opacitat o si els afectats no els poden revocar. Només tancar el circuit amb transparència i revocació ciutadana deixa l'honestedat com a única sortida estable i retorna el seu avantatge a la subsidiarietat —amb el límit pràctic que apilar massa burocràcia costa més que la corrupció evitada.

**Vincles propers davant imparcialitat** ([v0.41](versiones/estudio_v41.md)):
- Cuidar primer dels teus encaixa amb regles iguals per a tothom: la regla «cadascú cuida especialment dels seus» no dona privilegis per nom propi.
- La línia pràctica separa l'**esfera privada** (fer servir el teu temps i recursos per als teus sense danyar ningú és legítim) del **càrrec comú** (afavorir algú proper amb menys mèrit des d'un lloc o fons comú és favoritisme injust i obliga a apartar-se del cas).
- Cap vincle autoritza a danyar un tercer innocent (N3). En repartir ajuda davant urgències extremes alienes, conciliar afecte i urgència exigeix triar un llindar explícit. I els deures especials legítims neixen de l'acceptació lliure o d'haver creat la dependència, mai d'etiquetes grupals imposades ni de complicitats nocives.

**Prova conjunta unificada i mapa de les tres zones** ([v0.42](versiones/estudio_v42.md)):
- Els set pilars de la v0.33 a la v0.41 s'han comprovat junts en un únic model no buit i sense sacrificar ningú per la suma del grup.
- Cap pilar no sobra: en una prova d'estrès de `128` combinacions, treure qualsevol dels set trenca un resultat concret i només la combinació completa passa totes les proves.
- Alhora, existeixen múltiples societats igualment vàlides que discrepen legítimament en llindars o acords, deixant provada la separació entre zona objectiva, zona de solapament i zona subjectiva.

**Dependència inicial, interdependència i tradicions no occidentals** ([v0.43](versiones/estudio_v43.md)):
- Ningú comença la vida signant contractes: exigir devolució immediata abandona infants petits i gent gran vulnerable, mentre l'obediència jeràrquica cega avala ordres nocives contra tercers. La reciprocitat diferida acotada per justícia (en diàleg amb la tradició confuciana i l'ètica comunitària africana) sosté totes les generacions sense exigir sotmetiment cec.
- Restringir la protecció a contractants o cooperadors deixa fora éssers que senten però no poden pactar ni cooperar (tancant el buit de la v0.19). Protegir per sintiència (N1 i no danyar budista) cobreix tots els qui senten amb protecció passiva sense imposar deures impossibles a qui no pot seguir normes.
- En béns compartits interdependents, una regla bilateral aïllada no veu el col·lapse per acumulació: un acte petit no trenca res tot sol, però força actes idèntics ensorren el sistema, exigint quotes sostenibles conjuntes. Si el dany creix des del primer acte, cadascun ja en causa una mica, i el límit compartit continua fent falta ([v0.57](versiones/study_v57.md)).
- El debat clàssic xinès entre Mozi (cura inclusiva) i Menci (arrel familiar) convergeix amb la v0.41: la cura gradual acotada per justícia evita alhora l'agressió tribal, l'esborrament de la família i el nepotisme en càrrecs comuns.

**Càlcul econòmic, diners i els seus límits** ([v0.44](versiones/estudio_v44.md)):
- **Amb regles justes i en béns materials, perdre capacitat de càlcul econòmic augmenta la incertesa i el malbaratament, i fa pitjor el món per als qui volen evitar escassetat i sofriment innecessaris.**
- En béns substituïbles amb escassetat canviant, guiar-se per senyals de preu malbarata estrictament menys que qualsevol pla fix sense preus; quan l'escassetat no canvia, aquest avantatge desapareix.
- Que hi hagi menys malbaratament és un fet descriptiu: per declarar pitjor o indesitjable un món sense càlcul econòmic cal afegir explícitament una premissa de valor (N1, «menys malbaratament de recursos útils és millor»); un cop afegida, la conclusió és objectiva per als qui la comparteixen.
- El preu sense límits morals té tres cegueses: aprova extraccions privades que col·lapsen béns comuns (v0.43), amplifica tant l'abús com el benestar segons el fi de qui calcula (v0.20), i deixa invisibles éssers sentents sense diners.
- Posar preu de mercat a càrrecs públics, impunitat legal, reconeixement moral o vides humanes trenca la imparcialitat (v0.41), la reciprocitat davant la llei (v0.40) i la dignitat (v0.38): els diners funcionen bé com a eina acotada dins d'un sòl comú just, no com a mesura universal de tot valor.

**Competència lliure, marge zero, monopolis i captura de l'àrbitre** ([v0.45](versiones/estudio_v45.md)):
- En béns replicables sense barreres legals, la competència en preus empeny el marge extraordinari cap a zero i amplia l'accés davant del monopoli; però mirar només la mitjana del marge enganya, perquè un monopoli (`+m`) compensat per una ruïna (`-m`) també dona mitjana zero.
- Retirar l'Estat elimina privilegis legals, però no impedeix tots els monopolis: costos fixos alts creen monopoli natural, l'efecte de xarxa concentra eleccions lliures i els càrtels voluntaris repliquen el monopolista ([v0.17](versiones/estudio_v17.md)).
- Forçar marge zero des del primer dia impedeix amortitzar invents costosos (`acceso = 0`); la competència dinàmica —marge temporal per inventar seguit de ràpida erosió al cost— supera en accés tant el marge zero forçat com el monopoli permanent amb una mitjana baixa però positiva (operar a cost des del dia u exigeix finançament previ a part).
- Un àrbitre impune converteix les barreres monopolístiques en guany mutu (captura regulatòria), mentre un mercat sense sòl comú col·lapsa béns compartits: cal unir lliure entrada amb un sòl comú mínim sota control recíproc, transparència i revocació ciutadana ([v0.40](versiones/estudio_v40.md)).

**Moral compartida, pressió social i criteri de llei sobrant** ([v0.46](versiones/estudio_v46.md)):
- En comunitats visibles on el fre moral i la reputació superen la temptació (`tent < m + rep`), les normes compartides sostenen la convivència sense llei coercitiva ni cost de vigilància; però la pressió social sola falla davant l'anonimat, el cost personal de boicotejar o sancionar, els rumors sense proves sobre innocents, les minories atrapades ([v0.37](versiones/estudio_v37.md)) i el col·lapse de béns compartits ([v0.43](versiones/estudio_v43.md)). El que compta és que la notícia viatgi, no que la comunitat sigui petita ([v0.58](versiones/study_v58.md)).
- On la moral compartida ja basta (`e < m`), posar una multa feble (`f ≤ e`) pot desplaçar el deure moral cap a un preu permès, reduir el compliment i agreujar el cost social, i una multa forta redundant malbarata gestió; només quan falta base moral (`m ≤ e`) una regla calibrada millora el balanç.
- Quan la complexitat legal supera la capacitat ciutadana d'auditoria (`K < L`), els ciutadans sols ja no poden vigilar i la col·lusió dels àrbitres torna a ser possible encara que existeixi revocació ([v0.40](versiones/estudio_v40.md)), tret que vigilants fiables revisin allò que el ciutadà no pot ([v0.57](versiones/study_v57.md)), mentre la paperassa fixa complexa expulsa petits competidors i protegeix els grans sense anomenar monopolis ([v0.45](versiones/estudio_v45.md)).
- Un criteri de quatre filtres independents —protegir tercers o béns comuns, insuficiència de la moral voluntària, balanç positiu de cost i claredat amb accés igualitari— separa objectivament les lleis sobrants d'un sòl legal mínim necessari, deixant els riscos preventius intermedis en la zona plural de cada societat ([v0.42](versiones/estudio_v42.md)).

**Paradoxa de la tolerància, tall de conducta i captura del censor** ([v0.47](versiones/estudio_v47.md)):
- No existeix paradoxa lògica quan la tolerància es formula com a llibertat igual i compatible per a tothom ([v0.34](versiones/estudio_v34.md)): vetar el sotmetiment (N5) conserva la convivència lliure, mentre tolerar el sotmetiment és incompatible amb la llibertat de la víctima i col·lapsa la societat oberta en temps finit davant qualsevol coerció activa (`L ≤ t * c`), igual que retallar llibertats pacífiques en nom de la defensa (`L ≤ t * r`).
- Separar opinions debatibles de força o incitació imminent sense marge de debat domina tots dos extrems: mentre el contraargument i l'opinió pública continguin la idea (`dano < arg + rep`), debatre costa `0` davant la censura (i prohibir opinions debatibles resulta llei sobrant a la [v0.46](versiones/estudio_v46.md)); davant coacció o perill imminent, la defensa legal acotada supera confiar només en el debat.
- Donar poder de vet a un àrbitre impune ([v0.40](versiones/estudio_v40.md)) o armat amb etiquetes vagues que superen la capacitat ciutadana de verificació (`K < V`, [v0.46](versiones/estudio_v46.md)) apaga la transparència, torna a fer possible la col·lusió `(corrupto, corrupto)` i indueix silenci sobre dissidents pacífics.
- Quatre requisits independents —conducta coactiva o imminent, prova pública i criteri clar, control recíproc amb revocació i proporcionalitat— separen la defensa legítima de la censura arbitrària; en la franja grisa preventiva, el llindar segons la solidesa institucional queda en el pluralisme raonable ([v0.42](versiones/estudio_v42.md)) i la crítica o distància social no coactiva en la llibertat privada.

**Experiències místiques, testimonis contradictoris i legitimació de governs** ([v0.48](versiones/estudio_v48.md)):
- Si una causa transcendent i un estat alterat de la consciència produeixen la mateixa vivència i el mateix relat ([v0.18](versiones/estudio_v18.md)), allò viscut no decideix entre tots dos, i multiplicar testimonis amb fisiologia o cultura comuna sense avantatge individual conserva exactament l'empat ([v0.26](versiones/estudio_v26.md)).
- Davant testimonis místics contradictoris, almenys un falla necessàriament, la intensitat subjectiva no desempata i l'experiència mística no pot conferir autoritat per si sola en cap moral coherent ([v0.33](versiones/estudio_v33.md)) ni composible ([v0.34](versiones/estudio_v34.md)).
- Legitimar governs en credencials místiques privades inauditables o en mandats sagrats irrevocables converteix el governant en jutge de la seva pròpia causa i deixa la porta oberta a la col·lusió `(corrupto, corrupto)` ([v0.40](versiones/estudio_v40.md)); només la raó pública verificable (`L ≤ K`, [v0.46](versiones/estudio_v46.md)) amb revocació ciutadana tanca el control.
- L'experiència mística encaixa plenament en la vida privada (sentit personal o compassió, [v0.36](versiones/estudio_v36.md)) i en comunitats espirituals que compleixin quatre condicions independents: adhesió voluntària, sortida lliure, sense coacció sobre tercers i separació respecte al càrrec públic ([v0.37](versiones/estudio_v37.md), [v0.42](versiones/estudio_v42.md)).

**Registres oberts sense àrbitre únic (blockchain i Bitcoin) i els seus límits davant el món físic** ([v0.49](versiones/estudio_v49.md)):
- En regles internes purament digitals (evitar doble despesa i fixar un topall d'emissió), Bitcoin i les cadenes públiques de blocs demostren amb fets que la verificació mecànica oberta bloqueja l'abús sense àrbitre únic impune ([v0.40](versiones/estudio_v40.md)) i ofereix una sortida creïble davant bloquejos o abusos monetaris ([v0.37](versiones/estudio_v37.md)).
- Des de dins del registre digital, un lliurament lliure complert i un engany o signatura sota amenaça presenten la mateixa signatura vàlida ([v0.18](versiones/estudio_v18.md)): connectar el codi al món físic reintrodueix un oracle humà vulnerable a abús i col·lusió ([v0.40](versiones/estudio_v40.md)), mentre sense frau el pagament directe estalvia costos i amb frau la mediació o dipòsit en garantia (*escrow*) redueix el dany.
- La seguretat sense Estat exigeix majoria honesta (`poderAtacante < poderHonesto`), es pot erosionar per costos fixos de validació o efecte de xarxa ([v0.45](versiones/estudio_v45.md), [v0.46](versiones/estudio_v46.md)) i continua cega davant el col·lapse de béns comuns físics ([v0.43](versiones/estudio_v43.md), [v0.44](versiones/estudio_v44.md)).
- Quatre condicions independents —fet digital intern, validació dispersa, externs coberts i voluntarietat— acoten quan basta el registre sense àrbitre; triar entre pagament irreversible i mediació davant riscos intermedis pertany al pluralisme i a la llibertat privada ([v0.42](versiones/estudio_v42.md)).

**Petjada vital, sostre sostenible, necessitats desiguals i regeneració voluntària** ([v0.50](versiones/estudio_v50.md)):
- Si viure amb benestar bàsic exigeix una petjada inevitable (`hVital > 0`), minimitzar contaminació a qualsevol preu sacrifica la vida fins i tot quan l'entorn absorbeix aquesta petjada sense col·lapsar; en un entorn ja net (`stock = 0`), deixar saldo negatiu és impossible i no pot ser deure universal sota «deure implica poder» ([v0.34](versiones/estudio_v34.md)), i exigir-ho sense topall esborra la línia entre obligació i generositat ([v0.22](versiones/estudio_v22.md)).
- Tanca la pregunta oberta de la [v0.43](versiones/estudio_v43.md): davant necessitats vitals desiguals sostenibles (`nA + nB ≤ u`, `u / 2 < nB`), la quota igualitària cega desprotegeix la persona més vulnerable, mentre prioritzar la subsistència sobre les emissions de luxe cobreix tots dos mínims sense col·lapse, i la regeneració activa (`reg > 0`) amplia el marge comú a `u + reg`.
- Separar excés nociu (deure de reparar), compliment just dins de quota i regeneració neta negativa (generositat supererogatòria que redueix sobrecàrregues prèvies, [v0.36](versiones/estudio_v36.md)) evita tant la permissivitat amb el dany com la ruïna d'innocents per deutes heretats ([v0.39](versiones/estudio_v39.md)).
- Substituir processos bruts per nets (`hL ≤ u < hS`) domina tant contaminar sense sostre com retallar benestar vital; els marges preventius verds extra queden en el pluralisme i la regeneració voluntària en la llibertat privada ([v0.42](versiones/estudio_v42.md)).

**Reforma prudent, caducitat normativa, portabilitat i segona oportunitat** ([v0.51](versiones/estudio_v51.md)):
- Sota incertesa, provar una reforma en una comunitat pilot amb marxa enrere (`cRev < (n * T - 1) * d`) acota pèrdues i evita la ruïna social davant d'imposar-la de cop a tota la societat, assumint un cost explícit de retard `(n - 1) * g` si resulta bona —i amb el límit invers de no demorar davant llindars irreversibles imminents ([v0.43](versiones/estudio_v43.md)).
- Fins i tot començant en un Estat mínim transparent (`L0 ≤ K`), acumular normes sense poda o amb poda insuficient (`p < a`) apaga la transparència per al ciutadà en temps finit i torna a fer possible la col·lusió ([v0.40](versiones/estudio_v40.md), [v0.46](versiones/estudio_v46.md)), mentre la poda cega perfora el sòl mínim: només la poda periòdica acotada al sòl mínim (`Lmin ≤ L0 ≤ K`, `a ≤ p`) preserva tots dos límits en tot instant `t`.
- Davant monopolis nascuts de l'efecte de xarxa ([v0.45](versiones/estudio_v45.md)), combinar interoperabilitat i portabilitat sense fricció (`cCambio = 0`) cancel·la l'avantatge de mida i retorna la competència per qualitat sense un regulador que fixi preus, mentre un cost de canvi residual manté el tancament i un estàndard tècnic pesat expulsa el petit innovador ([v0.46](versiones/estudio_v46.md)).
- Tancant el buit de la [v0.39](versiones/estudio_v39.md), en cobrar deutes a un culpable protegir el seu mínim vital i recobrar sobre l'excedent durant diversos períodes (`ing < T * (ing - mVital)`) recupera estrictament més diners fins i tot per a la víctima que un embargament asfixiant, i un horitzó finit de segona oportunitat evita el deute perpetu sense caure en el perdó cec; els terminis concrets de caducitat i segona oportunitat queden en el pluralisme raonable ([v0.42](versiones/estudio_v42.md)).

**Sistemes autònoms d'IA: operador responsable, creador i estatut moral** ([v0.52](versiones/estudio_v52.md)):
- Convertir una IA autònoma en persona jurídica a part amb capital limitat (`capIA < dano`) actua com a escut d'impunitat deixant dany sense reparar i exonerant l'operador ([v0.38](versiones/estudio_v38.md), [v0.39](versiones/estudio_v39.md)), i cap pagament automàtic sense reconeixement humà repara el dany moral; allò decisiu és exigir un operador identificable amb solvència o fons compartit d'activitat.
- Imposar tutela perpètua al laboratori creador castiga models oberts prudents davant abusos imprevisibles, expulsa amb el seu cost fix petits laboratoris blindant oligopolis ([v0.45](versiones/estudio_v45.md), [v0.46](versiones/estudio_v46.md)) i concentra poder unilateral ([v0.40](versiones/estudio_v40.md)); la regla per previsibilitat responsabilitza el creador per fallades o abusos previsibles sense eximir mai l'operador lliure.
- La responsabilitat civil d'operar una IA sobre tercers i l'estatut moral per precaució davant possible sintiència ([v0.18](versiones/estudio_v18.md), [v0.43](versiones/estudio_v43.md)) són eixos independents: imitar parla no atorga estatut moral a una eina actual i una eventual sintiència futura mereixeria protecció passiva al marge de figures societàries.
- L'exigència d'operador identificable amb suport supera els quatre filtres legals de la [v0.46](versiones/estudio_v46.md) (mentre la tutela obligatòria del laboratori resulta llei sobrant) i encaixa sense afegir pilars nous en el mapa de tres zones ([v0.42](versiones/estudio_v42.md)), deixant el llindar d'assegurança o fons previ obligatori al pluralisme raonable.

**Auditoria crítica i enduriment de supòsits ([v0.53](versiones/estudio_v53.md)):**
- En retirar els pagaments fixos `(2, 1, 4)` de la [v0.40](versiones/estudio_v40.md) i incloure el cost personal de verificar i mobilitzar-se (`costeOrg`), fins i tot amb transparència i revocació formals la dispersió de costos entre molts ciutadans (`D ≤ N * costeOrg`) torna a fer possible la col·lusió `(corrupto, corrupto)`; només abaratir la vigilància efectiva per sota de `D / N` restaura `(honesto, honesto)` com a únic equilibri (sempre que segueixin actives transparència i revocació).
- Retirar la suma interpersonal `u true + u false` oculta a la [v0.36](versiones/estudio_v36.md) (que preferia sacrificar una persona fins a `0` per inflar la suma) i substituir-la per cura no additiva (*leximin*) conserva l'anonimat, protegeix el pitjor situat davant qualsevol suma i manté `(false, false)` com a òptim únic i sortida del xoc de Sen sense sumar persones; a més evita que la cura unilateral caigui a `0` (`(true, true)` amb pagament `1`), revelant una estructura de caça del cérvol que demana coordinació mútua.
- En substituir la comparació extrema de la [v0.44](versiones/estudio_v44.md) (preus infal·libles davant pla immòbil) per preus amb soroll i plans adaptatius amb costos de gestió, els preus malbaraten menys si i només si cometen menys errors d'escassetat (a igual gestió), i preus distorsionats perden davant d'un pla adaptatiu: l'avantatge de la v0.44 depèn de la premissa empírica de coneixement dispers, no d'una impossibilitat lògica del pla.
- En creuar pilars separats a la [v0.42](versiones/estudio_v42.md), existeix un marc que preservi alhora garanties mínimes i transparència si i només si `Lmin ≤ K` (amb `K < Lmin` cap nivell de lleis compleix tots dos pilars); consolidar normes i ampliar la capacitat cívica d'auditoria trenquen la rigidesa lineal de la [v0.51](versiones/estudio_v51.md); i en substituir la tupla predefinida de la [v0.37](versiones/estudio_v37.md) per un centre adaptatiu amb cost d'observació `cObs`, la subsidiarietat només venç tots els seus rivals quan observar des del centre costa (`0 < cObs`) i el sòl comú costa menys que el dany que evita (`cSuelo < dVecino`).

**Frens mínims al creixement del poder i els seus límits ([v0.54](versiones/estudio_v54.md)):**
- Sense assumir «voluntat de l'Estat» ni maldat general, quatre mecanismes estructurals expandeixen poder o despesa: l'efecte trinquet en crisi quan les facultats d'emergència es retiren de manera incompleta (`r < e`, apagant la transparència en crisis finites); els privilegis concentrats amb costos dispersos (`B < C` però `costeLobby < B / m` i `C ≤ N * costeRes`, acumulant pèrdua neta sense suborn); l'atrinxerament en càrrecs sense límit de mandat (`rEntr > 0`, superant en temps finit qualsevol sanció fixa `s`); i la folgança pressupostària sota monopoli «tot o res» sense alternativa (`Cmin < B ≤ Vmax`, sense necessitat de robatori personal).
- Cada mecanisme admet un fre mínim comprovat —caducitat automàtica completa en emergències (`r = e`), regla de generalitat i equivalència fiscal, mandats acotats combinats amb responsabilitat recíproca posterior al càrrec, i referència comparada amb sortida creïble (`Calt + cSalida < Vmax`)—, i cada fre té un contramodel real si es torna rígid: prohibir respostes excepcionals o tallar-les en plena crisi activa empitjora el dany; generalitzar ajudes davant catàstrofes localitzades beneficioses (`C < B`) malbarata fons i les supermajories cegues bloquegen mesures útils; la hiperrotació multiplica la pèrdua d'experiència i limitar mandats sense rendició posterior incentiva l'abús en l'últim període (*lame duck*); i congelar a cegues l'aparell públic perfora el sòl mínim quan creixen necessitats bàsiques reals (`E0 < Lmin' ≤ K`), confirmant que l'objectiu és preservar una **franja sana plural** `[Lmin, K]` i no un punt únic immòbil.

**Consciència sota incertesa: escletxa de precaució, hipòtesis d'origen, pistes sense biaix biològic i precaució esglaonada ([v0.55](versiones/study_v55.md)):**
- Exigir una pista positiva trenca la seguretat epistèmica (`Estudio18.Segura`) tan bon punt algun món on l'ésser sent en manca, mentre retirar tot criteri de descart obliga qualsevol regla segura a protegir-ho tot; substituir el vet global `imita` per filtratge pista per pista impedeix que la parla imitada encegui la conducta genuïna, i separar `descartado`, `zonaDeDuda` i `pistaFiable` sota tres hipòtesis d'origen niades (`soloBiologia`, `organizacionExigente`, `organizacionAmplia`) situa amb honestedat la IA complexa actual a `zonaDeDuda` sota incertesa sobre l'origen.
- Aplicar un filtre anti-engany uniforme sobre parla, conducta flexible i indicadors interns anul·la les pistes fabricades, retira al robot simple preprogramat la precaució activa (`dudaSuave`) i permet a sistemes sense cos assolir `precaucionIntermedia` (una teoria fiable no biològica) i `precaucionAlta` (convergència de dues o més teories diagnòstiques independents que amplifiquen la raó de versemblança sobre la [v0.26](versiones/estudio_v26.md), mentre senyals empatats segueixen empatats).
- Puntuar el valor moral mitjançant pesos escalars `w * d` viola N2 davant sofriments iguals i permet que prou molèsties lleus superin qualsevol dany greu; en canvi, una escala ordinal de mesures (`NivelCuidado`) obliga a cuidar tot nivell no descartat fora de xocs reals, resol xocs inevitables estrictament per fermesa de l'evidència (amb empats cecs al substrat) i manté completament independents l'evitació del sofriment, la restricció de l'apagat/continuïtat ([v0.14](versiones/estudio_v14.md)), l'autonomia i l'agència moral ([v0.34](versiones/estudio_v34.md), [v0.43](versiones/estudio_v43.md)), junt amb plena ortogonalitat `4 × 2` respecte a la responsabilitat civil de l'operador ([v0.52](versiones/estudio_v52.md)).

**Propietat privada originària sobre recursos naturals: exclusió unilateral, clàusules d'escassetat, valor afegit i pluralisme just ([v0.56](versiones/study_v56.md)):**
- L'exclusió unilateral incondicional sobre un lloc natural finit no és conjuntament realitzable (`¬ Composible`) ni atorga permís per forçar tercers sota `NoForzarSinDeber` ([v0.34](versiones/estudio_v34.md)); arribar primer (`precedeLlegada`) compleix anonimat i asimetria formals però s'absté en empats simultanis i pot posposar necessitats vitals urgents dels qui arriben després, mentre cap cadena de `n` transferències netes esborra una apropiació inicial viciada (`origenLimpio = false`) i un únic despullament trenca la puresa històrica.
- La clàusula lockeana es compleix sota abundància però se satura inevitablement en tot estoc finit `S` després de `S / q` extraccions (`q ≥ 1`), comparar el resultat davant el caos (`bSin`) o davant alternatives cooperatives (`bComp`) inverteix el judici, l'acaparament sumptuari en un recurs vital trenca la subsistència mentre la prioritat vital cobreix tothom ([v0.50](versiones/estudio_v50.md)), i les extraccions aïllades col·lapsen el bé comú a `u + 1` sense límits sostenibles ([v0.43](versiones/estudio_v43.md)).
- Separar el valor natural no creat (`vNat`) del valor afegit pel treball (`vTrab`) prova que una quota acotada sobre l'escassetat pura deixa estrictament invariant l'incentiu a millorar i preserva el càlcul amb preus ([v0.44](versiones/estudio_v44.md)), mentre gravar millores o sobrevalorar per sobre de `vNat` destrueix la viabilitat del projecte i un taxador opac o impune torna a fer possible la col·lusió ([v0.40](versiones/estudio_v40.md), [v0.46](versiones/estudio_v46.md)); quatre requisits independents (`esRegimenLegitimo`) es compleixen igualment sota propietat acotada, ús privat amb renda natural i gestió comuna local dins el mapa de tres zones ([v0.42](versiones/estudio_v42.md)).

**Quant hi ha de cert en les premisses: evidència, vigilància de tot el sistema, confiança i dany gradual ([v0.57](versiones/study_v57.md)):**
- S'han contrastat 30 premisses de fet amb dades publicades: 10 se sostenen, 16 a mitges i 4 fallen com a regla general. Una dada pot refutar una premissa, mai el pas de les premisses a la conclusió. Un sol error refuta «sempre», un sol cas basta per a «pot passar» i «sol passar» queda obert fins a conèixer prou casos.
- Per sobre d'allò que un ciutadà pot vigilar (`K`), l'honradesa i la captura són totes dues possibles ([v0.46](versiones/estudio_v46.md)). Premsa, auditors i jutges poden apujar aquest sostre fins on arribi el millor vigilant fiable. Si tots estan capturats, torna a `K`; sense revocació, la col·lusió continua sent possible; i només vigilants amb amos diferents resisteixen la captura d'un amo qualsevol.
- Confiar sense promesa pot compensar en conjunt si allò retornat supera allò avançat, encara que algú no retorni res; una promesa acceptada ([v0.24](versiones/estudio_v24.md)) protegeix cada cas concret.
- Si el dany creix des del primer acte en lloc d'aparèixer a partir d'un llindar ([v0.43](versiones/estudio_v43.md)), cap quantitat és inofensiva: quant acceptar es decideix entre tots, i el límit compartit cal en tots dos casos.

**Quan cal un Estat: el buit, la reputació, els béns públics, els jutges i el control del poder ([v0.58](versiones/study_v58.md)):**
- Si es busca que ningú no guanyi fent mal a un altre, un poder obligatori cal exactament on els mitjans voluntaris (moral, exclusió i defensa limitada) deixen més casos sense cobrir dels que una societat accepta. Com de grans són els buits és un fet; quants casos acceptar és una elecció. Per unir dues societats n'hi ha prou amb el més gran dels seus dos poders, no amb la suma, i cada unitat de fre voluntari estalvia una unitat de poder.
- En un grup gran, la reputació falla perquè la notícia no viatja, no per la mida en si. Si la notícia arriba a un nombre fix de persones, la reputació deixa de bastar a partir d'una mida exacta. Si arriba a una de cada `c`, la condició `g * c < b * n` basta a qualsevol mida. I els grups que responen pels seus membres poden cobrir qualsevol població si els tractes futurs valen més que enganyar una vegada (`g < b * n`).
- Que ningú no paga voluntàriament allò que beneficia tothom val per a qui decideix per separat. Una promesa que només es cobra si signa prou gent, i que, si no, es retorna amb una prima, fa que l'únic resultat estable sigui assolir el seu mínim, sempre que aquest mínim valgui per a cadascú més del que costa. No reuneix res més enllà d'aquest mínim, i algú se'n pot beneficiar sense pagar.
- Un jutge acceptat acaba amb la venjança sense fer servir la força: amb una mesura comuna no queda res a respondre. I una xarxa de jutges que manté la pau no s'ha de convertir per força en un Estat: pot tancar sempre el mercat si i només si ningú no guanya més venent per sota del preu comú, o entrant-hi, que ignorant una resolució.
- A qui té aquest poder també cal controlar-lo. Si la temptació no disminueix amb el poder, totes dues coses són possibles alhora si i només si es pot controlar el poder més petit que basta. D'aquí surt la franja sana de la [v0.53](versiones/estudio_v53.md): el seu sòl és el buit més gran i el seu sostre, el poder més gran que es pot controlar.
- De 15 preguntes de fet contrastades amb estudis publicats, 2 parlen a favor de la necessitat, 3 en contra i 10 depenen de les condicions. Les dades no resolen la qüestió.

**Quin Estat: valors, qui paga, rivals i quantes mans ([v0.59](versiones/study_v59.md)):**
- La lògica no decideix quin Estat és desitjable, però sí que mostra on porta cada valor. Se'n comparen tres: un que només paguen els qui volen, un que protegeix tothom i un altre que a més garanteix un mínim. Si cap dels nombres en joc no és zero, qui posa primer no obligar ningú tria el primer; qui posa primer protegir i després no obligar, el segon; i qui posa primer el mínim, o just després de protegir, el tercer. Quanta gent hi ha a cada costat no canvia aquestes respostes: només importa a qui suma persones. Un Estat és el millor per a tots els valors només quan obligar no serveix de res o no cal.
- Quan només cadascú sap quant val per a ell la protecció, hi ha quatre coses que no caben juntes per sobre del valor més baix: que tothom en continuï gaudint, que mentir no convingui mai, que ningú no hi surti perdent i que es cobreixi el cost. Renunciar a qualsevol d'elles és una sortida, i cadascuna té el seu preu. Eximir qui objecta no dona a ningú motius per mentir si i només si el que aporta a canvi li costa el mateix que la quota.
- La protecció es pot pagar sense forçar ningú fins a un sostre exacte: allò que es deu per danys, l'escassetat natural que cadascú es queda, allò que tothom hi guanya com a mínim i allò que alguns donen per consciència. Per sobre, algú paga més que el que deu i el que hi guanya junts. I la protecció no pot viure de les multes: la sanció que cobreix tots els casos no recapta res.
- Prohibir un protector redueix les víctimes si i només si fa mal a més gent de la que només ell protegeix, i això val també per a l'Estat. Prohibir les conductes que fan mal és sempre almenys tan bo com prohibir tots els rivals, per a qui compta les víctimes i els inofensius prohibits.
- El que ha de ser una és la llei, no la mà que l'aplica. Amb `2 * t + 1` mans, de les quals `t + 1` han d'estar d'acord, s'aguanten `t` errades qualssevol: tres mans n'aguanten una, i una o dues no n'aguanten cap. Un poder dividit així pot cobrir a més buits que un sol poder controlat no podria. Però els diners que els ciutadans no poden retirar li treuen un fre.
- Fins a aquest sostre, N1–N5 no hi posen cap objecció, si l'escassetat natural es deu, si el que es deu es pot gastar a protegir i si no compta com a forçat qui hi guanya almenys el que paga. Per sobre, cobrar a qui no fa mal a ningú necessita una premissa més (joc net, un deure exigible de socors o una decisió entre iguals), i l'estudi no en tria cap. De 17 preguntes de fet contrastades amb estudis publicats, 8 es responen que sí, 3 que no i 6 depenen de les condicions.

**Quina mida d'Estat: fins, dades, funcions, despesa i límits ([v0.60](versiones/study_v60.md)):**
- Cada fi (seguretat, llibertat, igualtat, creixement o allò que vol cada persona) pot tenir la seva pròpia mida millor. Qualsevol mida entre la més baixa i la més alta és la millor per a algun valor que compti tots els fins, i tot el que queda fora és pitjor per a tots. Només queda una mida si tots els fins volen la mateixa. Una votació sí que en dona una: la que com a molt la meitat apujaria i com a molt la meitat abaixaria. Però si es voten alhora lleis i despesa, pot no haver-n'hi cap que resisteixi totes les votacions.
- Per a un sol fi, les dades descarten una mida només si mostren, més enllà del que explica l'error, una baixada en el camí cap a ella o una pujada després. Només en queda una si es van provar les mides contigües. Comparar països pot descartar la bona, perquè els països es diferencien en molt més que la mida.
- «Quantes funcions?» gairebé no té resposta que valgui per a tothom. «Quines?» en té una part: fer les que alleugen algú i no obliguen ningú, deixar les que obliguen algú i no alleugen ningú, i canviar cadascuna de les altres per una de millor, si n'hi ha. Això val si les funcions no depenen les unes de les altres. Si en depenen, una reforma a mitges pot ser pitjor que cap.
- El poder que cal per protegir no creix amb el nombre de persones, i els diners per garantir un mínim sí. Si hi ha costos fixos, cap percentatge de la renda no és el sòl exacte de dues poblacions. Pagar diverses funcions juntes no obliga més gent que pagar-les una a una, i sovint n'obliga menys, però també amaga millor les que no valen res.
- Un límit a la mida només funciona si no deixa sortida: amb un topall només a la despesa, la mateixa funció pot continuar com una ordre a altres, com a deute o fora del pressupost. Un topall al que la gent paga en total, pagui qui pagui, sí que la limita.
- De 20 preguntes de fet contrastades amb estudis publicats, 5 es responen que sí, 5 que no i 10 depenen de les condicions. Els països molt desenvolupats gasten a través de l'Estat entre el 21 % i el 58 % del PIB, i els estudis no es posen d'acord en la millor xifra. Cap font trobada no demostra una mida òptima per a un Estat sencer.

La pàgina [Cal un Estat?](STATE.ca.md) uneix aquestes tres parts en una resposta curta.

**Canvia la llengua les conclusions? ([v0.61](versiones/study_v61.md)):**
- L'estudi fixa què signifiquen les seves paraules clau. En les set llengües, deu d'elles tenen a més altres sentits corrents, i no són els mateixos en cada llengua: el català *poder* també vol dir «tenir permís», l'alemany *Autorität* vol dir prestigi i no comandament, i el castellà *conciencia* també vol dir consciència moral. Cada resultat es llegeix amb la paraula que fa servir la seva pròpia frase en cada llengua. Llegida amb tots els sentits d'aquesta paraula (la lectura àmplia), canvien tres resultats. No canvia la lògica, sinó el que diu la frase.
- Amb la lectura àmplia, «deure implica poder» deixa de descartar deures impossibles en cinc de les set llengües, perquè la paraula per a «poder» també vol dir «tenir permís», i això ja ho dona qualsevol moral coherent. Els diccionaris defineixen el castellà *poder* i el xinès 能 només com a «ser capaç», i allà el resultat es manté. En l'ús corrent, el castellà *poder* també dona permís, però la Real Academia no recull aquest sentit en el verb; si es compta, el castellà s'afegeix a les altres cinc. En les altres, «un ésser incapaç de seguir normes no és agent moral» només se segueix quan «poder» vol dir «ser capaç».
- En castellà, català i francès, amb la lectura àmplia, la cura voluntària envers tot ésser «amb consciència» abasta també éssers que segueixen normes i no senten res.
- Els títols enfrontats que «donen autoritat» fan incoherent una moral només si autoritat vol dir comandament. Amb la lectura àmplia, també com a prestigi, no ho fan, i l'alemany *Autorität* no té cap sentit de comandament.
- Dos resultats més canviarien només amb una altra redacció o una altra lectura d'una entrada. Amb la lectura àmplia, el silenci comptaria com a consentiment en català i francès si l'estudi hi fes servir la paraula per a consentiment en lloc de la paraula per a acceptació. I «poder fer alguna cosa no dona dret a fer-la» seria falsa en català si *dret* volgués dir també capacitat. On les paraules per a «poder» i «dret» comparteixen un sentit (en totes les llengües llevat del castellà i el xinès), llegir-les totes dues amb ell fa falsa aquesta frase.
- Els altres resultats es mantenen amb qualsevol sentit, perquè les seves proves no fan servir el que vol dir la paraula. Avalen aquestes lectures 209 files de set diccionaris, amb el número de cada sentit: cinc se citen literalment, i la Real Academia i Merriam-Webster es resumeixen.

**Què fa justa una societat? ([v0.62](versiones/study_v62.md)):**
- La definició de quatre punts de l'apartat 1 es pot complir, i cap punt no sobra: per a cadascun hi ha una societat que compleix els altres tres i hi falla. Els noms no compten: canviar qui és qui mai no canvia el veredicte.
- Hi ha quatre raons vàlides per imposar una càrrega: la persona la va acceptar de debò; frena, dins d'uns límits, un dany que ella causa o amenaça de causar; repara, dins d'uns límits, un dany que va causar ella o una activitat que comparteix; o és una aportació comuna de la seva pròpia societat, que no passa del llindar fixat i li deixa el que és vital. Cuidar qui no pot decidir seria la cinquena, i aquí és només una hipòtesi.
- Es compara amb altres idees en els mateixos 18 casos. Mirar només la suma accepta sacrificar una persona. Mirar només qui està pitjor prohibeix ajudar els teus amb els teus mitjans. Prohibir només la força accepta un «ho prens o et quedes sense el que és vital». Posar-se en el lloc de l'altre no frena el fanàtic que acceptaria també per a si mateix la càrrega que imposa. Els casos els va triar l'estudi, i quatre no es recolzen en les seves premisses: mostren si la definició encaixa, no si és la veritable.
- «Acceptable» vol dir poder dir que no: qui rebutja una oferta en conserva una altra que paga el que és vital. Una part ja la demana la regla dels acords vàlids, i la resta és una premissa nova. Si cada societat pogués fixar el mínim en zero, no demanaria res. Si s'exigissin les mateixes oportunitats per a tothom, una família no podria ajudar els seus.
- Qualsevol llindar del que és obligatori és compatible amb la justícia, i apujar-lo, amb les mateixes càrregues, mai no torna injusta una societat justa. Els quatre punts no en depenen.
- Respectar altres societats és el primer punt aplicat als de fora. La definició està feta perquè es pugui exigir sempre, faci obligatori el que faci cadascuna a casa seva. Criticar es pot, i també frenar, dins d'uns límits, qui fa mal a altres.
- De la societat model de la [v0.42](versiones/estudio_v42.md) es van poder comprovar dues peces: què cobra el fons comú i com es paga la víctima. Totes dues compleixen els punts 1, 2 i 4. De les oportunitats no en diu res, així que en aquesta part és justa si, i només si, els seus membres poden dir que no.
- Una conseqüència incòmoda: segons aquesta definició, una societat que abandona una persona adulta que no es pot valer no és injusta, sinó poc solidària. El punt 3 demana oportunitats, i aquella persona no les pot fer servir. Qui ho trobi poc està demanant un cinquè punt.

**Parlar com una persona demostra que se sent? El test de Turing ([v0.63](versiones/study_v63.md)):**
- Superar la prova demostra que se sent només si ningú no pot superar-la sense sentir, i suspendre-la demostra el contrari només si ningú que senti no pot suspendre-la. Un nadó i un gos suspendrien. Que alguna cosa pugui superar-la sense sentir és un supòsit: el rebutja qui sosté que sentir és simplement comportar-se així.
- Superar-la tampoc no és sempre un indici. Dins d'un mateix grup, si superar-la compta a favor, suspendre-la compta en contra. On tothom la supera, o tothom la suspèn, la prova no diu res.
- Si es jutgen alhora persones i màquines que van aprendre a parlar per imitació, superar-la compta a favor només si les persones la superen més sovint que les màquines que no senten, i en contra si la superen menys. El que aleshores ajuda a endevinar és qui és una persona. Com millor és la imitació, menys diu a favor.
- Superar-la o suspendre-la no canvia, per si sol, la cura que es deu. La prudència davant la IA actual ve de no poder descartar que senti, no de que parli bé. Una parla que no s'hagués après dels qui senten sí que comptaria com a senyal.

## 9. La intuïció com a indici

Una intuïció només serveix com a pista d'una veritat si encerta més allà on aquesta veritat es compleix. Si brolla només de l'evolució o la cultura sense seguir la veritat, no compta com a prova per molta gent que coincideixi. Només serveix si el seu origen segueix la veritat, si hi respon a part del seu origen o si coincideixen fonts independents —i res d'això es comprova fent servir només més intuïcions ([v0.26](versiones/estudio_v26.md)).

## 10. Déu, la veritat i el bé

- **Sobre Déu** ([v0.27](versiones/estudio_v27.md)–[v0.29](versiones/estudio_v29.md)): ni la seva existència ni la seva impossibilitat estan demostrades. El mal no contradiu un Déu bo si criatures lliures poden triar malament; saber-ho tot no exigeix ficar totes les veritats en un sol conjunt; i pensar en un ésser que no pot faltar no decideix si existeix o falta. No poder negar Déu tampoc prova que existeixi. Que hi hagi béns objectius encaixa millor amb Déu que amb negar tot valor, però no millor que amb un bé real sense Déu. **L'estudi no afirma ni nega Déu.**
- **Veritat i deducció** ([v0.27](versiones/estudio_v27.md), [v0.28](versiones/estudio_v28.md)): negar que existeixi alguna veritat es contradiu sol. Deduir treu conseqüències noves d'allò que ja saps, però no fabrica les primeres premisses; passar d'un bé objectiu a un deure objectiu necessita un pont explícit (aquí, N1 a N5).
- **Què vol dir «bo» i «allò millor»** ([v0.29](versiones/estudio_v29.md)–[v0.32](versiones/estudio_v32.md)):
  - Que allò bo sigui millor que allò dolent no converteix en bo el mal menor ni assegura que existeixi una opció perfecta per sobre de totes.
  - Exigir que «tot allò millor sigui bo» esborra el mal menor i acaba anomenant bo allò menys dolent quan només hi ha opcions dolentes.
  - Convé separar «el millor bé conegut» (sempre bo, encara que pot no existir si hi ha empats o béns incomparables) d'«allò menys dolent entre allò conegut» (que canvia tan bon punt coneixes alguna cosa millor). El judici continua sent objectiu si fa servir la mateixa vara per a tothom, encara que cada persona conegui opcions diferents.

## 11. Allò que queda obert

- Triar entre el salt entre gravetats, la dependència del menú o la suma en comparar danys diferents.
- Justificar el pas de les raons pròpies a les alienes sense afegir premisses discutibles.
- El valor moral de les vides futures possibles, com traçar empíricament la línia entre necessitat vital i consum prescindible segons clima i cultura, i com mesurar capacitats reals d'absorció en ecosistemes no lineals.
- Com decidir amb prudència sota incertesa i on fixar el llindar entre ajudar i sacrificar-se.
- Una via envers veritats morals diferent de la intuïció.
- Quin pes inicial donar a cada hipòtesi sobre Déu i com llegir exactament «bo» davant «millor».
- Com triar entre diverses opcions bones que empaten o no es deixen comparar en una sola escala, i com valorar la proporcionalitat d'un dany col·lateral sense una mesura única.
- Com justificar la regla pont de «no forçar qui no té deure» i què fer en empats simètrics quan no actuar té cost.
- Si una màquina pot parlar del que sent sense haver-ho après dels qui senten, com comprovar-ho, i si sentir és alguna cosa més que comportar-se d'una certa manera ([v0.63](versiones/study_v63.md)).
- Si un culpable mereix res més que reparar el que va fer; qui fixa el llindar del que és obligatori, i com; qui jutja que un dany es frena «dins d'uns límits», sobretot entre societats; com mesurar una alternativa real en un país; i on comença i on acaba la cura de qui no pot decidir ([v0.62](versiones/study_v62.md)).
- Si una altra persona, altres diccionaris (el Wikcionario, per exemple, sí que dona a *poder* un sentit de permís), les paraules que el registre encara no cobreix («acceptació», el verb «forçar») i les altres vuit llengües agruparien els sentits d'una altra manera ([v0.61](versiones/study_v61.md)).
- Quina és la millor mida de l'Estat per a cada fi en un país real, fins a quin punt les funcions públiques depenen les unes de les altres, com mesurar el que les normes costen a la gent, pagui qui pagui, i com provar mides contigües sense fer mal a ningú ([v0.60](versiones/study_v60.md)).
- Quanta gent deixa sense cobrir, obliga a pagar o deixa per sota d'un mínim cada mena d'Estat; quant suma l'escassetat natural i quina part és natural de debò; i quina premissa, si n'hi ha cap, permet cobrar per sobre del sostre a qui no fa mal a ningú ([v0.59](versiones/study_v59.md)).
- Com mesurar els buits d'una societat real abans d'intentar tancar-los, i si allò que funciona en un laboratori, un mercat o una vall funciona en un país ([v0.58](versiones/study_v58.md)).
- Com mesurar allò que pot vigilar un ciutadà, un diari o un tribunal, si la captura depèn del sostre del ciutadà o del sostre de tot el sistema, i si allò observat en uns pocs països val en d'altres ([v0.57](versiones/study_v57.md)).
- Com auditar i valorar amb netedat l'escassetat natural pura sense captura ni excés burocràtic quan els preus barregen sòl i millores, com reparar desposseïments històrics quan ja no viuen víctimes ni perpetradors originals sense obrir inestabilitat perpètua, i com coordinar rendes i topalls transfronterers sobre béns comuns globals sense crear una autoritat mundial sense control ([v0.56](versiones/study_v56.md)).
- Quina hipòtesi sobre l'origen de la consciència (`soloBiologia`, `organizacionExigente` o `organizacionAmplia`) regeix a la realitat, com auditar si indicadors interns en futures arquitectures d'IA van sorgir de manera genuïna i no com a artifici d'entrenament o avaluació, i com calibrar en cada societat plural els llindars entre `dudaSuave` i `precaucionIntermedia` ([v0.55](versiones/study_v55.md)).
- Com calibrar empíricament la taxa d'atrinxerament davant la corba d'aprenentatge en diferents càrrecs públics, com evitar el bloqueig partidista en renovar una emergència real sense buidar la caducitat automàtica, com abaratir la sortida territorial per a persones amb menys recursos i com auditar pressupostos en serveis sense referent comparable proper ([v0.54](versiones/estudio_v54.md)).
- Com dissenyar intermediaris d'auditoria cívica (premsa, organismes independents, alertes automàtiques) que abaixin el cost ciutadà de vigilar (`costeOrg`) sense obrir nous focus de captura, com sortir de trampes de coordinació sota cura no additiva sense força ni autosacrifici, com mesurar empíricament els errors de preus davant plans adaptatius en mercats distorsionats i com actuar quan les garanties tècniques necessàries sobrepassen temporalment la capacitat ciutadana d'auditoria ([v0.53](versiones/estudio_v53.md)).
- Com traçar a la pràctica els casos dubtosos entre accident imprevisible i imprudència, com auditar en incidents d'IA quina part prové del disseny base i quina del desplegament, com gestionar monopolis naturals físics d'infraestructura única (on no basta la portabilitat digital) sense captura ni ofegar la innovació, com calibrar empíricament els terminis de caducitat normativa, els costos de reversió i on deixa de bastar la confiança informal, com estimar en casos límit quan una campanya encara pacífica amenaça la solidesa institucional o sobrepassa el contraargument públic, quins mecanismes de consens obert minimitzen alhora concentració i impacte sobre béns comuns i com dissenyar oracles resistents a suborns, i la frontera pràctica entre assumpte local i efecte sobre tercers.

## 12. Com llegir el detall

Cada lliurament, a [`versiones/`](versiones/README.md), inclou quatre peces:
- el **desenvolupament**, amb la pregunta, els models, els resultats i les seves fonts;
- l'**auditoria**, amb les premisses de cada resultat i què falla en retirar-les;
- les **proves** en Python;
- i el **registre** d'allò executat.

Les demostracions en Lean són a [`lean/`](lean/Estudio.lean). El [README](README.ca.md) recull les fonts principals.
