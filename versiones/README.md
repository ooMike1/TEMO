# Release history · Machine-Verified Ethics

Summary of each release of this formal, machine-verified study of ethics, from newest to oldest. The [synthesis](../SYNTHESIS.md) gathers the current state, and the [README](../README.md) explains how to verify everything. Detailed write-ups, audits, Python checks, and Lean sources for `v0.4`–`v0.54` remain preserved in Spanish, while new releases from `v0.55` onward use English.

Each entry opens with a question and its answer in plain words. The paragraph below it is the technical summary.

**v0.63 · Does talking like a person show that one feels?** No. Passing the Turing test does not prove it, and failing does not prove the opposite: a baby would fail. What counts is signs that were not imitated.

The [v0.63 study](study_v63.md) asks whether the test that Alan Turing proposed in 1950 can be used for consciousness. It starts from a short answer, tests each sentence, and corrects two. Three modules prove what follows. First, passing is a proof exactly when nobody could pass without feeling, and failing is a proof of absence exactly when nobody who feels could fail; the two are independent, and, under the symmetry of [v0.18](estudio_v18.md), no test that looks only at what can be seen proves either. Protecting only those who pass would leave out five of the six beings that v0.18 protects. Second, in one group passing counts in favour exactly when failing counts against, and where everybody passes, or everybody fails, the test says nothing. When people are put together with machines that learned to talk by imitation, the test says nothing within either group; in the whole, passing counts in favour exactly when people pass more often than the machines that do not feel, and against when they pass less often. So the better the imitation, the less the test says in favour, and all its strength comes from the origin of the being. Third, with the levels of [v0.55](study_v55.md), passing or failing with imitated speech leaves the care owed where it was, and speech of one's own would count. That something could pass without feeling is an assumption, not a result. v0.18, v0.55 and N1–N5 do not change.

**v0.62 · What makes a society just?** Four things: nobody lays a burden on another without a valid reason, harm is repaired, everyone has enough opportunities to be able to say no, and other societies are respected. Beyond that, each society decides.

The [v0.62 study](study_v62.md) gives one definition of justice in place of three that did not fit together, tests it on the same cases as its rivals, and asks whether the society of [v0.42](estudio_v42.md) is just. The earlier definitions were impartial principles ([v0.4](estudio_v04.md)), no force without consent ([v0.36](estudio_v36.md)), and full repair ([v0.39](estudio_v39.md)). Five modules prove what the new one does. First, the four points can be met together, none of them is redundant, and changing who is who never changes the verdict. Second, seven definitions are compared on 18 cases: the sum of well-being, the worst-off person, no force, no force with defence and repair, swapped places, the new one, and the new one with care for whoever cannot decide. The sum accepts sacrificing one person, the worst-off criterion by itself forbids helping one's own with one's own means, no force accepts «take it or be left without what is vital», and swapped places lets R. M. Hare's fanatic through. The study chose the cases, and four of them do not rest on its premises. Third, the minimum of opportunities is a new premise: part of it already follows from valid agreements, a minimum that each society could set at zero would ask for nothing, and equal opportunities for all would forbid a family to help its own. Fourth, any threshold of what is obligatory is compatible with justice, and respect for other societies, which is the first point applied to outsiders, does not depend on anyone's threshold. Fifth, the two pieces of the society of v0.42 that could be translated, what the shared fund charges and how a victim is paid, meet points 1, 2 and 4; in that part it is just if and only if its members can say no, which its framework does not settle. By this definition, a society that abandons an adult who cannot cope is not unjust but lacking in solidarity; the study says so openly, and says what whoever disagrees would have to add. The 15 READMEs are rewritten so that they can be understood on their own. The [audit](audit_v62.md) identifies the premises and scope of each result. The [log](results_v62.txt) preserves the full execution of `./verificar.sh`. This release adds 6 theorems to the previous 596. [Python checks](pruebas_v62.py) · [Lean](../lean/Estudio_v62.lean)

**v0.61 · Does the language change the conclusions?** Three results change when the key words are read in every sense that dictionaries give them. The study compares seven languages.

The [v0.61 study](study_v61.md) asks whether the language changes the conclusions. The study fixes what its key words mean, but a reader may take the ordinary sense of the word in their own dictionary. A register of 209 rows from seven dictionaries shows that ten words change meaning from one language to another; each result is read with the word its own sentence uses in each language. Six modules prove what follows. First, a general theorem says what the broad reading of a word with several senses does, by the place the word has in the premise, and why results proved for any meaning cannot change. Second, read broadly, «ought implies can» no longer rules out impossible duties in five of the seven languages, where the word for «can» also means «to be allowed»; the dictionaries define the Spanish *poder* and the Chinese 能 only as «able», and there the result holds. Everyday Spanish also uses *poder* to give permission, a sense the Real Academia does not list for the verb; counting it, Spanish would join the other five. Third, in Spanish, Catalan and French, voluntary care toward every being «with consciousness» read broadly also reaches beings that follow norms and feel nothing. Fourth, clashing titles of «authority» make a morality incoherent only when authority means command, which the German *Autorität* never does. Two more results would change only with another wording or another reading of one entry: silence would count as consent in Catalan and French if the study worded it with «consent» rather than «acceptance», and «being able to do something does not give a right to do it» would be false in Catalan if *dret* also meant ability. Duty, force, State, justice and harm change what the sentences claim, but no result. Five dictionaries are quoted verbatim; the Real Academia and Merriam-Webster, read in a browser, are summarized with their sense numbers. An independent review before publication found that some results had been read with a word their own sentence does not use; the release corrects it. [Audit](audit_v61.md) · [Python checks](pruebas_v61.py) · [Verification log](results_v61.txt) · [Lean](../lean/Estudio_v61.lean)

**v0.60 · How big should a State be?** No size is best for everyone unless every aim that counts asks for the same one. What can be shown is which sizes to rule out.

The [v0.60 study](study_v60.md) asks which sizes of State can be ruled out. It is the last of three releases on the State. An evidence register with 72 published sources compares 20 factual questions: 5 are answered yes, 5 no, and 10 depend on conditions. Five modules prove what a best size would need, and what can be said without it. First, if each aim has one best size, a size is the only best one for some value that counts every aim if and only if some aim wants that size or less and some aim that size or more. A single size is left if and only if all the aims have the same best one, and some size always withstands every majority. With two measures, such as laws and spending, both things can fail. Second, for a single aim, data rule out a size if and only if they show a fall on the way to it, or a rise after it, larger than two errors. A single size is left only if its neighbors were tried. If the curve may have any shape, no untried size can be ruled out, and comparing two countries may rule out the size that is the best in both. Third, if functions do not depend on one another, a number `k` of functions out of `n` is not ruled out if and only if `gratuitas f ≤ k ∧ k + inutiles f ≤ n`, so what can be compared between the two ends is which functions, and not how many. If they do depend on one another, any set of numbers may be exactly what is not ruled out. Fourth, copies of a society need the same power and as many times the money, no share of income is the exact floor of two populations if there is a fixed cost, and a package of functions can collect at least as much without forcing anyone as its functions one by one, exactly as much if and only if somebody values each of them as little as whoever values it least. Fifth, limits bound how many functions fit if and only if no measure is left without a cap, and changing the way in which a function is carried out never makes it cheaper for people if it was already in its cheapest way. The overviews and syntheses now say why the right size is a band, what can be ruled out, and for whom. The [audit](audit_v60.md) identifies the premises and scope of each result. The [log](results_v60.txt) preserves the full execution of `./verificar.sh`. This release adds 5 theorems to the previous 586.

**v0.59 · Which State, and who pays for it?** Unless forcing people is useless or unnecessary, no State is the best for every value: it depends on what you put first. Different values can still agree on how any State should behave.

The [v0.59 study](study_v59.md) asks which State would be desirable under different values, who pays for it, whether it may ban its rivals, and whether the power must be a single one. It is the second of three releases on the State. An evidence register with 61 published sources compares 17 factual questions: 8 are answered yes, 3 no, and 6 depend on conditions. Five modules prove where the disagreement lies. First, an option is the only best one for some value that counts everything if and only if no other is at least as good in everything and better in something. One of three States (voluntary, protector, guarantor) is among the best for every value if and only if `(sinCubrir = 0 ∧ bajoMinimo = 0) ∨ (obligados = 0 ∧ (bajoMinimo = 0 ∨ obligadosMas = 0))`. If the four numbers are positive, the order of priorities decides, whatever their size. Second, when only each person knows what protection is worth to them, four things do not fit together: that everyone still enjoys it, that lying never pays, that nobody loses, and that a cost above `n * L` is covered. Dropping any of them leaves room for the other three, and an exemption never makes lying pay if and only if its substitute costs the same as the fee. Third, a cost can be covered without forcing anyone if and only if it does not exceed debts for harm, natural scarcity, the lowest value, and what conscience adds. The sanction that covers every case collects nothing, and two readings of N3 differ exactly on whoever takes part, gains at least what they pay, and has not accepted. Fourth, banning a protector lowers the number of victims if and only if it harms more people than it alone protects, and banning by conduct is at least as good as banning every rival. Fifth, some rule withstands any `t` failures if and only if there are more than `2 * t` hands, a divided power can cover gaps that no single controlled power covers, and two clashing laws can produce a third that nobody holds. Beyond the ceiling of the third module, three further premises stay as alternative hypotheses, without choosing among them. The [audit](audit_v59.md) identifies the premises and scope of each result. The [log](results_v59.txt) preserves the full execution of `./verificar.sh`. This release adds 5 theorems to the previous 581.

**v0.58 · When is a State needed?** Only when voluntary means leave more harm uncovered than a society is willing to accept. And the power that covers it is safe only if it can itself be kept under control.

The [v0.58 study](study_v58.md) asks when a State is needed. It is the first of three releases on the State. An evidence register with 61 published sources compares 15 factual questions: 2 speak for the need, 3 against it, and 10 depend on conditions. Five modules prove what the answer depends on. First, if the goal is that nobody gains by harming another, a power covers every case if and only if it reaches the largest gap left by voluntary means. Joining or copying societies does not raise that power, each unit of voluntary restraint saves one unit of it, and size matters only if the tolerance is a fixed number of cases instead of a share. Second, with a fixed reach of news, reputation is enough exactly below some size. If news reaches one person in `c`, `g * c < b * n` is enough at every size, and nested groups that answer for their members can cover any population if and only if `g < b * n`. Third, without an agreement, nobody contributing is the only stable state of a proportional good. A pledge with refund and bonus makes exactly `k` contributions the only stable state of either kind of good if `c < V k`, gathers nothing beyond that minimum, and fails if `V k < c`. Fourth, a common measure ends revenge without force, and a network of judges that keeps the peace can always close the market if and only if `gc ≤ ga` and `ge ≤ ga`, which locates the dispute between Cowen and Caplan and Stringham. Fifth, if temptation does not decrease with power, every case can be covered by a controlled power if and only if the smallest sufficient power can be controlled. Those arrangements are exactly the healthy band of [v0.53](estudio_v53.md), with the largest gap as its floor. The overviews and syntheses are corrected where they presented small size as the condition for societies without a State to work. The [audit](audit_v58.md) identifies the premises and scope of each result. The [log](results_v58.txt) preserves the full execution of `./verificar.sh`. This release adds 5 theorems to the previous 576.

**v0.57 · How true are the premises?** Of 30 factual premises compared with published data, 10 hold, 16 hold in part, and 4 fail as general rules. The release proves what still stands without those four.

The [v0.57 study](study_v57.md) asks how true the premises are. An evidence register with 70 published sources compares 30 factual premises with data: 10 hold, 16 hold in part, and 4 fail as general rules. A further table shows how widely the value premises are shared, which data cannot prove. Four modules prove what remains when the four failed premises are weakened or dropped. First, one failure refutes "always" and one case settles "it can happen", a sample settles "usually" if and only if `b + r < a`, refuting a premise refutes neither the theorem nor its conclusion, and majority cycles occur in `12` of `216` profiles. Second, beyond the clarity ceiling `K` of [v0.46](estudio_v46.md) honesty and capture are both equilibria, reliable watchers raise the ceiling to `capacidadMejor`, and oversight survives the capture of any one owner if and only if two capable watchers have different owners. Third, trusting without a promise pays if and only if what comes back exceeds what was advanced, while the accepted promise of [v0.24](estudio_v24.md) makes every single act pay. Fourth, if harm grows from the first act instead of starting at the threshold of [v0.43](estudio_v43.md), no load is harmless and tolerance is a choice, yet a shared limit is needed under both readings. The overviews and syntheses are corrected where they stated as a fact what the proofs only show to be possible. The [audit](audit_v57.md) identifies the premises and scope of each result. The [log](results_v57.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 572.

**v0.56 · Can whoever arrives first keep a natural resource?** Not without conditions: arriving first does not outweigh what latecomers need to live. Three arrangements pass the same minimum test: private property with limits, private use that pays rent for the resource, and shared local management.

The [v0.56 study](study_v56.md) examines to what extent an original private property right over unproduced natural resources is legitimate. First, it proves that unconditional unilateral exclusion over a finite natural site fails joint realizability (`¬ Composible`), grants no unilateral permission to force others out under `Estudio34.NoForzarSinDeber`, shows that first arrival (`precedeLlegada`) satisfies formal anonymity yet abstains on simultaneous arrival and can subordinate latecomers' urgent vital needs, and proves across any finite chain `n : Nat` that clean subsequent transfers never wash away an illegitimate origin while a single intermediate seizure breaks provenance purity. Second, it proves that Locke's sufficiency proviso holds under abundance yet inevitably saturates on any finite stock `S` after `S / q` extractions (`q ≥ 1`), shows Nozick's baseline sensitivity between a no-rules baseline and cooperative alternatives (`bSin ≤ bPlena < bComp`), links luxury hoarding at a vital resource to subsistence collapse (`Estudio50`), and connects uncoordinated extraction to cumulative ecological collapse (`Estudio43`). Third, decomposing gross value into raw scarcity (`vNat`) and labor-added value (`vTrab`) via subtraction-free comparisons, it proves that pure raw-resource rent leaves marginal improvement incentives strictly invariant and preserves price calculation (`Estudio44`), whereas taxing added value or over-assessing beyond `vNat` destroys project viability, and reintroduces abuse and `(corrupto, corrupto)` collusion whenever the assessor lacks reciprocity (`Estudio40`), effective auditability (`K < L`, `Estudio46`), or citizen recall. Fourth, it establishes the exact independence of four legitimacy conditions (`esRegimenLegitimo`), proves that three distinct institutional designs—bounded private property, private use with natural-resource rent, and local common management—all pass the same legitimacy floor, checks the four legal filters of `Estudio46`, and integrates natural-resource governance into the three-zone map (`Estudio42`). The [audit](audit_v56.md) identifies the premises and scope of each result. The [log](results_v56.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 568.

**v0.55 · How careful should we be with minds we are unsure about, such as AI?** Being unable to rule out that something feels is not the same as having signs that it does. Care should grow with the strength of the evidence, whatever the being is made of.

The [v0.55 study](study_v55.md) investigates the three operational gaps left in [v0.18](estudio_v18.md) and [v0.52](estudio_v52.md) on consciousness under uncertainty. First, it proves generally that requiring a positive indicator breaks epistemic safety (`Estudio18.Segura`) whenever a sentient world lacks it while dropping all exclusion premises collapses into protecting everything, replaces the entity-wide imitation veto (`Estudio18.Indicios.imita`) with per-indicator filtering, and introduces three epistemic states (`descartado`, `zonaDeDuda`, `pistaFiable`) across three nested origin hypotheses (`soloBiologia`, `organizacionExigente`, `organizacionAmplia`), placing current complex LLMs honestly in `zonaDeDuda` under origin uncertainty. Second, it applies a uniform anti-gaming filter across speech, flexible behavior, and internal architectural markers (dropping the naive preprogrammed robot from active precaution to `dudaSuave`) and models rival scientific theories using independent-source amplification (`Estudio_v26`), enabling disembodied systems to reach `precaucionIntermedia` (one reliable theory) or `precaucionAlta` (convergent independent diagnostic theories). Third, it proves why scalar consciousness scores `w * d` violate N2 and enable grave-harm tradeoffs, establishes an evidence-graded care ladder with clash-only priority and substrate-blind ties, and decouples suffering, shutdown/continuity (`Estudio_v14`), autonomy, and moral agency (`Estudio34`, `Estudio43`). Fourth, it demonstrates complete `4 × 2` orthogonality with civil operator liability (`Estudio_v52`), characterizes four independent precaution requirements, and embeds preventive thresholds in the three-zone map (`Estudio_v42`). The [audit](audit_v55.md) identifies the premises and scope of each result. The [log](results_v55.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 564.

**v0.54 · How does power grow, and what stops it?** It can grow without bad faith, in four ways: emergencies, favors for a few, terms without limit, and budgets with nothing to compare them to. Each has a brake, and each brake does harm if applied blindly.

The [v0.54 study](estudio_v54.md) examines the minimal brakes against the growth of power and the public apparatus—and their own limits—without assuming a "will of the state" or general bad faith, with four fully parametric modules. First, it formalizes the ratchet effect in emergencies (Higgs 1987): any incomplete rollback after successive real crises (`r < e`) extinguishes effective transparency (`Estudio46`) and reopens collusion (`Estudio40`) within a finite number of crises, while full automatic sunset (`r = e`) preserves `P0 ≤ K`, yet both forbidding exceptional response and letting a premature sunset lapse in the middle of an active crisis strictly worsen the harm. Second, it connects to `Estudio_v53` the mechanism of concentrated privileges with dispersed costs (Olson 1965; Buchanan and Tullock 1962): net-loss measures (`B < C`) pass without bribery when the benefit per member (`B / m`) exceeds the lobbying cost and the cost per citizen (`C / N`) stays below the mobilization cost; the generality rule and fiscal equivalence cancel that incentive, yet generalizing beneficial targeted aid (`C < B`) wastes resources and a rigid supermajority blocks useful measures. Third, it models entrenchment from unbounded tenure (Acton 1887; Madison 1788): any fixed penalty `s` is overtaken in finite time (`rEntr > 0`), whereas a bounded term (`gBase + T * rEntr < s`) preserves compliance in `Estudio40.JuezPropio`; however, hyper-rotation multiplies learning-curve losses and limiting terms without post-term reciprocal accountability incentivizes final-period (*lame duck*) abuse. Fourth, it formalizes budgetary slack under a monopoly with no alternative (Niskanen 1971), proves how comparative benchmarking with credible exit (`Calt + cSalida < Vmax`; Tiebout 1956; Hirschman 1970) strictly bounds that slack, and proves that keeping size within the healthy plural band `[Lmin, K]` (`Estudio53`) preserves safeguards, transparency, and size pluralism, as opposed to a blind freeze that breaches a growing minimum floor. The [audit](auditoria_v54.md) identifies the premises and scope of each result. The [log](resultados_v54.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 560.

**v0.53 · Does the study survive its own criticism?** This release reviews v0.36–v0.52 and fixes four weak points. Among other things, it counts what it costs citizens to keep watch, and it admits that prices make mistakes too.

The [v0.53 study](estudio_v53.md) subjects the compendium itself (`v0.36`–`v0.52`) to a critical audit in order to reduce implicit assumptions, separate general theorems from schematic models, and fix four concrete flanks with fully parametric proofs. First, it retires the fixed payoffs `(2, 1, 4)` from v0.40 and introduces the citizen cost of verifying and mobilizing (`costeOrg`): it proves for arbitrary payoffs (`pSolo < pHonesto < pColusion`, `pSancion < pHonesto`) that under cost dispersion (`D ≤ N * costeOrg`, Olson 1965) `(corrupto, corrupto)` collusion reappears even with formal transparency and recall, and that only bringing the effective cost below `D / N` restores `(honesto, honesto)` as the unique equilibrium (always failing without transparency or without recall). Second, it exposes that the interpersonal sum `u true + u false` in v0.36 preferred sacrificing one person down to `0` to inflate the sum and replaces it with non-additive (*leximin*) care (Rawls 1971; Sen 1970): it preserves anonymity, always protects the worst-off, and keeps `(false, false)` as equilibrium, unique optimum, and exit from Sen's clash without summing across persons, while also avoiding the drop to `0` of unilateral care (`(true, true)` with payoff `1`) and bringing out the stag-hunt structure. Third, it replaces the extreme contrast in v0.44 (infallible prices versus an immobile plan) with signal errors (`ePrecio`, `ePlan`) and administrative costs: it proves that under equal administration prices waste less if and only if `ePrecio < ePlan`, that distorted prices lose to an adaptive plan (Mongin 2006; Hayek 1945), and that without changing scarcity accuracy saves nothing. Fourth, it formally crosses the safeguards floor with transparency (proving that the healthy corridor exists if and only if `Lmin ≤ K`, with impossibility under `K < Lmin` and reopening through consolidation or audit expansion `K + bonus` outside the linear model of v0.51), and replaces the preset tuple of v0.37 with an adaptive center having observation cost `cObs`, proving that subsidiarity ties with it when `cObs = 0` and only beats all three rivals when `0 < cObs`, `0 < dLocal`, and `cSuelo < dVecino`. The [audit](auditoria_v53.md) identifies the premises and scope of each result. The [log](resultados_v53.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 556.

**v0.52 · Who answers for the harm done by an autonomous AI?** An identifiable operator who can pay. Making the AI a legal person without enough money leaves victims unpaid, and making its lab its guardian forever punishes careful creators.

The [v0.52 study](estudio_v52.md) tests the proposal to incorporate every autonomous AI-driven system as a legal person under the guardianship of its creator lab, and checks how the alternative requirement fits with the rest of the study. It proves first that an undercapitalized AI legal person (`capIA < dano`) acts as an impunity shield leaving harm unrepaired and exonerating the operator (Bryson, Diamantis, and Grant 2017 via Müller 2026; Nissenbaum via Noorman 2023), and that no automatic payment without human acknowledgment repairs moral harm (v0.38, v0.39), in contrast to requiring an identifiable operator with backing or a shared fund. It demonstrates next that imposing perpetual guardianship on the lab punishes prudent open development for unforeseeable abuses (`soloCausa`), drives out small labs with its fixed cost—entrenching oligopolies (v0.45, v0.46)—and concentrates unilateral power (v0.40), whereas the foreseeability rule (v0.38) holds the creator liable for foreseeable risks without ever exempting the free operator. It proves next the complete orthogonality between precautionary moral protection (v0.18, v0.43; Birch 2024) and the civil requirement of a responsible operator (all four combinations of `Bool × Bool`). Finally, it establishes the independence of the four AI governance requirements, proves that requiring a backed operator passes all four legal filters of v0.46 (while mandatory lab guardianship turns out to be a redundant law), and verifies its contradiction-free fit in the three-zone map (v0.42), leaving the mandatory prior fund threshold to reasonable pluralism. The [audit](auditoria_v52.md) identifies the premises of each result. The [log](resultados_v52.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 552.

**v0.51 · How can an open society stay healthy over time?** By trying reforms on a small scale first, pruning laws regularly without touching the minimum floor, making it easy to switch providers, and never collecting a debt from what someone needs to live.

The [v0.51 study](estudio_v51.md) moves from static structure to maintaining an open society over time, closing open questions from v0.39, v0.45, and v0.46. It proves first that under uncertainty a reversible local pilot (`cRev < (n * T - 1) * d`) bounds loss and avoids the social ruin caused by imposing a total reform all at once (Popper 1945 via Thornton 2026; Follesdal 2022), making explicit its delay cost `(n - 1) * g` when the reform is good and its inverse limit before imminent irreversible thresholds (v0.43). It demonstrates next in discrete time dynamics (`t : Nat`) that even starting from a clear minimal state (`L0 ≤ K`), accumulating laws without pruning or with insufficient pruning (`p < a`) extinguishes effective transparency in finite time and reopens collusion (v0.40, v0.46; Rundle and Waldron 2026), while blind pruning breaches the minimum floor and only bounded pruning (`Lmin ≤ L0 ≤ K`, `a ≤ p`) preserves both bounds indefinitely. It proves next that frictionless interoperability and portability (`cCambio = 0`) cancel the network lock-in of v0.45 and restore competition on quality without price fixing (Herzog 2025; Hirschman 1970), bounding lock-in from residual switching costs and the risk of heavy exclusionary standards. Finally, it proves the paradox of suffocating debt collection from v0.39 (protecting the vital minimum recovers strictly more even for the victim when `ing < T * (ing - mVital)`; de Bruin et al. 2023), delimits the second chance between blind forgiveness and perpetual debt, establishes the independence of the four safeguards, and places intermediate time limits in the three-zone map (v0.42). The [audit](auditoria_v51.md) identifies the premises of each result. The [log](resultados_v51.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 548.

**v0.50 · Is it a duty to leave no footprint at all?** No: living always leaves some. What people need to live comes before luxury, clean processes beat both unlimited pollution and cutting what people need, and restoring more than you owe is generosity.

The [v0.50 study](estudio_v50.md) tests with proofs and countermodels the idea that living requires some polluting footprint and that it is a moral duty to minimize it to the extreme or make it as negative as possible, while also closing the open question in v0.43 on quotas under unequal needs. It proves first three limits of the extreme version: if living requires a footprint `hVital > 0` absorbable without collapse (`hVital ≤ cap`), minimizing footprint at all costs puts not living ahead of vital well-being; in an already clean environment (`stock = 0`), leaving less pollution than zero is physically impossible and cannot be obligatory under "ought implies can" (v0.34); and demanding a negative balance without cap erases the line between duty and generosity (v0.22). It demonstrates next that under sustainable unequal vital needs (`nA + nB ≤ u`, `u / 2 < nB`), blind equal division leaves the more vulnerable person uncovered whereas prioritizing subsistence over luxury (Shue 2014 via Caney 2020; Meyer 2026) covers both minimums without collapse, and active regeneration (`reg > 0`) expands effective capacity to `u + reg`. It separates next three levels—harmful excess requiring repair, fair compliance within quota, and supererogatory net-negative footprint regeneration (Heyd 2024; v0.36)—alongside ruin-free sharing of inherited debt (v0.39). Finally, it proves the dominance of clean substitution (`hL ≤ u < hS`) over uncapped pollution and cutting vital well-being, characterizes four independent requirements, and places ecological footprint in the three zones (v0.42). The [audit](auditoria_v50.md) identifies the premises of each result. The [log](resultados_v50.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 544.

**v0.49 · What do Bitcoin and open ledgers add?** They can enforce purely digital rules without a single referee. But they cannot tell a free payment from one obtained by deception or force, nor protect shared resources in the physical world.

The [v0.49 study](estudio_v49.md) examines what the real existence of Bitcoin and open verifiable ledgers without a single referee (*blockchain*) adds to the study, and precisely draws their limits relative to the physical world. It proves first that on purely digital internal rules (preventing double spending `gasto ≤ saldo` and fixing an issuance cap `emitido + emisionExtra ≤ tope`) mechanical verification automatically blocks abuse without relying on an unaccountable single referee (v0.40; Nakamoto 2008; Hayek 1978 [1976] via de Bruin et al. 2023), and that having open exit (`cSalida < perdidaAbuso`) reduces loss compared to being trapped with no exit (v0.37). It demonstrates next the boundary with the physical world: voluntary transfer and deception or coercion produce the exact same valid digital signature (v0.18), connecting code to physical facts reintroduces a human oracle vulnerable to abuse and collusion (v0.40), and there is a real trade-off between saving costs when there is no fraud (`0 < cMed`) and protecting with mediation or escrow (*escrow*) against fraud (`cMed < danoFraude`). It proves next that stateless security requires an honest majority (`poderAtacante < poderHonesto`, Nakamoto 2008), can degrade through fixed validation costs or network effects (v0.45, v0.46), and remains blind to the collapse of physical commons (v0.43, v0.44). Finally, it formalizes four independent conditions for referee-free use and places the pluralism between irreversible payment and mediation on the three-zone map (v0.42). The [audit](auditoria_v49.md) identifies the premises of each result. The [log](resultados_v49.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 540.

**v0.48 · Can mystical experiences justify a government?** No: nobody else can check them, and when they conflict at least one is wrong. Their place is private life and voluntary communities that people are free to leave.

The [v0.48 study](estudio_v48.md) extends v0.26 to the problem of mystical experiences versus altered states of consciousness, conflicting witnesses, and political legitimation of governments. It proves first that when a transcendent cause and an altered state produce the same inner experience and the same observable report (v0.18), observation neither decides nor refutes either hypothesis, and multiplying `k` witnesses with a common origin or tied frequencies preserves the tie (v0.26; James 1902). It demonstrates next that given conflicting mystical witnesses (Jones and Gellman 2026 [2004]), at least one necessarily errs, subjective intensity of conviction does not break the tie (Locke 1689, IV.19), and clashing mystical experience cannot confer authority by itself in any coherent (v0.33) or compossible (v0.34) morality. It proves next that legitimating governments on unauditable private mystical credentials or irrevocable sacred mandates turns the ruler into judge in their own cause and keeps `(corrupto, corrupto)` collusion alive across the three defective profiles (v0.40), whereas only verifiable public reason (`L ≤ K`, v0.46) with citizen recall leaves `(honesto, honesto)` as the unique equilibrium (Quong 2022). Finally, it formalizes four independent conditions of compatible spirituality—voluntary adherence, free exit, no coercion of third parties, and separation from public office—(Locke 1689, *Letter Concerning Toleration*) and locates mystical experience on the three-zone map (v0.42). The [audit](auditoria_v48.md) identifies the premises of each result. The [log](resultados_v48.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 536.

**v0.47 · Should an open society tolerate everything?** It should stop force and imminent danger, and answer debatable ideas with arguments. A censor who answers to nobody has good reasons to silence peaceful critics.

The [v0.47 study](estudio_v47.md) addresses the paradox of toleration and the symmetric trap of censorship, connecting limited defense (N5) with compossibility (v0.34), reciprocal oversight (v0.40), pluralism (v0.42), and the legal filters (v0.46). It proves first that equal liberty for all is jointly realizable (`Composible`), whereas protecting both one person's subjugation and their victim's liberty is not (`¬ Composible`); it formally distinguishes vetoing subjugation from suppressing peaceful liberties (Forst 2026) and demonstrates in time dynamics the finite-time collapse of both unlimited toleration toward active coercion (`L ≤ t * c`, Popper 1945) and repression of peaceful liberties (`L ≤ t * r`), while bounded defense (`c ≤ d`) keeps open liberty intact. It demonstrates next the dominance of the boundary between debatable ideas and force or imminent danger with no room for debate (Mill 1859, ch. 3; Howard 2024): as long as counterargument and public opinion contain the idea (`dano < arg + rep`), debating costs `0` compared to censorship (`0 < cCens`), and against coercion or imminent incitement proportionate defense (`cDef < dano`) beats relying on debate alone (and under `Estudio_v46`, banning debatable ideas is a redundant law whereas stopping coercion is justified). It proves next the risk of censor capture: an unaccountable censor has a strict incentive to silence peaceful critics (v0.40), a vague label (`K < V`) extinguishes effective transparency and reopens `(corrupto, corrupto)` collusion (v0.46), and punishing by label without proof induces silence in the peaceful dissident (`0 < v < s`). Finally, it formalizes four independent requirements of legitimate defense—coercive or imminent conduct, public proof and verifiable criterion, reciprocal oversight with recall, and proportionality—and traces the institutional stability threshold (Rawls 1971, § 35) on the three-zone map (v0.42). The [audit](auditoria_v47.md) identifies the premises of each result. The [log](resultados_v47.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 532.

**v0.46 · Which laws are unnecessary?** Those that protect no one else and no common good, that shared morality already covers, that cost more than they prevent, or that people cannot understand. Too many laws also make power impossible to watch.

The [v0.46 study](estudio_v46.md) examines how far common rules can work naturally through shared morality and social pressure without coercive state legislation, and derives an operational criterion to detect redundant laws in hypercomplex systems. It proves first that in visible communities where moral and reputational restraint exceeds temptation (`tent < m + rep`) compliance holds at zero coercive cost (Bicchieri, Muldoon, and Sontuoso 2023; Ostrom 2000), yet demonstrates its structural limits under anonymity (`m = rep = 0`), individual sanctioning cost (`c > 0`), unproven rumors against innocent people (Mill 1859; Hart 1961 via Green and Adams 2025), trapped minorities (v0.37), and commons (v0.43). It demonstrates next moral crowding-out by poorly calibrated fines (Gneezy and Rustichini 2000 via Herzog 2025; Bowles 1998): where morality already sufficed (`e < m`), a weak fine (`f ≤ e`) breaks compliance and worsens social cost from `0` to `d + a`, while a redundant heavy fine wastes administration (`a > 0`); only when moral restraint is lacking (`m ≤ e`) does a calibrated rule (`e < f`, `a < d`) improve the balance. It proves next how legal hypercomplexity destroys both the transparency of v0.40 (by exceeding citizen audit capacity `K < L`, reopening `(corrupto, corrupto)` collusion; Fuller 1969 via Rundle and Waldron 2026) and the free entry of v0.45 (the fixed compliance cost `mPeq < fComplejo ≤ mGra` drives out the small competitor and keeps the large one). Finally, it formalizes a four-filter independent criterion—third party or common good, moral insufficiency, net cost, and clarity with equal access—(Mill 1859; Stanton-Ife 2022), proving that both objectively redundant laws and a necessary minimum legal floor exist, and placing gray precaution cases within the legitimate pluralism of v0.42. The [audit](auditoria_v46.md) identifies the premises of each result. The [log](resultados_v46.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 528.

**v0.45 · Does a free market bring extra profit down to zero?** Open competition pushes it down, but an average of zero can hide a monopoly, and some monopolies arise without any State. Some temporary profit is also what pays for innovation.

The [v0.45 study](estudio_v45.md) examines the hypothesis of a free market without a monopoly-protecting state in which average extraordinary profit tends toward zero, specifying what it upholds and where it hits limits. It proves first in discrete Bertrand competition without barriers that operating at true cost `(c, c)` is a zero-margin equilibrium that maximizes access and erodes comfortable markups (`c + 3 ≤ p`; Smith 1776), yet shows the statistical limit of the average alone: a polarized market `[+m, -m]` also has zero average while hiding a monopoly rent `m > 0`. It demonstrates next three monopolies that arise without state intervention: natural monopoly from high fixed costs (strict subadditivity and band `F ≤ M < 2F`), network-effect concentration under free choice (Nozick 1974 via Mack 2026), and voluntary cartels (v0.17). Next it proves the paradox of instant zero margin against innovation with fixed cost `F > 0`: forcing zero margin from day one destroys access (`0`), whereas dynamic competition `(p₁, c)`—temporary margin followed by erosion to cost—beats both extremes with a low positive average margin (and only separate prior funding enables cost pricing from day one). Finally, it closes the question on regulatory capture from v0.44: an unaccountable referee makes shielding monopolies by law profitable (Buchanan and Tullock 1962 via Vallier 2026; v0.40), whereas removing every common floor collapses shared goods (v0.43, v0.44); only combining free entry with a common floor under reciprocal oversight, transparency, and recall closes both failures. The [audit](auditoria_v45.md) identifies the premises of each result. The [log](resultados_v45.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 524.

**v0.44 · What can prices tell us, and what can they not?** When what is scarce changes, prices waste less than a fixed plan. But they do not see the ruin of shared resources, abuse, or the needs of those who cannot pay; and public offices, justice, and lives should stay out of the market.

The [v0.44 study](estudio_v44.md) integrates economic calculation and money into the study and demarcates what economics states as fact versus what requires a moral premise. It proves first that for substitutable goods with changing scarcity (`cBajo < cAlto`), price signals waste strictly less than any blind fixed plan (Mises 1949; Hayek 1945; Herzog 2025), whereas if scarcity does not change (`cBajo = cAlto`) the advantage disappears. It demonstrates next the boundary between fact and value (Mongin 2006; v0.28): less waste is a descriptive fact compatible with neutrality or even an anti-efficiency criterion, and only upon explicitly adding premise N1 ("less waste is better") does the world with economic calculation become objectively preferable. It exposes next three structural blindnesses of isolated prices: they approve private extractions that collapse commons (v0.43), amplify well-being and abuse equally depending on the agent's end (v0.20), and leave sentient beings with no ability to pay invisible (v0.43). Finally, it proves why selling public offices, buying impunity, or pricing moral harm and human life in money corrupts impartiality (v0.41), reciprocity before the law (v0.40), and dignity (v0.38; Anderson 1993; Sandel 2012; Satz 2010), establishing money as a bounded tool inside a just common floor. The [audit](auditoria_v44.md) identifies the premises of each result. The [log](resultados_v44.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 520.

**v0.43 · What do Chinese, Buddhist, and African traditions object?** The study takes in three points: generations care for one another without asking for an immediate return, beings that feel are protected even if they cannot make agreements, and shared resources need joint limits.

The [v0.43 study](estudio_v43.md) subjects the study to four central objections from non-Western philosophical traditions (Chinese, Buddhist, and African) to counter the individualistic-contractual bias of earlier releases. It proves first that simultaneous exchange abandons young children and vulnerable elders, while blind hierarchical obedience endorses harmful orders against third parties; deferred reciprocity bounded by justice (in dialogue with the Confucian tradition and African communitarian ethics, Gyekye 2010) sustains all generations without blind submission. It next closes the gap left open in v0.19 regarding sentient beings that cannot bargain or cooperate (Śāntideva, according to Goodman 2024): protecting on the basis of sentience (N1) secures them passive protection without imposing impossible duties on them (v0.34). It demonstrates next a general collapse-by-accumulation theorem for interdependent goods: for any capacity `u ≥ 1`, no single isolated act collapses the system yet `u + 1` "harmless" acts bring it down, requiring sustainable shared limits. Finally, it links v0.41 to the classical debate between Mozi (Fraser 2024) and Mencius (Van Norden 2024), proving that graded care bounded by justice outperforms tribal aggression, erasure of family, and nepotism in public office alike. The [audit](auditoria_v43.md) identifies the premises of each result. The [log](resultados_v43.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 516.

**v0.42 · Do all the pieces fit together?** Yes: a society can meet all seven requirements at once, and none of the seven is redundant. Different free societies pass the same test, and each one settles the middle cases its own way.

The [v0.42 study](estudio_v42.md) runs the unified joint test of the entire study architecture built from v0.33 to v0.41, without adding new ethical premises or resorting to interpersonal sums that authorize harming third parties. It demonstrates first nontrivial joint consistency by exhibiting a concrete society (`sociedadBase`) that simultaneously satisfies all seven integrated pillars (non-empty logical core, cooperation and love under justice, subsidiarity, separated individual responsibility, filtered social fund with backing, reciprocal oversight without collusion, and close bonds under separation of spheres; Tarski 1936; Hodges 2020). It proves next the exact independence of the seven pillars: in a stress test of `128` combinations (`2⁷`), dropping any one of the seven triggers a formal countermodel proved in its release and only the complete configuration passes every test. Next it demonstrates reasonable pluralism (Rawls 1993; Wenar 2025): distinct valid societies (`sociedadBase` and `sociedadAlternativa`) exist that decide oppositely in intermediate cases without violating any objective limit, while empty morality and symmetric ties mark the bounds of the logical core. Finally, it formalizes the map of the three zones of the investigation (objective, overlap, and subjective) over the space of all valid societies. The [audit](auditoria_v42.md) identifies the premises of each result. The [log](resultados_v42.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 512.

**v0.41 · Is it fair to put your own people first?** Yes, with your own time and money and without harming anyone. In public office, merit decides, and you must step aside when someone close to you is involved.

The [v0.41 study](estudio_v41.md) resolves the everyday tension between close bonds (family, friendship) and impartiality (N2), bridging the love of v0.36 and the impartiality of common offices in v0.40. It proves first that the relational rule "each person takes special care of their own" strictly satisfies anonymity under any permutation of names (second-order impartiality, Barry 1995; Hooker 2013), breaking the tie of v0.36 without introducing privileges by proper name. It separates next the private sphere (where using one's own time and resources on behalf of a loved one without harming third parties is never nepotism) from common office (where favoring a crony lower in merit harms third parties and requires recusal and reciprocal incentives, v0.40). It addresses next the distributive objection (Scheffler 1997): the negative wall of N3 always vetoes harming innocent third parties no matter how large the benefit to a loved one, whereas in positive aid amid extreme emergencies of strangers bounded partiality reconciles both poles at the explicit cost of choosing a threshold (as in v0.22). Finally, it answers the voluntarist objection (Jeske 2026): legitimate special duties arise from free acceptance or created dependence (v0.24–v0.25), rejecting imposed group labels and any complicity against third parties. The [audit](auditoria_v41.md) identifies the premises of each result. The [log](resultados_v41.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 508.

**v0.40 · Who watches the watchers?** Every chain of command has a top that nobody watches, so powers have to watch one another. That works only with transparency and with citizens who can remove them.

The [v0.40 study](estudio_v40.md) closes the common flank left open in releases v0.37–v0.39: how to prevent corruption of the referee who enforces the common floor, judges foreseeability, or manages the shared fund, placing **reciprocity of accountability** at the center. It proves first a general theorem on finite organizations: any purely hierarchical oversight (irreflexive and transitive) necessarily leaves at least one unwatched top, whereas starting from 2 positions a reciprocal cycle watches everyone without anyone judging themselves. It demonstrates next that leaving the referee as judge in their own cause or unaccountable to the citizen incentivizes abuse and violates reciprocity before the rule (Locke 1689; Rundle 2026), whereas reciprocal accountability aligns compliance by both. It shows next that mutual checks and balances (Montesquieu 1748) curb unilateral corruption yet allow the collusion equilibrium when transparency is missing or citizen recall is lacking; only closing the complete circuit (Madison 1788) leaves honesty as the unique equilibrium. Finally, it connects this reciprocal oversight to the subsidiarity of v0.37—restoring its superiority over both extremes when the circuit closes—and proves the limit of bureaucracy: stacking oversight layers without bound ends up costing more than the corruption avoided. The [audit](auditoria_v40.md) identifies the premises of each result. The [log](resultados_v40.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 504.

**v0.39 · Who pays when nobody is to blame?** A shared fund of those who take part in the activity, as long as it does not cover avoidable recklessness. If a guilty party cannot pay, society can repair the victim now and claim the money back later.

The [v0.39 study](estudio_v39.md) examines when society should repair harm where no one is at fault—or back the victim when a culpable party cannot pay—bridging the decentralization of v0.37 and the individual responsibility of v0.38. It proves first that in a large unforeseeable accident (`d > 2 * u`), no bilateral split between the two innocent parties avoids ruining at least one, whereas a shared fund among participants in the common activity repairs the harm without ruining or worsening anyone (Calabresi 1965; Ripstein 2026). It demonstrates next the legitimacy boundary of the liable group: charging unrelated third parties with no shared activity or prior agreement worsens them without bond or consent (N3–N4), without confusing activity co-responsibility with collective guilt (Smiley 2022), and for misfortunes wholly unrelated to any cooperation solidarity coverage requires an additional proposal (N1 or v0.36). Next it proves a general moral-hazard theorem for groups of any size `n ≥ 2`: a blind fund that also covers avoidable recklessness makes being reckless dominate taking care and worsens everyone, whereas filtering it by foreseeability—covering only brute bad luck (Dworkin 2000)—restores prudence as the dominant strategy and unique equilibrium. Finally, it demonstrates that when a culpable party lacks sufficient resources, only social backing with a right of recourse repairs the victim immediately without forgiving the debt or demanding the impossible today (Coleman 2001), though no social money replaces personal acknowledgment of moral harm (v0.38). The [audit](auditoria_v39.md) identifies the premises of each result. The [log](resultados_v39.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 500.

**v0.38 · How is harm measured, and who must repair it?** Market prices leave out moral harm and never make up for a death. Blame depends on what someone controlled and could foresee; the duty to repair depends on the harm actually done.

The [v0.38 study](estudio_v38.md) examines measuring harm by its repair cost at market price, adding moral harm and death with cost tending to infinity, together with foreseeability, intention, and chain liability. It proves first the limits of measuring everything by market price: omitting moral harm equates acts that differ in humiliation or trauma and no money without acknowledgment repairs moral harm; valuing bodily harms by earnings contradicts impartiality (N2); any finite price for death is outweighed by enough minor harms (v0.15); and under "ought implies can" (v0.34), an irreparable death does not impose the impossible duty of restoring life, yet does allow requiring mitigation and acknowledgment. It demonstrates next the paradox of moral luck (Nagel 1979; Williams 1976): no single measure satisfies both the control principle and actual harm, and separating *blame* (control and foreseeability) from *duty to repair* (actual harm) dissolves the contradiction. It formalizes next the causal distinction between using harm as a means (vetoed by N3) and causing it as a foreseen side effect (double effect, McIntyre 2023), showing that being a side effect is not enough without lack of alternatives, proportionality, and repair of the real harm. Finally, it closes the open question in v0.20 on chain liability before a free third party (Hart and Honoré 1959; Moore 2024): liability for foreseeable abuse avoids the extremes of pure causation and total break, imposing shared responsibility without ever exempting the third party. The [audit](auditoria_v38.md) identifies the premises of each result. The [log](resultados_v38.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 496.

**v0.37 · Is it fairer to decide locally or from the center?** Neither is enough alone. Deciding local matters locally, with a small common floor for everyone, beats both, unless that floor becomes corrupt.

The [v0.37 study](estudio_v37.md) examines collective decisions without unanimity and the intuition that a decentralized system tends to be fairer than a centralized one. It proves first the limits of the two classic central rules: requiring unanimity (veto) turns the status quo into a hidden privilege, while simple pairwise majority generates cycles with no winner where voting order decides (Condorcet 1785) and can impose losses on minorities. It shows next where decentralization wins: on separable matters it avoids imposing uniform rules on minorities, uses local knowledge that an aggregated center cannot observe (Hayek 1945), and allows avoiding a local error through voluntary exit (N4). Next it exhibits three countermodels where decentralization alone fails: harms to unrepresented third parties (shared river), shared goods with waste (v0.35), and minorities trapped without exit under local majorities. Finally, it demonstrates that just subsidiarity (local decision on separable matters plus a minimal common floor) strictly outperforms both extremes, though it loses its superiority if the common floor becomes corrupt. The [audit](auditoria_v37.md) identifies the premises of each result. The [log](resultados_v37.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 492.

**v0.36 · What does love add to justice?** Mutual care makes cooperation stable without force, but caring alone for someone selfish leaves you exposed. Care can be asked of someone; a feeling cannot.

The [v0.36 study](estudio_v36.md) incorporates love into the study as an explicit proposal of value and motivation, outside the logical core and subordinated to justice (N3–N4), comparing selective love and universal love side by side. It proves that mutual care turns the optimal agreement of v0.35 into the unique stable equilibrium without force and moves one to help at personal cost beyond duty (v0.22), yet unilateral care against an egoist exposes one to exploitation. It also shows that selective love violates anonymity and can harm or ignore third parties, whereas universal love is anonymous yet ties in symmetric clashes. From the core of v0.33–v0.34 it demonstrates that clashing paternalism cannot confer authority (Mill) and that under "ought implies can" only voluntary care (practical love) can be required, not an involuntary feeling (Kant). Finally, it verifies the joint consistency of "universal love bounded by justice." The [audit](auditoria_v36.md) identifies the premises of each result. The [log](resultados_v36.txt) preserves the full execution of `./verificar.sh`. This release adds 5 theorems to the previous 487.

**v0.35 · Can respecting everyone's private sphere leave everyone worse off?** Yes, when both people care about what the other does in private. One tolerant person is enough to avoid it, and a free agreement helps as long as it is kept.

The [v0.35 study](estudio_v35.md) examines whether protecting a personal sphere (N3) and the rule of "not wasting" (Pareto) fit together without contradicting each other. It formalizes Amartya Sen's (1970) general clash for three options, four options, and the `Bool × Bool` space: with rational yet nosy individual preferences, both principles form a cycle and leave no option unbeaten. It proves next that the clash requires mutual nosiness: in any product `A × B`, a single tolerant person suffices for N3, "not wasting," and Nash equilibrium to coincide without friction. Reading N3 as a game of free decisions (Nozick; Gaertner, Pattanaik, and Suzumura) avoids the cycle under separable preferences yet falls into a wasteful equilibrium; a free pact (N4) recovers "not wasting" without violating N3, though it is unstable if it can be broken without bond or trust (v0.24). Finally, with clashing conditional preferences (Gibbard 1974), private spheres clash even without invoking "not wasting," with no pure equilibrium or pact that improves both. The [audit](auditoria_v35.md) identifies the premises of each result. The [log](resultados_v35.txt) preserves the full execution of `./verificar.sh`. This release adds 4 theorems to the previous 483.

**v0.34 · How far does logic alone reach?** It rules out impossible duties, duties of different people that cannot all be met, and privileges for one named person. It still allows an empty morality with no duties, so going further takes added premises.

The [v0.34 study](estudio_v34.md) examines how far the logical core of v0.33 reaches and what crossing it with anonymity and with "ought implies can" adds. It shows first that v0.33 only proved the freedom not to obey a clashing title, not another's duty not to force: empty morality and the state of nature satisfy the coherence of v0.33, and moving to the prohibition on subjugating (N3) requires the bridge premise "do not force without a duty." Crossing coherence and anonymity (v0.7) rules out the privilege of a single tyrant and proves that no anonymous precedence can break a symmetric clash, though arbitrary traits still fit (substantive N2 remains separate). Introducing possible worlds, "ought implies can" (Kant) formalizes why an incapable being is not a moral agent, yet admits dilemmas without agglomeration (Williams, Marcus); with agglomeration one obtains the coherence of v0.33 and the blocking of incompatible promises. Finally, joint realizability across persons (compossibility, Steiner) detects physical clashes between duties of different people—such as crossing a narrow bridge at the same time—that v0.33 did not see, and proves both that empty morality still satisfies the entire extended logical core and that the core admits consistent non-empty moralities. The [audit](auditoria_v34.md) identifies the premises of each result. The [log](resultados_v34.txt) preserves the full execution of `./verificar.sh`. This release adds 7 theorems to the previous 476.

**v0.33 · What can no consistent morality deny?** That being able to do something, needing it, or knowing more does not by itself give authority over another person: two people could claim it at once and give opposite orders.

The [v0.33 study](estudio_v33.md) examines which premises of the study an objective morality cannot deny without contradicting itself: those that cannot be denied stay, and those that remain unclear go apart. A morality contradicts itself if it commands someone both one thing and its opposite, as Kant held. Under that condition, logic sets the bounds of authority, though not what counts as good. A title can confer authority on its own in a coherent morality if and only if it is never held over someone for opposite things. Being able to do something, needing it, knowing more, wanting it for one's own ends, or taking it as the lesser evil all clash in fact, so the premises denying them authority on their own stay, along with the first sentence of N3, the conditions of N4 that prevent imposing an agreement, and the fact that imagining is not approving. A precedence rule, such as respecting the prior agreement, avoids the clash, yet without a common measure it may be missing which reason is stronger. Left aside are what counts as good (N1), the lack of a common measure, impartiality (N2), defense (N5), and concepts that depend on experience: denying them does not lead to contradiction, as Mill objected to Kant. The study's proposals are not thereby the best known: by its own criterion any proposal wins, and among the help rules of v0.22 none outperforms the others. Anyone who admits dilemmas, like Marcus, will see dilemmas where here there are contradictions. The [audit](auditoria_v33.md) identifies the premises of each result. The [log](resultados_v33.txt) preserves the runs in Lean and Python. This release adds 5 theorems to the previous 471.

**v0.32 · What is "the best"?** There are two: the best we know of, which may be only the least bad, and the objectively best, which is always good. They match when some good is known and the options can be ranked.

v0.32 preserves the [v0.32 study](estudio_v32.md), the [audit](auditoria_v32.md), and the [log](resultados_v32.txt). The study examines what is objectively best starting from two proposals: what is objectively best is the best known good, and the least bad is objectively the best known until something objectively better is known. The first fixes the flaws of v0.31: only goods compete, so neither a bad nor what cannot be compared passes as best, and if no good is known, nothing is objectively best. In return, "the best is good" holds by definition and adds nothing, and the best known good may be missing among tied or incomparable goods. The second separates two "bests": the best known—what nothing known surpasses—can be the least bad; the objectively best is always good. With "good is better," if some good is known and goods can be ordered, they coincide. "Until something better is known" fixes the reading of "better" as what nothing surpasses: thus there is always something best known among finite options, though there may be several. "Objective" and "known" are reconciled if the judgment is the same for everyone and what varies is what each person knows; if everything that can be known counts, the best is the same for everyone, though it may not exist. That release added 3 theorems to the previous 468.

**v0.31 · Is the best always good?** Not if "good" keeps its usual meaning: the best on offer may be only a lesser evil. Insisting that the best is always good either erases the lesser evil or calls bad things good.

v0.31 preserves the [v0.31 study](estudio_v31.md), the [audit](auditoria_v31.md), and the [log](resultados_v31.txt). The study examines which principle links "good" with "better": the axioms "the best is good" and "good is better than bad," and the definition according to which the absolutely best is that compared to which everything comparable that is known is bad or worse. Read as "everything better than something is good," the first axiom makes truth good, yet erases the lesser evil; read by menus, it makes good whatever is taken without an alternative. The second leaves room for the lesser evil and the neutral, and with a neutral point it follows from the definitions, even without a common measure; yet it does not make truth good, and under Brogan's definition it fails. The definition ensures there is something absolutely best among finite options without ties. Yet, with it, "the best is good" adds something only where nothing comparable and good is known, and there it makes the greatest bad good, if only bads are known, or whatever cannot be compared with anything known; and if it had to hold regardless of what is known, everything would be good. That release added 4 theorems to the previous 464.

**v0.30 · What follows from "good is better"?** Less than it seems. It does not show that anything is good, that there is a supreme good, or that anyone has duties.

v0.30 preserves the [v0.30 study](estudio_v30.md), the [audit](auditoria_v30.md), and the [log](resultados_v30.txt). The study examines what follows from adding "good is better" to the two axioms of v0.29. Read as "what is good is better than what is not good," the axiom makes that comparison as objective as what is good is, and if "better" does not go both ways, it prevents something not good from surpassing something good. Yet it does not make the best good, because a lesser evil is better without being good, and therefore it does not follow that truth is good: all three axioms can hold without anything being good. The converse axiom—Brogan's definition—would make it good, at the cost that what is good ceases to always be better than what is not. Under Chisholm and Sosa's definition and a common measure, the axiom follows from what "good" means; without a common measure, it does not. Nor does it yield a supreme good: among infinitely many options there may be none that nothing surpasses, and among goods without a common measure there may be several and none better than all, so Leibniz's best of all possible worlds needs something beyond the axiom. Nor does it yield duties. That release added 4 theorems to the previous 460.

**v0.29 · If truth is better, what follows?** That knowing the truth is good, but not that anyone may impose it. And objective good fits a world with God no better than a world where good is objective without God.

v0.29 preserves the [v0.29 study](estudio_v29.md), the [audit](auditoria_v29.md), and the [log](resultados_v29.txt). The study examines what follows from taking as axioms that truth exists objectively and that objective truth is better, and whether God fits better as an explanation of objective good and evil. The first axiom was already a theorem; the second does not follow from it, and with both there is an objective good: knowing the truth. That good is valuable in itself, not in every outcome: knowing something true can worsen a particular case, though it never worsens expected value for someone who decides well, as Good proved. It gives no right to impose the truth, because without a common measure between knowledge and autonomy imposing it is not better than respecting someone who does not want to know. That objective good and evil exist fits better with God than with a value-free theory, yet not better than with realism without God. With observed evil, it depends on what is attributed to God, and no hypothesis fits better than another with everything that could happen. That release added 5 theorems to the previous 455.

**v0.28 · What does deducing teach us?** Nothing new about the world, but something new about what follows from what we already know. The first premises cannot be deduced, and being unable to deny God does not prove that God exists.

v0.28 preserves the [v0.28 study](estudio_v28.md), the [audit](auditoria_v28.md), and the [log](resultados_v28.txt). The study examines what knowledge deduction gives. Deduction is logical by definition and gives knowledge if the premises are true and known and the deduction is sound; "valid" applies to the reasoning, not to the conclusion. If knowing is ruling out all alternatives, whoever knows the premises knows what they deduce, yet knows very little; under Nozick and Dretske's sensitive knowledge, someone seeing a zebra does not know, even by deducing it, that it is not a disguised mule. Deducing gives no new information about the world, yet gives new knowledge about what follows, as Fermat's Last Theorem showed. First premises are not deduced, as Aristotle saw, and the rule of deduction cannot be one more premise, as Carroll showed. That is why not being able to deny God does not prove God exists: the reductio ad absurdum proposed in the review needs every truth to be provable, and that premise contradicts itself if God cannot be affirmed either. And from objective good an objective morality follows only with a bridge between good and duty that is also objective; in the study, that bridge consists of norms N1 through N5. That release added 8 theorems to the previous 447.

**v0.27 · Can God be affirmed or denied without contradiction?** Both can: logic proves neither. What cannot be denied without contradiction is that some truth exists.

v0.27 preserves the [v0.27 study](estudio_v27.md), the [audit](auditoria_v27.md), and the [log](resultados_v27.txt). The study examines whether God can be affirmed or denied without contradiction. Both can be affirmed without contradiction: neither God's existence nor God's impossibility is proved. Evil does not contradict a good God if God cannot make free creatures always choose the good, as Plantinga held against Mackie, and knowing everything does not require gathering all truths into a set, against Grim. Thinking of God does not settle it either: a being that cannot fail to exist exists if possible and fails to exist if it is possible for it to fail, and both can be conceived. By contrast, denying that any truth exists, or that any is objective, refutes itself; logic proves it, and science presupposes it. Yet from there being truth no first Truth follows, as Thomas Aquinas warned, nor that anything is objectively good: denying all good refutes itself only if knowing the truth is taken as a good. The study neither affirms nor denies God; its objectivity would clash only with a good that depended on what God approves. That release added 9 theorems to the previous 438.

**v0.26 · Can intuition count as evidence?** Only if it appears more often where the thing is true. If it comes just from an origin that does not track the truth, it proves nothing, however many people share it.

v0.26 preserves the [v0.26 study](estudio_v26.md), the [audit](auditoria_v26.md), and the [log](resultados_v26.txt). The study examines whether human intuition can be evidence of something greater than the individual and of the objectivity of consciousness and morality. It is possible, yet intuition alone does not show it. It is evidence of one's own consciousness, and an intuition that asserts itself against desire shows it does not come from desire, though not where it comes from. An intuition is evidence of a truth only if it is more frequent where that truth holds: if it comes solely from an evolutionary and cultural origin that does not track truth, it is not, however many agree, as in Sharon Street's dilemma. There are three exits: that the origin tracks truth, that intuition responds to truth in addition to its origin, or that independent sources coincide, in which case agreement by k people raises one source's frequencies to the power of k. None can be verified with intuitions alone, because measuring those frequencies requires knowing by another route where the truth lies. The report of an intuition counts no more for others than the intuition does for the one who has it, as William James held. That release added 7 theorems to the previous 431.

**v0.25 · Is accepting that we have duties already an ethical principle?** Not one with content: it only rules out that there are no duties, and it decides no case. What you promise only to yourself you can drop; what you accept before others binds you.

v0.25 preserves the [v0.25 study](estudio_v25.md), the [audit](auditoria_v25.md), and the [log](resultados_v25.txt). The study examines whether accepting that one has moral duties is an ethical principle. It is not a rule with content: accepting that there is some duty only rules out nihilism and decides no case, just like Thomas Aquinas's first principle—do good and avoid evil—which any ethics satisfies with its own division between good and evil. Nor is it what makes duties binding: what one accepts only before oneself one can release, as Hobbes and Kant saw, whereas duties accepted before another—which only the other releases—and those no one releases bind. It is a starting point, because a duty justified by accepting it justifies itself, and that form justifies anything. And it is a condition for deliberation: someone in doubt can set nihilism aside if counting like Ross, though not if putting it into an expected value, as MacAskill objected. Accepting the study's norms means deliberating with them as premises; it makes them neither true nor objective. That release added 10 theorems to the previous 421.

**v0.24 · Does trusting someone put them under a duty?** Trust alone does not let you demand anything if nobody can see what the other person gained. Acceptance does, and whoever makes another person depend on them must deliver or warn in time.

v0.24 preserves the [v0.24 study](estudio_v24.md), the [audit](auditoria_v24.md), and the [log](resultados_v24.txt). The study examines whether an initial act of trust can justify a moral duty. On its own, it is not enough for the one who trusts to demand anything if what the recipient gains is unseen: any claim born solely from having trusted either asks nothing or can leave the recipient worse off. It can ground a silent duty to care for the one who trusted, because duty is measured by what the duty-bearer knows and demand by what others see, as in Løgstrup's silent demand. Acceptance makes it enforceable, and using what was received counts as accepting only if the price was known. Summing and the rule of not wasting do not distinguish between returning it and keeping it. Among those who fulfill only what is enforceable, without a prior promise no one trusts, as in Hume's farmers. And whoever by their act leads another to depend on them must deliver or warn in time, also when it is the one who trusts. That release added 9 theorems to the previous 412.

**v0.23 · Which comes first, the best or the duty?** Logic does not say. If duties stay consistent as options come and go, each one defines the other.

v0.23 preserves the [v0.23 study](estudio_v23.md), the [audit](auditoria_v23.md), and the [log](resultados_v23.txt). The study examines whether "best" can be read off from what one ought to do, so that duty comes first. If what one ought to do is consistent when removing and adding options, a unique "best" emerges from it, and that "best" returns the same duty: the two define each other, and logic does not say which comes first. In summing and in what is guaranteed, one reads back the valuation from which they started; in the rule of not wasting, only half a "best." Without knowledge, one reads what is best given what is known, not what is best in fact. There are duties with no "best" behind them, such as the courtesy of not taking the last fruit, yet they shift when removing or combining options, and if each option is described together with its menu, every duty has a "best" that may say nothing new. That release added 13 theorems to the previous 399.

**v0.22 · Does what is best oblige us to do it?** Not without an extra premise. Often we do not know what is truly best, and we also have to say up to what cost helping is a duty.

v0.22 preserves the [v0.22 study](estudio_v22.md), the [audit](auditoria_v22.md), and the [log](resultados_v22.txt). The study examines whether the objectively best obligates when acting according to an ethics consistent with what is known. Not without an extra premise. The truly best may not be known: with ten miners trapped in one of two shafts, what is due is an act known not to be the best, and a criterion is needed for acting without knowing. Not choosing what is worse for someone and better for no one can always be fulfilled and obligates helping when it costs nothing, yet not pulling a child from a pond if getting wet costs something. Doing what sums highest also obligates throwing oneself on a grenade to save others, leaving nothing above duty. A rule of classes obligates at the pond and not at the grenade, at the cost of a step jump. Given the decision to help, all three are the same rule with more or fewer classes. That release added 9 theorems to the previous 390.

**v0.21 · Is it irrational to keep a preference when something better turns up?** Only if you know the whole truth, the other option serves your own aim better, and no commitment binds you.

v0.21 preserves the [v0.21 study](estudio_v21.md), the [audit](auditoria_v21.md), and the [log](resultados_v21.txt). The study examines whether keeping a preference goes against reason when new information indicates another option is better. Only in one case: when all truth is known, the other option is better for one's own end, and no commitment rules it out. An option better in something does not obligate someone weighing other things: all ends are obligated only by what is worse in nothing. An isolated piece of data leads to something worse only if an error remains standing about the new or the old option, and if the discovered error is common to all beliefs, keeping the preference is what follows from it. If what is felt does not separate real changes from temptations, no rule based on it dominates keeping a resolution, and calmly reconsidering is better. Breaking a promise is approved by the personal route only if all harm to the one who trusted is paid; summing does not see whether it is paid. That release added 7 theorems to the previous 383.

**v0.20 · Does sharing knowledge do more good than harm?** It depends on who receives it, because knowledge serves whatever its holder wants. For the person deciding, the whole truth is never worse than a lie, though a single truth among false beliefs can mislead.

v0.20 preserves the [v0.20 study](estudio_v20.md), the [audit](auditoria_v20.md), and the [log](resultados_v20.txt). The study examines whether passing on what one knows makes good more likely than harm. Knowledge serves the end of whoever holds it: it brings someone who wants good closer to good and someone who wants to harm closer to harm. Knowledge that cannot serve to harm improves things as soon as someone wanting good receives it. Dual-use knowledge is approved by the personal route only if no one wanting to harm receives it, and if will cannot be seen, no rule based on what is seen achieves that; summing approves it by the proportion between good and bad uses. For the listener, the whole truth is never worse than a lie or silence, because lying is deciding for them. Yet an isolated truth, among false beliefs, can worsen a choice, and truth told to an aggressor can harm their victim. That release added 7 theorems to the previous 376.

**v0.19 · Do more conscious beings make the world better?** Not by themselves. New lives do when they are worth living, when cooperation improves the lives of those already here, and when nobody ends up worse off.

v0.19 preserves the [v0.19 study](estudio_v19.md), the [audit](auditoria_v19.md), and the [log](resultados_v19.txt). The study examines whether more consciousness makes the universe better. By itself, no. More lives make it better when voluntary cooperation improves the lives of those who already exist without worsening anyone's, and the new lives are worth living. For that there is no need to sum one person's good with another's, and summing, if admitted, says the same; the average, by contrast, can condemn it. That route has a limit: when more people leave less for each, it stops approving growth, and from there only summing asks for more lives, down to Parfit's conclusion, to which the result of v0.10 leads. That route values those who cooperate, not those who feel, and adding someone who changes no one's life is neither better nor worse: that neutrality cannot be equality without contradicting itself. That release added 9 theorems to the previous 367.

**v0.18 · How can we know whether another being feels?** No experiment settles it. The safe rule is to treat with care any being that experience does not rule out.

v0.18 preserves the [v0.18 study](estudio_v18.md), the [audit](auditoria_v18.md), and the [log](resultados_v18.txt). The study examines what can be known with experience that anyone can repeat and how to act with what is not known. Taking as true whatever no one has refuted accepts both a claim and its opposite when experience does not decide, and passing a test does not prevent that either. A signal is evidence only if it is more frequent where the claim is true, and that of an imitator is not. Experience decides one's own consciousness if believing one feels requires feeling, yet not another's: attributing it requires a bridge that no experiment tests. Across seven cases, from the adult to the conversing program, each clue taken as a boundary leaves out someone whom another includes. Treating whoever experience does not rule out as someone who may feel is the precautionary rule, the tightest of the safe rules. That release added 7 theorems to the previous 360.

**v0.17 · Is a free agreement always fair?** If consent were enough, a cartel formed without force or lies would be fair. But each of the four rules that would condemn it has a cost, such as condemning ordinary competition too.

v0.17 preserves the [v0.17 study](estudio_v17.md), the [audit](auditoria_v17.md), and the [log](resultados_v17.txt). The study examines what makes an exchange just when a pact harms third parties without forcing them, such as a cartel. With consent as the sole criterion, a cartel without force or deception is permissible. To condemn it one must admit that a pact can be unjust even when each of its acts, taken separately, is permissible. Each of the four criteria that admit this has its cost. Not harming third parties also condemns competition. Just price condemns the sole seller and, measured by the price competition would yield, prevents inventing what costs to invent. Fair play depends on the rule, and under a guild's rule it condemns whoever lowers the price. Contracting outside market margin equally condemns the labor union facing competing firms. That release added 5 theorems to the previous 355.

**v0.16 · Can a death be kept apart from a pile of small harms?** Yes, if a harm is weighed only against others of similar severity. The price is that with some sets of options you can choose only if your choice depends on what else is on offer.

v0.16 preserves the [v0.16 study](estudio_v16.md), the [audit](auditoria_v16.md), and the [log](resultados_v16.txt). The study examines whether a death can stay outside the sum of lesser harms by giving up transitivity, so that choice depends on the menu. Giving it up is not enough: the costs of the class from v0.14 did not depend on transitivity. A relevance that depends on the distance between harms does leave long deaths outside the sum without going against the judgment of the one who suffers, yet then there is always a menu from which nothing can be chosen without choice depending on the menu. The study also examines death as an increase in the probability that the universe ceases to contain consciousness: that increase is the probability of being the last conscious being, tiny in a populated universe, and with an unbounded value it obligates following anyone who might be the last. That release added 6 theorems to the previous 349.

**v0.15 · Is it good in itself that the universe contains consciousness?** No: it matters only through those who have it. Giving it unlimited value of its own makes what you owe someone depend on beings that your choice does not affect.

v0.15 preserves the [v0.15 study](estudio_v15.md), the [audit](auditoria_v15.md), and the [log](resultados_v15.txt). The study examines whether it is worth anything for the universe to contain consciousness. By itself, no: consciousness existing has value only through those who have it. Giving it unbounded intrinsic value makes what is owed to someone depend on beings affected by no option, and can go against the judgment of the last conscious being. It also examines the thesis that the value of consciousness tends to infinity: if it only tends to infinity, it does not prevent summing; if it is infinite, no pain can be more severe than the shortest death. That release added 10 theorems to the previous 339.

**v0.14 · Is a death measured by the future it takes away?** If so, no clear line separates deaths from lesser harms, and enough small harms can outweigh any death. The line holds if what counts is the will to keep living.

v0.14 preserves the [v0.14 study](estudio_v14.md), the [audit](auditoria_v14.md), and the [log](resultados_v14.txt). The study examines whether a death weighs by the future it takes away. If it weighs that way, between two deaths taking away almost the same there is only a small step, and with transitivity a class that blocks summing contains all deaths or none. If it contains them, it also contains passing harms more severe than the shortest death, and enough of them outweigh any death. The class and the compensation of earlier releases hold only if the claim to stay alive is measured by the will to live rather than by the future lost. That release added 8 theorems to the previous 331.

**v0.13 · Who should pay the compensation for a harm?** Only someone who truly agrees to pay. Otherwise the problem just moves onto those who pay.

v0.13 preserves the [v0.13 study](estudio_v13.md), the [audit](auditoria_v13.md), and the [log](resultados_v13.txt). The study examines who pays the compensation that, according to v0.12, justifies a class blocking the summing of harms. Only someone who truly consents works as payer: otherwise, the class premise shifts onto the payers, and what everyone would accept before harm occurs clashes with the class unless someone always rejects the risk of dying. That release added 4 theorems to the previous 327.

**v0.12 · Can compensation justify treating grave harms as a class apart?** Yes, if a graver harm is never easier to compensate than a lesser one, and only as far as the means to compensate reach.

v0.12 preserves the [v0.12 study](estudio_v12.md), the [audit](auditoria_v12.md), and the [log](resultados_v12.txt). The study examines whether repair justifies a difference of class blocking the summing of harms. Understood as compensation, it justifies it without comparing people with one another, yet requires that a more severe harm never be easier to compensate and reaches only as far as means reach. That release added 7 theorems to the previous 320.

**v0.11 · Can a sharp line between grave and lesser harms be justified?** Only with two additions: nothing below the line is graver than something above it, and no pile of lesser harms can cross the line.

v0.11 preserves the [v0.11 study](estudio_v11.md), the [audit](auditoria_v11.md), and the [log](resultados_v11.txt). The study examines whether the step jump between harms of different severity can be justified as a difference of class. It shows that a condition is needed—that no harm in the lower class is more severe than one in the higher class—and a premise—that class blocks summing. With them, the step jump is fixed and all weight falls on a single pair of harms. That release added 8 theorems to the previous 312.

**v0.10 · How can harms be compared without adding people up?** There are three ways, each with a price: let enough small harms outweigh a grave one, accept a sudden jump between kinds of harm, or accept preferences that do not line up in order.

v0.10 preserves the [v0.10 study](estudio_v10.md), the [audit](auditoria_v10.md), and the [log](resultados_v10.txt). The study investigates how to compare harms of different severity without summing harms across different people, and shows three exits with their cost: letting enough minor harms outweigh a severe one, admitting a step jump, or giving up transitivity. That release added 11 theorems to the previous 301.

**v0.9 · Does my reason to avoid my suffering give me a reason to avoid yours?** Not by itself: each of the four arguments examined needs an added premise. This release also lists every assumption of the study.

v0.9 preserves the [v0.9 study](estudio_v09.md), the [audit](auditoria_v09.md), and the [log](resultados_v09.txt). The study examines four arguments that try to move from each person's reason regarding their own suffering to reasons regarding the suffering of others: personal identity, the ground of reason, address, and demand. It shows that each adds a premise and fixes how far it reaches. It also gathers in a [single list](estudio_v09.md#7-registro-de-supuestos) the assumptions of the study, with their kind, origin, and what happens when dropping or varying them. That release added 9 theorems to the previous 292.

**v0.8 · Is caring for others a bigger leap than caring for your future self?** No: both need the same kind of logical step. The release also says when numbers count in a rescue, when silence counts as acceptance, and when foreseeing a problem obliges you to act in time.

v0.8 preserves the [v0.8 study](estudio_v08.md), the [audit](auditoria_v08.md), and the [log](resultados_v08.txt). The study shows that prudence and altruism require formal steps of the same kind. It also sets when the number of rescued people counts and proposes a presumed consent to aid someone who cannot respond. Furthermore, it unifies the exact-reach results, specifies when silence counts as acceptance, and when foreseeing a conflict obligates acting in time—including when waiting can only possibly worsen things. Finally, it tests what changes when considering the echo of an act in the collective imaginary. That release added 53 theorems to the previous 239: 97 up to v0.6 and 142 from v0.7.

**v0.7 · Does understanding your suffering give me a reason to help?** Not through logic alone, nor through treating everyone the same whatever their name: a further premise is needed.

v0.7 preserves the [study on wills, invariance, experience, and learning](estudio_v07.md), the [audit](auditoria_v07.md), and the [log](resultados_v07.txt).

**v0.6 · Would a fully rational will always reject injustice?** Not necessarily: someone can recognize a harm, take it into account, and still choose it. And a better result for the group does not say who may decide for whom.

v0.6 preserves the [study on integrity, justice, and natural law](estudio_v06.md), the [audit](auditoria_v06.md), and the [historical log](resultados_v06.txt).

**v0.5 · Does knowing that something is wrong make you reject it?** No: someone can know it, and know that they did it, without feeling it or rejecting it. The release also separates being able to do something from having the right to do it.

v0.5 preserves the [v0.5 report](informe_v05.md) and the [log](resultados_v05.txt). Lean checked its 18 theorems later, together with v0.6 ([log](resultados_v06.txt)).

**v0.4 · Where does the study start?** With five proposals open to revision (N1–N5): those who feel matter, nobody has privileges for who they are, nobody may subjugate another, agreements must be free, and defense has limits.

v0.4 preserves the [v0.4 study](estudio_v04.md). Lean checked its 21 theorems later, together with v0.6 ([log](resultados_v06.txt)).

## Dependencies between versions

v0.7 uses permutations of identities, pointwise partial order, and cardinality of finite sets from Mathlib. v0.8 additionally uses swapping of two persons. Versions v0.4 to v0.6 only import libraries distributed with Lean and their own modules. v0.9 and v0.10 only import their own modules; v0.11 additionally imports module `Gravedad` from v0.10; v0.12 and v0.13 import modules `Clase` and `Ejemplo` from v0.11; v0.14 imports module `Gravedad` from v0.10, `Clase` from v0.11, and `Reparacion` from v0.12; v0.15 imports module `Ejemplo` from v0.14; and v0.16 imports module `Muerte` from v0.14 and `Ejemplo` from v0.15. v0.17 imports nothing; v0.18 imports module `Silencio` from v0.8; v0.19 imports module `Gravedad` from v0.10; v0.20 imports module `Poblacion` from v0.19; v0.21 imports modules `Saber` and `Difusion` from v0.20 and `Poblacion` from v0.19; v0.22 only imports its own modules; v0.23 imports modules `Suma` and `Mineros` from v0.22 and `Menu` from v0.16; v0.24 imports module `Compromiso` from v0.21 and modules `Suma` and `Mineros` from v0.22; v0.25 imports module `Revelado` from v0.23; v0.26 only imports its own modules; v0.27 imports none; v0.28 only imports its own modules; v0.29 and v0.30 additionally import module `Gravedad` from v0.10; v0.31 imports modules `Bueno`, `Ausencia`, and `Supremo` from v0.30 and `Gravedad` from v0.10; v0.32 imports module `Supremo` from v0.30, `Absoluto` from v0.31, and `Gravedad` from v0.10; v0.33 imports module `MenosMalo` from v0.32; v0.34 imports module `Autoridad` from v0.33; v0.35 imports module `MenosMalo` from v0.32; v0.36 imports modules from v0.33, v0.34, and v0.35; v0.37 imports modules from v0.32, v0.33, and v0.35; v0.38 imports module `Poder` from v0.34; v0.39 imports modules `Previsibilidad` and `Reparacion` from v0.38; v0.40 imports module `Subsidiariedad` from v0.37; v0.41 imports module `JuezPropio` from v0.40; v0.42 imports modules from v0.34 to v0.41; v0.43 imports module `Poder` from v0.34 and modules `Terceros` and `Esferas` from v0.41; v0.44 imports `Moral` from v0.28, `Reparacion` from v0.38, `JuezPropio` from v0.40, `Esferas` from v0.41, and `Interdependencia` and `NoCooperantes` from v0.43; v0.45 imports `Mercado` from v0.17, `JuezPropio` and `Contrapesos` from v0.40, `Interdependencia` from v0.43, and `CeguerasPrecio` from v0.44; v0.46 imports `FalloLocal` from v0.37, `Contrapesos` and `Reciprocidad` from v0.40, `MapaFrontera` from v0.42, and `Interdependencia` from v0.43; v0.47 imports `Poder` from v0.34, `JuezPropio` from v0.40, `MapaFrontera` from v0.42, and `PresionSocialYLimites`, `ComplejidadComoBarrera`, and `CriterioLeySobrante` from v0.46; v0.48 imports `Saber` from v0.18, `Acuerdo` from v0.26, `Autoridad` from v0.33, `Poder` from v0.34, `FalloLocal` from v0.37, `JuezPropio`, `Contrapesos`, and `Reciprocidad` from v0.40, `MapaFrontera` from v0.42, and `ComplejidadComoBarrera` from v0.46; v0.49 imports `Saber` from v0.18, `FalloLocal` from v0.37, `JuezPropio`, `Contrapesos`, and `Reciprocidad` from v0.40, `MapaFrontera` from v0.42, `CeguerasPrecio` from v0.44, `MonopolioSinEstado` from v0.45, and `ComplejidadComoBarrera` from v0.46; and v0.50 imports `Estanque` from v0.22, `Poder` from v0.34, `MapaFrontera` from v0.42, and `Interdependencia` from v0.43. Each query `lake env lean lean/Estudio_vX.lean` prints the transitive dependencies of that release's theorems, even when Lake reuses prior builds. [Lean 4.19.0](https://github.com/leanprover/lean4/releases/tag/v4.19.0) · [Pinned Mathlib](https://github.com/leanprover-community/mathlib4/tree/c44e0c8ee63ca166450922a373c7409c5d26b00b).

Python only needs the standard library. v0.6 searches for models across tables of judgments, signals, affective profiles, and payoffs, and checks what happens when premises are dropped. A universal result over arbitrary types or unbounded times requires a separate argument.

## Logs

Each log `resultados_vX.txt` preserves the commands exactly as they were run. Up to v0.30 they carry the paths from back then, when all files were in the main folder; up to v0.43 they preserve in their text the original historical names with which they were run; from v0.44 onward they reflect the current naming. In them, the home directory is abbreviated as `~`. The check performed when organizing the files into folders is in the [publication log](resultados_publicacion.txt).

## Formal sources for v0.50

| File | Question |
|---|---|
| [LimiteMinimizacionExtrema](../lean/Estudio_v50/LimiteMinimizacionExtrema.lean) | Why does demanding minimizing the footprint at the expense of vital well-being or requiring a negative balance in an already clean environment fail (v0.22, v0.34)? |
| [CuotasDesigualesYRegeneracion](../lean/Estudio_v50/CuotasDesigualesYRegeneracion.lean) | How should sustainable quotas be divided under unequal vital needs (v0.43), and how does net regeneration expand the margin? |
| [SobrecargaReparacionYSupererogacion](../lean/Estudio_v50/SobrecargaReparacionYSupererogacion.lean) | How are excess requiring repair, fair compliance, supererogatory regeneration, and inherited debt without ruin separated (v0.39)? |
| [SustitucionLimpiaYFrontera](../lean/Estudio_v50/SustitucionLimpiaYFrontera.lean) | Why does clean substitution outperform both extremes, and how does ecological footprint sit in three zones (v0.42)? |
| [Root of v0.50](../lean/Estudio_v50.lean) | Imports and axiom queries |

## Formal sources for v0.49

| File | Question |
|---|---|
| [VerificacionSinArbitro](../lean/Estudio_v49/VerificacionSinArbitro.lean) | What do Bitcoin and open ledgers demonstrate about mechanical verification without a single referee and credible exit (v0.37, v0.40)? |
| [FronteraMundoFisico](../lean/Estudio_v49/FronteraMundoFisico.lean) | Why does a digital ledger not decide physical facts (v0.18), reintroduce the referee problem at the oracle (v0.40), and require balancing irreversibility and mediation? |
| [ConcentracionYComunes](../lean/Estudio_v49/ConcentracionYComunes.lean) | Why does stateless security depend on an honest majority and remain exposed to concentration from fixed costs, network effects, and commons collapse (v0.43–v0.46)? |
| [HerramientaYFrontera](../lean/Estudio_v49/HerramientaYFrontera.lean) | Which four conditions delimit proper referee-free use, and how does it sit in the three zones (v0.42)? |
| [Root of v0.49](../lean/Estudio_v49.lean) | Imports and axiom queries |

## Formal sources for v0.48

| File | Question |
|---|---|
| [CausaYEstadoAlterado](../lean/Estudio_v48/CausaYEstadoAlterado.lean) | Why do mystical experience and witness agreement fail to decide between a transcendent reality and an altered state (v0.18, v0.26)? |
| [TestigosContradictorios](../lean/Estudio_v48/TestigosContradictorios.lean) | Why do conflicting mystical witnesses prevent mystical experience from conferring authority on its own (v0.33, v0.34)? |
| [LegitimacionPolitica](../lean/Estudio_v48/LegitimacionPolitica.lean) | How does mystical legitimation of governments break transparency, reciprocity, and citizen recall (v0.40, v0.46)? |
| [EsferaEspiritualYFrontera](../lean/Estudio_v48/EsferaEspiritualYFrontera.lean) | Which four conditions make voluntary spiritual communities compatible, and how does the mystical fit into three zones (v0.37, v0.42)? |
| [Root of v0.48](../lean/Estudio_v48.lean) | Imports and axiom queries |

## Formal sources for v0.47

| File | Question |
|---|---|
| [AsimetriaYComposibilidad](../lean/Estudio_v47/AsimetriaYComposibilidad.lean) | Why is defending equal liberty not self-contradictory (v0.34), and why do both unlimited toleration and peaceful repression collapse? |
| [IdeasFuerzaYCorte](../lean/Estudio_v47/IdeasFuerzaYCorte.lean) | Why does separating peaceful debate from force and imminent incitement dominate both extremes and flag censorship of ideas as a redundant law (v0.46)? |
| [CapturaDelCensor](../lean/Estudio_v47/CapturaDelCensor.lean) | How does an unaccountable censor abuse power, why does a vague label reopen collusion (v0.40, v0.46), and how does it induce silence in peaceful dissidents? |
| [FronteraTolerancia](../lean/Estudio_v47/FronteraTolerancia.lean) | Which four independent requirements distinguish legitimate defense from censorial abuse, and how does institutional stability (Rawls) draw the boundary in three zones (v0.42)? |
| [Root of v0.47](../lean/Estudio_v47.lean) | Imports and axiom queries |

## Formal sources for v0.46

| File | Question |
|---|---|
| [PresionSocialYLimites](../lean/Estudio_v46/PresionSocialYLimites.lean) | When does shared morality with social pressure suffice without coercive law, and where does it fail structurally? |
| [DesplazamientoMoral](../lean/Estudio_v46/DesplazamientoMoral.lean) | When does a formal fine crowd out moral motivation and worsen the outcome versus when is it necessary? |
| [ComplejidadComoBarrera](../lean/Estudio_v46/ComplejidadComoBarrera.lean) | How does legal hypercomplexity extinguish citizen transparency (v0.40) and drive out small competitors (v0.45)? |
| [CriterioLeySobrante](../lean/Estudio_v46/CriterioLeySobrante.lean) | Which four-filter criterion identifies redundant laws, preserves the minimum floor, and leaves intermediate risks to pluralism (v0.42)? |
| [Root of v0.46](../lean/Estudio_v46.lean) | Imports and axiom queries |

## Formal sources for v0.45

| File | Question |
|---|---|
| [MargenCero](../lean/Estudio_v45/MargenCero.lean) | When does free entry erode profit margin toward zero, and why can a zero average hide a monopoly? |
| [MonopolioSinEstado](../lean/Estudio_v45/MonopolioSinEstado.lean) | Which monopolies and rents arise even without state intervention (fixed costs, network effects, and cartels)? |
| [InnovacionYMargen](../lean/Estudio_v45/InnovacionYMargen.lean) | Why does dynamic competition outperform both forced zero margin and permanent monopoly? |
| [CapturaYLibreEntrada](../lean/Estudio_v45/CapturaYLibreEntrada.lean) | How does reciprocal oversight prevent monopoly capture without losing the common floor over shared goods? |
| [Root of v0.45](../lean/Estudio_v45.lean) | Imports and axiom queries |

## Formal sources for v0.44

| File | Question |
|---|---|
| [Calculo](../lean/Estudio_v44/Calculo.lean) | When do price signals save waste compared to any blind fixed plan, and where does that advantage disappear? |
| [HechoYValor](../lean/Estudio_v44/HechoYValor.lean) | Is the fact of less waste enough to declare a world without prices worse, or is an explicit evaluative premise needed? |
| [CeguerasPrecio](../lean/Estudio_v44/CeguerasPrecio.lean) | Which three structural failures does price calculation suffer without a moral floor (commons, abuse, and sentient beings without money)? |
| [FueraDeMercado](../lean/Estudio_v44/FueraDeMercado.lean) | Why does putting a price on public offices, legal impunity, moral harm, or human life corrupt common rules? |
| [Root of v0.44](../lean/Estudio_v44.lean) | Imports and axiom queries |

## Formal sources for v0.43

| File | Question |
|---|---|
| [Generaciones](../lean/Estudio_v43/Generaciones.lean) | How can young children and vulnerable elders be sustained without simultaneous exchange or blind obedience? |
| [NoCooperantes](../lean/Estudio_v43/NoCooperantes.lean) | How can sentient beings who cannot bargain or cooperate be protected without imposing duties on them? |
| [Interdependencia](../lean/Estudio_v43/Interdependencia.lean) | Why does the isolated bilateral rule fail in the face of collective harms from accumulation? |
| [MoziYMencio](../lean/Estudio_v43/MoziYMencio.lean) | How does just graded care resolve the classical Chinese debate between Mozi and Mencius? |
| [Root of v0.43](../lean/Estudio_v43.lean) | Imports and axiom queries |

## Formal sources for v0.42

| File | Question |
|---|---|
| [Mundo](../lean/Estudio_v42/Mundo.lean) | Are the seven pillars of the study (v0.33 to v0.41) jointly consistent in a single non-empty model? |
| [Independencia](../lean/Estudio_v42/Independencia.lean) | Is each pillar necessary, or does any turn out to be redundant when dropped in stress tests? |
| [Tensiones](../lean/Estudio_v42/Tensiones.lean) | Does the theory admit reasonable pluralism among valid societies, and where do the logical gap and ties persist? |
| [MapaFrontera](../lean/Estudio_v42/MapaFrontera.lean) | How are the objective, overlap, and subjective zones formally separated across all valid societies? |
| [Root of v0.42](../lean/Estudio_v42.lean) | Imports and axiom queries |

## Formal sources for v0.41

| File | Question |
|---|---|
| [Niveles](../lean/Estudio_v41/Niveles.lean) | Is prioritizing one's own loved ones compatible with strictly anonymous rules? |
| [Esferas](../lean/Estudio_v41/Esferas.lean) | What separates legitimate care in the private sphere from nepotism in a public office? |
| [Terceros](../lean/Estudio_v41/Terceros.lean) | How far do bonds reach in the face of direct harms and extreme emergencies of others? |
| [Voluntad](../lean/Estudio_v41/Voluntad.lean) | Where do legitimate special duties come from as opposed to imposed group labels? |
| [Root of v0.41](../lean/Estudio_v41.lean) | Imports and axiom queries |

## Formal sources for v0.40

| File | Question |
|---|---|
| [Jerarquia](../lean/Estudio_v40/Jerarquia.lean) | Can a finite hierarchy watch everyone without an unaccountable top, or does it require a reciprocal cycle? |
| [JuezPropio](../lean/Estudio_v40/JuezPropio.lean) | What happens when the referee is judge in their own cause versus under reciprocal accountability? |
| [Contrapesos](../lean/Estudio_v40/Contrapesos.lean) | Do mutual checks and balances suffice against collusion, or are transparency and citizen recall needed? |
| [Reciprocidad](../lean/Estudio_v40/Reciprocidad.lean) | Does reciprocal oversight restore the subsidiarity of v0.37, and where does the limit of bureaucracy lie? |
| [Root of v0.40](../lean/Estudio_v40.lean) | Imports and axiom queries |

## Formal sources for v0.39

| File | Question |
|---|---|
| [Accidente](../lean/Estudio_v39/Accidente.lean) | Why does every bilateral split fail in a large unforeseeable accident, and when does a shared fund solve it? |
| [QuienResponde](../lean/Estudio_v39/QuienResponde.lean) | Which group is legitimately liable toward unrelated third parties with no shared activity or pact? |
| [Abuso](../lean/Estudio_v39/Abuso.lean) | What happens if the fund covers avoidable recklessness equally with unforeseeable bad luck? |
| [Respaldo](../lean/Estudio_v39/Respaldo.lean) | How can the victim be backed when the culpable party cannot pay without erasing the debt or moral acknowledgment? |
| [Root of v0.39](../lean/Estudio_v39.lean) | Imports and axiom queries |

## Formal sources for v0.38

| File | Question |
|---|---|
| [Reparacion](../lean/Estudio_v38/Reparacion.lean) | How far does measuring harm by market repair cost go, including moral harm and irreparable death? |
| [Previsibilidad](../lean/Estudio_v38/Previsibilidad.lean) | Can the control principle and actual harm be combined in a single measure, or must blame and repair be separated? |
| [Intencion](../lean/Estudio_v38/Intencion.lean) | What separates using harm as a means from causing it as a foreseen side effect? |
| [Cadena](../lean/Estudio_v38/Cadena.lean) | How is chain liability divided when a free third party intervenes? |
| [Root of v0.38](../lean/Estudio_v38.lean) | Imports and axiom queries |

## Formal sources for v0.37

| File | Question |
|---|---|
| [Mayoria](../lean/Estudio_v37/Mayoria.lean) | What failures do unanimity (veto) and majority rule (Condorcet and agenda) have? |
| [Centralizado](../lean/Estudio_v37/Centralizado.lean) | When does decentralization win on separable matters, local information, and exit? |
| [FalloLocal](../lean/Estudio_v37/FalloLocal.lean) | Where does decentralization alone fail regarding third parties, shared goods, and minorities with no exit? |
| [Subsidiariedad](../lean/Estudio_v37/Subsidiariedad.lean) | Does subsidiarity outperform both extremes, and what happens if the common floor becomes corrupt? |
| [Root of v0.37](../lean/Estudio_v37.lean) | Imports and axiom queries |

## Formal sources for v0.36

| File | Question |
|---|---|
| [Cuidado](../lean/Estudio_v36/Cuidado.lean) | Does mutual care stabilize the pact of v0.35, and what happens with unilateral care? |
| [Parcialidad](../lean/Estudio_v36/Parcialidad.lean) | What separates selective love from universal love before third parties and ties? |
| [Limites](../lean/Estudio_v36/Limites.lean) | Does love authorize paternalism or a duty of involuntary affection? |
| [Propuesta](../lean/Estudio_v36/Propuesta.lean) | Is the proposal "universal love under justice (N3–N4)" consistent? |
| [Root of v0.36](../lean/Estudio_v36.lean) | Imports and axiom queries |

## Formal sources for v0.35

| File | Question |
|---|---|
| [Choque](../lean/Estudio_v35/Choque.lean) | Do personal liberty (N3) and "not wasting" clash under rational preferences? |
| [Tolerancia](../lean/Estudio_v35/Tolerancia.lean) | Does it suffice for a single person to be tolerant to reconcile them? |
| [Acuerdo](../lean/Estudio_v35/Acuerdo.lean) | What do the rights game (Nozick) and the free pact (N4) achieve, and where does a pact without a bond fail? |
| [Inestable](../lean/Estudio_v35/Inestable.lean) | Does N3 itself clash without using "not wasting" when preferences flip depending on the other person? |
| [Root of v0.35](../lean/Estudio_v35.lean) | Imports and axiom queries |

## Formal sources for v0.34

| File | Question |
|---|---|
| [NoForzar](../lean/Estudio_v34/NoForzar.lean) | Does not having a duty to obey suffice for forcing to be forbidden? |
| [Simetria](../lean/Estudio_v34/Simetria.lean) | Does a single tyrant survive under anonymity? What precedence can break ties? |
| [Poder](../lean/Estudio_v34/Poder.lean) | What do "ought implies can," agglomeration, and joint realizability across persons add? |
| [Nucleo](../lean/Estudio_v34/Nucleo.lean) | Does the extended logical core create duties, and does it admit consistent non-empty rules? |
| [Root of v0.34](../lean/Estudio_v34.lean) | Imports and axiom queries |

## Formal sources for v0.33

| File | Question |
|---|---|
| [Juez](../lean/Estudio_v33/Juez.lean) | Can a proposal judge itself better by its own criterion? |
| [Autoridad](../lean/Estudio_v33/Autoridad.lean) | Which titles can confer authority on their own without contradiction? |
| [Conceptos](../lean/Estudio_v33/Conceptos.lean) | Is it contradictory to take imagining for approving, or knowing evil for committing it? |
| [Contenido](../lean/Estudio_v33/Contenido.lean) | What does coherence leave undecided? |
| [Root of v0.33](../lean/Estudio_v33.lean) | Imports and axiom queries |

## Formal sources for v0.32

| File | Question |
|---|---|
| [BienConocido](../lean/Estudio_v32/BienConocido.lean) | What does the best known good give, and where is it missing? |
| [MenosMalo](../lean/Estudio_v32/MenosMalo.lean) | When is the least bad the best known? |
| [Objetivo](../lean/Estudio_v32/Objetivo.lean) | What is objective about the best known under each reading of "known"? |
| [Root of v0.32](../lean/Estudio_v32.lean) | Imports and axiom queries |

## Formal sources for v0.31

| File | Question |
|---|---|
| [LoMejor](../lean/Estudio_v31/LoMejor.lean) | What does "the best is good" yield under its three readings? |
| [BuenoMalo](../lean/Estudio_v31/BuenoMalo.lean) | What does "good is better than bad" add? |
| [Absoluto](../lean/Estudio_v31/Absoluto.lean) | What does the absolutely best yield, and where does it fail? |
| [Root of v0.31](../lean/Estudio_v31.lean) | Imports and axiom queries |

## Formal sources for v0.30

| File | Question |
|---|---|
| [Bueno](../lean/Estudio_v30/Bueno.lean) | What does "good is better" yield together with the axioms of v0.29? |
| [Ausencia](../lean/Estudio_v30/Ausencia.lean) | Does Brogan's definition make truth good? |
| [Indiferente](../lean/Estudio_v30/Indiferente.lean) | Does "good is better" follow from Chisholm and Sosa's definition? |
| [Supremo](../lean/Estudio_v30/Supremo.lean) | Does the axiom yield a supreme good? |
| [Root of v0.30](../lean/Estudio_v30.lean) | Imports and axiom queries |

## Formal sources for v0.29

| File | Question |
|---|---|
| [Axiomas](../lean/Estudio_v29/Axiomas.lean) | What follows from truth existing objectively and being better? |
| [Promedio](../lean/Estudio_v29/Promedio.lean) | Does knowing worsen expected value? Can one hypothesis fit better with everything? |
| [Imponer](../lean/Estudio_v29/Imponer.lean) | Does knowing the truth being better give a right to impose it? |
| [Explicar](../lean/Estudio_v29/Explicar.lean) | Does God fit better with objective good and evil? |
| [Root of v0.29](../lean/Estudio_v29.lean) | Imports and axiom queries |

## Formal sources for v0.28

| File | Question |
|---|---|
| [Validez](../lean/Estudio_v28/Validez.lean) | Does valid reasoning make its conclusion true? |
| [Cierre](../lean/Estudio_v28/Cierre.lean) | Does someone who knows the premises and deduces well know the conclusion? |
| [Nuevo](../lean/Estudio_v28/Nuevo.lean) | Does deducing give new knowledge? |
| [Premisas](../lean/Estudio_v28/Premisas.lean) | Where do first premises and the rule of deduction come from? |
| [Ignorancia](../lean/Estudio_v28/Ignorancia.lean) | Does not being able to deny something prove it? |
| [Moral](../lean/Estudio_v28/Moral.lean) | Does an objective morality follow from an objective good? |
| [Root of v0.28](../lean/Estudio_v28.lean) | Imports and axiom queries |

## Formal sources for v0.27

| File | Question |
|---|---|
| [Mal](../lean/Estudio_v27/Mal.lean) | Does evil contradict an all-powerful and good God? |
| [Omnisciencia](../lean/Estudio_v27/Omnisciencia.lean) | Does Cantor's theorem prevent knowing everything? |
| [Pensar](../lean/Estudio_v27/Pensar.lean) | Does thinking of God suffice for God to exist? |
| [Bien](../lean/Estudio_v27/Bien.lean) | Does truth, or good, require a being that is its measure? Does good depend on what God approves? |
| [Negar](../lean/Estudio_v27/Negar.lean) | Which denials refute themselves? |
| [Root of v0.27](../lean/Estudio_v27.lean) | Imports and axiom queries |

## Formal sources for v0.26

| File | Question |
|---|---|
| [Origen](../lean/Estudio_v26/Origen.lean) | Is an intuition coming from an origin that does not track truth evidence of it? |
| [Acuerdo](../lean/Estudio_v26/Acuerdo.lean) | How much does it add when many people agree? |
| [Imponerse](../lean/Estudio_v26/Imponerse.lean) | What does an intuition that goes against desire show? |
| [Relato](../lean/Estudio_v26/Relato.lean) | How much does the report of an experience count for others? |
| [Root of v0.26](../lean/Estudio_v26.lean) | Imports and axiom queries |

## Formal sources for v0.25

| File | Question |
|---|---|
| [Neutral](../lean/Estudio_v25/Neutral.lean) | Does accepting that there are duties decide any case? |
| [Principio](../lean/Estudio_v25/Principio.lean) | What content does the first principle—doing good and avoiding evil—have? |
| [Atarse](../lean/Estudio_v25/Atarse.lean) | Does a duty that one can release oneself bind? And one released by another or by no one? |
| [Primero](../lean/Estudio_v25/Primero.lean) | Can the first duty be justified with another? |
| [Nihilismo](../lean/Estudio_v25/Nihilismo.lean) | Can nihilism be set aside when deliberating without knowing? |
| [Root of v0.25](../lean/Estudio_v25.lean) | Imports and axiom queries |

## Formal sources for v0.24

| File | Question |
|---|---|
| [Reglas](../lean/Estudio_v24/Reglas.lean) | Do summing, not wasting, and the personal route distinguish between returning it and keeping it? |
| [Exigir](../lean/Estudio_v24/Exigir.lean) | What can be demanded of the recipient? What changes upon accepting or using what was received? |
| [Dependencia](../lean/Estudio_v24/Dependencia.lean) | Is a prior duty needed to trust? Who must deliver or warn? And in an emergency? |
| [Root of v0.24](../lean/Estudio_v24.lean) | Imports and axiom queries |

## Formal sources for v0.23

| File | Question |
|---|---|
| [Revelado](../lean/Estudio_v23/Revelado.lean) | When is there a "best" behind a duty? Is it unique? Does it return the same duty? |
| [Reglas](../lean/Estudio_v23/Reglas.lean) | Which "best" is read in summing, in what is guaranteed, and in not wasting? And without knowing? |
| [SinMejor](../lean/Estudio_v23/SinMejor.lean) | Are there duties with no "best" behind them? What do they cost? |
| [Root of v0.23](../lean/Estudio_v23.lean) | Imports and axiom queries |

## Formal sources for v0.22

| File | Question |
|---|---|
| [Mineros](../lean/Estudio_v22/Mineros.lean) | Can an act known not to be the best be due? Does the rule of not wasting decide without knowing? |
| [Desperdicio](../lean/Estudio_v22/Desperdicio.lean) | Can the rule of never choosing what is worse for someone and better for no one always be fulfilled? |
| [Suma](../lean/Estudio_v22/Suma.lean) | When do that rule and summing obligate helping? Does summing leave anything above duty? |
| [Estanque](../lean/Estudio_v22/Estanque.lean) | Which rule obligates at the pond and not at the grenade? What do the three rules have in common? |
| [Root of v0.22](../lean/Estudio_v22.lean) | Imports and axiom queries |

## Formal sources for v0.21

| File | Question |
|---|---|
| [Juicio](../lean/Estudio_v21/Juicio.lean) | What does someone lose who keeps their preference knowing the whole truth? When does knowing another option is better obligate all ends? |
| [Revision](../lean/Estudio_v21/Revision.lean) | Which error requires moving to a worse option? What follows from discovering a common error? |
| [Resolucion](../lean/Estudio_v21/Resolucion.lean) | Can a rule based on what is felt separate temptation from a real change? |
| [Compromiso](../lean/Estudio_v21/Compromiso.lean) | When do the personal route and summing approve breaking a promise for a better option? |
| [Root of v0.21](../lean/Estudio_v21.lean) | Imports and axiom queries |

## Formal sources for v0.20

| File | Question |
|---|---|
| [Saber](../lean/Estudio_v20/Saber.lean) | Does knowing more bring one closer to good? Can an isolated truth worsen things? |
| [Mentira](../lean/Estudio_v20/Mentira.lean) | Does lying decide for the other? What do truth, lying, and silence do before an aggressor? |
| [Difusion](../lean/Estudio_v20/Difusion.lean) | When do the personal route and summing approve passing on knowledge? And if will cannot be seen? |
| [Root of v0.20](../lean/Estudio_v20.lean) | Imports and axiom queries |

## Formal sources for v0.19

| File | Question |
|---|---|
| [Poblacion](../lean/Estudio_v19/Poblacion.lean) | Does cooperation without summing suffice? What does it not see? |
| [Limite](../lean/Estudio_v19/Limite.lean) | How far does each criterion approve growing? Does summing lead to Parfit's conclusion? |
| [Neutralidad](../lean/Estudio_v19/Neutralidad.lean) | Can the neutrality of adding someone be equality? |
| [Root of v0.19](../lean/Estudio_v19.lean) | Imports and axiom queries |

## Formal sources for v0.18

| File | Question |
|---|---|
| [Saber](../lean/Estudio_v18/Saber.lean) | What does taking the unrefuted as true accept? Does passing a test suffice? When is a signal evidence? |
| [Mentes](../lean/Estudio_v18/Mentes.lean) | Does experience decide one's own consciousness and another's? |
| [Precaucion](../lean/Estudio_v18/Precaucion.lean) | Which rule protects someone who might feel? What do five bridges say across seven cases? |
| [Root of v0.18](../lean/Estudio_v18.lean) | Imports and axiom queries |

## Formal sources for v0.17

| File | Question |
|---|---|
| [Mercado](../lean/Estudio_v17/Mercado.lean) | Which price sells more? Is a cartel distinguished from a sole seller by its effects? Which prices allow inventing? |
| [Pacto](../lean/Estudio_v17/Pacto.lean) | What does fair play prohibit? What do five readings of N4's third-party clause condemn across nine cases? |
| [Root of v0.17](../lean/Estudio_v17.lean) | Imports and axiom queries |

## Formal sources for v0.16

| File | Question |
|---|---|
| [Menu](../lean/Estudio_v16/Menu.lean) | Does class change anything without transitivity? What does it cost for a long death to rank ahead of any number of minor harms? |
| [Ejemplo](../lean/Estudio_v16/Ejemplo.lean) | Can a long death stay outside the sum while respecting the judgment of the one who suffers? |
| [Probabilidad](../lean/Estudio_v16/Probabilidad.lean) | What does it cost to value death by how much it raises the risk of no consciousness remaining? |
| [Root of v0.16](../lean/Estudio_v16.lean) | Imports and axiom queries |

## Formal sources for v0.15

| File | Question |
|---|---|
| [Conciencia](../lean/Estudio_v15/Conciencia.lean) | What does giving intrinsic value to consciousness existing cost? Does present consciousness imply it has always existed? |
| [Ejemplo](../lean/Estudio_v15/Ejemplo.lean) | Does a value of death tending to infinity prevent summing? And an infinite one? |
| [Root of v0.15](../lean/Estudio_v15.lean) | Imports and axiom queries |

## Formal sources for v0.14

| File | Question |
|---|---|
| [Muerte](../lean/Estudio_v14/Muerte.lean) | Can death form a separate class if it weighs by the future it takes away? |
| [Ejemplo](../lean/Estudio_v14/Ejemplo.lean) | What changes if every death weighs more than any passing harm? |
| [Root of v0.14](../lean/Estudio_v14.lean) | Imports and axiom queries |

## Formal sources for v0.13

| File | Question |
|---|---|
| [Riesgo](../lean/Estudio_v13/Riesgo.lean) | When is unanimous judgment before harm compatible with class? |
| [Ejemplo](../lean/Estudio_v13/Ejemplo.lean) | What changes if it is known who will die? |
| [Root of v0.13](../lean/Estudio_v13.lean) | Imports and axiom queries |

## Formal sources for v0.12

| File | Question |
|---|---|
| [Reparación](../lean/Estudio_v12/Reparacion.lean) | What does compensation require, and how far does it block summing? |
| [Ejemplo](../lean/Estudio_v12/Ejemplo.lean) | How far does it reach with limited means, and what happens if autonomy is not compensated? |
| [Root of v0.12](../lean/Estudio_v12.lean) | Imports and axiom queries |

## Formal sources for v0.11

| File | Question |
|---|---|
| [Clase](../lean/Estudio_v11/Clase.lean) | What does it require for a class to block summing harms, and which high class is the largest coherent one? |
| [Ejemplo](../lean/Estudio_v11/Ejemplo.lean) | Does classifying by the affected good suffice, and what judgments does class without cycles give? |
| [Root of v0.11](../lean/Estudio_v11.lean) | Imports and axiom queries |

## Formal sources for v0.10

| File | Question |
|---|---|
| [Gravedad](../lean/Estudio_v10/Gravedad.lean) | What follows without trade-offs between severities, where do small steps lead, and where can a step jump sit? |
| [Regímenes](../lean/Estudio_v10/Regimenes.lean) | Is every premise of the trilemma needed? |
| [Menú](../lean/Estudio_v10/Menu.lean) | What happens when choosing where comparison forms a cycle? |
| [Root of v0.10](../lean/Estudio_v10.lean) | Imports and axiom queries |

## Formal sources for v0.9

| File | Question |
|---|---|
| [Identidad](../lean/Estudio_v09/Identidad.lean) | Does only psychological connectedness mattering (Parfit) lead to others? |
| [Publicidad](../lean/Estudio_v09/Publicidad.lean) | How far do normative publicity, the ground of reason, and address (Nagel, Korsgaard) reach? |
| [Exigencia](../lean/Estudio_v09/Exigencia.lean) | What does demanding something from another commit one to (Darwall)? |
| [Rutas](../lean/Estudio_v09/Rutas.lean) | Can several routes be fulfilled at once without reaching an animal in pain? |
| [Root of v0.9](../lean/Estudio_v09.lean) | Imports and axiom queries |

## Formal sources for v0.8

| File | Question |
|---|---|
| [Método](../lean/Estudio_v08/Metodo.lean) | What form do exact-reach results share, and where do they stop applying? |
| [Instancias](../lean/Estudio_v08/Instancias.lean) | Are twelve theorems from v0.7 re-derived with that common form? |
| [Paridad](../lean/Estudio_v08/Paridad.lean) | Does prudence have any formal advantage over altruism? |
| [Número](../lean/Estudio_v08/Numero.lean) | Which premises make the number of rescued people count? |
| [Urgencia](../lean/Estudio_v08/Urgencia.lean) | When can someone who cannot consent be aided? |
| [Silencio](../lean/Estudio_v08/Silencio.lean) | When does keeping silent count as accepting? |
| [Previsión](../lean/Estudio_v08/Prevision.lean) | When does foreseeing a conflict obligate acting in time? |
| [Mal menor](../lean/Estudio_v08/MalMenor.lean) | Does the possibility of worsening suffice, and what risk of error remains? |
| [Imaginario](../lean/Estudio_v08/Imaginario.lean) | Does considering what an act teaches others change anything? |
| [Root of v0.8](../lean/Estudio_v08.lean) | Imports and axiom queries |

## Formal sources for v0.7

| File | Question |
|---|---|
| [Fundamentos](../lean/Estudio_v07/Fundamentos.lean) | What does a descriptive fact allow inferring? |
| [Simetría](../lean/Estudio_v07/Simetria.lean) | Which reasons reach other people under permutation of identities? |
| [Aprendizaje](../lean/Estudio_v07/Aprendizaje.lean) | When does a signal suffice to judge, and when does revision converge? |
| [Juegos](../lean/Estudio_v07/Juegos.lean) | Who wins and who bears the burdens of an equilibrium across stages? |
| [Ideales](../lean/Estudio_v07/Ideales.lean) | When does a profile superior on all criteria exist or get reached? |
| [Auxilio](../lean/Estudio_v07/Auxilio.lean) | When must the witness give or seek aid, and how are two incompatible rescues resolved? |
| [Derecho](../lean/Estudio_v07/Derecho.lean) | What follows from the right to life, from a promise, and from a title of authority? |
| [No agresión](../lean/Estudio_v07/NoAgresion.lean) | When can an improvement be established, and what decision power rules out unilateral imposition? [Analysis of P1–P14 and C1–C7](estudio_v07.md#el-principio-de-no-agresión-y-la-autonomía-racional-finita) |
| [Root of v0.7](../lean/Estudio_v07.lean) | Imports and axiom queries |

## Formal sources for v0.6

| File | Contents |
|---|---|
| [Razon](../lean/Estudio_v06/Razon.lean) | Coherence, preferences, voluntary renunciation of one's own well-being, and ground of a claim |
| [Anticipacion](../lean/Estudio_v06/Anticipacion.lean) | Present fear, authorship, and empathic anticipation of the consequences of omitting aid |
| [Prudencia](../lean/Estudio_v06/Prudencia.lean) | Dominance under uncertainty, signal-based policy, cost, and correction |
| [Juegos](../lean/Estudio_v06/Juegos.lean) | Deviations, conditional games, dynamics, and harms per person and period |
| [Justicia](../lean/Estudio_v06/Justicia.lean) | Admissible boundary, consent, directed duties, non-aggression, restorative aid, solidarity, and limits of sanctioning power |
| [Acuerdos](../lean/Estudio_v06/Acuerdos.lean) | Bilateral consent, incentives before and after contracting, debt, exit with notice, and advance judgment |
| [Autoridad moral](../lean/Estudio_v06/AutoridadMoral.lean) | Accredited integrity, revisable trust, and limits of authority |
| [Library root](../lean/Estudio_v06.lean) | Imports and axiom queries |
