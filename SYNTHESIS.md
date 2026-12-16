# Machine-Verified Ethics · Synthesis

**v0.63** · **English** · [Español](SYNTHESIS.es.md) · [Català](SYNTHESIS.ca.md) · [中文](SYNTHESIS.zh.md) · [Français](SYNTHESIS.fr.md) · [Deutsch](SYNTHESIS.de.md) · [日本語](SYNTHESIS.ja.md)

**Where logic ends and choice begins. Status after v0.63, December 16, 2026.**

Miquel Rodríguez Gámez · [Credits](README.md#credits)

This document summarizes, in plain language, what this research has verified, under which premises each result holds, and which questions remain open. Its goal is to show **which principles contradict themselves**, **which actions hold up once explicit premises are chosen**, and **where the border falls—and where they overlap—between the objective and the subjective in morality**. Each section links to the releases that hold the proofs, audits, and sources. The main results are checked together in [`lean/Estudio.lean`](lean/Estudio.lean).

**Minimal rule framework for an open society.** Under the study's premises, a free society supports each pillar with the lightest tool that works: it leaves prices, deals, debatable ideas, and everyday coexistence to personal initiative, voluntary agreements, and shared morality, and reserves law only for where those fall short. That minimal floor ensures redress against force, theft, and fraud, clear deals among strangers, evidence-based trials that separate blame from chance, an identifiable backed operator behind every autonomous AI system, and limits against third-party harm, violence, and depletion of shared resources. At the same time, it keeps entry open against privileges, cartels, and monopolies (with open networks and easy switching of providers), keeps public offices, justice, human lives, and non-contracting beings off the market, subjects referees to reciprocal oversight, clear accounts, recall, and few laws with sunset clauses, and improves over time through reversible pilots and fresh starts while respecting vital needs. Many distinct free societies fit on top of that floor ([v0.37](versiones/estudio_v37.md)–[v0.60](versiones/study_v60.md)), always inside the healthy band where minimal safeguards do not outstrip citizens' capacity to audit them and with balanced brakes against inertial growth of power ([v0.53](versiones/estudio_v53.md), [v0.54](versiones/estudio_v54.md)).

## 1. The theory

**Starting ideas.**
- Consciousness is the capacity to feel and live experiences. Looking at oneself is its reflective part.
- Not every sentient being can answer for its actions as a moral agent.
- Having a will of one's own requires being able to choose one's own path, not having everything under control.
- Being able to do something does not give a right to do it.
- Imagining something is not wishing for it, approving of it, or doing it. Understanding evil does not require living it or committing it.

**The good.** It includes continuing to exist as a conscious being, being well, deciding one's own path, and keeping one's integrity. The study does not reduce everything to a single number or add up some people's good to offset harm done to others.

**Justice.** A society is just when it meets four points: nobody, not even whoever rules, lays a burden on another without a valid reason, the same for anyone in their place; harm that is caused is repaired; all its members have at least an acceptable minimum of opportunities, whatever their origin; and it respects societies different from itself, without imposing its way of life on them. From there on, each society decides how many opportunities it offers and what it makes obligatory ([v0.62](versiones/study_v62.md)). That something benefits the majority, that someone needs it, or that someone knows more does not by itself grant authority over another. Here several things often mixed together are separated:
- defending oneself and subjugating another;
- genuinely accepting an agreement and giving in with no alternative;
- not harming and being obliged to help;
- having a duty and another person being allowed to force you to carry it out.

Choosing a lesser evil does not give the right to impose it on anyone.

**The five proposed norms.** [v0.4](versiones/estudio_v04.md#22-núcleo-normativo-mínimo-propuesto) put forward five revisable rules:

- **N1. Whoever feels matters.** Suffering counts as a reason to reduce it, absent weighty reasons to the contrary. Well-being and continuing to live when desired count in favor.
- **N2. No privileges by name.** Equal sufferings receive equal consideration: no one counts more merely for being who they are.
- **N3. Do not subjugate another.** No one may use another's life for their own ends without an independent justification. That it adds up to more for the group is not enough.
- **N4. Valid agreements.** An agreement holds only if the person accepting understands, decides freely, can say no, and does not harm third-party rights.
- **N5. Limited defense.** One may defend oneself or another within clear limits.

They are explicit proposals, not proven truths. Real people know little and have limited power; these norms guide, yet do not guarantee that everyone will agree.

**What cannot be denied (the core) and what remains a proposal.** [v0.33](versiones/estudio_v33.md) separated out what a consistent morality cannot deny without commanding someone to do something and its opposite at the same time:
- being able to do something, needing it, knowing more, wanting it, or seeing it as a lesser evil do not by themselves confer authority when two people clash;
- a good end does not justify any means;
- no one has a duty to obey clashing titles (the first half of N3);
- an imposed agreement or one that tramples third-party rights does not hold (N4);
- imagining is not approving.

[v0.34](versiones/estudio_v34.md) measured the actual reach of that core in four steps:
- **Not having to obey is not enough to forbid forcing:** moving from "you do not owe obedience" to "no one may force you" requires adding the bridge rule "do not force someone who owes no duty." Logic alone always leaves room for a morality with no duties at all.
- **No privileges by name:** combining consistency with names not mattering ([v0.7](versiones/estudio_v07.md)) eliminates the sole tyrant and leaves completely symmetric clashes untied, yet still does not require substantive equality (N2 stays separate).
- **Only what can be carried out binds:** if no one has impossible duties, a being incapable of following norms is not a moral agent. To close off dilemmas and incompatible promises, one must also require that two duties can be fulfilled together.
- **Clashes between different people:** requiring that everyone can fulfill their duties at the same time in the same world catches physical conflicts—like crossing a narrow bridge at the same time—that v0.33 did not see.

Everything else remains an explicit proposal (what counts as good, N1, N2, N5, the rule against forcing, and practical love from [v0.36](versiones/estudio_v36.md)): denying it produces no logical contradiction, and without a common judge no proposal can declare itself "the best known" by its own yardstick.

**The three zones of morality.** Verified as a single system in [v0.42](versiones/estudio_v42.md), the map separates three domains:
- **Objective zone (independent of anyone's taste):** logic, that some truth exists ([v0.27](versiones/estudio_v27.md)), the limits that bar contradictory or impossible commands ([v0.33](versiones/estudio_v33.md), [v0.34](versiones/estudio_v34.md)), and the proven consequences on cooperation without summing across people, local decisions vs. adaptive centers, risk sharing, checking power under citizen oversight costs, noisy prices and open entry, redundant laws, defense without censorship, auditable public reasons, limits of digital code, ecological ceilings with vital priority, reversible reform with sunset rules, liability for autonomous AI systems, tensions between protection and transparency, minimal brakes on power growth with their limits, substrate-fair precaution for uncertain minds, limits on original private claims over natural resources, what data can and cannot settle about a premise, when compulsory power is needed, which State each order of priorities leads to, and which sizes of State can be ruled out ([v0.35](versiones/estudio_v35.md)–[v0.60](versiones/study_v60.md)).
- **Overlap zone (born in subjects, yet establishing real facts or bindings):** suffering and well-being ([v0.4](versiones/estudio_v04.md), [v0.7](versiones/estudio_v07.md)), which exist only as lived by someone yet are real whether you like it or not; agreements, trust, and bonds born of acceptance or created dependence ([v0.24](versiones/estudio_v24.md), [v0.25](versiones/estudio_v25.md), [v0.41](versiones/estudio_v41.md)); prudence with what each person knows ([v0.22](versiones/estudio_v22.md), [v0.32](versiones/estudio_v32.md)); and liability for harm, shared funds, and oversight exercised by those affected ([v0.38](versiones/estudio_v38.md)–[v0.40](versiones/estudio_v40.md)).
- **Subjective zone (where logic neither decides nor belongs):** personal life plans, whom to choose to love and care for with one's own means without harming anyone ([v0.36](versiones/estudio_v36.md), [v0.41](versiones/estudio_v41.md)), giving more than owed, choosing between incompatible just goods ([v0.22](versiones/estudio_v22.md)), and committing to substantive norms.

## 2. The method

The aim is not to prove the study right at any cost, but to find out under what conditions it works and where it fails.

- **Classify each step.** It distinguishes what is a definition, a chosen premise, a theorem, a counterexample, and what remains open.
- **Search for counterexamples.** A counterexample satisfies almost all premises and still breaks the conclusion; that shows which premise was indispensable.
- **Check by computer.** Lean 4 verifies every proof and Python checks finite models case by case. Each release keeps its audit and execution log.
- **Keep track of premises.** [v0.9](versiones/estudio_v09.md#7-registro-de-supuestos) gathered all assumptions into a table, which every later release extends. [v0.57](versiones/study_v57.md) compares 30 factual premises with published data. [v0.58](versiones/study_v58.md) does the same with 15 factual questions about when a State is needed, [v0.59](versiones/study_v59.md) with 17 about which State, and [v0.60](versiones/study_v60.md) with 20 about its size.
- **Separate general theorems from schematic models.** Starting from the internal audit in [v0.53](versiones/estudio_v53.md), general structural results (with no hardcoded numbers: logic, cyclic oversight, cumulative collapse, blame/repair separation, and parametric conditions on oversight, prices, and subsidiarity) are explicitly separated from schematic models and criteria checklists with illustrative values (`v0.37`–`v0.52`), which show consistency or concrete counterexamples but do not by themselves prove which values hold in the real world.

## 3. From my reasons to yours

Realizing that another being suffers does not by itself oblige you to prevent it: someone can know it and still choose to harm them. And that an option suits the whole group does not say who has the right to decide for whom ([v0.6](versiones/estudio_v06.md)).

If someone starts only from caring about their own suffering, neither logic, nor pursuing their own ends, nor swapping names creates reasons toward another being. Moving to caring about others requires adding one more premise ([v0.7](versiones/estudio_v07.md)). [v0.9](versiones/estudio_v09.md) examines four classic attempts to make that leap and pins down the exact premise each one needs.

[v0.8](versiones/estudio_v08.md) also showed that caring for your future self and caring for another person require the same kind of logical step, and nailed down four practical cases:
- when rescuing more people matters;
- when permission to help an unconscious person may be assumed;
- when silence counts as acceptance;
- when foreseeing a problem obliges acting earlier.

## 4. Harms of different severity

How do we compare very different harms without adding people up like numbers? Without extra rules, it is clear which option is worse only when it makes something worse without improving anything. If we also want to stop enough minor discomforts from outweighing a death, we have to pay one of three prices ([v0.10](versiones/estudio_v10.md)):
- accept that enough minor discomforts eventually outweigh a grave harm;
- draw a sharp jump between harms of different kinds;
- or accept that the order of preferences does not always line up in a straight chain.

That jump between types of harm works if it rests on whether the harm can truly be compensated ([v0.11](versiones/estudio_v11.md), [v0.12](versiones/estudio_v12.md)), provided the one who consents pays ([v0.13](versiones/estudio_v13.md)). Yet it has a limit: if a death is measured by the future years it takes away, deaths shift little by little and the boundary dissolves; it holds up only if measured by the will to keep living ([v0.14](versiones/estudio_v14.md)).

On the other hand, having consciousness in the universe matters only through those who live it; giving it a separate infinite value makes what you owe someone depend on beings your action never even touches ([v0.15](versiones/estudio_v15.md)). And if only harms close in severity count, some menu always turns up where your choice flips depending on what other options are present ([v0.16](versiones/estudio_v16.md)).

## 5. Pacts and third parties

If free agreement among participants were enough, a cartel without force or fraud would be valid. To judge it unjust, one must admit that a pact can be unjust even if each isolated act is free. All four classic rules that try to curb it carry a price ([v0.17](versiones/estudio_v17.md)):
- **Not harming third parties** would also forbid normal competition.
- **Requiring the competitive price** discourages inventing things that are costly to create.
- **Fair play** depends on which rules you accept as fair at the outset.
- **Banning price pacts** condemns a cartel and a labor union alike.

## 6. Knowing, telling, and changing one's mind

**What can be known** ([v0.18](versiones/estudio_v18.md)):
- Taking as true everything no one has refuted leads to accepting both a claim and its opposite when experience does not decide.
- A signal serves as a clue only if it appears more often when something is true than when it is false.
- Each person knows by experience that they feel, yet no experiment proves with certainty whether another being feels; treating with precaution anyone whom experience does not rule out is the most prudent safe rule.

**Telling what one knows** ([v0.20](versiones/estudio_v20.md), [v0.29](versiones/estudio_v29.md)):
- Knowledge serves the aim of whoever receives it: it helps do good or do harm.
- For a decision-maker, knowing the whole truth is never worse than being deceived (lying is deciding in their place), yet an isolated truth amid false beliefs can make them choose worse, and telling it to an attacker can harm their victim.
- For someone who decides well, receiving free information never worsens the expected outcome, even if it can turn out badly in a particular case.

**Changing one's mind** ([v0.21](versiones/estudio_v21.md)): keeping a preference goes against reason only when you know the whole truth, the other option serves your own aim better, and no prior commitment binds you.

## 7. More lives

Having more conscious beings does not automatically make the world better. Bringing new lives into the world improves it—without adding one person's well-being to another's—when free cooperation makes those already living better off, makes no one worse off, and the new lives are worth living.

That path stops when more people leave less for each person. Beyond that point, only adding up everyone's well-being calls for keeping adding lives even while impoverishing each person. And adding someone who changes no one else's life is neither better nor worse, yet that neutrality cannot be treated as plain equality without contradiction ([v0.19](versiones/estudio_v19.md)).

## 8. Duties, cooperation, harm, power, and affections

**The best and what is owed** ([v0.22](versiones/estudio_v22.md), [v0.23](versiones/estudio_v23.md)):
- What is actually best may be unknown: with ten miners trapped in one of two shafts without knowing which, what is owed is a safe action that you know is not the best possible.
- Three rules for helping give very different results: **not wasting** binds only if it costs you nothing (it does not oblige pulling a child from a pond if you get wet); **doing whatever adds up to the most** obliges even throwing yourself on a grenade and leaves no room for free generosity; **setting a threshold** obliges at the pond and not on the grenade, yet requires choosing where the cutoff falls.
- If what is owed stays consistent when options are added and removed, it defines a unique "best" and that "best" gives back the same duty: logic alone does not decide which comes first.

**Trust and accepted duties** ([v0.24](versiones/estudio_v24.md), [v0.25](versiones/estudio_v25.md)):
- Trusting someone is not enough to demand something from them by force if what they receive is not visible, yet it creates a quiet duty of care that becomes enforceable upon acceptance; and whoever makes another depend on them must deliver or warn in time.
- Accepting that "duties exist" only rules out that anything goes, yet decides no specific case. What one promises only to oneself can be let go; commitments accepted before another bind.

**Personal liberty vs. avoiding waste** ([v0.35](versiones/estudio_v35.md)):
- If two people meddle in what the other does, protecting their private sphere (N3) clashes with avoiding worse outcomes for both. It takes only one being tolerant for there to be no loop.
- A voluntary agreement (N4) allows cooperation without imposition, yet breaks down without real commitment. And if what each wants flips the opposite way depending on what the other does, the private spheres themselves clash with no stable solution.

**Practical love as a proposal** ([v0.36](versiones/estudio_v36.md)):
- The study adopts voluntary care toward every conscious being as an explicit proposal, subordinate to justice (N3–N4) and not deducible by logic.
- Mutual care stabilizes cooperation without using force and moves people to help beyond what is obligatory, yet caring alone in front of a selfish partner exposes one to exploitation.
- No love grants a right to impose "their own good" on someone by force, and no one can be obliged to feel an involuntary affection, only to act with care.

**Group decisions and decentralization** ([v0.37](versiones/estudio_v37.md)):
- Without everyone's agreement, giving anyone a veto favors changing nothing, while majority voting can enter loops where whoever sets the voting order decides and can harm minorities. Such loops are possible but very rare: one case in 253 real elections ([v0.57](versiones/study_v57.md)).
- In the model, deciding locally works better on local affairs when those nearby know more, and it lets people leave if things go wrong (N4). Real decentralization programs show mixed results ([v0.57](versiones/study_v57.md)).
- Even so, local rule alone fails in three cases: harm to neighbors with no vote (such as polluting a river), shared resources, and minorities trapped with no exit. Combining local autonomy with a minimal common floor beats both extremes, as long as that common floor stays uncorrupted.

**Harm, repair, foreseeability, and responsibility** ([v0.38](versiones/estudio_v38.md)):
- Measuring harm by its repair cost at market price brings objectivity for replaceable goods, yet fails if it forgets **moral harm** (which calls for sincere acknowledgment, not only money), prices injuries according to the victim's salary (against N2), or puts a finite price on death.
- Since a death cannot be undone, the duty is not the impossible, but to mitigate and acknowledge the wrong.
- No single yardstick can measure at once what someone controlled and harm brought about by luck: separating **blame** (worsened by foreseeability) from the **duty to repair** (tied to actual harm) resolves the paradox.
- Using harm as a means is barred (N3); foreseen collateral harm is permissible only if there is no clean alternative and it is proportionate, and even then leaves real harm to repair. If someone hands a tool over to a free third party and misuse was foreseeable, both answer for it without ever excusing the third party.

**Social repair, blameless accidents, and shared risk** ([v0.39](versiones/estudio_v39.md)):
- In a major unforeseeable accident there are two innocent parties (victim and blameless causer): splitting the blow only between them ruins at least one, whereas a shared fund among those taking part in that activity repairs the harm without ruining anyone.
- That contribution is justified by sharing the activity or by prior agreement (N4), without charging unrelated third parties (N3) or blaming the group; for misfortunes with no shared link, helping depends on the proposals (N1 or v0.36).
- The fund should cover only the unforeseeable: if it pays avoidable recklessness the same way, it rewards carelessness and leaves everyone worse off. And when a blameworthy person cannot pay today, a backstop fund that advances payment to the victim while keeping the wrongdoer's debt protects the victim without pardoning the wrong or replacing moral acknowledgment.

**Checking the referee and reciprocal accountability** ([v0.40](versiones/estudio_v40.md)):
- In any finite group, top-down oversight alone always leaves an unwatched top; for no one to judge themselves, a cycle of reciprocal oversight (at least two bodies) is required.
- If whoever referees judges their own abuses or stands outside the rule they enforce on citizens, abusing always pays; accountability must be reciprocal.
- Mutual checks curb solo abuse, yet allow the watchmen to collude in secret if there is opacity or if those affected cannot recall them. Only closing the loop with transparency and citizen recall leaves honesty as the sole stable outcome and restores the edge to subsidiarity—with the practical limit that piling up too much bureaucracy costs more than the corruption avoided.

**Close bonds vs. impartiality** ([v0.41](versiones/estudio_v41.md)):
- Caring first for your own fits equal rules for all: the rule "each person cares especially for their own" grants no privileges by proper name.
- The practical line separates the **private sphere** (using your time and resources for your own without harming anyone is legitimate) from **public office** (favoring someone close to you with less merit from a public post or shared fund is unfair favoritism and requires stepping aside from the case).
- No bond authorizes harming an innocent third party (N3). When allocating help in extreme emergencies involving strangers, reconciling affection and urgency requires choosing an explicit threshold. And legitimate special duties arise from free acceptance or having created dependence, never from imposed group labels or harmful complicities.

**Unified joint test and map of the three zones** ([v0.42](versiones/estudio_v42.md)):
- The seven pillars from v0.33 to v0.41 have been verified together in a single nonempty model without sacrificing anyone for the group total.
- No pillar is redundant: in a stress test of `128` combinations, removing any one of the seven breaks a specific result and only the full combination passes all tests.
- At the same time, multiple equally valid societies exist that legitimately disagree on thresholds or agreements, proving the separation between the objective zone, the overlap zone, and the subjective zone.

**Initial dependence, interdependence, and non-Western traditions** ([v0.43](versiones/estudio_v43.md)):
- No one starts life signing contracts: demanding immediate repayment abandons young children and vulnerable elders, while blind hierarchical obedience endorses harmful orders against third parties. Deferred reciprocity bounded by justice (in dialogue with the Confucian tradition and African communitarian ethics) sustains all generations without demanding blind submission.
- Restricting protection to contractors or cooperators leaves out beings who feel yet cannot make pacts or cooperate (closing the gap from v0.19). Protecting by sentience (N1 and Buddhist non-harm) covers all sentient beings with passive protection without imposing impossible duties on those who cannot follow norms.
- In interdependent shared resources, an isolated bilateral rule misses cumulative collapse: one small act breaks nothing alone, yet enough identical acts bring down the system, requiring joint sustainable quotas. If harm grows from the first act, each one already does a little, and the shared limit is still needed ([v0.57](versiones/study_v57.md)).
- The classic Chinese debate between Mozi (inclusive care) and Mencius (family root) converges with v0.41: graded care bounded by justice avoids tribal aggression, erasing the family, and nepotism in public offices all at once.

**Economic calculation, money, and their limits** ([v0.44](versiones/estudio_v44.md)):
- **Under just rules and for material goods, losing the ability to carry out economic calculation increases uncertainty and waste, and makes the world worse for those who want to avoid unnecessary scarcity and suffering.**
- For replaceable goods with shifting scarcity, following price signals wastes strictly less than any fixed plan without prices; when scarcity does not change, that advantage disappears.
- That there is less waste is a descriptive fact: to declare a world without economic calculation worse or undesirable requires explicitly adding a value premise (N1, "less waste of useful resources is better"); once added, the conclusion is objective for those who share it.
- Pricing without moral limits has three blind spots: it approves private extractions that collapse shared resources (v0.43), amplifies abuse just as much as well-being depending on the goal of whoever is calculating (v0.20), and leaves sentient beings without money invisible.
- Putting a market price on public offices, legal impunity, moral acknowledgment, or human lives breaks impartiality (v0.41), reciprocity before the law (v0.40), and dignity (v0.38): money works well as a bounded tool inside a just common floor, not as a universal measure of all value.

**Free competition, zero margin, monopolies, and referee capture** ([v0.45](versiones/estudio_v45.md)):
- For replicable goods without legal barriers, price competition pushes extraordinary profit margins toward zero and widens access compared to monopoly; yet looking only at the average margin misleads, because a monopoly (`+m`) offset by a ruin (`-m`) also averages zero.
- Removing the state eliminates legal privileges, yet does not stop all monopolies: high fixed costs create natural monopolies, network effects concentrate free choices, and voluntary cartels replicate the monopolist ([v0.17](versiones/estudio_v17.md)).
- Forcing a zero margin from day one prevents recovering the cost of expensive inventions (`acceso = 0`); dynamic competition—a temporary margin for inventing followed by rapid erosion down to cost—beats both forced zero margin and permanent monopoly on access with a low yet positive average (operating at cost from day one requires separate upfront funding).
- An unaccountable referee turns monopoly barriers into mutual gain (regulatory capture), while a market with no common floor collapses shared resources: open entry must be paired with a minimal common floor under reciprocal oversight, transparency, and citizen recall ([v0.40](versiones/estudio_v40.md)).

**Shared morality, social pressure, and the redundant-law test** ([v0.46](versiones/estudio_v46.md)):
- In visible communities where moral restraint and reputation outweigh temptation (`tent < m + rep`), shared norms sustain coexistence without coercive law or monitoring cost; yet social pressure alone fails under anonymity, personal costs of boycotting or sanctioning, unproven rumors against innocent people, trapped minorities ([v0.37](versiones/estudio_v37.md)), and the collapse of shared resources ([v0.43](versiones/estudio_v43.md)). What matters is that news travels, not that the community is small ([v0.58](versiones/study_v58.md)).
- Where shared morality is already enough (`e < m`), adding a weak fine (`f ≤ e`) can crowd out moral duty into an allowed price, lower compliance, and worsen social cost, while a redundant heavy fine wastes enforcement effort; only when moral backing falls short (`m ≤ e`) does a calibrated rule improve the balance.
- When legal complexity exceeds citizens' audit capacity (`K < L`), citizens alone can no longer check, and referee collusion becomes possible again even where recall exists ([v0.40](versiones/estudio_v40.md)), unless reliable watchers check what citizens cannot ([v0.57](versiones/study_v57.md)), while complex fixed paperwork pushes out small competitors and shields large ones without ever naming monopolies ([v0.45](versiones/estudio_v45.md)).
- A test of four independent filters—protecting third parties or shared resources, insufficiency of voluntary morality, positive cost balance, and clarity with equal access—objectively separates redundant laws from a minimal necessary legal floor, leaving intermediate preventive risks in each society's plural zone ([v0.42](versiones/estudio_v42.md)).

**Paradox of tolerance, behavior cutoff, and censor capture** ([v0.47](versiones/estudio_v47.md)):
- There is no logical paradox when tolerance is stated as equal, mutually compatible liberty for all ([v0.34](versiones/estudio_v34.md)): barring subjugation (N5) preserves free coexistence, while tolerating subjugation is incompatible with the victim's liberty and collapses the open society in finite time under any active coercion (`L ≤ t * c`), just as cutting back peaceful liberties in the name of defense does (`L ≤ t * r`).
- Separating debatable views from force or imminent incitement with no room for debate beats both extremes: as long as counterargument and public opinion contain the idea (`dano < arg + rep`), debating costs `0` compared to censorship (and banning debatable views fails the redundant-law test in [v0.46](versiones/estudio_v46.md)); under coercion or imminent danger, bounded legal defense beats relying on debate alone.
- Giving veto power to an unaccountable referee ([v0.40](versiones/estudio_v40.md)) or one armed with vague labels that exceed citizens' capacity to verify (`K < V`, [v0.46](versiones/estudio_v46.md)) shuts down transparency, makes `(corrupto, corrupto)` collusion possible again, and chills peaceful dissenters into silence.
- Four independent requirements—coercive or imminent conduct, public evidence and clear criteria, reciprocal oversight with recall, and proportionality—separate legitimate defense from arbitrary censorship; in the preventive gray zone, the threshold matching institutional strength stays within reasonable pluralism ([v0.42](versiones/estudio_v42.md)), and non-coercive criticism or social distancing stays in private liberty.

**Mystical experiences, conflicting witnesses, and legitimizing governments** ([v0.48](versiones/estudio_v48.md)):
- If a transcendent cause and an altered state of consciousness produce the same lived experience and the same report ([v0.18](versiones/estudio_v18.md)), what was experienced does not decide between them, and multiplying witnesses with shared physiology or culture and no individual edge preserves the tie exactly ([v0.26](versiones/estudio_v26.md)).
- When mystical witnesses conflict, at least one is necessarily wrong, subjective intensity breaks no tie, and mystical experience cannot confer authority by itself in any consistent ([v0.33](versiones/estudio_v33.md)) or jointly feasible ([v0.34](versiones/estudio_v34.md)) morality.
- Grounding government legitimacy in private unauditable mystical credentials or irrevocable sacred mandates turns the ruler into judge in their own cause and leaves the door open to `(corrupto, corrupto)` collusion ([v0.40](versiones/estudio_v40.md)); only verifiable public reason (`L ≤ K`, [v0.46](versiones/estudio_v46.md)) with citizen recall closes oversight.
- Mystical experience fits fully in private life (personal meaning or compassion, [v0.36](versiones/estudio_v36.md)) and in spiritual communities that meet four independent conditions: voluntary membership, free exit, no coercion over third parties, and separation from public office ([v0.37](versiones/estudio_v37.md), [v0.42](versiones/estudio_v42.md)).

**Open ledgers without a single referee (blockchain and Bitcoin) and their limits in the physical world** ([v0.49](versiones/estudio_v49.md)):
- On purely internal digital rules (preventing double spending and enforcing an issuance cap), Bitcoin and public blockchains show in practice that open mechanical verification blocks abuse without an unaccountable single referee ([v0.40](versiones/estudio_v40.md)) and provides a credible exit from monetary freezes or abuses ([v0.37](versiones/estudio_v37.md)).
- From inside the digital ledger, a freely completed delivery and a scam or signature under threat present the same valid signature ([v0.18](versiones/estudio_v18.md)): connecting code to the physical world brings back a human oracle vulnerable to abuse and collusion ([v0.40](versiones/estudio_v40.md)), while without fraud direct payment saves costs and with fraud mediation or escrow reduces the harm.
- Stateless security requires an honest majority (`poderAtacante < poderHonesto`), can erode through fixed validation costs or network effects ([v0.45](versiones/estudio_v45.md), [v0.46](versiones/estudio_v46.md)), and stays blind to the collapse of physical shared resources ([v0.43](versiones/estudio_v43.md), [v0.44](versiones/estudio_v44.md)).
- Four independent conditions—internal digital fact, dispersed validation, externalities covered, and voluntariness—mark out when a ledger without a referee suffices; choosing between irreversible payment and mediation under intermediate risks belongs to pluralism and private liberty ([v0.42](versiones/estudio_v42.md)).

**Vital footprint, sustainable ceiling, unequal needs, and voluntary regeneration** ([v0.50](versiones/estudio_v50.md)):
- If living with basic well-being requires an unavoidable footprint (`hVital > 0`), minimizing pollution at any price sacrifices life even when the environment absorbs that footprint without collapsing; in an already clean environment (`stock = 0`), leaving a negative balance is impossible and cannot be a universal duty under "ought implies can" ([v0.34](versiones/estudio_v34.md)), and demanding it without cap erases the line between obligation and generosity ([v0.22](versiones/estudio_v22.md)).
- Closes the open question from [v0.43](versiones/estudio_v43.md): under sustainable unequal vital needs (`nA + nB ≤ u`, `u / 2 < nB`), a blind equal quota leaves the more vulnerable person unprotected, whereas prioritizing subsistence over luxury emissions covers both minimums without collapse, and active regeneration (`reg > 0`) widens the common margin to `u + reg`.
- Separating harmful excess (duty to repair), fair compliance within quota, and net-negative regeneration (supererogatory generosity that reduces prior overloads, [v0.36](versiones/estudio_v36.md)) avoids both permissiveness toward harm and ruining innocent people over inherited debts ([v0.39](versiones/estudio_v39.md)).
- Replacing dirty processes with clean ones (`hL ≤ u < hS`) beats both polluting without a ceiling and cutting vital well-being; extra green preventive buffers belong to pluralism and voluntary regeneration to private liberty ([v0.42](versiones/estudio_v42.md)).

**Prudent reform, sunset rules, portability, and fresh starts** ([v0.51](versiones/estudio_v51.md)):
- Under uncertainty, testing a reform in a reversible pilot community (`cRev < (n * T - 1) * d`) caps losses and avoids social ruin compared to imposing it all at once on the whole society, while accepting an explicit delay cost `(n - 1) * g` if it turns out good—and with the opposite limit of not delaying before imminent irreversible thresholds ([v0.43](versiones/estudio_v43.md)).
- Even starting from a transparent minimal state (`L0 ≤ K`), accumulating rules without pruning or with insufficient pruning (`p < a`) extinguishes transparency for citizens in finite time and makes collusion possible again ([v0.40](versiones/estudio_v40.md), [v0.46](versiones/estudio_v46.md)), while blind pruning pierces the minimal floor: only periodic pruning bounded at the minimal floor (`Lmin ≤ L0 ≤ K`, `a ≤ p`) preserves both bounds at every time `t`.
- Against monopolies born of network effects ([v0.45](versiones/estudio_v45.md)), combining interoperability and frictionless portability (`cCambio = 0`) cancels out size advantage and brings back competition on quality without a regulator setting prices, whereas a residual switching cost preserves lock-in and a heavy technical standard pushes out the small innovator ([v0.46](versiones/estudio_v46.md)).
- Closing the gap from [v0.39](versiones/estudio_v39.md), when collecting debts from a wrongdoer, protecting their vital subsistence floor and recovering from the surplus over several periods (`ing < T * (ing - mVital)`) recovers strictly more money even for the victim than a crushing seizure, and a finite fresh-start horizon avoids perpetual debt without falling into blind pardon; exact deadlines for sunset clauses and fresh starts stay in reasonable pluralism ([v0.42](versiones/estudio_v42.md)).

**Autonomous AI systems: responsible operator, creator, and moral status** ([v0.52](versiones/estudio_v52.md)):
- Turning an autonomous AI into a separate legal person with limited capital (`capIA < dano`) acts as a shield of impunity, leaving harm unrepaired and excusing the operator ([v0.38](versiones/estudio_v38.md), [v0.39](versiones/estudio_v39.md)), and no automatic payout without human acknowledgment repairs moral harm; what matters is requiring an identifiable operator with solvency or a shared activity fund.
- Imposing perpetual guardianship on the creator lab punishes prudent open models for unforeseeable misuse, pushes out small labs with its fixed cost—locking in oligopolies ([v0.45](versiones/estudio_v45.md), [v0.46](versiones/estudio_v46.md))—and concentrates unilateral power ([v0.40](versiones/estudio_v40.md)); the foreseeability rule holds the creator liable for foreseeable flaws or misuse without ever excusing the free operator.
- Civil liability for operating an AI over third parties and precautionary moral status for possible sentience ([v0.18](versiones/estudio_v18.md), [v0.43](versiones/estudio_v43.md)) are independent axes: imitating speech gives no moral status to a current tool, and any eventual future sentience would merit passive protection separate from corporate legal forms.
- Requiring an identifiable backed operator passes the four legal filters of [v0.46](versiones/estudio_v46.md) (while mandatory lab guardianship fails as a redundant law) and fits with no new pillars added into the three-zone map ([v0.42](versiones/estudio_v42.md)), leaving the threshold for mandatory upfront insurance or fund to reasonable pluralism.

**Critical audit and tightening of assumptions ([v0.53](versiones/estudio_v53.md)):**
- When the fixed payoffs `(2, 1, 4)` of [v0.40](versiones/estudio_v40.md) are removed and the personal cost of verifying and mobilizing (`costeOrg`) is included, even with formal transparency and recall, spreading costs across many citizens (`D ≤ N * costeOrg`) makes `(corrupto, corrupto)` collusion possible again; only lowering the cost of effective oversight below `D / N` restores `(honesto, honesto)` as the unique equilibrium (provided transparency and recall remain active).
- Removing the interpersonal sum `u true + u false` hidden in [v0.36](versiones/estudio_v36.md) (which preferred sacrificing one person down to `0` to inflate the sum) and replacing it with non-additive (*leximin*) care preserves anonymity, protects the worst-off against any sum, and keeps `(false, false)` as the unique optimum and way out of Sen's clash without summing people; it also keeps unilateral care from dropping to `0` (`(true, true)` with payoff `1`), revealing a stag-hunt structure that calls for mutual coordination.
- When replacing the extreme comparison in [v0.44](versiones/estudio_v44.md) (infallible prices vs. static plan) with noisy prices and adaptive plans with administrative costs, prices waste less if and only if they make fewer scarcity errors (at equal administrative cost), and distorted prices lose to an adaptive plan: the advantage in v0.44 rests on the empirical premise of dispersed knowledge, not on a logical impossibility of planning.
- When crossing separate pillars from [v0.42](versiones/estudio_v42.md), a framework that preserves both minimal safeguards and transparency exists if and only if `Lmin ≤ K` (with `K < Lmin` no level of laws satisfies both pillars); consolidating rules and expanding civic audit capacity break the linear rigidity of [v0.51](versiones/estudio_v51.md); and when replacing the predefined tuple from [v0.37](versiones/estudio_v37.md) with an adaptive center with observation cost `cObs`, subsidiarity beats all its rivals only when observing from the center is costly (`0 < cObs`) and the common floor costs less than the harm it prevents (`cSuelo < dVecino`).

**Minimal brakes on power growth and their limits ([v0.54](versiones/estudio_v54.md)):**
- Without assuming a "will of the state" or general bad faith, four structural mechanisms expand power or spending: the crisis ratchet effect when emergency powers are only partly rolled back (`r < e`, extinguishing transparency in finitely many crises); concentrated privileges with dispersed costs (`B < C` yet `costeLobby < B / m` and `C ≤ N * costeRes`, piling up net loss without bribery); entrenchment in offices with no term limits (`rEntr > 0`, overtaking any fixed penalty `s` in finite time); and budget slack under an "all-or-nothing" monopoly with no alternative (`Cmin < B ≤ Vmax`, with no personal theft needed).
- Each mechanism admits a proven minimal brake—full automatic sunset on emergencies (`r = e`), generality rule and fiscal equivalence, bounded terms paired with post-office reciprocal accountability, and comparative benchmarking with credible exit (`Calt + cSalida < Vmax`)—and each brake has a real countermodel if made rigid: banning exceptional responses or cutting them off mid-crisis worsens harm; generalizing aid where localized disaster relief pays off (`C < B`) wastes funds and blind supermajorities block useful measures; hyper-rotation multiplies loss of experience and term limits without post-office accountability create an incentive for abuse in the final term (*lame duck*); and blindly freezing the public apparatus pierces the minimal floor when real basic needs grow (`E0 < Lmin' ≤ K`), confirming that the goal is to preserve a **plural healthy band** `[Lmin, K]` rather than a single motionless point.

**Consciousness under uncertainty: precaution gaps, origin hypotheses, substrate-independent markers, and graded protection ([v0.55](versiones/study_v55.md)):**
- Requiring a positive indicator opens a safety gap against `Estudio18.Segura` whenever any sentient world lacks that cue, while dropping all exclusion rules forces safe rules to protect everything; replacing entity-wide `imita` with per-indicator filtering prevents imitated human speech from silencing genuine conduct, and splitting `descartado`, `zonaDeDuda`, and `pistaFiable` across three nested origin hypotheses (`soloBiologia`, `organizacionExigente`, `organizacionAmplia`) places current complex LLMs honestly in `zonaDeDuda` under origin uncertainty.
- Applying an anti-gaming filter uniformly across speech, flexible behavior, and internal architectural markers gives fabricated indicators zero weight, strips a naive preprogrammed avoidance robot of active precaution (`dudaSuave`), and allows disembodied systems to move from `dudaSuave` to `precaucionIntermedia` (one reliable non-biological theory) and `precaucionAlta` (convergent independent diagnostic theories amplifying likelihood ratios via [v0.26](versiones/estudio_v26.md), while non-diagnostic signals remain tied).
- Scalar consciousness weights `w * d` violate N2 on equal suffering and let enough trivial harms override any grave harm; instead, an ordinal ladder (`NivelCuidado`) ensures care for every non-discarded tier outside real clashes, resolves unavoidable clashes strictly by strength of evidence (with substrate-blind ties), and keeps suffering prevention, shutdown/continuity ([v0.14](versiones/estudio_v14.md)), autonomy, and moral agency ([v0.34](versiones/estudio_v34.md), [v0.43](versiones/estudio_v43.md)) completely independent alongside full `4 × 2` orthogonality with civil operator liability ([v0.52](versiones/estudio_v52.md)).

**Original private property over natural resources: unilateral exclusion, provisos, added value, and fair institutional pluralism ([v0.56](versiones/study_v56.md)):**
- Unconditional unilateral exclusion over a finite natural site fails joint realizability (`¬ Composible`) and grants no permission to coerce non-consenters under `NoForzarSinDeber` ([v0.34](versiones/estudio_v34.md)); first arrival (`precedeLlegada`) is formally anonymous and asymmetric yet abstains on ties and can subordinate latecomers' urgent vital needs, while no finite chain `n` of clean transfers cleanses an unjust initial seizure (`origenLimpio = false`) and a single theft breaks provenance purity.
- Locke's sufficiency proviso holds under abundance yet inevitably saturates on every finite stock `S` after `S / q` extractions (`q ≥ 1`), baseline evaluations depend sensitively on whether full ownership is compared against chaos (`bSin`) or cooperative alternatives (`bComp`), luxury hoarding at a vital resource collapses subsistence whereas vital priority covers everyone ([v0.50](versiones/estudio_v50.md)), and uncoordinated claims trigger cumulative collapse (`u + 1`) unless bounded by sustainable limits ([v0.43](versiones/estudio_v43.md)).
- Separating raw natural value (`vNat`) from labor-added value (`vTrab`) proves that a bounded charge on raw scarcity leaves improvement incentives strictly invariant and preserves price calculation ([v0.44](versiones/estudio_v44.md)), whereas confiscating improvements or over-assessing beyond `vNat` destroys project viability and opaque or unaccountable assessors make collusion possible again ([v0.40](versiones/estudio_v40.md), [v0.46](versiones/estudio_v46.md)); four independent legitimacy requirements (`esRegimenLegitimo`) hold equally across bounded private property, private use with natural-resource rent, and local common management inside the three-zone map ([v0.42](versiones/estudio_v42.md)).

**How true the premises are: evidence, system-wide oversight, trust, and gradual harm ([v0.57](versiones/study_v57.md)):**
- 30 factual premises were compared with published data: 10 hold, 16 hold in part, and 4 fail as general rules. Data can refute a premise, never the step from the premises to the conclusion. One failure refutes "always", one case is enough for "it can happen", and "usually" stays open until enough cases are known.
- Above what a citizen can check (`K`), honesty and capture are both possible ([v0.46](versiones/estudio_v46.md)). Press, auditors, and courts can raise that ceiling to what the best reliable watcher can check. If all of them are captured, it falls back to `K`; without recall, collusion remains possible; and only watchers with different owners withstand the capture of any one owner.
- Trusting without a promise can pay overall if what comes back exceeds what was advanced, even if some give nothing back; an accepted promise ([v0.24](versiones/estudio_v24.md)) protects each particular case.
- If harm grows from the first act instead of appearing at a threshold ([v0.43](versiones/estudio_v43.md)), no amount is harmless: how much to accept is decided together, and a shared limit is needed in both cases.

**When a State is needed: the gap, reputation, public goods, judges, and the control of power ([v0.58](versiones/study_v58.md)):**
- If the goal is that nobody gains by harming another, compulsory power is needed exactly where voluntary means (morality, exclusion, and limited defense) leave more uncovered cases than a society accepts. How large the gaps are is a fact; how many cases to accept is a choice. Joining two societies needs the larger of their two powers, not the sum, and each unit of voluntary restraint saves one unit of power.
- In a large group, reputation fails because news does not travel, not because of size itself. If news reaches a fixed number of people, reputation stops being enough from an exact size on. If it reaches one person in `c`, the condition `g * c < b * n` is enough at every size. And groups that answer for their members can cover any population if later dealings are worth more than cheating once (`g < b * n`).
- That nobody pays voluntarily for what benefits everyone holds for people who decide separately. A pledge that is collected only if enough people sign, and is otherwise returned with a bonus, makes reaching its minimum the only stable outcome, provided that this minimum is worth more to each one than it costs. It gathers nothing beyond that minimum, and some may benefit without paying.
- An accepted judge ends revenge without force: with a common measure, nothing is left to answer. And a network of judges that keeps the peace need not become a State: it can always close the market if and only if nobody gains more by selling below the common price, or by entering, than by ignoring a ruling.
- Whoever holds that power must be controlled too. If temptation does not decrease with power, having both is possible if and only if the smallest sufficient power can be controlled. This is where the healthy band of [v0.53](versiones/estudio_v53.md) comes from: its floor is the largest gap, and its ceiling is the largest power that can be controlled.
- Of 15 factual questions compared with published studies, 2 speak for the need, 3 against it, and 10 depend on conditions. The data do not settle the question.

**Which State: values, who pays, rivals, and how many hands ([v0.59](versiones/study_v59.md)):**
- Logic does not settle which State is desirable, but it does settle where each value leads. Compare three: one paid for only by those who want to, one that protects everyone, and one that also guarantees a minimum. If none of the numbers at stake is zero, whoever puts not forcing first chooses the first; whoever puts protection first and not forcing second, the second; and whoever puts the minimum first, or right after protection, the third. How many people are on each side does not change those answers: it only matters to whoever adds people up. One State is the best for every value only when forcing people is useless or unnecessary.
- When only each person knows what protection is worth to them, four things do not fit together above the lowest value: that everyone still enjoys it, that lying never pays, that nobody loses, and that the cost is covered. Giving up any of them is a way out, and each one has its price. An exemption for whoever objects gives nobody a reason to lie if and only if the substitute costs them the same as the fee.
- Protection can be paid for without forcing anyone up to an exact ceiling: what is owed for harm, the natural scarcity that each one keeps, what everyone gains at least, and what some give out of conscience. Above it, somebody pays more than what they owe plus what they gain. And protection cannot live on fines: the sanction that covers every case collects nothing.
- Banning a protector lowers the number of victims if and only if it harms more people than it alone protects, and this holds for the State too. Banning harmful conduct is always at least as good as banning every rival, for whoever counts the victims and the harmless people banned.
- What must be one is the law, not the hand that applies it. With `2 * t + 1` hands, `t + 1` of which must agree, any `t` failures are withstood: three hands withstand one, and one or two withstand none. A power divided in this way can also cover gaps that a single controlled power could not. But money that citizens cannot withhold takes away one brake on it.
- Up to that ceiling, N1–N5 raise no objection, if natural scarcity is owed, what is owed may be spent on protection, and whoever gains at least what they pay does not count as forced. Beyond it, charging whoever harms nobody needs one more premise (fair play, an enforceable duty to rescue, or a decision among equals), and the study does not choose among them. Of 17 factual questions compared with published studies, 8 are answered yes, 3 no, and 6 depend on conditions.

**What size of State: aims, data, functions, spending, and limits ([v0.60](versiones/study_v60.md)):**
- Each aim (safety, freedom, equality, growth, or what each person wants) may have its own best size. Every size between the lowest and the highest of them is the best one for some value that counts all the aims, and everything outside is worse for all of them. A single size is left only if all the aims want the same one. A vote does give a size: the one that at most half would raise and at most half would lower. But if laws and spending are voted on at once, there may be none that withstands every vote.
- For a single aim, data rule out a size only if they show, beyond what the error can explain, a fall on the way to it or a rise after it. A single one is left only if the sizes right next to it were tried. Comparing countries can rule out the right one, because countries differ in much more than size.
- "How many functions?" has almost no answer that holds for everyone. "Which ones?" has part of one: carry out those that relieve somebody and force nobody, drop those that force somebody and relieve nobody, and replace each of the others with a better one, if there is one. This holds if the functions do not depend on one another. If they do, a reform left half done may be worse than none.
- The power needed to protect does not grow with the number of people, and the money for a guaranteed minimum does. If there are fixed costs, no share of income is the exact floor of two populations. Paying for several functions together forces no more people than paying for them one by one, and often fewer, but it also hides better the ones that are worth nothing.
- A limit on size works only if it leaves no way out: with a cap on spending alone, the same function can go on as an order to others, as debt, or outside the budget. A cap on what people pay in all, whoever pays, does limit it.
- Of 20 factual questions compared with published studies, 5 are answered yes, 5 no, and 10 depend on conditions. Highly developed countries spend between 21% and 58% of GDP through the State, and studies do not agree on the best figure. No source found proves a best size for a whole State.

The page [Do We Need a State?](STATE.md) joins these three parts into one short answer.

**Does the language change the conclusions? ([v0.61](versiones/study_v61.md)):**
- The study fixes what its key words mean. In the seven languages, ten of them also have other ordinary senses, and they are not the same in each language: the Catalan *poder* also means "to be allowed", the German *Autorität* means prestige and not command, and the Spanish *conciencia* also means moral conscience. Each result is read with the word its own sentence uses in each language. Read with every sense of that word (the broad reading), three results change. The logic does not change; what the sentence says does.
- Read broadly, "ought implies can" no longer rules out impossible duties in five of the seven languages, because the word for "can" also means "to be allowed", which any coherent morality already gives. The dictionaries define the Spanish *poder* and the Chinese 能 only as "able", so there the result holds. In everyday Spanish *poder* also gives permission, but the Real Academia does not list that sense for the verb; counting it, Spanish would join the other five. Elsewhere, "a being unable to follow norms is not a moral agent" follows only when "can" means "able".
- In Spanish, Catalan, and French, read broadly, voluntary care toward every being "with consciousness" also reaches beings that follow norms and feel nothing.
- Clashing titles that "give authority" make a morality incoherent only when authority means command. Read broadly, as prestige too, they do not, and the German *Autorität* has no sense of command at all.
- Two more results would change only with another wording or another reading of one entry. Read broadly, silence would count as consent in Catalan and French if the study used the word for consent there instead of the word for acceptance. And "being able to do something does not give a right to do it" would be false in Catalan if *dret* also meant ability. Where the words for "able" and "right" share a sense (in every language but Spanish and Chinese), reading both with it makes that sentence false.
- The other results hold under every sense, because their proofs do not use what the word means. 209 rows from seven dictionaries back these readings, with the number of each sense: five dictionaries are quoted verbatim, and the Real Academia and Merriam-Webster are summarized.

**What makes a society just? ([v0.62](versiones/study_v62.md)):**
- The four-point definition in section 1 can be met, and no point is redundant: for each one there is a society that meets the other three and fails it. Names do not count: changing who is who never changes the verdict.
- There are four valid reasons for laying a burden on someone: they really accepted it; it stops, within limits, a harm they are causing or threatening; it repairs, within limits, a harm caused by them or by an activity they share; or it is a common contribution of their own society, which does not exceed the threshold it has set and leaves them what is vital. Caring for whoever cannot decide would be the fifth, and here it is only a hypothesis.
- It is compared with other ideas on the same 18 cases. Looking only at the sum accepts sacrificing one person. Looking only at whoever is worst off forbids helping your own with your own means. Forbidding only force accepts a "take it or be left without what is vital". Putting yourself in the other's place does not stop the fanatic who would also accept the burden they impose. The study chose the cases, and four of them do not rest on its premises: they show whether the definition fits, not whether it is the true one.
- "Acceptable" means being able to say no: whoever turns down an offer keeps another that pays for what is vital. Part of this is already required by the rule of valid agreements, and the rest is a new premise. If each society could set the minimum at zero, it would ask for nothing. If the same opportunities were required for everyone, a family could not help its own.
- Any threshold for what is obligatory is compatible with justice, and, with the same burdens, raising it never makes a just society unjust. The four points do not depend on it.
- Respecting other societies is the first point applied to those outside. The definition is built so that it can always be demanded, whatever each one makes obligatory at home. Criticizing is allowed, and so is stopping, within limits, whoever harms others.
- The model society of [v0.42](versiones/estudio_v42.md) could be checked in two pieces: what the shared fund charges and how a victim is paid. Both meet points 1, 2, and 4. It says nothing about opportunities, so in that part it is just if, and only if, its members can say no.
- An uncomfortable consequence: by this definition, a society that abandons an adult who cannot cope is not unjust, only lacking in solidarity. Point 3 asks for opportunities, and that person cannot use them. Whoever finds that too little is asking for a fifth point.

**Does talking like a person show that one feels? The Turing test ([v0.63](versiones/study_v63.md)):**
- Passing the test proves that one feels only if nobody could pass without feeling, and failing proves the opposite only if nobody who feels could fail. A baby and a dog would fail. That something could pass without feeling is an assumption: whoever holds that feeling is just behaving in that way rejects it.
- Passing is not always a clue either. In one group, if passing counts in favor, failing counts against. Where everybody passes, or everybody fails, the test says nothing.
- When people are judged together with machines that learned to talk by imitation, passing counts in favor only if people pass more often than the machines that do not feel, and against if they pass less often. What the test then helps to guess is who is a person. The better the imitation, the less it says in favor.
- Passing or failing does not, by itself, change the care that is owed. Caution toward today's AI comes from not being able to rule out that it feels, not from its talking well. Speech that was not learned from those who feel would count as a sign.

## 9. Intuition as a clue

An intuition serves as a clue to a truth only if it gets things right more often where that truth holds. If it springs solely from evolution or culture without tracking the truth, it does not count as evidence no matter how many people agree. It works only if its origin tracks the truth, if it responds to the truth apart from its origin, or if independent sources agree—and none of that is checked using only more intuitions ([v0.26](versiones/estudio_v26.md)).

## 10. God, truth, and the good

- **On God** ([v0.27](versiones/estudio_v27.md)–[v0.29](versiones/estudio_v29.md)): neither God's existence nor impossibility is proven. Evil does not contradict a good God if free creatures can choose badly; knowing everything does not require packing all truths into a single set; and conceiving of a being that cannot fail to exist does not settle whether it exists or is absent. Not being able to rule out God does not prove God exists either. That objective goods exist fits better with God than with denying all value, yet no better than with a real good without God. **The study neither affirms nor denies God.**
- **Truth and deduction** ([v0.27](versiones/estudio_v27.md), [v0.28](versiones/estudio_v28.md)): denying that any truth exists contradicts itself. Deduction draws new consequences from what you already know, yet does not manufacture the first premises; moving from an objective good to an objective duty needs an explicit bridge (here, N1 through N5).
- **What "good" and "best" mean** ([v0.29](versiones/estudio_v29.md)–[v0.32](versiones/estudio_v32.md)):
  - That good is better than bad does not make the lesser evil good, nor does it guarantee a perfect option above all others.
  - Demanding that "everything best is good" erases the lesser evil and ends up calling the least bad thing good when only bad options exist.
  - It helps to separate "the best known good" (always good, though it may not exist when there are ties or incomparable goods) from "the least bad among what is known" (which changes as soon as you learn of something better). Judgment remains objective if it uses the same yardstick for everyone, even if each person knows different options.

## 11. What remains open

- Choosing among the severity jump, menu dependence, or summing when comparing different harms.
- Justifying the step from one's own reasons to others' reasons without adding debatable premises.
- The moral value of possible future lives, how to draw the empirical line between vital need and dispensable consumption across climate and culture, and how to measure real absorption capacities in nonlinear ecosystems.
- How to decide prudently under uncertainty and where to set the threshold between helping and sacrificing oneself.
- A route to moral truths other than intuition.
- What prior weight to assign each hypothesis about God and how exactly to read "good" vs. "better."
- How to choose among several good options that tie or cannot be compared on a single scale, and how to weigh the proportionality of collateral harm without a single measure.
- How to justify the bridge rule "do not force someone who owes no duty" and what to do in symmetric ties when failing to act has a cost.
- Whether a machine can talk of what it feels without having learned it from those who feel, how to check it, and whether feeling is more than behaving in a certain way ([v0.63](versiones/study_v63.md)).
- Whether a culprit deserves anything more than repairing what they did; who sets the threshold of what is obligatory, and how; who judges that a harm is being stopped "within limits", above all between societies; how to measure a real alternative in a country; and where care for whoever cannot decide begins and ends ([v0.62](versiones/study_v62.md)).
- Whether a second reader, other dictionaries (Wiktionary, for instance, does give *poder* a sense of permission), the words the register does not cover yet ("acceptance", the verb "to force"), and the other eight languages would group the senses differently ([v0.61](versiones/study_v61.md)).
- What the best size of the State is for each aim in a real country, how much public functions depend on one another, how to measure what rules cost people, whoever pays, and how to try neighboring sizes without harming anyone ([v0.60](versiones/study_v60.md)).
- How many people each kind of State leaves uncovered, forces to pay, or leaves below a minimum; how much natural scarcity adds up to, and how much of it is really natural; and which premise, if any, allows charging whoever harms nobody above the ceiling ([v0.59](versiones/study_v59.md)).
- How to measure the gaps of a real society before trying to close them, and whether what works in a laboratory, a market, or a valley works in a country ([v0.58](versiones/study_v58.md)).
- How to measure what a citizen, a newspaper, or a court can check, whether capture depends on the citizen's ceiling or on that of the whole system, and whether what is observed in a few countries holds elsewhere ([v0.57](versiones/study_v57.md)).
- How to audit and price raw natural scarcity cleanly without capture or administrative bloat when market prices blend location and improvements, how to address historical land injustices once original victims and perpetrators are gone without triggering endless instability, and how to coordinate cross-border commons rents and limits without creating an unaccountable world authority ([v0.56](versiones/study_v56.md)).
- Which origin hypothesis for consciousness (`soloBiologia`, `organizacionExigente`, or `organizacionAmplia`) holds in reality, how to audit whether internal architectural indicators in future AI systems emerged genuinely rather than as training/evaluation artifacts, and how plural societies should calibrate concrete thresholds for `dudaSuave` vs. `precaucionIntermedia` ([v0.55](versiones/study_v55.md)).
- How to calibrate empirically the entrenchment rate against the learning curve across different public offices, how to avoid partisan gridlock when renewing a genuine emergency without emptying automatic sunset rules, how to lower the cost of territorial exit for lower-income people, and how to audit budgets in services with no close comparable benchmark ([v0.54](versiones/estudio_v54.md)).
- How to design civic audit intermediaries (press, independent bodies, automated alerts) that lower citizens' oversight cost (`costeOrg`) without opening new points of capture, how to get out of coordination traps under non-additive care without force or self-sacrifice, how to measure empirically price errors vs. adaptive plans in distorted markets, and how to act when necessary technical safeguards temporarily outstrip citizens' audit capacity ([v0.53](versiones/estudio_v53.md)).
- How to draw in practice borderline cases between an unforeseeable accident and recklessness, how to audit in AI incidents which part stems from base design and which from deployment, how to manage physical natural monopolies of single infrastructure (where digital portability is not enough) without capture or stifling innovation, how to calibrate empirically sunset deadlines, reversal costs, and where informal trust stops being enough, how to judge in borderline cases when a still-peaceful campaign threatens institutional strength or overwhelms public counterargument, which open consensus mechanisms simultaneously minimize concentration and impact on shared resources and how to design bribe-resistant oracles, and the practical border between a local matter and third-party effects.

## 12. How to read the details

Each release, in [`versiones/`](versiones/README.md), includes four parts:
- the **write-up**, with the question, models, results, and sources;
- the **audit**, with the premises of each result and what fails when they are dropped;
- the **checks** in Python;
- and the execution **log**.

The Lean proofs are in [`lean/`](lean/Estudio.lean). The [README](README.md) lists the main sources.
