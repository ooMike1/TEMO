# Study v0.60 · Which Sizes of State Can Be Ruled Out? Aims, Data, Functions, Spending, and Limits

"The best size of the State" has no answer that holds for everyone, unless everything that counts wants the same size. What can be proved is which sizes to rule out, and for whom. Below the lowest size that some aim wants, and above the highest, every aim loses. In between, each value has its own answer. For one aim and one country, the data could leave a single size standing, but only if the sizes right next to it had been tried. And size is at least three things: functions, spending, and laws. Five modules prove it within simple models. **20 factual questions: 5 are answered yes, 5 no, and 10 depend on conditions.** This is the last of three releases on the State. [Lean proofs](../lean/Estudio_v60.lean)

The [v0.59](study_v59.md) release is preserved intact.

## 1. The problem

[v0.58](study_v58.md) proved when compulsory power is needed. [v0.59](study_v59.md) proved which State each order of values leads to. One question was left: which sizes can be ruled out. It is the part of a very common question that logic and data can answer: is there a best size of the State, and can science prove it?

*Size* can mean at least three things:

- the **functions** of a State: what it does;
- its **spending**: how much of people's income it handles;
- its **laws**: how many rules it sets, and what they cost whoever complies.

This release studies each one, and then what happens between them.

*Ruled out for everyone* keeps its meaning from v0.59: there is another option that is at least as good in everything that counts, and better in something. Ruling out in that way needs no choice of values, beyond saying what counts. Choosing among what is left does.

## 2. One aim has a best size. Several have a band

**Model.** In [AimsAndBand.lean](../lean/Estudio_v60/AimsAndBand.lean), each aim has one best size (`UnMejor`). It loses less as the size approaches it, and more as the size goes past it. An aim may be safety, freedom, equality, growth, or simply what each person wants. How fast each one loses does not matter.

**Result.**

- **The band.** A size is the only best one for some value that counts every aim if and only if some aim wants that size or less, and some aim wants that size or more. Below the lowest best size, and above the highest, every size is ruled out for everyone.
- **One point.** A single size is left if and only if all the aims have the same best size.
- **Which aims count comes first.** One more aim never rules out more sizes. And for any size there is an aim that brings it back.
- **Votes.** No majority would change a size if and only if no more than half want a larger one and no more than half want a smaller one. Some size always meets this. To find it, it is enough to ask each person "more or less?".
- **Two measures at once.** With laws and spending together, both things fail. A package may be inside the band of each measure and be ruled out for everyone. And there are three people for whom every package loses against another by at least two votes to one:

| Person | Laws they want | Spending they want |
|---|---|---|
| First | 0 | 0 |
| Second | 2 | 0 |
| Third | 0 | 2 |

Voting on each measure separately, two of the three want 0 laws, and two of the three want 0 spending. But two of the three would rather have 1 and 1 than 0 and 0.

[Aims and band](../lean/Estudio_v60/AimsAndBand.lean)

**Reading.** Whoever says that science proves a single best size has to do one of two things. They may fix one aim, and that is a choice of value. Or they may show that all the aims want the same size, and that is a fact that would have to be proved. No source found here shows it.

This band is not the one of [v0.53](estudio_v53.md). That one gathers the sizes that meet two conditions: enough to cover what is needed, and not so much that nobody can control it. This one gathers the sizes that somebody could prefer after taking every aim into account. A size can be in one and not in the other.

A vote answers another question. The band depends only on the two extremes, and the vote depends on how many are on each side. A vote gives a size where science does not, but it does not prove that it is the best one. And when two measures are voted on at once, the result may depend on the order of the votes. The example uses whole steps. If the steps are coarse compared with the distance between what people want, most groups of three do have a package that withstands every vote (section 9).

## 3. What the data can rule out

**Model.** [WhatDataCanRuleOut.lean](../lean/Estudio_v60/WhatDataCanRuleOut.lean) keeps a single aim, such as growth. Each observation is a size that was tried and the result it gave, with an error of at most `e`. The curve does not fall before its best size, nor rise after it (`MejorEn`).

**Result.**

- **The exact condition.** The data rule out a size as the best one if and only if they show a fall on the way to it, or a rise after it, larger than two errors.
- **A band again.** What is left standing has no holes. If a single size is left, the next one was tried, and so was the previous one, unless it is zero. Three sizes in a row are enough if the middle one does better than the other two by more than two errors.
- **With any shape, nothing.** If the curve may have any shape, the data rule out no size that has not been tried.
- **Comparing countries.** For any size and any error, there are two countries that have exactly that same best size, and one exact observation in each of them rules it out. It is enough that one of them does better for another reason.

[What data can rule out](../lean/Estudio_v60/WhatDataCanRuleOut.lean)

**Reading.** Proving the best size for one aim is not impossible. It needs five things at once:

| What is needed | What happens without it |
|---|---|
| One stated aim | There is a band, and not a point (§ 2) |
| A curve with a single best size | No untried size can be ruled out |
| The same country, or others that differ only in size | The comparison may rule out the right size |
| Having tried the sizes right next to it | More than one size is left |
| Differences larger than two errors | Nothing is ruled out |

A State would have to try three neighboring sizes while everything else stays the same. No source found here describes such a trial for a whole State. Comparisons between countries avoid that difficulty and fall into another one: countries differ in much more than size. Two reviews find that large States go with slower growth in rich countries, and both warn that this does not prove the cause (question 11). Published estimates of the best spending for growth go from 10% to 37% of GDP, and for Turkey alone, from 16% to 25% (question 7). That does not show that all of them are wrong. It shows that these data do not leave a single point.

Trying small changes that can be undone, and measuring them, is the way to narrow the band ([v0.51](estudio_v51.md)).

## 4. How many functions

**Model.** In [HowManyFunctions.lean](../lean/Estudio_v60/HowManyFunctions.lean), a State is described by which of `n` possible functions it carries out. Each function relieves some people who would otherwise be left uncovered (`alivia`), and forces some people who harm nobody to pay for it (`carga`). A number of functions is ruled out when every State with that number is.

**Result.**

- **Only the two ends.** If the functions do not depend on one another, a number is ruled out if and only if it leaves out some function that relieves somebody and forces nobody, or makes room for one that forces somebody and relieves nobody. No number in between is.
- **Which ones, not how many.** A State that carries out one function and leaves out a better one is ruled out by another with the same number of functions.
- **The burden is different.** If size is measured by how many people are forced to pay, a middle size can be ruled out while a smaller and a larger one are not. Say that one function relieves 1 person and forces 3, and another relieves 2 and forces 1. Forcing 3 is ruled out: forcing only 1 relieves more people. Forcing 1 or 4 is not.
- **If functions depend on one another, anything is possible.** If two functions relieve people only when both are carried out, having one is ruled out, and having none or both is not. And for any set of numbers there is a society in which exactly those are not ruled out.

[How many functions](../lean/Estudio_v60/HowManyFunctions.lean)

**Reading.** Between the two ends, "how many functions should a State have?" has no answer that holds for everyone. "Which functions?" has part of one:

1. Carry out the ones that relieve somebody and force nobody.
2. Drop the ones that force somebody and relieve nobody.
3. Replace each of the others with a better one, if there is one.

These three steps need no agreement about size. Beyond them, each value decides where to stop.

The last result warns both sides. A reform left half done may be worse than no reform, and worse than the complete one. So the first result cannot be used without checking that the functions do not depend on one another, and they sometimes do (question 14).

## 5. Spending: how many people, and what is paid for together

**Model.** [PopulationAndPackages.lean](../lean/Estudio_v60/PopulationAndPackages.lean) compares societies with different numbers of people, and functions paid for one by one or all together.

**Result.**

- **The largest gap, or the sum.** Several copies of a society need the same power as one of them to cover every case ([v0.58](study_v58.md)), but they need as many times the money to bring everybody up to a minimum. A threat that holds back one person holds back the rest too. Money given to one person is not left for the next.
- **No percentage fits every population.** If a service has some fixed cost, a share of income that is exactly enough for one population is too little for every smaller one, and more than enough for every larger one. Without a fixed cost, the same share is enough for all or for none.
- **Packages force fewer.** Whoever is forced by a single fee for several functions, equal to the sum of the separate fees, would be forced by at least one of them. And the largest equal fee that forces nobody is at least as large for the whole as for its functions one by one. The two are equal if and only if one same person is, for every function, among those who value it least.
- **The other side.** With no alternative, everybody accepts any fee up to the lowest value of the whole. That leaves at least as much room for waste as the functions one by one ([v0.54](estudio_v54.md)).

[Population and packages](../lean/Estudio_v60/PopulationAndPackages.lean)

**Reading.** A State that protects and a State that guarantees grow in different ways. "Spending should be such a percentage of income" cannot be the exact floor of two countries of different size if there are fixed costs, even if everything else is the same.

The result on packages raises one of the sources of v0.59: what everyone gains at least. It is an argument for paying for several functions together that does not come from wanting more State. People value different things, and in the whole those differences partly cancel out. But the same advantage can hide a function that is worth nothing to anybody. So sections 4 and 5 suggest one way to proceed: **decide function by function, pay for the whole, and publish what each part costs.**

## 6. Limits on size, and ways out of them

**Model.** In [LimitsAndWaysOut.lean](../lean/Estudio_v60/LimitsAndWaysOut.lean), the same function can be carried out in several ways: with public money, by ordering others to do it, with debt, or through a body outside the budget. Each way shows in a different measure of size, with at least one unit for each function. A limit (`Topes`) caps some of the measures.

**Result.**

- **A limit works only if it leaves no way out.** Limits put a ceiling on how many functions fit if and only if no measure is left without a cap. Otherwise, as many as one likes fit through the open measure, with nothing in the others.
- **Moving is not shrinking.** If each function is already carried out in the way that costs people least, no change of way lowers what the same functions cost them. It raises it if some function becomes more expensive. A single cap does limit them: one on what they cost people in all, whoever pays.
- **There is no single size.** Any combination of amounts in the measures belongs to some State. So one State may be the largest in one measure and the smallest in another.
- **Money and laws.** With spending of at most `g`, and the laws inside the healthy band of v0.53, whose ceiling is `K`, at most `g + K` functions fit.

[Limits and ways out](../lean/Estudio_v60/LimitsAndWaysOut.lean)

**Reading.** "Spending went down" and "the State went down" are two different claims. If a public service becomes an insurance that everyone is ordered to buy, it leaves the budget, and people still pay for it. Question 3 gathers moves of this kind.

Whoever wants a limit on size has two ways that do not leave a door open: to cap every measure at once, or to cap the total cost for people, whoever pays. The second needs somebody to measure that cost, and the British attempt of question 10 left out a large part of it.

## 7. What can be ruled out, and for whom

Each measure of size has its own limits, and they come from different places:

| Measure | What sets the floor | What sets the ceiling |
|---|---|---|
| Functions | The ones that relieve somebody and force nobody (§ 4) | The ones that relieve somebody (§ 4) |
| Spending | What the chosen functions cost. If one of them is a guaranteed minimum, it grows with the population (§ 5) | For whoever puts not forcing first, the four sources of [v0.59](study_v59.md). For the rest, each value sets its own |
| Laws | What basic safeguards need ([v0.53](estudio_v53.md)) | What people can check, by themselves ([v0.46](estudio_v46.md)) or through independent bodies ([v0.57](study_v57.md)) |

The three need not agree. A State may respect one and go beyond another, and a cap on one does not limit the rest (§ 6). Put together, this is what can be ruled out:

| What is ruled out | For whom | Where it is proved | What has to be known |
|---|---|---|---|
| A size below the lowest that some aim wants, or above the highest | Everyone who counts those aims | § 2 | The best size of each aim |
| Leaving out a function that relieves somebody and forces nobody | Everyone | § 4 | That it does not depend on the others |
| Keeping one that forces somebody and relieves nobody | Everyone | § 4 | The same |
| One function instead of a better one | Everyone | § 4 | What each one relieves and forces |
| One same percentage as the exact floor of two populations | Everyone | § 5 | That there is some fixed cost |
| A size that the data refute | Whoever has that aim | § 3 | That the five conditions are met |
| A power below the largest gap | Whoever wants every case covered | [v0.58](study_v58.md) | The largest gap |
| A power larger than can be controlled | Whoever wants power itself to be held back | [v0.58](study_v58.md) | How much the others can hold back |
| More laws than people can check by themselves | Whoever wants them to be able to | [v0.46](estudio_v46.md), [v0.57](study_v57.md) | How many that is, and whether independent bodies check them |
| Charging whoever harms nobody above the four sources | Whoever puts not forcing first | [v0.59](study_v59.md) | How much the four sources add up to |

The first five rows need no choice of values beyond saying what counts. The other five start from one particular aim.

### The study's own proposals

N1 to N5 do not fix a size either. They do say something about each function:

- **N1** gives a reason to carry out a function that relieves somebody. It does not say how many people may be forced for it.
- **N2** leaves no room for choosing functions by the name of those who benefit.
- **N3** says that adding up those who are relieved is not enough to justify forcing somebody ([v0.59](study_v59.md#7-what-each-value-answers)).
- **N4** makes valid what each one has accepted. A function that everyone accepts paying for forces nobody.
- **N5** allows stopping whoever harms. The function of protecting comes from here. Who pays for it does not.

So each function that forces somebody needs its own justification. It is not enough to justify "the State" as a whole, and it is not enough to reject it as a whole either.

### The original question

Is there a best size of the State that science can prove? With what this release proves:

- **For everyone, no,** unless all the aims want the same size.
- **For one aim in one country, it could be,** if the five conditions of section 3 were met. No source found here meets them for a whole State.
- **What can be proved is what to rule out,** and which of two lists of functions is better with the same number of them.

## 8. The evidence register

**How it was made.** On 14 December 2026, published evidence was sought on both sides of each question. This is not a systematic review, and another search could find other studies. Most sources were read only as abstracts, and the source list says which. The verdict is a judgment, not a theorem. The size of the State is usually measured by its spending, as a share of GDP. Where a source measures something else, the row says so.

- **Y**, yes: the sources found point to yes.
- **N**, no: they point to no.
- **D**, it depends: they point both ways, or to a condition that the question leaves open.

### Questions answered yes

| No. | Question | What it tests | What the data say | Verdict |
|---|---|---|---|---|
| 1 | Does it matter what the money is spent on, and not only how much? | Which functions, not how many (§ 4) | In OECD countries, moving spending toward infrastructure and education goes with higher output in the long run ([Gemmell et al. 2016](https://doi.org/10.1111/obes.12121)). In 83 countries between 1970 and 2011, moving it toward education, from health and social protection, went with more growth ([Acosta-Ormaechea and Morozumi 2017](https://doi.org/10.1111/ecin.12382)). In 43 developing countries, a larger share of investment went with less growth: "seemingly productive expenditures, when used in excess, could become unproductive" ([Devarajan et al. 1996](https://doi.org/10.1016/s0304-3932%2896%2990039-2)). They do not agree on which spending is best, and they look only at output | **Y** |
| 2 | Does a country's rank by size depend on how size is measured? | There is no single size (§ 6) | Counting private social spending and the effect of taxes changes the ranking and makes countries more alike. Measured in that way, social spending in 2007 was between 22% and 28% of GDP in countries as different as Denmark, Japan, and the United States ([Adema et al. 2011](https://doi.org/10.1787/5kg2d2d4pbf0-en)). And one explanation of why several countries with high taxes grow well is that they make up for them with market-friendly policies in other areas ([Bergh and Henrekson 2011](https://doi.org/10.1111/j.1467-6419.2011.00697.x)) | **Y** |
| 3 | When a limit covers one measure, does part of what it limits move to another? | Ways out (§ 6) | In the United States, limits on local taxes and spending "have led to a massive amount of off-budget spending and borrowing" ([Bennett and DiLorenzo 1982](https://doi.org/10.1007/bf00118791)). Rules on spending are followed by more tax breaks, and rules on revenue are not ([Arezki et al. 2026](https://ideas.repec.org/p/ces/ceswps/_12741.html)). In Europe, accounting tricks were more likely when the rules on deficits became more binding ([Koen and van den Noord 2005](https://doi.org/10.1787/237714513517)), and they came with elections and with budgets that are hard to read ([Alt et al. 2014](https://doi.org/10.1017/s0007123414000064)). In Swiss cantons, limits on debt reduce deficits, but part escapes to accounts that the rule does not cover ([Burret and Feld 2018](https://doi.org/10.1016/j.ejpoleco.2017.06.002)). An earlier version of that study had found little escape ([Burret and Feld 2016](https://ideas.repec.org/p/ces/ceswps/_6063.html)) | **Y** |
| 4 | Has the volume of law grown in recent decades? | The laws as a measure (§ 6) | In 2018, the federal laws of the United States and of Germany were more than 1.5 times as long as in 1994. It is not inevitable: between 2005 and 2011, Germany cut the number of its federal laws on purpose ([Katz et al. 2020](https://doi.org/10.1038/s41598-020-73623-x)). In OECD countries, the average number of policy measures grew fourfold on the environment and doubled in social matters between the 1980s and the 2010s, by a count quoted in [Fernández-i-Marín et al. 2024](https://doi.org/10.1017/s0003055423001090) | **Y** |
| 5 | Do complicated procedures leave people without what they are entitled to? | The ceiling on laws (§ 7) | Among 35,050 US taxpayers who had not claimed a benefit, simpler letters led to substantially more claims ([Bhargava and Manoli 2015](https://doi.org/10.1257/aer.20121493)). Of 30,000 older people who were probably entitled to food aid, 6% enrolled by themselves, 11% if they were informed, and 18% if they were also helped ([Finkelstein and Notowidigdo 2019](https://doi.org/10.1093/qje/qjz013)). When the offices that helped with applications closed, the number of people receiving disability benefits in the area fell by 16% ([Deshpande and Li 2019](https://doi.org/10.1257/pol.20180076)). All three come from the United States | **Y** |

### Questions answered no

| No. | Question | What it tests | What the data say | Verdict |
|---|---|---|---|---|
| 6 | Do the most developed countries spend similar shares of their income through the State? | A band, and not a point (§§ 2–3) | In 2024, in the 33 countries and territories with data and a human development index of 0.9 or more, public spending went from 21% of GDP in the United Arab Emirates to 58% in Finland. Among the ten with the highest index, it went from 23% in Hong Kong and 32% in Switzerland to 55% in Belgium (own count, with data from [IMF 2025](https://ourworldindata.org/grapher/historical-gov-spending-gdp) and [UNDP 2026](https://ourworldindata.org/grapher/human-development-index)). In a few countries, such as Ireland, GDP is a misleading measure of income ([Honohan 2021](https://ideas.repec.org/p/cbi/ecolet/1-el-21.html)) | **N** |
| 7 | Do studies agree on the spending that is best for growth? | What the data leave standing (§ 3) | One review gathers estimates that go from 10% of GDP for Nigeria to 37% for 27 OECD countries. For Turkey alone, they go from 16% to 25%. For developed countries together, one of them gives 18% ([Coayla 2021](https://ageconsearch.umn.edu/record/334655), [Asimakopoulos and Karavias 2016](https://doi.org/10.1016/j.econlet.2015.12.010)). For France between 1896 and 2008, another study finds about 30%, and concludes that each country has its own ([Facchini and Melki 2013](https://doi.org/10.1016/j.ejpoleco.2013.03.002)). An earlier one went from 14% for the average OECD country to 33% in South America ([Karras 1996](https://doi.org/10.1111/j.1465-7295.1996.tb01372.x)). Not all of them measure size in the same way | **N** |
| 8 | Do States that spend similar amounts obtain similar results? | Comparing countries (§ 3) | Among 23 industrialized countries there are significant differences in what the public sector achieves with what it spends ([Afonso et al. 2005](https://doi.org/10.1007/s11127-005-7165-2)). In 19 OECD countries between 1980 and 2000, the quality of governance explains efficiency better than the social and economic environment or luck ([Adam et al. 2011](https://doi.org/10.1007/s11127-009-9588-7)) | **N** |
| 9 | Among highly developed countries, is there less freedom where the State spends more? | Two aims that need not be opposed (§ 2) | There is no sign of it in this measure. In 2024, 18 of the 33 countries in question 6 scored 95 or more out of 100 in political rights and civil liberties. Their spending went from 22% of GDP in Ireland and 32% in Switzerland to 58% in Finland, which had the highest score. The four below 50 points spent between 21% and 30% (own count, with data from Freedom House 2026 on [rights](https://ourworldindata.org/grapher/political-rights-score-fh) and [liberties](https://ourworldindata.org/grapher/civil-liberties-score-fh)). This does not prove that spending brings freedom. And the measure leaves out how much people are made to pay. With economic freedom it is different: few societies have had much political freedom without a good deal of economic freedom ([Lawson and Clark 2010](https://doi.org/10.1016/j.jebo.2010.03.006)) | **N** |
| 10 | Do limits on the cost of rules count all of that cost? | Measuring the total (§ 6) | The United Kingdom set out to cut the cost of rules to business by £10 billion. In 2016, its auditors found £8.3 billion of new costs outside the count, and £0.9 billion of savings inside it. They concluded that its scope was "open to manipulation" ([National Audit Office 2016](https://www.nao.org.uk/wp-content/uploads/2016/06/The-Business-Impact-Target-cutting-the-cost-of-regulation-summary.pdf)). A review of countries that remove rules to make room for new ones finds "many methodological and implementation issues that need to be resolved" first ([Trnka and Thuerer 2019](https://doi.org/10.1787/67d71764-en)) | **N** |

### Questions that depend on conditions

| No. | Question | What it tests | What the data say | Verdict |
|---|---|---|---|---|
| 11 | Does a larger State go with slower growth? | One aim and its curve (§ 3) | In rich countries, yes: ten more points of GDP in taxes or spending go with a yearly growth rate lower by 0.5% to 1%. The authors warn against reading it as a cause ([Bergh and Henrekson 2011](https://doi.org/10.1111/j.1467-6419.2011.00697.x)). A synthesis of 87 studies finds it mainly in developed countries and not in less developed ones, and warns that size may not be the cause there either ([Awaworyi Churchill et al. 2017](https://doi.org/10.1111/1475-4932.12307)) | **D** |
| 12 | Are people more satisfied with their lives where the State is larger? | Another aim and its curve (§§ 2–3) | More, in industrial democracies between 1981 and 2007 ([Flavin et al. 2014](https://doi.org/10.1093/sf/sou010)). Less where public consumption is higher, in 74 countries ([Bjørnskov et al. 2007](https://doi.org/10.1007/s11127-006-9081-5)). More up to a point and less beyond it, in twelve countries of the European Union ([Hessami 2010](https://doi.org/10.1111/j.1467-6435.2010.00478.x)). In 127 nations, the relation with size "fully depends on quality" ([Ott 2010](https://doi.org/10.1007/s10902-009-9144-7)). And satisfaction is more closely linked to several measures of the quality of government than to income ([Helliwell and Huang 2008](https://doi.org/10.1017/s0007123408000306)) | **D** |
| 13 | Does a larger State go with more corruption? | Another aim and its curve (§ 2) | In 82 countries between 1995 and 2008, a larger State went with less corruption where democracy was strong enough, and with more where it was too weak ([Kotera et al. 2012](https://doi.org/10.1016/j.econmod.2012.06.022)). In a wide comparison of countries by several measures, and not only corruption, "the larger governments tend to be the better performing ones" ([La Porta et al. 1999](https://doi.org/10.1093/jleo/15.1.222)) | **D** |
| 14 | Do public programs add up as if each one worked by itself? | Independent functions (§ 4) | Not always. In 350 Tanzanian schools, money alone changed nothing, and money together with incentives for teachers achieved more than the sum of the two ([Mbiti et al. 2019](https://doi.org/10.1093/qje/qjz010)). In Ghana, handing out productive assets alone did not achieve what the whole program did ([Banerjee et al. 2018](https://doi.org/10.3386/w24271)). Of 27 experiments that combined treatments, 19 were analyzed as if there were no interaction. Once it is included, more than half of their results lose statistical significance ([Muralidharan et al. 2025](https://doi.org/10.1162/rest_a_01317)). But in many of these experiments, the chance of detecting an interaction seems to have been low ([McKenzie 2019](https://blogs.worldbank.org/en/impactevaluations/be-careful-inference-2x2-experiments-and-other-cross-cutting-designs)) | **D** |
| 15 | Do smaller countries have larger States in relation to their income? | Fixed costs (§ 5) | A 1998 study found that they do, in public consumption ([Alesina and Wacziarg 1998](https://doi.org/10.1016/s0047-2727%2898%2900010-3)). With data for over 150 countries and 41 years, there is little evidence of it once the differences between countries are taken into account ([Ram 2009](https://doi.org/10.1016/j.jpubeco.2008.04.009)). With newer data it appears again, and it depends on the source, the period, and the countries ([Jetter and Parmeter 2015](https://doi.org/10.1016/j.ejpoleco.2014.11.001)). Among emerging and developing economies, small States spent 39% of GDP on average between 2011 and 2019, and the rest 27%. The World Bank attributes it in part to lost economies of scale ([World Bank 2024](https://thedocs.worldbank.org/en/doc/f43fb9163f5e4704740c30b614a9ad59-0050012024/related/GEP-June-2024-Topical-Issue-2.pdf)) | **D** |
| 16 | Does merging municipalities save money? | Fixed costs (§ 5) | In Denmark, mergers greatly reduced the cost of administration per inhabitant ([Blom-Hansen et al. 2014](https://doi.org/10.1111/ajps.12096)), but not the total: what was saved in some areas was lost in others ([Blom-Hansen et al. 2016](https://doi.org/10.1017/s0003055416000320)). In Israel, spending fell by about 9%, with no evidence of worse services ([Reingewertz 2012](https://doi.org/10.1016/j.jue.2012.06.001)). In Brandenburg, it fell after compulsory mergers, and not after voluntary ones ([Blesse and Baskaran 2016](https://doi.org/10.1016/j.regsciurbeco.2016.04.003)) | **D** |
| 17 | Do limits on spending and debt reduce them? | Limits (§ 6) | In US states, limits on taxes and spending are "largely ineffective", and officials get around them with fees ([Kousser et al. 2008](https://doi.org/10.1177/153244000800800401)). A synthesis of 30 studies finds that rules do hold budgets back, but the effect loses statistical significance once two biases are corrected ([Heinemann et al. 2018](https://doi.org/10.1016/j.ejpoleco.2017.03.008)). In Swiss cantons, limits on debt do reduce deficits ([Burret and Feld 2018](https://doi.org/10.1016/j.ejpoleco.2017.06.002)). A recent survey concludes that rules go with better accounts, and that it is still disputed whether they are the cause ([Brändle and Elsener 2024](https://doi.org/10.1186/s41937-024-00128-z)) | **D** |
| 18 | Does cutting taxes make the State smaller later? | Another limit (§ 6) | In the United States, no: tax cuts were not followed by less spending, and they were followed by later tax increases ([Romer and Romer 2009](https://doi.org/10.1353/eca.0.0046)). In the German states, yes: spending fell by about as much as revenue, two or three years later ([Fuest et al. 2019](https://ideas.repec.org/p/ces/ceswps/_8009.html)) | **D** |
| 19 | Does more law slow the economy down? | One aim and the laws (§§ 3 and 6) | Federal regulation in the United States slowed growth substantially by one measure ([Dawson and Seater 2013](https://doi.org/10.1007/s10887-013-9088-y)), and by some 0.8% a year since 1980 by another ([Coffey et al. 2020](https://doi.org/10.1016/j.red.2020.03.004)). In US states, more legislation brought more growth at the margin, above all when it foresaw what to do in each case ([Ash et al. 2025](https://doi.org/10.1086/734874)). In Italy, political instability was followed by more laws of poor quality and a less efficient administration ([Gratton et al. 2021](https://doi.org/10.1257/aer.20190672)). In the Spanish regions, what is related to productivity and to the work of the courts is also how the laws are written, and not only how many there are ([de Lucio and Mora-Sanguinetti 2022](https://doi.org/10.1016/j.jpolmod.2021.10.003)) | **D** |
| 20 | Does voting directly on spending make the State smaller? | Who decides (§ 2) | In Swiss cantons, a compulsory vote on new spending went with budgets 17% smaller in the median canton ([Feld and Matsusaka 2003](https://doi.org/10.1016/s0047-2727%2802%2900140-8)), and between 13% and 19% smaller over the period from 1890 to 2000 ([Funk and Gathmann 2011](https://doi.org/10.1111/j.1468-0297.2011.02451.x)). In Bavaria, making local initiatives easier led to larger local governments ([Asatryan et al. 2017](https://doi.org/10.1111/sjoe.12169)) | **D** |

**What the register adds up to.** It does not give the best size of the State. It shows that the data do not give it either: highly developed countries have States of very different sizes (question 6), and the estimates of the best one do not agree (7). Where size does seem to matter, what it goes with depends on the quality of government and on what the money is spent on (1, 8, 12, and 13). And it agrees with section 6 that limits on one measure are often got around (3 and 10).

## 9. Enumerations

`pruebas_v60.py` checks the five models exhaustively within finite bounds, using only the Python standard library. It also checks that the register is consistent with its sources. [Enumerations](pruebas_v60.py)

- **Aims.** In `14,400` sets of two or three aims over four sizes, `29,140` of `57,600` sizes are ruled out: exactly those below the lowest best size or above the highest. In `2,908` sets, a single size is left. In `346,200` groups of up to four people, the sizes that withstand every majority are exactly those of section 2, and there is always one. With two measures, both aims would change `44` of the `640` packages that are inside both bands.
- **Three people and two measures.** In `84` groups of three people whose ideal packages are one step apart, no package withstands a majority in `4`. If they are two steps apart, in `60`. If they are three steps apart, in `76`: all of them except the `8` whose three ideals are aligned.
- **Data.** In `2,702` sets of up to three observations, what some curve with one best size fits is exactly what the data do not refute, and what is left has no holes. A single size is left in `95`, always with its neighbors tried. With any shape, none of the `2,666` untried sizes can be ruled out. Of `8,600` comparisons between two countries with the same best size, `1,870` rule it out, and none of these has the two countries at the same level.
- **Functions.** In `7,380` societies, `12,712` of `35,982` numbers of functions are ruled out, always for one of the two reasons of section 4. The burden leaves a gap in `2,732` societies. `2,916` exchanges for a better function keep the number and rule out the State they start from. If functions depend on one another, each of `56` sets of numbers is exactly what is not ruled out in some society.
- **Population and packages.** In `5,400` comparisons, the share that is exactly enough for one population is enough for another only if it is larger or there is no fixed cost. In `8,192` societies, the package collects without forcing anyone at least as much as its functions one by one, and the same in `4,352`. With `147,456` sets of fees, it forces fewer people in `83,352`, and never more.
- **Limits.** Of `80` sets of caps, the `36` that leave no measure open bound the number of functions. Of `12,096` changes of way that keep the functions, none costs people less than the cheapest, and `7,992` cost more. Of `2,016` pairs of States with three measures, `1,080` are ranked in opposite order by two of them.
- **Register.** Checked `20` questions (`5` yes, `5` no, `10` depend) and `72` sources: `14` read in full or in the relevant part, `55` as abstracts, and `3` through another work. This checks the document, not the truth of the sources.

## 10. What changes in the study

No theorem from `v0.4` to `v0.59` changes. The front pages and the syntheses said that the right size of law and power is not a single point but a band. They now add why, what can be ruled out, and for whom.

In short:

| Question | What holds for everyone | What each value decides |
|---|---|---|
| Which size (§§ 2–3) | What is outside the band is worse for all the aims | Which aims count, and the size inside the band |
| How many functions (§ 4) | Between the two ends, what can be compared is which ones | How many people may be forced for each one relieved |
| How much spending (§ 5) | With fixed costs, no percentage is the exact floor of two populations | Whether to guarantee a minimum, which does grow with the population |
| Which limit (§ 6) | A cap on one measure does not limit the others | How high each cap is |

On the three-zone map ([v0.42](estudio_v42.md)):

- **Objective zone:** what the band leaves out, what the data can refute, which list of functions is better with the same number, and when a limit works.
- **Overlap zone:** the size that a vote gives, what each community tries and measures, and what is paid for together.
- **Subjective zone:** which aims count, how much each one weighs, and the size inside the band.

**What remains open.** The best size of each aim in some real country. How much public functions depend on one another. How to measure what rules cost people, whoever pays. How to try neighboring sizes without harming anyone. With this release, the line on the State that began in [v0.58](study_v58.md) ends.

## 11. New assumptions

The register from [v0.9](estudio_v09.md#7-registro-de-supuestos) and the additions from v0.10 to [v0.59](study_v59.md#11-new-assumptions) remain in effect. These rows are added.

| Assumption | Class | Origin | When dropped or varied |
|---|---|---|---|
| Each aim has a single best size, and loses more the further it is from it on the same side | Descriptive assumption | [v0.60](../lean/Estudio_v60/AimsAndBand.lean) | If an aim has two good sizes with a worse one in between, the band has a hole. If one aim always wants more, there is no upper end. |
| Sizes are whole numbers | Representation | [v0.60](../lean/Estudio_v60/AimsAndBand.lean), [v0.60](../lean/Estudio_v60/WhatDataCanRuleOut.lean) | If size could take any value, a finite number of trials would leave a stretch between two sizes that were tried, and never a single point. This is reasoned here, not proved in Lean. |
| Each person votes for the size that they prefer, and all the votes weigh the same | Simplification | [v0.60](../lean/Estudio_v60/AimsAndBand.lean) | If some abstain or vote strategically, the result of the vote may be another. |
| Two packages are compared by the straight-line distance to what each person wants | Representation, only in the two examples with two measures | [v0.60](../lean/Estudio_v60/AimsAndBand.lean) | They are examples, not a general theorem. With coarse steps, many groups do have a package that withstands every vote. |
| A single curve for each country, and a known bound for the error | Simplification | [v0.60](../lean/Estudio_v60/WhatDataCanRuleOut.lean) | Without a bound, nothing is refuted. If the curve changes with time, old observations do not count. |
| Each function relieves and forces a fixed number of people, whatever the others do | Simplification | [v0.60](../lean/Estudio_v60/HowManyFunctions.lean) | If they depend on one another, any set of numbers may be the one that is not ruled out. [`cuantas_funciones`](../lean/Estudio_v60/HowManyFunctions.lean) |
| Whoever is forced by two functions counts twice, and all those relieved count the same | Representation | [v0.60](../lean/Estudio_v60/HowManyFunctions.lean) | If each person counts once, how many are forced depends on who they are, and the functions stop being independent. |
| A service costs a fixed part plus the same for each person, and everyone earns the same | Simplification | [v0.60](../lean/Estudio_v60/PopulationAndPackages.lean) | If each additional person costs more than the previous one, a larger population may need a larger share. |
| What several functions are worth to somebody is the sum of what each one is worth to them | Simplification | [v0.60](../lean/Estudio_v60/PopulationAndPackages.lean) | If one replaces another, the whole is worth less than the sum, and the package may lose its advantage. |
| Each function is carried out in one way, and each way shows in one measure | Simplification | [v0.60](../lean/Estudio_v60/LimitsAndWaysOut.lean) | If an order also needs money, a cap on spending limits it in part. [`topes_y_salidas`](../lean/Estudio_v60/LimitsAndWaysOut.lean) |

## 12. Interlocutors

| Study result | Interlocutor | Relation |
|---|---|---|
| One best size, only for one aim (v0.60) | [Barro 1990](https://doi.org/10.1086/261726) | In the main case of that model, one share of productive spending gives the most growth, and also the most well-being to "the representative consumer". It has a single answer because it has a single kind of person. The module asks what is left when people or aims differ. |
| With one measure, some size withstands every majority (v0.60) | [Black 1948](https://doi.org/10.1086/256633), via [List 2022](https://plato.stanford.edu/entries/social-choice/) | Black proved that if each person has one favorite and likes the rest less the further away they are, what the person in the middle prefers wins every vote. The module gives the exact condition for each size, with any number of people. |
| With two measures, there may be none (v0.60) | [McKelvey 1976](https://doi.org/10.1016/0022-0531%2876%2990040-5), via [Feld et al. 1989](https://doi.org/10.1016/0895-7177%2889%2990413-5) | McKelvey showed that "in an issue space of two or more dimensions, it is almost always possible to create a majority rule cycle including any two points". The authors who quote this add that there is a strong pull toward the center. The module proves one example, not their theorem. |
| No percentage fits every population (v0.60) | [Alesina and Spolaore 1997](https://doi.org/10.1162/003355300555411) | They weigh the economies of scale of large countries against the cost of their diversity, and deduce how many countries there would be. The module takes each population as given and looks only at the first part. |
| Packages force fewer (v0.60) | [Bakos and Brynjolfsson 1999](https://doi.org/10.1287/mnsc.45.12.1613) | A seller earns more with a bundle of many goods because it is easier to predict what the whole is worth to each person. They warn that it rarely holds if producing what the buyer does not use has a cost. It also holds here: a function that costs money and is worth little to many uses up the advantage. |
| Which functions, and not how many (v0.60) | Fukuyama 2005, via [GSDRC](https://gsdrc.org/document-library/the-missing-dimension-of-stateness/) | The chapter separates the scope of a State (its functions and goals) from its strength (its ability to plan, execute, and enforce). Section 4 counts the first. The power of v0.58 is closer to the second. |
| A limit works if it leaves no way out (v0.60) | [Milesi-Ferretti 2004](https://doi.org/10.1016/s0047-2727%2802%2900076-2) | In that model, a rule applies to the accounts as measured, which may differ from the true ones, and its effect depends on how transparent the budget is. Here nothing is hidden: the way out is legal, and the cap does not look at it. |

## 13. Balance

Release v0.60 does not give the best size of the State. It proves what such an answer would need, and what can be said without it. **Size is not one thing. Each aim pulls it to its own place, the data rarely leave a single point, and a limit on one measure pushes it to another. What holds for everyone is more modest and more useful: rule out what loses in everything, decide function by function and not about "the State" as a whole, pay for the whole and publish what each part costs, and measure what people pay, and not only what the State spends. How far to go inside the band is a choice. Whoever makes it should say so, and not present it as a fact.**

## Sources

Each entry ends with how it was read: *full text* (complete or in the relevant part), *abstract*, or *secondary* (read through another work that quotes or describes it).

- Acosta-Ormaechea, S., and Morozumi, A. (2017). "Public Spending Reallocations and Economic Growth across Different Income Levels." *Economic Inquiry* 55 (1): 98–114. [DOI 10.1111/ecin.12382](https://doi.org/10.1111/ecin.12382) [abstract]
- Adam, A., Delis, M., and Kammas, P. (2011). "Public Sector Efficiency: Leveling the Playing Field between OECD Countries." *Public Choice* 146 (1–2): 163–183. [DOI 10.1007/s11127-009-9588-7](https://doi.org/10.1007/s11127-009-9588-7) [abstract]
- Adema, W., Fron, P., and Ladaique, M. (2011). "Is the European Welfare State Really More Expensive? Indicators on Social Spending, 1980–2012; and a Manual to the OECD Social Expenditure Database (SOCX)." OECD Social, Employment and Migration Working Papers 124. [DOI 10.1787/5kg2d2d4pbf0-en](https://doi.org/10.1787/5kg2d2d4pbf0-en) [abstract]
- Afonso, A., Schuknecht, L., and Tanzi, V. (2005). "Public Sector Efficiency: An International Comparison." *Public Choice* 123 (3–4): 321–347. [DOI 10.1007/s11127-005-7165-2](https://doi.org/10.1007/s11127-005-7165-2) [abstract]
- Alesina, A., and Spolaore, E. (1997). "On the Number and Size of Nations." *The Quarterly Journal of Economics* 112 (4): 1027–1056. [DOI 10.1162/003355300555411](https://doi.org/10.1162/003355300555411) [abstract]
- Alesina, A., and Wacziarg, R. (1998). "Openness, Country Size and Government." *Journal of Public Economics* 69 (3): 305–321. [DOI 10.1016/s0047-2727(98)00010-3](https://doi.org/10.1016/s0047-2727%2898%2900010-3) [abstract]
- Alt, J., Lassen, D. D., and Wehner, J. (2014). "It Isn't Just about Greece: Domestic Politics, Transparency and Fiscal Gimmickry in Europe." *British Journal of Political Science* 44 (4): 707–716. [DOI 10.1017/s0007123414000064](https://doi.org/10.1017/s0007123414000064) [abstract]
- Arezki, R., Rota-Graziosi, G., and Le, V. D. (2026). "On the Unintended Consequence of Fiscal Rules: Evidence from Fiscal Expenditures." CESifo Working Paper 12741. [Link](https://ideas.repec.org/p/ces/ceswps/_12741.html) [abstract]
- Asatryan, Z., Baskaran, T., Grigoriadis, T., and Heinemann, F. (2017). "Direct Democracy and Local Public Finances under Cooperative Federalism." *The Scandinavian Journal of Economics* 119 (3): 801–820. [DOI 10.1111/sjoe.12169](https://doi.org/10.1111/sjoe.12169) [abstract]
- Ash, E., Morelli, M., and Vannoni, M. (2025). "More Laws, More Growth? Evidence from US States." *Journal of Political Economy* 133 (7): 2139–2179. [DOI 10.1086/734874](https://doi.org/10.1086/734874) [abstract]
- Asimakopoulos, S., and Karavias, Y. (2016). "The Impact of Government Size on Economic Growth: A Threshold Analysis." *Economics Letters* 139: 65–68. [DOI 10.1016/j.econlet.2015.12.010](https://doi.org/10.1016/j.econlet.2015.12.010). The figure comes from Coayla (2021) [abstract]
- Awaworyi Churchill, S., Ugur, M., and Yew, S. L. (2017). "Does Government Size Affect Per-Capita Income Growth? A Hierarchical Meta-Regression Analysis." *Economic Record* 93 (300): 142–171. [DOI 10.1111/1475-4932.12307](https://doi.org/10.1111/1475-4932.12307) [abstract]
- Bakos, Y., and Brynjolfsson, E. (1999). "Bundling Information Goods: Pricing, Profits, and Efficiency." *Management Science* 45 (12): 1613–1630. [DOI 10.1287/mnsc.45.12.1613](https://doi.org/10.1287/mnsc.45.12.1613) [abstract]
- Banerjee, A., Karlan, D., Osei, R. D., Trachtman, H., and Udry, C. (2018). "Unpacking a Multi-Faceted Program to Build Sustainable Income for the Very Poor." NBER Working Paper 24271. [DOI 10.3386/w24271](https://doi.org/10.3386/w24271) [abstract]
- Barro, R. J. (1990). "Government Spending in a Simple Model of Endogeneous Growth." *Journal of Political Economy* 98 (5, Part 2): S103–S125. [DOI 10.1086/261726](https://doi.org/10.1086/261726). Read in the abstract of the [working paper](https://ideas.repec.org/p/nbr/nberwo/2588.html) [abstract]
- Bennett, J. T., and DiLorenzo, T. J. (1982). "Off-Budget Activities of Local Government: The Bane of the Tax Revolt." *Public Choice* 39 (3): 333–342. [DOI 10.1007/bf00118791](https://doi.org/10.1007/bf00118791) [abstract]
- Bergh, A., and Henrekson, M. (2011). "Government Size and Growth: A Survey and Interpretation of the Evidence." *Journal of Economic Surveys* 25 (5): 872–897. [DOI 10.1111/j.1467-6419.2011.00697.x](https://doi.org/10.1111/j.1467-6419.2011.00697.x) [abstract]
- Bhargava, S., and Manoli, D. (2015). "Psychological Frictions and the Incomplete Take-Up of Social Benefits: Evidence from an IRS Field Experiment." *American Economic Review* 105 (11): 3489–3529. [DOI 10.1257/aer.20121493](https://doi.org/10.1257/aer.20121493) [abstract]
- Bjørnskov, C., Dreher, A., and Fischer, J. A. V. (2007). "The Bigger the Better? Evidence of the Effect of Government Size on Life Satisfaction around the World." *Public Choice* 130 (3–4): 267–292. [DOI 10.1007/s11127-006-9081-5](https://doi.org/10.1007/s11127-006-9081-5) [abstract]
- Black, D. (1948). "On the Rationale of Group Decision-making." *Journal of Political Economy* 56 (1): 23–34. [DOI 10.1086/256633](https://doi.org/10.1086/256633). Read through List (2022) [secondary]
- Blesse, S., and Baskaran, T. (2016). "Do Municipal Mergers Reduce Costs? Evidence from a German Federal State." *Regional Science and Urban Economics* 59: 54–74. [DOI 10.1016/j.regsciurbeco.2016.04.003](https://doi.org/10.1016/j.regsciurbeco.2016.04.003) [abstract]
- Blom-Hansen, J., Houlberg, K., and Serritzlew, S. (2014). "Size, Democracy, and the Economic Costs of Running the Political System." *American Journal of Political Science* 58 (4): 790–803. [DOI 10.1111/ajps.12096](https://doi.org/10.1111/ajps.12096) [abstract]
- Blom-Hansen, J., Houlberg, K., Serritzlew, S., and Treisman, D. (2016). "Jurisdiction Size and Local Government Policy Expenditure: Assessing the Effect of Municipal Amalgamation." *American Political Science Review* 110 (4): 812–831. [DOI 10.1017/s0003055416000320](https://doi.org/10.1017/s0003055416000320) [abstract]
- Brändle, T., and Elsener, M. (2024). "Do Fiscal Rules Matter? A Survey of Recent Evidence." *Swiss Journal of Economics and Statistics* 160: 11. [DOI 10.1186/s41937-024-00128-z](https://doi.org/10.1186/s41937-024-00128-z) [full text]
- Burret, H. T., and Feld, L. P. (2016). "Effects of Fiscal Rules: 85 Years' Experience in Switzerland." CESifo Working Paper 6063. [Link](https://ideas.repec.org/p/ces/ceswps/_6063.html) [abstract]
- Burret, H. T., and Feld, L. P. (2018). "(Un-)intended Effects of Fiscal Rules." *European Journal of Political Economy* 52: 166–191. [DOI 10.1016/j.ejpoleco.2017.06.002](https://doi.org/10.1016/j.ejpoleco.2017.06.002) [abstract]
- Coayla, E. (2021). "The Optimal Size of Government and the Armey Curve: A Review of Empirical Evidence." *Applied Economics Journal* 28 (1): 121–137. [Link](https://ageconsearch.umn.edu/record/334655) [full text]
- Coffey, B., McLaughlin, P. A., and Peretto, P. (2020). "The Cumulative Cost of Regulations." *Review of Economic Dynamics* 38: 1–21. [DOI 10.1016/j.red.2020.03.004](https://doi.org/10.1016/j.red.2020.03.004) [abstract]
- Dawson, J. W., and Seater, J. J. (2013). "Federal Regulation and Aggregate Economic Growth." *Journal of Economic Growth* 18 (2): 137–177. [DOI 10.1007/s10887-013-9088-y](https://doi.org/10.1007/s10887-013-9088-y) [abstract]
- de Lucio, J., and Mora-Sanguinetti, J. S. (2022). "Drafting "Better Regulation": The Economic Cost of Regulatory Complexity." *Journal of Policy Modeling* 44 (1): 163–183. [DOI 10.1016/j.jpolmod.2021.10.003](https://doi.org/10.1016/j.jpolmod.2021.10.003) [abstract]
- Deshpande, M., and Li, Y. (2019). "Who Is Screened Out? Application Costs and the Targeting of Disability Programs." *American Economic Journal: Economic Policy* 11 (4): 213–248. [DOI 10.1257/pol.20180076](https://doi.org/10.1257/pol.20180076) [abstract]
- Devarajan, S., Swaroop, V., and Zou, H. (1996). "The Composition of Public Expenditure and Economic Growth." *Journal of Monetary Economics* 37 (2): 313–344. [DOI 10.1016/s0304-3932(96)90039-2](https://doi.org/10.1016/s0304-3932%2896%2990039-2) [abstract]
- Facchini, F., and Melki, M. (2013). "Efficient Government Size: France in the 20th Century." *European Journal of Political Economy* 31: 1–14. [DOI 10.1016/j.ejpoleco.2013.03.002](https://doi.org/10.1016/j.ejpoleco.2013.03.002) [abstract]
- Feld, L. P., and Matsusaka, J. G. (2003). "Budget Referendums and Government Spending: Evidence from Swiss Cantons." *Journal of Public Economics* 87 (12): 2703–2724. [DOI 10.1016/s0047-2727(02)00140-8](https://doi.org/10.1016/s0047-2727%2802%2900140-8). Read in the abstract of the [working paper](https://ideas.repec.org/p/ces/ceswps/_323.html) [abstract]
- Feld, S. L., Grofman, B., and Miller, N. R. (1989). "Limits on Agenda Control in Spatial Voting Games." *Mathematical and Computer Modelling* 12 (4–5): 405–416. [DOI 10.1016/0895-7177(89)90413-5](https://doi.org/10.1016/0895-7177%2889%2990413-5). Read in an [open copy](https://sites.socsci.uci.edu/~bgrofman/48%20Feld-Grofman-Miller-Limits%20on%20Agenda%20Control.pdf) [full text]
- Fernández-i-Marín, X., Knill, C., Steinbacher, C., and Steinebach, Y. (2024). "Bureaucratic Quality and the Gap between Implementation Burden and Administrative Capacities." *American Political Science Review* 118 (3): 1240–1260. [DOI 10.1017/s0003055423001090](https://doi.org/10.1017/s0003055423001090) [full text]
- Finkelstein, A., and Notowidigdo, M. J. (2019). "Take-Up and Targeting: Experimental Evidence from SNAP." *The Quarterly Journal of Economics* 134 (3): 1505–1556. [DOI 10.1093/qje/qjz013](https://doi.org/10.1093/qje/qjz013) [abstract]
- Flavin, P., Pacek, A. C., and Radcliff, B. (2014). "Assessing the Impact of the Size and Scope of Government on Human Well-Being." *Social Forces* 92 (4): 1241–1258. [DOI 10.1093/sf/sou010](https://doi.org/10.1093/sf/sou010). Read in an [open copy](https://usw.org/wp-content/uploads/2014/10/Flavin_Pacek_Radcliff_SF-1i2mqju-1.pdf) [full text]
- Freedom House (2026a). "Political Rights Score," data for 2024. Processed by *Our World in Data*. [Link](https://ourworldindata.org/grapher/political-rights-score-fh) [full text]
- Freedom House (2026b). "Civil Liberties Score," data for 2024. Processed by *Our World in Data*. [Link](https://ourworldindata.org/grapher/civil-liberties-score-fh) [full text]
- Fuest, C., Neumeier, F., and Stöhlker, D. (2019). "Tax Cuts Starve the Beast! Evidence from Germany." CESifo Working Paper 8009. [Link](https://ideas.repec.org/p/ces/ceswps/_8009.html) [abstract]
- Fukuyama, F. (2005). "The Missing Dimension of Stateness." In *State Building: Governance and World Order in the Twenty-First Century*, Profile Books, pp. 1–57. Read through the [GSDRC summary](https://gsdrc.org/document-library/the-missing-dimension-of-stateness/) [secondary]
- Funk, P., and Gathmann, C. (2011). "Does Direct Democracy Reduce the Size of Government? New Evidence from Historical Data, 1890–2000." *The Economic Journal* 121 (557): 1252–1280. [DOI 10.1111/j.1468-0297.2011.02451.x](https://doi.org/10.1111/j.1468-0297.2011.02451.x) [abstract]
- Gemmell, N., Kneller, R., and Sanz, I. (2016). "Does the Composition of Government Expenditure Matter for Long-Run GDP Levels?" *Oxford Bulletin of Economics and Statistics* 78 (4): 522–547. [DOI 10.1111/obes.12121](https://doi.org/10.1111/obes.12121) [abstract]
- Gratton, G., Guiso, L., Michelacci, C., and Morelli, M. (2021). "From Weber to Kafka: Political Instability and the Overproduction of Laws." *American Economic Review* 111 (9): 2964–3003. [DOI 10.1257/aer.20190672](https://doi.org/10.1257/aer.20190672) [abstract]
- Heinemann, F., Moessinger, M.-D., and Yeter, M. (2018). "Do Fiscal Rules Constrain Fiscal Policy? A Meta-Regression-Analysis." *European Journal of Political Economy* 51: 69–92. [DOI 10.1016/j.ejpoleco.2017.03.008](https://doi.org/10.1016/j.ejpoleco.2017.03.008) [abstract]
- Helliwell, J. F., and Huang, H. (2008). "How's Your Government? International Evidence Linking Good Government and Well-Being." *British Journal of Political Science* 38 (4): 595–619. [DOI 10.1017/s0007123408000306](https://doi.org/10.1017/s0007123408000306) [abstract]
- Hessami, Z. (2010). "The Size and Composition of Government Spending in Europe and Its Impact on Well-Being." *Kyklos* 63 (3): 346–382. [DOI 10.1111/j.1467-6435.2010.00478.x](https://doi.org/10.1111/j.1467-6435.2010.00478.x) [abstract]
- Honohan, P. (2021). "Is Ireland Really the Most Prosperous Country in Europe?" Central Bank of Ireland, Economic Letter 1/EL/21. [Link](https://ideas.repec.org/p/cbi/ecolet/1-el-21.html) [abstract]
- International Monetary Fund (2025). "Government Expenditure (% of GDP)," data for 2024. Processed by *Our World in Data*. [Link](https://ourworldindata.org/grapher/historical-gov-spending-gdp) [full text]
- Jetter, M., and Parmeter, C. F. (2015). "Trade Openness and Bigger Governments: The Role of Country Size Revisited." *European Journal of Political Economy* 37: 49–63. [DOI 10.1016/j.ejpoleco.2014.11.001](https://doi.org/10.1016/j.ejpoleco.2014.11.001) [abstract]
- Karras, G. (1996). "The Optimal Government Size: Further International Evidence on the Productivity of Government Services." *Economic Inquiry* 34 (2): 193–203. [DOI 10.1111/j.1465-7295.1996.tb01372.x](https://doi.org/10.1111/j.1465-7295.1996.tb01372.x) [abstract]
- Katz, D. M., Coupette, C., Beckedorf, J., and Hartung, D. (2020). "Complex Societies and the Growth of the Law." *Scientific Reports* 10: 18737. [DOI 10.1038/s41598-020-73623-x](https://doi.org/10.1038/s41598-020-73623-x) [full text]
- Koen, V., and van den Noord, P. (2005). "Fiscal Gimmickry in Europe: One-Off Measures and Creative Accounting." OECD Economics Department Working Papers 417. [DOI 10.1787/237714513517](https://doi.org/10.1787/237714513517) [abstract]
- Kotera, G., Okada, K., and Samreth, S. (2012). "Government Size, Democracy, and Corruption: An Empirical Investigation." *Economic Modelling* 29 (6): 2340–2348. [DOI 10.1016/j.econmod.2012.06.022](https://doi.org/10.1016/j.econmod.2012.06.022) [abstract]
- Kousser, T., McCubbins, M. D., and Moule, E. (2008). "For Whom the TEL Tolls: Can State Tax and Expenditure Limits Effectively Reduce Spending?" *State Politics & Policy Quarterly* 8 (4): 331–361. [DOI 10.1177/153244000800800401](https://doi.org/10.1177/153244000800800401) [abstract]
- La Porta, R., López-de-Silanes, F., Shleifer, A., and Vishny, R. (1999). "The Quality of Government." *The Journal of Law, Economics, and Organization* 15 (1): 222–279. [DOI 10.1093/jleo/15.1.222](https://doi.org/10.1093/jleo/15.1.222). Read in the abstract of the [working paper](https://ideas.repec.org/p/nbr/nberwo/6727.html) [abstract]
- Lawson, R. A., and Clark, J. R. (2010). "Examining the Hayek–Friedman Hypothesis on Economic and Political Freedom." *Journal of Economic Behavior & Organization* 74 (3): 230–239. [DOI 10.1016/j.jebo.2010.03.006](https://doi.org/10.1016/j.jebo.2010.03.006) [abstract]
- List, C. (2022 [2013]). "Social Choice Theory." *Stanford Encyclopedia of Philosophy*. [Link](https://plato.stanford.edu/entries/social-choice/) [full text]
- Mbiti, I., Muralidharan, K., Romero, M., Schipper, Y., Manda, C., and Rajani, R. (2019). "Inputs, Incentives, and Complementarities in Education: Experimental Evidence from Tanzania." *The Quarterly Journal of Economics* 134 (3): 1627–1673. [DOI 10.1093/qje/qjz010](https://doi.org/10.1093/qje/qjz010) [abstract]
- McKelvey, R. D. (1976). "Intransitivities in Multidimensional Voting Models and Some Implications for Agenda Control." *Journal of Economic Theory* 12 (3): 472–482. [DOI 10.1016/0022-0531(76)90040-5](https://doi.org/10.1016/0022-0531%2876%2990040-5). Read through S. L. Feld et al. (1989) [secondary]
- McKenzie, D. (2019). "Be Careful with Inference from 2x2 Experiments and Other Cross-Cutting Designs." *Development Impact*, World Bank Blogs, 29 July. [Link](https://blogs.worldbank.org/en/impactevaluations/be-careful-inference-2x2-experiments-and-other-cross-cutting-designs) [full text]
- Milesi-Ferretti, G. M. (2004). "Good, Bad or Ugly? On the Effects of Fiscal Rules with Creative Accounting." *Journal of Public Economics* 88 (1–2): 377–394. [DOI 10.1016/s0047-2727(02)00076-2](https://doi.org/10.1016/s0047-2727%2802%2900076-2) [abstract]
- Muralidharan, K., Romero, M., and Wüthrich, K. (2025). "Factorial Designs, Model Selection, and (Incorrect) Inference in Randomized Experiments." *The Review of Economics and Statistics* 107 (3): 589–604. [DOI 10.1162/rest_a_01317](https://doi.org/10.1162/rest_a_01317) [abstract]
- National Audit Office (2016). *The Business Impact Target: Cutting the Cost of Regulation. Summary*. HC 236, Session 2016–17. [Link](https://www.nao.org.uk/wp-content/uploads/2016/06/The-Business-Impact-Target-cutting-the-cost-of-regulation-summary.pdf) [full text]
- Ott, J. C. (2010). "Good Governance and Happiness in Nations: Technical Quality Precedes Democracy and Quality Beats Size." *Journal of Happiness Studies* 11 (3): 353–368. [DOI 10.1007/s10902-009-9144-7](https://doi.org/10.1007/s10902-009-9144-7). Read in the [university repository](https://repub.eur.nl/pub/16280) [abstract]
- Ram, R. (2009). "Openness, Country Size, and Government Size: Additional Evidence from a Large Cross-Country Panel." *Journal of Public Economics* 93 (1–2): 213–218. [DOI 10.1016/j.jpubeco.2008.04.009](https://doi.org/10.1016/j.jpubeco.2008.04.009) [abstract]
- Reingewertz, Y. (2012). "Do Municipal Amalgamations Work? Evidence from Municipalities in Israel." *Journal of Urban Economics* 72 (2–3): 240–251. [DOI 10.1016/j.jue.2012.06.001](https://doi.org/10.1016/j.jue.2012.06.001) [abstract]
- Romer, C. D., and Romer, D. H. (2009). "Do Tax Cuts Starve the Beast? The Effect of Tax Changes on Government Spending." *Brookings Papers on Economic Activity* 2009 (1): 139–200. [DOI 10.1353/eca.0.0046](https://doi.org/10.1353/eca.0.0046) [abstract]
- Trnka, D., and Thuerer, Y. (2019). "One-In, X-Out: Regulatory Offsetting in Selected OECD Countries." OECD Regulatory Policy Working Papers 11. [DOI 10.1787/67d71764-en](https://doi.org/10.1787/67d71764-en) [abstract]
- United Nations Development Programme (2026). "Human Development Index," data for 2024. Processed by *Our World in Data*. [Link](https://ourworldindata.org/grapher/human-development-index) [full text]
- World Bank (2024). "Fiscal Challenges in Small States: Weathering Storms, Rebuilding Resilience." *Global Economic Prospects*, June, ch. 4. [Link](https://thedocs.worldbank.org/en/doc/f43fb9163f5e4704740c30b614a9ad59-0050012024/related/GEP-June-2024-Topical-Issue-2.pdf) [full text]
