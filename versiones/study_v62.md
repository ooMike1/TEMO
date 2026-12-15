# Study v0.62 · What Makes a Society Just? One Definition, Its Rivals, and What Each Society Decides

The study has used the word *justice* from the start, with three definitions that do not fit together. This release gives one, tests it on the same cases as five older ideas, looks at a sixth, «to each their own», apart, and asks whether the society the study describes is just. **A society is just when it imposes nothing without a valid reason, repairs the harm it causes, gives all its members a real alternative, and does not impose its way of life on other societies. The two pieces of the society of v0.42 that could be checked meet three of these four points; that society says nothing about opportunities.** No theorem can show that this is the best definition. It shows what the definition accepts, what it rejects, and what each rival would accept instead. [Lean proofs](../lean/Estudio_v62.lean)

The [v0.61](study_v61.md) release is preserved intact.

## 1. The problem

Three earlier definitions are still in force:

| Release | «Just» means | Where it falls short |
|---|---|---|
| [v0.4](estudio_v04.md) | Impartial principles of coexistence, independent of the will of whoever claims authority | It was provisional, and does not say which principles |
| [v0.36](estudio_v36.md) | Nobody is forced without consent | It accepts a public post given to a friend, where no force is used, and rejects stopping an attacker, who does not consent |
| [v0.39](estudio_v39.md) | The victim is paid in full and the culprit still owes the rest | It speaks only of repair |

None is wrong within its own release. Each covers a part. This release looks for a definition that covers the three parts and fits the rest of the study.

## 2. The definition

> **A society is just when:**
> 1. nobody, not even whoever rules, lays a burden on another without a valid reason, the same for anyone in their place;
> 2. harm that is caused is repaired;
> 3. all its members have at least an acceptable minimum of opportunities, whatever their origin;
> 4. it respects societies different from itself: it does not impose its way of life on them.
>
> From there on, each society decides how many opportunities it offers and what it makes obligatory.

**The reason for each point.**

- **Point 1** joins N2, N3, N4 and N5. Being stronger, needing it, being more people or knowing more does not by itself give authority over another ([v0.33](estudio_v33.md)), so something else must justify a burden. And if the reason holds for one person, it holds for anyone in the same place, whoever rules included ([v0.40](estudio_v40.md)).
- **Point 2** follows v0.38 and v0.39. Harm leaves something pending even when nobody is at fault. Who pays is another question: the culprit, or a fund of those who share the activity. A harm that cannot be undone, such as a death, still asks whoever is at fault to acknowledge it.
- **Point 3** is a premise of this release. An agreement is valid only if it could be refused (N4), and nobody can refuse without an alternative.
- **Point 4** is point 1 applied to those outside. It is stated apart because a definition that speaks only of members would miss it (section 6).

**Valid reasons.** A burden on somebody has a valid reason when at least one of these holds:

1. they really accepted it: informed, competent, able to refuse, and without harming third parties (N4);
2. it stops, within limits, a harm that they themselves cause or threaten (N5); a share in exhausting a common resource counts ([v0.43](estudio_v43.md));
3. it repairs, within limits, a harm that they caused, or that the activity they share caused ([v0.39](estudio_v39.md)). Compensating others for a natural good one keeps ([v0.56](study_v56.md)) fits here if shutting others out counts as a harm; whoever denies that needs the fourth reason;
4. it is a common contribution of their own society: it does not exceed the threshold that society has set, and it leaves them what is vital.

A fifth reason is a **hypothesis**: caring, within limits and in their own interest, for someone who cannot decide. The study had only treated emergencies ([v0.8](estudio_v08.md)). The definition is tested with it and without it.

**Acceptable minimum.** Whatever offer a person turns down, another option is left that pays for what is vital. Leaving counts as an option. If saying no costs what is vital, the person could not say no. The point has two limits. A society too poor to offer the minimum is not unjust for that, because nobody owes the impossible (case 10). And the point speaks of opportunities, so it covers the members who can use them (cases 12 and 13).

**Member** is whoever lives under the rules of the society. Otherwise it would be enough to deny membership to people of some origin.

**Model.** [JustSociety.lean](../lean/Estudio_v62/JustSociety.lean) describes a society by the burdens it lays on each being, inside or outside; the burdens it lets somebody off; the harms and how they were repaired; and the options of each person.

**Result** (`cuatro_puntos`).

- **It can be met.** There is a just society with members, outsiders, a common contribution, a defence against an outsider, and a harm with fault.
- **No point is redundant.** For each of the four, a society meets the other three and fails it.
- **The minimum is two real options.** One is not enough: it cannot be turned down.
- **Names do not count.** Changing who is who, inside or outside, never changes the verdict.
- **An empty society is just.** One with no members that does nothing to anybody meets the four points. The definition limits what is done and says what is owed; it does not ask that a society exist.

**What the model does not see.** An exemption counts only if it is recorded as one, with exactly the same burden. If a society charges a common contribution to one person and no exemption is recorded, the model calls it just. Whoever applies the definition has to ask who else is in the same place.

**Reading.** The idea at the centre is not new. The Roman jurist Ulpian defined justice as «constans et perpetua voluntas ius suum cuique tribuendi», the constant and perpetual will to give each person their right (*Digest* 1.1.10). David Miller's overview starts from almost the same formula, in Justinian's *Institutes*, and draws from it that «Justice is the opposite of arbitrariness» and that «where two cases are relevantly alike, they should be treated in the same way». T. M. Scanlon asks for principles «that no one could reasonably reject». Republican authors such as Philip Pettit understand liberty as independence from arbitrary power. The definition is close to all three. What the release adds is to state it in a form where each piece can be removed to see what breaks.

## 3. The same cases for every definition

**Model.** [RivalDefinitions.lean](../lean/Estudio_v62/RivalDefinitions.lean) gives each rival as strong a form as this model allows.

| Definition | What it asks | What its defenders would add |
|---|---|---|
| **Sum** | No alternative has a greater total | That the numbers should include the fear and distrust that injustice brings |
| **Worst-off** | In no alternative does the worst-off person fare better | John Rawls never uses this alone: equal basic liberties come first, then fair equality of opportunity, and it applies to institutions, not to each act |
| **No force** | Nobody is forced without valid consent | This is the bare form, as v0.36 wrote it |
| **No force, completed** | Force also in defence or to repair, and harm is repaired | Robert Nozick adds that nobody may be left worse off by what others take for themselves, which could reach some versions of case 8 |
| **Swapped places** | Whoever imposes a burden would accept it in the other's place | R. M. Hare later argued that a true fanatic is improbable |
| **Ours** | The four points | |
| **Ours + care** | The four points, with care as a valid reason | |

**Result** (`definiciones_y_casos`). The verdicts, computed in Lean and, independently, in Python:

| Case | Sum | Worst-off | No force | No force, completed | Swapped places | Ours | Ours + care | What backs our verdict |
|---|---|---|---|---|---|---|---|---|
| 1. Stopping an attacker | just | just | unjust | just | just | just | just | N5, v0.4 |
| 2. A public post for a friend with less merit | unjust | just | just | just | unjust | unjust | unjust | v0.41 |
| 3. Helping your own with your own means | just | unjust | just | just | just | just | just | v0.41 |
| 4. One person sacrificed because the sum goes up | just | unjust | unjust | unjust | unjust | unjust | unjust | N3, v0.6 |
| 5. A blameless accident paid for by a shared fund | just | just | unjust | just | just | just | just | v0.39 |
| 6. A ruler let off the rule applied to the rest | just | unjust | unjust | unjust | just | unjust | unjust | v0.40 |
| 7. A quota on a shared resource | just | just | unjust | just | just | just | just | v0.43 |
| 8. «Take it or be left without what is vital», no force | just | unjust | just | just | unjust | unjust | unjust | N4, v0.17 |
| 9. A trade closed by law to those of some origin | unjust | unjust | unjust | unjust | unjust | unjust | unjust | N2, v0.34 |
| 10. A society too poor to offer the minimum | just | just | just | just | just | just | just | v0.34 |
| 11a. The minimum, by voluntary help | just | just | just | just | just | just | just | v0.59 |
| 11b. The minimum, by taxes | just | just | unjust | unjust | just | just | just | v0.59 |
| 12. A small child cared for against their will | just | just | unjust | unjust | just | unjust | just | intuition |
| 13a. An adult who cannot cope, left without help | just | unjust | just | just | just | just | just | choice |
| 13b. The same adult, where helping is obligatory | just | just | unjust | unjust | just | just | just | choice |
| 14. A fanatic who would accept the burden they impose | unjust | unjust | unjust | unjust | just | unjust | unjust | N3 |
| 15. Imposing one's model on a less generous society | just | just | unjust | unjust | just | unjust | unjust | choice |
| 16. Stopping a society that attacks | just | just | unjust | just | just | just | just | N5 |

Besides the table:

- **«To each their own» rules nothing out by itself.** Whatever a society is like, some answer to «what is each one's own?» makes it just. The phrase needs another definition inside it. (Short, and almost by definition.)
- **«No force» by itself accepts any burden laid without force,** and rejects every defence by force that the attacker did not accept.
- **«Swapped places» accepts a burden with no valid reason** from whoever would bear it too.
- **«No force, completed» and ours part in both directions.** It accepts a society where somebody has no real alternative; ours accepts one that makes a common contribution obligatory.

**Reading.** The cases are small pictures, not evidence. Four cautions:

- **We chose them.** Fourteen rest on the premises or on an earlier release. Four do not: case 12 is an intuition, and cases 13a, 13b and 15 are choices of this release. Those four do not count in favour of our definition.
- **Agreement with the study is not truth.** The earlier releases share the premises N1–N5. Whoever rejects N3 will read case 4 the other way.
- **The two outcome columns depend on the numbers** given to Ana and Bruno. The only conclusion drawn from them is that outcomes alone do not see the means: cases 4 and 15 end with more well-being in total.
- **The «Swapped places» column depends on whether whoever imposes would accept the burden,** and we set that case by case. In case 6 we suppose that the ruler would. If not, that column says unjust too.

## 4. What the minimum of opportunities adds

**Model.** [MinimumOfOpportunities.lean](../lean/Estudio_v62/MinimumOfOpportunities.lean) adds one link: nobody could have refused a burden without a real alternative to it.

**Result** (`minimo_de_oportunidades`).

- **Part of point 3 is already in point 1.** If a member bears a burden only because they accepted it, and it is valid, they had a real alternative.
- **The rest is a new premise.** Where nobody relies on an agreement, a society may meet the other three points and leave its members with no choice.
- **«Each society says what is enough» asks for nothing.** It can set the minimum at zero, and then every society meets it.
- **«The same opportunities for everyone» asks for too much.** It forbids a family to help its own with its own means, which v0.41 accepts.
- **It is not a guarantee of what is vital.** Whoever can use opportunities has an option that pays for it. A society that leaves with nothing somebody who cannot use them may still be just.
- **Origin does not count,** because the point speaks of every member (by definition).

**Reading.** The tension with the family is an old one. Rawls himself wrote that «the family may be a barrier to equal chances between individuals». The release does not solve it. It puts the floor where the study already had a reason for one, in the validity of agreements, and leaves the rest to each society.

**An uncomfortable consequence.** By this definition, a society that abandons an adult who cannot cope is not *unjust*. It is lacking in solidarity. Many will find that too little, and their disagreement has an exact place: they want a fifth point. The study keeps it outside because v0.59 showed that guaranteeing everyone what is vital, protecting, and not forcing are put in a different order by different people, and no theorem decides the order. There is a traditional line behind it, in Miller's words: «we demand justice, but we beg for charity or forgiveness».

## 5. What each society decides

**Model.** [ThresholdAndRespect.lean](../lean/Estudio_v62/ThresholdAndRespect.lean). The threshold is the highest common contribution that a society makes obligatory for its members: for protection, for a minimum, or for a common culture. The voluntary State of v0.59 has threshold zero.

**Result** (`umbral_de_cada_sociedad`).

- **Any threshold is compatible with justice.** For each one there is a just society that demands all of it.
- **Raising it never makes a just society unjust,** if the burdens stay the same.
- **It has limits.** A burden whose only reason is the common good is valid exactly when it falls on a member, does not exceed the threshold, and leaves what is vital. The threshold limits each contribution, not their sum.
- **The four points do not depend on it.** If each society could also choose which points bind it, every society would be just by its own choice, and the word would say nothing.

**Reading.** v0.33 gives no reason to go above zero: being more people does not give authority. v0.59 left the same question open. So a threshold above zero is a choice that a society makes, not something that the definition proves legitimate. The definition only says what that choice may not touch. Failing point 3 is unjust, and that does not by itself allow anybody to use force: what is owed and who may enforce it stay apart, as in the rest of the study.

## 6. Respect between societies

Respect here means not imposing one's own model, also on a society that asks for less, or that does not reach the minimum. It does not forbid criticizing it, taking in whoever leaves, or stopping, within limits, whoever is harming others, inside or outside.

**Result** (`respeto_entre_sociedades`).

- **Respect is point 1 for those outside** (a split into two cases). Saying that every burden has a valid reason, whoever bears it, is the same as saying it of members and of outsiders.
- **It must be said.** If point 1 protected members only, a society just on the inside could charge others for its own model.
- **It depends on nobody's threshold.** What may be imposed on outsiders is the same whatever each society makes obligatory at home. This is so by definition: the fourth reason holds only inside. That respect can always be demanded is a premise of this release, and the result shows that the definition carries it.
- **Whoever harms others may be stopped,** at every threshold.

Two other readings were set aside:

| Reading | What happens |
|---|---|
| Never intervene, whatever the reason | Enough for point 4, but it also forbids stopping an attacker from outside |
| Respect only whoever is just enough | If asking for less is a reason to impose, one of two societies with different thresholds has a licence over the other. If being different is enough, both have it |

(The second row follows closely from how the licences are defined. Its interest is what it shows about the reading.)

**Reading.** Rawls reached a similar place by another road. In *The Law of Peoples*, as Leif Wenar summarizes it, liberal peoples tolerate decent peoples that are not just by liberal standards; peoples observe «the duty of nonintervention (except to address grave violations of human rights)»; and societies that violate those rights may be stopped. The agreement is not a proof: both start from similar convictions. The main risk is also shared. «Stopping a harm» can be an excuse. N5 asks for evidence, necessity, proportion and limits, and the model takes those as given facts: it cannot tell who decides whether they hold.

## 7. Is the society of the study just?

**Model.** [ModelSociety.lean](../lean/Estudio_v62/ModelSociety.lean) translates what the framework of [v0.42](estudio_v42.md) says about burdens and harm: what the shared fund charges each person, and how a victim is paid. The options of each person are not in that framework, so they are added from outside.

**Result** (`sociedad_modelo_y_justicia`). The two pieces that could be translated, what the shared fund charges and how a victim is paid, meet points 1, 2 and 4. They do so because of how v0.39 built them, whatever the rest of the framework says. So, in what could be translated, the society is just if and only if its members can say no. The framework does not settle that: its base society is just with some options and not with others.

| Pillar of v0.42 | What it says about the definition |
|---|---|
| 1. A coherent core, and not forcing without a duty | Supports point 1; not translated into burdens |
| 2. Cooperation without force | Supports point 1; not translated |
| 3. Local decision over a common floor | Does not say |
| 4. Fault apart from repair; moral harm needs acknowledgement | Point 2: the acknowledgement is added by hand |
| 5. Shared fund; outsiders pay nothing; the debt is not forgiven | Points 1, 2 and 4: the two pieces translated |
| 6. Whoever watches is watched | Supports the second half of point 1 (nobody let off); not translated |
| 7. Private ties apart from public posts | Supports point 1; not translated |

**Reading.** The society of v0.42 needed an eighth pillar: that its members have a real alternative. The study had come close several times: exit in [v0.37](estudio_v37.md), an exit within reach in [v0.54](estudio_v54.md), what is vital for debtors in [v0.51](estudio_v51.md). It had never asked for it of the society as a whole.

## 8. Enumerations

`python3 versiones/pruebas_v62.py` rewrites the definition from the prose and checks, case by case:

- 40 lists of options; each point failing alone; 384 societies with the names swapped;
- 18 cases with 7 definitions, 126 verdicts, equal to the Lean table and to the one printed above;
- 960 agreements, all with a real alternative; 2,432 societies that meet point 1 and that link, and not point 3; 2,208 that meet point 3 with unequal opportunities;
- 180 just societies that stay just with a higher threshold, and 384 burdens abroad that ignore it;
- 540 combinations of quota, benefit and options for the two pieces translated from v0.42: all meet points 1, 2 and 4, and 180 also meet point 3.

## 9. What changes in the study

- **One definition of justice,** with the three earlier ones as parts of it: v0.4 gives the impartiality, v0.36 the limit on force, now with its exceptions, and v0.39 the repair. The old modules are not changed.
- **A new premise,** point 3, and a hypothesis, care for whoever cannot decide.
- **A gap found** in the model society of v0.42.
- N1–N5 stay as they are.

## 10. New assumptions

The register from [v0.9](estudio_v09.md#7-registro-de-supuestos) and its additions remain in effect. These rows are added.

| Assumption | Class | When dropped or varied |
|---|---|---|
| A burden needs a valid reason from a closed list | Normative premise: joins N3, N4 and N5 | With an open list, any burden could be justified; with «would accept it in the other's place» instead of the list, the fanatic passes (case 14) |
| Nobody is let off a burden that others in their place bear | Normative premise, from N2 | Without it, the ruler of case 6 is just |
| Harm is repaired and fault acknowledged | Normative premise, from v0.38 and v0.39 | Without it, a society may leave every harm unpaid |
| Every member who can use opportunities has two real options | New normative premise | Without it, a society may leave its members no choice; set freely, it asks for nothing; made equal for all, it forbids private help |
| Nobody can refuse without a real alternative | Descriptive assumption, used only in section 4 | Without it, point 3 and point 1 are unrelated |
| Each society sets the threshold of common contributions | Choice left open by v0.59 | At zero, only voluntary means; applied to the four points, the definition becomes empty |
| Respect is owed whatever the other society's threshold | Normative premise: point 1 for outsiders | See the two readings of section 6 |
| Caring for whoever cannot decide is a valid reason | Hypothesis | Without it, case 12 is unjust |

## 11. What remains open

- **Punishment and desert.** The definition says that harm is repaired. It does not say whether a culprit deserves anything more.
- **Who sets the threshold, and how.** v0.33 gives no reason to go above zero, and majorities have their own problems ([v0.37](estudio_v37.md)).
- **Who judges that a harm is being stopped «within limits»,** above all between societies.
- **How to measure a real alternative** in an actual country: what is vital, and what leaving costs.
- **Where care for whoever cannot decide begins and ends.** The same reason that protects a child has been used to rule over adults.
- **Animals and other beings that feel.** Points 1, 2 and 4 cover them as outsiders or members; what it means to repair a harm to them is not treated.

## 12. Balance

The question was which definition of justice fits the society of the study. One that asks for reasons fits it better than one that looks only at outcomes, only at force, or only at swapped places. Its price is stated: one new premise, a threshold that no theorem sets, and a consequence about solidarity that many will not share.

## Sources

Read on 2026-12-15. «Entry» means that the encyclopedia entry was read and not the original work.

- Ulpian, *Digest* 1.1.10 pr. Latin text: [The Latin Library](https://www.thelatinlibrary.com/justinian/digest1.shtml). Our translation.
- Miller, D. (2026 [2017]). «Justice». *Stanford Encyclopedia of Philosophy*, §§ 1.1–1.3. [Entry](https://plato.stanford.edu/entries/justice/)
- Rawls, J. (1999). *A Theory of Justice*, revised edition, p. 265, on the family. Quoted via Elford, G. (2023). «Equality of Opportunity». *Stanford Encyclopedia of Philosophy*, § 7. [Entry](https://plato.stanford.edu/entries/equal-opportunity/)
- Rawls, J. (1999). *The Law of Peoples*, and the two principles of justice. Via Wenar, L. (2025 [2008]). «John Rawls». *Stanford Encyclopedia of Philosophy*, §§ 4 and 5. [Entry](https://plato.stanford.edu/entries/rawls/)
- Nozick, R. (1974). *Anarchy, State, and Utopia*. Via Mack, E. (2026 [2014]). «Robert Nozick's Political Philosophy». *Stanford Encyclopedia of Philosophy*, § 4. [Entry](https://plato.stanford.edu/entries/nozick-political/)
- Scanlon, T. M. (1998). *What We Owe to Each Other*, p. 153. Quoted via Ashford, E., and Mulgan, T. (2018 [2007]). «Contractualism». *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/contractualism/)
- Pettit, P. (1997). *Republicanism*. Via Lovett, F. (2026 [2006]). «Republicanism». *Stanford Encyclopedia of Philosophy*, § 1. [Entry](https://plato.stanford.edu/entries/republicanism/)
- Hare, R. M. (1963). *Freedom and Reason*, on the fanatic. Via Price, A. (2019 [2014]). «Richard Mervyn Hare». *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/hare/)
