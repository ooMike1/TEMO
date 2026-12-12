# TEMO · A Formal, Machine-Verified Study of Ethics

**v0.42** · [Español](README.md) · [Català](README.ca.md) · **English**

This **open, verified inquiry** is a **formal, machine-verified study of ethics** showing **which principles contradict themselves and which actions hold once explicit premises are chosen**, while mapping **where the boundary lies—and where they overlap—between objectivity and subjectivity in morality**. It advances through revisable releases, with every formal result proved in Lean 4 and every finite model checked by enumeration in Python. *(The acronym TEMO preserves the project's original name, Existential Theory of Objective Morality; filenames keep "Tratado" for continuity.)* The [synthesis](TEMO_Tratado.md) brings the results together, and [versions](versiones/README.md) preserves each step (in Spanish).

## The theory

TEMO starts from conscious experience. The good includes the continuity of that experience, well-being, autonomy, and integrity. There is no single measure that reduces them to a number or compares different people with one another. Justice limits the means: benefit to the majority, need, or knowledge do not by themselves confer authority over anyone. Five norms, N1 to N5, propose:

- taking suffering into account;
- impartiality;
- not subjugating anyone without justification;
- valid consent;
- and limited defense.

They are proposals, not proven truths. [v0.33](versiones/TEMO_Tratado_v33.md) separates from them a core on the limits of authority, which an objective morality cannot deny without contradicting itself, and [v0.34](versiones/TEMO_Tratado_v34.md) determines its real reach by crossing it with anonymity and "ought implies can."

Taken as a whole—and verified as a single unified system in [v0.42](versiones/TEMO_Tratado_v42.md)—the project maps three zones:
- **Objective:** logic, the limits that rule out contradictory commands, tyrannies, or jointly impossible duties ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md)), and the structural consequences of cooperating, caring, decentralizing, sharing risk, checking power, or separating private care from public office ([v0.35](versiones/TEMO_Tratado_v35.md)–[v0.41](versiones/TEMO_Tratado_v41.md)).
- **Overlapping:** suffering and well-being (experienced by subjects, yet real independently of any observer's approval), consent, trust, and special bonds grounded in free acceptance or created dependence (acts that become objectively binding), prudence under what each person knows, and responsibility for harm, shared risk, and reciprocal oversight ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md), [v0.32](versiones/TEMO_Tratado_v32.md), [v0.38](versiones/TEMO_Tratado_v38.md)–[v0.41](versiones/TEMO_Tratado_v41.md)).
- **Subjective:** personal life projects, choosing affective bonds and preferential care with one's own resources within the bounds of justice ([v0.36](versiones/TEMO_Tratado_v36.md), [v0.41](versiones/TEMO_Tratado_v41.md)), generosity beyond duty, and the initial commitment of the will to substantive proposals ([v0.22](versiones/TEMO_Tratado_v22.md)).

The method does not seek to prove the theory at any cost, but to find out under what conditions it holds and where it fails. Each statement is classified as a definition, premise, theorem, countermodel, or open question. In addition, the effect of dropping each premise is checked.

## Findings

- **From my reasons to yours.** Someone who recognizes that another is suffering may still have no reason to prevent it, even if they reason logically, pursue their own ends, and disregard names. Every argument moving from one's own reasons to another's adds a premise: Parfit's personal identity, the ground of reason, address, or demand. And an outcome being better for the whole does not tell us who may decide for whom. ([v0.6](versiones/TEMO_Tratado_v06.md), [v0.7](versiones/TEMO_Tratado_v07.md), [v0.9](versiones/TEMO_Tratado_v09.md))
- **Harms of different severity.** Without premises that trade one harm for another, only dominance follows: what is better in nothing and worse in something is worse. Holding that no amount of minor discomfort outweighs a death has a price, and one of three must be paid:
  - accepting that enough minor harms outweigh a severe one;
  - admitting a discontinuity between levels of severity;
  - or giving up transitivity (Norcross 1997; Temkin 1996; Scanlon 1998).

  If a death weighs by the future it takes away, a class of harms that do not aggregate contains either all deaths or none; it can only be salvaged by measuring the will to live (Harris 1985). If which harms count depends on the distance between them, there is always some menu in which what is chosen depends on what other options are offered (Voorhoeve 2014). ([v0.10](versiones/TEMO_Tratado_v10.md), [v0.14](versiones/TEMO_Tratado_v14.md), [v0.16](versiones/TEMO_Tratado_v16.md))
- **Agreements and third parties.** If consent is the only criterion, a cartel without force or deception is permissible. To condemn it, one must accept that an agreement can be unjust even if each of its acts is permissible separately, and every criterion that allows this comes at a cost. ([v0.17](versiones/TEMO_Tratado_v17.md))
- **Knowing and not knowing.**
  - When experience does not decide, taking as true whatever nobody has refuted leads to accepting both a claim and its negation.
  - A signal is only evidence if it is more frequent where the claim is true.
  - No experiment decides whether another feels, and treating as sentient anyone experience does not rule out is the narrowest safe rule (Birch 2024).
  - For the listener, the whole truth is never worse than a lie, but an isolated truth among false beliefs can worsen a choice.
  - For a good decision-maker, learning something for free never lowers expected value (Good 1967), though it can worsen a particular case.

  ([v0.18](versiones/TEMO_Tratado_v18.md), [v0.20](versiones/TEMO_Tratado_v20.md), [v0.29](versiones/TEMO_Tratado_v29.md))
- **More lives.** More lives make the world better, without summing one person's good with another's, when voluntary cooperation improves existing people without making anyone worse off. That path stops once more people leave less for each. From there, only summing calls for more lives, leading to Parfit's repugnant conclusion (1984). Adding someone who does not change anyone else's life is neither better nor worse, and that neutrality cannot be equality (Broome 2004). ([v0.19](versiones/TEMO_Tratado_v19.md))
- **The best and the required.**
  - What is objectively best does not obligate without a further premise. With ten miners trapped in one of two shafts, what is required is an act known not to be the best (Kolodny and MacFarlane 2010).
  - The rule against waste does not require pulling the child from the pond if getting wet costs anything (Singer 1972). The summing rule also requires throwing oneself on a grenade and leaves nothing beyond duty (Urmson 1958).
  - If what is required is consistent when removing and adding options, it yields a unique "best," and that "best" gives back the same duty. The two define each other (Arrow 1959; Sen 1971).

  ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.23](versiones/TEMO_Tratado_v23.md))
- **Trust and accepted duties.** Trusting someone is not enough to demand anything from them if what they gain is not visible. It can, however, create a silent duty to care for the one who trusted (Løgstrup 1956), and acceptance makes it enforceable. Accepting that duties exist only rules out nihilism and resolves no specific case. And what one accepts only before oneself can be released by oneself (Hobbes 1651). ([v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md))
- **Intuitions.** An intuition is only evidence of a truth if it is more frequent where that truth holds. If it comes solely from an evolutionary and cultural origin that does not track truth, it is not evidence, no matter how many people share it (Street 2006). Agreements only add weight when they come from independent sources (Sidgwick 1907). ([v0.26](versiones/TEMO_Tratado_v26.md))
- **God, truth, and the good.**
  - Neither the existence of God nor its impossibility is proved. Evil does not contradict a good God if God cannot make free creatures always choose the good (Plantinga against Mackie). Thinking of a being that cannot fail to exist does not decide anything either, because it can be thought both to exist and to fail to exist.
  - Denying that there is any truth refutes itself. Denying all good does not refute itself, unless knowing the truth is held to be a good. And being unable to deny God does not prove that God exists.
  - The existence of an objective good fits better with God than with a value-free theory, but no better than with a realism without God. No hypothesis fits better than another with everything that could happen (Hume 1779; Draper 1989).
  - That the good is better does not make the best good or guarantee a supreme good (Brogan 1919; Chisholm and Sosa 1966; Leibniz 1710).
  - "The best is good" makes the truth good, yet erases the lesser evil; "good is better than bad" preserves it. If the objectively best in absolute terms is that against which everything known and comparable is bad or worse, it always exists among finite options without ties. Yet requiring it to be good only adds something where nothing known and comparable is good, and there it makes the bad good (Hansson and Grüne-Yanoff 2022).
  - If what is objectively best is the best known good, it is always good and no evil passes for good, though it may be missing. What is best among the known—what nothing known surpasses—may be the least bad until something better is known. It is objective if the judgment is the same for everyone, even when each knows different things.

  ([v0.27](versiones/TEMO_Tratado_v27.md), [v0.28](versiones/TEMO_Tratado_v28.md), [v0.29](versiones/TEMO_Tratado_v29.md), [v0.30](versiones/TEMO_Tratado_v30.md), [v0.31](versiones/TEMO_Tratado_v31.md), [v0.32](versiones/TEMO_Tratado_v32.md))
- **What cannot be denied and its limits.** An objective morality cannot command anyone to do both one thing and its opposite (Kant 1797). Under that condition, nothing that two opposing sides can both possess at the same time confers authority by itself: neither being able to do something, nor needing it, nor knowing more, nor wanting it for one's own ends, nor taking it as the lesser evil. The premises of TEMO that state this form its core. What counts as good, impartiality, and defense remain proposals, because denying them does not lead to contradiction (Mill 1863). Anyone who admits dilemmas will see dilemmas where this framework finds contradictions (Marcus 1980). However, having no duty to obey does not yet forbid using force: moving to the prohibition of subjugation requires a bridge premise, and logic alone always allows an empty morality. Adding anonymity rules out the privilege of a single tyrant, yet no anonymous precedence can break a strictly symmetric tie. With possible worlds, "ought implies can" (Kant 1793) separates beings unable to follow norms from moral agents, agglomeration marks the exact boundary with dilemmas (Williams 1965), and joint realizability across persons catches physical clashes between different agents (Steiner 1994). ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md))
- **Personal liberty and "not wasting."** Protecting a personal sphere (N3) and never choosing an option worse for everyone than an available alternative clash whenever at least two people meddle in each other's choices (Sen 1970). It is enough for one person to be tolerant for both principles to agree without cycles. Reading N3 as a game of independent choices avoids the cycle under separable preferences but wastes (Nozick 1974); a voluntary agreement (N4) recovers efficiency without coercion, though it breaks down without a binding commitment. And when preferences flip depending on what the other does, N3 cycles on its own without invoking efficiency, leaving neither a pure equilibrium nor a mutually beneficial agreement (Gibbard 1974). ([v0.35](versiones/TEMO_Tratado_v35.md))
- **Love as a value proposal.** TEMO adopts practical universal love (voluntary care for every conscious being) as an explicit proposal subordinated to justice (N3–N4), not deduced from logic. Mutual care stabilizes the optimal agreement of v0.35 without force and motivates helping beyond duty (Frankfurt 1999), whereas unilateral care exposes the caregiver to exploitation. Selective love can harm third parties and violates anonymity (Williams 1981); universal love is anonymous yet ties in symmetric clashes. No form of love authorizes forcing someone "for their own good" (Mill 1859), and under "ought implies can" only voluntary care—not involuntary affection—can be required (Kant 1785). ([v0.36](versiones/TEMO_Tratado_v36.md))
- **Group decisions and decentralization.** Without unanimity, veto power turns the status quo into a hidden privilege, while majority rule cycles so that agenda order decides the winner (Condorcet 1785) and can harm minorities. Decentralization wins on separable issues, local knowledge (Hayek 1945), and voluntary exit (N4), yet fails alone when facing third-party harms, shared goods, and trapped minorities without exit. Subsidiarity—local decision on separable matters plus a minimal common floor—strictly outperforms both extremes as long as the common floor stays uncorrupted. ([v0.37](versiones/TEMO_Tratado_v37.md))
- **Harm, repair, foreseeability, and responsibility.** Measuring harm by repair cost at market prices offers objectivity for replaceable material goods, yet fails when it omits **moral harm**—which money alone without recognition cannot repair—when it prices bodily injury by income (against N2), or when it assigns a finite price to death (outweighed by enough minor harms, v0.15). Under "ought implies can" (v0.34), irreparable death requires mitigation and recognition, not the impossible. Merging the control principle and actual harm into a single scale is inconsistent (moral luck: Williams 1976; Nagel 1979); splitting *blame* and *duty of repair* resolves the conflict. Moreover, causal structure distinguishes using harm as a means (N3) from causing it as a foreseen side effect—which still requires necessity, proportionality, and repair (McIntyre 2023)—and foreseeable-abuse liability resolves causal chains with a free third party without ever excusing that third party (Hart and Honoré 1959). ([v0.38](versiones/TEMO_Tratado_v38.md))
- **Social repair, no-fault accidents, and shared risk.** In a large unforeseeable accident, no bilateral split between the two blameless parties avoids ruining at least one, whereas a shared fund among participants in the common activity repairs the harm without ruining or worsening anyone (Calabresi 1965; Ripstein 2026). That burden rests on shared activity or prior agreement (N4) without charging unrelated outsiders (N3) or attributing collective guilt (Smiley 2022); for pure misfortunes unrelated to any shared activity or pact, solidarity requires an added proposal (N1 or v0.36). A blind pool that also absorbs avoidable recklessness makes recklessness dominant and worsens everyone, whereas filtering by foreseeability—covering only brute luck (Dworkin 2000)—restores prudence as the unique equilibrium. And when a culprit cannot pay, backstop repair with recovery protects the victim immediately without erasing the debt or replacing personal moral recognition (Coleman 2001). ([v0.39](versiones/TEMO_Tratado_v39.md))
- **Checking the referee and reciprocity of responsibility.** In any finite organization, purely hierarchical oversight always leaves at least one unchecked top; overseeing everyone without self-judging requires a reciprocal cycle. If the referee judges their own abuses or stands above the rule applied to citizens, abusing strictly pays off (Locke 1689; Rundle 2026). Mutual checks deter unilateral corruption (Montesquieu 1748), yet still allow collusion whenever transparency or citizen revocation is missing; closing the full loop (Madison 1788) makes honesty the unique equilibrium and restores subsidiarity's advantage, bounded by the fact that piling up layers of bureaucracy eventually costs more than the corruption prevented. ([v0.40](versiones/TEMO_Tratado_v40.md))
- **Close bonds versus impartiality.** Prioritizing one's own loved ones under a relational rule ("each cares especially for their own") satisfies strict anonymity under any relabeling of names (second-order impartiality: Barry 1995; Hooker 2013), unlike nominal privilege. The practical boundary separates the private sphere—legitimate when using one's own resources without harming third parties—from public office, where favoring a less-qualified relative is nepotism and requires recusal (v0.40). No bond authorizes harming an innocent third party (N3); when facing extreme stranger urgency (Scheffler 1997), reconciling close ties and aid requires choosing an explicit threshold, and legitimate special duties arise from free acceptance or created dependence, never from imposed group labels (Jeske 2026). ([v0.41](versiones/TEMO_Tratado_v41.md))
- **Unified consistency proof and formal map of the three zones.** The seven pillars built from v0.33 to v0.41 hold together without contradiction in a single non-empty model with no coercive interpersonal sums (Tarski 1936; Hodges 2020). No pillar is redundant: in a 128-configuration (`2⁷`) stress test, dropping any single pillar breaks a concrete theorem and only the full configuration passes all seven tests. At the same time, multiple distinct TEMO societies are equally valid and legitimately disagree in the overlapping zone (reasonable pluralism: Rawls 1993; Wenar 2025), formally separating the objective zone (invariant across all valid societies), the overlapping zone (plural across societies), and the subjective zone (opposite private choices admissible within the same society). ([v0.42](versiones/TEMO_Tratado_v42.md))

## What is not claimed

- **TEMO is not proved.** The theorems hold under their premises. Each audit states what they are and what happens when they are dropped.
- **Many results are nearly immediate** once the model is fixed. What is substantive are the countermodels, which show which premise is needed, and the general theorems.
- **Originality is not claimed for every result.** Almost all the ideas come from known authors. The contribution is checking them together, with the premises in plain sight.
- **The models are small and finite**, except in the general theorems.

## Verification

- **Lean.** There are 516 theorems in Lean 4.19.0, with Mathlib pinned to a specific version. None uses `sorry` or declares custom axioms. At most, they depend on Lean's three standard logical axioms: `propext`, `Classical.choice`, and `Quot.sound`. [`lean/TEMO.lean`](lean/TEMO.lean) gathers the 107 main results.
- **Python.** There are 39 programs using only the standard library that repeat the finite models case by case.
- **Log.** The latest full verification ran 84 commands, all without error, and is recorded in the [log](versiones/TEMO_resultados_v42.txt).

To repeat it, with [elan](https://lean-lang.org/install/manual/) installed:

```bash
lake exe cache get Mathlib.Logic.Equiv.Basic Mathlib.Order.Bounds.Basic Mathlib.Data.Finset.Card
lake build
./verificar.sh
```

## Structure

- [`TEMO_Tratado.md`](TEMO_Tratado.md): the synthesis.
- [`versiones/`](versiones/README.md): write-up, audit, tests, and log for each release, from v0.4 to v0.42, and the history.
- [`lean/`](lean/TEMO.lean): one module folder and one root file per version, and the common entry point `TEMO.lean`.
- [`verificar.sh`](verificar.sh): builds and runs everything.

## License and authorship

The texts are licensed under [CC BY 4.0](LICENSE-CC-BY-4.0.txt). The code (Lean, Python, and scripts) is licensed under [Apache 2.0](LICENSE). Quotations from other authors are not covered by these licenses.

Research by Miquel Rodríguez Gámez (`ooMike1`), built on the work of the cited authors and developed in dialogue with AI assistants. Lean verifies the proofs; the premises and the reading of the authors are left to the reader's judgment.

## Main sources

- Arrow, K. J. (1959). "Rational Choice Functions and Orderings." *Economica*, New Series, 26: 121–127.
- Barry, B. (1995). *Justice as Impartiality*. Oxford University Press. Cited via Jollimore (2026), "Impartiality," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/impartiality/)
- Birch, J. (2024). *The Edge of Sentience: Risk and Precaution in Humans, Other Animals, and AI*. Oxford University Press. [Open access](https://researchonline.lse.ac.uk/id/eprint/126246)
- Bok, H. (2014). "Baron de Montesquieu, Charles-Louis de Secondat." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/montesquieu/)
- Brogan, A. P. (1919). "The Fundamental Value Universal." *The Journal of Philosophy, Psychology and Scientific Methods* 16 (4): 96–104. [DOI 10.2307/2940361](https://doi.org/10.2307/2940361)
- Broome, J. (2004). *Weighing Lives*. Oxford University Press.
- Calabresi, G. (1965). "The Decision for Accidents: An Approach to Nonfault Allocation of Costs." *Harvard Law Review* 78 (4): 713–745. Cited via Ripstein (2026), "Theories of the Common Law of Torts," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/tort-theories/)
- Chisholm, R. M., and Sosa, E. (1966). "On the Logic of 'Intrinsically Better'." *American Philosophical Quarterly* 3: 244–249.
- Coleman, J. L. (2001). *The Practice of Principle: In Defence of a Pragmatist Approach to Legal Theory*. Oxford University Press. Cited via Ripstein (2026), "Theories of the Common Law of Torts," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/tort-theories/)
- Condorcet, N. de (1785). *Essai sur l'application de l'analyse à la probabilité des décisions rendues à la pluralité des voix*. Paris. Cited via List (2022), "Social Choice Theory," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/social-choice/)
- Draper, P. (1989). "Pain and Pleasure: An Evidential Problem for Theists." *Noûs* 23 (3): 331–350. [DOI 10.2307/2215486](https://doi.org/10.2307/2215486)
- Dworkin, R. (2000). *Sovereign Virtue*. Cambridge, MA: Harvard University Press. Cited via Lippert-Rasmussen (2023), "Justice and Bad Luck," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/justice-bad-luck/)
- Follesdal, A. (2022). "Federalism." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/federalism/)
- Frankfurt, H. (1999). "Autonomy, Necessity, and Love." In *Necessity, Volition, and Love*, pp. 129–141. Cambridge University Press. Cited via Helm (2021), "Love," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/love/)
- Gibbard, A. (1974). "A Pareto-Consistent Libertarian Claim." *Journal of Economic Theory* 7 (4): 388–410.
- Good, I. J. (1967). "On the Principle of Total Evidence." *The British Journal for the Philosophy of Science* 17 (4): 319–321. [DOI 10.1093/bjps/17.4.319](https://doi.org/10.1093/bjps/17.4.319)
- Hansson, S. O., and Grüne-Yanoff, T. (2022). "Preferences." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/preferences/)
- Harris, J. (1985). *The Value of Life: An Introduction to Medical Ethics*. London: Routledge.
- Hart, H. L. A., and Honoré, T. (1985 [1959]). *Causation in the Law*, 2nd ed. Oxford University Press. Cited via Moore (2024), "Causation in the Law," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/causation-law/)
- Hayek, F. A. (1945). "The Use of Knowledge in Society." *American Economic Review* 35 (4): 519–530. Cited via Schmidtz and Boettke (2025), "Friedrich Hayek," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/friedrich-hayek/)
- Hobbes, T. (1651). *Leviathan*, chs. 14 and 26. [Project Gutenberg](https://www.gutenberg.org/ebooks/3207)
- Hodges, W. (2020 [2001]). "Model Theory." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/model-theory/)
- Hooker, B. (2013). "Egoism, Partiality, and Impartiality." In R. Crisp (ed.), *The Oxford Handbook of the History of Ethics*, pp. 719–728. Oxford University Press. Cited via Jollimore (2026), "Impartiality," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/impartiality/)
- Hume, D. (1779). *Dialogues Concerning Natural Religion*, Part XI. [Project Gutenberg](https://www.gutenberg.org/ebooks/4583)
- Jeske, D. (2026 [2002]). "Special Obligations." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/special-obligations/)
- Jollimore, T. (2026 [2002]). "Impartiality." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/impartiality/)
- Kant, I. (1785). *Grundlegung zur Metaphysik der Sitten*, Section I. Akademie-Ausgabe IV, 399. [korpora.org](https://korpora.org/kant/aa04/399.html)
- Kant, I. (1793). *Die Religion innerhalb der Grenzen der bloßen Vernunft*, Part I. Akademie-Ausgabe VI, 50. [korpora.org](https://korpora.org/kant/aa06/050.html)
- Kant, I. (1797). *Die Metaphysik der Sitten*, Einleitung. Akademie-Ausgabe VI, 224. [korpora.org](https://korpora.org/kant/aa06/224.html)
- Kolodny, N., and MacFarlane, J. (2010). "Ifs and Oughts." *The Journal of Philosophy* 107: 115–143.
- Leibniz, G. W. (1710). *Theodicy*, Part I, § 8. Trans. E. M. Huggard. [Project Gutenberg](https://www.gutenberg.org/ebooks/17147)
- Lippert-Rasmussen, K. (2023). "Justice and Bad Luck." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/justice-bad-luck/)
- Locke, J. (1689). *Second Treatise of Government*, ch. II, § 13. [Project Gutenberg](https://www.gutenberg.org/ebooks/7370)
- Løgstrup, K. E. (2020 [1956]). *The Ethical Demand*. Trans. B. Rabjerg and R. Stern. Oxford University Press.
- Madison, J. (1788). *The Federalist*, No. 51. [Project Gutenberg](https://www.gutenberg.org/ebooks/1404)
- Marcus, R. B. (1980). "Moral Dilemmas and Consistency." *The Journal of Philosophy* 77: 121–136.
- McIntyre, A. (2023). "Doctrine of Double Effect." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/double-effect/)
- Mill, J. S. (1859). *On Liberty*, ch. 3. Cited via Dworkin (2020), "Paternalism," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/paternalism/)
- Mill, J. S. (1863). *Utilitarianism*, ch. 1. 7th ed., London, Longmans, Green, and Co., 1879. [Project Gutenberg](https://www.gutenberg.org/ebooks/11224)
- Montesquieu, C.-L. de Secondat (1748). *De l'esprit des lois*, Book XI, ch. 4. Cited via Bok (2014), "Baron de Montesquieu, Charles-Louis de Secondat," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/montesquieu/)
- Moore, M. (2024). "Causation in the Law." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/causation-law/)
- Nagel, T. (1979). "Moral Luck." In *Mortal Questions*. Cambridge University Press. Cited via Nelkin (2025), "Moral Luck," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/moral-luck/)
- Nelkin, D. K. (2025). "Moral Luck." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/moral-luck/)
- Norcross, A. (1997). "Comparing Harms: Headaches and Human Lives." *Philosophy & Public Affairs* 26 (2): 135–167.
- Nozick, R. (1974). *Anarchy, State, and Utopia*. New York: Basic Books. Cited via Wenar (2025), "Rights," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/rights/)
- Parfit, D. (1984). *Reasons and Persons*. Oxford: Clarendon Press.
- Plantinga and Mackie, via the *Internet Encyclopedia of Philosophy*: ["The Logical Problem of Evil"](https://iep.utm.edu/evil-log/).
- Rawls, J. (1993). *Political Liberalism*. New York: Columbia University Press. Cited via Wenar (2025), "John Rawls," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/rawls/)
- Ripstein, A. (2026 [2022]). "Theories of the Common Law of Torts." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/tort-theories/)
- Rundle, K. (2026 [2016]). "The Rule of Law." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/rule-of-law/)
- Scanlon, T. M. (1998). *What We Owe to Each Other*. Harvard University Press.
- Scheffler, S. (1997). "Relationships and Responsibilities." *Philosophy & Public Affairs* 26: 189–209. Cited via Jeske (2026), "Special Obligations," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/special-obligations/)
- Sen, A. (1970). "The Impossibility of a Paretian Liberal." *Journal of Political Economy* 78 (1): 152–157. Cited via List (2022), "Social Choice Theory," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/social-choice/)
- Sen, A. (1971). "Choice Functions and Revealed Preference." *Review of Economic Studies* 38: 307–317.
- Sidgwick, H. (1907). *The Methods of Ethics*, 7th ed., Book III, ch. XI. [Project Gutenberg](https://www.gutenberg.org/ebooks/46743)
- Singer, P. (1972). "Famine, Affluence, and Morality." *Philosophy & Public Affairs* 1: 229–243.
- Smiley, M. (2022). "Collective Responsibility." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/collective-responsibility/)
- Steiner, H. (1994). *An Essay on Rights*. Oxford: Blackwell. Cited via Wenar (2025), "Rights," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/rights/)
- Street, S. (2006). "A Darwinian Dilemma for Realist Theories of Value." *Philosophical Studies* 127 (1): 109–166. [DOI 10.1007/s11098-005-1726-6](https://doi.org/10.1007/s11098-005-1726-6)
- Temkin, L. S. (1996). "A Continuum Argument for Intransitivity." *Philosophy & Public Affairs* 25: 175–210.
- Urmson, J. O. (1958). "Saints and Heroes." In A. I. Melden (ed.), *Essays in Moral Philosophy*. University of Washington Press.
- Voorhoeve, A. (2014). "How Should We Aggregate Competing Claims?" *Ethics* 125 (1): 64–87.
- Wenar, L. (2025 [2008]). "John Rawls." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/rawls/)
- Williams, B. (1965). "Ethical Consistency." *Proceedings of the Aristotelian Society*, suppl. vol. 39: 103–124. Cited via McConnell (2022), "Moral Dilemmas," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/moral-dilemmas/)
- Williams, B. (1976). "Moral Luck." *Proceedings of the Aristotelian Society*, suppl. vol. 50: 115–135. Cited via Nelkin (2025), "Moral Luck," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/moral-luck/)
- Williams, B. (1981). "Persons, Character and Morality." In *Moral Luck*. Cambridge University Press. Cited via Jollimore (2026), "Impartiality," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/impartiality/)

Each treatise in [`versiones/`](versiones/README.md) cites the rest of its sources, with verbatim quotations checked against the original.
