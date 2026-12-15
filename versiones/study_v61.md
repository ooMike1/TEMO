# Study v0.61 · Does the Language Change the Conclusions? Premises Read with Each Language's Dictionary

The study fixes what its key words mean. A reader in another language may instead take the ordinary sense of the word in their own dictionary. Does that change what follows? **Yes, in three places, and the logic is never what changes: what changes is what the sentence says.** Each result is read with the word that its own sentence uses in each language. Read broadly, with every sense of that word, «ought implies can» no longer rules out impossible duties in five of the seven languages; in Spanish and Chinese, whose *poder* and 能 the dictionary defines only as «able», it still does. Read broadly in Spanish, Catalan and French, voluntary care toward every being «with consciousness» also reaches beings that follow norms and feel nothing. And under the broad reading, clashing titles of «authority» no longer make a morality incoherent in any language; in German, under no reading. Three more changes depend on another wording or another reading of one entry. In everyday Spanish *poder* also gives permission, though the Real Academia lists no such sense for the verb; counting it, Spanish would join the other five. Silence would count as consent in Catalan and French, read broadly, if the study worded that result with «consent» rather than «acceptance». And «being able to do something does not give a right to do it» would be false in Catalan if *dret* also meant ability. The other results hold under every sense, because their proofs do not use what the word means. Six modules prove it. [Lean proofs](../lean/Estudio_v61.lean)

The [v0.60](study_v60.md) release is preserved intact.

## 1. The problem

The study is written in seven languages. Its premises use everyday words: *can*, *right*, *duty*, *consent*, *authority*. The study says what it means by each one. But each language's dictionary gives those words other senses as well, and they are not the same senses in every language. The Catalan *poder* also means «to be allowed». The German *Autorität* means prestige, not command. The Spanish *conciencia* also means moral conscience.

This release asks one question: if each premise is read with the ordinary sense of the word in each language, do different things follow?

## 2. Method

1. **Entry words.** Each result reads one sentence of the synthesis, and the word that sentence uses in each language ([Premise sentences](#premise-sentences)). When two sentences use different words for one idea, each has its own entry: English *can* and *able*, Chinese 能 and 能力, Japanese できる and 力. A sentence worded with a word the register does not cover is marked as such, and nothing is claimed about it. For the five words whose results do not change (section 8), the entry is the word the front pages use.
2. **Dictionaries.** One general dictionary per language. Five are quoted verbatim: DIEC2 (Catalan), the Académie française, 9th edition (French), Duden (German), the Ministry of Education's revised Mandarin dictionary (Chinese, in traditional characters), and デジタル大辞泉 on Kotobank (Japanese). Spanish uses the Real Academia's *Diccionario de la lengua española* and English Merriam-Webster. Both refuse automated requests, so their entries were read page by page in a browser. Both also reserve the rights over their texts, so their rows give the sense number and a summary in our own words, in [brackets], instead of a quotation; the one exception is the first sense of *poder*, quoted because a result turns on it. Every quotation was checked by machine against the page. One row in five was checked by hand for its sense number, and so was every Spanish and English row. All were accessed on 2026-12-15.
3. **Senses.** Two quotes are one sense when they are true of the same cases for a person acting towards another. Wording alone never splits a sense. Senses outside action, morals, law and politics, senses the dictionary marks obsolete, and senses of a regional variety are recorded as excluded, with a reason. A sense is assigned only when the definition states it: set phrases are left out, and the words of a definition are not looked up in turn. 25 senses result ([Senses](#senses)).
4. **Two readings.** In the **broad reading**, the word covers whatever any of its senses covers. In the **reading by context**, each use takes one sense; a result «holds under every choice» or «under some choice».
5. **What changes.** A result changes when, read with a language's senses, it stops following from the same premises, or something else follows. The Lean table of senses ([Dictionary.lean](../lean/Estudio_v61/Dictionary.lean)) is checked row by row against the register.

## 3. Words with several senses

**Model.** [WordsWithSeveralSenses.lean](../lean/Estudio_v61/WordsWithSeveralSenses.lean) takes any family of senses and any set of senses that a word covers (`Amplia`).

**Result** (`palabras_con_varios_sentidos`). What the broad reading does depends on where the word stands.

- **«Every W is Q».** The broad premise says exactly what all its senses say together. A prohibition on a word with more senses prohibits more.
- **«Some W is R».** The broad premise says exactly what some sense says.
- **«Every Q is W».** One sense that works is enough, and the broad premise may hold where no single sense does. A requirement on a word with more senses asks less.
- **«W does not give D»**, read as «something is W and not D». If every sense of W is also a sense of D, the broad premise is false. If the two words share a sense, the choice that gives both that sense makes it false.
- **Results that hold for any meaning.** A result proved for every predicate holds under every sense. This part is definitional. It explains why only results whose proofs use what the word means can change.

## 4. Can, may, and command

**Model.** [CanMayAndCommand.lean](../lean/Estudio_v61/CanMayAndCommand.lean). In v0.34, «can» means «able»: some possible world where one does it. From «ought implies can», a being unable to follow norms has no duties, so it is not a moral agent ([v0.34](estudio_v34.md), [v0.43](estudio_v43.md)). The synthesis states it as «Only what can be carried out binds». In five languages the word of that sentence also means «to be allowed»: English *can*, Catalan *poder*, French *pouvoir*, German *können*, and Japanese できる («そうすることが許される»). In the other two it means only «able». The Chinese sentence uses 能够, and 能 is «可以做、有才幹». The Spanish sentence uses *poder*, which the Real Academia defines as «Tener expedita la facultad o potencia de hacer algo», with no sense of permission for the verb. The sentence «being able to do something does not give a right to do it» has its own word, which in English (*able*), Chinese (能力) and Japanese (力) differs from the first.

**Result** (`poder_por_sentido`).

- **Coherence is enough.** If «can» covers «be allowed», every coherent morality satisfies «ought implies can»: whoever must do something has no duty to do the contrary.
- **Only «able» rules out impossible duties.** Read with one sense, «ought implies can» implies «whoever is unable has no duty» if and only if that sense is «able». A sense the study leaves open, such as command, gives it only if its meaning implies ability.
- **Broad reading.** Wherever the word covers «allowed», a coherent morality with an impossible duty satisfies «ought implies can» read broadly, because coherence alone gives «allowed». So under the broad reading, «a being unable to follow norms is not a moral agent» no longer follows in English, Catalan, French, German or Japanese. In Spanish and Chinese it still follows under every reading. Under the reading by context, it follows in every language when the context picks «able».
- **Everyday Spanish.** Speakers do use *poder* to give permission: *puedes salir*, «you may go out». The Real Academia records that use only in a set phrase, *¿se puede?*, and indirectly: the word *facultad* in its definition of *poder* has, in its own entry, the senses of a right and a permission. The study keeps one rule for every language and follows neither path. If permission is counted, the first point of this list applies, Spanish joins the other five languages, and «a being unable to follow norms is not a moral agent» follows only when *poder* means «able».
- **«Being able to do something does not give a right to do it».** In no language does every sense of the word for «able» belong to the word for «right», and in every language the broad reading can hold. In English, Catalan, French and German the two words share «be allowed», and in Japanese 力 and 権利 share command; the choice that gives both words that sense makes the sentence false. In Spanish and Chinese the two words share no sense, and every choice can hold. Counting permission in *poder*, Spanish would share it with *derecho*.
- **The Catalan *dret*.** Its sense 4 1, «Poder de fer el que un vol», is read as a liberty, like the French *droit* («Liberté, prérogative, pouvoir que chaque individu possède par naissance et par nature») and the Japanese 権利 («自分の意志によって自由に行ったり…することのできる資格・能力»). Read instead as ability, every sense of *poder* would belong to *dret*, and the Catalan sentence would be false in every model.

## 5. Consciousness and conscience

**Model.** [ConsciousnessAndConscience.lean](../lean/Estudio_v61/ConsciousnessAndConscience.lean). The study calls consciousness the capacity to feel, and adopts voluntary care toward every conscious being; [v0.43](estudio_v43.md) protects every being that feels. In Spanish, Catalan and French the word of that sentence, *conciencia*, *consciència* and *conscience*, also means moral conscience. The English *conscious*, the German *Bewusstsein*, the Chinese 感知 and the Japanese 意識 mean only awareness. The model represents conscience as being able to follow norms, which in v0.43 is also what makes a moral agent.

**Result** (`conciencia_por_sentido`).

- **By sense.** Care for every being «with consciousness», read as awareness, reaches the being that feels and cannot follow norms. Read as conscience, a rule may leave it out.
- **Broad reading.** In every language the broad premise reaches the being that feels. In Spanish, Catalan and French it also reaches a being that follows norms and feels nothing, so care by feeling alone no longer satisfies it. Caring for every being satisfies every reading.
- **«Not every being with consciousness is a moral agent».** True with awareness, false with conscience; read broadly, true in every language. The synthesis words this sentence with «feel», so as worded it does not change.

## 6. Consent and tolerance

**Model.** [ConsentAndTolerance.lean](../lean/Estudio_v61/ConsentAndTolerance.lean). In [v0.08](estudio_v08.md), everyone's silence shows that everyone accepts exactly when everyone is reliable: whoever does not accept objects. The synthesis words that result with «acceptance» in English, Spanish, Catalan and French, and with 承諾 in Japanese; this release has no entry for those words. German and Chinese word it with the word for consent, *Zustimmung* and 同意, which mean only «accept». That word, which every synthesis uses for v0.13 («the one who consents pays»), also means not to oppose in Catalan («Permetre, tolerar») and French («ne pas s’opposer à»). The Spanish *consentir* means to allow something or agree to it, or to indulge a child. The English verb *consent* means to agree or approve; the noun, which the sentence does not use, is also glossed as acquiescence.

**Result** (`consentimiento_por_sentido`).

- **By sense.** Silence gives consent in every group, whatever its members are like, if and only if consent means «not to oppose».
- **«Accept».** With consent as acceptance, the result of v0.08 stands.
- **As worded.** The result of v0.08 changes in no language: each synthesis words it with «acceptance», or with a word for consent that means only «accept».
- **Another wording.** Worded with the Catalan or French *consentir* and read broadly, every silence would be a consent, and the conditions of v0.08 would drop out. Read so, v0.13 would also make whoever merely tolerates a risk pay for it; its proofs do not use the word, so its results stand.

## 7. Authority and prestige

**Model.** [AuthorityAndPrestige.lean](../lean/Estudio_v61/AuthorityAndPrestige.lean). In [v0.33](estudio_v33.md), a title «gives authority» when whoever it addresses must obey, and two such titles for contrary things make the morality incoherent. The synthesis says that benefit, need or knowledge do not by themselves give authority over another. In every language the word of that sentence also means prestige: standing from merit, expertise or tradition. The German *Autorität* means only that: «auf Leistung, Tradition oder Ausstrahlung beruhender Einfluss … und daraus erwachsendes Ansehen».

**Result** (`autoridad_por_sentido`).

- **By sense.** Clashing titles that «give authority» make every morality incoherent if and only if authority means command.
- **Broad reading.** In every language a coherent morality has clashing titles that give authority read broadly: prestige binds no one.
- **German.** No reading of *Autorität* gives the result of v0.33. The other six languages give it when the context picks command.

## 8. Words that change the sentence, not the result

For five concepts, the main results that use the word take it as a parameter or as a number, so they hold under every sense (part 5 of section 3); the one exception is noted under justice. What changes is what the sentence claims.

- **Duty.** The Spanish *deber*, the Catalan *deure* and the French *devoir* also mean a debt (Merriam-Webster gives *duty* no such sense). Read as debt, «ought implies can» says that nobody owes what they cannot pay, which ordinary law denies. The Chinese 義務 also means unpaid work: «出勞力而不接受報酬».
- **Force.** The German *Gewalt* also means «Macht, Befugnis, das Recht und die Mittel, über jemanden, etwas zu bestimmen, zu herrschen», and the French *force* and Japanese 力ずく also cover power. A prohibition on force, read broadly, prohibits that power too (first point of section 3).
- **State.** The Chinese 國家 has one sense that joins the political body and «共享語言、文化、社會與歷史的共同體»; the French *État* also means the nation. «Without a State» then also reads as «without a people».
- **Justice.** The Chinese 公正 means only fairness, not courts. The Japanese 正義 also means a norm «その違反に対し厳格な制裁を伴う»: read so, a demand of justice that nobody may enforce is a contradiction, while the study keeps duty and enforcement apart. One result fixes the word by its own definition: in [v0.36](estudio_v36.md) an order is just when it uses no force (`justa o := o.fuerza = false`, [Propuesta.lean](../lean/Estudio_v36/Propuesta.lean)), so part 5 does not cover it. That definition is a stipulation of the study; this release does not test it against the senses of each language.
- **Harm.** The Chinese 傷害 means physical or mental hurt, so a material loss with no hurt is not 傷害. The Catalan *dany*, the French *dommage* and the Japanese 害 are defined as a loss or detriment, which may touch health or be moral («Préjudice matériel ou moral»), rather than as hurt.

## 9. Which results change, language by language

«Broad» is the broad reading; «context» is the reading by context; «same» means the result does not change.

| Result | Study | en | es | ca | fr | de | zh | ja |
|---|---|---|---|---|---|---|---|---|
| Unable to follow norms, so not a moral agent (v0.34) | holds | broad: falls; context: holds with «able» | holds under every reading (counting permission in *poder*: as en) | broad: falls; context: holds with «able» | broad: falls; context: holds with «able» | broad: falls; context: holds with «able» | holds under every reading | broad: falls; context: holds with «able» |
| Being able does not give a right (core) | can hold | broad: can hold; context: false with «permitted» | can hold under every choice (counting permission in *poder*: as en) | broad: can hold; context: false with «permitted» (with *dret* 4 1 as ability: false in every model) | broad: can hold; context: false with «permitted» | broad: can hold; context: false with «permitted» | can hold under every choice | broad: can hold; context: false with «command» |
| Care for every conscious being (core) | reaches beings that feel | same | broad: also reaches beings that only follow norms; context: may leave out feeling | as es | as es | same | same | same |
| Silence counts as acceptance only if all are reliable (v0.08) | holds | same | same | same as worded; with *consentir*, broad: every silence counts | same as worded; with *consentir*, broad: every silence counts | same | same | same |
| Clashing titles that give authority: incoherent (v0.33) | holds | broad: falls; context: holds with «command» | as en | as en | as en | falls under every reading | as en | as en |

## Premise sentences

Each result reads one sentence of the synthesis, and in each language the word that sentence uses. `Line` is the line of `SYNTHESIS.md` and of each `SYNTHESIS.<lang>.md`, which run in parallel line by line. A cell gives the form in that line; `→` names the dictionary entry when the form is inflected; «not in the register» marks a sentence worded with a word the register does not cover, about which this release claims nothing.

| Concept | Premise | Line | en | es | ca | fr | de | zh | ja |
|---|---|---|---|---|---|---|---|---|---|
| can | Only what can be carried out binds ([v0.34](estudio_v34.md)) | 52 | can | puede → poder | pot → poder | peut → pouvoir | kann → können | 能够 → 能 | できる |
| able | Being able to do something does not give a right to do it | 19 | able | poder | poder | pouvoir | können | 能力 | 力 |
| right | Being able to do something does not give a right to do it | 19 | right | derecho | dret | droit | Recht | 权利 | 権利 |
| consciousness | Voluntary care toward every conscious being | 139 | conscious | conciencia | consciència | conscience | Bewusstsein | 感知 | 意識 |
| consent | When silence counts as acceptance ([v0.08](estudio_v08.md)) | 81 | acceptance (not in the register) | aceptación (not in the register) | acceptació (not in the register) | acceptation (not in the register) | Zustimmung | 同意 | 承諾 (not in the register) |
| consent | Provided the one who consents pays ([v0.13](estudio_v13.md)) | 91 | consents → consent | consiente | consent | consent | zustimmt → Zustimmung | 同意 | 同意 |
| authority | Benefit, need or knowledge do not by themselves give authority over another | 24 | authority | autoridad | autoritat | autorité | Autorität | 权威 | 権威 |

## Which senses each word joins

Each cell lists the senses the register assigns to that language's word. The `Study` column is the study's own definition.

| Concept | Study | en | es | ca | fr | de | zh | ja |
|---|---|---|---|---|---|---|---|---|
| consciousness | awareness | awareness | awareness, conscience | awareness, conscience | awareness, conscience | awareness | awareness | awareness |
| can | able | able, permitted | able | able, permitted | able, command, permitted | able, permitted | able | able, permitted |
| able | able | able, permitted | able | able, permitted | able, command, permitted | able, permitted | able, qualified | able, coercion, command |
| right | claim | claim, correct, permitted | claim, correct, law, permitted | claim, law, permitted | claim, correct, law, permitted | claim, law, permitted | claim, command | claim, command, permitted |
| duty | obligation | obligation | debt, obligation | debt, obligation | debt, obligation | obligation | obligation, unpaid | obligation |
| consent | accept | accept | accept | accept, tolerate, yield | accept, tolerate | accept | accept | accept |
| force | coercion | able, coercion | able, coercion | able, coercion | able, coercion, command | coercion, command | able, coercion | able, coercion, command |
| authority | command | command, permitted, prestige | command, prestige | command, prestige | command, prestige | prestige | command, prestige | command, prestige |
| State | polity | country, polity | country, polity | polity | country, nation, polity | country, polity | nation, polity | country, polity |
| justice | fairness | courts, fairness | courts, fairness | courts, fairness | courts, fairness | courts, fairness | fairness | enforced, fairness |
| harm | loss, suffering | loss, suffering | loss, suffering | loss | loss | loss, suffering | suffering | loss |

## Dictionary register

Each row is one sense of one dictionary entry, accessed on the date shown. `Quote` is the definition word for word; a text in [brackets] is a summary in our own words, to be compared with the entry at the URL through its sense number. `Word` is the word of the premise sentence in that language ([Premise sentences](#premise-sentences)), or for the five concepts of section 8 the form the front pages use; `Entry` is the dictionary headword. `Concept` names both *can* and *able* when one word serves both sentences. Several numbered senses with the same meaning share a row, and their quotes are joined by « · ». A sense that two readings share appears once for each. Senses outside action, morals, law and politics share one `excluded` row per entry.

| Concept | Lang | Word | Dictionary | Entry | Sense | Quote | URL | Date | Assigned sense |
|---|---|---|---|---|---|---|---|---|---|
| consciousness | en | conscious | Merriam-Webster | conscious (adjective) | 1, 2, 6 | [awake; noticing something with some degree of thought; able to think, will or perceive] | https://www.merriam-webster.com/dictionary/conscious | 2026-12-15 | awareness |
| consciousness | en | conscious | Merriam-Webster | conscious (adjective) | 3, 4, 5, 7, 8, noun | — | https://www.merriam-webster.com/dictionary/conscious | 2026-12-15 | excluded: felt within oneself, interested in something, done on purpose, self-conscious, an archaic sense (sharing another's knowledge), and the noun |
| consciousness | es | conciencia | Diccionario de la lengua española (RAE–ASALE) | conciencia (sustantivo femenino) | 1a, 1b | [knowing good and evil, so as to judge one's own acts; a person's moral sense] | https://dle.rae.es/conciencia | 2026-12-15 | conscience |
| consciousness | es | conciencia | Diccionario de la lengua española (RAE–ASALE) | conciencia (sustantivo femenino) | 2a, 2b, 4 | [knowing a reality, at once or by reflection; the mental power of perceiving oneself in the world] | https://dle.rae.es/conciencia | 2026-12-15 | awareness |
| consciousness | es | conciencia | Diccionario de la lengua española (RAE–ASALE) | conciencia (sustantivo femenino) | 3, set phrases | — | https://dle.rae.es/conciencia | 2026-12-15 | excluded: a cross-reference to consciencia, not followed, and set phrases |
| consciousness | ca | consciència | DIEC2 (IEC) | consciència | 1 1, 2 | Coneixença immediata i directa que la persona té de la pròpia existència, condició, sensacions, operacions mentals, actes, etc. · Capacitat cognitiva de percebre la pròpia existència i el món exterior a través dels sentits. | https://dlc.iec.cat/Results?DecEntradaText=consci%C3%A8ncia | 2026-12-15 | awareness |
| consciousness | ca | consciència | DIEC2 (IEC) | consciència | 3 1 | Coneixença interna que cadascú té de la bondat o de la maldat de la seva conducta, intencions, caràcter, ensems amb el sentiment d’obligació de fer allò que hom creu bo. | https://dlc.iec.cat/Results?DecEntradaText=consci%C3%A8ncia | 2026-12-15 | conscience |
| consciousness | ca | consciència | DIEC2 (IEC) | consciència | 1 2, 3 2–3 8 | — | https://dlc.iec.cat/Results?DecEntradaText=consci%C3%A8ncia | 2026-12-15 | excluded: the beliefs of a society, and set phrases |
| consciousness | fr | conscience | Dictionnaire de l'Académie française, 9th ed. | conscience (n. f.) | I, I.1 | Perception que nous avons de notre existence, des états et des actes de notre esprit, de ce qui se passe en nous, et de l’effet produit en nous par ce qui se passe hors de nous. · Impression d’être présent au monde, présent à soi. | https://www.dictionnaire-academie.fr/article/A9C3663 | 2026-12-15 | awareness |
| consciousness | fr | conscience | Dictionnaire de l'Académie française, 9th ed. | conscience (n. f.) | II, II.1, II.2 | Faculté de porter spontanément des jugements sur la valeur morale des actions humaines ; ce par quoi l’homme discerne le bien du mal. · Capacité de distinguer le bien et le mal ; sentiment intime par lequel l’homme se rend témoignage à lui-même de ce qu’il fait de bon et de mauvais. · Volonté de choisir le bien, de faire le bien. | https://www.dictionnaire-academie.fr/article/A9C3663 | 2026-12-15 | conscience |
| consciousness | de | Bewusstsein | Duden online | Bewusstsein, das | 1a, 1c, 2 | Zustand, in dem man sich einer Sache bewusst ist; deutliches Wissen von etwas, Gewissheit · Gesamtheit aller jener psychischen Vorgänge, durch die sich der Mensch der Außenwelt und seiner selbst bewusst wird · Zustand geistiger Klarheit; volle Herrschaft über seine Sinne | https://www.duden.de/rechtschreibung/Bewusstsein | 2026-12-15 | awareness |
| consciousness | de | Bewusstsein | Duden online | Bewusstsein, das | 1b | — | https://www.duden.de/rechtschreibung/Bewusstsein | 2026-12-15 | excluded: a set of convictions, neither a capacity to feel nor a moral judgment |
| consciousness | zh | 感知 | 教育部《重編國語辭典修訂本》 | 感知 | 2 | 外在客觀的環境或事物，通過感官接收，所引發的感覺與知覺反應。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=70166 | 2026-12-15 | awareness |
| consciousness | zh | 感知 | 教育部《重編國語辭典修訂本》 | 感知 | 1 | — | https://dict.revised.moe.edu.tw/dictView.jsp?ID=70166 | 2026-12-15 | excluded: gratitude for being appreciated, a classical use |
| consciousness | ja | 意識 | デジタル大辞泉 (Kotobank) | 意識（いしき） | 1, 2, 3, 4 | 心が知覚を有しているときの状態。 · 物事や状態に気づくこと。はっきり知ること。また、気にかけること。 · 政治的、社会的関心や態度、また自覚。 · 自分自身の精神状態の直観。 | https://kotobank.jp/word/%E6%84%8F%E8%AD%98-30519 | 2026-12-15 | awareness |
| consciousness | ja | 意識 | デジタル大辞泉 (Kotobank) | 意識（いしき） | 5 | — | https://kotobank.jp/word/%E6%84%8F%E8%AD%98-30519 | 2026-12-15 | excluded: Buddhist technical term |
| able | en | able | Merriam-Webster | able (adjective) | 1a, 1b, 2 | [having the power, skill or means to do something; having the chance to do it; competent] | https://www.merriam-webster.com/dictionary/able | 2026-12-15 | able |
| able | en | able | Merriam-Webster | able (adjective) | 1b | [being free to do something] | https://www.merriam-webster.com/dictionary/able | 2026-12-15 | permitted |
| able | en | able | Merriam-Webster | able (adjective) | 1c, suffix | — | https://www.merriam-webster.com/dictionary/able | 2026-12-15 | excluded: what the nature of a thing makes possible, and the suffix -able |
| can | en | can | Merriam-Webster | can (auxiliary verb) | 1a, 1b | [to have the physical or mental ability; to know how] | https://www.merriam-webster.com/dictionary/can | 2026-12-15 | able |
| can | en | can | Merriam-Webster | can (auxiliary verb) | 1e, 2 | [to be empowered by law, agreement or custom; to have permission] | https://www.merriam-webster.com/dictionary/can | 2026-12-15 | permitted |
| can | en | can | Merriam-Webster | can (auxiliary verb) | 1c, 1d, 1f–1h, other entries | — | https://www.merriam-webster.com/dictionary/can | 2026-12-15 | excluded: possibility, design, what conscience or feeling allows, circumstances, logic, archaic and obsolete uses, and the container |
| can, able | es | poder | Diccionario de la lengua española (RAE–ASALE) | poder¹ (verbo) | 1 | Tener expedita la facultad o potencia de hacer algo. | https://dle.rae.es/poder | 2026-12-15 | able |
| can, able | es | poder | Diccionario de la lengua española (RAE–ASALE) | poder¹ (verbo) | 2, 3a, 3b | [to have the ease, time or place to do it; to be stronger than someone and able to beat them] | https://dle.rae.es/poder | 2026-12-15 | able |
| can, able | es | poder | Diccionario de la lengua española (RAE–ASALE) | poder¹ (verbo) | 4, 5 | — | https://dle.rae.es/poder | 2026-12-15 | excluded: to bear something or someone, and possibility of an event |
| can, able | es | poder | Diccionario de la lengua española (RAE–ASALE) | poder¹ (verbo) | set phrases | — | https://dle.rae.es/poder | 2026-12-15 | excluded: set phrases, among them ¿se puede?, which asks for permission to enter |
| can, able | es | poder | Diccionario de la lengua española (RAE–ASALE) | poder¹ (verbo) | poder² | — | https://dle.rae.es/poder | 2026-12-15 | excluded: noun entry; the premise uses the verb |
| can, able | ca | poder | DIEC2 (IEC) | poder¹ (verb) | 1 1, 1 2 | Davant d’infinitiu, ésser capaç físicament o mentalment, tenir la força, l’habilitat, els mitjans de fer l’acció indicada per aquell infinitiu. · Davant d’infinitiu, tenir ocasió de fer l’acció indicada per aquell infinitiu. | https://dlc.iec.cat/Results?DecEntradaText=poder | 2026-12-15 | able |
| can, able | ca | poder | DIEC2 (IEC) | poder¹ (verb) | 1 3 | Davant d’infinitiu, tenir el dret, l’autorització, la llibertat de fer l’acció indicada per aquell infinitiu. | https://dlc.iec.cat/Results?DecEntradaText=poder | 2026-12-15 | permitted |
| can, able | ca | poder | DIEC2 (IEC) | poder¹ (verb) | 1 4, 2, 3 | — | https://dlc.iec.cat/Results?DecEntradaText=poder | 2026-12-15 | excluded: set phrase, possibility of an event, and adverbial phrase |
| can, able | ca | poder | DIEC2 (IEC) | poder¹ (verb) | poder² | — | https://dlc.iec.cat/Results?DecEntradaText=poder | 2026-12-15 | excluded: noun entry; the premise uses the verb |
| can, able | fr | pouvoir | Dictionnaire de l'Académie française, 9th ed. | I. pouvoir (v. tr. et auxiliaire) | 1 | Être en état, en mesure de ; avoir l’autorité, le crédit permettant de faire quelque chose. | https://www.dictionnaire-academie.fr/article/A9P3829 | 2026-12-15 | able |
| can, able | fr | pouvoir | Dictionnaire de l'Académie française, 9th ed. | I. pouvoir (v. tr. et auxiliaire) | 1 | Être en état, en mesure de ; avoir l’autorité, le crédit permettant de faire quelque chose. | https://www.dictionnaire-academie.fr/article/A9P3829 | 2026-12-15 | command |
| can, able | fr | pouvoir | Dictionnaire de l'Académie française, 9th ed. | I. pouvoir (v. tr. et auxiliaire) | 2 | Pour marquer le droit, l’autorisation qu’on a d’accomplir une action. | https://www.dictionnaire-academie.fr/article/A9P3829 | 2026-12-15 | permitted |
| can, able | fr | pouvoir | Dictionnaire de l'Académie française, 9th ed. | I. pouvoir (v. tr. et auxiliaire) | 2 | — | https://www.dictionnaire-academie.fr/article/A9P3829 | 2026-12-15 | excluded: possibility, estimate, and wish |
| can, able | fr | pouvoir | Dictionnaire de l'Académie française, 9th ed. | I. pouvoir (v. tr. et auxiliaire) | II. pouvoir | — | https://www.dictionnaire-academie.fr/article/A9P3829 | 2026-12-15 | excluded: noun entry; the premise uses the verb |
| can, able | de | können | Duden online | können | 1a, 1b, 2a, 2b | imstande sein, etwas zu tun; etwas zu tun vermögen · (aufgrund entsprechender Beschaffenheit, Umstände o. Ä.) die Möglichkeit haben, etwas zu tun · fähig, in der Lage sein, etwas auszuführen, zu leisten; etwas beherrschen | https://www.duden.de/rechtschreibung/koennen | 2026-12-15 | able |
| can, able | de | können | Duden online | können | 1c, 1d, 2c | aufgrund bestimmter Umstände die Berechtigung zu einem Verhalten o. Ä. haben · schwächer als „dürfen“; insofern es freisteht, zugelassen ist, die Möglichkeit haben, etwas zu tun · die Möglichkeit, Erlaubnis haben, etwas zu tun; dürfen (2) | https://www.duden.de/rechtschreibung/koennen | 2026-12-15 | permitted |
| can, able | de | können | Duden online | können | 1e, 2d | — | https://www.duden.de/rechtschreibung/koennen | 2026-12-15 | excluded: possibility of an event, and lasting strength |
| able | zh | 能力 | 教育部《重編國語辭典修訂本》 | 能力 | 1, 2 | 本領。 · 從心理測驗的觀點看，能力的涵義有二：一為個人目前實際具備的能力；一為個人可經由學習或刺激而展現出的潛在能力。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=57242 | 2026-12-15 | able |
| able | zh | 能力 | 教育部《重編國語辭典修訂本》 | 能力 | 3 | 合乎法律規定，可以行使權利、履行義務的資格。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=57242 | 2026-12-15 | qualified |
| able | zh | 能力 | 教育部《重編國語辭典修訂本》 | 能力 | 4 | — | https://dict.revised.moe.edu.tw/dictView.jsp?ID=57242 | 2026-12-15 | excluded: physical energy |
| can | zh | 能 | 教育部《重編國語辭典修訂本》 | 能 (動, 副) | 動 1, 副 1 | 可以做、有才幹。 · 可以、能夠。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=3007 | 2026-12-15 | able |
| can | zh | 能 | 教育部《重編國語辭典修訂本》 | 能 (動, 副) | 名 1–6, 形, 動 2–3, 副 2–3 | — | https://dict.revised.moe.edu.tw/dictView.jsp?ID=3007 | 2026-12-15 | excluded: noun and adjective senses, and verb and adverb senses unrelated to acting |
| able | ja | 力 | デジタル大辞泉 (Kotobank) | 力（ちから） | 1, 4, 9 | 人や動物にもともと備わっている、自ら動き、または他の物を動かす働き。体力。 · 学問・技芸などの能力。力量。実力。 · 資力。財力。 | https://kotobank.jp/word/%E5%8A%9B-95905 | 2026-12-15 | able |
| able | ja | 力 | デジタル大辞泉 (Kotobank) | 力（ちから） | 5 | 影響力。権力。 | https://kotobank.jp/word/%E5%8A%9B-95905 | 2026-12-15 | command |
| able | ja | 力 | デジタル大辞泉 (Kotobank) | 力（ちから） | 6 | 腕力。暴力。 | https://kotobank.jp/word/%E5%8A%9B-95905 | 2026-12-15 | coercion |
| able | ja | 力 | デジタル大辞泉 (Kotobank) | 力（ちから） | 2, 3, 7, 8, 10 | — | https://kotobank.jp/word/%E5%8A%9B-95905 | 2026-12-15 | excluded: help, effect, vigour, effort, and physical force |
| can | ja | できる | デジタル大辞泉 (Kotobank) | 出来る（できる） | 9, 11 | それをする能力や可能性がある。 · そうする能力や可能性がある。 | https://kotobank.jp/word/%E5%87%BA%E6%9D%A5%E3%82%8B-575490 | 2026-12-15 | able |
| can | ja | できる | デジタル大辞泉 (Kotobank) | 出来る（できる） | 11 | また、そうすることが許される。 | https://kotobank.jp/word/%E5%87%BA%E6%9D%A5%E3%82%8B-575490 | 2026-12-15 | permitted |
| can | ja | できる | デジタル大辞泉 (Kotobank) | 出来る（できる） | 1–8, 10, 12 | — | https://kotobank.jp/word/%E5%87%BA%E6%9D%A5%E3%82%8B-575490 | 2026-12-15 | excluded: to come into being, to be made or built, to be skilled, relationships, pregnancy, and to appear |
| right | en | right | Merriam-Webster | right (noun) | 1a, 1b, 4 | [what is morally good or correct; the cause of justice] | https://www.merriam-webster.com/dictionary/right | 2026-12-15 | correct |
| right | en | right | Merriam-Webster | right (noun) | 2, 2a, 3 | [what one has a just claim to; a power one is entitled to; what one may claim as due] | https://www.merriam-webster.com/dictionary/right | 2026-12-15 | claim |
| right | en | right | Merriam-Webster | right (noun) | 2a | [a privilege one is entitled to] | https://www.merriam-webster.com/dictionary/right | 2026-12-15 | permitted |
| right | en | right | Merriam-Webster | right (noun) | 2b, 5–8, other entries | — | https://www.merriam-webster.com/dictionary/right | 2026-12-15 | excluded: property interests, side and hand, factual correctness, politics, stock options, and the adjective, adverb and verb |
| right | es | derecho | Diccionario de la lengua española (RAE–ASALE) | derecho (sustantivo masculino) | 2a | [the norms, based on an idea of justice, that order a society and may be enforced] | https://dle.rae.es/derecho | 2026-12-15 | law |
| right | es | derecho | Diccionario de la lengua española (RAE–ASALE) | derecho (sustantivo masculino) | 2c, 2e | [the power to demand what the law sets in our favour; powers that come with a person's status or relations] | https://dle.rae.es/derecho | 2026-12-15 | claim |
| right | es | derecho | Diccionario de la lengua española (RAE–ASALE) | derecho (sustantivo masculino) | 2c, 2d, 2h | [the power to do what the law or an owner allows; to pursue legitimately the ends of one's life; exemption or privilege] | https://dle.rae.es/derecho | 2026-12-15 | permitted |
| right | es | derecho | Diccionario de la lengua española (RAE–ASALE) | derecho (sustantivo masculino) | 2f | [justice, reason] | https://dle.rae.es/derecho | 2026-12-15 | correct |
| right | es | derecho | Diccionario de la lengua española (RAE–ASALE) | derecho (sustantivo masculino) | 1, 2b, 2g, 3–10 | — | https://dle.rae.es/derecho | 2026-12-15 | excluded: side and direction, the study of law, adjective and adverb senses, the right side of a cloth, politics, a fee, and paths |
| right | ca | dret | DIEC2 (IEC) | dret¹ (noun) | 1 1 | Facultat d’exigir allò que ens és degut, de fer allò que la llei no defèn, de tenir, exigir, usar, etc., allò que la llei o l’autoritat estableix a favor nostre o ens és permès per qui pot. | https://dlc.iec.cat/Results?DecEntradaText=dret | 2026-12-15 | claim |
| right | ca | dret | DIEC2 (IEC) | dret¹ (noun) | 1 1 | Facultat d’exigir allò que ens és degut, de fer allò que la llei no defèn, de tenir, exigir, usar, etc., allò que la llei o l’autoritat estableix a favor nostre o ens és permès per qui pot. | https://dlc.iec.cat/Results?DecEntradaText=dret | 2026-12-15 | permitted |
| right | ca | dret | DIEC2 (IEC) | dret¹ (noun) | 4 1 | Poder de fer el que un vol. | https://dlc.iec.cat/Results?DecEntradaText=dret | 2026-12-15 | permitted |
| right | ca | dret | DIEC2 (IEC) | dret¹ (noun) | 4 2 | Influència legítima dels lligams d’afecció. | https://dlc.iec.cat/Results?DecEntradaText=dret | 2026-12-15 | claim |
| right | ca | dret | DIEC2 (IEC) | dret¹ (noun) | 6 1 | Conjunt de lleis, de preceptes, de regles, a què estan sotmeses les persones en una societat. | https://dlc.iec.cat/Results?DecEntradaText=dret | 2026-12-15 | law |
| right | ca | dret | DIEC2 (IEC) | dret¹ (noun) | 1 2–5, 2, 3, 5, 6 2–6 7 | — | https://dlc.iec.cat/Results?DecEntradaText=dret | 2026-12-15 | excluded: set phrases, named rights, taxes, the science of law, and branches of law |
| right | ca | dret | DIEC2 (IEC) | dret¹ (noun) | dret² | — | https://dlc.iec.cat/Results?DecEntradaText=dret | 2026-12-15 | excluded: adjective entry (straight, right-hand) |
| right | fr | droit | Dictionnaire de l'Académie française, 9th ed. | III. droit (n. m.) | I, I.2 | Ensemble de règles qui sont considérées comme devant régir les relations humaines, qui sont fondées sur les idées de défense de l’individu et de justice, et qui font l’objet de lois et règlements. · Ensemble des règles juridiques en vigueur dans un État, propre à des groupes sociaux ou portant sur des domaines particuliers de la vie économique et sociale. | https://www.dictionnaire-academie.fr/article/A9D3279 | 2026-12-15 | law |
| right | fr | droit | Dictionnaire de l'Académie française, 9th ed. | III. droit (n. m.) | I.1 | Ce qui constitue le fondement moral de ces règles. | https://www.dictionnaire-academie.fr/article/A9D3279 | 2026-12-15 | correct |
| right | fr | droit | Dictionnaire de l'Académie française, 9th ed. | III. droit (n. m.) | II.1, II.2, IV | Liberté, prérogative, pouvoir que chaque individu possède par naissance et par nature. · Liberté, prérogative, pouvoir acquis en conformité avec un texte juridique précisément établi. · Autorisation, prérogative acquise par le paiement d’une redevance à une personne ou un organisme privé ou public. | https://www.dictionnaire-academie.fr/article/A9D3279 | 2026-12-15 | permitted |
| right | fr | droit | Dictionnaire de l'Académie française, 9th ed. | III. droit (n. m.) | II.1, II.2 | Liberté, prérogative, pouvoir que chaque individu possède par naissance et par nature. · Liberté, prérogative, pouvoir acquis en conformité avec un texte juridique précisément établi. | https://www.dictionnaire-academie.fr/article/A9D3279 | 2026-12-15 | claim |
| right | fr | droit | Dictionnaire de l'Académie française, 9th ed. | III. droit (n. m.) | III | — | https://www.dictionnaire-academie.fr/article/A9D3279 | 2026-12-15 | excluded: the science of law |
| right | de | Recht | Duden online | Recht, das | 1a | Gesamtheit der staatlich festgelegten bzw. anerkannten Normen des menschlichen, besonders gesellschaftlichen Verhaltens; Gesamtheit der Gesetze und gesetzähnlichen Normen; Rechtsordnung | https://www.duden.de/rechtschreibung/Recht | 2026-12-15 | law |
| right | de | Recht | Duden online | Recht, das | 2, 3 | berechtigter zuerkannter Anspruch; Berechtigung oder Befugnis · Berechtigung, wie sie das Recht[sempfinden] zuerkennt | https://www.duden.de/rechtschreibung/Recht | 2026-12-15 | claim |
| right | de | Recht | Duden online | Recht, das | 2 | berechtigter zuerkannter Anspruch; Berechtigung oder Befugnis | https://www.duden.de/rechtschreibung/Recht | 2026-12-15 | permitted |
| right | de | Recht | Duden online | Recht, das | 1b | — | https://www.duden.de/rechtschreibung/Recht | 2026-12-15 | excluded: the science of law |
| right | zh | 权利 | 教育部《重編國語辭典修訂本》 | 權利 | 1 | 權勢和貨財。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=103672 | 2026-12-15 | command |
| right | zh | 权利 | 教育部《重編國語辭典修訂本》 | 權利 | 2 | 指人民依法律規定得享有並受法律保護的地位或利益。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=103672 | 2026-12-15 | claim |
| right | ja | 権利 | デジタル大辞泉 (Kotobank) | 権利（けんり） | 1 | ある物事を自分の意志によって自由に行ったり、他人に要求したりすることのできる資格・能力。 | https://kotobank.jp/word/%E6%A8%A9%E5%88%A9-61129 | 2026-12-15 | permitted |
| right | ja | 権利 | デジタル大辞泉 (Kotobank) | 権利（けんり） | 1, 2 | ある物事を自分の意志によって自由に行ったり、他人に要求したりすることのできる資格・能力。 · 一定の利益を自分のために主張し、また、これを享受することができる法律上の能力。 | https://kotobank.jp/word/%E6%A8%A9%E5%88%A9-61129 | 2026-12-15 | claim |
| right | ja | 権利 | デジタル大辞泉 (Kotobank) | 権利（けんり） | 3 | 権勢と利益。 | https://kotobank.jp/word/%E6%A8%A9%E5%88%A9-61129 | 2026-12-15 | command |
| duty | en | duty | Merriam-Webster | duty (noun) | 2a, 3a, 3b | [what one's position requires; a moral or legal obligation, and its force] | https://www.merriam-webster.com/dictionary/duty | 2026-12-15 | obligation |
| duty | en | duty | Merriam-Webster | duty (noun) | 1, 2b, 4, 5, adjective | — | https://www.merriam-webster.com/dictionary/duty | 2026-12-15 | excluded: respect for parents and superiors, assigned service, a tax, work and use, and the adjective |
| duty | es | deber | Diccionario de la lengua española (RAE–ASALE) | deber¹ (verbo), deber² (sustantivo) | ¹ 1a–1c, ² 1a | [to be bound by law; to owe someone a moral return; to meet such obligations; what one is bound to do] | https://dle.rae.es/deber | 2026-12-15 | obligation |
| duty | es | deber | Diccionario de la lengua española (RAE–ASALE) | deber¹ (verbo), deber² (sustantivo) | ¹ 2, ² 1b | [to owe someone something material; a debt] | https://dle.rae.es/deber | 2026-12-15 | debt |
| duty | es | deber | Diccionario de la lengua española (RAE–ASALE) | deber¹ (verbo), deber² (sustantivo) | ¹ 3, ¹ 4, ² 1c | — | https://dle.rae.es/deber | 2026-12-15 | excluded: to result from something, probability, and homework |
| duty | ca | deure | DIEC2 (IEC) | deure¹ (verb) | 3 | Haver de fer quelcom, no poder deixar de fer quelcom. | https://dlc.iec.cat/Results?DecEntradaText=deure | 2026-12-15 | obligation |
| duty | ca | deure | DIEC2 (IEC) | deure¹ (verb) | 1 1 | Haver de donar o pagar (una quantitat prestada, imposada per la llei, etc.). | https://dlc.iec.cat/Results?DecEntradaText=deure | 2026-12-15 | debt |
| duty | ca | deure | DIEC2 (IEC) | deure¹ (verb) | 2, 4 | — | https://dlc.iec.cat/Results?DecEntradaText=deure | 2026-12-15 | excluded: to owe a result to someone, and inference |
| duty | ca | deure | DIEC2 (IEC) | deure² (noun) | 1 | Allò que hom ha de fer per obligació moral. | https://dlc.iec.cat/Results?DecEntradaText=deure | 2026-12-15 | obligation |
| duty | ca | deure | DIEC2 (IEC) | deure² (noun) | 2 | — | https://dlc.iec.cat/Results?DecEntradaText=deure | 2026-12-15 | excluded: homework |
| duty | fr | devoir | Dictionnaire de l'Académie française, 9th ed. | I. devoir (v. tr. et auxiliaire) | I.1, I.2 | Être tenu de rendre ou de donner quelque chose et, notamment, de payer une somme d’argent. · Être redevable à. | https://www.dictionnaire-academie.fr/article/A9D2262 | 2026-12-15 | debt |
| duty | fr | devoir | Dictionnaire de l'Académie française, 9th ed. | I. devoir (v. tr. et auxiliaire) | I.3, II.4 | Être obligé envers quelqu’un, tenu à quelque chose par la morale, par la loi, par l’honneur, ou par sa condition, par les convenances, etc. · La contrainte, la nécessité. | https://www.dictionnaire-academie.fr/article/A9D2262 | 2026-12-15 | obligation |
| duty | fr | devoir | Dictionnaire de l'Académie française, 9th ed. | I. devoir (v. tr. et auxiliaire) | II.1–3, II.5–7 | — | https://www.dictionnaire-academie.fr/article/A9D2262 | 2026-12-15 | excluded: future, intention, probability, inevitability, advice, and hypothesis |
| duty | fr | devoir | Dictionnaire de l'Académie française, 9th ed. | II. devoir (n. m.) | 1, 2 | L’obligation morale considérée en elle-même. · Obligation qu’impose, dans une circonstance particulière, la morale, la loi, la bienséance, etc. | https://www.dictionnaire-academie.fr/article/A9D2263 | 2026-12-15 | obligation |
| duty | fr | devoir | Dictionnaire de l'Académie française, 9th ed. | II. devoir (n. m.) | 3, 4, 5 | — | https://www.dictionnaire-academie.fr/article/A9D2263 | 2026-12-15 | excluded: plural forms of respect, homework, and capitalized uses |
| duty | de | Pflicht | Duden online | Pflicht, die | 1 | Aufgabe, die jemandem aus ethischen, moralischen, religiösen Gründen erwächst und deren Erfüllung er sich einer inneren Notwendigkeit zufolge nicht entziehen kann oder die jemandem obliegt, die als Anforderung von außen an ihn herantritt und für ihn verbindlich ist | https://www.duden.de/rechtschreibung/Pflicht | 2026-12-15 | obligation |
| duty | de | Pflicht | Duden online | Pflicht, die | 2 | — | https://www.duden.de/rechtschreibung/Pflicht | 2026-12-15 | excluded: compulsory exercise in a competition |
| duty | zh | 义务 | 教育部《重編國語辭典修訂本》 | 義務 | 1, 3 | 泛稱人在社會中所應盡的職事。 · 依法律規定或契約約定，強制個人或單位應盡的責任。與「權利」相對。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=151547 | 2026-12-15 | obligation |
| duty | zh | 义务 | 教育部《重編國語辭典修訂本》 | 義務 | 2 | 出勞力而不接受報酬。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=151547 | 2026-12-15 | unpaid |
| duty | ja | 義務 | デジタル大辞泉 (Kotobank) | 義務（ぎむ） | 1, 2, 3 | 人がそれぞれの立場に応じて当然しなければならない務め。 · 倫理学で、人が道徳上、普遍的・必然的になすべきこと。 · 法律によって人に課せられる拘束。 | https://kotobank.jp/word/%E7%BE%A9%E5%8B%99-51615 | 2026-12-15 | obligation |
| consent | en | consent | Merriam-Webster | consent (verb) | 1 | [to agree to something or approve it] | https://www.merriam-webster.com/dictionary/consent | 2026-12-15 | accept |
| consent | en | consent | Merriam-Webster | consent (verb) | 2, noun | — | https://www.merriam-webster.com/dictionary/consent | 2026-12-15 | excluded: an archaic sense (to share an opinion), and the noun entry; the premise uses the verb |
| consent | es | consiente | Diccionario de la lengua española (RAE–ASALE) | consentir (verbo) | 1a, 3 | [to allow something or agree to its being done; in law, to grant or bind oneself] | https://dle.rae.es/consentir | 2026-12-15 | accept |
| consent | es | consiente | Diccionario de la lengua española (RAE–ASALE) | consentir (verbo) | 1b, 1c, 1d, 2, 4 | — | https://dle.rae.es/consentir | 2026-12-15 | excluded: to indulge a child (not an answer to an act), an Argentine legal use (not to appeal), little-used senses said of things (to bear, to come loose), and to take as true |
| consent | ca | consent | DIEC2 (IEC) | consentir | 1 1 | Rendir-se a un sentiment, a una obligació, a una opinió, accedir. | https://dlc.iec.cat/Results?DecEntradaText=consentir | 2026-12-15 | accept |
| consent | ca | consent | DIEC2 (IEC) | consentir | 1 1 | Rendir-se a un sentiment, a una obligació, a una opinió, accedir. | https://dlc.iec.cat/Results?DecEntradaText=consentir | 2026-12-15 | yield |
| consent | ca | consent | DIEC2 (IEC) | consentir | 1 2 | Permetre, tolerar. | https://dlc.iec.cat/Results?DecEntradaText=consentir | 2026-12-15 | tolerate |
| consent | ca | consent | DIEC2 (IEC) | consentir | 2 | — | https://dlc.iec.cat/Results?DecEntradaText=consentir | 2026-12-15 | excluded: physical cracking |
| consent | fr | consent | Dictionnaire de l'Académie française, 9th ed. | consentir (v. tr. et intr.) | II | Donner son accord, son adhésion à ; ne pas s’opposer à. | https://www.dictionnaire-academie.fr/article/A9C3682 | 2026-12-15 | accept |
| consent | fr | consent | Dictionnaire de l'Académie française, 9th ed. | consentir (v. tr. et intr.) | II | Donner son accord, son adhésion à ; ne pas s’opposer à. | https://www.dictionnaire-academie.fr/article/A9C3682 | 2026-12-15 | tolerate |
| consent | fr | consent | Dictionnaire de l'Académie française, 9th ed. | consentir (v. tr. et intr.) | I.1, I.2 | — | https://www.dictionnaire-academie.fr/article/A9C3682 | 2026-12-15 | excluded: to admit as certain (classical), and to grant a thing such as a loan |
| consent | de | Zustimmung | Duden online | Zustimmung, die | single | das Zustimmen; Bejahung, Einverständnis | https://www.duden.de/rechtschreibung/Zustimmung | 2026-12-15 | accept |
| consent | zh | 同意 | 教育部《重編國語辭典修訂本》 | 同意 | 3 | 贊成。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=55754 | 2026-12-15 | accept |
| consent | zh | 同意 | 教育部《重編國語辭典修訂本》 | 同意 | 1, 2 | — | https://dict.revised.moe.edu.tw/dictView.jsp?ID=55754 | 2026-12-15 | excluded: sharing an intention or a meaning, not accepting an act |
| consent | ja | 同意 | デジタル大辞泉 (Kotobank) | 同意（どうい） | 1 | 他人の意見などに対して、賛成すること。 | https://kotobank.jp/word/%E5%90%8C%E6%84%8F-579477 | 2026-12-15 | accept |
| consent | ja | 同意 | デジタル大辞泉 (Kotobank) | 同意（どうい） | 2, 3 | — | https://kotobank.jp/word/%E5%90%8C%E6%84%8F-579477 | 2026-12-15 | excluded: same opinion, and same meaning |
| force | en | force | Merriam-Webster | force (noun) | 1a, 1b | [strength or energy in use; moral or mental strength] | https://www.merriam-webster.com/dictionary/force | 2026-12-15 | able |
| force | en | force | Merriam-Webster | force (noun) | 3a, 3b | [violence or compulsion used on someone or something; a power that compels without being physical] | https://www.merriam-webster.com/dictionary/force | 2026-12-15 | coercion |
| force | en | force | Merriam-Webster | force (noun) | 1c, 2, 4–6, verb | — | https://www.merriam-webster.com/dictionary/force | 2026-12-15 | excluded: persuasiveness, organized groups, physics, vividness, baseball, and the verb |
| force | es | fuerza | Diccionario de la lengua española (RAE–ASALE) | fuerza (sustantivo femenino) | 1a, 1b | [strength to move something or someone that resists; use of physical or moral power] | https://dle.rae.es/fuerza | 2026-12-15 | able |
| force | es | fuerza | Diccionario de la lengua española (RAE–ASALE) | fuerza (sustantivo femenino) | 3a | [making someone agree to something or do it] | https://dle.rae.es/fuerza | 2026-12-15 | coercion |
| force | es | fuerza | Diccionario de la lengua española (RAE–ASALE) | fuerza (sustantivo femenino) | 1c–1e, 2, 3b, 4–6 | — | https://dle.rae.es/fuerza | 2026-12-15 | excluded: bearing a load, physics, the main or most vigorous part, efficacy, a cross-reference to forzar, fortresses and troops, tailoring, and fencing |
| force | ca | força | DIEC2 (IEC) | força¹ | 1 1, 1 2 | Potència, vigor de qui o d’allò que és fort. · Capacitat d’esforç o de resistència, física, moral o intel·lectual. | https://dlc.iec.cat/Results?DecEntradaText=for%C3%A7a | 2026-12-15 | able |
| force | ca | força | DIEC2 (IEC) | força¹ | 7 1 | Emprament de la força per a constrènyer la voluntat d’altri. | https://dlc.iec.cat/Results?DecEntradaText=for%C3%A7a | 2026-12-15 | coercion |
| force | ca | força | DIEC2 (IEC) | força¹ | 2–6, 8, 9 | — | https://dlc.iec.cat/Results?DecEntradaText=for%C3%A7a | 2026-12-15 | excluded: natural vigour, physics, armed people, social groups, labour, legal validity, and fortress |
| force | fr | force | Dictionnaire de l'Académie française, 9th ed. | force (n. f.) | I.1, I.3 | Vigueur, robustesse. · Compétence, habileté acquise dans un domaine particulier. | https://www.dictionnaire-academie.fr/article/A9F1230 | 2026-12-15 | able |
| force | fr | force | Dictionnaire de l'Académie française, 9th ed. | force (n. f.) | II | Puissance, pouvoir d’une personne, d’un groupe, d’un État, etc. | https://www.dictionnaire-academie.fr/article/A9F1230 | 2026-12-15 | command |
| force | fr | force | Dictionnaire de l'Académie française, 9th ed. | force (n. f.) | III, III.1 | Contrainte qu’exerce une personne ou que font peser les circonstances. · Pouvoir de contraindre ; moyen de contrainte. | https://www.dictionnaire-academie.fr/article/A9F1230 | 2026-12-15 | coercion |
| force | fr | force | Dictionnaire de l'Académie française, 9th ed. | force (n. f.) | I.2, III.2, IV, V | — | https://www.dictionnaire-academie.fr/article/A9F1230 | 2026-12-15 | excluded: strength of will, irresistible circumstances, properties of things, and intensity |
| force | de | Gewalt | Duden online | Gewalt, die | 1 | Macht, Befugnis, das Recht und die Mittel, über jemanden, etwas zu bestimmen, zu herrschen | https://www.duden.de/rechtschreibung/Gewalt | 2026-12-15 | command |
| force | de | Gewalt | Duden online | Gewalt, die | 2a, 2b | unrechtmäßiges Vorgehen, wodurch jemand zu etwas gezwungen wird · gegen jemanden, etwas [rücksichtslos] angewendete physische oder psychische Kraft, mit der etwas erreicht werden soll | https://www.duden.de/rechtschreibung/Gewalt | 2026-12-15 | coercion |
| force | de | Gewalt | Duden online | Gewalt, die | 3 | — | https://www.duden.de/rechtschreibung/Gewalt | 2026-12-15 | excluded: elemental force of nature |
| force | zh | 强力 | 教育部《重編國語辭典修訂本》 | 強力 | 1 | 強橫暴力。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=101730 | 2026-12-15 | coercion |
| force | zh | 强力 | 教育部《重編國語辭典修訂本》 | 強力 | 2, 3, 4 | 強大有力。 · 堅忍有毅力。 · 大力，用大力，盡力。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=101730 | 2026-12-15 | able |
| force | ja | 力ずく | デジタル大辞泉 (Kotobank) | 力尽く（ちからずく） | 1 | 持っている力を出しきって事にあたること。 | https://kotobank.jp/word/%E5%8A%9B%E5%B0%BD%E3%81%8F-565366 | 2026-12-15 | able |
| force | ja | 力ずく | デジタル大辞泉 (Kotobank) | 力尽く（ちからずく） | 2 | 腕力や権力によって強引に事を運ぶこと。 | https://kotobank.jp/word/%E5%8A%9B%E5%B0%BD%E3%81%8F-565366 | 2026-12-15 | coercion |
| force | ja | 力ずく | デジタル大辞泉 (Kotobank) | 力尽く（ちからずく） | 2 | 腕力や権力によって強引に事を運ぶこと。 | https://kotobank.jp/word/%E5%8A%9B%E5%B0%BD%E3%81%8F-565366 | 2026-12-15 | command |
| authority | en | authority | Merriam-Webster | authority (noun) | 1a | [power to command opinion or conduct] | https://www.merriam-webster.com/dictionary/authority | 2026-12-15 | command |
| authority | en | authority | Merriam-Webster | authority (noun) | 1a, 3b | [power to influence opinion or conduct; power to convince] | https://www.merriam-webster.com/dictionary/authority | 2026-12-15 | prestige |
| authority | en | authority | Merriam-Webster | authority (noun) | 1b | [freedom that someone in authority grants] | https://www.merriam-webster.com/dictionary/authority | 2026-12-15 | permitted |
| authority | en | authority | Merriam-Webster | authority (noun) | 2, 3a, 4 | — | https://www.merriam-webster.com/dictionary/authority | 2026-12-15 | excluded: the persons or bodies in command, grounds for a claim, and sources, decisions and experts cited |
| authority | es | autoridad | Diccionario de la lengua española (RAE–ASALE) | autoridad (sustantivo femenino) | 1a, 1b | [the power that governs or commands; rightful power] | https://dle.rae.es/autoridad | 2026-12-15 | command |
| authority | es | autoridad | Diccionario de la lengua española (RAE–ASALE) | autoridad (sustantivo femenino) | 2 | [standing and credit given to someone for legitimacy or competence] | https://dle.rae.es/autoridad | 2026-12-15 | prestige |
| authority | es | autoridad | Diccionario de la lengua española (RAE–ASALE) | autoridad (sustantivo femenino) | 3, 4, 5 | — | https://dle.rae.es/autoridad | 2026-12-15 | excluded: a person with authority, display, and a quoted text |
| authority | ca | autoritat | DIEC2 (IEC) | autoritat | 1 | Atribució i exercici del dret o poder de manar, de regir, de governar, de dictar lleis, de fer-les observar, etc. | https://dlc.iec.cat/Results?DecEntradaText=autoritat | 2026-12-15 | command |
| authority | ca | autoritat | DIEC2 (IEC) | autoritat | 3 1 | Poder d’imposar-se a l’opinió dels altres pels mèrits, per la superioritat, per una bona reputació, etc. | https://dlc.iec.cat/Results?DecEntradaText=autoritat | 2026-12-15 | prestige |
| authority | ca | autoritat | DIEC2 (IEC) | autoritat | 2, 3 2, 4 | — | https://dlc.iec.cat/Results?DecEntradaText=autoritat | 2026-12-15 | excluded: persons, and a quoted text |
| authority | fr | autorité | Dictionnaire de l'Académie française, 9th ed. | autorité (n. f.) | 1 | Pouvoir ou droit de commander, de contraindre. | https://www.dictionnaire-academie.fr/article/A9A3300 | 2026-12-15 | command |
| authority | fr | autorité | Dictionnaire de l'Académie française, 9th ed. | autorité (n. f.) | 3, 4 | Faculté de s’attirer la considération, le respect, l’obéissance d’autrui. · Crédit moral et intellectuel ; le fait d’être reconnu comme une référence. | https://www.dictionnaire-academie.fr/article/A9A3300 | 2026-12-15 | prestige |
| authority | fr | autorité | Dictionnaire de l'Académie française, 9th ed. | autorité (n. f.) | 2, 5 | — | https://www.dictionnaire-academie.fr/article/A9A3300 | 2026-12-15 | excluded: bodies and persons |
| authority | de | Autorität | Duden online | Autorität, die | 1 | auf Leistung, Tradition oder Ausstrahlung beruhender Einfluss einer Person oder Institution und daraus erwachsendes Ansehen | https://www.duden.de/rechtschreibung/Autoritaet | 2026-12-15 | prestige |
| authority | de | Autorität | Duden online | Autorität, die | 2 | — | https://www.duden.de/rechtschreibung/Autoritaet | 2026-12-15 | excluded: a person |
| authority | zh | 权威 | 教育部《重編國語辭典修訂本》 | 權威 | 1 | 權勢威望。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=103709 | 2026-12-15 | command |
| authority | zh | 权威 | 教育部《重編國語辭典修訂本》 | 權威 | 1 | 權勢威望。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=103709 | 2026-12-15 | prestige |
| authority | zh | 权威 | 教育部《重編國語辭典修訂本》 | 權威 | 2 | — | https://dict.revised.moe.edu.tw/dictView.jsp?ID=103709 | 2026-12-15 | excluded: a person |
| authority | ja | 権威 | デジタル大辞泉 (Kotobank) | 権威（けんい） | 1 | 他の者を服従させる威力。 | https://kotobank.jp/word/%E6%A8%A9%E5%A8%81-60251 | 2026-12-15 | command |
| authority | ja | 権威 | デジタル大辞泉 (Kotobank) | 権威（けんい） | 2 | ある分野において優れたものとして信頼されていること。 | https://kotobank.jp/word/%E6%A8%A9%E5%A8%81-60251 | 2026-12-15 | prestige |
| State | en | State | Merriam-Webster | state (noun) | 5a, 5b, 5c | [a people organized politically, above all a sovereign one; its political organization; a society with a given kind of government] | https://www.merriam-webster.com/dictionary/state | 2026-12-15 | polity |
| State | en | State | Merriam-Webster | state (noun) | 5a, 8 | [the territory such a people occupies] | https://www.merriam-webster.com/dictionary/state | 2026-12-15 | country |
| State | en | State | Merriam-Webster | state (noun) | 1–4, 6, 7, verb | — | https://www.merriam-webster.com/dictionary/state | 2026-12-15 | excluded: condition, social rank, estates, affairs of government, federated state, and the verb |
| State | es | Estado | Diccionario de la lengua española (RAE–ASALE) | estado (sustantivo masculino) | 2a, 2b, 2c | [a sovereign country with its own government; a sovereign form of political organization; its powers and organs] | https://dle.rae.es/estado | 2026-12-15 | polity |
| State | es | Estado | Diccionario de la lengua española (RAE–ASALE) | estado (sustantivo masculino) | 2a | [a sovereign country settled on a territory] | https://dle.rae.es/estado | 2026-12-15 | country |
| State | es | Estado | Diccionario de la lengua española (RAE–ASALE) | estado (sustantivo masculino) | 1, 2d, 3–7 | — | https://dle.rae.es/estado | 2026-12-15 | excluded: condition, federated state, summary of accounts, social rank, measures, upkeep of a retinue, and an eating house |
| State | ca | Estat | DIEC2 (IEC) | estat | 8 1, 8 5 | Forma d’organització política caracteritzada per l’existència d’un territori delimitat, una població definida i una autoritat que s’atribueix un poder indiscutible sobre els dos elements anteriors. · Aparell administratiu de l’Estat. | https://dlc.iec.cat/Results?DecEntradaText=estat | 2026-12-15 | polity |
| State | ca | Estat | DIEC2 (IEC) | estat | 1–7, 8 2–8 4, 9 | — | https://dlc.iec.cat/Results?DecEntradaText=estat | 2026-12-15 | excluded: condition, social rank, technical senses, and set phrases |
| State | fr | État | Dictionnaire de l'Académie française, 9th ed. | état (n. m.) | III.1, III.2 | Autorité souveraine qui, par l’exercice de ses pouvoirs, représente et garantit l’unité et le fonctionnement d’une société sur un territoire défini. · Le gouvernement, l’administration, l’ensemble des pouvoirs publics d’un pays. | https://www.dictionnaire-academie.fr/article/A9E2829 | 2026-12-15 | polity |
| State | fr | État | Dictionnaire de l'Académie française, 9th ed. | état (n. m.) | III.3 | Pays, territoire soumis à une autorité politique ; peuple constitué en corps de nation. | https://www.dictionnaire-academie.fr/article/A9E2829 | 2026-12-15 | country |
| State | fr | État | Dictionnaire de l'Académie française, 9th ed. | état (n. m.) | III.3 | Pays, territoire soumis à une autorité politique ; peuple constitué en corps de nation. | https://www.dictionnaire-academie.fr/article/A9E2829 | 2026-12-15 | nation |
| State | fr | État | Dictionnaire de l'Académie française, 9th ed. | état (n. m.) | I, II | — | https://www.dictionnaire-academie.fr/article/A9E2829 | 2026-12-15 | excluded: condition, and social position |
| State | de | Staat | Duden online | Staat, der | 1a | Gesamtheit der Institutionen, deren Zusammenwirken das dauerhafte und geordnete Zusammenleben der in einem bestimmten abgegrenzten Territorium lebenden Menschen gewährleisten soll | https://www.duden.de/rechtschreibung/Staat | 2026-12-15 | polity |
| State | de | Staat | Duden online | Staat, der | 1b | Territorium, auf das sich die Gebietshoheit eines Staates (1a) erstreckt; Staatsgebiet | https://www.duden.de/rechtschreibung/Staat | 2026-12-15 | country |
| State | de | Staat | Duden online | Staat, der | 1c, 2, 3 | — | https://www.duden.de/rechtschreibung/Staat | 2026-12-15 | excluded: Swiss canton, insect colony, festive dress, and retinue |
| State | zh | 国家 | 教育部《重編國語辭典修訂本》 | 國家 | single | 指具備領土、人民、主權和政府四個要素的政治團體 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=72243 | 2026-12-15 | polity |
| State | zh | 国家 | 教育部《重編國語辭典修訂本》 | 國家 | single | 是共享語言、文化、社會與歷史的共同體。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=72243 | 2026-12-15 | nation |
| State | ja | 国家 | デジタル大辞泉 (Kotobank) | 国家（こっか） | 1 | くに。 | https://kotobank.jp/word/%E5%9B%BD%E5%AE%B6-65173 | 2026-12-15 | country |
| State | ja | 国家 | デジタル大辞泉 (Kotobank) | 国家（こっか） | 2 | 一定の領土とそこに居住する人々からなり、統治組織をもつ政治的共同体。または、その組織・制度。 | https://kotobank.jp/word/%E5%9B%BD%E5%AE%B6-65173 | 2026-12-15 | polity |
| justice | en | justice | Merriam-Webster | justice (noun) | 2a, 2b | [being fair and impartial; the ideal of fair treatment, and living up to it] | https://www.merriam-webster.com/dictionary/justice | 2026-12-15 | fairness |
| justice | en | justice | Merriam-Webster | justice (noun) | 1a, 1c | [using laws to judge cases, redress wrongs and punish crimes; the administration of law] | https://www.merriam-webster.com/dictionary/justice | 2026-12-15 | courts |
| justice | en | justice | Merriam-Webster | justice (noun) | 1b, 3 | — | https://www.merriam-webster.com/dictionary/justice | 2026-12-15 | excluded: a judge, and correctness |
| justice | es | justicia | Diccionario de la lengua española (RAE–ASALE) | justicia (sustantivo femenino) | 2a, 2b | [what is right, reasonable and fair; what must be done by law or reason] | https://dle.rae.es/justicia | 2026-12-15 | fairness |
| justice | es | justicia | Diccionario de la lengua española (RAE–ASALE) | justicia (sustantivo femenino) | 3a, 4 | [punishment; the judiciary] | https://dle.rae.es/justicia | 2026-12-15 | courts |
| justice | es | justicia | Diccionario de la lengua española (RAE–ASALE) | justicia (sustantivo femenino) | 1a, 1b, 3b, 5, 6 | — | https://dle.rae.es/justicia | 2026-12-15 | excluded: the principle of living honestly, a Christian virtue, a disused sense (execution), all the virtues together, and officials |
| justice | ca | justícia | DIEC2 (IEC) | justícia | 1, 2 1, 4 1 | Virtut moral per la qual hom té com a guia la veritat, hom és inclinat a donar a cadascú el que li pertany, a respectar el dret. · Allò que s’ha de fer segons dret i raó. · Qualitat d’allò que és fet amb equitat. | https://dlc.iec.cat/Results?DecEntradaText=just%C3%ADcia | 2026-12-15 | fairness |
| justice | ca | justícia | DIEC2 (IEC) | justícia | 2 2, 2 3, 3 | Poder de fer-ho. · Exercici d’aquest poder. · Exercici de la justícia per qui n’està encarregat. | https://dlc.iec.cat/Results?DecEntradaText=just%C3%ADcia | 2026-12-15 | courts |
| justice | ca | justícia | DIEC2 (IEC) | justícia | 4 2, 5 | — | https://dlc.iec.cat/Results?DecEntradaText=just%C3%ADcia | 2026-12-15 | excluded: social justice as a set phrase, and historical offices |
| justice | fr | justice | Dictionnaire de l'Académie française, 9th ed. | justice (n. f.) | 1, 2 | Principe par lequel on reconnaît ce qui est juste et conforme au droit ; exigence morale qui fait que l’on rend à chacun ce qui lui appartient, que l’on respecte les droits d’autrui. · Action de reconnaître le bon droit de quelqu’un, de lui accorder ce qu’il est juste qu’il obtienne ; caractère de ce qui est conforme au droit, à l’équité. | https://www.dictionnaire-academie.fr/article/A9J0423 | 2026-12-15 | fairness |
| justice | fr | justice | Dictionnaire de l'Académie française, 9th ed. | justice (n. f.) | 3, 4 | Pouvoir de faire droit à chacun, de récompenser et de punir ; exercice de ce pouvoir. · L’autorité judiciaire, l’institution comprenant l’ensemble des tribunaux, des magistrats et des officiers, qui est chargée d’administrer la justice. | https://www.dictionnaire-academie.fr/article/A9J0423 | 2026-12-15 | courts |
| justice | fr | justice | Dictionnaire de l'Académie française, 9th ed. | justice (n. f.) | 5 | — | https://www.dictionnaire-academie.fr/article/A9J0423 | 2026-12-15 | excluded: capitalized uses |
| justice | de | Gerechtigkeit | Duden online | Gerechtigkeit, die | 1a, 1b | das Gerechtsein; Prinzip eines staatlichen oder gesellschaftlichen Verhaltens, das jedem gleichermaßen sein Recht gewährt · etwas, was als gerecht (2) angesehen wird | https://www.duden.de/rechtschreibung/Gerechtigkeit | 2026-12-15 | fairness |
| justice | de | Gerechtigkeit | Duden online | Gerechtigkeit, die | 2 | Justiz | https://www.duden.de/rechtschreibung/Gerechtigkeit | 2026-12-15 | courts |
| justice | zh | 公正 | 教育部《重編國語辭典修訂本》 | 公正 | single | 公平正直，沒有偏私。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=75362 | 2026-12-15 | fairness |
| justice | ja | 正義 | デジタル大辞泉 (Kotobank) | 正義（せいぎ） | 1 | 人の道にかなっていて正しいこと。 | https://kotobank.jp/word/%E6%AD%A3%E7%BE%A9-85645 | 2026-12-15 | fairness |
| justice | ja | 正義 | デジタル大辞泉 (Kotobank) | 正義（せいぎ） | 3 | 人間の社会行動の評価基準で、その違反に対し厳格な制裁を伴う規範。 | https://kotobank.jp/word/%E6%AD%A3%E7%BE%A9-85645 | 2026-12-15 | enforced |
| justice | ja | 正義 | デジタル大辞泉 (Kotobank) | 正義（せいぎ） | 2 | — | https://kotobank.jp/word/%E6%AD%A3%E7%BE%A9-85645 | 2026-12-15 | excluded: correct meaning |
| harm | en | harm | Merriam-Webster | harm (noun) | 1, 2 | [bodily or mental injury; hurt] | https://www.merriam-webster.com/dictionary/harm | 2026-12-15 | suffering |
| harm | en | harm | Merriam-Webster | harm (noun) | 1 | [damage; the example is a boat in a storm] | https://www.merriam-webster.com/dictionary/harm | 2026-12-15 | loss |
| harm | en | harm | Merriam-Webster | harm (noun) | verb | — | https://www.merriam-webster.com/dictionary/harm | 2026-12-15 | excluded: the verb; the premise uses the noun |
| harm | es | daño | Diccionario de la lengua española (RAE–ASALE) | daño (sustantivo masculino) | 1a | [the effect of harming; its examples include shoes that hurt and hurt feelings] | https://dle.rae.es/da%C3%B1o | 2026-12-15 | suffering |
| harm | es | daño | Diccionario de la lengua española (RAE–ASALE) | daño (sustantivo masculino) | 1a, 1c | [the effect of harming; its examples include a damaged building; the crime of damaging another's property] | https://dle.rae.es/da%C3%B1o | 2026-12-15 | loss |
| harm | es | daño | Diccionario de la lengua española (RAE–ASALE) | daño (sustantivo masculino) | 1b | — | https://dle.rae.es/da%C3%B1o | 2026-12-15 | excluded: a regional sense (evil spell) |
| harm | ca | dany | DIEC2 (IEC) | dany | 1 1, 2 1 | Pèrdua o detriment causat a una persona o a una cosa en els seus interessos, la seva salut, el seu valor, el seu estat. · En jur., delicte que consisteix en la pertorbació o la lesió produïda intencionadament en la propietat d’altri, sempre que no sigui causada per incendi o estralls. | https://dlc.iec.cat/Results?DecEntradaText=dany | 2026-12-15 | loss |
| harm | ca | dany | DIEC2 (IEC) | dany | 1 2–1 4, 2 2 | — | https://dlc.iec.cat/Results?DecEntradaText=dany | 2026-12-15 | excluded: set phrases |
| harm | fr | dommage | Dictionnaire de l'Académie française, 9th ed. | dommage (n. m.) | 1, 2 | Préjudice matériel ou moral causé, volontairement ou non, à un tiers. · Dégât matériel causé aux choses. | https://www.dictionnaire-academie.fr/article/A9D3014 | 2026-12-15 | loss |
| harm | fr | dommage | Dictionnaire de l'Académie française, 9th ed. | dommage (n. m.) | 3, 4 | — | https://www.dictionnaire-academie.fr/article/A9D3014 | 2026-12-15 | excluded: legal phrases, and expressions of regret |
| harm | de | Schaden | Duden online | Schaden, der | 1, 2a, 3 | etwas, was die Gegebenheiten, die bestehende Situation in einer negativen, nicht wünschenswerten Weise verändert · teilweise Zerstörung; Beschädigung; Defekt · durch Verlust oder [teilweise] Zerstörung eines Guts entstandene Einbuße | https://www.duden.de/rechtschreibung/Schaden | 2026-12-15 | loss |
| harm | de | Schaden | Duden online | Schaden, der | 2b | körperliche, gesundheitliche Beeinträchtigung | https://www.duden.de/rechtschreibung/Schaden | 2026-12-15 | suffering |
| harm | zh | 伤害 | 教育部《重編國語辭典修訂本》 | 傷害 | single | 使生理或心理受到損害。 | https://dict.revised.moe.edu.tw/dictView.jsp?ID=131804 | 2026-12-15 | suffering |
| harm | ja | 害 | デジタル大辞泉 (Kotobank) | 害（がい） | single | 悪い結果や影響を及ぼす物事。 | https://kotobank.jp/word/%E5%AE%B3-456679 | 2026-12-15 | loss |

## Senses

A sense is a meaning with its own truth conditions for a person acting towards another. Quotes with different wording but the same truth conditions are one sense. `Lean name` is the definition that gives the sense its meaning in the models; «open» means the model leaves it as a parameter, so the results hold for any meaning of it; `—` means no result uses that sense. `Same as` names the study's own term when the sense coincides with it.

| Concept | Sense | Lean name | Gloss | Same as |
|---|---|---|---|---|
| consciousness | awareness | `Estudio43.Ser.siente` | to feel, and to notice oneself and the world | consciousness, «the capacity to feel and live experiences» |
| consciousness | conscience | `Estudio43.Ser.puedeCumplirNormas` | to tell right from wrong in one's own acts; in the models, to be able to follow norms | moral agent (v0.34, v0.43) |
| able, can, force | able | `Estudio34.Puede` for «can»; open for the other words | to have the strength, skill, means or chance to do it: some possible world where one does it | able (v0.34) |
| able, authority, can, right | permitted | `Estudio34.Permite` for «can»; open for the other words | to be allowed: no duty to do the contrary | permission (v0.34) |
| able | qualified | open in `Estudio61.poder_por_sentido` | to have the legal standing to exercise rights and duties | — |
| able, authority, can, force, right | command | `Estudio33.DaAutoridad` for «authority»; open for the other words | power over others: a title that makes them owe obedience | authority (v0.33) |
| able, force | coercion | open in `Estudio61.poder_por_sentido` | to make someone act against their will | force (v0.34) |
| right | correct | open in `Estudio61.poder_por_sentido` | what agrees with justice, law or reason | — |
| right | claim | open in `Estudio61.poder_por_sentido` | an entitlement that others owe something to its holder | title (v0.33) |
| right | law | open in `Estudio61.poder_por_sentido` | the body of norms that rules a society | — |
| duty | obligation | `debe` in `Estudio33.Coherente` | what one must do, by morals or by law | duty (v0.33) |
| duty | debt | — | what one owes someone, above all money | — |
| duty | unpaid | — | work given without pay | — |
| consent | accept | `Estudio61.consentSentido` | to agree that something be done; to give permission | consent (v0.04, v0.08) |
| consent | tolerate | `Estudio61.consentSentido` | not to oppose; to put up with | — |
| consent | yield | open in `Estudio61.consentSentido` | to give in to a feeling, an obligation or an opinion | — |
| authority | prestige | open in `Estudio61.autoridadSentido` | influence and standing that come from merit, expertise or tradition | — |
| State | polity | — | the political body: the institutions that govern a territory and its people | State (v0.58–v0.60) |
| State | country | — | the country or its territory | — |
| State | nation | — | a people that shares language, culture and history | — |
| justice | fairness | — | giving each their due, without favour | justice: impartial treatment (N3–N4) |
| justice | courts | — | the power and the institutions that judge and punish | — |
| justice | enforced | — | a norm whose breach carries strict sanctions | — |
| harm | loss | — | a setback to someone's interests, goods, health or state | harm to repair (v0.38) |
| harm | suffering | — | physical or emotional hurt | harm to sentient beings (N1) |

## What remains open

- **Another dictionary.** Each language is read with one dictionary, and another could add or remove a sense. The volunteer-written Wiktionary shows it: its Spanish entry gives *poder* a sense of permission, and its English entry gives *conscious* a rare sense of awareness of wrongdoing. With them, Spanish would leave Chinese in section 4, and English would join Spanish, Catalan and French in section 5.
- **Words outside the register.** The synthesis words the result of v0.08 with «acceptance» (*aceptación*, *acceptació*, *acceptation*) and, in Japanese, with 承諾. Their entries were not checked.
- **One reader.** One person assigned every sense. A second reader could split or join senses differently; the Catalan *dret* 4 1 shows how much one row can decide.
- **From what is to what ought to be.** The working hypothesis that a word joining a fact and a norm, such as *conciencia*, could carry a step from what is to what ought to be was not tested. Here both senses are read inside a normative premise that the study adopts, and no duty follows from a fact.
- **Representation choices.** Moral conscience is represented as being able to follow norms; prestige, command, legal standing and the other senses without a definition in the study are left open, so the results hold for any meaning of them.
- **Obsolete and regional senses.** Senses marked obsolete or regional are excluded. The labels were visible in the Real Academia and Merriam-Webster; in the other five, only the definitions were extracted.
- **The verb «to force».** Only the noun *force* was checked; *forzar*, *zwingen*, 强迫 and 強制 remain to be checked.
- **The other eight languages.** Portuguese, Russian, Hindi, Indonesian, Arabic, Swahili, Hausa and Amharic have a `README` but no synthesis, and were not studied.
- **Other words.** Only the words of section 2 were studied; *good*, *freedom* and *will* were not.

## Sources

All accessed on 2026-12-15.

- Institut d'Estudis Catalans, *Diccionari de la llengua catalana*, 2nd edition (DIEC2): https://dlc.iec.cat
- Académie française, *Dictionnaire de l'Académie française*, 9th edition: https://www.dictionnaire-academie.fr
- Duden online: https://www.duden.de
- 教育部《重編國語辭典修訂本》 (Ministry of Education, Taiwan): https://dict.revised.moe.edu.tw
- 小学館『デジタル大辞泉』, on Kotobank: https://kotobank.jp
- Real Academia Española and ASALE, *Diccionario de la lengua española*: https://dle.rae.es
- Merriam-Webster.com Dictionary: https://www.merriam-webster.com
- For comparison only: Wiktionary, https://en.wiktionary.org and https://es.wiktionary.org
