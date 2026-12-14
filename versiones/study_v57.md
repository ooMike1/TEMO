# Study v0.57 · How True Are the Premises? Evidence, Claim Strength, System-Wide Oversight, Voluntary Trust, and Gradual Harm

Every theorem in this study says that *if* some premises hold, *then* a conclusion follows. This release asks how true the premises are. **30 factual premises: 10 hold, 16 hold in part, and 4 fail as general rules.** No datum refutes a theorem: it can refute a premise, but not the step from the premises to the conclusion. What the data do refute is prose that turned "this can happen" into "this is what happens". The clearest case is the clarity ceiling: beyond it, the capture of power is possible, not inevitable, and independent watchers can raise it. Four modules prove what remains when the four failed premises are weakened or dropped. Value premises cannot be settled by data, which only show how widely they are shared. [Lean proofs](../lean/Estudio_v57.lean)

The [v0.56](study_v56.md) release is preserved intact.

## 1. The problem

Earlier releases state their premises and prove what follows from them. They did not compare the factual premises with data. This leaves three risks:

1. **A true theorem may say nothing about our world.** It happens when its premise is false.
2. **The prose may claim more than the theorem.** Some theorems prove that an outcome *can* happen, and the text suggested that it *does*.
3. **Fact and value may be confused.** Data can correct a factual premise. They cannot prove that something is good.

One example prompted this release. [v0.46](estudio_v46.md) sets a ceiling on how much law people can check, and the front page concluded that above it "power gets captured". Denmark had 19.3 million words of legislation in 2022, far more than an ordinary citizen can follow, and it ranks as the country with the lowest perceived corruption.

## 2. What a datum can do to a premise

**Model.** [ClaimStrengthAndEvidence.lean](../lean/Estudio_v57/ClaimStrengthAndEvidence.lean) distinguishes three strengths of claim over a list of cases: the pattern always holds (`siempre`), it holds at least once (`puede`), or it holds more often than not (`suele`). Some cases have been observed and others have not.

**Result.**

- One failure refutes `siempre`, whatever is still unseen. One success settles `puede`. No finite run of successes settles `siempre`.
- With `a` cases in favor, `b` against, and `r` unseen, `suele` is settled in favor if and only if `b + r < a`, and against if and only if `a + r ≤ b`. Otherwise it remains open.
- If `P` is false, `P → C` still holds, and `C` may be true or false. Refuting a premise refutes neither the theorem nor its conclusion.
- The majority cycles of [v0.37](estudio_v37.md) show the difference. Of the 216 profiles of three voters with strict rankings of three options, exactly 12 cycle. A profile cycles if and only if it has no winner.

[Claim strength and evidence](../lean/Estudio_v57/ClaimStrengthAndEvidence.lean)

**Reading.** Before comparing a premise with data, one must ask how strong it has to be. Many theorems of the study only need `puede`, and a single real case is enough for them. Others are used as if they needed `suele`, and there the data matter. The first point is the asymmetry that Popper pointed out between verifying and refuting a general law. He also warned that, in practice, one contrary observation is not enough, because the observation itself may be wrong ([Thornton 2026, §§ 3–4](https://plato.stanford.edu/entries/popper/)).

## 3. Who has to understand the law: the citizen or the whole system

**Model.** [SystemWideOversight.lean](../lean/Estudio_v57/SystemWideOversight.lean) keeps the ceiling `K` of v0.46, which is what an ordinary citizen can understand. It adds watchers such as the press, auditors, and courts (`Vigilante`). Each one has a capacity, and is either reliable or captured. `capacidadMejor` is the most complex law that some reliable party can check. `capacidadReparto` is what they would cover by splitting the work without overlap.

**Result.**

- **Capture is possible, not forced.** Beyond `K`, the honest outcome and the captured one are both equilibria. The same holds with the general payoffs of [v0.53](estudio_v53.md).
- **The ceiling of the system is at least that of the citizen.** `K ≤ capacidadMejor ≤ capacidadReparto`. If `K < L ≤ capacidadMejor`, the law is opaque to the citizen but not to the system, and with recall honesty is the only equilibrium. Some size of law fits between the floor and the ceiling if and only if `Lmin ≤ capacidadMejor`.
- **Limits.** If every watcher is captured, the ceiling falls back to `K`. No finite set of watchers covers every law. Without recall, collusion remains an equilibrium, however transparent the system is.
- **Independence.** If all the watchers have the same owner, capturing that owner brings the ceiling back to `K`. Oversight of a law beyond `K` survives the capture of any single owner if and only if two watchers able to check it have different owners.

[System-wide oversight](../lean/Estudio_v57/SystemWideOversight.lean)

**Reading.** Both readings of the ceiling are kept as alternative hypotheses: what a citizen can understand, or what the whole system can check. Denmark is compatible with the second. It is also compatible with the first, since beyond `K` honesty remains an equilibrium. The data do not tell the two apart. What they do count against is that capture always follows. In practice, pruning laws is not the only way to widen the healthy band: plural and independent watchers widen it too. The model assumes that a watcher able to check a law does so and makes it public, and that citizens respond. Their apathy, studied in v0.53, is a separate limit.

## 4. Trust without a promise

**Model.** [TrustWithoutEnforcement.lean](../lean/Estudio_v57/TrustWithoutEnforcement.lean) drops a premise of [v0.24](estudio_v24.md): that whoever is trusted gives back only what can be demanded. Here each person gives back their own amount `r`. `saldo` is the net result of advancing `x` to each person in a group.

**Result.**

- If nobody gives anything back, every act of trust loses, as in v0.24.
- Trusting a group pays if and only if what comes back exceeds what was advanced. It can pay even if some give nothing back. A prior promise is therefore not necessary for trust to pay overall.
- Whenever it pays, someone gives back more than was advanced to them.
- No act of trust loses if and only if everyone gives back at least `x`. If `x + 1 < v`, the accepted promise of v0.24 achieves more: every act pays, whatever the size of the group, and each recipient gains too.

[Trust without enforcement](../lean/Estudio_v57/TrustWithoutEnforcement.lean)

**Reading.** The promise is not what makes cooperation possible. It turns an average into a guarantee. In trust games, people gave back on average 36.5% of what they had available ([Johnson and Mislin 2011](https://doi.org/10.1016/j.joep.2011.05.007)). If the sum sent had been tripled, that is about 1.1 times what was sent; if doubled, 0.73 times. On average, then, trust pays little or loses, and the average hides whoever gets nothing back. The result of v0.24 survives as protection for each particular case.

## 5. Harm that grows from the first act

**Model.** [GradualHarm.lean](../lean/Estudio_v57/GradualHarm.lean) compares two readings of a shared resource. `danoUmbral` is the one of [v0.43](estudio_v43.md): no harm up to a threshold `u`. `EsGradual` says that no load does no harm and that each additional unit does more. `acepta` says whether a society with a given tolerance accepts a load.

**Result.**

- **Threshold.** A load is harmless if and only if it does not exceed `u`. Reducing it below `u` brings nothing more.
- **Gradual harm.** No positive load is harmless, not even a single act. Every reduction helps. For every positive load there are two tolerances that disagree about it.
- **What survives in both.** A shared limit `n * q ≤ c` bounds the harm by that of `c`. With gradual harm, acts that are tolerable one by one exceed any tolerance when there are enough of them.

[Gradual harm](../lean/Estudio_v57/GradualHarm.lean)

**Reading.** In v0.43 "nobody does harm alone, but all do harm together". The first half depends on the threshold: if harm is gradual, each act already does a little. How much to accept is then not found in nature: it is chosen, and it moves from the objective zone to the overlap zone of [v0.42](estudio_v42.md). The need for a shared limit does not depend on which reading is right.

## 6. The evidence register

**How it was made.** On 14 December 2026, published evidence was sought for and against each premise. Reviews of many studies, natural experiments, and large samples were preferred. This is not a systematic review, and another search could find other studies. Most sources were read only as abstracts, and the source list says which. Many come from a few countries. The verdict is a judgment, not a theorem.

- **H**, it holds: the sources found support the premise with the strength the theorem needs, with no strong evidence against it.
- **P**, it holds in part: the evidence is mixed or weak, or covers only part of the premise.
- **N**, it is not a general rule: it can happen, but the data contradict it as a description of what usually happens.

### Premises that fail as general rules

| No. | Premise | What the theorem needs | What the data say | Verdict |
|---|---|---|---|---|
| 1 | Above the clarity ceiling, power gets captured ([v0.46](estudio_v46.md), [v0.51](estudio_v51.md), [v0.53](estudio_v53.md)) | That capture is *one* equilibrium beyond `K`, not the usual outcome | Against: Danish legislation grew from 7.5 million words in 1989 to 19.3 million in 2022 ([Herby and Andersen 2023](https://www.epicenternetwork.eu/wp-content/uploads/2023/12/A-regulatory-budget-could-grow-the-Danish-GDP-by-13.8.pdf)), and Denmark has the lowest perceived corruption for the eighth time in a row ([Transparency International 2026](https://images.transparencycdn.org/images/CPI-2025-Report-EN.pdf)). In favor of the direction: ignorance of the law is common ([van Rooij 2021](https://doi.org/10.1017/9781108759458.032)); more regulation goes with more corruption across countries ([Holcombe and Boudreaux 2015](https://doi.org/10.1007/s11127-015-0263-x)); after the instability of the early 1990s, Italy passed more poor-quality laws and its bureaucracy became less efficient ([Gratton et al. 2021](https://doi.org/10.1257/aer.20190672)); when a local newspaper closes, municipal borrowing costs rise by 5–11 basis points ([Gao et al. 2020](https://doi.org/10.1016/j.jfineco.2019.06.003)). See section 3 | **N** |
| 2 | Whoever is trusted gives back only what can be demanded ([v0.24](estudio_v24.md)) | That it holds for every recipient | In 40 countries, 17,303 wallets were handed in as lost. 40% of recipients contacted the owner when there was no money, 51% with about $13, and 72% with $94, a sum tried only in the United States, the United Kingdom, and Poland ([Cohn et al. 2019](https://doi.org/10.1126/science.aau8712)). In a set of 84 trust games, people gave back on average 36.5% of what they had available ([Johnson and Mislin 2011](https://doi.org/10.1016/j.joep.2011.05.007)). See section 4 | **N** |
| 3 | Majority voting goes round in circles ([v0.37](estudio_v37.md)) | One profile that cycles | One case in 253 elections in 59 countries (Peru, 2011), and most resamplings of that election show no cycle ([Barbaro and Kurella 2025](https://download.uni-mainz.de/RePEc/pdf/Discussion_Paper_2501.pdf)). See section 2 | **N** |
| 4 | A shared resource withstands everything up to a point and then collapses ([v0.43](estudio_v43.md)) | A threshold `u` with no harm below it | In 36 meta-analyses with more than 4,600 impacts, thresholds were rarely detectable and the response mostly grew with the pressure; the authors add that small variations in the data are enough to hide a threshold ([Hillebrand et al. 2020](https://doi.org/10.1038/s41559-020-1256-9)). A reply recalls that many ecosystems do have thresholds, and that not detecting them in pooled data does not invalidate that evidence ([Lade et al. 2021](https://doi.org/10.1038/s41559-021-01481-5)). See section 5 | **N** |

### Premises that hold in part

| No. | Premise | What the theorem needs | What the data say | Verdict |
|---|---|---|---|---|
| 5 | Transparency with recall stops collusion ([v0.40](estudio_v40.md)) | That what comes to light leads to recall | Transparency reduces corruption, but little ([Chen and Ganapati 2023](https://doi.org/10.1177/00208523211033236)). Six coordinated experiments found no overall evidence that informing voters changes what they do ([Dunning et al. 2019](https://doi.org/10.1126/sciadv.aaw2612)). In more than 600 road projects in Indonesia, raising audits from 4% to 100% cut missing spending by eight percentage points, while local participation had little average effect ([Olken 2007](https://doi.org/10.1086/517935)) | **P** |
| 6 | The more people share a cost, the less each one watches ([v0.53](estudio_v53.md)) | That people act only when their own loss exceeds their own cost | The individual stake is tiny: on average, one vote had a 1 in 60 million chance of deciding the 2008 US presidential election ([Gelman et al. 2012](https://doi.org/10.1111/j.1465-7295.2010.00272.x)). Yet groups of 40 and 100 people provided a public good more efficiently than groups of 4 and 10 ([Isaac et al. 1994](https://doi.org/10.1016/0047-2727%2894%2990068-X)) | **P** |
| 7 | A weak fine worsens compliance ([v0.46](estudio_v46.md)) | That the fine replaces the moral motive | In a study of ten day-care centers in Israel, fining late parents increased lateness, which did not fall when the fine was removed ([Gneezy and Rustichini 2000](https://doi.org/10.1086/468061)). Two survey studies did not replicate it, and there fines reduced the unwanted behavior ([Metcalf et al. 2020](https://doi.org/10.1016/j.irle.2020.105906)). In 50 experiments, incentives sometimes weaken moral motives and, less often, strengthen them ([Bowles and Polanía-Reyes 2012](https://doi.org/10.1257/jel.50.2.368)) | **P** |
| 8 | Long tenure entrenches power ([v0.54](estudio_v54.md)) | That temptation grows with time in office (`rEntr > 0`). The module also proves the opposite risk in the last term | In Italian towns, longer tenure goes with worse public procurement ([Coviello and Gagliarducci 2017](https://doi.org/10.1257/pol.20150426)). In Brazil, mayors who could be re-elected misappropriated 27% less ([Ferraz and Finan 2011](https://doi.org/10.1257/aer.101.4.1274)). A re-examination finds smaller effects, significant in one measure out of three and absent between 2005 and 2012 ([Dahis et al. 2025](https://www.ricardodahis.com/papers/Dahis,%20Mattsson,%20Sales%20-%20Reelection%20Incentives%20and%20Corruption.pdf)) | **P** |
| 9 | Deciding locally works better for local matters ([v0.37](estudio_v37.md)) | That those nearby know more, and that a common floor covers harm to neighbors | A review of some 400 studies of decentralization programs found limited evidence that they reduce poverty or increase accountability, and local elites often captured most of the benefits ([Mansuri and Rao 2012](https://doi.org/10.1596/978-0-8213-8256-1)) | **P** |
| 10 | Automatic expiry prunes the law ([v0.51](estudio_v51.md), [v0.54](estudio_v54.md)) | That expiry removes at least as much as is added (`a ≤ p`) | In several US states, most of the laws and agencies reviewed for expiry were allowed to continue ([Baugus and Bose 2015](https://www.mercatus.org/research/research-papers/sunset-legislation-states-balancing-legislature-and-executive)) | **P** |
| 11 | Test small first, then extend ([v0.51](estudio_v51.md)) | That a failed pilot costs less than a failed total reform, not that the pilot predicts the large scale | Small behavioral nudges raised take-up by 8.7 percentage points in academic papers and by 1.4 in two US government units; selective publication explains about 70% of the gap ([DellaVigna and Linos 2022](https://doi.org/10.3982/ECTA18709)). In Kenya, contract teachers improved results when an NGO ran the program and not when the ministry did ([Bold et al. 2018](https://doi.org/10.1016/j.jpubeco.2018.08.007)) | **P** |
| 12 | A fund for blameless accidents need not reward carelessness ([v0.39](estudio_v39.md)) | That the fund can tell the unforeseeable from the avoidable | One study links no-fault car insurance in the US to more fatal accidents ([Cummins et al. 2001](https://doi.org/10.1086/322818)). Another finds no evidence that it increased them ([Loughran 2001](https://www.rand.org/pubs/monograph_reports/MR1384.html)) | **P** |
| 13 | Public bodies inflate their budgets ([v0.54](estudio_v54.md)) | That there is room for it when nobody can compare (`Cmin < B ≤ Vmax`). It assumes no bad faith | In almost two dozen countries, public employees want more spending, but mostly for their own bureau ([Bednarczuk 2022](https://doi.org/10.37808/pfm.21.1.1)) | **P** |
| 14 | Each crisis leaves higher spending behind ([v0.54](estudio_v54.md)) | That less is withdrawn than was added (`r < e`) | Data from Sweden and the United Kingdom since the early 19th century show some sign of it in the United Kingdom, above all after 1945, but it "is not a general cause of the growth of government spending" ([Durevall and Henrekson 2011](https://doi.org/10.1016/j.jpubeco.2011.02.004)) | **P** |
| 15 | With free entry, margins tend to zero ([v0.45](estudio_v45.md)) | Identical goods, equal costs, and open entry | One study puts the average US markup at 21% over cost in 1980 and 61% recently, with the median unchanged ([De Loecker et al. 2020](https://doi.org/10.1093/qje/qjz041)). Another finds that this depends on leaving out 27% of the data, and that with all of it the rise comes almost entirely from finance and insurance ([Benkard et al. 2025](https://doi.org/10.3386/w34513)) | **P** |
| 16 | Being able to leave disciplines governments ([v0.37](estudio_v37.md), [v0.54](estudio_v54.md)) | A credible exit (`Calt + cSalida < Vmax`) | Moving became cheaper between 1850 and 1990, and yet US municipalities and counties became more alike ([Rhode and Strumpf 2003](https://doi.org/10.1257/000282803322655482)). The study tests whether people sort themselves by local policy, not whether exit restrains budgets | **P** |
| 17 | Free information never harms whoever decides well ([v0.20](estudio_v20.md), [v0.29](estudio_v29.md)) | That beliefs are updated correctly and that knowing does not hurt in itself | People do avoid information, even when it is useful and free ([Golman et al. 2017](https://doi.org/10.1257/jel.20151245)) | **P** |
| 18 | Moral harm calls for sincere acknowledgment ([v0.38](estudio_v38.md)) | That money without acknowledgment is not enough, not that acknowledgment is enough | In experiments, an apology may favor a settlement, depending on its wording and on the case ([Robbennolt 2003](https://doi.org/10.2307/3595367)). US laws that protect apologies increased the liability risk for medical malpractice instead of limiting it ([McMichael et al. 2019](https://ir.vanderbilt.edu/handle/1803/17223)). Neither measures whether the victim feels repaired | **P** |
| 19 | More people cooperating improves life for those already here ([v0.19](estudio_v19.md)) | That nobody already here ends up worse off | Historically, societies with larger initial populations had faster technological change and population growth ([Kremer 1993](https://doi.org/10.2307/2118405)). This does not measure how each person lives | **P** |
| 20 | A decent life for everyone fits under a sustainable ceiling ([v0.50](estudio_v50.md)) | That vital needs add up to no more than `u` | One model finds that decent living for everyone in 2050 is possible with the energy use of the 1960s, given advanced technology everywhere and radical changes in demand ([Millward-Hopkins et al. 2020](https://doi.org/10.1016/j.gloenvcha.2020.102168)). It is a scenario, and it covers only energy | **P** |

### Premises that hold

| No. | Premise | What the theorem needs | What the data say | Verdict |
|---|---|---|---|---|
| 21 | Prices carry information that a blind plan lacks ([v0.44](estudio_v44.md), [v0.53](estudio_v53.md)) | That prices make fewer scarcity errors than the plan | When mobile phones reached the fishermen of Kerala, price differences shrank, waste disappeared, and both buyers and sellers gained ([Jensen 2007](https://doi.org/10.1162/qjec.122.3.879)). Rent controls slow the rents they cover, but bring a wide range of adverse effects ([Kholodilin 2024](https://doi.org/10.1016/j.jhe.2024.101983)) | **H** |
| 22 | Sellers can sustain a cartel ([v0.45](estudio_v45.md)) | That they can, with no State behind them | Many cartels survive: about five years on average, some less than one and some for decades ([Levenstein and Suslow 2006](https://doi.org/10.1257/002205106776162681)). The abstract does not separate those with State support. One that was illegal, and so had none, restricted competition in the world lysine market from 1992 to 1995 ([US Department of Justice 1996](https://www.justice.gov/archive/atr/public/press_releases/1996/0988.htm)) | **H** |
| 23 | Communities can manage a shared resource by themselves ([v0.56](study_v56.md)) | That local management can meet the conditions | The principles proposed by Elinor Ostrom are well supported in 91 studies ([Cox et al. 2010](https://doi.org/10.5751/ES-03704-150438)) | **H** |
| 24 | Many people cooperate if others do ([v0.36](estudio_v36.md), [v0.46](estudio_v46.md)) | That enough people answer in kind | In 17 replications with more than 7,000 observations, conditional cooperation is the predominant pattern, though free-riding is frequent ([Thöni and Volk 2018](https://doi.org/10.1016/j.econlet.2018.06.022)). Punishment helps only alongside strong norms of cooperation: in some of the 16 groups studied, punishing those who cooperated cancelled the benefit ([Herrmann et al. 2008](https://doi.org/10.1126/science.1153808)) | **H** |
| 25 | Emergency powers leave a trace ([v0.54](estudio_v54.md)) | That less power is withdrawn than was added (`r < e`) | In sixty democracies between 1974 and 2016, democratic decline was 75% more likely under a state of emergency ([Lührmann and Rooney 2021](https://doi.org/10.5129/001041521X16004520146485)). It is an association, not proof of the cause. Some powers are never withdrawn: the US national emergency over Iran, declared in 1979, was extended again in 2026 ([Federal Register 2026](https://www.federalregister.gov/documents/2026/11/05/2026-22685/continuation-of-the-national-emergency-with-respect-to-iran)) | **H** |
| 26 | Debate corrects false ideas, and incitement needs a stronger brake ([v0.47](estudio_v47.md)) | That argument reduces the belief, but does not stop an imminent attack | In four countries, fact-checks reduced false beliefs, and most effects were still visible more than two weeks later ([Porter and Wood 2021](https://doi.org/10.1073/pnas.2104235118)). A radio station that encouraged killing accounts for about 10% of the violence in the Rwandan genocide, some 51,000 perpetrators ([Yanagizawa-Drott 2014](https://doi.org/10.1093/qje/qju020)) | **H** |
| 27 | Taking everything from a debtor ruins their ability to recover ([v0.51](estudio_v51.md)) | That seizure below the vital minimum lowers future income | Bankruptcy protection in the US raised annual earnings by $5,562 and cut five-year mortality by 1.2 points, mainly because those refused protection got worse ([Dobbie and Song 2015](https://doi.org/10.1257/aer.20130612)). It does not show that creditors recover more | **H** |
| 28 | Charging for land alone does not discourage building ([v0.56](study_v56.md)) | That the charge leaves the gain from improving unchanged | Two studies of Danish land taxes find that they do not distort decisions ([Høj et al. 2018](https://doi.org/10.1111/1475-5890.12163)) and do not change housing development ([Nielsson et al. 2024](https://ckwroblewski.github.io/research/LVT_draft.pdf)). They disagree on who pays: the owner at the time, or also tenants and later buyers | **H** |
| 29 | Nobody can yet verify who feels ([v0.18](estudio_v18.md), [v0.55](study_v55.md)) | That the doubt persists | A joint test of two leading theories with 256 people challenged both ([Cogitate Consortium 2025](https://doi.org/10.1038/s41586-025-08888-1)). A review of several theories suggests that "no current AI systems are conscious" and sees no obvious technical barrier to building systems that meet its indicators ([Butlin et al. 2023](https://arxiv.org/abs/2308.08708)) | **H** |
| 30 | Whoever holds most of the computing power can rewrite an open ledger ([v0.49](estudio_v49.md)) | That security depends on an honest majority | Attacks have happened on chains with little computing power, such as Bitcoin Gold. None was known on Bitcoin by February 2020, although four groups of miners already controlled most of its computing power ([Moroz et al. 2020](https://arxiv.org/abs/2002.10736)) | **H** |

### Value premises

Data cannot prove a value. They show how widely it is shared, and agreement is a clue only if its origin tracks the truth ([v0.26](estudio_v26.md)).

| Premise | What people think or do | What follows for the study |
|---|---|---|
| Some things are good or bad independently of opinion ([v0.28](estudio_v28.md)) | Among philosophers, 62% lean towards moral realism and 26% towards anti-realism ([Bourget and Chalmers 2023](https://doi.org/10.3998/phimp.2109)) | The question is still open |
| N1: whoever feels matters | 84% of Europeans want farmed animals better protected in their country ([European Commission 2023](https://europa.eu/eurobarometer/surveys/detail/2996)). In six studies, most people put humans first even when the animal was described as equal or superior in mental capacity ([Caviola et al. 2022](https://doi.org/10.1016/j.cognition.2022.105139)) | Protecting is widely shared. Equal weight is not |
| N2: no privileges by name | In 60 countries, people divided a hypothetical sum between a stranger and someone closer to them. The average share for the stranger ranged from about 26% in China, India, and Israel to 46% in Ethiopia ([Cappelen et al. 2025](https://doi.org/10.1257/aer.20230038)) | Strict impartiality is rare. The study admits partiality only with one's own means ([v0.36](estudio_v36.md), [v0.41](estudio_v41.md)) |
| N3: nobody is used for the ends of others | In 42 countries, sacrificing one person to save more is accepted on average by 81% when a trolley is diverted, and by 51% when the person is pushed ([Awad et al. 2020](https://doi.org/10.1073/pnas.1911517117)) | The order is the same in every country. The limit is not |
| N4: an agreement must be understood and free | Most laypeople think that consent is compatible with fraud ([Sommers 2020](https://yalelawjournal.org/index.php/article/commonsense-consent)). When asked, 100 of 103 people handed over their unlocked phone, and telling people that they could refuse did not significantly change it ([Sommers and Bohns 2019](https://yalelawjournal.org/article/the-voluntariness-of-voluntary-consent)) | N4 asks for more than common intuition. Announcing a right to refuse is not enough to make consent free |
| N5: limited defense | The Rome Statute excludes the criminal responsibility of whoever reasonably defends themselves or others against an imminent and unlawful use of force, in proportion to the danger ([Rome Statute 1998](https://www.public.law/world/rome_statute/article_31_grounds_for_excluding_criminal_responsibility)) | The limits of N5 coincide with those of international law |
| Nobody owes the impossible ([v0.34](estudio_v34.md)) | Studies of ordinary judgment conflict, against ([Chituc et al. 2016](https://doi.org/10.1016/j.cognition.2016.01.013)) and in favor ([Kurthy et al. 2017](https://doi.org/10.1371/journal.pone.0175206)) | It remains a premise, not a fact about how people speak |
| Blame looks at intention, and repair at harm ([v0.38](estudio_v38.md)) | In ten societies, the weight of intentions varied greatly, and in some cases they played no role ([Barrett et al. 2016](https://doi.org/10.1073/pnas.1522070113)) | Separating the two is a proposal, not a universal intuition |
| Care without adding people up ([v0.36](estudio_v36.md), [v0.53](estudio_v53.md)) | In experiments, groups reached agreement, strongly rejected looking only at whoever is worst off, and mostly chose the highest average with a guaranteed floor ([Frohlich et al. 1987](https://doi.org/10.2307/2111285)) | This supports the common floor, not *leximin* |
| Cooperating is good ([v0.36](estudio_v36.md)) | It was judged good in 961 of 962 observations from 60 societies ([Curry et al. 2019](https://doi.org/10.1086/701478)) | The same list includes respecting superiors, in 133 of 133. The study does not accept that as a source of authority ([v0.33](estudio_v33.md)) |

**Not examined.** The premises about operators of AI systems ([v0.52](estudio_v52.md)) and about degrees of severity ([v0.10](estudio_v10.md)–[v0.16](estudio_v16.md)).

## 7. Enumerations

`pruebas_v57.py` checks the four models exhaustively within finite bounds, using only the Python standard library. It also checks that the register is consistent with its sources. [Enumerations](pruebas_v57.py)

- **Claim strength.** Checked `1,275` partial samples of up to seven cases, completed in every way with up to four more: `248` settle the tendency in favor, `380` settle it against, and `647` leave it open. Majority voting cycles in `12/216` profiles of three voters and in `540/7,776` profiles of five.
- **System-wide oversight.** Both outcomes are equilibria in all `84` payoff triples examined. Checked `4,444` systems of citizen and watchers (`624` with every watcher captured), with `5,016` laws opaque to the citizen but covered by a watcher. After capturing any one owner, `9,174` of `43,392` laws beyond the citizen stay covered, and `1,395` systems with a single owner fall back to the citizen.
- **Trust.** Checked `11,715` groups of up to five people. Trust pays in `5,442`, in `2,865` of them with someone who gives nothing back, and every act is safe in `1,789`. Of `144` pairs of cost and value, `55` admit a promise that gains both sides.
- **Gradual harm.** Checked `136` threshold cases and `126` gradual curves, with `1,890` reductions that always help, `630` loads on which two tolerances disagree, and `420` tolerances exceeded by acts tolerable one by one. `12,183` shared limits bound the harm under both readings.
- **Register.** Checked `30` premises (`10` hold, `16` in part, `4` not a general rule) and `70` sources: `17` read in full or in the relevant part, `48` as abstracts, and `5` through another page. This checks the document, not the truth of the sources.

## 8. What changes in the study

No theorem or file from `v0.4` to `v0.56` changes. The front pages and the syntheses are corrected where they claimed more than was proved:

- Above the clarity ceiling, power *can* be captured. It used to say that it gets captured.
- A weak fine *can* worsen compliance. It used to say that it destroys it.
- Deciding locally works better *if* those nearby know more. The data on real programs are mixed.
- Majority voting can go round in circles, but in real elections it almost never does.
- A shared resource may have a threshold or wear down from the first act. It needs a shared limit in both cases.

On the three-zone map ([v0.42](estudio_v42.md)):

- **Objective zone:** what a datum can and cannot settle, the limits of oversight, and the conditions under which trust and shared limits work.
- **Overlap zone:** how much gradual harm to accept, how many independent watchers to pay for, and which reading of the ceiling to adopt while the data do not decide.
- **Subjective zone:** whom to trust without a promise when only one's own means are at stake.

**What remains open.** How to measure what a citizen, a newspaper, or a court can check. Whether the results obtained in a few countries hold elsewhere. Whether a large society does better without a State: in Somalia, 14 of 18 indicators improved after the government collapsed, but the author warns that this does not establish the cause ([Leeson 2007](https://doi.org/10.1016/j.jce.2007.10.001)).

## 9. New assumptions

The register from [v0.9](estudio_v09.md#7-registro-de-supuestos) and the additions from v0.10 to [v0.56](study_v56.md#8-new-assumptions) remain in effect. These rows are added.

| Assumption | Class | Origin | When dropped or varied |
|---|---|---|---|
| Three strengths of claim (`siempre`, `puede`, `suele`) over finite lists, and profiles of three voters with strict rankings | Representation | [v0.57](../lean/Estudio_v57/ClaimStrengthAndEvidence.lean) | With ties or other ways of measuring "usually", the exact margins change. One failure still refutes `siempre`. [`fuerza_de_la_afirmacion_y_datos`](../lean/Estudio_v57/ClaimStrengthAndEvidence.lean) |
| Watchers with a capacity, reliable or captured, and with an owner | Alternative hypothesis to the citizen's ceiling of v0.46 | [v0.57](../lean/Estudio_v57/SystemWideOversight.lean) | With every watcher captured, or with a single captured owner, the ceiling of v0.46 returns. Without recall, collusion remains. [`vigilancia_de_todo_el_sistema`](../lean/Estudio_v57/SystemWideOversight.lean) |
| Each person gives back their own amount | Weakens the premise of v0.24 | [v0.57](../lean/Estudio_v57/TrustWithoutEnforcement.lean) | If nobody gives anything back, the result of v0.24 returns. Without an accepted promise, the overall gain protects no particular case. [`confiar_sin_promesa`](../lean/Estudio_v57/TrustWithoutEnforcement.lean) |
| Harm that grows with each unit, and tolerance chosen by each society | Alternative hypothesis to the threshold of v0.43 | [v0.57](../lean/Estudio_v57/GradualHarm.lean) | With a threshold there is a harmless load, the same for everyone. Without growth, adding up tolerable acts need not exceed the tolerance. [`dano_gradual_y_umbral`](../lean/Estudio_v57/GradualHarm.lean) |

## 10. Interlocutors

| Study result | Interlocutor | Relation |
|---|---|---|
| One failure refutes a general claim and no sample proves it (v0.57) | Popper, via [Thornton 2026, §§ 3–4](https://plato.stanford.edu/entries/popper/) | The module proves the logical part. The register follows the practical warning: no verdict rests on a single observation taken as beyond doubt. |
| Capture is possible, not forced, and independent watchers raise the ceiling (v0.57) | [Holcombe and Boudreaux 2015](https://doi.org/10.1007/s11127-015-0263-x); [Gao et al. 2020](https://doi.org/10.1016/j.jfineco.2019.06.003); v0.40, v0.46, v0.53 | The data agree with the direction of v0.46, not with its inevitability. The press works as a watcher whose loss has a cost. |
| Trust can pay without a promise (v0.57) | [Cohn et al. 2019](https://doi.org/10.1126/science.aau8712); [Johnson and Mislin 2011](https://doi.org/10.1016/j.joep.2011.05.007); v0.24 | Refutes the premise of v0.24 as a general rule and preserves its role as a guarantee in each case. |
| A shared limit is needed with or without a threshold (v0.57) | [Hillebrand et al. 2020](https://doi.org/10.1038/s41559-020-1256-9); [Lade et al. 2021](https://doi.org/10.1038/s41559-021-01481-5); v0.43, v0.50 | The two sides disagree on whether thresholds can be detected. The conclusion that the study needs does not depend on who is right. |

## 11. Balance

Release v0.57 changes no proof. It changes how the proofs may be read. **Most premises of the study are possibilities or tendencies with conditions, not laws about how people and States always behave. Where the data contradict a general rule, the theorem survives as a warning about what can happen, and four new proofs show what can be concluded without that rule. In the model, independent watchers can prevent capture. Trust can pay without being demanded. A shared limit is needed even if there is no point of collapse.**

## Sources

Each entry ends with how it was read: *full text* (complete or in the relevant part), *abstract*, or *secondary* (the figures come from another page that describes it).

- Awad, E., Dsouza, S., Shariff, A., Rahwan, I., and Bonnefon, J.-F. (2020). "Universals and Variations in Moral Decisions Made in 42 Countries by 70,000 Participants." *PNAS* 117 (5): 2332–2337. [DOI 10.1073/pnas.1911517117](https://doi.org/10.1073/pnas.1911517117) [full text]
- Barbaro, S., and Kurella, A.-S. (2025). "On the Prevalence of Condorcet's Paradox." Gutenberg School of Management and Economics, Discussion Paper 2501. [Link](https://download.uni-mainz.de/RePEc/pdf/Discussion_Paper_2501.pdf) [full text]
- Barrett, H. C., et al. (2016). "Small-Scale Societies Exhibit Fundamental Variation in the Role of Intentions in Moral Judgment." *PNAS* 113 (17): 4688–4693. [DOI 10.1073/pnas.1522070113](https://doi.org/10.1073/pnas.1522070113) [abstract]
- Baugus, B., and Bose, F. (2015). "Sunset Legislation in the States: Balancing the Legislature and the Executive." Mercatus Center. Read through the publisher's summary. [Link](https://www.mercatus.org/research/research-papers/sunset-legislation-states-balancing-legislature-and-executive) [secondary]
- Bednarczuk, M. E. (2022). "The 'Budget-Maximizing Bureaucrat' Around the World: The Budgetary Preferences of Public Employees Across Countries." *Public Finance and Management* 21 (1): 1–29. [DOI 10.37808/pfm.21.1.1](https://doi.org/10.37808/pfm.21.1.1) [abstract]
- Benkard, C. L., Miller, N., and Yurukoglu, A. (2025). "The Rise of Market Power and the Macroeconomic Implications: Comment." NBER Working Paper 34513. [DOI 10.3386/w34513](https://doi.org/10.3386/w34513) [abstract]
- Bold, T., Kimenyi, M., Mwabu, G., Ng'ang'a, A., and Sandefur, J. (2018). "Experimental Evidence on Scaling Up Education Reforms in Kenya." *Journal of Public Economics* 168: 1–20. [DOI 10.1016/j.jpubeco.2018.08.007](https://doi.org/10.1016/j.jpubeco.2018.08.007) [abstract]
- Bourget, D., and Chalmers, D. J. (2023). "Philosophers on Philosophy: The 2020 PhilPapers Survey." *Philosophers' Imprint* 23. [DOI 10.3998/phimp.2109](https://doi.org/10.3998/phimp.2109). Figures read in a [published summary of the tables](https://www.lesswrong.com/posts/JTekFwz3rWjsirBbr/2020-philpapers-survey-results) [secondary]
- Bowles, S., and Polanía-Reyes, S. (2012). "Economic Incentives and Social Preferences: Substitutes or Complements?" *Journal of Economic Literature* 50 (2): 368–425. [DOI 10.1257/jel.50.2.368](https://doi.org/10.1257/jel.50.2.368) [abstract]
- Butlin, P., Long, R., et al. (2023). "Consciousness in Artificial Intelligence: Insights from the Science of Consciousness." arXiv:2308.08708. [Link](https://arxiv.org/abs/2308.08708) [abstract]
- Cappelen, A. W., Enke, B., and Tungodden, B. (2025). "Universalism: Global Evidence." *American Economic Review* 115 (1): 43–76. [DOI 10.1257/aer.20230038](https://doi.org/10.1257/aer.20230038). Country figures read in an [earlier draft](https://www.lse.ac.uk/Economic-History/Assets/Documents/Workshops/HistoryCultureandPopularBeliefs/Enke.pdf) [full text]
- Caviola, L., Schubert, S., Kahane, G., and Faber, N. S. (2022). "Humans First: Why People Value Animals Less than Humans." *Cognition* 225: 105139. [DOI 10.1016/j.cognition.2022.105139](https://doi.org/10.1016/j.cognition.2022.105139) [abstract]
- Chen, C., and Ganapati, S. (2023). "Do Transparency Mechanisms Reduce Government Corruption? A Meta-Analysis." *International Review of Administrative Sciences* 89 (1): 257–272. [DOI 10.1177/00208523211033236](https://doi.org/10.1177/00208523211033236) [abstract]
- Chituc, V., Henne, P., Sinnott-Armstrong, W., and De Brigard, F. (2016). "Blame, Not Ability, Impacts Moral 'Ought' Judgments for Impossible Actions: Toward an Empirical Refutation of 'Ought' Implies 'Can'." *Cognition* 150: 20–25. [DOI 10.1016/j.cognition.2016.01.013](https://doi.org/10.1016/j.cognition.2016.01.013) [abstract]
- Cogitate Consortium, Ferrante, O., et al. (2025). "Adversarial Testing of Global Neuronal Workspace and Integrated Information Theories of Consciousness." *Nature* 642: 133–142. [DOI 10.1038/s41586-025-08888-1](https://doi.org/10.1038/s41586-025-08888-1) [abstract]
- Cohn, A., Maréchal, M. A., Tannenbaum, D., and Zünd, C. L. (2019). "Civic Honesty Around the Globe." *Science* 365 (6448): 70–73. [DOI 10.1126/science.aau8712](https://doi.org/10.1126/science.aau8712). Rates read in the [University of Michigan account](https://www.si.umich.edu/news/moral-concerns-override-desire-profit-finding-lost-wallet), and the three countries with larger sums in [NOVA](https://www.pbs.org/wgbh/nova/article/lost-wallet-civic-honesty) [secondary]
- Coviello, D., and Gagliarducci, S. (2017). "Tenure in Office and Public Procurement." *American Economic Journal: Economic Policy* 9 (3): 59–105. [DOI 10.1257/pol.20150426](https://doi.org/10.1257/pol.20150426) [abstract]
- Cox, M., Arnold, G., and Villamayor Tomás, S. (2010). "A Review of Design Principles for Community-Based Natural Resource Management." *Ecology and Society* 15 (4): 38. [DOI 10.5751/ES-03704-150438](https://doi.org/10.5751/ES-03704-150438) [abstract]
- Cummins, J. D., Phillips, R. D., and Weiss, M. A. (2001). "The Incentive Effects of No-Fault Automobile Insurance." *The Journal of Law and Economics* 44 (2): 427–464. [DOI 10.1086/322818](https://doi.org/10.1086/322818) [abstract]
- Curry, O. S., Mullins, D. A., and Whitehouse, H. (2019). "Is It Good to Cooperate? Testing the Theory of Morality-as-Cooperation in 60 Societies." *Current Anthropology* 60 (1): 47–69. [DOI 10.1086/701478](https://doi.org/10.1086/701478) [full text]
- Dahis, R., Mattsson, M., and Sales, N. (2025). "Reelection Incentives and Corruption: Revisiting the Evidence with LLM-Classified Audit Reports." Working paper. [Link](https://www.ricardodahis.com/papers/Dahis,%20Mattsson,%20Sales%20-%20Reelection%20Incentives%20and%20Corruption.pdf) [abstract]
- De Loecker, J., Eeckhout, J., and Unger, G. (2020). "The Rise of Market Power and the Macroeconomic Implications." *The Quarterly Journal of Economics* 135 (2): 561–644. [DOI 10.1093/qje/qjz041](https://doi.org/10.1093/qje/qjz041) [abstract]
- DellaVigna, S., and Linos, E. (2022). "RCTs to Scale: Comprehensive Evidence from Two Nudge Units." *Econometrica* 90 (1): 81–116. [DOI 10.3982/ECTA18709](https://doi.org/10.3982/ECTA18709) [abstract]
- Dobbie, W., and Song, J. (2015). "Debt Relief and Debtor Outcomes: Measuring the Effects of Consumer Bankruptcy Protection." *American Economic Review* 105 (3): 1272–1311. [DOI 10.1257/aer.20130612](https://doi.org/10.1257/aer.20130612) [abstract]
- Dunning, T., Grossman, G., Humphreys, M., Hyde, S. D., McIntosh, C., Nellis, G., et al. (2019). "Voter Information Campaigns and Political Accountability: Cumulative Findings from a Preregistered Meta-Analysis of Coordinated Trials." *Science Advances* 5 (7): eaaw2612. [DOI 10.1126/sciadv.aaw2612](https://doi.org/10.1126/sciadv.aaw2612) [full text]
- Durevall, D., and Henrekson, M. (2011). "The Futile Quest for a Grand Explanation of Long-Run Government Expenditure." *Journal of Public Economics* 95 (7–8): 708–722. [DOI 10.1016/j.jpubeco.2011.02.004](https://doi.org/10.1016/j.jpubeco.2011.02.004). Abstract quoted from the [working paper](https://www.ifn.se/wfiles/wp/wp818.pdf) [abstract]
- European Commission (2023). *Attitudes of Europeans Towards Animal Welfare*. Special Eurobarometer 533. Figures read in press accounts. [Link](https://europa.eu/eurobarometer/surveys/detail/2996) [secondary]
- *Federal Register* (2026). "Continuation of the National Emergency With Respect to Iran." Notice of November 3, 2026. 91 FR 69947. [Link](https://www.federalregister.gov/documents/2026/11/05/2026-22685/continuation-of-the-national-emergency-with-respect-to-iran) [full text]
- Ferraz, C., and Finan, F. (2011). "Electoral Accountability and Corruption: Evidence from the Audits of Local Governments." *American Economic Review* 101 (4): 1274–1311. [DOI 10.1257/aer.101.4.1274](https://doi.org/10.1257/aer.101.4.1274) [abstract]
- Frohlich, N., Oppenheimer, J. A., and Eavey, C. L. (1987). "Choices of Principles of Distributive Justice in Experimental Groups." *American Journal of Political Science* 31 (3): 606. [DOI 10.2307/2111285](https://doi.org/10.2307/2111285) [abstract]
- Gao, P., Lee, C., and Murphy, D. (2020). "Financing Dies in Darkness? The Impact of Newspaper Closures on Public Finance." *Journal of Financial Economics* 135 (2): 445–467. [DOI 10.1016/j.jfineco.2019.06.003](https://doi.org/10.1016/j.jfineco.2019.06.003) [abstract]
- Gelman, A., Silver, N., and Edlin, A. (2012). "What Is the Probability Your Vote Will Make a Difference?" *Economic Inquiry* 50 (2): 321–326. [DOI 10.1111/j.1465-7295.2010.00272.x](https://doi.org/10.1111/j.1465-7295.2010.00272.x) [abstract]
- Gneezy, U., and Rustichini, A. (2000). "A Fine Is a Price." *The Journal of Legal Studies* 29 (1): 1–17. [DOI 10.1086/468061](https://doi.org/10.1086/468061) [full text]
- Golman, R., Hagmann, D., and Loewenstein, G. (2017). "Information Avoidance." *Journal of Economic Literature* 55 (1): 96–135. [DOI 10.1257/jel.20151245](https://doi.org/10.1257/jel.20151245) [abstract]
- Gratton, G., Guiso, L., Michelacci, C., and Morelli, M. (2021). "From Weber to Kafka: Political Instability and the Overproduction of Laws." *American Economic Review* 111 (9): 2964–3003. [DOI 10.1257/aer.20190672](https://doi.org/10.1257/aer.20190672) [abstract]
- Herby, J., and Andersen, L. (2023). "A Regulatory Budget Could Grow the Danish GDP by 13.8%." CEPOS, a think tank. [Link](https://www.epicenternetwork.eu/wp-content/uploads/2023/12/A-regulatory-budget-could-grow-the-Danish-GDP-by-13.8.pdf) [full text]
- Herrmann, B., Thöni, C., and Gächter, S. (2008). "Antisocial Punishment Across Societies." *Science* 319 (5868): 1362–1367. [DOI 10.1126/science.1153808](https://doi.org/10.1126/science.1153808) [abstract]
- Hillebrand, H., Donohue, I., Harpole, W. S., et al. (2020). "Thresholds for Ecological Responses to Global Change Do Not Emerge from Empirical Data." *Nature Ecology & Evolution* 4: 1502–1509. [DOI 10.1038/s41559-020-1256-9](https://doi.org/10.1038/s41559-020-1256-9) [abstract]
- Høj, A. K., Jørgensen, M. R., and Schou, P. (2018). "Land Tax Changes and Full Capitalisation." *Fiscal Studies* 39 (2): 365–380. [DOI 10.1111/1475-5890.12163](https://doi.org/10.1111/1475-5890.12163) [abstract]
- Holcombe, R. G., and Boudreaux, C. J. (2015). "Regulation and Corruption." *Public Choice* 164: 75–85. [DOI 10.1007/s11127-015-0263-x](https://doi.org/10.1007/s11127-015-0263-x) [abstract]
- Isaac, R. M., Walker, J. M., and Williams, A. W. (1994). "Group Size and the Voluntary Provision of Public Goods." *Journal of Public Economics* 54 (1): 1–36. [DOI 10.1016/0047-2727(94)90068-X](https://doi.org/10.1016/0047-2727%2894%2990068-X) [abstract]
- Jensen, R. (2007). "The Digital Provide: Information (Technology), Market Performance, and Welfare in the South Indian Fisheries Sector." *The Quarterly Journal of Economics* 122 (3): 879–924. [DOI 10.1162/qjec.122.3.879](https://doi.org/10.1162/qjec.122.3.879) [abstract]
- Johnson, N. D., and Mislin, A. A. (2011). "Trust Games: A Meta-Analysis." *Journal of Economic Psychology* 32 (5): 865–889. [DOI 10.1016/j.joep.2011.05.007](https://doi.org/10.1016/j.joep.2011.05.007). Averages read in Table 1 of an [earlier draft](https://www.mercatus.org/media/45726/download) with 84 replications [full text]
- Kholodilin, K. A. (2024). "Rent Control Effects Through the Lens of Empirical Research: An Almost Complete Review of the Literature." *Journal of Housing Economics* 63: 101983. [DOI 10.1016/j.jhe.2024.101983](https://doi.org/10.1016/j.jhe.2024.101983) [abstract]
- Kremer, M. (1993). "Population Growth and Technological Change: One Million B.C. to 1990." *The Quarterly Journal of Economics* 108 (3): 681–716. [DOI 10.2307/2118405](https://doi.org/10.2307/2118405) [abstract]
- Kurthy, M., Lawford-Smith, H., and Sousa, P. (2017). "Does Ought Imply Can?" *PLOS ONE* 12 (4): e0175206. [DOI 10.1371/journal.pone.0175206](https://doi.org/10.1371/journal.pone.0175206) [abstract]
- Lade, S. J., Wang-Erlandsson, L., Staal, A., and Rocha, J. C. (2021). "Empirical Pressure-Response Relations Can Benefit Assessment of Safe Operating Spaces." *Nature Ecology & Evolution* 5: 1078–1079. [DOI 10.1038/s41559-021-01481-5](https://doi.org/10.1038/s41559-021-01481-5) [full text]
- Leeson, P. T. (2007). "Better Off Stateless: Somalia Before and After Government Collapse." *Journal of Comparative Economics* 35 (4): 689–710. [DOI 10.1016/j.jce.2007.10.001](https://doi.org/10.1016/j.jce.2007.10.001) [full text]
- Levenstein, M. C., and Suslow, V. Y. (2006). "What Determines Cartel Success?" *Journal of Economic Literature* 44 (1): 43–95. [DOI 10.1257/002205106776162681](https://doi.org/10.1257/002205106776162681) [abstract]
- Loughran, D. S. (2001). *The Effect of No-Fault Automobile Insurance on Driver Behavior and Automobile Accidents in the United States*. RAND, MR-1384. [Link](https://www.rand.org/pubs/monograph_reports/MR1384.html) [abstract]
- Lührmann, A., and Rooney, B. (2021). "Autocratization by Decree: States of Emergency and Democratic Decline." *Comparative Politics* 53 (4): 617–649. [DOI 10.5129/001041521X16004520146485](https://doi.org/10.5129/001041521X16004520146485) [abstract]
- Mansuri, G., and Rao, V. (2012). *Localizing Development: Does Participation Work?* World Bank. [DOI 10.1596/978-0-8213-8256-1](https://doi.org/10.1596/978-0-8213-8256-1). Findings read in [de Gramont (2013)](https://carnegieendowment.org/posts/2013/08/rethinking-participatory-development-from-critique-to-better-practice) [secondary]
- McMichael, B. J., Van Horn, R. L., and Viscusi, W. K. (2019). "'Sorry' Is Never Enough: How State Apology Laws Fail to Reduce Medical Malpractice Liability Risk." *Stanford Law Review* 71: 341. [Link](https://ir.vanderbilt.edu/handle/1803/17223) [abstract]
- Metcalf, C., Satterthwaite, E. A., Dillbary, J. S., and Stoddard, B. (2020). "Is a Fine Still a Price? Replication as Robustness in Empirical Legal Studies." *International Review of Law and Economics* 63: 105906. [DOI 10.1016/j.irle.2020.105906](https://doi.org/10.1016/j.irle.2020.105906) [abstract]
- Millward-Hopkins, J., Steinberger, J. K., Rao, N. D., and Oswald, Y. (2020). "Providing Decent Living with Minimum Energy: A Global Scenario." *Global Environmental Change* 65: 102168. [DOI 10.1016/j.gloenvcha.2020.102168](https://doi.org/10.1016/j.gloenvcha.2020.102168) [abstract]
- Moroz, D. J., Aronoff, D. J., Narula, N., and Parkes, D. C. (2020). "Double-Spend Counterattacks: Threat of Retaliation in Proof-of-Work Systems." arXiv:2002.10736. [Link](https://arxiv.org/abs/2002.10736) [full text]
- Nielsson, U., Wroblewski, C., and Yding, A. (2024). "The Incidence and Efficiency of Land Value Taxation." Working paper. [Link](https://ckwroblewski.github.io/research/LVT_draft.pdf) [abstract]
- Olken, B. A. (2007). "Monitoring Corruption: Evidence from a Field Experiment in Indonesia." *Journal of Political Economy* 115 (2): 200–249. [DOI 10.1086/517935](https://doi.org/10.1086/517935) [abstract]
- Porter, E., and Wood, T. J. (2021). "The Global Effectiveness of Fact-Checking: Evidence from Simultaneous Experiments in Argentina, Nigeria, South Africa, and the United Kingdom." *PNAS* 118 (37): e2104235118. [DOI 10.1073/pnas.2104235118](https://doi.org/10.1073/pnas.2104235118) [abstract]
- Rhode, P. W., and Strumpf, K. S. (2003). "Assessing the Importance of Tiebout Sorting: Local Heterogeneity from 1850 to 1990." *American Economic Review* 93 (5): 1648–1677. [DOI 10.1257/000282803322655482](https://doi.org/10.1257/000282803322655482) [abstract]
- Robbennolt, J. K. (2003). "Apologies and Legal Settlement: An Empirical Examination." *Michigan Law Review* 102 (3): 460. [DOI 10.2307/3595367](https://doi.org/10.2307/3595367) [abstract]
- *Rome Statute of the International Criminal Court* (1998), art. 31 (1) (c). [Link](https://www.public.law/world/rome_statute/article_31_grounds_for_excluding_criminal_responsibility) [full text]
- Sommers, R. (2020). "Commonsense Consent." *Yale Law Journal* 129: 2232. [Link](https://yalelawjournal.org/index.php/article/commonsense-consent) [abstract]
- Sommers, R., and Bohns, V. K. (2019). "The Voluntariness of Voluntary Consent: Consent Searches and the Psychology of Compliance." *Yale Law Journal* 128. [Link](https://yalelawjournal.org/article/the-voluntariness-of-voluntary-consent) [full text]
- Thöni, C., and Volk, S. (2018). "Conditional Cooperation: Review and Refinement." *Economics Letters* 171: 37–40. [DOI 10.1016/j.econlet.2018.06.022](https://doi.org/10.1016/j.econlet.2018.06.022) [abstract]
- Thornton, S. (2026 [1997]). "Karl Popper." *Stanford Encyclopedia of Philosophy*. [Link](https://plato.stanford.edu/entries/popper/) [full text]
- Transparency International (2026). *Corruption Perceptions Index 2025*. [Link](https://images.transparencycdn.org/images/CPI-2025-Report-EN.pdf) [full text]
- US Department of Justice (1996). "Archer Daniels Midland Co. to Plead Guilty and Pay $100 Million for Role in Two International Price-Fixing Conspiracies." Press release, October 15, 1996. [Link](https://www.justice.gov/archive/atr/public/press_releases/1996/0988.htm) [full text]
- van Rooij, B. (2021). "Do People Know the Law? Empirical Evidence about Legal Knowledge and Its Implications for Compliance." In B. van Rooij and D. D. Sokol (eds.), *The Cambridge Handbook of Compliance*, pp. 467–488. Cambridge University Press. [DOI 10.1017/9781108759458.032](https://doi.org/10.1017/9781108759458.032) [abstract]
- Yanagizawa-Drott, D. (2014). "Propaganda and Conflict: Evidence from the Rwandan Genocide." *The Quarterly Journal of Economics* 129 (4): 1947–1994. [DOI 10.1093/qje/qju020](https://doi.org/10.1093/qje/qju020) [abstract]
