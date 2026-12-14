# Éthique vérifiable · Synthèse

**v0.57** · [English](SYNTHESIS.md) · [Español](SYNTHESIS.es.md) · [Català](SYNTHESIS.ca.md) · [中文](SYNTHESIS.zh.md) · **Français** · [Deutsch](SYNTHESIS.de.md) · [日本語](SYNTHESIS.ja.md)

**Où finit la logique et où commence le choix. État après la v0.57, 14 décembre 2026.**

*Paternité et reconnaissance : recherche de Miquel Rodríguez Gámez (`ooMike1`), rendue possible grâce à l'apport indispensable de l'intelligence artificielle et à l'effort de tous les scientifiques, philosophes et penseurs qui ont apporté ou tenté d'apporter de la connaissance à l'humanité.*

Ce document résume, en langage clair, ce que cette recherche a vérifié, sous quelles prémisses chaque résultat vaut et quelles questions restent ouvertes. Son objectif est de montrer **quels principes se contredisent eux-mêmes**, **quelles actions tiennent debout une fois choisies des prémisses explicites** et **où passe la frontière — et où se chevauchent — l'objectif et le subjectif dans la morale**. Chaque section renvoie aux versions qui conservent les démonstrations, les audits et les sources. Les résultats principaux sont vérifiés ensemble dans [`lean/Estudio.lean`](lean/Estudio.lean).

**Cadre minimal de règles pour une société ouverte.** Sous les prémisses de l'étude, une société libre soutient chaque pilier par le moyen le plus léger qui fonctionne : elle laisse les prix, les accords, les idées débattables et la vie quotidienne à l'initiative, aux accords volontaires et à la morale partagée, et réserve la loi uniquement là où cela ne suffit pas. Ce socle minimal garantit la réparation face à la force, au vol et à la fraude, des échanges clairs entre inconnus, des procès fondés sur des preuves séparant faute et hasard, un opérateur identifiable doté d'une garantie derrière tout système autonome d'IA, ainsi que des limites face aux dommages causés aux tiers, à la violence et à l'épuisement des biens communs. En même temps, il garde l'entrée ouverte face aux privilèges, aux cartels et aux monopoles (avec des réseaux ouverts et un changement facile de fournisseur), laisse hors du marché les charges publiques, la justice, les vies humaines et les êtres sans contrat, soumet les arbitres à un contrôle réciproque, des comptes clairs, la révocation et peu de lois assorties d'une caducité, et s'améliore dans le temps grâce à des pilotes réversibles et à une seconde chance respectant l'essentiel vital. Sur ce socle tiennent de multiples sociétés libres ([v0.37](versiones/estudio_v37.md)–[v0.57](versiones/study_v57.md)), toujours dans la bande saine où les garanties minimales ne dépassent pas la capacité citoyenne de les auditer et avec des freins équilibrés face à la croissance inertielle du pouvoir ([v0.53](versiones/estudio_v53.md), [v0.54](versiones/estudio_v54.md)).

## 1. La théorie

**Idées de départ.**
- La conscience est la capacité de sentir et de vivre des expériences. Se regarder soi-même en est la part réflexive.
- Tout être qui ressent ne peut pas répondre de ses actes en tant qu'agent moral.
- Avoir une volonté propre exige de pouvoir choisir sa propre voie, non de tout avoir sous contrôle.
- Pouvoir faire quelque chose ne donne pas le droit de le faire.
- Imaginer quelque chose n'est ni le désirer, ni l'approuver, ni le faire. Comprendre le mal n'exige ni de le vivre ni de le commettre.

**Le bien.** Il inclut le fait de continuer d'exister en tant qu'être conscient, d'aller bien, de décider de sa propre voie et de préserver son intégrité. L'étude ne réduit pas tout à un chiffre unique et n'additionne pas le bien de certaines personnes pour compenser le mal fait à d'autres.

**La justice.** Elle exige un traitement impartial et pose une limite aux moyens. Qu'une chose profite à la majorité, que quelqu'un en ait besoin ou qu'il en sache davantage ne lui donne pas par soi seul autorité sur autrui. On distingue ici des choses que l'on mélange souvent :
- se défendre et soumettre autrui ;
- accepter un véritable accord et céder faute d'alternative ;
- ne pas nuire et être obligé d'aider ;
- avoir un devoir et qu'autrui puisse te l'imposer par la force.

Choisir un moindre mal ne donne pas le droit de l'imposer à qui que ce soit.

**Les cinq normes proposées.** La [v0.4](versiones/estudio_v04.md#22-núcleo-normativo-mínimo-propuesto) a formulé cinq règles révisables :

- **N1. Qui ressent compte.** La souffrance compte comme une raison de la réduire, sauf raisons de poids contraires. Le bien-être et le fait de continuer à vivre lorsqu'on le souhaite comptent en faveur.
- **N2. Sans privilèges de nom.** Des souffrances égales reçoivent une égale considération : personne ne vaut davantage du seul fait d'être qui il est.
- **N3. Ne pas soumettre autrui.** Nul ne peut utiliser la vie d'autrui pour ses propres fins sans une justification indépendante. Qu'un acte ajoute davantage pour le groupe ne suffit pas.
- **N4. Accords valables.** Un accord ne vaut que si celui qui accepte comprend, décide librement, peut dire non et ne lèse pas les droits de tiers.
- **N5. Défense limitée.** On peut se défendre ou défendre autrui dans des limites claires.

Ce sont des propositions explicites, non des vérités démontrées. Les personnes réelles savent peu et peuvent peu ; ces normes orientent, mais ne garantissent pas que tous s'accordent.

**Ce qui ne peut être nié (le noyau) et ce qui reste proposition.** La [v0.33](versiones/estudio_v33.md) a séparé ce qu'une morale cohérente ne peut nier sans ordonner à quelqu'un de faire une chose et son contraire à la fois :
- pouvoir faire quelque chose, en avoir besoin, en savoir plus, le vouloir ou le voir comme un moindre mal ne donnent pas autorité par eux seuls lorsque deux personnes entrent en conflit ;
- une bonne fin ne justifie pas n'importe quel moyen ;
- nul n'a le devoir d'obéir à des titres qui s'affrontent (première moitié de N3) ;
- un accord imposé ou qui piétine les droits de tiers ne vaut pas (N4) ;
- imaginer n'est pas approuver.

La [v0.34](versiones/estudio_v34.md) a mesuré la portée réelle de ce noyau en quatre étapes :
- **Ne pas obéir ne suffit pas à interdire de contraindre :** passer de « tu ne dois pas obéir » à « nul ne peut t'y obliger » exige d'ajouter la règle-pont « ne pas contraindre qui n'a pas de devoir ». La logique seule laisse toujours place à une morale sans aucun devoir.
- **Sans privilèges de nom :** croiser la cohérence avec le fait que les noms n'importent pas ([v0.7](versiones/estudio_v07.md)) élimine le tyran unique et laisse sans départage les conflits totalement symétriques, mais n'oblige pas encore à l'égalité de fond (N2 reste à part).
- **Seul oblige ce qui peut être accompli :** si nul n'a de devoirs impossibles, un être incapable de suivre des normes n'est pas un agent moral. Pour fermer la porte aux dilemmes et aux promesses incompatibles, il faut en outre exiger que deux devoirs puissent être accomplis ensemble.
- **Conflits entre personnes distinctes :** exiger que tous puissent accomplir leurs devoirs en même temps dans le même monde capture des conflits physiques — comme traverser en même temps un pont étroit — que la v0.33 ne voyait pas.

Tout le reste demeure une proposition explicite (ce qui compte comme bien, N1, N2, N5, la règle de ne pas contraindre et l'amour pratique de la [v0.36](versiones/estudio_v36.md)) : le nier ne produit pas de contradiction logique, et sans un juge commun aucune proposition ne peut se déclarer « la meilleure connue » selon sa propre mesure.

**Les trois zones de la morale.** Vérifiée comme un système unique dans la [v0.42](versiones/estudio_v42.md), la carte sépare trois terrains :
- **Zone objective (ne dépend du goût de personne) :** la logique, le fait qu'il existe quelque vérité ([v0.27](versiones/estudio_v27.md)), les limites qui empêchent des commandements contradictoires ou impossibles ([v0.33](versiones/estudio_v33.md), [v0.34](versiones/estudio_v34.md)), et les conséquences prouvées sur la coopération sans additionner les personnes, la décision locale face aux centres adaptatifs, le partage des risques, le contrôle du pouvoir face aux coûts citoyens, les prix bruités et la libre entrée, les lois superflues, la défense sans censure, les raisons publiques auditables, les limites du code numérique, le plafond écologique avec priorité vitale, la réforme réversible avec caducité des normes, la responsabilité pour systèmes autonomes d'IA, les tensions entre protection et transparence, les freins minimaux à la croissance du pouvoir avec leurs limites, la précaution sans biais de substrat face aux esprits incertains, les bornes à l'appropriation originelle des ressources naturelles et ce qu'une donnée peut ou non trancher sur une prémisse ([v0.35](versiones/estudio_v35.md)–[v0.57](versiones/study_v57.md)).
- **Zone de chevauchement (naît chez des sujets, mais fixe des faits ou des liens réels) :** la souffrance et le bien-être ([v0.4](versiones/estudio_v04.md), [v0.7](versiones/estudio_v07.md)), qui n'existent que vécus par quelqu'un mais sont réels qu'ils te plaisent ou non ; les accords, la confiance et les liens nés d'une acceptation ou d'une dépendance créée ([v0.24](versiones/estudio_v24.md), [v0.25](versiones/estudio_v25.md), [v0.41](versiones/estudio_v41.md)) ; la prudence avec ce que chacun sait ([v0.22](versiones/estudio_v22.md), [v0.32](versiones/estudio_v32.md)) ; et la responsabilité pour dommage, les fonds partagés et la surveillance exercée par les personnes concernées ([v0.38](versiones/estudio_v38.md)–[v0.40](versiones/estudio_v40.md)).
- **Zone subjective (où la logique ne décide ni ne doit entrer) :** les projets de vie personnels, qui choisir d'aimer et de protéger par ses propres moyens sans nuire à personne ([v0.36](versiones/estudio_v36.md), [v0.41](versiones/estudio_v41.md)), donner plus que ce qui est dû, choisir entre des biens justes incompatibles ([v0.22](versiones/estudio_v22.md)) et s'engager envers les normes dotées de contenu.

## 2. La méthode

On ne cherche pas à donner raison à l'étude à tout prix, mais à découvrir dans quelles conditions elle fonctionne et où elle échoue.

- **Classer chaque étape.** On distingue ce qui est définition, ce qui est prémisse choisie, ce qui est théorème, ce qui est contre-exemple et ce qui reste ouvert.
- **Chercher des contre-exemples.** Un contre-exemple remplit presque toutes les prémisses et brise pourtant la conclusion ; on voit ainsi quelle prémisse était indispensable.
- **Vérifier par ordinateur.** Lean 4 vérifie chaque démonstration et Python passe en revue les modèles finis cas par cas. Chaque livraison conserve son audit et le journal de ce qui a été exécuté.
- **Tenir le compte des prémisses.** La [v0.9](versiones/estudio_v09.md#7-registro-de-supuestos) a réuni toutes les hypothèses dans un tableau, que chaque livraison ultérieure complète. La [v0.57](versiones/study_v57.md) confronte 30 prémisses factuelles à des données publiées.
- **Séparer théorèmes généraux et modèles schématiques.** Depuis l'audit interne de la [v0.53](versiones/estudio_v53.md), on distingue explicitement les résultats structurels généraux (sans chiffres figés : logique, surveillance en cycle, effondrement par accumulation, séparation faute/réparation et conditions paramétriques de contrôle, prix et subsidiarité) des modèles schématiques et listes de critères à valeurs illustratives (`v0.37`–`v0.52`), qui montrent une cohérence ou des contre-exemples concrets mais ne démontrent pas par eux seuls quelles valeurs régissent le monde réel.

## 3. De mes raisons aux tiennes

Se rendre compte qu'un autre souffre n'oblige pas à soi seul à l'éviter : quelqu'un peut le savoir et choisir quand même de lui nuire. Et le fait qu'une option convienne à l'ensemble ne dit pas qui a le droit de décider pour qui ([v0.6](versiones/estudio_v06.md)).

Si quelqu'un part uniquement du souci de sa propre souffrance, ni la logique, ni la poursuite de ses propres fins, ni le changement des noms ne lui créent de raisons envers un autre être. Passer au souci des autres exige d'ajouter une prémisse de plus ([v0.7](versiones/estudio_v07.md)). La [v0.9](versiones/estudio_v09.md) analyse quatre tentatives classiques pour franchir ce pas et fixe exactement quelle prémisse chacune requiert.

La [v0.8](versiones/estudio_v08.md) a montré en outre que prendre soin de son moi futur et prendre soin d'autrui exigent le même type de pas logique, et a précisé quatre cas pratiques :
- quand il importe de secourir davantage de personnes ;
- quand on peut supposer la permission d'aider quelqu'un d'inconscient ;
- quand le silence vaut acceptation ;
- quand prévoir un problème oblige à agir avant.

## 4. Dommages de gravité différente

Comment comparer des dommages très différents sans additionner des personnes comme si elles étaient des nombres ? Sans règles supplémentaires, il n'est clair qu'une option est pire que lorsqu'elle empire quelque chose sans rien améliorer. Si l'on veut de plus empêcher qu'un assez grand nombre de désagréments légers pèse plus qu'une mort, il faut payer l'un des trois prix ([v0.10](versiones/estudio_v10.md)) :
- accepter qu'assez de désagréments légers finissent par dépasser un dommage grave ;
- marquer un saut net entre dommages de nature différente ;
- ou accepter que l'ordre des préférences ne s'enchaîne pas toujours en ligne droite.

Ce saut entre types de dommages fonctionne s'il s'appuie sur le fait que le dommage puisse être compensé pour de vrai ([v0.11](versiones/estudio_v11.md), [v0.12](versiones/estudio_v12.md)), pourvu que paie celui qui consent ([v0.13](versiones/estudio_v13.md)). Mais il a une limite : si une mort se mesure aux années d'avenir qu'elle retire, les morts varient petit à petit et la frontière se défait ; elle ne résiste que si on la mesure à la volonté de continuer à vivre ([v0.14](versiones/estudio_v14.md)).

Par ailleurs, le fait qu'il y ait de la conscience dans l'univers ne vaut qu'à travers ceux qui la vivent ; lui donner une valeur infinie à part fait dépendre ce que tu dois à quelqu'un d'êtres que ton acte ne touche même pas ([v0.15](versiones/estudio_v15.md)). Et si seuls comptent les dommages proches en gravité, il apparaît toujours un menu où ton choix change selon les autres options présentes ([v0.16](versiones/estudio_v16.md)).

## 5. Pactes et tiers

S'il suffisait d'un accord libre entre participants, un cartel sans force ni fraude serait valable. Pour le juger injuste, il faut admettre qu'un pacte peut être injuste même si chaque acte pris isolément est libre. Les quatre règles classiques qui tentent de le freiner ont toutes un prix ([v0.17](versiones/estudio_v17.md)) :
- **Ne pas nuire aux tiers** interdirait aussi la concurrence normale.
- **Exiger le prix de la concurrence** décourage d'inventer des choses coûteuses à créer.
- **Le jeu loyal** dépend des règles que l'on tient pour bonnes au départ.
- **Interdire les accords sur les prix** condamne pareillement un cartel et un syndicat.

## 6. Savoir, dire et changer d'avis

**Ce qui peut être su** ([v0.18](versiones/estudio_v18.md)) :
- Tenir pour vrai tout ce que nul n'a réfuté conduit à accepter à la fois une affirmation et son contraire lorsque l'expérience ne tranche pas.
- Un signal ne sert d'indice que s'il apparaît plus souvent quand quelque chose est vrai que quand il est faux.
- Chacun sait par expérience qu'il ressent, mais aucune expérience ne démontre avec certitude si un autre être ressent ; traiter avec précaution celui que l'expérience n'écarte pas est la règle sûre la plus prudente.

**Dire ce que l'on sait** ([v0.20](versiones/estudio_v20.md), [v0.29](versiones/estudio_v29.md)) :
- La connaissance sert l'objectif de qui la reçoit : elle aide à faire le bien ou à nuire.
- Pour celui qui décide, connaître toute la vérité n'est jamais pire qu'être trompé (mentir, c'est décider à sa place), mais une vérité isolée au milieu de croyances fausses peut le faire moins bien choisir, et la dire à un agresseur peut nuire à sa victime.
- Pour qui décide bien, recevoir gratuitement de l'information n'empire jamais le résultat attendu, même si cela peut mal tourner dans un cas concret.

**Changer d'avis** ([v0.21](versiones/estudio_v21.md)) : maintenir une préférence ne va contre la raison que lorsque tu connais toute la vérité, que l'autre option sert mieux ta propre fin et qu'aucun engagement préalable ne te lie.

## 7. Plus de vies

Le fait qu'il existe davantage de consciences ne rend pas automatiquement le monde meilleur. La naissance de nouvelles vies améliore le monde — sans additionner le bien-être de certaines personnes à celui d'autres — lorsque la coopération libre améliore la situation de ceux qui vivent déjà, n'empire celle de personne et que les nouvelles vies méritent d'être vécues.

Cette voie s'arrête lorsque davantage de monde laisse moins pour chacun. À partir de là, seule l'addition du bien-être de tous demande de continuer à ajouter des vies même en appauvrissant chaque personne. Et ajouter quelqu'un qui ne change la vie de personne n'est ni meilleur ni pire, mais cette neutralité ne peut être traitée comme une simple égalité sans se contredire ([v0.19](versiones/estudio_v19.md)).

## 8. Devoirs, coopération, dommage, pouvoir et affections

**Le meilleur et ce qui est dû** ([v0.22](versiones/estudio_v22.md), [v0.23](versiones/estudio_v23.md)) :
- Ce qui est le meilleur en réalité peut rester inconnu : avec dix mineurs piégés dans l'un de deux puits sans savoir lequel, ce qui est dû est une action sûre dont tu sais qu'elle n'est pas la meilleure possible.
- Trois règles pour aider donnent des résultats très différents : **ne pas gaspiller** n'oblige que si cela ne te coûte rien (n'oblige pas à sortir un enfant d'un étang si tu te mouilles) ; **faire ce qui additionne le plus** oblige même à se jeter sur une grenade et ne laisse aucune place à la générosité libre ; **fixer un seuil** oblige dans l'étang et non sur la grenade, mais demande de choisir où tombe la coupure.
- Si ce qui est dû est cohérent lorsqu'on ajoute et retire des options, il définit un « meilleur » unique et ce « meilleur » renvoie le même devoir : la logique seule ne décide pas lequel vient en premier.

**Confiance et devoirs acceptés** ([v0.24](versiones/estudio_v24.md), [v0.25](versiones/estudio_v25.md)) :
- Faire confiance à quelqu'un ne suffit pas à exiger quelque chose de lui par la force si l'on ne voit pas ce qu'il reçoit, mais crée un devoir tacite de soin qui devient exigible dès l'acceptation ; et qui amène autrui à dépendre de lui doit tenir parole ou prévenir à temps.
- Accepter qu'« il existe des devoirs » écarte seulement l'idée que tout revienne au même, mais ne tranche aucun cas. Ce que l'on ne promet qu'à soi-même, on peut le délier ; ce qui lie, ce sont les engagements acceptés devant autrui.

**Liberté personnelle face à l'évitement du gaspillage** ([v0.35](versiones/estudio_v35.md)) :
- Si deux personnes se mêlent de ce que fait l'autre, protéger sa sphère privée (N3) entre en conflit avec le fait d'éviter des résultats pires pour tous deux. Il suffit que l'une soit tolérante pour qu'il n'y ait pas de boucle.
- Un accord volontaire (N4) permet de coopérer sans impositions, mais se brise s'il n'y a pas d'engagement réel. Et si ce que chacun veut s'inverse selon ce que fait l'autre, les sphères privées elles-mêmes se heurtent sans solution stable.

**L'amour pratique comme proposition** ([v0.36](versiones/estudio_v36.md)) :
- L'étude adopte le soin volontaire envers toute conscience comme proposition explicite, subordonnée à la justice (N3–N4) et non déductible par la logique.
- Le soin mutuel stabilise la coopération sans recourir à la force et pousse à aider au-delà de l'obligatoire, mais prendre soin seul face à un égoïste expose à l'abus.
- Aucun amour ne donne le droit d'imposer à quelqu'un « son bien » par la force, et nul ne peut être obligé d'éprouver une affection involontaire, seulement d'agir avec soin.

**Décisions de groupe et décentralisation** ([v0.37](versiones/estudio_v37.md)) :
- Sans accord de tous, donner un veto à quiconque privilégie de ne rien changer, tandis que voter à la majorité peut entrer dans des boucles où décide celui qui fixe l'ordre du vote et peut léser des minorités. Ces boucles sont possibles mais très rares : un cas sur 253 élections réelles ([v0.57](versiones/study_v57.md)).
- Dans le modèle, décider au niveau local fonctionne mieux pour les affaires propres quand ceux qui sont proches en savent plus, et permet de partir si quelque chose va mal (N4). Les programmes réels de décentralisation donnent des résultats mitigés ([v0.57](versiones/study_v57.md)).
- Même ainsi, le local seul échoue face à trois cas : les dommages causés à des voisins sans droit de vote (comme polluer une rivière), les biens partagés et les minorités piégées sans sortie. Combiner autonomie locale et socle commun minimal surpasse les deux extrêmes, tant que ce socle commun ne se corrompt pas.

**Dommage, réparation, prévisibilité et responsabilité** ([v0.38](versiones/estudio_v38.md)) :
- Mesurer le dommage par son coût de réparation au prix du marché apporte de l'objectivité pour les biens substituables, mais échoue s'il oublie le **préjudice moral** (qui exige une reconnaissance sincère, pas seulement de l'argent), s'il tarife les lésions selon le salaire de la victime (contre N2) ou s'il met un prix fini à la mort.
- Comme une mort ne peut être défaite, le devoir n'est pas l'impossible, mais d'atténuer et de reconnaître la faute.
- Aucune mesure unique ne peut évaluer à la fois ce que l'on contrôlait et le dommage survenu par hasard : séparer **faute** (aggravée par la prévisibilité) et **devoir de réparer** (lié au dommage réel) résout le paradoxe.
- Utiliser le dommage comme moyen reste interdit (N3) ; un dommage collatéral prévu n'est recevable que s'il n'y a pas d'alternative propre et s'il est proportionné, et il laisse malgré tout un dommage réel à réparer. Si quelqu'un remet un moyen à un tiers libre et que l'abus était prévisible, tous deux répondent sans jamais exonérer le tiers.

**Réparation sociale, accidents sans faute et risque partagé** ([v0.39](versiones/estudio_v39.md)) :
- Dans un grand accident imprévisible, il y a deux innocents (victime et auteur sans faute) : répartir le coup uniquement entre eux ruine au moins l'un des deux, tandis qu'un fonds commun entre ceux qui participent à cette activité répare le dommage sans ruiner personne.
- Cette contribution se légitime par le partage de l'activité ou un accord préalable (N4), sans faire payer des tiers étrangers (N3) ni blâmer le groupe ; face aux infortunes sans aucun lien partagé, aider dépend des propositions (N1 ou v0.36).
- Le fonds ne doit couvrir que l'imprévisible : s'il paie pareillement les imprudences évitables, il prime la négligence et aggrave la situation de tous. Et lorsqu'un coupable ne peut pas payer aujourd'hui, un fonds de garantie qui avance le paiement à la victime tout en maintenant la dette du coupable protège la victime sans pardonner la faute ni remplacer la reconnaissance morale.

**Contrôle de l'arbitre et réciprocité de la responsabilité** ([v0.40](versiones/estudio_v40.md)) :
- Dans tout groupe fini, surveiller uniquement de haut en bas laisse toujours un sommet sans surveillance ; pour que nul ne se juge lui-même, il faut un cycle de contrôle réciproque (au moins deux instances).
- Si celui qui arbitre juge ses propres abus ou reste hors de la norme qu'il exige des citoyens, abuser lui profite toujours ; la responsabilité doit être réciproque.
- Les contrepoids mutuels freinent l'abus solitaire, mais permettent aux surveillants de s'entendre en secret s'il y a opacité ou si les personnes concernées ne peuvent pas les révoquer. Seul le fait de fermer le circuit par la transparence et la révocation citoyenne laisse l'honnêteté comme unique issue stable et rend son avantage à la subsidiarité — avec la limite pratique qu'empiler trop de bureaucratie coûte plus cher que la corruption évitée.

**Liens proches face à l'impartialité** ([v0.41](versiones/estudio_v41.md)) :
- Prendre soin d'abord des siens s'accorde avec des règles égales pour tous : la règle « chacun prend particulièrement soin des siens » ne donne pas de privilèges par nom propre.
- La ligne pratique sépare la **sphère privée** (employer son temps et ses ressources pour les siens sans nuire à personne est légitime) de la **charge commune** (favoriser un proche moins méritant depuis un poste ou un fonds commun est un favoritisme injuste et oblige à se récuser dans ce dossier).
- Aucun lien n'autorise à nuire à un tiers innocent (N3). Lorsqu'on répartit l'aide face à des urgences extrêmes d'autrui, concilier affection et urgence exige de choisir un seuil explicite. Et les devoirs spéciaux légitimes naissent de l'acceptation libre ou du fait d'avoir créé la dépendance, jamais d'étiquettes de groupe imposées ni de complicités nuisibles.

**Test conjoint unifié et carte des trois zones** ([v0.42](versiones/estudio_v42.md)) :
- Les sept piliers de la v0.33 à la v0.41 ont été vérifiés ensemble dans un unique modèle non vide et sans sacrifier personne pour la somme du groupe.
- Aucun pilier n'est superflu : dans un test de résistance de `128` combinaisons, retirer l'un quelconque des sept brise un résultat concret et seule la combinaison complète passe tous les tests.
- En même temps, il existe de multiples sociétés tout aussi valables qui divergent légitimement sur des seuils ou des accords, établissant la séparation entre zone objective, zone de chevauchement et zone subjective.

**Dépendance initiale, interdépendance et traditions non occidentales** ([v0.43](versiones/estudio_v43.md)) :
- Personne ne commence sa vie en signant des contrats : exiger un retour immédiat abandonne jeunes enfants et personnes âgées vulnérables, tandis que l'obéissance hiérarchique aveugle cautionne des ordres nuisibles contre des tiers. La réciprocité différée bornée par la justice (en dialogue avec la tradition confucéenne et l'éthique communautaire africaine) soutient toutes les générations sans exiger de soumission aveugle.
- Restreindre la protection aux contractants ou coopérateurs laisse de côté des êtres qui ressentent mais ne peuvent ni pactiser ni coopérer (comblant la lacune de la v0.19). Protéger au titre de la sensibilité (N1 et non-nuisance bouddhiste) couvre tous ceux qui ressentent par une protection passive sans imposer de devoirs impossibles à qui ne peut suivre de normes.
- Dans les biens partagés interdépendants, une règle bilatérale isolée ne voit pas l'effondrement par accumulation : un petit acte ne brise rien seul, mais suffisamment d'actes identiques font s'écrouler le système, exigeant des quotas soutenables conjoints. Si le dommage croît dès le premier acte, chacun en cause déjà un peu, et la limite commune reste nécessaire ([v0.57](versiones/study_v57.md)).
- Le débat classique chinois entre Mozi (soin inclusif) et Mencius (racine familiale) converge avec la v0.41 : le soin graduel borné par la justice évite à la fois l'agression tribale, l'effacement de la famille et le népotisme dans les charges communes.

**Calcul économique, monnaie et ses limites** ([v0.44](versiones/estudio_v44.md)) :
- **Avec des règles justes et pour des biens matériels, perdre la capacité de calcul économique augmente l'incertitude et le gaspillage, et rend le monde pire pour ceux qui veulent éviter pénurie et souffrance inutiles.**
- Pour des biens substituables à rareté changeante, se guider par des signaux de prix gaspille strictement moins que n'importe quel plan fixe sans prix ; lorsque la rareté ne change pas, cet avantage disparaît.
- Qu'il y ait moins de gaspillage est un fait descriptif : pour déclarer pire ou indésirable un monde sans calcul économique, il faut ajouter explicitement une prémisse de valeur (N1, « moins de gaspillage de ressources utiles est meilleur ») ; une fois ajoutée, la conclusion est objective pour ceux qui la partagent.
- Le prix sans limites morales souffre de trois cécités : il approuve des extractions privées qui font s'effondrer des biens communs (v0.43), amplifie aussi bien l'abus que le bien-être selon la fin de qui calcule (v0.20), et laisse invisibles des êtres sensibles sans argent.
- Mettre un prix de marché sur les charges publiques, l'impunité légale, la reconnaissance morale ou les vies humaines brise l'impartialité (v0.41), la réciprocité devant la loi (v0.40) et la dignité (v0.38) : l'argent fonctionne bien comme outil borné à l'intérieur d'un socle commun juste, non comme mesure universelle de toute valeur.

**Concurrence libre, marge nulle, monopoles et capture de l'arbitre** ([v0.45](versiones/estudio_v45.md)) :
- Pour des biens reproductibles sans barrières légales, la concurrence par les prix pousse la marge extraordinaire vers zéro et élargit l'accès face au monopole ; mais regarder seulement la moyenne de la marge trompe, car un monopole (`+m`) compensé par une ruine (`-m`) donne aussi une moyenne nulle.
- Retirer l'État élimine des privilèges légaux, mais n'empêche pas tous les monopoles : des coûts fixes élevés créent un monopole naturel, l'effet de réseau concentre des choix libres et les cartels volontaires reproduisent le monopoleur ([v0.17](versiones/estudio_v17.md)).
- Forcer une marge nulle dès le premier jour empêche d'amortir des inventions coûteuses (`acceso = 0`) ; la concurrence dynamique — marge temporaire pour inventer suivie d'une érosion rapide vers le coût — surpasse en accès tant la marge nulle forcée que le monopole permanent avec une moyenne faible mais positive (opérer au coût dès le premier jour exige un financement préalable à part).
- Un arbitre impuni transforme les barrières monopolistiques en gain mutuel (capture réglementaire), tandis qu'un marché sans socle commun fait s'effondrer des biens partagés : il faut unir libre entrée et socle commun minimal sous contrôle réciproque, transparence et révocation citoyenne ([v0.40](versiones/estudio_v40.md)).

**Morale partagée, pression sociale et critère de loi superflue** ([v0.46](versiones/estudio_v46.md)) :
- Dans des communautés visibles où le frein moral et la réputation dépassent la tentation (`tent < m + rep`), les normes partagées soutiennent la vie commune sans loi coercitive ni coût de surveillance ; mais la pression sociale seule échoue face à l'anonymat, au coût personnel de boycotter ou de sanctionner, aux rumeurs sans preuves sur des innocents, aux minorités piégées ([v0.37](versiones/estudio_v37.md)) et à l'effondrement de biens partagés ([v0.43](versiones/estudio_v43.md)).
- Là où la morale partagée suffit déjà (`e < m`), imposer une amende faible (`f ≤ e`) peut déplacer le devoir moral vers un prix permis, réduire le respect de la norme et aggraver le coût social, et une amende forte redondante gaspille de la gestion ; ce n'est que lorsqu'une base morale fait défaut (`m ≤ e`) qu'une règle calibrée améliore le bilan.
- Lorsque la complexité légale dépasse la capacité citoyenne d'audit (`K < L`), les citoyens seuls ne peuvent plus contrôler et la collusion des arbitres redevient possible même s'il existe une révocation ([v0.40](versiones/estudio_v40.md)), sauf si des surveillants fiables contrôlent ce que le citoyen ne peut pas ([v0.57](versiones/study_v57.md)), tandis que la paperasserie fixe complexe expulse de petits concurrents et protège les grands sans nommer de monopoles ([v0.45](versiones/estudio_v45.md)).
- Un critère à quatre filtres indépendants — protéger des tiers ou des biens communs, insuffisance de la morale volontaire, bilan de coût positif et clarté avec accès égalitaire — sépare objectivement les lois superflues d'un socle légal minimal nécessaire, laissant les risques préventifs intermédiaires dans la zone plurielle de chaque société ([v0.42](versiones/estudio_v42.md)).

**Paradoxe de la tolérance, seuil de conduite et capture du censeur** ([v0.47](versiones/estudio_v47.md)) :
- Il n'existe pas de paradoxe logique lorsque la tolérance est formulée comme liberté égale et compatible pour tous ([v0.34](versiones/estudio_v34.md)) : interdire la soumission (N5) préserve la vie commune libre, tandis que tolérer la soumission est incompatible avec la liberté de la victime et fait s'effondrer la société ouverte en temps fini face à toute coercition active (`L ≤ t * c`), tout comme rogner des libertés pacifiques au nom de la défense (`L ≤ t * r`).
- Séparer les opinions débattables de la force ou de l'incitation imminente sans marge de débat domine les deux extrêmes : tant que le contre-argument et l'opinion publique contiennent l'idée (`dano < arg + rep`), débattre coûte `0` face à la censure (et interdire des opinions débattables relève de la loi superflue dans la [v0.46](versiones/estudio_v46.md)) ; face à une coercition ou à un danger imminent, la défense légale bornée surpasse le fait de ne compter que sur le débat.
- Donner un pouvoir de veto à un arbitre impuni ([v0.40](versiones/estudio_v40.md)) ou armé d'étiquettes vagues qui dépassent la capacité citoyenne de vérification (`K < V`, [v0.46](versiones/estudio_v46.md)) éteint la transparence, rend de nouveau possible la collusion `(corrupto, corrupto)` et induit le silence sur des dissidents pacifiques.
- Quatre exigences indépendantes — conduite coercitive ou imminente, preuve publique et critère clair, contrôle réciproque avec révocation et proportionnalité — séparent la défense légitime de la censure arbitraire ; dans la zone grise préventive, le seuil selon la solidité institutionnelle relève du pluralisme raisonnable ([v0.42](versiones/estudio_v42.md)) et la critique ou la mise à distance sociale non coercitive de la liberté privée.

**Expériences mystiques, témoins contradictoires et légitimation des gouvernements** ([v0.48](versiones/estudio_v48.md)) :
- Si une cause transcendante et un état altéré de la conscience produisent le même vécu et le même récit ([v0.18](versiones/estudio_v18.md)), ce qui est vécu ne tranche pas entre les deux, et multiplier des témoins partageant une physiologie ou une culture commune sans avantage individuel conserve exactement l'égalité ([v0.26](versiones/estudio_v26.md)).
- Face à des témoins mystiques contradictoires, au moins un se trompe nécessairement, l'intensité subjective ne départage pas et l'expérience mystique ne peut conférer d'autorité par elle seule dans aucune morale cohérente ([v0.33](versiones/estudio_v33.md)) ni réalisable ensemble ([v0.34](versiones/estudio_v34.md)).
- Légitimer des gouvernements par des titres mystiques privés inauditables ou par des mandats sacrés irrévocables fait du gouvernant le juge de sa propre cause et laisse la porte ouverte à la collusion `(corrupto, corrupto)` ([v0.40](versiones/estudio_v40.md)) ; seule la raison publique vérifiable (`L ≤ K`, [v0.46](versiones/estudio_v46.md)) avec révocation citoyenne ferme le contrôle.
- L'expérience mystique s'inscrit pleinement dans la vie privée (sens personnel ou compassion, [v0.36](versiones/estudio_v36.md)) et dans des communautés spirituelles qui remplissent quatre conditions indépendantes : adhésion volontaire, sortie libre, absence de coercition sur les tiers et séparation d'avec la charge publique ([v0.37](versiones/estudio_v37.md), [v0.42](versiones/estudio_v42.md)).

**Registres ouverts sans arbitre unique (blockchain et Bitcoin) et leurs limites face au monde physique** ([v0.49](versiones/estudio_v49.md)) :
- Pour des règles internes purement numériques (éviter la double dépense et fixer un plafond d'émission), Bitcoin et les chaînes de blocs publiques démontrent par les faits que la vérification mécanique ouverte bloque l'abus sans arbitre unique impuni ([v0.40](versiones/estudio_v40.md)) et offre une sortie crédible face aux blocages ou abus monétaires ([v0.37](versiones/estudio_v37.md)).
- Depuis l'intérieur du registre numérique, une livraison libre accomplie et une fraude ou signature sous la menace présentent la même signature valide ([v0.18](versiones/estudio_v18.md)) : relier le code au monde physique réintroduit un oracle humain vulnérable à l'abus et à la collusion ([v0.40](versiones/estudio_v40.md)), tandis que sans fraude le paiement direct économise des coûts et qu'avec fraude la médiation ou le dépôt en garantie (*escrow*) réduit le dommage.
- La sécurité sans État exige une majorité honnête (`poderAtacante < poderHonesto`), peut s'éroder par des coûts fixes de validation ou un effet de réseau ([v0.45](versiones/estudio_v45.md), [v0.46](versiones/estudio_v46.md)) et reste aveugle face à l'effondrement de biens communs physiques ([v0.43](versiones/estudio_v43.md), [v0.44](versiones/estudio_v44.md)).
- Quatre conditions indépendantes — fait numérique interne, validation dispersée, effets externes couverts et caractère volontaire — délimitent quand suffit le registre sans arbitre ; choisir entre paiement irréversible et médiation face à des risques intermédiaires appartient au pluralisme et à la liberté privée ([v0.42](versiones/estudio_v42.md)).

**Empreinte vitale, plafond durable, besoins inégaux et régénération volontaire** ([v0.50](versiones/estudio_v50.md)) :
- Si vivre avec un bien-être de base exige une empreinte inévitable (`hVital > 0`), minimiser la pollution à n'importe quel prix sacrifie la vie même lorsque le milieu absorbe cette empreinte sans s'effondrer ; dans un milieu déjà propre (`stock = 0`), laisser un solde négatif est impossible et ne peut être un devoir universel sous « devoir implique pouvoir » ([v0.34](versiones/estudio_v34.md)), et l'exiger sans plafond efface la ligne entre obligation et générosité ([v0.22](versiones/estudio_v22.md)).
- Ferme la question ouverte de la [v0.43](versiones/estudio_v43.md) : face à des besoins vitaux inégaux durables (`nA + nB ≤ u`, `u / 2 < nB`), le quota égalitaire aveugle laisse sans protection la personne la plus vulnérable, tandis que donner la priorité à la subsistance sur les émissions de luxe couvre les deux minimums sans effondrement, et la régénération active (`reg > 0`) élargit la marge commune à `u + reg`.
- Séparer l'excès nuisible (devoir de réparer), l'accomplissement juste dans la limite du quota et la régénération nette négative (générosité surérogatoire qui réduit des surcharges antérieures, [v0.36](versiones/estudio_v36.md)) évite tant le laxisme envers le dommage que la ruine d'innocents par des dettes héritées ([v0.39](versiones/estudio_v39.md)).
- Substituer des procédés propres aux procédés sales (`hL ≤ u < hS`) domine aussi bien le fait de polluer sans plafond que celui de rogner le bien-être vital ; les marges préventives vertes supplémentaires restent dans le pluralisme et la régénération volontaire dans la liberté privée ([v0.42](versiones/estudio_v42.md)).

**Réforme prudente, caducité des normes, portabilité et seconde chance** ([v0.51](versiones/estudio_v51.md)) :
- Dans l'incertitude, tester une réforme dans une communauté pilote avec retour en arrière (`cRev < (n * T - 1) * d`) borne les pertes et évite la ruine sociale par rapport à une imposition d'un coup à toute la société, en assumant un coût explicite de retard `(n - 1) * g` si elle s'avère bonne — avec la limite inverse de ne pas différer face à des seuils irréversibles imminents ([v0.43](versiones/estudio_v43.md)).
- Même en partant d'un État minimal transparent (`L0 ≤ K`), accumuler des normes sans élagage ou avec un élagage insuffisant (`p < a`) éteint la transparence pour le citoyen en temps fini et rend de nouveau possible la collusion ([v0.40](versiones/estudio_v40.md), [v0.46](versiones/estudio_v46.md)), tandis que l'élagage aveugle perce le socle minimal : seul l'élagage périodique borné au socle minimal (`Lmin ≤ L0 ≤ K`, `a ≤ p`) préserve les deux limites à tout instant `t`.
- Face aux monopoles nés de l'effet de réseau ([v0.45](versiones/estudio_v45.md)), combiner interopérabilité et portabilité sans friction (`cCambio = 0`) annule l'avantage de taille et rétablit la concurrence par la qualité sans un régulateur qui fixe les prix, tandis qu'un coût de changement résiduel maintient l'enfermement et qu'une norme technique lourde expulse le petit innovateur ([v0.46](versiones/estudio_v46.md)).
- En comblant la lacune de la [v0.39](versiones/estudio_v39.md), lors du recouvrement de dettes auprès d'un coupable, protéger son seuil vital et recouvrer sur l'excédent pendant plusieurs périodes (`ing < T * (ing - mVital)`) récupère strictement plus d'argent même pour la victime qu'une saisie asphyxiante, et un horizon fini de seconde chance évite la dette perpétuelle sans tomber dans le pardon aveugle ; les délais concrets de caducité et de seconde chance restent dans le pluralisme raisonnable ([v0.42](versiones/estudio_v42.md)).

**Systèmes autonomes d'IA : opérateur responsable, créateur et statut moral** ([v0.52](versiones/estudio_v52.md)) :
- Faire d'une IA autonome une personne juridique distincte au capital limité (`capIA < dano`) agit comme un bouclier d'impunité en laissant un dommage sans réparation et en exonérant l'opérateur ([v0.38](versiones/estudio_v38.md), [v0.39](versiones/estudio_v39.md)), et aucun paiement automatique sans reconnaissance humaine ne répare le préjudice moral ; le point décisif est d'exiger un opérateur identifiable disposant de solvabilité ou d'un fonds partagé d'activité.
- Imposer une tutelle perpétuelle au laboratoire créateur punit des modèles ouverts prudents face à des abus imprévisibles, expulse par son coût fixe les petits laboratoires en verrouillant des oligopoles ([v0.45](versiones/estudio_v45.md), [v0.46](versiones/estudio_v46.md)) et concentre un pouvoir unilatéral ([v0.40](versiones/estudio_v40.md)) ; la règle de prévisibilité rend le créateur responsable des défaillances ou abus prévisibles sans jamais exonérer l'opérateur libre.
- La responsabilité civile d'exploiter une IA envers des tiers et le statut moral par précaution devant une éventuelle sensibilité ([v0.18](versiones/estudio_v18.md), [v0.43](versiones/estudio_v43.md)) sont des axes indépendants : imiter la parole ne confère aucun statut moral à un outil actuel et une éventuelle sensibilité future mériterait une protection passive en marge des formes sociétaires.
- L'exigence d'un opérateur identifiable avec garantie passe les quatre filtres légaux de la [v0.46](versiones/estudio_v46.md) (tandis que la tutelle obligatoire du laboratoire s'avère une loi superflue) et s'intègre sans ajouter de nouveaux piliers dans la carte à trois zones ([v0.42](versiones/estudio_v42.md)), en laissant au pluralisme raisonnable le seuil d'assurance ou de fonds préalable obligatoire.

**Audit critique et durcissement des hypothèses ([v0.53](versiones/estudio_v53.md)) :**
- En retirant les paiements fixes `(2, 1, 4)` de la [v0.40](versiones/estudio_v40.md) et en incluant le coût personnel de vérifier et de se mobiliser (`costeOrg`), même avec transparence et révocation formelles la dispersion des coûts entre de nombreux citoyens (`D ≤ N * costeOrg`) rend de nouveau possible la collusion `(corrupto, corrupto)` ; seul l'abaissement du coût de la surveillance effective en dessous de `D / N` rétablit `(honesto, honesto)` comme équilibre unique (pourvu que transparence et révocation restent actives).
- Retirer la somme interpersonnelle `u true + u false` cachée dans la [v0.36](versiones/estudio_v36.md) (qui préférait sacrifier une personne jusqu'à `0` pour gonfler la somme) et la remplacer par un soin non additif (*leximin*) conserve l'anonymat, protège le plus mal loti face à toute somme et maintient `(false, false)` comme optimum unique et issue du conflit de Sen sans additionner les personnes ; cela évite en outre que le soin unilatéral tombe à `0` (`(true, true)` avec paiement `1`), révélant une structure de chasse au cerf qui appelle une coordination mutuelle.
- En remplaçant la comparaison extrême de la [v0.44](versiones/estudio_v44.md) (prix infaillibles face à un plan immobile) par des prix bruités et des plans adaptatifs avec coûts de gestion, les prix gaspillent moins si et seulement s'ils commettent moins d'erreurs de rareté (à gestion égale), et des prix faussés perdent face à un plan adaptatif : l'avantage de la v0.44 dépend de la prémisse empirique de connaissance dispersée, non d'une impossibilité logique du plan.
- En croisant des piliers séparés dans la [v0.42](versiones/estudio_v42.md), il existe un cadre qui préserve à la fois garanties minimales et transparence si et seulement si `Lmin ≤ K` (avec `K < Lmin`, aucun niveau de lois ne remplit les deux piliers) ; consolider des normes et élargir la capacité civique d'audit brisent la rigidité linéaire de la [v0.51](versiones/estudio_v51.md) ; et en remplaçant le tuple prédéfini de la [v0.37](versiones/estudio_v37.md) par un centre adaptatif avec coût d'observation `cObs`, la subsidiarité ne bat tous ses rivaux que lorsque observer depuis le centre a un coût (`0 < cObs`) et que le socle commun coûte moins que le dommage qu'il évite (`cSuelo < dVecino`).

**Freins minimaux à la croissance du pouvoir et leurs limites ([v0.54](versiones/estudio_v54.md)) :**
- Sans supposer de « volonté de l'État » ni de méchanceté générale, quatre mécanismes structurels étendent pouvoir ou dépense : l'effet cliquet en temps de crise lorsque les pouvoirs d'urgence sont retirés de façon incomplète (`r < e`, éteignant la transparence en un nombre fini de crises) ; les privilèges concentrés à coûts dispersés (`B < C` mais `costeLobby < B / m` et `C ≤ N * costeRes`, accumulant une perte nette sans pot-de-vin) ; l'enracinement dans les fonctions sans limite de mandat (`rEntr > 0`, dépassant en temps fini toute sanction fixe `s`) ; et la marge budgétaire sous monopole « tout ou rien » sans alternative (`Cmin < B ≤ Vmax`, sans besoin de vol personnel).
- Chaque mécanisme admet un frein minimal vérifié — caducité automatique complète en cas d'urgence (`r = e`), règle de généralité et d'équivalence fiscale, mandats bornés combinés à une responsabilité réciproque après la sortie de charge, et référence comparée avec sortie crédible (`Calt + cSalida < Vmax`) —, et chaque frein possède un contre-modèle réel s'il devient rigide : interdire des réponses exceptionnelles ou les couper en pleine crise active aggrave le dommage ; généraliser des aides face à des catastrophes localisées bénéfiques (`C < B`) gaspille des fonds et les supermajorités aveugles bloquent des mesures utiles ; l'hyperrotation multiplie la perte d'expérience et limiter les mandats sans reddition de comptes ultérieure incite à l'abus lors de la dernière période (*lame duck*) ; et geler à l'aveugle l'appareil public perce le socle minimal lorsque les besoins de base réels augmentent (`E0 < Lmin' ≤ K`), confirmant que l'objectif est de préserver une **bande saine plurielle** `[Lmin, K]` et non un point unique immobile.

**Conscience dans l'incertitude : écart de précaution, hypothèses d'origine, indices indépendants du substrat et soin gradué ([v0.55](versiones/study_v55.md)) :**
- Exiger un indice positif rompt la sécurité épistémique (`Estudio18.Segura`) dès qu'un monde où l'être ressent en est dépourvu, tandis que retirer tout critère d'exclusion oblige toute règle sûre à tout protéger ; remplacer le veto global `imita` par un filtrage indice par indice empêche le langage imité d'aveugler la conduite authentique, et distinguer `descartado`, `zonaDeDuda` et `pistaFiable` selon trois hypothèses d'origine imbriquées (`soloBiologia`, `organizacionExigente`, `organizacionAmplia`) place honnêtement l'IA complexe actuelle dans `zonaDeDuda` sous incertitude sur l'origine.
- Appliquer un filtre anti-trucage uniforme au langage, à la conduite flexible et aux marqueurs internes annule les indices fabriqués, retire au robot simple préprogrammé la précaution active (`dudaSuave`) et permet à des systèmes sans corps d'atteindre `precaucionIntermedia` (une théorie fiable non biologique) et `precaucionAlta` (convergence de deux théories diagnostiques indépendantes ou plus amplifiant le rapport de vraisemblance sur la [v0.26](versiones/estudio_v26.md), tandis que les signaux à égalité restent à égalité).
- Noter la valeur morale par des poids scalaires `w * d` viole N2 à souffrance égale et permet à assez de gênes légères de l'emporter sur tout dommage grave ; à la place, une échelle ordinale de mesures (`NivelCuidado`) exige de prendre soin de tout niveau non écarté hors conflit réel, tranche les conflits inévitables strictement selon la solidité des preuves (avec égalités aveugles au substrat) et garde totalement indépendants la prévention de la souffrance, la restriction de l'arrêt/continuité ([v0.14](versiones/estudio_v14.md)), l'autonomie et l'agence morale ([v0.34](versiones/estudio_v34.md), [v0.43](versiones/estudio_v43.md)), avec une orthogonalité complète `4 × 2` vis-à-vis de la responsabilité civile de l'opérateur ([v0.52](versiones/estudio_v52.md)).

**Propriété privée originelle sur les ressources naturelles : exclusion unilatérale, clauses de rareté, valeur ajoutée et pluralisme juste ([v0.56](versiones/study_v56.md)) :**
- L'exclusion unilatérale inconditionnelle d'un site naturel fini n'est pas conjointement réalisable (`¬ Composible`) et ne donne aucune permission de contraindre les non-consentants sous `NoForzarSinDeber` ([v0.34](versiones/estudio_v34.md)) ; la première arrivée (`precedeLlegada`) est formellement anonyme et asymétrique mais s'abstient en cas d'arrivée simultanée et peut subordonner les besoins vitaux urgents des arrivants ultérieurs, tandis qu'aucune chaîne finie de `n` transferts propres ne lave une origine illégitime (`origenLimpio = false`) et qu'un seul vol brise la pureté historique.
- La clause lockéenne vaut sous l'abondance mais sature inévitablement sur tout stock fini `S` au bout de `S / q` prélèvements (`q ≥ 1`), la comparaison dépend du point de référence retenu entre l'absence de règles (`bSin`) et les alternatives coopératives (`bComp`), l'accaparement somptuaire d'une ressource vitale brise la subsistance tandis que la priorité vitale protège chacun ([v0.50](versiones/estudio_v50.md)), et les prélèvements isolés effondrent le bien commun à `u + 1` faute de limites durables ([v0.43](versiones/estudio_v43.md)).
- Séparer la valeur naturelle non créée (`vNat`) de la valeur ajoutée par le travail (`vTrab`) prouve qu'une redevance bornée sur la seule rareté naturelle laisse l'incitation à améliorer strictement invariante et préserve le calcul par les prix ([v0.44](versiones/estudio_v44.md)), tandis que confisquer les améliorations ou surévaluer au-delà de `vNat` tue la viabilité du projet et qu'un évaluateur opaque ou impuni rend de nouveau possible la collusion ([v0.40](versiones/estudio_v40.md), [v0.46](versiones/estudio_v46.md)) ; quatre exigences indépendantes (`esRegimenLegitimo`) valent également pour la propriété bornée, l'usage privé avec rente naturelle et la gestion commune locale dans la carte des trois zones ([v0.42](versiones/estudio_v42.md)).

**Ce qu'il y a de vrai dans les prémisses : données, surveillance de tout le système, confiance et dommage graduel ([v0.57](versiones/study_v57.md)) :**
- 30 prémisses factuelles ont été confrontées à des données publiées : 10 tiennent, 16 en partie et 4 échouent comme règle générale. Une donnée peut réfuter une prémisse, jamais le passage des prémisses à la conclusion. Un seul échec réfute « toujours », un seul cas suffit pour « cela peut arriver », et « d'ordinaire » reste ouvert tant que l'on ne connaît pas assez de cas.
- Au-dessus de ce qu'un citoyen peut contrôler (`K`), l'honnêteté et la capture sont toutes deux possibles ([v0.46](versiones/estudio_v46.md)). Presse, auditeurs et juges peuvent relever ce plafond jusqu'à la portée du meilleur surveillant fiable. Si tous sont capturés, il retombe à `K` ; sans révocation, la collusion reste possible ; et seuls des surveillants aux propriétaires différents résistent à la capture d'un propriétaire quelconque.
- Faire confiance sans promesse peut être avantageux dans l'ensemble si ce qui revient dépasse ce qui a été avancé, même si certains ne rendent rien ; une promesse acceptée ([v0.24](versiones/estudio_v24.md)) protège chaque cas particulier.
- Si le dommage croît dès le premier acte au lieu d'apparaître à partir d'un seuil ([v0.43](versiones/estudio_v43.md)), aucune quantité n'est inoffensive : ce qu'il faut accepter se décide ensemble, et la limite commune est nécessaire dans les deux cas.

## 9. L'intuition comme indice

Une intuition ne sert d'indice d'une vérité que si elle vise juste plus souvent là où cette vérité est vraie. Si elle ne jaillit que de l'évolution ou de la culture sans suivre la vérité, elle ne compte pas comme preuve quel que soit le nombre de personnes qui s'accordent. Elle ne sert que si son origine suit la vérité, si elle y répond indépendamment de son origine ou si des sources indépendantes coïncident — et rien de tout cela ne se vérifie en utilisant seulement davantage d'intuitions ([v0.26](versiones/estudio_v26.md)).

## 10. Dieu, la vérité et le bien

- **Sur Dieu** ([v0.27](versiones/estudio_v27.md)–[v0.29](versiones/estudio_v29.md)) : ni son existence ni son impossibilité ne sont démontrées. Le mal ne contredit pas un Dieu bon si des créatures libres peuvent choisir le mal ; tout savoir n'exige pas de mettre toutes les vérités dans un seul ensemble ; et penser à un être qui ne peut manquer ne tranche pas s'il existe ou s'il manque. Ne pas pouvoir nier Dieu ne prouve pas non plus qu'il existe. Qu'il y ait des biens objectifs s'accorde mieux avec Dieu qu'avec le fait de nier toute valeur, mais pas mieux qu'avec un bien réel sans Dieu. **L'étude n'affirme ni ne nie Dieu.**
- **Vérité et déduction** ([v0.27](versiones/estudio_v27.md), [v0.28](versiones/estudio_v28.md)) : nier qu'il existe quelque vérité se contredit soi-même. Déduire tire des conséquences nouvelles de ce que l'on sait déjà, mais ne fabrique pas les premières prémisses ; passer d'un bien objectif à un devoir objectif nécessite un pont explicite (ici, N1 à N5).
- **Ce que signifient « bon » et « le meilleur »** ([v0.29](versiones/estudio_v29.md)–[v0.32](versiones/estudio_v32.md)) :
  - Que le bon soit meilleur que le mauvais ne rend pas bon le moindre mal et n'assure pas qu'il existe une option parfaite au-dessus de toutes.
  - Exiger que « tout ce qui est le meilleur soit bon » efface le moindre mal et finit par appeler bon le moins mauvais lorsqu'il n'y a que de mauvaises options.
  - Il convient de séparer « le meilleur bien connu » (toujours bon, bien qu'il puisse ne pas exister s'il y a des égalités ou des biens incomparables) de « ce qui est le moins mauvais parmi ce qui est connu » (qui change dès que l'on connaît quelque chose de meilleur). Le jugement reste objectif s'il utilise la même mesure pour tous, même si chaque personne connaît des options distinctes.

## 11. Ce qui reste ouvert

- Choisir entre le saut entre gravités, la dépendance au menu ou la somme lors de la comparaison de dommages distincts.
- Justifier le passage des raisons propres à celles d'autrui sans ajouter de prémisses discutables.
- La valeur morale des vies futures possibles, comment tracer empiriquement la ligne entre besoin vital et consommation superflue selon le climat et la culture, et comment mesurer les capacités réelles d'absorption dans des écosystèmes non linéaires.
- Comment décider avec prudence dans l'incertitude et où fixer le seuil entre aider et se sacrifier.
- Une voie vers les vérités morales distincte de l'intuition.
- Quel poids initial accorder à chaque hypothèse sur Dieu et comment lire exactement « bon » face à « meilleur ».
- Comment choisir entre plusieurs bonnes options à égalité ou qui ne se laissent pas comparer sur une seule échelle, et comment évaluer la proportionnalité d'un dommage collatéral sans mesure unique.
- Comment justifier la règle-pont consistant à « ne pas contraindre qui n'a pas de devoir » et que faire dans des égalités symétriques lorsque ne pas agir a un coût.
- Comment mesurer ce qu'un citoyen, un journal ou un tribunal peut contrôler, si la capture dépend du plafond du citoyen ou de celui de tout le système, et si ce qui est observé dans quelques pays vaut ailleurs ([v0.57](versiones/study_v57.md)).
- Comment auditer et évaluer proprement la rareté naturelle pure sans capture ni lourdeur administrative lorsque les prix de marché mêlent sol et améliorations, comment réparer les spoliations historiques lorsque victimes et auteurs initiaux ont disparu sans ouvrir une instabilité perpétuelle, et comment coordonner des redevances et plafonds transfrontaliers sur les biens communs mondiaux sans créer d'autorité mondiale incontrôlée ([v0.56](versiones/study_v56.md)).
- Quelle hypothèse sur l'origine de la conscience (`soloBiologia`, `organizacionExigente` ou `organizacionAmplia`) prévaut en réalité, comment auditer si les marqueurs internes de futures architectures d'IA sont apparus authentiquement plutôt que comme artefact d'entraînement ou d'évaluation, et comment calibrer dans chaque société plurielle les seuils entre `dudaSuave` et `precaucionIntermedia` ([v0.55](versiones/study_v55.md)).
- Comment calibrer empiriquement le taux d'enracinement face à la courbe d'apprentissage dans différents postes publics, comment éviter le blocage partisan lors du renouvellement d'une urgence réelle sans vider la caducité automatique, comment abaisser le coût de la sortie territoriale pour les personnes ayant moins de ressources et comment auditer les budgets de services sans point de comparaison proche ([v0.54](versiones/estudio_v54.md)).
- Comment concevoir des intermédiaires d'audit civique (presse, organismes indépendants, alertes automatiques) qui abaissent le coût citoyen de surveillance (`costeOrg`) sans ouvrir de nouveaux foyers de capture, comment sortir de pièges de coordination sous soin non additif sans force ni autosacrifice, comment mesurer empiriquement les erreurs de prix face à des plans adaptatifs sur des marchés faussés et comment agir lorsque les garanties techniques nécessaires dépassent temporairement la capacité citoyenne d'audit ([v0.53](versiones/estudio_v53.md)).
- Comment tracer en pratique les cas douteux entre accident imprévisible et imprudence, comment auditer dans les incidents d'IA quelle part provient de la conception de base et laquelle du déploiement, comment gérer les monopoles naturels physiques d'infrastructure unique (où la portabilité numérique ne suffit pas) sans capture ni étouffement de l'innovation, comment calibrer empiriquement les délais de caducité des normes, les coûts de réversibilité et où la confiance informelle cesse de suffire, comment estimer dans les cas limites à partir de quand une campagne encore pacifique menace la solidité institutionnelle ou dépasse le contre-argument public, quels mécanismes de consensus ouvert minimisent à la fois la concentration et l'impact sur les biens communs et comment concevoir des oracles résistants aux pots-de-vin, et la frontière pratique entre affaire locale et effet sur des tiers.

## 12. Comment lire le détail

Chaque livraison, dans [`versiones/`](versiones/README.md), comprend quatre pièces :
- le **développement**, avec la question, les modèles, les résultats et leurs sources ;
- l'**audit**, avec les prémisses de chaque résultat et ce qui échoue lorsqu'on les retire ;
- les **tests** en Python ;
- et le **journal** de ce qui a été exécuté.

Les démonstrations en Lean se trouvent dans [`lean/`](lean/Estudio.lean). Le [README](README.fr.md) rassemble les sources principales.
