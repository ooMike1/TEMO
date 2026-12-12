# L'objectif et le subjectif en morale · Étude vérifiable (TEMO)

**v0.44** · [Español](README.md) · [Català](README.ca.md) · [English](README.en.md) · [中文](README.zh.md) · **Français** · [Deutsch](README.de.md) · [日本語](README.ja.md)

Ce projet est une **étude formelle et vérifiable de l'éthique** : il montre **quels principes se contredisent eux-mêmes**, **quelles conduites tiennent une fois posées des prémisses claires** et **où passe la frontière — et où se recoupent — l'objectif et le subjectif en morale**. Il avance par livraisons révisables, chaque démonstration étant vérifiée par ordinateur en Lean 4 et chaque modèle fini testé cas par cas en Python. *(Le sigle TEMO conserve le nom d'origine du projet, Théorie Existentielle de la Morale Objective ; les fichiers gardent « Tratado » par continuité.)* La [synthèse](TEMO_Tratado.md) rassemble l'ensemble en détail et [versiones/](versiones/README.md) conserve chaque étape (en espagnol).

## Ce qu'examine TEMO

Le point de départ est l'expérience consciente : pouvoir ressentir, vivre sans souffrir en vain, choisir sa propre voie et préserver son intégrité. Ici, on ne réduit ni les personnes ni les biens à un seul chiffre : qu'une mesure profite à la majorité, que quelqu'un en ait besoin ou en sache plus ne lui donne pas par soi-même le droit de commander à autrui.

Sur cette base, cinq règles révisables (N1 à N5) sont proposées :

- tenir compte de la souffrance et du bien-être ;
- traiter les cas égaux sans privilège lié au nom ;
- ne soumettre personne sans justification indépendante ;
- exiger des accords libres, éclairés et respectueux des tiers ;
- autoriser une défense limitée.

Elles ne sont pas présentées comme des vérités démontrées, mais comme des prémisses mises à l'épreuve. La [v0.33](versiones/TEMO_Tratado_v33.md) et la [v0.34](versiones/TEMO_Tratado_v34.md) séparent ce qui ne peut être nié sans contradiction (les limites élémentaires de l'autorité) de ce qui reste une proposition.

Pris dans son ensemble — et vérifié comme un seul système dans la [v0.42](versiones/TEMO_Tratado_v42.md) — le tableau se divise en trois zones :

- **Zone objective :** ce qui ne dépend du goût de personne : la logique, les limites qui excluent les ordres contradictoires ou impossibles ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md)), et les conséquences inévitables du fait de coopérer, décentraliser, partager les risques, contrôler le pouvoir, séparer la sphère privée des charges publiques ou recourir aux prix face à une rareté changeante ([v0.35](versiones/TEMO_Tratado_v35.md)–[v0.44](versiones/TEMO_Tratado_v44.md)).
- **Zone de chevauchement :** ce qui naît de sujets ou d'accords humains mais devient un fait ou un lien réel : la souffrance et le bien-être, les promesses, la confiance, les liens issus d'une acceptation libre ou d'une dépendance créée, la prudence selon ce que chacun sait, les fonds d'activité partagés et le contrôle exercé par les personnes concernées ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md), [v0.32](versiones/TEMO_Tratado_v32.md), [v0.38](versiones/TEMO_Tratado_v38.md)–[v0.41](versiones/TEMO_Tratado_v41.md)).
- **Zone subjective :** là où la logique ne décide pas et n'a pas à s'imposer : les projets de vie personnels, le choix de qui aimer et privilégier avec ses propres moyens sans nuire à autrui, la générosité au-delà du devoir et l'engagement initial envers des normes substantielles ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.36](versiones/TEMO_Tratado_v36.md), [v0.41](versiones/TEMO_Tratado_v41.md)).

La méthode ne cherche pas à donner raison à la théorie à tout prix, mais à voir sous quelles conditions chaque thèse fonctionne et où elle cède quand on retire une prémisse.

## Principaux résultats

- **Ce que fixe la logique seule — et où elle s'arrête.** Reconnaître qu'autrui souffre n'oblige pas à soi seul à l'empêcher : passer de ses propres raisons à celles d'autrui exige toujours une prémisse supplémentaire ([v0.6](versiones/TEMO_Tratado_v06.md), [v0.7](versiones/TEMO_Tratado_v07.md), [v0.9](versiones/TEMO_Tratado_v09.md)). Une morale cohérente ne peut pas ordonner une action et son contraire, ni exiger l'impossible ou des actes incompatibles entre deux personnes (comme traverser en même temps un pont étroit) ; ainsi, pouvoir, besoin, savoir supérieur ou moindre mal ne donnent pas d'autorité par eux-mêmes. Pourtant, la logique seule laisse toujours place à une morale vide sans aucun devoir : interdire la contrainte ou définir le bien exige des prémisses explicites ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md)). Il en va de même pour Dieu et les valeurs ultimes : ni l'existence ni l'impossibilité de Dieu ne sont démontrées, et les premières prémisses ne sortent pas de la déduction ([v0.27](versiones/TEMO_Tratado_v27.md)–[v0.32](versiones/TEMO_Tratado_v32.md)).
- **Savoir, intuition, comparaison des dommages et aide dans l'incertitude.** Sans réduire des vies à des nombres, affirmer qu'aucune quantité de gênes légères ne surpasse une mort oblige soit à admettre un seuil net entre niveaux de gravité, soit à accepter que le choix varie selon le menu d'options ([v0.10](versiones/TEMO_Tratado_v10.md)–[v0.16](versiones/TEMO_Tratado_v16.md)). Aucune expérience ne prouve qu'un autre être ressent, faisant de la précaution la règle sûre la plus étroite ([v0.18](versiones/TEMO_Tratado_v18.md)) ; et une intuition n'a valeur d'indice que si elle vise juste là où la vérité prévaut, non par simple habitude ([v0.26](versiones/TEMO_Tratado_v26.md)). Dire toute la vérité à qui décide n'est jamais pire que mentir, même si un fait isolé mêlé à de fausses croyances peut aggraver sa décision ([v0.20](versiones/TEMO_Tratado_v20.md), [v0.29](versiones/TEMO_Tratado_v29.md)). De plus, le meilleur objectif n'est pas toujours dû : avec dix mineurs piégés dans l'un de deux puits sans savoir lequel, l'acte dû est un choix qu'on sait ne pas être le meilleur ; et exiger de sauver un enfant d'un étang sans exiger de se jeter sur une grenade impose de fixer un seuil de coût ([v0.19](versiones/TEMO_Tratado_v19.md), [v0.22](versiones/TEMO_Tratado_v22.md), [v0.23](versiones/TEMO_Tratado_v23.md)).
- **Liberté, accords, soin et liens proches.** Quand deux personnes se mêlent de la vie l'une de l'autre, protéger leur sphère privée heurte le refus du gaspillage ; il suffit qu'une seule soit tolérante — ou qu'un accord libre soit respecté — pour sortir du cycle ([v0.35](versiones/TEMO_Tratado_v35.md)). Un pacte sans force ni fraude peut rester injuste s'il nuit à des tiers, comme un cartel ([v0.17](versiones/TEMO_Tratado_v17.md)). Ce qu'on ne se promet qu'à soi-même peut être levé à volonté ; lient vraiment les promesses acceptées devant autrui et la dépendance créée par ses actes ([v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md)). Le souci mutuel stabilise la coopération sans contrainte, mais aucun amour n'autorise à imposer « son bien » à quelqu'un ni n'oblige à éprouver un sentiment involontaire ([v0.36](versiones/TEMO_Tratado_v36.md)). Prendre soin d'abord des siens s'accorde avec des règles égales pour tous lorsqu'on emploie son propre temps et ses moyens sans nuire à autrui ; en revanche, favoriser un proche depuis un poste ou un fonds public face à plus méritant est du favoritisme (népotisme) et oblige à se récuser ([v0.41](versiones/TEMO_Tratado_v41.md)).
- **Dommage, faute, réparation et accidents sans faute.** Le prix de marché offre un repère objectif pour les biens remplaçables, mais échoue s'il ignore le **préjudice moral** (qui demande une reconnaissance sincère, pas seulement de l'argent), évalue une blessure selon le revenu ou fixe un prix fini à la mort ; une mort irréparable n'impose pas l'impossible, mais exige d'atténuer et de reconnaître la faute. Confondre ce qu'on maîtrisait avec le hasard mène à contradiction : séparer **faute** (aggravée par la prévisibilité) et **devoir de réparer** (lié au dommage réel) résout le paradoxe. Utiliser le mal comme moyen reste interdit ; un effet secondaire prévu n'est tolérable que s'il est inévitable et proportionné, et appelle encore réparation ([v0.38](versiones/TEMO_Tratado_v38.md)). Dans un grave accident imprévisible, les deux parties sont innocentes : partager le choc entre elles ruine au moins l'une, alors qu'un fonds commun aux participants de cette activité répare sans ruiner personne ni faire payer des étrangers. Ce fonds ne doit couvrir que l'imprévisible (couvrir l'imprudence récompense la négligence) et, si un coupable est insolvable, indemniser d'abord la victime sans effacer la dette ni remplacer la reconnaissance morale ([v0.39](versiones/TEMO_Tratado_v39.md)).
- **Décisions collectives et contrôle de l'arbitre.** Sans unanimité, le droit de veto favorise le statu quo et le vote majoritaire peut boucler au profit de qui fixe l'ordre du jour. Décider localement l'emporte sur les affaires locales et mobilise le savoir proche, mais échoue seul face aux nuisances infligées aux voisins (comme polluer un fleuve) et aux minorités sans issue ; combiner autonomie locale et socle commun minimal surpasse les deux extrêmes ([v0.37](versiones/TEMO_Tratado_v37.md)). Un contrôle purement hiérarchique laisse toujours un sommet sans contrôleur : il faut un contrôle réciproque où l'arbitre répond sous la même règle que les citoyens. Les contre-pouvoirs freinent l'abus solitaire, mais seules la transparence et la révocation citoyenne empêchent les contrôleurs de s'entendre en secret — sans empiler une bureaucratie plus coûteuse que la corruption évitée ([v0.40](versiones/TEMO_Tratado_v40.md)).
- **Vérification globale conjointe.** Les sept piliers précédents coexistent sans contradiction dans un unique modèle non vide, sans sacrifier personne au total du groupe. Aucun pilier n'est superflu (en retirer un seul brise un test précis) et plusieurs sociétés également valides peuvent diverger légitimement sur des seuils ou accords, séparant nettement les zones objective, de chevauchement et subjective ([v0.42](versiones/TEMO_Tratado_v42.md)).
- **Dépendance initiale, interdépendance et traditions non occidentales.** Soumise aux objections des philosophies chinoise, bouddhiste et africaine, l'étude montre où un cadre purement contractualiste est insuffisant : personne ne naît en signant des contrats (soutenir les générations exige une réciprocité différée, sans obéissance aveugle nuisant aux tiers) ; les êtres sensibles incapables de contracter ou coopérer ont besoin d'une protection passive fondée sur leur souffrance sans devoirs impossibles ; dans les biens communs interdépendants, de petits actes « inoffensifs » isolément provoquent ensemble l'effondrement et exigent des quotas durables ; enfin, le soin gradué encadré par la justice rejoint le débat vieux de 2 500 ans entre Mozi et Mencius ([v0.43](versiones/TEMO_Tratado_v43.md)).
- **Calcul économique, argent et limites morales du marché.** Dans un cadre de règles justes et pour des biens matériels, perdre en capacité de calcul économique accroît l'incertitude et le gaspillage, et rend le monde pire pour ceux qui veulent éviter pénuries et souffrances inutiles. Pour des biens remplaçables sous rareté changeante, les prix gaspillent strictement moins que tout plan fixe (si la rareté ne varie pas, cet avantage disparaît), même si qualifier de pire un monde sans argent exige d'expliciter cette prémisse de valeur (N1). De plus, le prix seul souffre de trois aveuglements — effondrement des biens communs, amplification de l'abus autant que du bien-être et invisibilité des êtres sensibles sans argent — et corrompt l'impartialité, la loi et la dignité lorsqu'on met en vente des charges publiques, l'impunité ou des vies humaines ([v0.44](versiones/TEMO_Tratado_v44.md)).

## Ce qui n'est pas affirmé

- **TEMO n'est pas démontrée comme vérité absolue.** Chaque théorème vaut sous ses prémisses, et chaque audit indique lesquelles et ce qui change si on les retire.
- **Aucune originalité n'est revendiquée pour chaque idée isolée.** Presque toutes viennent de philosophes connus ; l'apport du projet est de les vérifier ensemble par ordinateur avec toutes les prémisses visibles.
- **De nombreux modèles sont petits et schématiques**, conçus pour isoler chaque tension (hors théorèmes généraux).
- **Biais d'origine des sources.** La plupart des versions (v0.4 à v0.42) s'appuient surtout sur la littérature européenne et anglophone ; à partir de la [v0.43](versiones/TEMO_Tratado_v43.md), des tests formels issus des traditions chinoise, bouddhiste et africaine sont intégrés, et l'étude reste ouverte aux critiques d'autres cultures.

## Vérification

- **Lean 4 :** 524 théorèmes en Lean 4.19.0 (avec Mathlib figée sur un commit précis), sans `sorry` ni axiomes propres ; ils reposent au plus sur les axiomes logiques standard de Lean (`propext`, `Classical.choice` et `Quot.sound`). [`lean/TEMO.lean`](lean/TEMO.lean) réunit les 115 résultats principaux.
- **Python :** 41 programmes (bibliothèque standard uniquement) vérifiant cas par cas les modèles finis.
- **Journal :** la dernière vérification complète a exécuté 88 commandes sans aucune erreur, consignées dans le [journal](versiones/TEMO_resultados_v44.txt).

Pour la reproduire, avec [elan](https://lean-lang.org/install/manual/) installé :

```bash
lake exe cache get Mathlib.Logic.Equiv.Basic Mathlib.Order.Bounds.Basic Mathlib.Data.Finset.Card
lake build
./verificar.sh
```

## Structure

- [`TEMO_Tratado.md`](TEMO_Tratado.md) : synthèse complète en langage clair (en espagnol).
- [`versiones/`](versiones/README.md) : développement, audit, tests et journal de chaque version (de v0.4 à v0.44) et historique.
- [`lean/`](lean/TEMO.lean) : modules par version et point d'entrée commun `TEMO.lean`.
- [`verificar.sh`](verificar.sh) : compile et vérifie l'ensemble.

## Licence et paternité

Les textes sont publiés sous licence [CC BY 4.0](LICENSE-CC-BY-4.0.txt). Le code (Lean, Python et scripts) est sous licence [Apache 2.0](LICENSE). Les citations d'autres auteurs ne sont pas couvertes par ces licences.

Recherche de Miquel Rodríguez Gámez (`ooMike1`), bâtie sur les travaux des auteurs cités et développée en dialogue avec des assistants d'IA. Lean vérifie les démonstrations ; les prémisses et la lecture des auteurs restent soumises au jugement du lecteur.

## Sources principales

- Anderson, E. (1993). *Values in Ethics and Economics*. Cambridge, MA : Harvard University Press. Cité via Herzog (2025), « Markets », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/markets/)
- Arrow, K. J. (1959). « Rational Choice Functions and Orderings ». *Economica*, nouvelle série, 26 : 121–127.
- Barry, B. (1995). *Justice as Impartiality*. Oxford University Press. Cité via Jollimore (2026), « Impartiality », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/impartiality/)
- Birch, J. (2024). *The Edge of Sentience: Risk and Precaution in Humans, Other Animals, and AI*. Oxford University Press. [Accès libre](https://researchonline.lse.ac.uk/id/eprint/126246)
- Bok, H. (2014). « Baron de Montesquieu, Charles-Louis de Secondat ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/montesquieu/)
- Brogan, A. P. (1919). « The Fundamental Value Universal ». *The Journal of Philosophy, Psychology and Scientific Methods* 16 (4) : 96–104. [DOI 10.2307/2940361](https://doi.org/10.2307/2940361)
- Broome, J. (2004). *Weighing Lives*. Oxford University Press.
- Calabresi, G. (1965). « The Decision for Accidents: An Approach to Nonfault Allocation of Costs ». *Harvard Law Review* 78 (4) : 713–745. Cité via Ripstein (2026), « Theories of the Common Law of Torts », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/tort-theories/)
- Chisholm, R. M. et Sosa, E. (1966). « On the Logic of "Intrinsically Better" ». *American Philosophical Quarterly* 3 : 244–249.
- Coleman, J. L. (2001). *The Practice of Principle: In Defence of a Pragmatist Approach to Legal Theory*. Oxford University Press. Cité via Ripstein (2026), « Theories of the Common Law of Torts », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/tort-theories/)
- Condorcet, N. de (1785). *Essai sur l'application de l'analyse à la probabilité des décisions rendues à la pluralité des voix*. Paris. Cité via List (2022), « Social Choice Theory », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/social-choice/)
- Draper, P. (1989). « Pain and Pleasure: An Evidential Problem for Theists ». *Noûs* 23 (3) : 331–350. [DOI 10.2307/2215486](https://doi.org/10.2307/2215486)
- Dworkin, R. (2000). *Sovereign Virtue*. Cambridge, MA : Harvard University Press. Cité via Lippert-Rasmussen (2023), « Justice and Bad Luck », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/justice-bad-luck/)
- Follesdal, A. (2022). « Federalism ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/federalism/)
- Frankfurt, H. (1999). « Autonomy, Necessity, and Love ». Dans *Necessity, Volition, and Love*, p. 129–141. Cambridge University Press. Cité via Helm (2021), « Love », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/love/)
- Fraser, C. (2024 [2002]). « Mohism ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/mohism/)
- Gibbard, A. (1974). « A Pareto-Consistent Libertarian Claim ». *Journal of Economic Theory* 7 (4) : 388–410.
- Good, I. J. (1967). « On the Principle of Total Evidence ». *The British Journal for the Philosophy of Science* 17 (4) : 319–321. [DOI 10.1093/bjps/17.4.319](https://doi.org/10.1093/bjps/17.4.319)
- Goodman, C. (2024 [2010]). « Ethics in Indian and Tibetan Buddhism ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/ethics-indian-buddhism/)
- Gyekye, K. (2010). « African Ethics ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/african-ethics/)
- Hansson, S. O. et Grüne-Yanoff, T. (2022). « Preferences ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/preferences/)
- Harris, J. (1985). *The Value of Life: An Introduction to Medical Ethics*. Londres : Routledge.
- Hart, H. L. A. et Honoré, T. (1985 [1959]). *Causation in the Law*, 2e éd. Oxford University Press. Cité via Moore (2024), « Causation in the Law », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/causation-law/)
- Hayek, F. A. (1945). « The Use of Knowledge in Society ». *American Economic Review* 35 (4) : 519–530. Cité via Schmidtz et Boettke (2025), « Friedrich Hayek », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/friedrich-hayek/)
- Herzog, L. (2025 [2013]). « Markets ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/markets/)
- Hobbes, T. (1651). *Leviathan*, chap. 14 et 26. [Project Gutenberg](https://www.gutenberg.org/ebooks/3207)
- Hodges, W. (2020 [2001]). « Model Theory ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/model-theory/)
- Hooker, B. (2013). « Egoism, Partiality, and Impartiality ». Dans R. Crisp (dir.), *The Oxford Handbook of the History of Ethics*, p. 719–728. Oxford University Press. Cité via Jollimore (2026), « Impartiality », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/impartiality/)
- Hume, D. (1779). *Dialogues Concerning Natural Religion*, partie XI. [Project Gutenberg](https://www.gutenberg.org/ebooks/4583)
- Jeske, D. (2026 [2002]). « Special Obligations ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/special-obligations/)
- Jollimore, T. (2026 [2002]). « Impartiality ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/impartiality/)
- Kant, I. (1785). *Grundlegung zur Metaphysik der Sitten*, section I. Akademie-Ausgabe IV, 399. [korpora.org](https://korpora.org/kant/aa04/399.html)
- Kant, I. (1793). *Die Religion innerhalb der Grenzen der bloßen Vernunft*, première partie. Akademie-Ausgabe VI, 50. [korpora.org](https://korpora.org/kant/aa06/050.html)
- Kant, I. (1797). *Die Metaphysik der Sitten*, Einleitung. Akademie-Ausgabe VI, 224. [korpora.org](https://korpora.org/kant/aa06/224.html)
- Kolodny, N. et MacFarlane, J. (2010). « Ifs and Oughts ». *The Journal of Philosophy* 107 : 115–143.
- Leibniz, G. W. (1710). *Theodicy*, partie I, § 8. Trad. E. M. Huggard. [Project Gutenberg](https://www.gutenberg.org/ebooks/17147)
- Lippert-Rasmussen, K. (2023). « Justice and Bad Luck ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/justice-bad-luck/)
- Locke, J. (1689). *Second Treatise of Government*, chap. II, § 13. [Project Gutenberg](https://www.gutenberg.org/ebooks/7370)
- Løgstrup, K. E. (2020 [1956]). *The Ethical Demand*. Trad. B. Rabjerg et R. Stern. Oxford University Press.
- Madison, J. (1788). *The Federalist*, n° 51. [Project Gutenberg](https://www.gutenberg.org/ebooks/1404)
- Marcus, R. B. (1980). « Moral Dilemmas and Consistency ». *The Journal of Philosophy* 77 : 121–136.
- McIntyre, A. (2023). « Doctrine of Double Effect ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/double-effect/)
- Mill, J. S. (1859). *On Liberty*, chap. 3. Cité via Dworkin (2020), « Paternalism », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/paternalism/)
- Mill, J. S. (1863). *Utilitarianism*, chap. 1. 7e éd., Londres, Longmans, Green, and Co., 1879. [Project Gutenberg](https://www.gutenberg.org/ebooks/11224)
- Mises, L. v. (1949). *Human Action: A Treatise on Economics*. New Haven : Yale University Press. Cité via Herzog (2025), « Markets », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/markets/)
- Mongin, P. (2006). « Value Judgments and Value Neutrality in Economics ». *Economica* 73 : 257–286. Cité via Herzog (2025), « Markets », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/markets/)
- Montesquieu, C.-L. de Secondat (1748). *De l'esprit des lois*, livre XI, chap. 4. Cité via Bok (2014), « Baron de Montesquieu, Charles-Louis de Secondat », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/montesquieu/)
- Moore, M. (2024). « Causation in the Law ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/causation-law/)
- Nagel, T. (1979). « Moral Luck ». Dans *Mortal Questions*. Cambridge University Press. Cité via Nelkin (2025), « Moral Luck », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/moral-luck/)
- Nelkin, D. K. (2025). « Moral Luck ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/moral-luck/)
- Norcross, A. (1997). « Comparing Harms: Headaches and Human Lives ». *Philosophy & Public Affairs* 26 (2) : 135–167.
- Nozick, R. (1974). *Anarchy, State, and Utopia*. New York : Basic Books. Cité via Wenar (2025), « Rights », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/rights/)
- Parfit, D. (1984). *Reasons and Persons*. Oxford : Clarendon Press.
- Plantinga et Mackie, selon l'*Internet Encyclopedia of Philosophy* : [« The Logical Problem of Evil »](https://iep.utm.edu/evil-log/).
- Rawls, J. (1993). *Political Liberalism*. New York : Columbia University Press. Cité via Wenar (2025), « John Rawls », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/rawls/)
- Ripstein, A. (2026 [2022]). « Theories of the Common Law of Torts ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/tort-theories/)
- Rundle, K. (2026 [2016]). « The Rule of Law ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/rule-of-law/)
- Sandel, M. J. (2012). *What Money Can't Buy: The Moral Limits of Markets*. New York : Farrar Straus Giroux. Cité via Herzog (2025), « Markets », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/markets/)
- Satz, D. (2010). *Why Some Things Should Not Be for Sale: The Moral Limits of Markets*. Oxford : Oxford University Press. Cité via Herzog (2025), « Markets », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/markets/)
- Scanlon, T. M. (1998). *What We Owe to Each Other*. Harvard University Press.
- Scheffler, S. (1997). « Relationships and Responsibilities ». *Philosophy & Public Affairs* 26 : 189–209. Cité via Jeske (2026), « Special Obligations », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/special-obligations/)
- Sen, A. (1970). « The Impossibility of a Paretian Liberal ». *Journal of Political Economy* 78 (1) : 152–157. Cité via List (2022), « Social Choice Theory », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/social-choice/)
- Sen, A. (1971). « Choice Functions and Revealed Preference ». *Review of Economic Studies* 38 : 307–317.
- Sidgwick, H. (1907). *The Methods of Ethics*, 7e éd., livre III, chap. XI. [Project Gutenberg](https://www.gutenberg.org/ebooks/46743)
- Singer, P. (1972). « Famine, Affluence, and Morality ». *Philosophy & Public Affairs* 1 : 229–243.
- Smiley, M. (2022). « Collective Responsibility ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/collective-responsibility/)
- Steiner, H. (1994). *An Essay on Rights*. Oxford : Blackwell. Cité via Wenar (2025), « Rights », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/rights/)
- Street, S. (2006). « A Darwinian Dilemma for Realist Theories of Value ». *Philosophical Studies* 127 (1) : 109–166. [DOI 10.1007/s11098-005-1726-6](https://doi.org/10.1007/s11098-005-1726-6)
- Temkin, L. S. (1996). « A Continuum Argument for Intransitivity ». *Philosophy & Public Affairs* 25 : 175–210.
- Urmson, J. O. (1958). « Saints and Heroes ». Dans A. I. Melden (dir.), *Essays in Moral Philosophy*. University of Washington Press.
- Van Norden, B. (2024 [2004]). « Mencius ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/mencius/)
- Voorhoeve, A. (2014). « How Should We Aggregate Competing Claims? ». *Ethics* 125 (1) : 64–87.
- Wenar, L. (2025 [2008]). « John Rawls ». *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/rawls/)
- Williams, B. (1965). « Ethical Consistency ». *Proceedings of the Aristotelian Society*, vol. suppl. 39 : 103–124. Cité via McConnell (2022), « Moral Dilemmas », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/moral-dilemmas/)
- Williams, B. (1976). « Moral Luck ». *Proceedings of the Aristotelian Society*, vol. suppl. 50 : 115–135. Cité via Nelkin (2025), « Moral Luck », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/moral-luck/)
- Williams, B. (1981). « Persons, Character and Morality ». Dans *Moral Luck*. Cambridge University Press. Cité via Jollimore (2026), « Impartiality », *Stanford Encyclopedia of Philosophy*. [Notice](https://plato.stanford.edu/entries/impartiality/)

Chaque traité dans [`versiones/`](versiones/README.md) cite le reste de ses sources, avec les citations littérales vérifiées sur l'original.
