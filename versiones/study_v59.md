# Study v0.59 · Which State? Values, Who Pays, Rivals, and How Many Hands

Which State is desirable depends on what a person puts first. Logic cannot choose that, but it can say exactly where the disagreement lies. One State is the best for every value only where forcing people who harm nobody would achieve nothing, or is not needed. Everywhere else, each position has its own answer. There is more agreement on how any State should behave than on which one to have: take first the money that forces nobody, ban ways of acting and not competitors, and keep one law in several hands. Five modules prove it within simple models. **17 factual questions: 8 are answered yes, 3 no, and 6 depend on conditions.** This is the second of three releases on the State. The next one asks which sizes can be ruled out. [Lean proofs](../lean/Estudio_v59.lean)

The [v0.58](study_v58.md) release is preserved intact.

## 1. The problem

[v0.58](study_v58.md) proved when compulsory power is needed. It left four questions open: which State is desirable, who pays for it, whether it may ban its rivals, and whether the power must be a single one.

*Desirable* is a value word, and no theorem can choose a value. A theorem can do three other things: rule out what loses for everyone, say where each value leads, and say which facts would change the answer. This release does those three. The study's own proposals (N1 to N5) are one position among others. Section 7 applies them.

One word needs care. Here, somebody is **forced** when they are made to pay more than they owe plus what the protection is worth to them. Whoever harms nobody and keeps no natural good for themselves owes nothing. That is a reading by advantage. Section 4 compares it with a stricter one, by acceptance.

## 2. What values can settle, and what facts can

**Model.** [ValuesAndFrontier.lean](../lean/Estudio_v59/ValuesAndFrontier.lean) describes each option by what it loses in each thing that matters, and fewer is better. A value (`Valor`) is any way of ranking options that does not go round in circles. It may add things up, put one of them before all the others, or ignore some. Only one more thing is asked of it: never to count it against an option that it is at least as good in everything. An option is ruled out (`Descartada`) if another one is at least as good in everything and better in something.

**Result.**

- **What can be ruled out for everyone.** An option is the single best one for some value that counts everything if and only if it is not ruled out. And nobody needs the ruled-out ones: there is always another that every value finds at least as good.
- **What can be chosen for everyone.** An option is among the best for every value if and only if it is at least as good as each of the others in everything.
- **Adding up is one value among others.** A compromise can be the best for whoever looks at the greatest loss, and for no weighted sum.
- **If something was forgotten.** Counting one more thing never rules out an option that was not ruled out, except to break a tie. It may bring back one that was.

The module then compares three States by three losses. The four numbers are facts about a society, and each one counts people: those left uncovered (`sinCubrir`), those forced to pay so that nobody is (`obligados`), those below a minimum (`bajoMinimo`), and how many more are forced so that nobody is (`obligadosMas`).

| State | Left without protection | Forced to pay | Below a minimum |
|---|---|---|---|
| **Voluntary:** paid for only by those who want to | `sinCubrir` | 0 | `bajoMinimo` |
| **Protector:** it protects everyone | 0 | `obligados` | `bajoMinimo` |
| **Guarantor:** it also guarantees a minimum | 0 | `obligados + obligadosMas` | 0 |

- **When there is nothing to dispute.** One of the three is among the best for every value only in two cases: when voluntary means already leave nobody uncovered or below the minimum, or when nobody has to be forced to avoid it.
- **Step by step.** Every value accepts going from the voluntary State to the protector if and only if nobody has to be forced to pay for it. It accepts going on to the guarantor if and only if nobody else has to be forced.
- **What comes first.** If the four numbers are positive, whatever they are, the order of priorities decides:

| First | Second | Third | State |
|---|---|---|---|
| Not forcing | Either of the other two | The remaining one | Voluntary |
| Protection | Not forcing | Minimum | Protector |
| Protection | Minimum | Not forcing | Guarantor |
| Minimum | Either of the other two | The remaining one | Guarantor |

- **Who is moved by numbers.** Whoever puts some things before others only looks at which numbers are zero, and not at how large the others are. Whoever adds up looks at how large they are.

[Values and frontier](../lean/Estudio_v59/ValuesAndFrontier.lean)

**Reading.** The dispute between a voluntary order, a minimal State, and a welfare State need not be an error of calculation. With the same four numbers, if none of them is zero, each of the three is the only best one for some order of priorities. The State that protects everyone and guarantees nothing else is not the neutral midpoint. Only one of the six orders chooses it: the one that puts protection first and not forcing second.

Each kind of value pays its own price. Whoever puts not forcing first is not moved by how many are left uncovered. Whoever puts a minimum first is not moved by how many are forced. Whoever adds up accepts that enough people on one side outweigh those on the other. [v0.10](estudio_v10.md) found the same dilemma when comparing harms of different severity.

The three losses are numbers of people, and each person counts as one. The model does not compare one person's well-being with another's. It does not say either whether being forced and being left uncovered weigh the same. That is precisely what each value decides. And the list may be incomplete. If something else counts, such as having the same rules everywhere, the fourth result says what happens: what was not ruled out stays, and something that was may come back.

## 3. Paying when nobody knows what it is worth to each one

**Model.** In [PayingWithoutKnowing.lean](../lean/Estudio_v59/PayingWithoutKnowing.lean), common protection is worth `H` to some and `L` to others, and only each one knows which. A rule (`Regla`) asks everyone, and decides who enjoys it and what each one pays. It may be as clever as one likes, and may even pay some people. Four things are wanted from it:

1. whoever says that it is worth little to them still enjoys it;
2. nobody gains by lying;
3. nobody pays more than it is worth to them;
4. the cost is covered.

**Result.**

- **The four do not fit together** if the cost exceeds what everyone would pay at the lowest value. With the first two, each person pays the same whatever they say. With the third, nobody pays more than `L`.
- **Each one is a way out.** Giving up any of them leaves room for a rule with the other three:

| What is given up | What it looks like | Its price |
|---|---|---|
| The first | It exists only if everyone says yes | One refusal is enough to lose it |
| The first | Whoever does not pay is left out | It must be possible to leave them out, and they stay unprotected |
| The second | Each one pays what they say it is worth to them | It rests on whoever tells the truth |
| The third | The same fee for everyone | Some are forced |
| The fourth | Spending only what everyone would pay | Some gaps stay open |

- **Conscience is a source.** Each person who tells the truth even when lying pays raises what can be collected from them from `L` to `H`. Some rule reaches that ceiling.
- **Exemptions.** If whoever objects gives a substitute instead of the fee, nobody gains by lying if and only if the substitute costs them the same as the fee.
- **If the values were known,** a cost could be shared without anyone losing if and only if it does not exceed what it is worth to all of them together.

[Paying without knowing](../lean/Estudio_v59/PayingWithoutKnowing.lean)

**Reading.** The difficulty is not only selfishness. It is that nobody can know who gains. "Everyone gains" may be true and still be impossible to show person by person. [Mailath and Postlewaite 1990](https://doi.org/10.2307/2298018) prove a related result with probabilities: when all must agree and each one's value is private, the chance of approving something worthwhile goes to zero as the number of people grows, under mild conditions. This module is coarser, with only two values, but it names every way out.

The result on exemptions answers an old objection: that respecting whoever objects would invite everyone to stop paying. It would not if the substitute costs the same. Question 4 shows what happens when an exemption is cheap. The substitute need not be useless. It can serve another common purpose that the person does accept.

## 4. How much can be paid for without forcing anyone

**Model.** [SourcesThatForceNobody.lean](../lean/Estudio_v59/SourcesThatForceNobody.lean) adds two things that can be charged without asking anyone what the protection is worth to them: what they owe for the harm they did ([v0.38](estudio_v38.md)), and the value of the natural scarcity that they keep for themselves ([v0.56](study_v56.md)).

**Result.**

- **The ceiling.** A cost can be covered without forcing anyone, while everyone enjoys the protection and lying pays to nobody who would lie, if and only if it does not exceed four sources together:

| Source | Why it forces nobody | Its limit |
|---|---|---|
| Debts for harm | Whoever did the harm owes its repair | The victim comes first. And if protection works, there is little to collect |
| Natural scarcity | Whoever keeps a natural good for themselves shuts out the rest, and compensates them | How much it adds up to is uncertain (question 13), and that it is owed is itself a premise. What is handed to those shut out does not pay for protection |
| The lowest value | Everyone gains at least that | If protection is worth nothing to some, it is zero for them |
| Conscience | It is given freely | It cannot be demanded (question 12) |

- **How many are forced.** With an equal fee, nobody is forced if and only if the fee does not exceed what each one owes plus what the protection is worth to them. Raising the fee never lowers the number of people forced. Adding sources never raises it.
- **Fines dry up.** The sanction that covers every case collects nothing. If some sanction collects something, the one that collects the most leaves some case uncovered.
- **Two readings of "do not subjugate" (N3).** Being charged without having accepted may count as being forced always, or only when the fee exceeds the advantage. Both spare the outsiders of [v0.39](estudio_v39.md). They differ exactly on whoever takes part, gains at least what they pay, and has not accepted.

[Sources that force nobody](../lean/Estudio_v59/SourcesThatForceNobody.lean)

**Reading.** This is the ceiling that section 2 needed. Below it, a State that protects everyone forces nobody, and every value accepts it. Above it, somebody pays more than what they owe plus what they gain, by their own measure. Then a value has to say whether that is acceptable.

A protector that lives on fines has a reason not to prevent everything: it needs victims. Question 5 shows that this is not only a theory. What is owed for harm can help to pay. It cannot be what protection lives on.

The ceiling looks at whoever pays, not at whoever is owed. The first two sources belong to somebody: the victims, and those shut out from the natural good. Spending them on protection instead of handing them over is one more premise (section 11).

## 5. When may a protector ban its rivals

**Model.** In [RivalsAndConduct.lean](../lean/Estudio_v59/RivalsAndConduct.lean), several protectors are active in the same place. Each one covers some cases, and its own way of acting may harm innocent people. The victims are the cases that nobody covers plus the people whom the protectors harm.

**Result.**

- **The exact condition.** Banning a protector lowers the number of victims if and only if it harms more people than it alone protects. Banning a harmless one never lowers it.
- **Conduct, not competition.** Banning only those who harm never leaves more victims than banning every rival. If some rival is harmless, banning them all is ruled out for every value that looks at the victims and at the harmless people banned.
- **What conduct does not settle.** A protector may harm a few people and save more whom nobody else covers. Whether it may go on depends on the value.
- **No privileges by name (N2).** Allowing a single protector by name treats equal conduct equally if and only if nobody else acts as it does.
- **A common judge.** If refusing a common judge causes more victims, accepting it is never worse than refusing it. Banning whoever refuses lowers the number of victims if and only if its own harm plus that of refusing exceeds the cases that only it covers.

[Rivals and conduct](../lean/Estudio_v59/RivalsAndConduct.lean)

**Reading.** Whoever wants fewer victims has an argument for forbidding harm and for demanding a common judge. On that ground, they have none for forbidding competition. The argument has no exceptions by name, so it reaches the State too: if it harmed more people than it alone protects, there would be fewer victims without it.

Nozick and Rothbard argued about this. As [Mack 2026](https://plato.stanford.edu/entries/nozick-political/) tells it, both granted that a minimal State has to use force against competitors that are not outlaws. Rothbard concluded that it violates their rights. Nozick answered that it may suppress risky procedures if it compensates whoever is disadvantaged by that, and that "There is no right the dominant protective association claims uniquely to possess" (p. 109). The theorem sides with each of them in part: there is a reason to act against dangerous conduct, whoever engages in it, and none against a harmless competitor.

Two dangers of competition are left out of the first results: clashes between protectors, and judges who lean toward whoever chooses them (question 6). Both call for a common judge who does not compete with those judged ([v0.40](estudio_v40.md)). Neither calls for banning every rival.

Nor is the ban needed to collect the fee. The rules of section 3 set what each one pays for a common protection, whoever provides it. Monopoly and tax usually come together, but they are two different decisions, and each needs its own argument.

## 6. One law, several hands

**Model.** In [OneLawSeveralHands.lean](../lean/Estudio_v59/OneLawSeveralHands.lean), acting needs `k` of `n` hands. They may be judges, chambers, police forces, or signatures. Some do their job. Others push for acting without cause, and others block everything.

**Result.**

- **The exact condition.** The decision is right, with and without cause, if and only if those that abuse are fewer than `k` and those that do not block are at least `k`.
- **How many failures it withstands.** Some `k` withstands any `t` failures if and only if there are more than `2 * t` hands. One hand withstands none, and neither do two. Three withstand one, if two must agree.
- **Dividing solves what a single power cannot.** In [v0.58](study_v58.md), some gaps were too large for the power that closes them to be controlled. With `2 * t + 1` hands, `t + 1` of which must agree, any gap can be covered with at most `t` units more than needed, and any `t` that rebel stay weaker than the rest. The whole force stays below twice the one that acts. Without any other control, a conspiracy of more than `t` is not contained.
- **One law.** If the hands follow two laws that clash in both directions, what they apply is one of the two if and only if enough hands share it and not enough share the other. Otherwise they apply a third law that nobody holds.
- **The purse.** Those who pay can stop a power by ceasing to pay if and only if its other income does not cover its cost.

[One law, several hands](../lean/Estudio_v59/OneLawSeveralHands.lean)

**Reading.** Hobbes held that power cannot be divided: "Powers divided mutually destroy each other" ([Hobbes 1651, ch. 29](https://www.gutenberg.org/ebooks/3207)). Madison asked for the opposite: "Ambition must be made to counteract ambition" ([Madison 1788, No. 51](https://www.gutenberg.org/ebooks/1404)). The module separates what each one is right about. Two laws do destroy each other. Several hands that follow the same law do not, and they withstand failures that a single hand does not. What must be one is the law, not the body that applies it.

There are two warnings. The hands have to see each case for themselves. If they only know it through what the others tell them, more hands are needed: with messages that may lie, "a single traitor can confound two loyal generals" ([Lamport et al. 1982](https://doi.org/10.1145/357172.357176)). And one written law is not yet one applied law (question 11).

The purse pulls against section 4. Money from natural scarcity forces nobody. But since it is owed, nobody may stop paying it as a protest either. A power that lives on it loses one brake and depends more on the others. Forcing fewer people and controlling power better do not always go together.

## 7. What each value answers

| What comes first | State | Who pays | What would change the answer |
|---|---|---|---|
| Not forcing whoever harms nobody | Voluntary | Whoever wants to | That the four sources cover the cost. Then it chooses the protector |
| Protection, and then not forcing | Protector | The four sources first, and then everyone | That voluntary means leave nobody uncovered. Then the voluntary State is enough. Or that the minimum forces nobody else. Then it chooses the guarantor |
| Protection, and then a minimum | Guarantor | The same, with a higher cost | That nobody is below the minimum without it. Then it chooses the protector |
| A minimum | Guarantor | The same, with a higher cost | That nobody is below the minimum without it. Then its second priority decides |
| Adding up people | It depends on the numbers | The same | How many are forced for each one who stops being uncovered or below the minimum |

Rivals and hands have no column because the answer does not change. For every value that counts the victims and the harmless people banned, banning by conduct is at least as good as banning every rival. For every value that fears an abuse of power, several hands under one law withstand more than one.

### The study's own proposals

N1 to N5 do not give a complete order between protection, not forcing, and a minimum. They settle a part of it:

- **N1** makes protection and the minimum count. It gives a reason to help, not a permission to force ([v0.33](estudio_v33.md), [v0.34](estudio_v34.md)).
- **N2** excludes allowing a single protector by name. It does not exclude rules about conduct.
- **N3** says that adding up to more for the group is not enough to use someone's life for the ends of others. So counting people does not by itself justify forcing anyone. Section 4 gives its two readings.
- **N4** makes valid the fee that each one has accepted.
- **N5** allows stopping whoever harms. It says nothing about charging whoever does not.

N1 to N5 raise no objection to a State that protects everyone up to the ceiling of section 4, if natural scarcity is owed, what is owed may be spent on protection, and N3 is read by advantage. Read by acceptance, what each one has not accepted is also left out, unless they owe it. Beyond that ceiling, making whoever harms nobody pay needs one more premise. Three well-known ones are:

| Premise | In its authors' words | What it has to answer |
|---|---|---|
| Fair play | "when a number of persons conduct any joint enterprise according to rules and thus restrict their liberty, those who have submitted to these restrictions when required have a right to a similar submission from those who have benefited by their submission" ([Hart 1955](https://doi.org/10.2307/2182586), p. 185) | Whether receiving a benefit that one did not ask for is enough to owe something |
| A duty to rescue | "what ultimately legitimizes a state's imposition upon your liberty is not merely the services it provides you, but the benefits it provides others" ([Wellman 1996](https://doi.org/10.1111/j.1088-4963.1996.tb00040.x), p. 213) | Whether a duty to help may be enforced. In this study, practical love is voluntary ([v0.36](estudio_v36.md)) |
| A decision among equals | When a group decides in a way that treats everyone publicly as equals, its members have "a duty of equality to act in accord with the decision" ([Christiano and Sciaraffa 2025](https://plato.stanford.edu/entries/authority/)) | What a majority may not do to whoever voted against |

This release does not choose among them. They stay as alternative hypotheses, because each one is a value. What the theorems add is where the question begins: not with the first coin, but above the ceiling.

## 8. The evidence register

**How it was made.** On 14 December 2026, published evidence was sought on both sides of each question. This is not a systematic review, and another search could find other studies. Most sources were read only as abstracts, and the source list says which. The verdict is a judgment, not a theorem.

- **Y**, yes: the sources found point to yes.
- **N**, no: they point to no.
- **D**, it depends: they point both ways, or to a condition that the question leaves open.

### Questions answered yes

| No. | Question | What it tests | What the data say | Verdict |
|---|---|---|---|---|
| 1 | Do people disagree about what a State should do? | That values differ (§ 2) | In 24 countries surveyed in 2016, the share who think that the government should reduce income differences goes from about 55% in the United States to about 92% in Slovenia. That support changes when people are asked about concrete measures ([Margalit and Raviv 2024](https://doi.org/10.1017/psrm.2023.57)). Faced with identical choices, Americans and Norwegians differ in what they find fair, but not in the importance they give to efficiency ([Almås et al. 2020](https://doi.org/10.1086/705551)). There is also a point of agreement. In experiments where nobody knew their place, groups of students in the United States ([Frohlich et al. 1987](https://doi.org/10.1017/s0007123400004580)) and Poland ([Lissowski et al. 1991](https://doi.org/10.1177/0022002791035001006)) mostly chose the highest average income with a guaranteed floor | **Y** |
| 2 | Do some people put one thing first, whatever the numbers? | Priorities that numbers do not move (§ 2) | Among Palestinians and Israelis, offering material incentives to compromise on what they held sacred increased violent opposition to a compromise ([Ginges et al. 2007](https://doi.org/10.1073/pnas.0701768104)). When 70,000 people in 42 countries were asked about sacrificing one life to save several, how acceptable they found it varied a great deal between countries ([Awad et al. 2020](https://doi.org/10.1073/pnas.1911517117)) | **Y** |
| 3 | Does needing everyone's consent block useful projects? | The first way out (§ 3) | In Provence, irrigation would have paid about the same before the French Revolution as after it. It was not developed because many groups could hold a project up ([Rosenthal 1990](https://doi.org/10.1017/s0022050700037189)). In Los Angeles, a majority of owners can create a district whose fee binds them all, and crime fell there by 6% to 10% ([Brooks 2008](https://doi.org/10.1016/j.jpubeco.2007.07.002)). These are one region and one city | **Y** |
| 4 | Does a cheap exemption attract more people? | The cost of the substitute (§ 3) | In the United States, non-medical exemptions from school vaccines were more than twice as common where the procedure was simpler ([Blank et al. 2013](https://doi.org/10.1377/hlthaff.2013.0239)). Between 1991 and 2004 they grew by 5% a year where they were easy to obtain, and did not change significantly where they were harder ([Omer et al. 2006](https://doi.org/10.1001/jama.296.14.1757)). The data do not say how many of those who used them really objected | **Y** |
| 5 | Does living on fines distort protection? | Fines that need victims (§ 4) | In North Carolina, more traffic tickets were issued in the year after revenue fell, and not fewer after it rose ([Garrett and Wagner 2009](https://doi.org/10.1086/589702)). In Massachusetts, officers were more likely to fine drivers from elsewhere when local finances were tight ([Makowsky and Stratmann 2009](https://doi.org/10.1257/aer.99.1.509)). US cities that get a larger share of their revenue from fees solve fewer violent and property crimes ([Goldstein et al. 2020](https://doi.org/10.1177/1078087418791775)) | **Y** |
| 6 | Do courts lean toward whoever can choose them? | Who judges conduct (§ 5) | English judges were paid for each case, and plaintiffs chose the court. After a law of 1799 took the fees away from most of them, plaintiffs went from winning 69% of the leading cases (1600–1798) to 57% (1800–1872). The last years before the law were already low (54% from 1775), and Parliament and another court set limits ([Klerman 2007](https://lawreview.uchicago.edu/sites/default/files/74_4_Klerman.pdf)) | **Y** |
| 7 | Do armed groups without a common judge make violence worse? | The common judge (§ 5) | Civil wars last longer the more parties have to approve the peace ([Cunningham 2006](https://doi.org/10.1111/j.1540-5907.2006.00221.x)). Between 1982 and 2007, militias linked to a government increased the risk of repression ([Mitchell et al. 2014](https://doi.org/10.1080/03050629.2014.932783)). Between 1981 and 2005, local defense militias went with less State violence against civilians, but with more rebel violence and a more intense conflict ([Clayton and Thomson 2016](https://doi.org/10.1093/isq/sqv011)) | **Y** |
| 8 | Do independent courts and divided government go with fewer abuses? | Several hands (§ 6) | In 71 countries, independent judges and constitutional review go with more freedom ([La Porta et al. 2004](https://doi.org/10.1086/381480)). In US states, a divided government and supreme court judges who are elected, not appointed, go with less corruption ([Alt and Lassen 2008](https://doi.org/10.1111/j.1468-0343.2007.00319.x)). These are associations. They do not prove the cause | **Y** |

### Questions answered no

| No. | Question | What it tests | What the data say | Verdict |
|---|---|---|---|---|
| 9 | Is it enough for a protector to be private for it to do harm? | Conduct, not who does it (§ 5) | A private university in the US increased its patrols, and crime in the adjacent blocks fell by 43% to 73% ([MacDonald et al. 2016](https://doi.org/10.1111/rssa.12142)). In the Los Angeles districts of question 3, it fell too ([Brooks 2008](https://doi.org/10.1016/j.jpubeco.2007.07.002)). In both cases there was a common law above them. Question 7 shows what happens without it | **N** |
| 10 | If the State guaranteed no minimum, would giving make up for it in full? | The guarantor (§ 2) | No source found observes it directly. During the New Deal, giving by six large US churches fell by 30%, but that was only 3% of what the State spent ([Gruber and Hungerman 2007](https://doi.org/10.1016/j.jpubeco.2006.11.004)). A review of earlier studies finds that each additional public dollar goes with 64 cents less in donations in experiments, and with 6 cents more outside them ([de Wit and Bekkers 2017](https://doi.org/10.1093/jopart/muw044)). Neither average reaches one for one. Before that, mutual aid was considerable: around 1920, by one historian's estimate, one in three adult men in the US belonged to a fraternal society ([Shepherd 2024](https://socialwelfare.library.vcu.edu/organizations/reciprocal-aid-fraternalism-and-early-social-welfare-history)) | **N** |
| 11 | Does one written law mean one applied law? | One law (§ 6) | In one US asylum office, some officers granted asylum to no Chinese applicant, and others in as many as 68% of their cases. In Miami, Colombian applicants had a 5% chance with one judge and an 88% chance with another in the same building ([Ramji-Nogales et al. 2007](https://www.stanfordlawreview.org/print/article/feature-refugee-roulette-disparities-in-asylum-adjudication/)) | **N** |

### Questions that depend on conditions

| No. | Question | What it tests | What the data say | Verdict |
|---|---|---|---|---|
| 12 | Do people pay for common protection when nobody checks? | Conscience (§§ 3–4) | In a German church tax that nobody checked, 21% paid at least what they owed and 73% paid nothing ([Dwenger et al. 2016](https://doi.org/10.1257/pol.20150083)). In Denmark, evasion was close to zero on income that others report, and substantial on income that only the taxpayer declares ([Kleven et al. 2011](https://doi.org/10.3982/ecta9113)). But the lifeboat service of the United Kingdom and Ireland received £255.5 million of its £286.7 million in 2025 as gifts and legacies ([Charity Commission 2026](https://register-of-charities.charitycommission.gov.uk/en/charity-search/-/charity-details/209603)) | **D** |
| 13 | Would natural scarcity be enough to pay for protection? | The second source (§ 4) | By several estimates, yes. In 2024, the European Union spent 1.7% of its GDP on public order and safety ([Eurostat 2026a](https://ec.europa.eu/eurostat/statistics-explained/index.php/Government_expenditure_on_public_order_and_safety)) and 1.5% on defense ([Eurostat 2026b](https://ec.europa.eu/eurostat/statistics-explained/index.php/Government_expenditure_on_defence)). Estimates gathered by [Kumhof et al. 2021](https://repec.cepr.org/repec/cpr/ceprdp/DP16652.pdf) put land rent at around 20% of GDP in the United States and, counting capital gains, in Australia. But property taxes bring in only 1.9% of GDP on average in the OECD, and many economists assume that land could not raise enough, which [Gaffney 2009](https://doi.org/10.1108/03068290910947930) disputes. Oil, gas, coal, minerals, and forests are very unevenly spread: in 2021 their rents exceeded the sum of those two figures, 3.2% of GDP, in 80 of 197 countries (own count with [World Bank 2021](https://data.worldbank.org/indicator/NY.GDP.TOTL.RT.ZS) data). And part of the value of land comes from what others build around it, not from nature | **D** |
| 14 | Do people comply more with rules they have chosen? | Acceptance (§§ 4 and 7) | In experiments, the same rule achieves more cooperation when people chose it than when it was imposed ([Dal Bó et al. 2010](https://doi.org/10.1257/aer.100.5.2205)), and a law with mild sanctions is obeyed much better when people impose it on themselves ([Tyran and Feld 2006](https://doi.org/10.1111/j.1467-9442.2006.00444.x)). In a laboratory, letting people say how they would like their taxes to be used raised payment by 16% ([Lamberton et al. 2018](https://doi.org/10.1002/jcpy.1022)). In Indonesian villages, choosing projects by direct vote greatly raised satisfaction and the stated willingness to contribute ([Olken 2010](https://doi.org/10.1017/s0003055410000079)). When the choice was between two very similar organizations, payment did not rise ([Jacquemet et al. 2021](https://doi.org/10.1016/j.irle.2021.106003)). The choice has to be a real one | **D** |
| 15 | Do two signatures stop corruption? | Two hands (§ 6) | In one experiment, requiring two officials increased corruption ([Schickora 2011](https://ideas.repec.org/p/lmu/muenec/12160.html)). In another it reduced it, except when there were well-informed intermediaries ([Fan et al. 2019](https://doi.org/10.1515/bejeap-2019-0059)). Requiring two people on the side of whoever bribes changed nothing in a single round, and reduced bribes when the game was repeated ([Bodenschatz and Irlenbusch 2019](https://doi.org/10.1080/13504851.2018.1456644)) | **D** |
| 16 | Does dividing force prevent coups? | Several hands (§ 6) | Coups fail more often where other security forces counterbalance the army. But attempts are not rarer, and creating a new force raises the odds of an attempt in the following year ([De Bruin 2018](https://doi.org/10.1177/0022002717692652)) | **D** |
| 17 | Does money that does not come from citizens loosen their control? | The purse (§ 6) | Often, in cities. In Brazil, larger transfers raised corruption and lowered the education of candidates for mayor ([Brollo et al. 2013](https://doi.org/10.1257/aer.103.5.1759)), and towns improved their schools with their own taxes but not with grants ([Gadenne 2017](https://doi.org/10.1257/app.20150509)). In Colombia, taxes improved local services more than oil royalties did ([Martínez 2025](https://doi.org/10.1162/rest_a_01324)). In a Congolese city, starting to collect a tax raised political participation by some 5 points ([Weigel 2020](https://doi.org/10.1093/qje/qjaa019)). But in Indonesia, people who were told how the money was spent cared as much about a windfall as about their taxes ([Paler 2013](https://doi.org/10.1017/s0003055413000415)). Between countries it is disputed: one review finds that oil harms governance ([Ross 2015](https://doi.org/10.1146/annurev-polisci-052213-040359)), and a long-run study does not find that resources bring authoritarian rule ([Haber and Menaldo 2011](https://doi.org/10.1017/s0003055410000584)) | **D** |

**What the register adds up to.** It does not say which State is better. It shows that the disagreement of section 2 is real (questions 1 and 2). It shows that the sources of section 4 exist, and that their size is uncertain (12 and 13). And it agrees with section 6 that several hands help when they are independent and answer to one law (7, 8, and 11), while two signatures are a weaker safeguard than they seem (15).

## 9. Enumerations

`pruebas_v59.py` checks the five models exhaustively within finite bounds, using only the Python standard library. It also checks that the register is consistent with its sources. [Enumerations](pruebas_v59.py)

- **Values.** In `417` sets of options and `1,577` rankings that count everything, `765` of `1,349` options are ruled out, and no ranking puts any of them alone in first place. Each of the other `584` is the only best one for some ranking. With two things that matter, `5` options that are not ruled out are found by no weighted sum, and `3` of them are the only best one for whoever looks at the greatest loss. Counting one more thing keeps `3,969` options and brings back `1,255`.
- **Three States.** Of `256` combinations of the four numbers, some State is among the best for every value in `40`. Every value accepts the first step in `64`, and the second in another `64`. In the `81` with all four positive, the six orders of priority always give the same answers. In the `108` with only one at zero, the answer changes just where section 7 says.
- **Paying without knowing.** Of `86,304` rules for one person, `46` meet the first three conditions. In all of them, the person pays the same whatever they say, and at most the lowest value. Giving up any one of the three reaches at least the highest. Of `360` exemptions, lying never pays in the `60` that cost the same as the fee. In `125` groups of three people with known values, every cost up to the sum of those values can be shared.
- **Sources.** In `85,056` rules, the most that can be charged to each person is what they owe plus the lowest value, or plus the highest if they tell the truth anyway. Of `384` equal fees, `100` force nobody. In `39,711` societies, the sanction that covers every case collects nothing. In the `30,572` where some sanction collects something, the one that collects the most leaves a victim. The two readings of N3 differ in `6` of `48` cases.
- **Rivals.** Of `23,400` bans of one protector, `12,754` lower the number of victims, and none of these is among the `7,800` bans of a harmless one. Refusing a common judge never helps in `70,200` cases. Of `23,400` markets, `12,384` have a harmless rival and rule out banning them all. In `1,326`, banning nobody leaves fewer victims than banning by conduct. Of `120` permissions by name, `45` treat equal conduct equally.
- **Hands.** `29,520` decisions match the condition. Of `40` combinations of hands and failures, `16` have a rule that withstands them. `240` divided powers cover their gap and contain as many rebels as planned, and no more. Of `1,800` decisions between two clashing laws, `1,080` apply a third one. None of the `4,600` in which one law only adds to the other does. Of `864` powers, those who pay can stop `360`.
- **Register.** Checked `17` questions (`8` yes, `3` no, `6` depend) and `61` sources: `16` read in full or in the relevant part, `42` as abstracts, and `3` through another work. This checks the document, not the truth of the sources.

## 10. What changes in the study

No theorem from `v0.4` to `v0.58` changes. One link in the [v0.38 study](estudio_v38.md) pointed to a section of v0.20 that does not exist, and it is corrected. The front pages and the syntheses add what each value answers about the State, the ceiling of what can be paid for without forcing anyone, and what any State can be asked for.

In short:

| Question | What holds for every value that counts these losses | What each value decides |
|---|---|---|
| Which State (§ 2) | Each step is acceptable to all if nobody has to be forced to take it | What comes first: not forcing, protection, or a minimum |
| Who pays (§§ 3–4) | Using the four sources first never forces more people | Whether the rest may be charged to whoever harms nobody, and by which premise |
| Rivals (§ 5) | Banning by conduct is at least as good as banning every rival | Whether a protector that harms a few and saves more may go on |
| How many hands (§ 6) | Three hands withstand one failure, and one or two withstand none | How much to spend on safety against failures |

On the three-zone map ([v0.42](estudio_v42.md)):

- **Objective zone:** which State each order of priorities chooses, the ceiling of section 4, when a ban lowers the number of victims, and how many failures several hands withstand.
- **Overlap zone:** what each one gives out of conscience, the fee that each one has accepted, the substitute for whoever objects, and the judge accepted by both sides.
- **Subjective zone:** what comes first, and whether some further premise allows charging whoever harms nobody above the ceiling.

**What remains open.** How many people each State leaves uncovered, forces, or leaves below a minimum: no source found measures the three at once. How much natural scarcity adds up to, and how much of it is really natural. Which of the three further premises holds up best under the method of this study. And which sizes can be ruled out, which is the question of the next release.

## 11. New assumptions

The register from [v0.9](estudio_v09.md#7-registro-de-supuestos) and the additions from v0.10 to [v0.58](study_v58.md#10-new-assumptions) remain in effect. These rows are added.

| Assumption | Class | Origin | When dropped or varied |
|---|---|---|---|
| Three losses count, measured in numbers of people, each counted as one | Representation | [v0.59](../lean/Estudio_v59/ValuesAndFrontier.lean) | If something else counts, what was not ruled out stays and something else may come back. [`valores_y_frontera`](../lean/Estudio_v59/ValuesAndFrontier.lean) |
| No value counts it against an option that it is at least as good in everything | Condition on values | [v0.59](../lean/Estudio_v59/ValuesAndFrontier.lean) | It leaves out whoever prefers that others lose even if nobody gains. If equality counts in itself, it has to be added as one more thing. |
| Somebody is forced if they pay more than they owe plus what it is worth to them | Normative premise, one reading of N3 | [v0.59](../lean/Estudio_v59/SourcesThatForceNobody.lean) | By acceptance, whoever takes part, gains, and has not accepted is forced too. [`fuentes_sin_forzar`](../lean/Estudio_v59/SourcesThatForceNobody.lean) |
| Natural scarcity is owed by whoever keeps it | Normative premise, from [v0.56](study_v56.md) | [v0.59](../lean/Estudio_v59/SourcesThatForceNobody.lean) | Whoever holds that the first to use something owns it without owing anything counts them as forced, and the ceiling loses that source. |
| What is owed for harm ([v0.38](estudio_v38.md)) and for natural scarcity may be spent on protection | Normative premise | [v0.59](../lean/Estudio_v59/SourcesThatForceNobody.lean) | If it is handed entirely to the victims and to those shut out, both sources are empty. The theorem says that whoever pays is not forced, not that whoever is owed agrees. |
| Two possible values, known only to each one, and lying must not pay whatever the others say | Simplification | [v0.59](../lean/Estudio_v59/PayingWithoutKnowing.lean) | If the values are known, the obstacle disappears. If it is enough for lying not to pay on average, other rules are possible, and the module does not study them. [`pagar_sin_saber`](../lean/Estudio_v59/PayingWithoutKnowing.lean) |
| Force is measured by how many people are forced, with an equal fee | Representation | [v0.59](../lean/Estudio_v59/SourcesThatForceNobody.lean) | With unequal fees, charging everything to a few forces fewer people, and each of them more. A value that looks at how much each one is forced may answer otherwise. |
| What each protector covers and harms is known, and does not depend on who else there is | Simplification | [v0.59](../lean/Estudio_v59/RivalsAndConduct.lean) | If harm is only suspected, a ban by conduct may reach a harmless protector. If rivals clash, the victims of the clash have to be added, as the fifth result of section 5 does. [`rivales_y_conducta`](../lean/Estudio_v59/RivalsAndConduct.lean) |
| Whoever a sanction does not deter always pays the fine | Simplification | [v0.59](../lean/Estudio_v59/SourcesThatForceNobody.lean) | If some do not pay, fines collect even less. |
| The victims of a clash are attributed to whoever refuses the judge | Representation | [v0.59](../lean/Estudio_v59/RivalsAndConduct.lean) | It needs a judge who is not a party ([v0.40](estudio_v40.md)). If the judge is one of the rivals, refusing it may be reasonable. |
| The hands see each case for themselves, and those that do their job oppose the ones that rebel | Descriptive assumption | [v0.59](../lean/Estudio_v59/OneLawSeveralHands.lean) | If more than `t` conspire, division does not contain them. If they depend on what the others tell them, more hands are needed. [`una_ley_varias_manos`](../lean/Estudio_v59/OneLawSeveralHands.lean) |

## 12. Interlocutors

| Study result | Interlocutor | Relation |
|---|---|---|
| Whoever puts not forcing first chooses the voluntary State (v0.59) | Nozick, via [Mack 2026](https://plato.stanford.edu/entries/nozick-political/) | For Nozick, rights are not a loss to be kept small but a limit: "The moral side constraints upon what we may do, I claim reflect the fact of our separate existences" (p. 33). Among these three States, both ways of thinking choose the same. They would part ways if forcing one person avoided forcing many. |
| The minimal State and the tax (v0.59) | [Mack 2026](https://plato.stanford.edu/entries/nozick-political/); [van der Vossen and Christmas 2023](https://plato.stanford.edu/entries/libertarianism/) | Whether Nozick's State may charge whoever has not joined is disputed. Mack holds that it "does not impose taxation". The others, that it "can even charge fees to those who do not voluntarily become members" if their rights end up at least as protected. That is why the protector State of section 2 is not given his name. |
| Natural scarcity as a source (v0.59) | Left-libertarians, via [van der Vossen and Christmas 2023](https://plato.stanford.edu/entries/libertarianism/); [Schwerhoff et al. 2020](https://doi.org/10.1111/joes.12340) | The first hold that owners "must pay a tax against the value of the natural resources they own to compensate those who are excluded from it". The second find that land rent is one of the few true scarcity rents, and a good tax base. |
| Above the ceiling, one more premise is needed (v0.59) | Hart, Klosko, and Simmons, via [Dagger and Lefkowitz 2021](https://plato.stanford.edu/entries/political-obligation/); Wellman, via [Peter 2023](https://plato.stanford.edu/entries/legitimacy/) | Simmons distinguishes receiving a benefit from accepting it. Klosko answers that it is enough for the goods to be worth their cost, presumptively beneficial, and fairly shared. The theorem does not decide between them. It says in which cases the dispute matters. |
| Several hands under one law (v0.59) | [Hobbes 1651, ch. 29](https://www.gutenberg.org/ebooks/3207); [Madison 1788, No. 51](https://www.gutenberg.org/ebooks/1404); Pettit, via [Lovett 2026](https://plato.stanford.edu/entries/republicanism/) | It gives Hobbes the single law and Madison the several hands. In the republican tradition, "arbitrariness simply means uncontrolled". Here, what limits a power is also what others can do about it, not its good intentions. |
| How many failures are withstood (v0.59) | [Lamport et al. 1982](https://doi.org/10.1145/357172.357176) | With messages that may lie, more than two thirds must be loyal. Here more than half is enough, because each hand sees the case for itself. |

## 13. Balance

Release v0.59 does not prove which State is the best. It proves why there is no single answer, and where there is one. **Whoever puts not forcing first, protection first, or a minimum first has a State that is the best one for them, and the size of the numbers does not refute them. What they can share is how any State should behave: take first the money that forces nobody, which has an exact ceiling; ban harm and the refusal of a common judge, but not competition; and keep one law in several hands, so that none can act or block alone. Above the ceiling, whoever makes others pay owes them the premise that allows it.**

## Sources

Each entry ends with how it was read: *full text* (complete or in the relevant part), *abstract*, or *secondary* (read through another work that quotes or describes it).

- Almås, I., Cappelen, A. W., and Tungodden, B. (2020). "Cutthroat Capitalism versus Cuddly Socialism: Are Americans More Meritocratic and Efficiency-Seeking than Scandinavians?" *Journal of Political Economy* 128 (5): 1753–1788. [DOI 10.1086/705551](https://doi.org/10.1086/705551) [abstract]
- Alt, J. E., and Lassen, D. D. (2008). "Political and Judicial Checks on Corruption: Evidence from American State Governments." *Economics & Politics* 20 (1): 33–61. [DOI 10.1111/j.1468-0343.2007.00319.x](https://doi.org/10.1111/j.1468-0343.2007.00319.x) [abstract]
- Awad, E., Dsouza, S., Shariff, A., Rahwan, I., and Bonnefon, J.-F. (2020). "Universals and Variations in Moral Decisions Made in 42 Countries by 70,000 Participants." *PNAS* 117 (5): 2332–2337. [DOI 10.1073/pnas.1911517117](https://doi.org/10.1073/pnas.1911517117) [abstract]
- Blank, N. R., Caplan, A. L., and Constable, C. (2013). "Exempting Schoolchildren from Immunizations: States with Few Barriers Had Highest Rates of Nonmedical Exemptions." *Health Affairs* 32 (7): 1282–1290. [DOI 10.1377/hlthaff.2013.0239](https://doi.org/10.1377/hlthaff.2013.0239) [abstract]
- Bodenschatz, A., and Irlenbusch, B. (2019). "Do Two Bribe Less than One? An Experimental Study on the Four-Eyes-Principle." *Applied Economics Letters* 26 (3): 191–195. [DOI 10.1080/13504851.2018.1456644](https://doi.org/10.1080/13504851.2018.1456644) [abstract]
- Brollo, F., Nannicini, T., Perotti, R., and Tabellini, G. (2013). "The Political Resource Curse." *American Economic Review* 103 (5): 1759–1796. [DOI 10.1257/aer.103.5.1759](https://doi.org/10.1257/aer.103.5.1759) [abstract]
- Brooks, L. (2008). "Volunteering to Be Taxed: Business Improvement Districts and the Extra-Governmental Provision of Public Safety." *Journal of Public Economics* 92 (1–2): 388–406. [DOI 10.1016/j.jpubeco.2007.07.002](https://doi.org/10.1016/j.jpubeco.2007.07.002). Read in the [summary of the US Department of Justice](https://www.ojp.gov/ncjrs/virtual-library/abstracts/volunteering-be-taxed-business-improvement-districts-and-extra) [abstract]
- Charity Commission for England and Wales (2026). "The Royal National Lifeboat Institution." Register of charities, no. 209603, financial year ending 31 December 2025. [Link](https://register-of-charities.charitycommission.gov.uk/en/charity-search/-/charity-details/209603) [full text]
- Christiano, T., and Sciaraffa, S. (2025 [2004]). "Authority." *Stanford Encyclopedia of Philosophy*. [Link](https://plato.stanford.edu/entries/authority/) [full text]
- Clayton, G., and Thomson, A. (2016). "Civilianizing Civil Conflict: Civilian Defense Militias and the Logic of Violence in Intrastate Conflict." *International Studies Quarterly* 60 (3): 499–510. [DOI 10.1093/isq/sqv011](https://doi.org/10.1093/isq/sqv011) [abstract]
- Cunningham, D. E. (2006). "Veto Players and Civil War Duration." *American Journal of Political Science* 50 (4): 875–892. [DOI 10.1111/j.1540-5907.2006.00221.x](https://doi.org/10.1111/j.1540-5907.2006.00221.x) [abstract]
- Dagger, R., and Lefkowitz, D. (2021 [2007]). "Political Obligation." *Stanford Encyclopedia of Philosophy*. [Link](https://plato.stanford.edu/entries/political-obligation/) [full text]
- Dal Bó, P., Foster, A., and Putterman, L. (2010). "Institutions and Behavior: Experimental Evidence on the Effects of Democracy." *American Economic Review* 100 (5): 2205–2229. [DOI 10.1257/aer.100.5.2205](https://doi.org/10.1257/aer.100.5.2205) [abstract]
- De Bruin, E. (2018). "Preventing Coups d'état: How Counterbalancing Works." *Journal of Conflict Resolution* 62 (7): 1433–1458. [DOI 10.1177/0022002717692652](https://doi.org/10.1177/0022002717692652) [abstract]
- de Wit, A., and Bekkers, R. (2017). "Government Support and Charitable Donations: A Meta-Analysis of the Crowding-out Hypothesis." *Journal of Public Administration Research and Theory* 27 (2): 301–319. [DOI 10.1093/jopart/muw044](https://doi.org/10.1093/jopart/muw044) [abstract]
- Dwenger, N., Kleven, H., Rasul, I., and Rincke, J. (2016). "Extrinsic and Intrinsic Motivations for Tax Compliance: Evidence from a Field Experiment in Germany." *American Economic Journal: Economic Policy* 8 (3): 203–232. [DOI 10.1257/pol.20150083](https://doi.org/10.1257/pol.20150083). Read in an [open copy](https://discovery.ucl.ac.uk/id/eprint/1504533/) [full text]
- Eurostat (2026a). "Government Expenditure on Public Order and Safety." *Statistics Explained*, data for 2024. [Link](https://ec.europa.eu/eurostat/statistics-explained/index.php/Government_expenditure_on_public_order_and_safety) [full text]
- Eurostat (2026b). "Government Expenditure on Defence." *Statistics Explained*, data for 2024. [Link](https://ec.europa.eu/eurostat/statistics-explained/index.php/Government_expenditure_on_defence) [full text]
- Fan, L., Ying, Z., Yuan, Y., Zhang, X., and Xu, B. (2019). "How Do Intermediaries Affect the Effectiveness of the Four-Eyes-Principle? An Experimental Investigation." *The B.E. Journal of Economic Analysis & Policy* 19 (4): 20190059. [DOI 10.1515/bejeap-2019-0059](https://doi.org/10.1515/bejeap-2019-0059) [abstract]
- Frohlich, N., Oppenheimer, J. A., and Eavey, C. L. (1987). "Laboratory Results on Rawls's Distributive Justice." *British Journal of Political Science* 17 (1): 1–21. [DOI 10.1017/s0007123400004580](https://doi.org/10.1017/s0007123400004580) [abstract]
- Gadenne, L. (2017). "Tax Me, but Spend Wisely? Sources of Public Finance and Government Accountability." *American Economic Journal: Applied Economics* 9 (1): 274–314. [DOI 10.1257/app.20150509](https://doi.org/10.1257/app.20150509) [abstract]
- Gaffney, M. (2009). "The Hidden Taxable Capacity of Land: Enough and to Spare." *International Journal of Social Economics* 36 (4): 328–411. [DOI 10.1108/03068290910947930](https://doi.org/10.1108/03068290910947930) [abstract]
- Garrett, T. A., and Wagner, G. A. (2009). "Red Ink in the Rearview Mirror: Local Fiscal Conditions and the Issuance of Traffic Tickets." *The Journal of Law and Economics* 52 (1): 71–90. [DOI 10.1086/589702](https://doi.org/10.1086/589702) [abstract]
- Ginges, J., Atran, S., Medin, D., and Shikaki, K. (2007). "Sacred Bounds on Rational Resolution of Violent Political Conflict." *PNAS* 104 (18): 7357–7360. [DOI 10.1073/pnas.0701768104](https://doi.org/10.1073/pnas.0701768104) [abstract]
- Goldstein, R., Sances, M. W., and You, H. Y. (2020). "Exploitative Revenues, Law Enforcement, and the Quality of Government Service." *Urban Affairs Review* 56 (1): 5–31. [DOI 10.1177/1078087418791775](https://doi.org/10.1177/1078087418791775) [abstract]
- Gruber, J., and Hungerman, D. M. (2007). "Faith-Based Charity and Crowd-Out during the Great Depression." *Journal of Public Economics* 91 (5–6): 1043–1069. [DOI 10.1016/j.jpubeco.2006.11.004](https://doi.org/10.1016/j.jpubeco.2006.11.004). Read in the abstract of the [working paper](https://ideas.repec.org/p/nbr/nberwo/11332.html) [abstract]
- Haber, S., and Menaldo, V. (2011). "Do Natural Resources Fuel Authoritarianism? A Reappraisal of the Resource Curse." *American Political Science Review* 105 (1): 1–26. [DOI 10.1017/s0003055410000584](https://doi.org/10.1017/s0003055410000584) [abstract]
- Hart, H. L. A. (1955). "Are There Any Natural Rights?" *The Philosophical Review* 64 (2): 175. [DOI 10.2307/2182586](https://doi.org/10.2307/2182586). Quoted from Dagger and Lefkowitz (2021), which cites p. 185 [secondary]
- Hobbes, T. (1651). *Leviathan*, ch. 29. Project Gutenberg edition. [Link](https://www.gutenberg.org/ebooks/3207) [full text]
- Jacquemet, N., Luchini, S., and Malézieux, A. (2021). "Does Voting on Tax Fund Destination Imply a Direct Democracy Effect?" *International Review of Law and Economics* 67: 106003. [DOI 10.1016/j.irle.2021.106003](https://doi.org/10.1016/j.irle.2021.106003) [abstract]
- Klerman, D. (2007). "Jurisdictional Competition and the Evolution of the Common Law." *The University of Chicago Law Review* 74 (4): 1179–1226. [Link](https://lawreview.uchicago.edu/sites/default/files/74_4_Klerman.pdf) [full text]
- Kleven, H. J., Knudsen, M. B., Kreiner, C. T., Pedersen, S., and Saez, E. (2011). "Unwilling or Unable to Cheat? Evidence From a Tax Audit Experiment in Denmark." *Econometrica* 79 (3): 651–692. [DOI 10.3982/ecta9113](https://doi.org/10.3982/ecta9113) [abstract]
- Kumhof, M., Tideman, N., Hudson, M., and Goodhart, C. A. (2021). "Post-Corona Balanced-Budget Super-Stimulus: The Case for Shifting Taxes onto Land." CEPR Discussion Paper 16652. [Link](https://repec.cepr.org/repec/cpr/ceprdp/DP16652.pdf) [full text]
- La Porta, R., López-de-Silanes, F., Pop-Eleches, C., and Shleifer, A. (2004). "Judicial Checks and Balances." *Journal of Political Economy* 112 (2): 445–470. [DOI 10.1086/381480](https://doi.org/10.1086/381480) [abstract]
- Lamberton, C., De Neve, J.-E., and Norton, M. I. (2018). "The Power of Voice in Stimulating Morality: Eliciting Taxpayer Preferences Increases Tax Compliance." *Journal of Consumer Psychology* 28 (2): 310–328. [DOI 10.1002/jcpy.1022](https://doi.org/10.1002/jcpy.1022) [abstract]
- Lamport, L., Shostak, R., and Pease, M. (1982). "The Byzantine Generals Problem." *ACM Transactions on Programming Languages and Systems* 4 (3): 382–401. [DOI 10.1145/357172.357176](https://doi.org/10.1145/357172.357176). Read in an [open copy](https://lamport.azurewebsites.net/pubs/byz.pdf) [abstract]
- Lissowski, G., Tyszka, T., and Okrasa, W. (1991). "Principles of Distributive Justice: Experiments in Poland and America." *Journal of Conflict Resolution* 35 (1): 98–119. [DOI 10.1177/0022002791035001006](https://doi.org/10.1177/0022002791035001006) [abstract]
- Lovett, F. (2026 [2006]). "Republicanism." *Stanford Encyclopedia of Philosophy*. [Link](https://plato.stanford.edu/entries/republicanism/) [full text]
- MacDonald, J. M., Klick, J., and Grunwald, B. (2016). "The Effect of Private Police on Crime: Evidence from a Geographic Regression Discontinuity Design." *Journal of the Royal Statistical Society Series A* 179 (3): 831–846. [DOI 10.1111/rssa.12142](https://doi.org/10.1111/rssa.12142) [abstract]
- Mack, E. (2026 [2014]). "Robert Nozick's Political Philosophy." *Stanford Encyclopedia of Philosophy*. [Link](https://plato.stanford.edu/entries/nozick-political/) [full text]
- Madison, J. (1788). *The Federalist*, No. 51. Project Gutenberg edition. [Link](https://www.gutenberg.org/ebooks/1404) [full text]
- Mailath, G. J., and Postlewaite, A. (1990). "Asymmetric Information Bargaining Problems with Many Agents." *The Review of Economic Studies* 57 (3): 351–367. [DOI 10.2307/2298018](https://doi.org/10.2307/2298018) [abstract]
- Makowsky, M. D., and Stratmann, T. (2009). "Political Economy at Any Speed: What Determines Traffic Citations?" *American Economic Review* 99 (1): 509–527. [DOI 10.1257/aer.99.1.509](https://doi.org/10.1257/aer.99.1.509) [abstract]
- Margalit, Y., and Raviv, S. (2024). "Does Support for Redistribution Mean What We Think It Means?" *Political Science Research and Methods* 12 (4): 870–878. [DOI 10.1017/psrm.2023.57](https://doi.org/10.1017/psrm.2023.57). The shares by country are read off figure SI-1 of its supplement, with data from the International Social Survey Programme [full text]
- Martínez, L. R. (2025). "Natural Resource Rents, Local Taxes, and Government Performance: Evidence from Colombia." *Review of Economics and Statistics* 107 (5): 1460–1469. [DOI 10.1162/rest_a_01324](https://doi.org/10.1162/rest_a_01324) [abstract]
- Mitchell, N. J., Carey, S. C., and Butler, C. K. (2014). "The Impact of Pro-Government Militias on Human Rights Violations." *International Interactions* 40 (5): 812–836. [DOI 10.1080/03050629.2014.932783](https://doi.org/10.1080/03050629.2014.932783) [abstract]
- Olken, B. A. (2010). "Direct Democracy and Local Public Goods: Evidence from a Field Experiment in Indonesia." *American Political Science Review* 104 (2): 243–267. [DOI 10.1017/s0003055410000079](https://doi.org/10.1017/s0003055410000079) [abstract]
- Omer, S. B., et al. (2006). "Nonmedical Exemptions to School Immunization Requirements: Secular Trends and Association of State Policies with Pertussis Incidence." *JAMA* 296 (14): 1757–1763. [DOI 10.1001/jama.296.14.1757](https://doi.org/10.1001/jama.296.14.1757) [abstract]
- Paler, L. (2013). "Keeping the Public Purse: An Experiment in Windfalls, Taxes, and the Incentives to Restrain Government." *American Political Science Review* 107 (4): 706–725. [DOI 10.1017/s0003055413000415](https://doi.org/10.1017/s0003055413000415) [abstract]
- Peter, F. (2023 [2010]). "Political Legitimacy." *Stanford Encyclopedia of Philosophy*. [Link](https://plato.stanford.edu/entries/legitimacy/) [full text]
- Ramji-Nogales, J., Schoenholtz, A. I., and Schrag, P. G. (2007). "Refugee Roulette: Disparities in Asylum Adjudication." *Stanford Law Review* 60 (2): 295. [Link](https://www.stanfordlawreview.org/print/article/feature-refugee-roulette-disparities-in-asylum-adjudication/) [abstract]
- Rosenthal, J.-L. (1990). "The Development of Irrigation in Provence, 1700–1860: The French Revolution and Economic Growth." *The Journal of Economic History* 50 (3): 615–638. [DOI 10.1017/s0022050700037189](https://doi.org/10.1017/s0022050700037189) [abstract]
- Ross, M. L. (2015). "What Have We Learned about the Resource Curse?" *Annual Review of Political Science* 18: 239–259. [DOI 10.1146/annurev-polisci-052213-040359](https://doi.org/10.1146/annurev-polisci-052213-040359) [abstract]
- Schickora, J. T. (2011). "Bringing the Four-Eyes-Principle to the Lab." University of Munich, Discussion Papers in Economics 2011-3. [Link](https://ideas.repec.org/p/lmu/muenec/12160.html) [abstract]
- Schwerhoff, G., Edenhofer, O., and Fleurbaey, M. (2020). "Taxation of Economic Rents." *Journal of Economic Surveys* 34 (2): 398–423. [DOI 10.1111/joes.12340](https://doi.org/10.1111/joes.12340) [abstract]
- Shepherd, S. H. (2024). "Reciprocal Aid: Fraternalism and Early Social Welfare History." VCU Libraries, Social Welfare History Project. The figure comes from D. T. Beito. [Link](https://socialwelfare.library.vcu.edu/organizations/reciprocal-aid-fraternalism-and-early-social-welfare-history) [secondary]
- Tyran, J.-R., and Feld, L. P. (2006). "Achieving Compliance when Legal Sanctions are Non-deterrent." *The Scandinavian Journal of Economics* 108 (1): 135–156. [DOI 10.1111/j.1467-9442.2006.00444.x](https://doi.org/10.1111/j.1467-9442.2006.00444.x) [abstract]
- van der Vossen, B., and Christmas, B. (2023 [2002]). "Libertarianism." *Stanford Encyclopedia of Philosophy*. [Link](https://plato.stanford.edu/entries/libertarianism/) [full text]
- Weigel, J. L. (2020). "The Participation Dividend of Taxation: How Citizens in Congo Engage More with the State When It Tries to Tax Them." *The Quarterly Journal of Economics* 135 (4): 1849–1903. [DOI 10.1093/qje/qjaa019](https://doi.org/10.1093/qje/qjaa019) [abstract]
- Wellman, C. H. (1996). "Liberalism, Samaritanism, and Political Legitimacy." *Philosophy & Public Affairs* 25 (3): 211–237. [DOI 10.1111/j.1088-4963.1996.tb00040.x](https://doi.org/10.1111/j.1088-4963.1996.tb00040.x). Quoted from Peter (2023), which cites p. 213 [secondary]
- World Bank (2021). "Total Natural Resources Rents (% of GDP)." *World Development Indicators*, data for 2021. [Link](https://data.worldbank.org/indicator/NY.GDP.TOTL.RT.ZS). Read through its [data service](https://api.worldbank.org/v2/country/all/indicator/NY.GDP.TOTL.RT.ZS?date=2021&format=json&per_page=400) [full text]
