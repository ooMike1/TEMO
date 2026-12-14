# Study v0.58 · When Is a State Needed? Gaps, Reputation, Public Goods, Judges, and the Guardian of Power

There is no general answer, but there is an exact condition. It depends on the goal. If the goal is that nobody gains by harming another, compulsory power is needed exactly where voluntary means leave a gap larger than a society is willing to accept. Closing that gap creates another one: somebody has to control the power that closes it. Five modules prove when each thing happens. They also show that three usual arguments prove less than they seem to: size alone does not make a State necessary, not every public good needs compulsion, and a network of judges that keeps the peace need not become a State. The data do not settle the question either. **15 factual questions: 2 speak for the need, 3 against it, and 10 depend on conditions.** This is the first of three releases on the State. The next ones ask which State would be desirable under different values, and which sizes can be ruled out. [Lean proofs](../lean/Estudio_v58.lean)

The [v0.57](study_v57.md) release is preserved intact.

## 1. The problem

Until now, the front page said that stateless societies work well in small communities and leave gaps in large ones. That sentence joins three questions that had not been separated:

1. **What is needed, and for what.** Nothing is necessary by itself. It is necessary for a goal.
2. **Why size would matter.** It could be because news does not travel, because there are more people to check, or because there are more cases to count. Each reason has a different remedy.
3. **What exactly is needed.** A judge is not yet a compulsory power, and a compulsory power is not yet a State.

This release uses three terms. An **arbiter** decides for those who accept it. A **compulsory power** also reaches whoever has accepted nothing. A **State** adds a monopoly. In Weber's definition, it is "a human community that (successfully) claims the monopoly of the legitimate use of physical force within a given territory" ([Kim 2022](https://plato.stanford.edu/entries/weber/)). The proofs settle when the second is needed. Section 5 asks whether the second leads to the third.

## 2. The gap

**Model.** [GapAndNeededPower.lean](../lean/Estudio_v58/GapAndNeededPower.lean) sets one goal: that nobody gains by harming another. In each case (`Caso`) somebody would gain something. Three things hold them back without any compulsory power: their own morality, what they would lose if others stopped dealing with them, and the victim's limited defense. The sanction still missing is the gap (`hueco`). `poderNecesario` is the largest gap in a society.

**Result.**

- **The condition.** A power covers every case if and only if it reaches the largest gap. None is needed if and only if voluntary restraint exceeds the gain in every case.
- **Size does not raise the power needed.** Joining two societies needs the larger of their two powers, not the sum. Adding people who are already covered, or copies of the same society, changes nothing.
- **Substitution.** Each unit of voluntary restraint saves exactly one unit of compulsory power, until none is needed.
- **Tolerance.** Any society with some gap needs power if it accepts no uncovered case, and does not if it accepts the ones it has.
- **Why size seems to matter.** If a society accepts a fixed *number* of uncovered cases, enough people always exceed it. If it accepts a fixed *share*, size does not change the answer.

[The gap and the needed power](../lean/Estudio_v58/GapAndNeededPower.lean)

**Reading.** "A State is needed" is not a fact that can be read off a society. It combines a fact, which is how large the gaps are, and a value, which is how many uncovered victims are acceptable. Two people may agree on every fact and disagree on the answer. The law filter of [v0.46](estudio_v46.md) asked whether morality and agreement are enough: the gap measures it. The author of the harm may also be another State. In that case, the defense of the victim is what its people can gather without forcing anyone.

Need is not authority. That a power is needed to stop a harm says nothing yet about who may hold it, and [v0.33](estudio_v33.md) proves that a need does not by itself give authority over others. What the gap justifies is stopping the harm, which limited defense (N5) already covers. Compulsory taxes and a ban on rivals need a separate argument, left for the next release.

## 3. Reputation: what fails is the news

**Model.** In [ReputationAndScale.lean](../lean/Estudio_v58/ReputationAndScale.lean), cheating once gains `g`. Later, `n` deals remain, each worth `b`, with partners drawn evenly from `N` people. News reaches at most `r` of them, and whoever has heard refuses to deal.

**Result.**

- **Word of mouth has a ceiling.** With a fixed reach, reputation is enough exactly below some size, and never from `b * n * r` people on.
- **If news travels, there is no ceiling.** If it reaches one person in `c`, the condition `g * c < b * n` works at every size.
- **No future, no reputation.** Without later deals it never works.
- **Groups that answer for their members.** If news reaches at least two people, nested groups in which reputation is enough at every level can cover any population if and only if `g < b * n`.

[Reputation and scale](../lean/Estudio_v58/ReputationAndScale.lean)

**Reading.** The obstacle is not the number of people but what each one can find out. Public ratings and groups that answer for their members attack precisely that obstacle. With ten names to know at each level, ten levels reach ten billion people. What no reputation solves is the last deal, or a gain so large that no future makes up for it. The model assumes that news is true and that refusing to deal costs nothing. [v0.46](estudio_v46.md) shows what happens otherwise: rumors punish the innocent, and everyone prefers that somebody else do the punishing.

## 4. Which public goods need compulsion

**Model.** In [VoluntaryPublicGoods.lean](../lean/Estudio_v58/VoluntaryPublicGoods.lean), `n` people decide whether to contribute `c`. With `x` contributions, the good is worth `V x` to each one. A state is stable (`Estable`) if nobody gains by changing alone.

**Result.**

- **Proportional good, without an agreement.** Each contribution gives everyone a little, less than it costs (`m < c`). The only stable state is that nobody contributes. If `c < m * n`, everyone would be better off if all contributed.
- **Threshold good, without an agreement.** It exists if at least `k` contribute, and it is worth more to each one than it costs (`c < v`). Exactly `k` contributions is stable. If `k ≥ 2`, so is nobody contributing.
- **Pledge with refund and bonus.** A promoter keeps the money only if at least `k` people sign. Otherwise it is returned with a bonus. If `k` contributions are worth more to each one than they cost, and one more does not pay for itself, the only stable state is exactly `k` contributions, and the bonus is never paid. This covers both kinds of good.
- **What remains.** The pledge gathers its minimum and nothing more. If `k < n`, some benefit without paying. If the minimum is worth less to each one than it costs, the good is not provided, and the promoter pays the bonuses.

[Voluntary public goods](../lean/Estudio_v58/VoluntaryPublicGoods.lean)

**Reading.** The classic argument says that nobody pays voluntarily for what benefits everyone. It describes people who decide one by one, with no agreement between them. A pledge changes the situation: when exactly the minimum has signed, every signature is decisive. [Tabarrok 1998](https://doi.org/10.1023/a:1004957109535) proposed the bonus. Even a proportional good can be paid for in this way whenever everyone would gain if all contributed.

The pledge has limits too. Somebody has to organize it, and whoever signs has to pay. The model gives everyone the same value and lets them know it. To have everyone contribute, the minimum has to be everyone, and then a single refusal is enough to lose the good. A rule that binds everyone avoids that refusal. If all value the good alike, it improves each person's life by their own measure. If some do not, they are forced to pay for something they do not want: that is the problem of [v0.46](estudio_v46.md) and of the next release.

## 5. Judges without a State

Locke listed what is missing without a government: an "established, settled, known law", "a known and indifferent judge", and "power to back and support the sentence when right" ([Locke 1689, §§ 124–126](https://www.gutenberg.org/ebooks/7370)). Only the third may require compulsion, and only against whoever does not accept the sentence.

**Model.** [JudgesWithoutState.lean](../lean/Estudio_v58/JudgesWithoutState.lean) has two parts. In the first, each side returns the harm it felt, and what is felt as excessive (`exceso`) is answered with a new blow. In the second, protection agencies settle their disputes through a network that can refuse to deal, with strength `f`. A member gains `ga` by ignoring a ruling and `gc` by selling below the common price. A newcomer gains `ge` by entering against the network's will.

**Result.**

- **A common measure ends revenge.** If both measure exactly, or accept a judge who does, nothing is left to answer after the first return. No force is needed.
- **Without it, revenge grows.** If everyone feels a blow as larger than it was, each one is larger than the last, without limit. The exchange ends if and only if the first excess is let go.
- **Networks.** Keeping the peace always allows closing the market if and only if neither `gc` nor `ge` exceeds `ga`. If one of them does, and it is not negative, some strength keeps the peace with an open market.
- **If arbitration suits each member** (`ga < 0`), peace needs no common force.

[Judges without a State](../lean/Estudio_v58/JudgesWithoutState.lean)

**Reading.** Locke grants that, when people are judges in their own case, "passion and revenge will carry them too far in punishing others" (§ 13). The first part agrees with him about the judge, and shows that an accepted judge is enough.

The second part orders a known dispute. [Cowen 1992](https://doi.org/10.1017/s0266267100003060) argues that if a network of agencies "can implement successful sanctions against outlaws", it "can also implement successful sanctions against potential competitors", and so ends up as a State. [Caplan and Stringham 2003](https://doi.org/10.1023/a:1027393021392), who quote him, answer that arbitration sustains itself and collusion does not. [Cowen and Sutter 2005](https://doi.org/10.1007/s11138-005-5595-1) reply that the network can refuse to arbitrate with newcomers. The theorem shows what the dispute turns on. Even if the sanction is equally strong against everyone, Cowen's conclusion needs another premise: that nobody gains more by undercutting or entering than by ignoring a ruling. That is a fact about each market, not a law. The theorem says what peace requires, not what a strong network will choose to do: if it can close the market, it may. The next section applies to it too.

## 6. The guardian of power

**Model.** In [PowerAndItsGuardian.lean](../lean/Estudio_v58/PowerAndItsGuardian.lean), abusing a power `s` would bring its holder `tienta s`, and recall, courts, press, or exit hold them back by `control`. An arrangement is complete (`Completo`) if every case is covered and the power itself is controlled.

**Result.**

- **The smallest sufficient power is the test.** If temptation does not decrease with power, a complete arrangement exists if and only if the smallest sufficient power can be controlled. Without that assumption the claim fails.
- **Where the healthy band comes from.** The complete arrangements are exactly the band of [v0.53](estudio_v53.md). Its floor is the largest gap. Its ceiling is the largest power that can be controlled.
- **Three situations.** Either no power is needed, or it is needed and can be controlled, or every arrangement leaves something uncovered: a victim, or the ruler.
- **Displacement.** If each unit of power displaces at least one unit of voluntary restraint, a little power does not help. It has to exceed the whole gain, not just the gap.

[Power and its guardian](../lean/Estudio_v58/PowerAndItsGuardian.lean)

**Reading.** Hobbes's question, what happens without "a common Power to keep them all in awe" ([Hobbes 1651, ch. 13](https://www.gutenberg.org/ebooks/3207)), has a twin: what happens with it. It applies to private protectors too. Medieval Iceland kept courts with no executive for over three centuries, and the system broke down when power became concentrated (question 11). In the third situation neither answer works, and there are only three ways out: more voluntary restraint, more control over power, or more tolerance. Whoever defends the State there owes an account of its control. Whoever rejects it owes an account of its victims.

## 7. The evidence register

**How it was made.** On 14 December 2026, published evidence was sought on both sides of each question. This is not a systematic review, and another search could find other studies. Most sources were read only as abstracts, and the source list says which. The verdict is a judgment, not a theorem. It says what the sources suggest about the need for compulsory power.

- **F**, for: without effective compulsory power, the harm grew in the cases studied.
- **A**, against: voluntary means covered it in documented cases, the supposed limit cannot be found, or power itself did the harm.
- **D**, it depends: the sources point both ways, or to a condition that the question leaves open.

### Questions that speak for the need

| No. | Question | What it tests | What the data say | Verdict |
|---|---|---|---|---|
| 1 | Does harm grow when enforcement is withdrawn? | The gap (§ 2) | During the 2020 police strike in Ceará, Brazil, homicides rose by between 110% and 250% ([Aziani 2022](https://doi.org/10.1080/17440572.2022.2098121)). After Oregon laid off 35% of its road troopers, road injuries and deaths increased ([DeAngelo and Hansen 2014](https://doi.org/10.1257/pol.6.2.231)). In the US, each additional officer prevents about 0.1 homicides, but larger forces also make more arrests for minor offenses, with a disproportionate impact on Black Americans ([Chalfin et al. 2022](https://doi.org/10.1257/aeri.20200792)). These societies were already organized around a police force. The data do not show what would happen with other arrangements in place | **F** |
| 2 | Is there more violence where wealth arrives before formal institutions? | The gap (§ 2) | US counties where minerals were discovered before formal institutions were established had more homicides, and the effect persists today ([Couttenier et al. 2017](https://doi.org/10.1093/jeea/jvw011)). In the US South, a culture of honor lasted where institutions were weak, and has been fading as they improved ([Grosjean 2014](https://doi.org/10.1111/jeea.12096)). Another history of the frontier stresses the rules, formal and informal, that its people created to cooperate ([Anderson and Hill 2004](https://doi.org/10.1515/9781503624306)) | **F** |

### Questions that speak against it

| No. | Question | What it tests | What the data say | Verdict |
|---|---|---|---|---|
| 3 | Do strangers need courts to keep their deals? | News (§ 3) | In an online market for illegal drugs, with anonymous sellers and out of reach of the courts, those with better ratings charge more and sell faster ([Przepiorka et al. 2017](https://doi.org/10.1093/esr/jcx072)). There are limits. Ratings can be biased ([Tadelis 2016](https://doi.org/10.1146/annurev-economics-080315-015325)). In post-communist countries, relationships sustain existing deals, but courts help new ones to start ([Johnson et al. 2002](https://doi.org/10.1093/jleo/18.1.221)). And two famous examples were overstated: the Maghribi traders ([Greif 1993](https://ideas.repec.org/a/aea/aecrev/v83y1993i3p525-48.html)) also used the courts ([Edwards and Ogilvie 2012](https://doi.org/10.1111/j.1468-0289.2011.00635.x)), and the medieval law merchant ([Milgrom et al. 1990](https://doi.org/10.1111/j.1468-0343.1990.tb00020.x)) was not a uniform, universal law ([Kadens 2012](https://papers.ssrn.com/sol3/papers.cfm?abstract_id=2043550)) | **A** |
| 4 | Is there a known size beyond which people cannot keep track of each other? | Size (§§ 2–3) | The popular figure of 150 cannot be derived from primate brains: two methods give intervals of 4 to 520 and of 2 to 336 people ([Lindenfors et al. 2021](https://doi.org/10.1098/rsbl.2021.0158)). This removes a number from the argument, not the difficulty | **A** |
| 5 | Does concentrated power itself kill on a large scale? | The ceiling (§ 6) | A classic count puts at nearly 170 million the people killed in massacres and executions between 1900 and 1987 by States, quasi-States, and stateless groups, and finds that what best explains it is how far a regime's power is from democracy ([Rummel 1995](https://doi.org/10.1177/0022002795039001001)). Its method is disputed: its estimates for Yugoslavia are much too high ([Dulić 2004](https://doi.org/10.1177/0022343304040051)). In the civil conflicts of 1989–2004, governments killed relatively few civilians outside a few years of mass killing, rebels tended to be more violent, and autocracies killed more than other governments ([Eck and Hultman 2007](https://doi.org/10.1177/0022343307075124)). Collapse kills too: 35 of 126 internal wars and regime collapses led to genocide or political mass murder ([Harff 2003](https://doi.org/10.1017/s0003055403000522)) | **A** |

### Questions that depend on conditions

| No. | Question | What it tests | What the data say | Verdict |
|---|---|---|---|---|
| 6 | Is there less deadly violence where there is a State? | Floor and ceiling (§ 6) | A review across societies finds a U shape: deadly conflict tends to be high where State authority is absent and also where it is extremely strong ([Cooney 1997](https://doi.org/10.2307/2657307)). Once population size is taken into account, people without a State are neither more nor less violent in war than the rest ([Falk and Hildebolt 2017](https://doi.org/10.1086/694568)). In 21 mobile forager societies, most killings were homicides, a few were feuds, and a minority were war ([Fry and Söderberg 2013](https://doi.org/10.1126/science.1235675)). Deadly violence in bands and tribes was about what our place among mammals predicts, some 2% of deaths, and later changed with political organization ([Gómez et al. 2016](https://doi.org/10.1038/nature19758)). In the ancient Middle East, violence peaked around 4500–3300 BCE, declined until 1500 BCE, and rose again ([Baten et al. 2023](https://doi.org/10.1038/s41562-023-01700-y)); a re-analysis reproduces this, with smaller effects under other models ([Höhener et al. 2026](https://doi.org/10.5281/zenodo.24895181)). In Europe, serious violence fell from the mid-16th to the early 20th century, and most explanations came after the fact ([Eisner 2003](https://doi.org/10.1086/652229)) | **D** |
| 7 | Does life get worse when a State collapses? | The ceiling (§ 6) | In Somalia, 14 of 18 indicators improved after the government collapsed. The author stresses that it had been a predatory State, and that a well-limited government may be better than none. The comparison does not establish the cause ([Leeson 2007](https://doi.org/10.1016/j.jce.2007.10.001)) | **D** |
| 8 | Do people provide public goods voluntarily? | The kind of good (§ 4) | In 27 studies of proportional goods, people contributed more when each contribution returned more and when they could talk ([Zelmer 2003](https://doi.org/10.1023/a:1026277420119)). With thresholds, they also contribute more when the good is worth more in relation to its cost ([Croson and Marks 2000](https://doi.org/10.1023/a:1009918829192)). In a laboratory, refund bonuses raised the share of funded projects from under half to over 60% ([Cason et al. 2021](https://doi.org/10.1016/j.geb.2021.05.006)). A private lightship set up on the Thames in 1731 made a profit and collected its fees without government enforcement, and the public authority crowded out private efforts to build others ([Candela and Geloso 2018](https://doi.org/10.1007/s11127-018-0573-x)). The better-known case of the private English lighthouses is disputed ([Bertrand 2006](https://doi.org/10.1093/cje/bei068)) | **D** |
| 9 | Do people accept an arbiter voluntarily? | The judge (§ 5) | In one experiment, everybody ended up moving to the group that could punish, and the group without sanctions emptied ([Gürerk et al. 2006](https://doi.org/10.1126/science.1123633)). In another, people created institutions with sanctions, but refused those that let some benefit without paying ([Kosfeld et al. 2009](https://doi.org/10.1257/aer.99.4.1335)). Among 1,543 Ugandan farmers, an elected monitor achieved more than one chosen at random ([Baldassarri and Grossman 2011](https://doi.org/10.1073/pnas.1105456108)). Users of shared resources often make credible commitments without an external authority ([Ostrom et al. 1992](https://doi.org/10.2307/1964229)). None of this reaches whoever does not accept | **D** |
| 10 | Does retaliation grow without a judge? | The common measure (§ 5) | Six pairs of people were asked to return exactly the force they had received, and force escalated rapidly in every pair ([Shergill et al. 2003](https://doi.org/10.1126/science.1085327)). In Enga, Papua New Guinea, modern weapons brought some 15 years of devastation, and war deaths fell radically after elders adapted customary institutions ([Wiessner and Pupu 2012](https://doi.org/10.1126/science.1221685)). Blood feuds are tied above all to marriage arrangements, not to every society without courts ([Ericksen and Horton 1992](https://doi.org/10.1177/106939719202600103)). A judge helps. It need not belong to the State | **D** |
| 11 | Can courts work with no executive behind them? | The guardian (§ 6) | Between the 10th and the 13th centuries, Iceland had laws and courts but no executive. Victims, or whoever bought their case, enforced the sentence, and whoever refused to pay could be outlawed. The system lasted over three centuries. It worked while power was dispersed, and its concentration was one of the causes of its collapse, after more than fifty years of civil war. Whether it worked well is disputed ([Friedman 1979](https://doi.org/10.1086/467615)) | **D** |
| 12 | What fills the space a State does not reach? | Networks (§ 5) | Often, another compulsory power. In Los Angeles, a prison gang extorts drug dealers and, in exchange, enforces deals and settles disputes ([Skarbek 2011](https://doi.org/10.1017/s0003055411000335)). In Sicily, with a weak State, the Mafia spread, damaged literacy and public goods in the following decades, and did lasting damage to political competition ([Acemoglu et al. 2020](https://doi.org/10.1093/restud/rdz009)). In eastern Congo, having a settled militia or army unit increased welfare ([Sánchez de la Sierra 2020](https://doi.org/10.1086/703989)), and a military operation that stopped rebels from taxing led them to plunder ([Henn et al. 2025](https://doi.org/10.1093/restud/rdae036)). More State does not always displace it: in Medellín, gangs governed more where the State was closer, mainly where drug profits were highest ([Blattman et al. 2021](https://doi.org/10.3386/w28458)) | **D** |
| 13 | Were the first States born by agreement? | Acceptance (§ 5) | In southern Iraq, governments arose where a river moved away and canals had to be built together, which fits a cooperative origin ([Allen et al. 2023](https://doi.org/10.1257/aer.20201919)). Other data point to cereals, which are easy to seize ([Mayshar et al. 2022](https://doi.org/10.1086/718372)), and to farming and military technology ([Turchin et al. 2022](https://doi.org/10.1126/sciadv.abn3517)). A classic theory holds that only force explains them, where the defeated had nowhere to flee ([Carneiro 1970](https://doi.org/10.1126/science.169.3947.733)). How a State was born does not decide whether it is justified today | **D** |
| 14 | Can people without a State resist other States? | Defense (§ 2) | For two thousand years, highland peoples of Southeast Asia kept away from the States around them by dispersing in rugged terrain ([Scott 2009](https://doi.org/10.12987/9780300156522)). In Carneiro's account, where escape was blocked the defeated ended up subordinated to the victor ([Carneiro 1970](https://doi.org/10.1126/science.169.3947.733)). Among recognized States, conquest virtually ceased after 1945 ([Fazal 2004](https://doi.org/10.1017/s0020818304582048)), but that protects those who already have one | **D** |
| 15 | Does public power weaken voluntary restraint? | Displacement (§ 6) | It can go either way. People from the old Kuba Kingdom, which had courts and police, follow rules less and cheat more than their neighbors ([Lowes et al. 2017](https://doi.org/10.3982/ecta14139)). Where the Habsburg Empire ruled, with a well-respected administration, people today trust courts and police more and find less corruption in them ([Becker et al. 2016](https://doi.org/10.1111/ecoj.12220)) | **D** |

**What the register adds up to.** Voluntary means achieve more than the classic argument grants. Where the State is absent or weak, another compulsory power often takes its place. The most general finding is the U shape of question 6. It fits a floor and a ceiling, as in section 6, but it is an association and does not prove the model.

## 8. Enumerations

`pruebas_v58.py` checks the five models exhaustively within finite bounds, using only the Python standard library. It also checks that the register is consistent with its sources. [Enumerations](pruebas_v58.py)

- **Gap.** Checked `39,711` societies of up to three cases. `2,925` need no power. The other `36,786` need it or not according to how many uncovered cases they accept. In all of them, each unit of restraint saves one unit of power. `21,960` enlarged societies need the same power as the original, and give the same answer when tolerance is a share.
- **Reputation.** The average over `720` sequences of partners matches the formula. Of `600` settings with a fixed reach, `305` are enough up to an exact size, and the rest at none. `4,140` cases in which news reaches one person in `c` are enough at every size tried.
- **Public goods.** Without an agreement, nobody contributing is the only stable profile in all `120` proportional goods, although in `50` of them everyone would gain if all contributed. A pledge provides the good in those `50` and in no other. Of `420` threshold goods, `150` have two stable outcomes. The `2,433` pledges on either kind have only one: `1,023` provide the good without paying any bonus, `693` of them with somebody who benefits without paying, and `1,410` do not provide it. In `402` ties, where the minimum is worth exactly what it costs, both outcomes are stable.
- **Judges.** Of `12,636` exchanges of blows, `8,748` end by letting the first excess go, and none ends later. Of `729` networks, `285` can close the market whenever they keep the peace, `410` can keep the peace with an open market, and `324` need no common force.
- **Guardian.** Of `71,280` combinations of temptation, control, and gap, `11,880` need no power, `29,205` need one that can be controlled, and `30,195` need one that cannot. If temptation may fall with power, `240` exceptions appear. In `1,296` cases, power has to replace the restraint it displaces.
- **Register.** Checked `15` questions (`2` for, `3` against, `10` depend) and `61` sources: `10` read in full or in the relevant part, `48` as abstracts, and `3` through another work. This checks the document, not the truth of the sources.

## 9. What changes in the study

No theorem or file from `v0.4` to `v0.57` changes. The front pages and the syntheses are corrected in three places:

- Societies without a State do not depend on being small. They depend on news that travels, dealings that continue, and gains that are not too large. Being small helps with the first two.
- The case for a State in a large society is not its size. It is the gap that remains, together with how little harm that society accepts.
- The healthy band now has an origin. Its floor is what voluntary means do not cover. Its ceiling is what citizens and watchers can control.

In short:

| For what | Voluntary means are enough when | A gap remains when |
|---|---|---|
| Keeping deals (§ 3) | News travels, and later deals are worth more than cheating once | It is the last deal, or one blow gains more than any future |
| Common goods (§ 4) | A pledge can be offered, and its minimum is worth more to each one than it costs | The minimum is worth less to each one than it costs, or it takes everyone and one refuses |
| Settling disputes (§ 5) | Both sides accept a common measure or judge | One side refuses, and nobody lets the first excess go |
| Stopping violence (§ 2) | Morality, exclusion, and defense exceed the gain | A single author gains more than all of them take away |
| Controlling whoever protects (§ 6) | The smallest sufficient power can be controlled | It cannot |

On the three-zone map ([v0.42](estudio_v42.md)):

- **Objective zone:** the condition for compulsory power to be needed, what it is needed for, and the three situations of section 6.
- **Overlap zone:** that serious harm to others must be stopped, that nobody should judge their own case ([v0.40](estudio_v40.md)), and that the lightest sufficient means is preferable.
- **Subjective zone:** how many uncovered cases to accept in exchange for less power, and how much risk of abuse in exchange for fewer victims.

**What remains open.** How to measure the gaps of a real society before trying to close them. Whether the power that closes them must be a single one. Who pays for it, and whether whoever harms nobody can be made to. Whether what works in a laboratory, a market, or a valley works in a country. The next release will take up the second and the third.

## 10. New assumptions

The register from [v0.9](estudio_v09.md#7-registro-de-supuestos) and the additions from v0.10 to [v0.57](study_v57.md#9-new-assumptions) remain in effect. These rows are added.

| Assumption | Class | Origin | When dropped or varied |
|---|---|---|---|
| The goal is that nobody gains by harming another | Normative premise (the aim of N5), replaceable | [v0.58](../lean/Estudio_v58/GapAndNeededPower.lean) | With another goal, such as a guaranteed minimum, the cases and the gap are different, and so is the answer. [`hueco_y_poder_necesario`](../lean/Estudio_v58/GapAndNeededPower.lean) |
| Gain, morality, exclusion, and defense add up on one scale for each author | Representation | [v0.58](../lean/Estudio_v58/GapAndNeededPower.lean) | It compares what moves one same person, not one person with another. If restraints do not add up, each case keeps its gap, but substitution stops being one for one. |
| The sanction always arrives, and only reaches the guilty | Simplification | [v0.58](../lean/Estudio_v58/GapAndNeededPower.lean) | With uncertain or mistaken sanctions, more power is needed, or it does harm of its own ([v0.46](estudio_v46.md)). |
| Partners drawn evenly, true news, and refusing to deal at no cost | Simplification | [v0.58](../lean/Estudio_v58/ReputationAndScale.lean) | If people mostly deal with those close to them, reputation reaches further. If news is false or refusing is costly, less far. [`reputacion_y_tamano`](../lean/Estudio_v58/ReputationAndScale.lean) |
| Everyone values the good alike and knows the minimum, and whoever signs pays | Simplification | [v0.58](../lean/Estudio_v58/VoluntaryPublicGoods.lean) | With different or unknown values, or if signatures cannot be relied on, the pledge may fail. If the minimum is worth less to each one than it costs, the theorem already shows that it does. [`bienes_publicos_voluntarios`](../lean/Estudio_v58/VoluntaryPublicGoods.lean) |
| A single strength `f` for every sanction of a network | Representation, the one Cowen starts from | [v0.58](../lean/Estudio_v58/JudgesWithoutState.lean) | With a different strength against each one, what matters is whether each gain exceeds its own sanction. [`jueces_sin_estado`](../lean/Estudio_v58/JudgesWithoutState.lean) |
| Temptation does not decrease with power | Descriptive assumption | [v0.58](../lean/Estudio_v58/PowerAndItsGuardian.lean) | If it may decrease, a larger power can be controllable when the smallest is not. [`poder_y_su_guardian`](../lean/Estudio_v58/PowerAndItsGuardian.lean) |

## 11. Interlocutors

| Study result | Interlocutor | Relation |
|---|---|---|
| Power is needed where a gap remains (v0.58) | [Locke 1689, §§ 124–126](https://www.gutenberg.org/ebooks/7370); [Hobbes 1651, chs. 13 and 17](https://www.gutenberg.org/ebooks/3207) | Keeps Locke's three needs and separates them: law and judge can be accepted, and only execution against whoever refuses may need compulsion. Hobbes holds that "Covenants, without the Sword, are but Words". The theorem says when that is so. |
| A compulsory power is not yet a State (v0.58) | Weber, via [Kim 2022](https://plato.stanford.edu/entries/weber/); Nozick, via [Mack 2026](https://plato.stanford.edu/entries/nozick-political/) | Nozick tried to show that a minimal State could arise from protection agencies without violating rights. This release does not judge whether banning rivals is permissible: it only shows when it is not necessary. |
| Keeping the peace and closing the market are separate conditions (v0.58) | [Cowen 1992](https://doi.org/10.1017/s0266267100003060); [Caplan and Stringham 2003](https://doi.org/10.1023/a:1027393021392); [Cowen and Sutter 2005](https://doi.org/10.1007/s11138-005-5595-1) | Each side is right in a different region, and the theorem gives the boundary. |
| The smallest sufficient power is the safest (v0.58) | [Olson 1993](https://doi.org/10.2307/2938736); v0.40, v0.53 | Olson explains why a lasting ruler plunders less than roving bandits. Here temptation is held back by control, not by the ruler's own interest. |
| Nested groups need no maximum size (v0.58) | [Milgrom et al. 1990](https://doi.org/10.1111/j.1468-0343.1990.tb00020.x); [Ostrom et al. 1992](https://doi.org/10.2307/1964229) | The first show how judges can restore reputation with much less information. The second find that users of shared resources can bind themselves. The theorem needs only groups that answer for their members. |

## 12. Balance

Release v0.58 does not prove that the State is needed, nor that it is not. It proves what the answer depends on. **If the goal is that nobody gains by harming another, compulsory power is needed exactly where voluntary means leave more victims than a society accepts. Power beyond the largest gap adds nothing to that goal, and no power is safe unless it can be controlled. Size, public goods, and the need for a judge are not enough as arguments by themselves. Whoever defends a State must show the gap. Whoever rejects it must show how it is covered, or say openly which victims are left without cover.**

## Sources

Each entry ends with how it was read: *full text* (complete or in the relevant part), *abstract*, or *secondary* (read through another work that quotes or describes it).

- Acemoglu, D., De Feo, G., and De Luca, G. D. (2020). "Weak States: Causes and Consequences of the Sicilian Mafia." *The Review of Economic Studies* 87 (2): 537–581. [DOI 10.1093/restud/rdz009](https://doi.org/10.1093/restud/rdz009) [abstract]
- Allen, R. C., Bertazzini, M. C., and Heldring, L. (2023). "The Economic Origins of Government." *American Economic Review* 113 (10): 2507–2545. [DOI 10.1257/aer.20201919](https://doi.org/10.1257/aer.20201919) [abstract]
- Anderson, T. L., and Hill, P. J. (2004). *The Not So Wild, Wild West: Property Rights on the Frontier*. Stanford University Press. [DOI 10.1515/9781503624306](https://doi.org/10.1515/9781503624306). Read through the publisher's summary [secondary]
- Aziani, A. (2022). "What Happens When the Police Go on Strike? Homicides Increase. Evidence from Ceará, Brazil." *Global Crime* 23 (4): 365–391. [DOI 10.1080/17440572.2022.2098121](https://doi.org/10.1080/17440572.2022.2098121) [abstract]
- Baldassarri, D., and Grossman, G. (2011). "Centralized Sanctioning and Legitimate Authority Promote Cooperation in Humans." *PNAS* 108 (27): 11023–11027. [DOI 10.1073/pnas.1105456108](https://doi.org/10.1073/pnas.1105456108) [abstract]
- Baten, J., Benati, G., and Sołtysiak, A. (2023). "Violence Trends in the Ancient Middle East between 12,000 and 400 BCE." *Nature Human Behaviour* 7 (12): 2064–2073. [DOI 10.1038/s41562-023-01700-y](https://doi.org/10.1038/s41562-023-01700-y) [abstract]
- Becker, S. O., Boeckh, K., Hainz, C., and Woessmann, L. (2016). "The Empire Is Dead, Long Live the Empire! Long-Run Persistence of Trust and Corruption in the Bureaucracy." *The Economic Journal* 126 (590): 40–74. [DOI 10.1111/ecoj.12220](https://doi.org/10.1111/ecoj.12220) [abstract]
- Bertrand, E. (2006). "The Coasean Analysis of Lighthouse Financing: Myths and Realities." *Cambridge Journal of Economics* 30 (3): 389–402. [DOI 10.1093/cje/bei068](https://doi.org/10.1093/cje/bei068) [abstract]
- Blattman, C., Duncan, G., Lessing, B., and Tobón, S. (2021). "Gang Rule: Understanding and Countering Criminal Governance." NBER Working Paper 28458. [DOI 10.3386/w28458](https://doi.org/10.3386/w28458) [abstract]
- Candela, R. A., and Geloso, V. J. (2018). "The Lightship in Economics." *Public Choice* 176 (3–4): 479–506. [DOI 10.1007/s11127-018-0573-x](https://doi.org/10.1007/s11127-018-0573-x) [abstract]
- Caplan, B., and Stringham, E. (2003). "Networks, Law, and the Paradox of Cooperation." *The Review of Austrian Economics* 16 (4): 309–326. [DOI 10.1023/a:1027393021392](https://doi.org/10.1023/a:1027393021392). Read in an [open copy](https://mpra.ub.uni-muenchen.de/26086/) [full text]
- Carneiro, R. L. (1970). "A Theory of the Origin of the State." *Science* 169 (3947): 733–738. [DOI 10.1126/science.169.3947.733](https://doi.org/10.1126/science.169.3947.733). Read in an [open copy](https://mason.gmu.edu/~trustici/archive/ORIGIN.pdf) [full text]
- Cason, T. N., Tabarrok, A., and Zubrickas, R. (2021). "Early Refund Bonuses Increase Successful Crowdfunding." *Games and Economic Behavior* 129: 78–95. [DOI 10.1016/j.geb.2021.05.006](https://doi.org/10.1016/j.geb.2021.05.006). Read in a draft [full text]
- Chalfin, A., Hansen, B., Weisburst, E. K., and Williams, M. C. (2022). "Police Force Size and Civilian Race." *American Economic Review: Insights* 4 (2): 139–158. [DOI 10.1257/aeri.20200792](https://doi.org/10.1257/aeri.20200792) [abstract]
- Cooney, M. (1997). "From Warre to Tyranny: Lethal Conflict and the State." *American Sociological Review* 62 (2): 316–338. [DOI 10.2307/2657307](https://doi.org/10.2307/2657307) [abstract]
- Couttenier, M., Grosjean, P., and Sangnier, M. (2017). "The Wild West Is Wild: The Homicide Resource Curse." *Journal of the European Economic Association* 15 (3): 558–585. [DOI 10.1093/jeea/jvw011](https://doi.org/10.1093/jeea/jvw011) [abstract]
- Cowen, T. (1992). "Law as a Public Good: The Economics of Anarchy." *Economics and Philosophy* 8 (2): 249–267. [DOI 10.1017/s0266267100003060](https://doi.org/10.1017/s0266267100003060). Quoted from Caplan and Stringham (2003), which cites p. 259 [secondary]
- Cowen, T., and Sutter, D. (2005). "Conflict, Cooperation and Competition in Anarchy." *The Review of Austrian Economics* 18 (1): 109–115. [DOI 10.1007/s11138-005-5595-1](https://doi.org/10.1007/s11138-005-5595-1) [abstract]
- Croson, R. T. A., and Marks, M. B. (2000). "Step Returns in Threshold Public Goods: A Meta- and Experimental Analysis." *Experimental Economics* 2 (3): 239–259. [DOI 10.1023/a:1009918829192](https://doi.org/10.1023/a:1009918829192) [abstract]
- DeAngelo, G., and Hansen, B. (2014). "Life and Death in the Fast Lane: Police Enforcement and Traffic Fatalities." *American Economic Journal: Economic Policy* 6 (2): 231–257. [DOI 10.1257/pol.6.2.231](https://doi.org/10.1257/pol.6.2.231) [abstract]
- Dulić, T. (2004). "Tito's Slaughterhouse: A Critical Analysis of Rummel's Work on Democide." *Journal of Peace Research* 41 (1): 85–102. [DOI 10.1177/0022343304040051](https://doi.org/10.1177/0022343304040051) [abstract]
- Eck, K., and Hultman, L. (2007). "One-Sided Violence Against Civilians in War." *Journal of Peace Research* 44 (2): 233–246. [DOI 10.1177/0022343307075124](https://doi.org/10.1177/0022343307075124) [abstract]
- Edwards, J., and Ogilvie, S. (2012). "Contract Enforcement, Institutions, and Social Capital: The Maghribi Traders Reappraised." *The Economic History Review* 65 (2): 421–444. [DOI 10.1111/j.1468-0289.2011.00635.x](https://doi.org/10.1111/j.1468-0289.2011.00635.x) [abstract]
- Eisner, M. (2003). "Long-Term Historical Trends in Violent Crime." *Crime and Justice* 30: 83–142. [DOI 10.1086/652229](https://doi.org/10.1086/652229) [abstract]
- Ericksen, K. P., and Horton, H. (1992). "'Blood Feuds': Cross-Cultural Variations in Kin Group Vengeance." *Behavior Science Research* 26 (1–4): 57–85. [DOI 10.1177/106939719202600103](https://doi.org/10.1177/106939719202600103) [abstract]
- Falk, D., and Hildebolt, C. (2017). "Annual War Deaths in Small-Scale versus State Societies Scale with Population Size Rather than Violence." *Current Anthropology* 58 (6): 805–813. [DOI 10.1086/694568](https://doi.org/10.1086/694568) [abstract]
- Fazal, T. M. (2004). "State Death in the International System." *International Organization* 58 (2): 311–344. [DOI 10.1017/s0020818304582048](https://doi.org/10.1017/s0020818304582048) [abstract]
- Friedman, D. (1979). "Private Creation and Enforcement of Law: A Historical Case." *The Journal of Legal Studies* 8 (2): 399–415. [DOI 10.1086/467615](https://doi.org/10.1086/467615). Read in an [open copy](http://www.daviddfriedman.com/Academic/Iceland/Iceland.html) [full text]
- Fry, D. P., and Söderberg, P. (2013). "Lethal Aggression in Mobile Forager Bands and Implications for the Origins of War." *Science* 341 (6143): 270–273. [DOI 10.1126/science.1235675](https://doi.org/10.1126/science.1235675) [abstract]
- Gómez, J. M., Verdú, M., González-Megías, A., and Méndez, M. (2016). "The Phylogenetic Roots of Human Lethal Violence." *Nature* 538 (7624): 233–237. [DOI 10.1038/nature19758](https://doi.org/10.1038/nature19758) [abstract]
- Greif, A. (1993). "Contract Enforceability and Economic Institutions in Early Trade: The Maghribi Traders' Coalition." *American Economic Review* 83 (3): 525–548. [Link](https://ideas.repec.org/a/aea/aecrev/v83y1993i3p525-48.html) [abstract]
- Grosjean, P. (2014). "A History of Violence: The Culture of Honor and Homicide in the US South." *Journal of the European Economic Association* 12 (5): 1285–1316. [DOI 10.1111/jeea.12096](https://doi.org/10.1111/jeea.12096) [abstract]
- Gürerk, Ö., Irlenbusch, B., and Rockenbach, B. (2006). "The Competitive Advantage of Sanctioning Institutions." *Science* 312 (5770): 108–111. [DOI 10.1126/science.1123633](https://doi.org/10.1126/science.1123633) [abstract]
- Harff, B. (2003). "No Lessons Learned from the Holocaust? Assessing Risks of Genocide and Political Mass Murder since 1955." *American Political Science Review* 97 (1): 57–73. [DOI 10.1017/s0003055403000522](https://doi.org/10.1017/s0003055403000522) [abstract]
- Henn, S. J., Mugaruka, C. M., Ortiz, M., Sánchez de la Sierra, R., and Wu, D. Q. (2025). "Monopoly of Taxation Without a Monopoly of Violence: The Weak State's Trade-Offs From Taxation." *The Review of Economic Studies* 92 (2): 1126–1156. [DOI 10.1093/restud/rdae036](https://doi.org/10.1093/restud/rdae036) [abstract]
- Hobbes, T. (1651). *Leviathan*, chs. 13 and 17. Project Gutenberg edition. [Link](https://www.gutenberg.org/ebooks/3207) [full text]
- Höhener, P. S., Kittelberger, S. L., Küng, P., and Weber, J. (2026). "A Comment on 'Violence Trends in the Ancient Middle East between 12,000 and 400 BCE'." Replication report. [DOI 10.5281/zenodo.24895181](https://doi.org/10.5281/zenodo.24895181) [full text]
- Johnson, S., McMillan, J., and Woodruff, C. (2002). "Courts and Relational Contracts." *Journal of Law, Economics, and Organization* 18 (1): 221–277. [DOI 10.1093/jleo/18.1.221](https://doi.org/10.1093/jleo/18.1.221) [abstract]
- Kadens, E. (2012). "The Myth of the Customary Law Merchant." SSRN 2043550. [Link](https://papers.ssrn.com/sol3/papers.cfm?abstract_id=2043550) [abstract]
- Kim, S. H. (2022 [2007]). "Max Weber." *Stanford Encyclopedia of Philosophy*. [Link](https://plato.stanford.edu/entries/weber/) [full text]
- Kosfeld, M., Okada, A., and Riedl, A. (2009). "Institution Formation in Public Goods Games." *American Economic Review* 99 (4): 1335–1355. [DOI 10.1257/aer.99.4.1335](https://doi.org/10.1257/aer.99.4.1335) [abstract]
- Leeson, P. T. (2007). "Better Off Stateless: Somalia Before and After Government Collapse." *Journal of Comparative Economics* 35 (4): 689–710. [DOI 10.1016/j.jce.2007.10.001](https://doi.org/10.1016/j.jce.2007.10.001) [full text]
- Lindenfors, P., Wartel, A., and Lind, J. (2021). "'Dunbar's Number' Deconstructed." *Biology Letters* 17 (5): 20210158. [DOI 10.1098/rsbl.2021.0158](https://doi.org/10.1098/rsbl.2021.0158) [abstract]
- Locke, J. (1689). *Second Treatise of Government*, §§ 13 and 124–126. Project Gutenberg edition. [Link](https://www.gutenberg.org/ebooks/7370) [full text]
- Lowes, S., Nunn, N., Robinson, J. A., and Weigel, J. L. (2017). "The Evolution of Culture and Institutions: Evidence From the Kuba Kingdom." *Econometrica* 85 (4): 1065–1091. [DOI 10.3982/ecta14139](https://doi.org/10.3982/ecta14139) [abstract]
- Mack, E. (2026 [2014]). "Robert Nozick's Political Philosophy." *Stanford Encyclopedia of Philosophy*. [Link](https://plato.stanford.edu/entries/nozick-political/) [full text]
- Mayshar, J., Moav, O., and Pascali, L. (2022). "The Origin of the State: Land Productivity or Appropriability?" *Journal of Political Economy* 130 (4): 1091–1144. [DOI 10.1086/718372](https://doi.org/10.1086/718372) [abstract]
- Milgrom, P. R., North, D. C., and Weingast, B. R. (1990). "The Role of Institutions in the Revival of Trade: The Law Merchant, Private Judges, and the Champagne Fairs." *Economics & Politics* 2 (1): 1–23. [DOI 10.1111/j.1468-0343.1990.tb00020.x](https://doi.org/10.1111/j.1468-0343.1990.tb00020.x) [abstract]
- Olson, M. (1993). "Dictatorship, Democracy, and Development." *American Political Science Review* 87 (3): 567–576. [DOI 10.2307/2938736](https://doi.org/10.2307/2938736) [abstract]
- Ostrom, E., Walker, J., and Gardner, R. (1992). "Covenants with and without a Sword: Self-Governance Is Possible." *American Political Science Review* 86 (2): 404–417. [DOI 10.2307/1964229](https://doi.org/10.2307/1964229) [abstract]
- Przepiorka, W., Norbutas, L., and Corten, R. (2017). "Order without Law: Reputation Promotes Cooperation in a Cryptomarket for Illegal Drugs." *European Sociological Review* 33 (6): 752–764. [DOI 10.1093/esr/jcx072](https://doi.org/10.1093/esr/jcx072) [abstract]
- Rummel, R. J. (1995). "Democracy, Power, Genocide, and Mass Murder." *Journal of Conflict Resolution* 39 (1): 3–26. [DOI 10.1177/0022002795039001001](https://doi.org/10.1177/0022002795039001001) [abstract]
- Sánchez de la Sierra, R. (2020). "On the Origins of the State: Stationary Bandits and Taxation in Eastern Congo." *Journal of Political Economy* 128 (1): 32–74. [DOI 10.1086/703989](https://doi.org/10.1086/703989) [abstract]
- Scott, J. C. (2009). *The Art of Not Being Governed: An Anarchist History of Upland Southeast Asia*. Yale University Press. [DOI 10.12987/9780300156522](https://doi.org/10.12987/9780300156522). Read through the publisher's summary [secondary]
- Shergill, S. S., Bays, P. M., Frith, C. D., and Wolpert, D. M. (2003). "Two Eyes for an Eye: The Neuroscience of Force Escalation." *Science* 301 (5630): 187. [DOI 10.1126/science.1085327](https://doi.org/10.1126/science.1085327) [abstract]
- Skarbek, D. (2011). "Governance and Prison Gangs." *American Political Science Review* 105 (4): 702–716. [DOI 10.1017/s0003055411000335](https://doi.org/10.1017/s0003055411000335) [abstract]
- Tabarrok, A. (1998). "The Private Provision of Public Goods via Dominant Assurance Contracts." *Public Choice* 96 (3–4): 345–362. [DOI 10.1023/a:1004957109535](https://doi.org/10.1023/a:1004957109535) [abstract]
- Tadelis, S. (2016). "Reputation and Feedback Systems in Online Platform Markets." *Annual Review of Economics* 8: 321–340. [DOI 10.1146/annurev-economics-080315-015325](https://doi.org/10.1146/annurev-economics-080315-015325) [abstract]
- Turchin, P., et al. (2022). "Disentangling the Evolutionary Drivers of Social Complexity: A Comprehensive Test of Hypotheses." *Science Advances* 8 (25): eabn3517. [DOI 10.1126/sciadv.abn3517](https://doi.org/10.1126/sciadv.abn3517) [abstract]
- Wiessner, P., and Pupu, N. (2012). "Toward Peace: Foreign Arms and Indigenous Institutions in a Papua New Guinea Society." *Science* 337 (6102): 1651–1654. [DOI 10.1126/science.1221685](https://doi.org/10.1126/science.1221685) [abstract]
- Zelmer, J. (2003). "Linear Public Goods Experiments: A Meta-Analysis." *Experimental Economics* 6 (3): 299–310. [DOI 10.1023/a:1026277420119](https://doi.org/10.1023/a:1026277420119) [abstract]
