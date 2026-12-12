# Objektivität und Subjektivität in der Moral · Eine rechnergeprüfte Untersuchung (TEMO)

**v0.44** · [Español](README.md) · [Català](README.ca.md) · [English](README.en.md) · [中文](README.zh.md) · [Français](README.fr.md) · **Deutsch** · [日本語](README.ja.md)

Dieses Projekt ist eine **formale, rechnergeprüfte Untersuchung der Ethik**: Es zeigt, **welche Prinzipien sich selbst widersprechen**, **welche Handlungsregeln aus klar benannten Prämissen folgen** und **wo die Grenze — und die Überschneidung — zwischen Objektivität und Subjektivität in der Moral verläuft**. Die Arbeit schreitet in überprüfbaren Versionen voran; jeder Beweis wird maschinell in Lean 4 geprüft und jedes endliche Modell Fall für Fall in Python durchgerechnet. *(Das Kürzel TEMO bewahrt den ursprünglichen Namen, Existenzielle Theorie der Objektiven Moral; die Dateinamen behalten aus Kontinuität „Tratado“ bei.)* Die [Gesamtsynthese](TEMO_Tratado.md) fasst alles im Detail zusammen, und [versiones/](versiones/README.md) dokumentiert jeden Schritt (auf Spanisch).

## Was TEMO untersucht

Ausgangspunkt ist die bewusste Erfahrung: empfinden zu können, ohne unnötiges Leid zu leben, das eigene Leben selbst zu lenken und die eigene Unversehrtheit zu bewahren. Weder Menschen noch Güter werden hier auf eine einzige Zahl reduziert: Dass etwas der Mehrheit nützt, dass jemand es braucht oder mehr weiß, gibt niemandem allein das Recht, über andere zu bestimmen.

Auf dieser Grundlage werden fünf überprüfbare Regeln (N1 bis N5) vorgeschlagen:

- Leid und Wohlergehen berücksichtigen;
- gleiche Fälle ohne Namensprivilegien gleich behandeln;
- niemanden ohne unabhängige Rechtfertigung unterwerfen;
- freie, informierte Vereinbarungen verlangen, die Dritte achten;
- begrenzte Verteidigung erlauben.

Sie treten nicht als bewiesene Dogmen auf, sondern als Prämissen auf dem Prüfstand. [v0.33](versiones/TEMO_Tratado_v33.md) und [v0.34](versiones/TEMO_Tratado_v34.md) trennen, was sich nicht widerspruchsfrei leugnen lässt (die grundlegenden Grenzen von Autorität), von dem, was ein ausdrücklicher Vorschlag bleibt.

Im Ganzen betrachtet — und in [v0.42](versiones/TEMO_Tratado_v42.md) als ein einziges System geprüft — zerfällt die Karte in drei Zonen:

- **Objektive Zone:** was von niemandes Geschmack abhängt: die Logik, die Grenzen gegen widersprüchliche oder unmögliche Gebote ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md)) sowie die unvermeidlichen Folgen von Kooperation, Dezentralisierung, Risikoteilung, Machtkontrolle, Trennung von Privatsphäre und öffentlichem Amt oder Preissignalen bei wechselnder Knappheit ([v0.35](versiones/TEMO_Tratado_v35.md)–[v0.44](versiones/TEMO_Tratado_v44.md)).
- **Überschneidungszone:** was aus Subjekten oder menschlichen Abmachungen entsteht, dann aber reale Tatsachen oder Bindungen schafft: Leid und Wohlergehen, Versprechen, Vertrauen, besondere Bindungen aus freier Zustimmung oder geschaffener Abhängigkeit, Klugheit auf Basis des eigenen Wissens, gemeinsame Tätigkeitsfonds und Aufsicht durch Betroffene ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md), [v0.32](versiones/TEMO_Tratado_v32.md), [v0.38](versiones/TEMO_Tratado_v38.md)–[v0.41](versiones/TEMO_Tratado_v41.md)).
- **Subjektive Zone:** wo Logik weder herrscht noch eingreifen sollte: persönliche Lebenspläne, wen man mit eigenen Mitteln und ohne Schaden für Dritte liebt und bevorzugt, Großzügigkeit über die Pflicht hinaus sowie das anfängliche Bekenntnis zu inhaltlichen Normen ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.36](versiones/TEMO_Tratado_v36.md), [v0.41](versiones/TEMO_Tratado_v41.md)).

Die Methode will die Theorie nicht um jeden Preis bestätigen, sondern herausfinden, unter welchen Bedingungen sie trägt und wo sie zerbricht, sobald man eine Prämisse entfernt.

## Zentrale Ergebnisse

- **Was Logik allein festlegt — und wo sie endet.** Zu erkennen, dass ein anderer leidet, zwingt für sich allein nicht dazu, es zu beenden: Der Schritt von eigenen Gründen zu Gründen für andere braucht immer eine weitere Prämisse ([v0.6](versiones/TEMO_Tratado_v06.md), [v0.7](versiones/TEMO_Tratado_v07.md), [v0.9](versiones/TEMO_Tratado_v09.md)). Eine widerspruchsfreie Moral kann weder eine Handlung und ihr Gegenteil zugleich gebieten noch Unmögliches oder wechselseitig Unvereinbares (wie das gleichzeitige Überqueren einer schmalen Brücke); daher verleihen Stärke, Bedürfnis, mehr Wissen oder das kleinere Übel allein keine Autorität. Doch Logik allein lässt stets auch eine leere Moral ganz ohne Pflichten zu: Zwang zu verbieten oder das Gute zu bestimmen verlangt ausdrückliche Prämissen ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md)). Dasselbe gilt für Gott und letzte Werte: Weder Gottes Existenz noch seine Unmöglichkeit sind bewiesen, und erste Prämissen entstehen nicht aus bloßer Ableitung ([v0.27](versiones/TEMO_Tratado_v27.md)–[v0.32](versiones/TEMO_Tratado_v32.md)).
- **Wissen, Intuition, Schadensvergleich und Hilfe bei Ungewissheit.** Ohne Leben auf Zahlen zu reduzieren, zwingt die These, keine Menge leichter Beschwerden wiege einen Tod auf, entweder zu einer Stufe zwischen Schweregraden oder zu Entscheidungen, die vom übrigen Angebot abhängen ([v0.10](versiones/TEMO_Tratado_v10.md)–[v0.16](versiones/TEMO_Tratado_v16.md)). Kein Experiment beweist, ob ein anderes Wesen empfindet; Vorsicht ist daher die engste sichere Regel ([v0.18](versiones/TEMO_Tratado_v18.md)). Eine Intuition zählt nur als Hinweis, wenn sie dort häufiger trifft, wo die Wahrheit gilt — nicht aus bloßer Gewohnheit ([v0.26](versiones/TEMO_Tratado_v26.md)). Die ganze Wahrheit ist für Entscheider nie schlechter als eine Lüge, obwohl eine einzelne Wahrheit inmitten falscher Annahmen in die Irre führen kann ([v0.20](versiones/TEMO_Tratado_v20.md), [v0.29](versiones/TEMO_Tratado_v29.md)). Zudem ist das objektiv Beste nicht immer geboten: Sind zehn Bergleute in einem von zwei unbekannten Schächten eingeschlossen, ist eine nachweislich nicht optimale, aber sichere Aktion Pflicht; und um die Rettung eines Kindes aus einem Teich zu fordern, ohne den Sprung auf eine Granate zu verlangen, braucht es eine gewählte Kostenschwelle ([v0.19](versiones/TEMO_Tratado_v19.md), [v0.22](versiones/TEMO_Tratado_v22.md), [v0.23](versiones/TEMO_Tratado_v23.md)).
- **Freiheit, Verträge, Fürsorge und persönliche Bindungen.** Mischen sich zwei Menschen in das Leben des anderen ein, gerät der Schutz privater Bereiche in Konflikt mit der Vermeidung von Verschwendung; Toleranz nur einer Seite — oder ein verbindlicher freier Vertrag — löst die Schleife ([v0.35](versiones/TEMO_Tratado_v35.md)). Selbst eine freiwillige Absprache ohne Zwang oder Betrug kann ungerecht sein, wenn sie Außenstehende schädigt, etwa ein Kartell ([v0.17](versiones/TEMO_Tratado_v17.md)). Pflichten, die man nur sich selbst auferlegt, lassen sich beliebig lösen; wirklich binden Versprechen gegenüber anderen und Abhängigkeiten, die eigenes Handeln schafft ([v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md)). Gegenseitige Fürsorge stabilisiert Kooperation ohne Zwang, aber keine Liebe berechtigt dazu, jemandem „sein Bestes“ aufzuzwingen oder Gefühle vorzuschreiben ([v0.36](versiones/TEMO_Tratado_v36.md)). Zuerst für die eigenen Angehörigen zu sorgen passt zu gleichen Regeln für alle, solange eigene Zeit und Mittel eingesetzt werden und niemand geschädigt wird; Nahestehende dagegen in einem öffentlichen Amt oder aus gemeinsamen Mitteln gegenüber besser Geeigneten vorzuziehen ist Vetternwirtschaft und verlangt Befangenheitserklärung ([v0.41](versiones/TEMO_Tratado_v41.md)).
- **Schaden, Schuld, Wiedergutmachung und schuldlose Unfälle.** Marktpreise liefern einen objektiven Maßstab für ersetzbare Dinge, versagen aber, wenn sie **immateriellen Schaden** ignorieren (der aufrichtige Anerkennung verlangt, nicht nur Geld), Körperverletzungen nach Einkommen bemessen oder dem Tod einen endlichen Preis geben; ein irreversibler Tod fordert nichts Unmögliches, wohl aber Linderung und Anerkennung. Kontrollierbares Handeln und reinen Zufall in einer einzigen Skala zu mischen führt zum Widerspruch: **Schuld** (verschärft durch Vorhersehbarkeit) und **Wiedergutmachungspflicht** (geknüpft an realen Schaden) zu trennen löst ihn. Schaden als Mittel bleibt verboten; vorhergesehene Nebenfolgen sind nur zulässig, wenn sie unvermeidlich und verhältnismäßig sind, und bleiben ersatzpflichtig ([v0.38](versiones/TEMO_Tratado_v38.md)). Bei einem schweren, unvorhersehbaren Unfall sind beide Seiten unschuldig: Den Schaden allein unter ihnen aufzuteilen ruiniert mindestens eine Seite, während ein gemeinsamer Fonds der an dieser Tätigkeit Beteiligten den Schaden deckt, ohne jemanden zu ruinieren oder Unbeteiligte zu belasten. Ein solcher Fonds darf nur unvorhersehbares Pech abdecken (wer Leichtsinn ersetzt, belohnt Nachlässigkeit) und soll bei Zahlungsunfähigkeit eines Schuldigen dem Opfer sofort helfen, ohne die Schuld zu erlassen oder persönliche Anerkennung zu ersetzen ([v0.39](versiones/TEMO_Tratado_v39.md)).
- **Gruppenentscheidungen und Kontrolle der Schiedsrichter.** Ohne Einstimmigkeit schützt ein Vetorecht den Ist-Zustand, während Mehrheitsabstimmungen in Zyklen geraten können, in denen die Tagesordnung entscheidet. Lokale Entscheidungen gewinnen bei lokalen Fragen und nutzen örtliches Wissen, scheitern allein aber an Schäden für Nachbarn (wie Flussverschmutzung) und eingeschlossenen Minderheiten; lokale Autonomie plus ein gemeinsames Mindestfundament schlägt beide Extreme ([v0.37](versiones/TEMO_Tratado_v37.md)). Rein hierarchische Kontrolle lässt immer eine unkontrollierte Spitze: Nötig sind wechselseitige Aufsicht und gleiche Regeln für Schiedsrichter wie Bürger. Gewaltenteilung bremst Einzelmissbrauch, doch nur Transparenz zusammen mit bürgerlicher Abberufbarkeit verhindert heimliche Absprachen — solange Bürokratie nicht teurer wird als die verhinderte Korruption ([v0.40](versiones/TEMO_Tratado_v40.md)).
- **Alles gemeinsam geprüft.** Alle sieben Säulen bestehen widerspruchsfrei in einem einzigen nicht-leeren Modell, ohne jemanden der Gruppensumme zu opfern. Keine Säule ist überflüssig (das Entfernen jeder einzelnen bricht einen konkreten Test), und mehrere gleich gültige Gesellschaften dürfen sich bei Schwellen oder Abmachungen legitim unterscheiden — womit objektive, Überschneidungs- und subjektive Zone sauber getrennt bleiben ([v0.42](versiones/TEMO_Tratado_v42.md)).
- **Anfängliche Abhängigkeit, Verflechtung und nicht-westliche Traditionen.** Gegenüber Einwänden aus chinesischer, buddhistischer und afrikanischer Ethik zeigt die Studie, wo ein rein vertragstheoretischer Ansatz zu kurz greift: Niemand kommt Verträge schließend zur Welt (Generationen brauchen zeitversetzte Gegenseitigkeit, aber ohne blinden Gehorsam zulasten Dritter); empfindungsfähige Wesen, die weder verhandeln noch kooperieren können, brauchen passiven Schutz auf Basis ihres Leids ohne unmögliche Pflichten; bei geteilten Gemeingütern lassen viele isoliert „harmlose“ Handlungen zusammen das System kippen und erfordern nachhaltige Obergrenzen; und abgestufte Fürsorge im Rahmen der Gerechtigkeit trifft genau den 2.500 Jahre alten Streit zwischen Mozi und Menzius ([v0.43](versiones/TEMO_Tratado_v43.md)).
- **Wirtschaftsrechnung, Geld und ihre moralischen Grenzen.** Unter gerechten Regeln und bei materiellen Gütern erhöht der Verlust wirtschaftlicher Rechenfähigkeit Unsicherheit und Verschwendung und macht die Welt schlechter für alle, die unnötigen Mangel und unnötiges Leid vermeiden wollen. Bei ersetzbaren Gütern unter wechselnder Knappheit verschwenden Preise strikt weniger als jeder feste Plan (bleibt die Knappheit gleich, verschwindet der Vorteil), doch eine Welt ohne Geld schlechter zu nennen verlangt das Offenlegen dieser Wertprämisse (N1). Zudem hat der bloße Preis drei blinde Flecken — er lässt Gemeingüter kollabieren, dient Ausbeutung ebenso gut wie Fürsorge und übersieht empfindungsfähige Wesen ohne Geld — und zerstört Unparteilichkeit, Recht und Würde, sobald öffentliche Ämter, Straflosigkeit oder Menschenleben verkäuflich werden ([v0.44](versiones/TEMO_Tratado_v44.md)).

## Was nicht behauptet wird

- **TEMO wird nicht als absolute Wahrheit bewiesen.** Jeder Satz gilt unter seinen Prämissen, und jede Prüfung benennt diese sowie die Folgen ihres Wegfalls.
- **Für einzelne Ideen wird keine Originalität beansprucht.** Fast alle stammen von bekannten Philosophen; der eigene Beitrag besteht darin, sie gemeinsam per Computer mit offenen Prämissen zu prüfen.
- **Viele Modelle sind klein und schematisch**, um einzelne Spannungen klar herauszuarbeiten (abgesehen von den allgemeinen Sätzen).
- **Herkunftsbias der Quellen.** Die meisten Versionen (v0.4 bis v0.42) stützen sich vorwiegend auf europäische und englischsprachige Literatur; ab [v0.43](versiones/TEMO_Tratado_v43.md) fließen direkte formale Prüfungen aus chinesischer, buddhistischer und afrikanischer Tradition ein, und die Arbeit bleibt offen für Kritik aus weiteren Kulturen.

## Überprüfung

- **Lean 4:** 524 Theoreme in Lean 4.19.0 (mit festgeschriebenem Mathlib-Commit), ohne `sorry` und ohne eigene Axiome; höchstens die Standard-Logikaxiome von Lean (`propext`, `Classical.choice` und `Quot.sound`) werden genutzt. [`lean/TEMO.lean`](lean/TEMO.lean) versammelt die 115 Hauptergebnisse.
- **Python:** 41 Programme (nur Standardbibliothek), die alle endlichen Modelle Fall für Fall prüfen.
- **Protokoll:** Der letzte Gesamtlauf führte 88 Befehle ohne jeden Fehler aus, dokumentiert im [Protokoll](versiones/TEMO_resultados_v44.txt).

Zum Nachvollziehen mit installiertem [elan](https://lean-lang.org/install/manual/):

```bash
lake exe cache get Mathlib.Logic.Equiv.Basic Mathlib.Order.Bounds.Basic Mathlib.Data.Finset.Card
lake build
./verificar.sh
```

## Aufbau

- [`TEMO_Tratado.md`](TEMO_Tratado.md): vollständige Synthese in klarer Sprache (auf Spanisch).
- [`versiones/`](versiones/README.md): Ausarbeitung, Prüfung, Tests und Protokoll jeder Version (v0.4 bis v0.44) samt Verlauf.
- [`lean/`](lean/TEMO.lean): Module nach Version und gemeinsamer Einstiegspunkt `TEMO.lean`.
- [`verificar.sh`](verificar.sh): baut und prüft das gesamte Projekt.

## Lizenz und Autorschaft

Die Texte stehen unter [CC BY 4.0](LICENSE-CC-BY-4.0.txt). Der Code (Lean, Python und Skripte) steht unter [Apache 2.0](LICENSE). Zitate anderer Autoren fallen nicht unter diese Lizenzen.

Forschung von Miquel Rodríguez Gámez (`ooMike1`), aufgebaut auf den Werken der zitierten Autorinnen und Autoren und entwickelt im Dialog mit KI-Assistenten. Lean prüft die Beweise; die Bewertung der Prämissen und die Deutung der Quellen bleiben dem Urteil der Leserschaft überlassen.

## Hauptquellen

- Anderson, E. (1993). *Values in Ethics and Economics*. Cambridge, MA: Harvard University Press. Zitiert nach Herzog (2025), „Markets“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/markets/)
- Arrow, K. J. (1959). „Rational Choice Functions and Orderings“. *Economica*, New Series, 26: 121–127.
- Barry, B. (1995). *Justice as Impartiality*. Oxford University Press. Zitiert nach Jollimore (2026), „Impartiality“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/impartiality/)
- Birch, J. (2024). *The Edge of Sentience: Risk and Precaution in Humans, Other Animals, and AI*. Oxford University Press. [Open Access](https://researchonline.lse.ac.uk/id/eprint/126246)
- Bok, H. (2014). „Baron de Montesquieu, Charles-Louis de Secondat“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/montesquieu/)
- Brogan, A. P. (1919). „The Fundamental Value Universal“. *The Journal of Philosophy, Psychology and Scientific Methods* 16 (4): 96–104. [DOI 10.2307/2940361](https://doi.org/10.2307/2940361)
- Broome, J. (2004). *Weighing Lives*. Oxford University Press.
- Calabresi, G. (1965). „The Decision for Accidents: An Approach to Nonfault Allocation of Costs“. *Harvard Law Review* 78 (4): 713–745. Zitiert nach Ripstein (2026), „Theories of the Common Law of Torts“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/tort-theories/)
- Chisholm, R. M. und Sosa, E. (1966). „On the Logic of 'Intrinsically Better'“. *American Philosophical Quarterly* 3: 244–249.
- Coleman, J. L. (2001). *The Practice of Principle: In Defence of a Pragmatist Approach to Legal Theory*. Oxford University Press. Zitiert nach Ripstein (2026), „Theories of the Common Law of Torts“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/tort-theories/)
- Condorcet, N. de (1785). *Essai sur l'application de l'analyse à la probabilité des décisions rendues à la pluralité des voix*. Paris. Zitiert nach List (2022), „Social Choice Theory“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/social-choice/)
- Draper, P. (1989). „Pain and Pleasure: An Evidential Problem for Theists“. *Noûs* 23 (3): 331–350. [DOI 10.2307/2215486](https://doi.org/10.2307/2215486)
- Dworkin, R. (2000). *Sovereign Virtue*. Cambridge, MA: Harvard University Press. Zitiert nach Lippert-Rasmussen (2023), „Justice and Bad Luck“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/justice-bad-luck/)
- Follesdal, A. (2022). „Federalism“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/federalism/)
- Frankfurt, H. (1999). „Autonomy, Necessity, and Love“. In *Necessity, Volition, and Love*, S. 129–141. Cambridge University Press. Zitiert nach Helm (2021), „Love“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/love/)
- Fraser, C. (2024 [2002]). „Mohism“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/mohism/)
- Gibbard, A. (1974). „A Pareto-Consistent Libertarian Claim“. *Journal of Economic Theory* 7 (4): 388–410.
- Good, I. J. (1967). „On the Principle of Total Evidence“. *The British Journal for the Philosophy of Science* 17 (4): 319–321. [DOI 10.1093/bjps/17.4.319](https://doi.org/10.1093/bjps/17.4.319)
- Goodman, C. (2024 [2010]). „Ethics in Indian and Tibetan Buddhism“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/ethics-indian-buddhism/)
- Gyekye, K. (2010). „African Ethics“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/african-ethics/)
- Hansson, S. O. und Grüne-Yanoff, T. (2022). „Preferences“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/preferences/)
- Harris, J. (1985). *The Value of Life: An Introduction to Medical Ethics*. London: Routledge.
- Hart, H. L. A. und Honoré, T. (1985 [1959]). *Causation in the Law*, 2. Aufl. Oxford University Press. Zitiert nach Moore (2024), „Causation in the Law“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/causation-law/)
- Hayek, F. A. (1945). „The Use of Knowledge in Society“. *American Economic Review* 35 (4): 519–530. Zitiert nach Schmidtz und Boettke (2025), „Friedrich Hayek“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/friedrich-hayek/)
- Herzog, L. (2025 [2013]). „Markets“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/markets/)
- Hobbes, T. (1651). *Leviathan*, Kap. 14 und 26. [Project Gutenberg](https://www.gutenberg.org/ebooks/3207)
- Hodges, W. (2020 [2001]). „Model Theory“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/model-theory/)
- Hooker, B. (2013). „Egoism, Partiality, and Impartiality“. In R. Crisp (Hrsg.), *The Oxford Handbook of the History of Ethics*, S. 719–728. Oxford University Press. Zitiert nach Jollimore (2026), „Impartiality“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/impartiality/)
- Hume, D. (1779). *Dialogues Concerning Natural Religion*, Teil XI. [Project Gutenberg](https://www.gutenberg.org/ebooks/4583)
- Jeske, D. (2026 [2002]). „Special Obligations“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/special-obligations/)
- Jollimore, T. (2026 [2002]). „Impartiality“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/impartiality/)
- Kant, I. (1785). *Grundlegung zur Metaphysik der Sitten*, Erster Abschnitt. Akademie-Ausgabe IV, 399. [korpora.org](https://korpora.org/kant/aa04/399.html)
- Kant, I. (1793). *Die Religion innerhalb der Grenzen der bloßen Vernunft*, Erstes Stück. Akademie-Ausgabe VI, 50. [korpora.org](https://korpora.org/kant/aa06/050.html)
- Kant, I. (1797). *Die Metaphysik der Sitten*, Einleitung. Akademie-Ausgabe VI, 224. [korpora.org](https://korpora.org/kant/aa06/224.html)
- Kolodny, N. und MacFarlane, J. (2010). „Ifs and Oughts“. *The Journal of Philosophy* 107: 115–143.
- Leibniz, G. W. (1710). *Theodicy*, Teil I, § 8. Übers. E. M. Huggard. [Project Gutenberg](https://www.gutenberg.org/ebooks/17147)
- Lippert-Rasmussen, K. (2023). „Justice and Bad Luck“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/justice-bad-luck/)
- Locke, J. (1689). *Second Treatise of Government*, Kap. II, § 13. [Project Gutenberg](https://www.gutenberg.org/ebooks/7370)
- Løgstrup, K. E. (2020 [1956]). *The Ethical Demand*. Übers. B. Rabjerg und R. Stern. Oxford University Press.
- Madison, J. (1788). *The Federalist*, Nr. 51. [Project Gutenberg](https://www.gutenberg.org/ebooks/1404)
- Marcus, R. B. (1980). „Moral Dilemmas and Consistency“. *The Journal of Philosophy* 77: 121–136.
- McIntyre, A. (2023). „Doctrine of Double Effect“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/double-effect/)
- Mill, J. S. (1859). *On Liberty*, Kap. 3. Zitiert nach Dworkin (2020), „Paternalism“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/paternalism/)
- Mill, J. S. (1863). *Utilitarianism*, Kap. 1. 7. Aufl., London, Longmans, Green, and Co., 1879. [Project Gutenberg](https://www.gutenberg.org/ebooks/11224)
- Mises, L. v. (1949). *Human Action: A Treatise on Economics*. New Haven: Yale University Press. Zitiert nach Herzog (2025), „Markets“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/markets/)
- Mongin, P. (2006). „Value Judgments and Value Neutrality in Economics“. *Economica* 73: 257–286. Zitiert nach Herzog (2025), „Markets“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/markets/)
- Montesquieu, C.-L. de Secondat (1748). *De l'esprit des lois*, Buch XI, Kap. 4. Zitiert nach Bok (2014), „Baron de Montesquieu, Charles-Louis de Secondat“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/montesquieu/)
- Moore, M. (2024). „Causation in the Law“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/causation-law/)
- Nagel, T. (1979). „Moral Luck“. In *Mortal Questions*. Cambridge University Press. Zitiert nach Nelkin (2025), „Moral Luck“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/moral-luck/)
- Nelkin, D. K. (2025). „Moral Luck“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/moral-luck/)
- Norcross, A. (1997). „Comparing Harms: Headaches and Human Lives“. *Philosophy & Public Affairs* 26 (2): 135–167.
- Nozick, R. (1974). *Anarchy, State, and Utopia*. New York: Basic Books. Zitiert nach Wenar (2025), „Rights“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/rights/)
- Parfit, D. (1984). *Reasons and Persons*. Oxford: Clarendon Press.
- Plantinga und Mackie, nach der *Internet Encyclopedia of Philosophy*: [„The Logical Problem of Evil“](https://iep.utm.edu/evil-log/).
- Rawls, J. (1993). *Political Liberalism*. New York: Columbia University Press. Zitiert nach Wenar (2025), „John Rawls“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/rawls/)
- Ripstein, A. (2026 [2022]). „Theories of the Common Law of Torts“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/tort-theories/)
- Rundle, K. (2026 [2016]). „The Rule of Law“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/rule-of-law/)
- Sandel, M. J. (2012). *What Money Can't Buy: The Moral Limits of Markets*. New York: Farrar Straus Giroux. Zitiert nach Herzog (2025), „Markets“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/markets/)
- Satz, D. (2010). *Why Some Things Should Not Be for Sale: The Moral Limits of Markets*. Oxford: Oxford University Press. Zitiert nach Herzog (2025), „Markets“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/markets/)
- Scanlon, T. M. (1998). *What We Owe to Each Other*. Harvard University Press.
- Scheffler, S. (1997). „Relationships and Responsibilities“. *Philosophy & Public Affairs* 26: 189–209. Zitiert nach Jeske (2026), „Special Obligations“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/special-obligations/)
- Sen, A. (1970). „The Impossibility of a Paretian Liberal“. *Journal of Political Economy* 78 (1): 152–157. Zitiert nach List (2022), „Social Choice Theory“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/social-choice/)
- Sen, A. (1971). „Choice Functions and Revealed Preference“. *Review of Economic Studies* 38: 307–317.
- Sidgwick, H. (1907). *The Methods of Ethics*, 7. Aufl., Buch III, Kap. XI. [Project Gutenberg](https://www.gutenberg.org/ebooks/46743)
- Singer, P. (1972). „Famine, Affluence, and Morality“. *Philosophy & Public Affairs* 1: 229–243.
- Smiley, M. (2022). „Collective Responsibility“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/collective-responsibility/)
- Steiner, H. (1994). *An Essay on Rights*. Oxford: Blackwell. Zitiert nach Wenar (2025), „Rights“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/rights/)
- Street, S. (2006). „A Darwinian Dilemma for Realist Theories of Value“. *Philosophical Studies* 127 (1): 109–166. [DOI 10.1007/s11098-005-1726-6](https://doi.org/10.1007/s11098-005-1726-6)
- Temkin, L. S. (1996). „A Continuum Argument for Intransitivity“. *Philosophy & Public Affairs* 25: 175–210.
- Urmson, J. O. (1958). „Saints and Heroes“. In A. I. Melden (Hrsg.), *Essays in Moral Philosophy*. University of Washington Press.
- Van Norden, B. (2024 [2004]). „Mencius“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/mencius/)
- Voorhoeve, A. (2014). „How Should We Aggregate Competing Claims?“. *Ethics* 125 (1): 64–87.
- Wenar, L. (2025 [2008]). „John Rawls“. *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/rawls/)
- Williams, B. (1965). „Ethical Consistency“. *Proceedings of the Aristotelian Society*, Suppl.-Bd. 39: 103–124. Zitiert nach McConnell (2022), „Moral Dilemmas“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/moral-dilemmas/)
- Williams, B. (1976). „Moral Luck“. *Proceedings of the Aristotelian Society*, Suppl.-Bd. 50: 115–135. Zitiert nach Nelkin (2025), „Moral Luck“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/moral-luck/)
- Williams, B. (1981). „Persons, Character and Morality“. In *Moral Luck*. Cambridge University Press. Zitiert nach Jollimore (2026), „Impartiality“, *Stanford Encyclopedia of Philosophy*. [Eintrag](https://plato.stanford.edu/entries/impartiality/)

Jede Einzelversion unter [`versiones/`](versiones/README.md) nennt ihre weiteren Quellen, wobei sämtliche wörtlichen Zitate am Original geprüft wurden.
