# Prüfbare Ethik · Synthese

**v0.54** · [English](SYNTHESIS.md) · [Español](SYNTHESIS.es.md) · [Català](SYNTHESIS.ca.md) · [中文](SYNTHESIS.zh.md) · [Français](SYNTHESIS.fr.md) · **Deutsch** · [日本語](SYNTHESIS.ja.md)

**Wo Logik endet und Wahl beginnt. Stand nach v0.54, 13. Dezember 2026.**

*Urheberschaft und Dank: Forschung von Miquel Rodríguez Gámez (`ooMike1`), ermöglicht durch den unverzichtbaren Beitrag künstlicher Intelligenz sowie durch die Mühe aller Wissenschaftlerinnen, Wissenschaftler, Philosophinnen, Philosophen und Denkenden, die der Menschheit Wissen gebracht oder zu bringen versucht haben.*

Dieses Dokument fasst in klarer Sprache zusammen, was diese Untersuchung geprüft hat, unter welchen Prämissen jedes Ergebnis gilt und welche Fragen offen bleiben. Sein Ziel ist es zu zeigen, **welche Prinzipien sich selbst widersprechen**, **welche Handlungen nach der Wahl ausdrücklicher Prämissen standhalten** und **wo in der Moral die Grenze zwischen Objektivem und Subjektivem verläuft — und wo sich beide überschneiden**. Jeder Abschnitt verlinkt auf die Versionen, die die Beweise, Prüfungen und Quellen enthalten. Die Hauptergebnisse werden gemeinsam in [`lean/Estudio.lean`](lean/Estudio.lean) geprüft.

**Minimaler Regelrahmen für eine offene Gesellschaft.** Unter den Prämissen der Untersuchung stützt eine freie Gesellschaft jeden Pfeiler mit dem leichtesten Mittel, das funktioniert: Sie überlässt Preise, Abmachungen, diskutierbare Ideen und den gelebten Alltag der Eigeninitiative, freien Vereinbarungen und geteilten Moral, und behält das Gesetz nur dem vor, wo das nicht ausreicht. Dieses Mindestfundament sichert Wiedergutmachung bei Gewalt, Diebstahl und Betrug, klare Abmachungen unter Fremden, Gerichtsverfahren mit Beweisen, die Schuld und Zufall trennen, einen benennbaren haftungsfähigen Betreiber hinter jedem autonomen KI-System sowie Grenzen gegen Schäden an Dritten, Gewalt und die Erschöpfung von Gemeingütern. Zugleich hält es den Zugang offen gegen Vorrechte, Kartelle und Monopole (mit offenen Netzen und leichtem Anbieterwechsel), hält öffentliche Ämter, Justiz, Menschenleben und Wesen ohne Vertrag vom Markt fern, unterwirft Schiedsrichter wechselseitiger Kontrolle, klaren Abrechnungen, Abberufbarkeit und wenigen Gesetzen mit Auslaufregeln, und verbessert sich im Laufe der Zeit durch umkehrbare Pilotprojekte und eine zweite Chance unter Achtung des Lebensnotwendigen. Auf diesem Fundament haben vielfältige freie Gesellschaften Platz ([v0.37](versiones/estudio_v37.md)–[v0.54](versiones/estudio_v54.md)), stets innerhalb jenes gesunden Bandes, in dem die Mindestgarantien die Prüfkapazität der Bürger nicht übersteigen, und mit ausgewogenen Bremsen gegen das schleichende Machtwachstum ([v0.53](versiones/estudio_v53.md), [v0.54](versiones/estudio_v54.md)).

## 1. Die Theorie

**Ausgangsgedanken.**
- Bewusstsein ist die Fähigkeit zu empfinden und Erfahrungen zu erleben. Sich selbst zu betrachten ist sein reflexiver Teil.
- Nicht jedes empfindungsfähige Wesen kann für seine Taten als moralisch Handelnder einstehen.
- Einen eigenen Willen zu haben verlangt, die eigene Richtung wählen zu können, nicht alles unter Kontrolle zu haben.
- Etwas tun zu können gibt kein Recht, es zu tun.
- Sich etwas vorzustellen heißt nicht, es zu wünschen, gutzuheißen oder zu tun. Das Böse zu verstehen verlangt nicht, es zu durchleben oder zu begehen.

**Das Gute.** Es umfasst, als bewusstes Wesen weiterzuexistieren, dass es einem gut geht, den eigenen Weg zu bestimmen und die Unversehrtheit zu wahren. Die Untersuchung reduziert nicht alles auf eine einzige Zahl und verrechnet das Wohl der einen nicht gegen das Leid, das anderen zugefügt wird.

**Die Gerechtigkeit.** Sie verlangt unparteiische Behandlung und setzt den Mitteln Grenzen. Dass etwas der Mehrheit nützt, jemand es braucht oder mehr weiß, gibt ihm allein noch keine Autorität über einen anderen. Hier werden Dinge unterschieden, die oft vermischt werden:
- sich verteidigen und einen anderen unterwerfen;
- einer Abmachung wirklich zustimmen und ohne Alternative nachgeben;
- nicht schaden und zur Hilfe verpflichtet sein;
- eine Pflicht haben und dass ein anderer sie mit Gewalt von dir erzwingen darf.

Ein kleineres Übel zu wählen gibt kein Recht, es jemandem aufzuzwingen.

**Die fünf vorgeschlagenen Regeln.** Die [v0.4](versiones/estudio_v04.md#22-núcleo-normativo-mínimo-propuesto) stellte fünf überprüfbare Regeln auf:

- **N1. Wer empfindet, zählt.** Leiden zählt als Grund, es zu verringern, sofern keine gewichtigen Gründe dagegen sprechen. Wohlergehen und das Weiterleben, wenn es gewünscht wird, zählen dafür.
- **N2. Keine Vorrechte nach Namen.** Gleiches Leiden erhält gleiche Berücksichtigung: Niemand ist allein deshalb mehr wert, weil er ist, wer er ist.
- **N3. Niemanden unterwerfen.** Niemand darf das Leben eines anderen ohne unabhängige Rechtfertigung für seine eigenen Zwecke benutzen. Dass es für die Gruppe in der Summe mehr bringt, reicht nicht.
- **N4. Gültige Abmachungen.** Eine Abmachung gilt nur, wenn die zustimmende Person versteht, frei entscheidet, Nein sagen kann und die Rechte Dritter nicht beeinträchtigt.
- **N5. Begrenzte Verteidigung.** Man darf sich selbst oder einen anderen innerhalb klarer Grenzen verteidigen.

Das sind ausdrückliche Vorschläge, keine bewiesenen Wahrheiten. Wirkliche Menschen wissen wenig und vermögen wenig; diese Regeln geben Orientierung, garantieren aber nicht, dass sich alle einig sind.

**Was nicht geleugnet werden kann (der Kern) und was Vorschlag bleibt.** Die [v0.33](versiones/estudio_v33.md) trennte das, was eine stimmige Moral nicht leugnen kann, ohne jemandem zugleich etwas und das Gegenteil zu befehlen:
- etwas tun zu können, es zu brauchen, mehr zu wissen, es zu wollen oder es als kleineres Übel zu sehen, begründet für sich allein keine Autorität, wenn zwei Menschen aufeinanderprallen;
- ein guter Zweck heiligt nicht jedes Mittel;
- niemand hat die Pflicht, widerstreitenden Ansprüchen zu gehorchen (erste Hälfte von N3);
- eine aufgezwungene Abmachung oder eine, die Rechte Dritter mit Füßen tritt, gilt nicht (N4);
- sich etwas vorzustellen heißt nicht, es gutzuheißen.

Die [v0.34](versiones/estudio_v34.md) vermaß die tatsächliche Reichweite dieses Kerns in vier Schritten:
- **Nicht gehorchen müssen reicht nicht, um Zwang zu verbieten:** Von „du musst nicht gehorchen“ zu „niemand darf dich zwingen“ zu gelangen verlangt die Brückenregel „niemanden zwingen, der keine Pflicht hat“. Logik allein lässt immer eine Moral ganz ohne Pflichten zu.
- **Keine Vorrechte nach Namen:** Verbindet man Stimmigkeit damit, dass Namen keine Rolle spielen ([v0.7](versiones/estudio_v07.md)), schließt das den Alleinherrscher aus und lässt völlig symmetrische Zusammenstöße unentschieden, erzwingt aber noch keine inhaltliche Gleichheit (N2 bleibt eigenständig).
- **Verpflichtend ist nur, was erfüllbar ist:** Wenn niemand unmögliche Pflichten hat, ist ein Wesen, das Regeln nicht befolgen kann, kein moralisch Handelnder. Um Dilemmata und unvereinbare Versprechen auszuschließen, muss zusätzlich verlangt werden, dass zwei Pflichten gemeinsam erfüllbar sind.
- **Zusammenstöße zwischen verschiedenen Personen:** Zu verlangen, dass alle ihre Pflichten zugleich in derselben Welt erfüllen können, erfasst physische Konflikte — etwa eine schmale Brücke gleichzeitig zu überqueren —, die v0.33 nicht sah.

Alles Übrige bleibt ausdrücklicher Vorschlag (was als Gut zählt, N1, N2, N5, die Regel des Nicht-Zwingens und die praktische Liebe aus [v0.36](versiones/estudio_v36.md)): Es zu verneinen erzeugt keinen logischen Widerspruch, und ohne gemeinsamen Richter kann sich kein Vorschlag nach seinem eigenen Maßstab zum „besten bekannten“ erklären.

**Die drei Zonen der Moral.** Als ein einziges System in [v0.42](versiones/estudio_v42.md) geprüft, trennt die Landkarte drei Bereiche:
- **Objektive Zone (hängt von niemandes Geschmack ab):** die Logik, dass es überhaupt eine Wahrheit gibt ([v0.27](versiones/estudio_v27.md)), die Grenzen, die widersprüchliche oder unmögliche Gebote verhindern ([v0.33](versiones/estudio_v33.md), [v0.34](versiones/estudio_v34.md)), sowie die bewiesenen Folgen zu Kooperation ohne Personen aufzusummieren, lokalen Entscheidungen gegenüber anpassungsfähigen Zentren, Risikoteilung, Machtkontrolle angesichts von Bürgerkosten, verrauschten Preisen und freiem Zugang, überflüssigen Gesetzen, Verteidigung ohne Zensur, prüfbaren öffentlichen Gründen, Grenzen digitalen Codes, ökologischer Obergrenze mit Vorrang für das Lebensnotwendige, umkehrbarer Reform mit Auslaufregeln, Verantwortung für autonome KI-Systeme, Spannungen zwischen Schutz und Transparenz sowie minimalen Bremsen gegen Machtwachstum samt ihren Grenzen ([v0.35](versiones/estudio_v35.md)–[v0.54](versiones/estudio_v54.md)).
- **Überschneidungszone (entsteht in Subjekten, legt aber reale Tatsachen oder Bindungen fest):** Leiden und Wohlergehen ([v0.4](versiones/estudio_v04.md), [v0.7](versiones/estudio_v07.md)), die nur erlebt durch jemanden bestehen, aber real sind, ob sie einem gefallen oder nicht; Abmachungen, Vertrauen und Bindungen aus freiwilliger Annahme oder geschaffener Abhängigkeit ([v0.24](versiones/estudio_v24.md), [v0.25](versiones/estudio_v25.md), [v0.41](versiones/estudio_v41.md)); Umsicht mit dem, was jeder weiß ([v0.22](versiones/estudio_v22.md), [v0.32](versiones/estudio_v32.md)); sowie Schadensverantwortung, gemeinsame Fonds und die von den Betroffenen ausgeübte Aufsicht ([v0.38](versiones/estudio_v38.md)–[v0.40](versiones/estudio_v40.md)).
- **Subjektive Zone (wo Logik weder entscheidet noch eingreifen darf):** die eigenen Lebensentwürfe, wen man mit eigenen Mitteln lieben und umsorgen will, ohne jemandem zu schaden ([v0.36](versiones/estudio_v36.md), [v0.41](versiones/estudio_v41.md)), mehr geben als geschuldet, zwischen unvereinbaren gerechten Gütern wählen ([v0.22](versiones/estudio_v22.md)) und sich auf inhaltliche Regeln verpflichten.

## 2. Die Methode

Es geht nicht darum, der Untersuchung um jeden Preis recht zu geben, sondern herauszufinden, unter welchen Bedingungen sie funktioniert und wo sie scheitert.

- **Jeden Schritt einordnen.** Es wird unterschieden, was Definition ist, was gewählte Prämisse, was Satz, was Gegenbeispiel und was offen bleibt.
- **Gegenbeispiele suchen.** Ein Gegenbeispiel erfüllt fast alle Prämissen und bringt die Schlussfolgerung dennoch zu Fall; so zeigt sich, welche Prämisse unverzichtbar war.
- **Per Computer prüfen.** Lean 4 überprüft jeden Beweis, und Python geht endliche Modelle Fall für Fall durch. Jede Version bewahrt ihre Prüfung und das Protokoll der Ausführung.
- **Über die Prämissen Buch führen.** Die [v0.9](versiones/estudio_v09.md#7-registro-de-supuestos) versammelte alle Annahmen in einer Tabelle, die jede spätere Version erweitert.
- **Allgemeine Sätze von schematischen Modellen trennen.** Seit der internen Prüfung von [v0.53](versiones/estudio_v53.md) werden ausdrücklich die allgemeinen strukturellen Ergebnisse (ohne feste Zahlen: Logik, wechselseitige Aufsicht im Kreis, kumulativer Kollaps, Trennung von Schuld und Wiedergutmachung sowie parametrische Bedingungen für Kontrolle, Preise und Subsidiarität) von den schematischen Modellen und Kriterienlisten mit veranschaulichenden Werten (`v0.37`–`v0.52`) unterschieden, die Stimmigkeit oder konkrete Gegenbeispiele zeigen, aber allein nicht beweisen, welche Werte in der realen Welt gelten.

## 3. Von meinen Gründen zu deinen

Zu bemerken, dass ein anderer leidet, verpflichtet für sich allein nicht dazu, es zu verhindern: Jemand kann es wissen und sich dennoch entscheiden, ihm zu schaden. Und dass eine Option dem Ganzen nützt, sagt nicht, wer das Recht hat, für wen zu entscheiden ([v0.6](versiones/estudio_v06.md)).

Wenn jemand allein davon ausgeht, sein eigenes Leiden zu lindern, schaffen weder die Logik noch das Verfolgen eigener Zwecke noch das Vertauschen von Namen Gründe gegenüber einem anderen Wesen. Sich um andere zu sorgen verlangt eine zusätzliche Prämisse ([v0.7](versiones/estudio_v07.md)). Die [v0.9](versiones/estudio_v09.md) untersucht vier klassische Versuche, diesen Sprung zu machen, und hält genau fest, welche Prämisse jeder braucht.

Die [v0.8](versiones/estudio_v08.md) zeigte zudem, dass die Sorge für das eigene zukünftige Ich und die Sorge für einen anderen dieselbe Art logischen Schritts verlangen, und grenzte vier praktische Fälle ein:
- wann es zählt, mehr Menschen zu retten;
- wann eine Erlaubnis vorausgesetzt werden darf, um einer bewusstlosen Person zu helfen;
- wann Schweigen als Zustimmung gilt;
- wann das Vorhersehen eines Problems zum früheren Handeln verpflichtet.

## 4. Schäden unterschiedlicher Schwere

Wie lassen sich sehr verschiedene Schäden vergleichen, ohne Menschen wie Zahlen aufzusummieren? Ohne zusätzliche Regeln ist nur dann klar, welche Option schlechter ist, wenn sie etwas verschlechtert, ohne irgendetwas zu verbessern. Will man außerdem verhindern, dass genügend leichte Beschwerden schwerer wiegen als ein Todesfall, muss man einen von drei Preisen zahlen ([v0.10](versiones/estudio_v10.md)):
- hinnehmen, dass genügend leichte Beschwerden am Ende einen schweren Schaden überwiegen;
- einen scharfen Sprung zwischen Schäden verschiedener Art setzen;
- oder akzeptieren, dass sich die Rangfolge von Vorlieben nicht immer in gerader Linie aneinanderreiht.

Dieser Sprung zwischen Schadensarten funktioniert, wenn er sich darauf stützt, ob der Schaden wirklich ausgeglichen werden kann ([v0.11](versiones/estudio_v11.md), [v0.12](versiones/estudio_v12.md)), sofern derjenige zahlt, der zustimmt ([v0.13](versiones/estudio_v13.md)). Doch das hat eine Grenze: Misst man einen Todesfall an den verlorenen Lebensjahren, gehen die Todesfälle fließend ineinander über und die Grenze löst sich auf; sie hält nur stand, wenn man am Willen zum Weiterleben misst ([v0.14](versiones/estudio_v14.md)).

Andererseits hat das bloße Vorhandensein von Bewusstsein im Universum nur über jene Wert, die es erleben; ihm einen eigenen unendlichen Wert zu geben führt dazu, dass das, was du jemandem schuldest, von Wesen abhängt, die deine Tat nicht einmal berührt ([v0.15](versiones/estudio_v15.md)). Und zählen nur Schäden ähnlicher Schwere, taucht immer eine Auswahl auf, bei der sich deine Entscheidung danach richtet, welche anderen Optionen daneben stehen ([v0.16](versiones/estudio_v16.md)).

## 5. Abmachungen und Dritte

Reichte die freie Vereinbarung zwischen Beteiligten aus, wäre ein Kartell ohne Gewalt und Betrug gültig. Um es für ungerecht zu halten, muss man einräumen, dass eine Abmachung ungerecht sein kann, auch wenn jede einzelne Handlung frei ist. Die vier klassischen Regeln, die es bremsen sollen, haben alle einen Preis ([v0.17](versiones/estudio_v17.md)):
- **Dritten nicht zu schaden** würde auch normalen Wettbewerb verbieten.
- **Den Wettbewerbspreis zu verlangen** nimmt den Anreiz, teuer zu entwickelnde Dinge zu erfinden.
- **Faires Spiel** hängt davon ab, welche Ausgangsregeln man als gegeben hinnimmt.
- **Preisabsprachen zu verbieten** verurteilt ein Kartell genauso wie eine Gewerkschaft.

## 6. Wissen, Sagen und die Meinung ändern

**Was man wissen kann** ([v0.18](versiones/estudio_v18.md)):
- Alles für wahr zu halten, was niemand widerlegt hat, führt dazu, zugleich eine Aussage und ihr Gegenteil anzunehmen, wenn die Erfahrung nicht entscheidet.
- Ein Signal taugt nur dann als Hinweis, wenn es häufiger auftritt, wenn etwas wahr ist, als wenn es falsch ist.
- Jeder weiß aus Erfahrung, dass er empfindet, doch kein Experiment beweist mit Gewissheit, ob ein anderes Wesen empfindet; Wesen, die die Erfahrung nicht ausschließt, vorsichtig zu behandeln, ist die klügste sichere Regel.

**Sagen, was man weiß** ([v0.20](versiones/estudio_v20.md), [v0.29](versiones/estudio_v29.md)):
- Wissen dient dem Ziel dessen, der es erhält: Es hilft beim Gutes- wie beim Schadentun.
- Für den Entscheidenden ist es nie schlechter, die ganze Wahrheit zu kennen, als belogen zu werden (Lügen heißt, an seiner Stelle zu entscheiden); doch eine vereinzelte Wahrheit zwischen falschen Überzeugungen kann ihn schlechter wählen lassen, und sie einem Angreifer zu sagen kann seinem Opfer schaden.
- Für jemanden, der richtig entscheidet, verschlechtert kostenlose Information nie das erwartete Ergebnis, auch wenn sie im Einzelfall schlecht ausgehen kann.

**Seine Meinung ändern** ([v0.21](versiones/estudio_v21.md)): An einer Vorliebe festzuhalten verstößt nur dann gegen die Vernunft, wenn man die ganze Wahrheit kennt, die andere Option dem eigenen Ziel besser dient und keine vorherige Bindung besteht.

## 7. Mehr Leben

Dass es mehr Bewusstsein gibt, macht die Welt nicht automatisch besser. Dass neue Leben geboren werden, verbessert die Welt — ohne das Wohlergehen der einen mit dem anderer zu verrechnen — dann, wenn freie Zusammenarbeit diejenigen besser stellt, die schon leben, niemanden schlechter stellt und die neuen Leben lebenswert sind.

Dieser Weg stößt an seine Grenze, sobald mehr Menschen weniger für jeden einzelnen lassen. Ab diesem Punkt verlangt nur noch das Aufsummieren des Wohlergehens aller, weiter Leben hinzuzufügen, selbst wenn jeder Einzelne verarmt. Und jemanden hinzuzufügen, der niemandes Leben verändert, ist weder besser noch schlechter; doch diese Neutralität lässt sich nicht ohne Widerspruch als einfache Gleichheit behandeln ([v0.19](versiones/estudio_v19.md)).

## 8. Pflichten, Zusammenarbeit, Schaden, Macht und Bindungen

**Das Beste und das Geschuldete** ([v0.22](versiones/estudio_v22.md), [v0.23](versiones/estudio_v23.md)):
- Was tatsächlich am besten ist, weiß man unter Umständen nicht: Sind zehn Bergleute in einem von zwei Schächten eingeschlossen und man weiß nicht in welchem, ist das Geschuldete eine sichere Handlung, von der man weiß, dass sie nicht die bestmögliche ist.
- Drei Hilfsregeln führen zu sehr verschiedenen Ergebnissen: **nichts verschwenden** verpflichtet nur, wenn es dich nichts kostet (es verpflichtet nicht, ein Kind aus einem Teich zu ziehen, wenn man dabei nass wird); **tun, was die Summe am meisten mehrt** verpflichtet sogar dazu, sich auf eine Granate zu werfen, und lässt keinen Raum für freie Großzügigkeit; **eine Schwelle setzen** verpflichtet am Teich und nicht bei der Granate, erfordert aber eine Entscheidung darüber, wo der Schnitt liegt.
- Ist das Geschuldete beim Hinzufügen und Wegnehmen von Optionen in sich stimmig, legt es ein eindeutiges „Bestes“ fest, und dieses „Beste“ liefert wieder dieselbe Pflicht: Logik allein entscheidet nicht, was zuerst kommt.

**Vertrauen und übernommene Pflichten** ([v0.24](versiones/estudio_v24.md), [v0.25](versiones/estudio_v25.md)):
- Jemandem zu vertrauen reicht nicht aus, um etwas mit Gewalt von ihm zu fordern, wenn nicht ersichtlich ist, was er dafür erhält; doch es begründet eine stille Sorgepflicht, die mit der Annahme einklagbar wird; und wer einen anderen von sich abhängig macht, muss liefern oder rechtzeitig warnen.
- Anzunehmen, dass „es Pflichten gibt“, schließt nur aus, dass alles gleichgültig sei, entscheidet aber keinen Einzelfall. Was man nur sich selbst verspricht, kann man wieder lösen; bindend sind Verpflichtungen, die vor einem anderen übernommen wurden.

**Persönliche Freiheit gegen das Vermeiden von Verschwendung** ([v0.35](versiones/estudio_v35.md)):
- Mischen sich zwei Menschen in das ein, was der andere tut, prallt der Schutz ihrer Privatsphäre (N3) mit dem Ziel zusammen, für beide schlechtere Ergebnisse zu vermeiden. Es genügt, dass einer von beiden tolerant ist, damit kein Kreislauf entsteht.
- Eine freiwillige Abmachung (N4) erlaubt Zusammenarbeit ohne Zwang, zerbricht aber ohne echte Bindung. Und wenn sich das, was jeder will, umkehrt je nachdem, was der andere tut, prallen die eigenen Privatsphären ohne stabile Lösung aufeinander.

**Praktische Liebe als Vorschlag** ([v0.36](versiones/estudio_v36.md)):
- Die Untersuchung übernimmt die freiwillige Fürsorge gegenüber jedem Bewusstsein als ausdrücklichen Vorschlag, der der Gerechtigkeit (N3–N4) untergeordnet und logisch nicht ableitbar ist.
- Gegenseitige Fürsorge stabilisiert Zusammenarbeit ohne Gewalt und bewegt dazu, über das Geschuldete hinaus zu helfen; doch allein gegenüber einem Egoisten fürsorglich zu handeln, setzt einem Missbrauch aus.
- Keine Liebe gibt das Recht, jemandem „sein Bestes“ mit Gewalt aufzuzwingen, und niemand kann verpflichtet sein, unwillkürliche Zuneigung zu empfinden — sondern nur, fürsorglich zu handeln.

**Gruppenentscheidungen und Dezentralisierung** ([v0.37](versiones/estudio_v37.md)):
- Ohne Einstimmigkeit begünstigt ein Vetorecht für jeden, nichts zu ändern, während Mehrheitsabstimmungen in Kreisläufe geraten können, in denen derjenige entscheidet, der die Abstimmungsreihenfolge festlegt, und in denen Minderheiten Schaden nehmen können.
- Lokal zu entscheiden funktioniert in eigenen Angelegenheiten besser, nutzt das Wissen aus der Nähe und erlaubt es wegzugehen, wenn etwas schiefgeht (N4).
- Dennoch versagt das Lokale allein in drei Fällen: bei Schäden für Nachbarn ohne Stimmrecht (etwa der Verschmutzung eines Flusses), bei Gemeingütern und bei ohne Ausweg eingeschlossenen Minderheiten. Lokale Eigenständigkeit mit einem gemeinsamen Mindestfundament zu verbinden übertrifft beide Extreme, solange dieses gemeinsame Fundament nicht verdirbt.

**Schaden, Wiedergutmachung, Vorhersehbarkeit und Verantwortung** ([v0.38](versiones/estudio_v38.md)):
- Schaden anhand seiner Wiederherstellungskosten zum Marktpreis zu bemessen bringt bei ersetzbaren Gütern Objektivität, scheitert aber, wenn es den **immateriellen Schaden** vergisst (der ehrliche Anerkennung verlangt, nicht nur Geld), wenn es Verletzungen nach dem Gehalt des Opfers bemisst (gegen N2) oder wenn es dem Tod einen endlichen Preis gibt.
- Da ein Tod nicht rückgängig gemacht werden kann, besteht die Pflicht nicht im Unmöglichen, sondern darin, die Folgen zu mildern und die Verfehlung anzuerkennen.
- Kein einziger Maßstab kann zugleich das messen, was jemand kontrollierte, und den zufällig eingetretenen Schaden: **Schuld** (verschärft durch Vorhersehbarkeit) und **Wiedergutmachungspflicht** (gebunden an den realen Schaden) zu trennen löst das Paradoxon.
- Schaden als Mittel einzusetzen ist ausgeschlossen (N3); ein vorhergesehener Begleitschaden ist nur zulässig, wenn es keine saubere Alternative gibt und er verhältnismäßig ist, und selbst dann hinterlässt er einen realen Schaden, der zu ersetzen ist. Überlässt jemand einem freien Dritten ein Mittel und war der Missbrauch vorhersehbar, haften beide, ohne den Dritten jemals freizustellen.

**Soziale Wiedergutmachung, schuldlose Unfälle und geteiltes Risiko** ([v0.39](versiones/estudio_v39.md)):
- Bei einem großen unvorhersehbaren Unfall gibt es zwei Unschuldige (Opfer und schuldlosen Verursacher): Den Schlag nur zwischen ihnen aufzuteilen ruiniert mindestens einen von beiden, während ein gemeinsamer Fonds der an dieser Tätigkeit Beteiligten den Schaden ausgleicht, ohne jemanden zu ruinieren.
- Dieser Beitrag rechtfertigt sich durch die gemeinsame Tätigkeit oder eine vorherige Vereinbarung (N4), ohne unbeteiligte Dritte zu belasten (N3) oder der Gruppe Schuld zuzuschreiben; bei Unglücken ohne jede gemeinsame Verbindung hängt Hilfe von den Vorschlägen ab (N1 oder v0.36).
- Der Fonds darf nur das Unvorhersehbare abdecken: Zahlt er ebenso bei vermeidbarem Leichtsinn, belohnt er Nachlässigkeit und stellt alle schlechter. Und wenn ein Schuldiger heute nicht zahlen kann, schützt ein Ausfallfonds, der dem Opfer die Zahlung vorstreckt und dabei die Schuld des Verursachers bestehen lässt, das Opfer, ohne die Verfehlung zu erlassen oder die moralische Anerkennung zu ersetzen.

**Kontrolle des Schiedsrichters und Wechselseitigkeit der Verantwortung** ([v0.40](versiones/estudio_v40.md)):
- In jeder endlichen Gruppe lässt eine Aufsicht nur von oben nach unten immer eine Spitze ohne Aufsicht; damit niemand über sich selbst richtet, braucht es einen Kreis wechselseitiger Kontrolle (mindestens zwei Instanzen).
- Wenn der Schiedsrichter über eigene Missbräuche richtet oder außerhalb der Regel steht, die er von den Bürgern verlangt, lohnt sich Missbrauch für ihn immer; Verantwortung muss wechselseitig sein.
- Gegenseitige Gegengewichte bremsen den Alleingang beim Missbrauch, lassen aber zu, dass sich die Aufseher im Geheimen absprechen, wenn Intransparenz herrscht oder die Betroffenen sie nicht abberufen können. Erst wenn der Kreislauf durch Transparenz und Abberufbarkeit durch die Bürger geschlossen wird, bleibt Ehrlichkeit als einziger stabiler Ausweg und gibt der Subsidiarität ihren Vorteil zurück — mit der praktischen Grenze, dass zu viel gestapelte Bürokratie mehr kostet als die vermiedene Korruption.

**Nahe Bindungen gegen Unparteilichkeit** ([v0.41](versiones/estudio_v41.md)):
- Zuerst für die eigenen Angehörigen zu sorgen passt zu gleichen Regeln für alle: Die Regel „jeder sorgt besonders für die Seinen“ vergibt keine Vorrechte nach Eigennamen.
- Die praktische Grenze trennt die **Privatsphäre** (die eigene Zeit und Mittel ohne Schaden für andere für die Seinen einzusetzen ist legitim) vom **gemeinsamen Amt** (einen Nahestehenden mit geringerer Eignung aus einem öffentlichen Amt oder gemeinsamen Fonds heraus zu bevorzugen ist ungerechte Vetternwirtschaft und verpflichtet dazu, sich aus dem Fall zurückzuziehen).
- Keine Bindung erlaubt es, einem unschuldigen Dritten zu schaden (N3). Bei der Verteilung von Hilfe in fremden extremen Notlagen verlangt der Ausgleich zwischen Zuneigung und Dringlichkeit die Wahl einer ausdrücklichen Schwelle. Und berechtigte besondere Pflichten entstehen aus freier Annahme oder daraus, die Abhängigkeit geschaffen zu haben, niemals aus aufgezwungenen Gruppenetiketten oder schädlicher Komplizenschaft.

**Vereinheitlichte Gesamtprüfung und Landkarte der drei Zonen** ([v0.42](versiones/estudio_v42.md)):
- Die sieben Pfeiler von v0.33 bis v0.41 wurden gemeinsam in einem einzigen nicht-leeren Modell geprüft, ohne jemanden für die Gruppensumme zu opfern.
- Kein Pfeiler ist überflüssig: In einem Stresstest mit `128` Kombinationen bringt das Entfernen jedes einzelnen der sieben ein konkretes Ergebnis zu Fall, und nur die vollständige Kombination besteht alle Prüfungen.
- Zugleich bestehen vielfältige, gleichermaßen gültige Gesellschaften, die bei Schwellenwerten oder Abmachungen legitim voneinander abweichen; damit ist die Trennung zwischen objektiver Zone, Überschneidungszone und subjektiver Zone belegt.

**Anfängliche Abhängigkeit, gegenseitige Verflechtung und nicht-westliche Traditionen** ([v0.43](versiones/estudio_v43.md)):
- Niemand beginnt das Leben damit, Verträge zu unterschreiben: Sofortige Gegenleistung zu verlangen lässt kleine Kinder und verletzliche Ältere im Stich, während blinder hierarchischer Gehorsam schädliche Befehle gegen Dritte deckt. Zeitlich versetzte Gegenseitigkeit, begrenzt durch Gerechtigkeit (im Gespräch mit der konfuzianischen Tradition und der afrikanischen Gemeinschaftsethik), trägt alle Generationen, ohne blinde Unterwerfung zu verlangen.
- Schutz auf Vertragspartner oder Kooperierende zu beschränken schließt Wesen aus, die empfinden, aber weder Verträge schließen noch mitwirken können (was die Lücke aus v0.19 schließt). Schutz aufgrund von Empfindungsfähigkeit (N1 und buddhistisches Nicht-Schaden) deckt alle empfindenden Wesen mit passivem Schutz ab, ohne Wesen, die Regeln nicht befolgen können, unmögliche Pflichten aufzuerlegen.
- Bei miteinander verflochtenen Gemeingütern übersieht eine vereinzelte zweiseitige Regel den Kollaps durch Anhäufung: Eine kleine Tat zerstört allein nichts, aber genügend gleichartige Taten bringen das System zum Einsturz, was gemeinsame nachhaltige Obergrenzen erfordert.
- Die klassische chinesische Debatte zwischen Mozi (umfassende Fürsorge) und Mengzi (Mencius, familiäre Verwurzelung) trifft sich mit v0.41: Abgestufte, durch Gerechtigkeit begrenzte Fürsorge vermeidet zugleich Stammesaggression, das Auslöschen der Familie und Vetternwirtschaft in gemeinsamen Ämtern.

**Wirtschaftsrechnung, Geld und ihre Grenzen** ([v0.44](versiones/estudio_v44.md)):
- **Unter gerechten Regeln und bei materiellen Gütern erhöht der Verlust der Fähigkeit zur Wirtschaftsrechnung die Unsicherheit und Verschwendung und macht die Welt schlechter für alle, die unnötige Knappheit und unnötiges Leiden vermeiden wollen.**
- Bei ersetzbaren Gütern mit wechselnder Knappheit verschwendet die Orientierung an Preissignalen streng weniger als jeder feste Plan ohne Preise; ändert sich die Knappheit nicht, verschwindet dieser Vorteil.
- Dass es weniger Verschwendung gibt, ist eine beschreibende Tatsache: Um eine Welt ohne Wirtschaftsrechnung für schlechter oder unerwünscht zu erklären, muss ausdrücklich eine Wertprämisse hinzugefügt werden (N1, „weniger Verschwendung nützlicher Ressourcen ist besser“); ist sie einmal hinzugefügt, ist die Folgerung für alle, die sie teilen, objektiv.
- Der Preis ohne moralische Grenzen hat drei blinde Flecken: Er billigt private Entnahmen, die Gemeingüter zum Kollaps bringen (v0.43), verstärkt je nach Ziel des Rechnenden sowohl Missbrauch als auch Wohlergehen (v0.20) und lässt empfindende Wesen ohne Geld unsichtbar.
- Öffentliche Ämter, rechtliche Straflosigkeit, moralische Anerkennung oder Menschenleben mit einem Marktpreis zu versehen bricht die Unparteilichkeit (v0.41), die Gegenseitigkeit vor dem Gesetz (v0.40) und die Würde (v0.38): Geld funktioniert gut als begrenztes Werkzeug innerhalb eines gerechten gemeinsamen Fundaments, nicht als allgemeiner Maßstab jeden Wertes.

**Freier Wettbewerb, Nullmarge, Monopole und Kaperung des Schiedsrichters** ([v0.45](versiones/estudio_v45.md)):
- Bei reproduzierbaren Gütern ohne rechtliche Hürden drückt der Preiswettbewerb den Übergewinn gegen null und erweitert den Zugang gegenüber dem Monopol; doch nur auf den Durchschnitt der Marge zu schauen täuscht, weil ein Monopol (`+m`), das durch einen Ruin (`-m`) ausgeglichen wird, ebenfalls den Durchschnitt null ergibt.
- Den Staat zurückzuziehen beseitigt rechtliche Vorrechte, verhindert aber nicht alle Monopole: Hohe Fixkosten schaffen ein natürliches Monopol, der Netzeffekt bündelt freie Entscheidungen, und freiwillige Kartelle ahmen den Monopolisten nach ([v0.17](versiones/estudio_v17.md)).
- Vom ersten Tag an eine Nullmarge zu erzwingen verhindert, teure Erfindungen zu amortisieren (`acceso = 0`); der dynamische Wettbewerb — zeitweilige Marge für Erfindungen, gefolgt von raschem Abschmelzen bis auf die Kosten — übertrifft beim Zugang sowohl die erzwungene Nullmarge als auch das Dauermonopol mit einem niedrigen, aber positiven Durchschnitt (vom ersten Tag an zu Kosten zu arbeiten verlangt eine separate Vorfinanzierung).
- Ein straffreier Schiedsrichter verwandelt Monopolschranken in beiderseitigen Gewinn (regulatorische Kaperung), während ein Markt ohne gemeinsames Fundament Gemeingüter zum Kollaps bringt: Es gilt, freien Zugang mit einem gemeinsamen Mindestfundament unter wechselseitiger Kontrolle, Transparenz und Abberufbarkeit durch die Bürger zu verbinden ([v0.40](versiones/estudio_v40.md)).

**Geteilte Moral, sozialer Druck und Kriterium für überflüssige Gesetze** ([v0.46](versiones/estudio_v46.md)):
- In überschaubaren Gemeinschaften, in denen moralische Hemmung und Ruf die Versuchung überwiegen (`tent < m + rep`), tragen geteilte Normen das Zusammenleben ohne Zwangsgesetz und ohne Überwachungskosten; doch sozialer Druck allein versagt bei Anonymität, bei persönlichen Kosten des Boykotts oder Sanktionierens, bei unbewiesenen Gerüchten über Unschuldige, bei eingeschlossenen Minderheiten ([v0.37](versiones/estudio_v37.md)) und beim Kollaps geteilter Güter ([v0.43](versiones/estudio_v43.md)).
- Wo die geteilte Moral bereits ausreicht (`e < m`), verdrängt eine milde Geldstrafe (`f ≤ e`) die moralische Pflicht hin zu einem erlaubten Preis, zerstört die Einhaltung und verschlimmert die gesellschaftlichen Kosten, und eine überflüssige harte Strafe verschwendet Verwaltung; nur wenn die moralische Grundlage fehlt (`m ≤ e`), verbessert eine richtig bemessene Regel die Bilanz.
- Übersteigt die rechtliche Komplexität die Prüfkapazität der Bürger (`K < L`), verschwindet die wirksame Transparenz und die Absprachen der Schiedsrichter kehren zurück, selbst wenn Abberufbarkeit besteht ([v0.40](versiones/estudio_v40.md)), während aufwendiger fester Papierkram kleine Wettbewerber verdrängt und große schützt, ohne Monopole beim Namen zu nennen ([v0.45](versiones/estudio_v45.md)).
- Ein Kriterium aus vier unabhängigen Filtern — Schutz Dritter oder von Gemeingütern, Unzulänglichkeit freiwilliger Moral, positive Kostenbilanz sowie Klarheit bei gleichem Zugang — trennt objektiv überflüssige Gesetze von einem notwendigen rechtlichen Mindestfundament und belässt dazwischenliegende Vorsorgerisiken in der pluralen Zone jeder Gesellschaft ([v0.42](versiones/estudio_v42.md)).

**Toleranzparadoxon, Verhaltensgrenze und Kaperung des Zensors** ([v0.47](versiones/estudio_v47.md)):
- Es gibt kein logisches Paradoxon, wenn Toleranz als gleiche und miteinander vereinbare Freiheit für alle formuliert wird ([v0.34](versiones/estudio_v34.md)): Unterwerfung auszuschließen (N5) bewahrt das freie Zusammenleben, während das Dulden von Unterwerfung mit der Freiheit des Opfers unvereinbar ist und die offene Gesellschaft bei jedem aktiven Zwang in endlicher Zeit zum Einsturz bringt (`L ≤ t * c`), ebenso wie das Beschneiden friedlicher Freiheiten im Namen der Verteidigung (`L ≤ t * r`).
- Diskutierbare Meinungen von Gewalt oder unmittelbarer Anstiftung ohne Spielraum für Debatte zu trennen ist beiden Extremen überlegen: Solange Gegenargument und öffentliche Meinung die Idee eindämmen (`dano < arg + rep`), kostet Debattieren `0` im Vergleich zur Zensur (und diskutierbare Meinungen zu verbieten erweist sich in [v0.46](versiones/estudio_v46.md) als überflüssiges Gesetz); bei Zwang oder unmittelbarer Gefahr übertrifft begrenzte rechtliche Verteidigung das Vertrauen allein auf die Debatte.
- Einem straffreien Schiedsrichter ([v0.40](versiones/estudio_v40.md)) oder einem, der mit vagen Etiketten ausgerüstet ist, die die Prüfkapazität der Bürger übersteigen (`K < V`, [v0.46](versiones/estudio_v46.md)), Vetomacht zu geben, schaltet die Transparenz aus, öffnet erneut die Absprache `(corrupto, corrupto)` und bringt friedliche Andersdenkende zum Schweigen.
- Vier unabhängige Anforderungen — zwanghaftes oder unmittelbar drohendes Verhalten, öffentlicher Beweis und klares Kriterium, wechselseitige Kontrolle mit Abberufbarkeit sowie Verhältnismäßigkeit — trennen rechtmäßige Verteidigung von willkürlicher Zensur; in der präventiven Grauzone bleibt die Schwelle je nach institutioneller Stabilität im vernünftigen Pluralismus ([v0.42](versiones/estudio_v42.md)) und gewaltfreie Kritik oder gesellschaftliche Distanz in der privaten Freiheit.

**Mystische Erfahrungen, widersprüchliche Zeugen und Legitimation von Regierungen** ([v0.48](versiones/estudio_v48.md)):
- Wenn eine transzendente Ursache und ein veränderter Bewusstseinszustand dasselbe Erleben und denselben Bericht hervorbringen ([v0.18](versiones/estudio_v18.md)), entscheidet das Erlebte nicht zwischen beiden, und das Vervielfachen von Zeugen mit gemeinsamer Physiologie oder Kultur ohne individuellen Vorteil erhält das Patt exakt aufrecht ([v0.26](versiones/estudio_v26.md)).
- Bei widersprüchlichen mystischen Zeugen irrt notwendig mindestens einer, die subjektive Stärke entscheidet das Patt nicht, und mystische Erfahrung kann in keiner stimmigen ([v0.33](versiones/estudio_v33.md)) und gemeinsam erfüllbaren ([v0.34](versiones/estudio_v34.md)) Moral aus sich heraus Autorität verleihen.
- Regierungen durch nicht überprüfbare private mystische Beglaubigungen oder unwiderrufliche heilige Mandate zu legitimieren macht den Herrscher zum Richter in eigener Sache und hält die Absprache `(corrupto, corrupto)` am Leben ([v0.40](versiones/estudio_v40.md)); nur prüfbare öffentliche Vernunft (`L ≤ K`, [v0.46](versiones/estudio_v46.md)) mit Abberufbarkeit durch die Bürger schließt den Kontrollkreis.
- Die mystische Erfahrung fügt sich vollständig ins Privatleben ein (persönlicher Sinn oder Mitgefühl, [v0.36](versiones/estudio_v36.md)) sowie in spirituelle Gemeinschaften, die vier unabhängige Bedingungen erfüllen: freiwilliger Beitritt, freier Austritt, kein Zwang gegen Dritte und Trennung vom öffentlichen Amt ([v0.37](versiones/estudio_v37.md), [v0.42](versiones/estudio_v42.md)).

**Offene Register ohne Einzelschiedsrichter (Blockchain und Bitcoin) und ihre Grenzen gegenüber der physischen Welt** ([v0.49](versiones/estudio_v49.md)):
- Bei rein digitalen Binnenregeln (Doppelausgaben verhindern und eine Ausgabeobergrenze festlegen) zeigen Bitcoin und öffentliche Blockchains durch Tatsachen, dass offene mechanische Prüfung Missbrauch ohne straffreien Einzelschiedsrichter blockiert ([v0.40](versiones/estudio_v40.md)) und einen glaubwürdigen Ausweg bei Sperren oder Geldmissbrauch bietet ([v0.37](versiones/estudio_v37.md)).
- Aus Sicht des digitalen Registers tragen eine frei erfüllte Lieferung und ein Betrug oder eine Unterschrift unter Drohung dieselbe gültige Signatur ([v0.18](versiones/estudio_v18.md)): Den Code mit der physischen Welt zu verbinden bringt wieder ein menschliches Orakel ins Spiel, das für Missbrauch und Absprachen anfällig ist ([v0.40](versiones/estudio_v40.md)), während ohne Betrug die direkte Zahlung Kosten spart und bei Betrug Vermittlung oder Treuhandverwahrung (*Escrow*) den Schaden verringert.
- Sicherheit ohne Staat erfordert eine ehrliche Mehrheit (`poderAtacante < poderHonesto`), kann durch feste Prüfungskosten oder Netzeffekte ausgehöhlt werden ([v0.45](versiones/estudio_v45.md), [v0.46](versiones/estudio_v46.md)) und bleibt blind gegenüber dem Kollaps physischer Gemeingüter ([v0.43](versiones/estudio_v43.md), [v0.44](versiones/estudio_v44.md)).
- Vier unabhängige Bedingungen — rein digitale Tatsache, gestreute Prüfung, abgedeckte Außenwirkungen und Freiwilligkeit — grenzen ab, wann das Register ohne Schiedsrichter ausreicht; bei mittleren Risiken zwischen unumkehrbarer Zahlung und Vermittlung zu wählen gehört in den Pluralismus und die private Freiheit ([v0.42](versiones/estudio_v42.md)).

**Lebensnotwendiger Fußabdruck, nachhaltige Obergrenze, ungleicher Bedarf und freiwillige Regeneration** ([v0.50](versiones/estudio_v50.md)):
- Verlangt ein Leben mit grundlegendem Wohlergehen einen unvermeidlichen Fußabdruck (`hVital > 0`), opfert das Minimieren von Verschmutzung um jeden Preis das Leben selbst dann, wenn die Umwelt diesen Fußabdruck ohne Kollaps aufnimmt; in einer bereits sauberen Umwelt (`stock = 0`) ist ein negativer Saldo unmöglich und kann unter „Sollen setzt Können voraus“ ([v0.34](versiones/estudio_v34.md)) keine allgemeine Pflicht sein, und ihn ohne Obergrenze zu fordern verwischt die Grenze zwischen Pflicht und Großzügigkeit ([v0.22](versiones/estudio_v22.md)).
- Schließt die offene Frage aus [v0.43](versiones/estudio_v43.md): Bei ungleichem, aber tragfähigem Grundbedarf (`nA + nB ≤ u`, `u / 2 < nB`) lässt die blinde Gleichverteilung die verletzlichere Person ungeschützt, während der Vorrang des Lebensnotwendigen vor Luxusemissionen beide Minima ohne Kollapsschaden deckt, und aktive Regeneration (`reg > 0`) den gemeinsamen Spielraum auf `u + reg` erweitert.
- Schädliches Übermaß (Wiedergutmachungspflicht), gerechte Einhaltung innerhalb des Kontingents und netto negative Regeneration (freiwillige Großzügigkeit über die Pflicht hinaus, die frühere Überlastungen abbaut, [v0.36](versiones/estudio_v36.md)) zu trennen vermeidet sowohl Nachsicht gegenüber Schaden als auch den Ruin Unschuldiger durch geerbte Schulden ([v0.39](versiones/estudio_v39.md)).
- Schmutzige Verfahren durch saubere zu ersetzen (`hL ≤ u < hS`) übertrifft sowohl unbegrenzte Verschmutzung als auch Kürzungen am Lebensnotwendigen; zusätzliche grüne Vorsorgereserven bleiben im Pluralismus und freiwillige Regeneration in der privaten Freiheit ([v0.42](versiones/estudio_v42.md)).

**Umsichtige Reform, Auslaufregeln, Portabilität und zweite Chance** ([v0.51](versiones/estudio_v51.md)):
- Unter Ungewissheit eine Reform in einer Pilotgemeinschaft mit Umkehrmöglichkeit zu testen (`cRev < (n * T - 1) * d`) begrenzt Verluste und vermeidet gesellschaftlichen Ruin gegenüber einer schlagartigen Einführung in der gesamten Gesellschaft, wobei ein ausdrücklicher Verzögerungspreis `(n - 1) * g` in Kauf genommen wird, falls sie sich als gut erweist — mit der umgekehrten Grenze, bei unmittelbar bevorstehenden unumkehrbaren Kipppunkten nicht zu zögern ([v0.43](versiones/estudio_v43.md)).
- Selbst wenn man in einem transparenten Minimalstaat beginnt (`L0 ≤ K`), schaltet das Anhäufen von Vorschriften ohne Abbau oder mit unzureichendem Abbau (`p < a`) die Transparenz in endlicher Zeit aus und öffnet erneut Absprachen ([v0.40](versiones/estudio_v40.md), [v0.46](versiones/estudio_v46.md)), während blindes Streichen das Mindestfundament durchlöchert: Nur regelmäßiger, am Mindestfundament begrenzter Gesetzesabbau (`Lmin ≤ L0 ≤ K`, `a ≤ p`) bewahrt beide Grenzen zu jedem Zeitpunkt `t`.
- Bei Monopolen aus dem Netzeffekt ([v0.45](versiones/estudio_v45.md)) hebt die Verbindung aus Interoperabilität und reibungsloser Portabilität (`cCambio = 0`) den Größenvorteil auf und bringt den Qualitätswettbewerb ohne preissetzende Regulierungsbehörde zurück, während verbleibende Wechselkosten die Bindung aufrechterhalten und ein schwerfälliger technischer Standard kleine Neuerer verdrängt ([v0.46](versiones/estudio_v46.md)).
- Die Lücke aus [v0.39](versiones/estudio_v39.md) schließend bringt es beim Eintreiben von Schulden eines Schuldigen sogar dem Opfer streng mehr Geld zurück, das Existenzminimum zu schützen und über mehrere Zeiträume aus dem Überschuss einzuziehen (`ing < T * (ing - mVital)`), als eine erdrückende Pfändung, und ein endlicher Zeithorizont für eine zweite Chance verhindert ewige Schuldknechtschaft, ohne in blinden Schuldenerlass zu verfallen; die konkreten Fristen für Auslaufregeln und zweite Chance bleiben im vernünftigen Pluralismus ([v0.42](versiones/estudio_v42.md)).

**Autonome KI-Systeme: verantwortlicher Betreiber, Entwickler und moralischer Status** ([v0.52](versiones/estudio_v52.md)):
- Eine autonome KI zur gesonderten juristischen Person mit begrenztem Kapital (`capIA < dano`) zu machen wirkt als Schutzschild für Straflosigkeit, lässt Schaden unersetzt und entlastet den Betreiber ([v0.38](versiones/estudio_v38.md), [v0.39](versiones/estudio_v39.md)), und keine automatische Zahlung ohne menschliche Anerkennung gleicht immateriellen Schaden aus; entscheidend ist, einen benennbaren Betreiber mit Zahlungsfähigkeit oder gemeinsamem Tätigkeitsfonds zu verlangen.
- Dem Entwicklerlabor eine ewige Vormundschaft aufzuerlegen bestraft umsichtige offene Modelle bei unvorhersehbaren Missbräuchen, verdrängt durch ihre Fixkosten kleine Labore und schottet Oligopole ab ([v0.45](versiones/estudio_v45.md), [v0.46](versiones/estudio_v46.md)) und bündelt einseitige Macht ([v0.40](versiones/estudio_v40.md)); die Regel nach Vorhersehbarkeit zieht den Entwickler für vorhersehbare Fehler oder Missbräuche zur Verantwortung, ohne den freien Betreiber jemals freizustellen.
- Die zivile Haftung beim Einsatz einer KI gegenüber Dritten und der moralische Status aus Vorsorge bei möglicher Empfindungsfähigkeit ([v0.18](versiones/estudio_v18.md), [v0.43](versiones/estudio_v43.md)) sind unabhängige Achsen: Sprache nachzuahmen verleiht einem heutigen Werkzeug keinen moralischen Status, und eine mögliche künftige Empfindungsfähigkeit verdiente passiven Schutz unabhängig von gesellschaftsrechtlichen Konstrukten.
- Die Anforderung eines benennbaren Betreibers mit Haftungsrückhalt besteht die vier gesetzlichen Filter von [v0.46](versiones/estudio_v46.md) (während die verpflichtende Laborvormundschaft sich als überflüssiges Gesetz erweist) und fügt sich ohne neue Pfeiler in die Landkarte der drei Zonen ([v0.42](versiones/estudio_v42.md)) ein, wobei die Schwelle für eine Pflichtversicherung oder einen Vorabfonds dem vernünftigen Pluralismus überlassen bleibt.

**Kritische Prüfung und Verschärfung der Annahmen ([v0.53](versiones/estudio_v53.md)):**
- Entfernt man die festen Auszahlungen `(2, 1, 4)` aus [v0.40](versiones/estudio_v40.md) und bezieht die persönlichen Kosten für Prüfen und Mobilisieren (`costeOrg`) mit ein, eröffnet die Streuung der Kosten auf viele Bürger (`D ≤ N * costeOrg`) selbst bei formaler Transparenz und Abberufbarkeit erneut die Absprache `(corrupto, corrupto)`; erst wenn wirksame Aufsicht unter `D / N` verbilligt wird, stellt sich `(honesto, honesto)` als einziges Gleichgewicht wieder her (sofern Transparenz und Abberufbarkeit weiter aktiv bleiben).
- Entfernt man die versteckte zwischenmenschliche Summe `u true + u false` in [v0.36](versiones/estudio_v36.md) (die lieber eine Person auf `0` opferte, um die Summe aufzublähen) und ersetzt sie durch nicht-additive Fürsorge (*Leximin*), bleiben Anonymität gewahrt, die am schlechtesten gestellte Person vor jeder Summenbildung geschützt sowie `(false, false)` als einziges Optimum und Ausweg aus dem Sen-Konflikt ohne Aufsummieren von Personen erhalten; zudem verhindert sie, dass einseitige Fürsorge auf `0` abfällt (`(true, true)` mit Auszahlung `1`), und legt eine Hirschjagd-Struktur frei, die gegenseitige Abstimmung verlangt.
- Ersetzt man den Extremvergleich aus [v0.44](versiones/estudio_v44.md) (unfehlbare Preise gegen starren Plan) durch verrauschte Preise und anpassungsfähige Pläne mit Verwaltungskosten, verschwenden Preise genau dann weniger, wenn sie (bei gleicher Verwaltung) weniger Knappheitsfehler machen, und verzerrte Preise verlieren gegen einen anpassungsfähigen Plan: Der Vorteil von v0.44 hängt von der empirischen Prämisse verstreuten Wissens ab, nicht von einer logischen Unmöglichkeit des Plans.
- Verknüpft man in [v0.42](versiones/estudio_v42.md) getrennte Pfeiler, gibt es genau dann einen Rahmen, der zugleich Mindestgarantien und Transparenz wahrt, wenn `Lmin ≤ K` (bei `K < Lmin` erfüllt kein Gesetzesumfang beide Pfeiler); Vorschriften zu bündeln und die bürgerliche Prüfkapazität auszuweiten durchbrechen die lineare Starrheit aus [v0.51](versiones/estudio_v51.md); und ersetzt man das vordefinierte Tupel aus [v0.37](versiones/estudio_v37.md) durch ein anpassungsfähiges Zentrum mit Beobachtungskosten `cObs`, schlägt die Subsidiarität nur dann alle ihre Rivalen, wenn Beobachten vom Zentrum aus etwas kostet (`0 < cObs`) und das gemeinsame Fundament weniger kostet als der vermiedene Schaden (`cSuelo < dVecino`).

**Minimale Bremsen gegen Machtwachstum und ihre Grenzen ([v0.54](versiones/estudio_v54.md)):**
- Ohne einen „Willen des Staates“ oder allgemeine Bosheit anzunehmen, dehnen vier strukturelle Mechanismen Macht oder Ausgaben aus: der Sperrklinkeneffekt in Krisen, wenn Notstandsbefugnisse nur unvollständig zurückgenommen werden (`r < e`, wodurch Transparenz in endlich vielen Krisen erlischt); konzentrierte Vorrechte bei breit gestreuten Kosten (`B < C`, aber `costeLobby < B / m` und `C ≤ N * costeRes`, was ohne Bestechung einen Nettoverlust anhäuft); die Verfestigung in Ämtern ohne Amtszeitbegrenzung (`rEntr > 0`, die in endlicher Zeit jede feste Sanktion `s` übersteigt); sowie Haushaltsspielraum unter einem „Alles-oder-nichts“-Monopol ohne Alternative (`Cmin < B ≤ Vmax`, ganz ohne persönlichen Diebstahl).
- Jeder Mechanismus lässt eine geprüfte Minimalbremse zu — vollständiges automatisches Auslaufen bei Notständen (`r = e`), Regel der Allgemeinheit und steuerlichen Gleichwertigkeit, begrenzte Amtszeiten verbunden mit wechselseitiger Rechenschaftspflicht nach dem Amt sowie vergleichender Bezugswert mit glaubwürdigem Ausweg (`Calt + cSalida < Vmax`) —, und jede Bremse hat ein reales Gegenmodell, sobald sie starr wird: Ausnahmeantworten zu verbieten oder sie mitten in einer laufenden Krise abzuschneiden verschlimmert den Schaden; begrenzten, insgesamt nützlichen Katastrophenhilfen (`C < B`) verallgemeinerte Regeln aufzuzwingen verschwendet Mittel, und blinde Supermehrheiten blockieren sinnvolle Maßnahmen; zu schneller Wechsel vervielfacht den Erfahrungsverlust, und Amtszeitgrenzen ohne nachträgliche Rechenschaft setzen einen Anreiz zum Missbrauch in der letzten Amtszeit (*Lame Duck*); und den öffentlichen Apparat blind einzufrieren durchlöchert das Mindestfundament, wenn reale Grundbedürfnisse wachsen (`E0 < Lmin' ≤ K`), was bestätigt, dass das Ziel darin besteht, ein **vielfältiges gesundes Band** `[Lmin, K]` zu wahren und nicht einen einzigen unbeweglichen Punkt.

## 9. Die Intuition als Hinweis

Eine Intuition taugt nur dann als Hinweis auf eine Wahrheit, wenn sie dort häufiger trifft, wo diese Wahrheit gilt. Entspringt sie allein der Evolution oder Kultur, ohne der Wahrheit zu folgen, zählt sie nicht als Beleg, wie viele Menschen auch immer übereinstimmen mögen. Sie hilft nur dann weiter, wenn ihr Ursprung der Wahrheit folgt, wenn sie unabhängig von ihrem Ursprung auf die Wahrheit reagiert oder wenn unabhängige Quellen übereinstimmen — und nichts davon lässt sich allein mit weiteren Intuitionen prüfen ([v0.26](versiones/estudio_v26.md)).

## 10. Gott, die Wahrheit und das Gute

- **Über Gott** ([v0.27](versiones/estudio_v27.md)–[v0.29](versiones/estudio_v29.md)): Weder seine Existenz noch seine Unmöglichkeit sind bewiesen. Das Böse widerspricht keinem guten Gott, wenn freie Geschöpfe Böses wählen können; alles zu wissen verlangt nicht, alle Wahrheiten in eine einzige Menge zu packen; und an ein Wesen zu denken, das nicht fehlen kann, entscheidet nicht, ob es existiert oder fehlt. Gott nicht leugnen zu können beweist ebenfalls nicht, dass er existiert. Dass es objektive Güter gibt, passt besser zu Gott als zur Leugnung jeden Wertes, aber nicht besser als zu einem realen Guten ohne Gott. **Die Untersuchung bejaht Gott weder, noch verneint sie ihn.**
- **Wahrheit und Ableitung** ([v0.27](versiones/estudio_v27.md), [v0.28](versiones/estudio_v28.md)): Zu leugnen, dass es irgendeine Wahrheit gibt, widerspricht sich selbst. Ableiten gewinnt neue Folgerungen aus dem, was man schon weiß, stellt aber nicht die ersten Prämissen her; von einem objektiven Gut zu einer objektiven Pflicht überzugehen braucht eine ausdrückliche Brücke (hier N1 bis N5).
- **Was „gut“ und „das Beste“ bedeuten** ([v0.29](versiones/estudio_v29.md)–[v0.32](versiones/estudio_v32.md)):
  - Dass das Gute besser ist als das Schlechte, macht das kleinere Übel nicht gut und garantiert auch keine perfekte Option über allen anderen.
  - Zu verlangen, dass „alles Beste gut sei“, löscht das kleinere Übel aus und nennt am Ende das am wenigsten Schlechte gut, wenn es nur schlechte Optionen gibt.
  - Es empfiehlt sich, „das beste bekannte Gut“ (immer gut, auch wenn es bei Gleichständen oder unvergleichbaren Gütern möglicherweise nicht existiert) vom „am wenigsten Schlechten unter dem Bekannten“ zu trennen (was sich ändert, sobald man etwas Besseres kennt). Das Urteil bleibt objektiv, wenn es für alle denselben Maßstab anlegt, auch wenn jeder Mensch andere Optionen kennt.

## 11. Was offen bleibt

- Die Wahl zwischen dem Sprung zwischen Schweregraden, der Auswahl-Abhängigkeit oder dem Aufsummieren beim Vergleich verschiedener Schäden.
- Wie sich der Schritt von eigenen zu fremden Gründen rechtfertigen lässt, ohne strittige Prämissen hinzuzufügen.
- Der moralische Wert möglicher künftiger Leben, wie sich je nach Klima und Kultur empirisch die Grenze zwischen Lebensnotwendigem und entbehrlichem Verbrauch ziehen lässt und wie reale Aufnahmefähigkeiten in nicht-linearen Ökosystemen zu messen sind.
- Wie man unter Ungewissheit umsichtig entscheidet und wo die Schwelle zwischen Helfen und Sich-Opfern zu setzen ist.
- Ein anderer Weg zu moralischen Wahrheiten als die Intuition.
- Welches Ausgangsgewicht jeder Hypothese über Gott zu geben ist und wie genau „gut“ gegenüber „besser“ zu lesen ist.
- Wie zwischen mehreren guten Optionen zu wählen ist, die gleichauf liegen oder sich nicht auf einer einzigen Skala vergleichen lassen, und wie die Verhältnismäßigkeit eines Begleitschadens ohne einheitliches Maß zu bewerten ist.
- Wie sich die Brückenregel „niemanden zwingen, der keine Pflicht hat“ rechtfertigen lässt und was bei symmetrischen Gleichständen zu tun ist, wenn Nichthandeln Kosten verursacht.
- Wie sich in verschiedenen öffentlichen Ämtern die Verfestigungsrate gegen die Lernkurve empirisch abstimmen lässt, wie man bei der Verlängerung eines echten Notstands parteipolitische Blockaden vermeidet, ohne das automatische Auslaufen auszuhöhlen, wie der örtliche Wegzug für Menschen mit geringeren Mitteln bezahlbarer gemacht werden kann und wie Haushalte in Bereichen ohne nahen Vergleichsmaßstab zu prüfen sind ([v0.54](versiones/estudio_v54.md)).
- Wie Vermittler bürgerlicher Prüfung (Presse, unabhängige Stellen, automatische Warnmeldungen) so gestaltet werden können, dass sie die Bürgerkosten der Aufsicht (`costeOrg`) senken, ohne neue Kaperungsherde zu eröffnen, wie man aus Koordinationsfallen unter nicht-additiver Fürsorge ohne Gewalt oder Selbstaufopferung herauskommt, wie Preisfehler im Vergleich zu anpassungsfähigen Plänen auf verzerrten Märkten empirisch gemessen werden können und wie zu handeln ist, wenn notwendige technische Garantien die Prüfkapazität der Bürger vorübergehend übersteigen ([v0.53](versiones/estudio_v53.md)).
- Wie in der Praxis Zweifelsfälle zwischen unvorhersehbarem Unfall und Fahrlässigkeit abzugrenzen sind, wie bei KI-Vorfällen zu prüfen ist, welcher Teil aus dem Grundentwurf und welcher aus dem Einsatz stammt, und welche künftigen Anzeichen bei künstlichen Architekturen Vorsicht auslösen würden, wie physische natürliche Monopole mit nur einer Infrastruktur (bei denen digitale Portabilität nicht ausreicht) ohne Kaperung und ohne Abwürgen von Innovation zu verwalten sind, wie sich Fristen für Auslaufregeln und Rücknahmekosten empirisch bemessen lassen und wo formloses Vertrauen nicht mehr reicht, wie in Grenzfällen einzuschätzen ist, wann eine noch friedliche Kampagne die institutionelle Standfestigkeit bedroht oder die öffentliche Gegenrede überfordert, welche offenen Konsensmechanismen zugleich Konzentration und Belastung von Gemeingütern minimieren und wie bestechungsresistente Orakel gestaltet werden können, sowie die praktische Grenze zwischen lokaler Angelegenheit und Auswirkung auf Dritte.

## 12. Wie man die Einzelheiten liest

Jede Version unter [`versiones/`](versiones/README.md) umfasst vier Teile:
- die **Ausarbeitung** mit der Fragestellung, den Modellen, den Ergebnissen und ihren Quellen;
- die **Prüfung** mit den Prämissen jedes Ergebnisses und dem, was bei ihrem Wegfall scheitert;
- die **Python-Tests**;
- und das **Protokoll** der Ausführung.

Die Lean-Beweise liegen unter [`lean/`](lean/Estudio.lean). Das [README](README.de.md) versammelt die Hauptquellen.
