# Objective and Subjective in Morality · A Machine-Verified Study (TEMO)

**v0.44** · [Español](README.md) · [Català](README.ca.md) · **English** · [中文](README.zh.md) · [Français](README.fr.md) · [Deutsch](README.de.md) · [日本語](README.ja.md)

This project is a **formal, machine-verified study of ethics**: it shows **which principles contradict themselves**, **which actions hold once clear premises are chosen**, and **where the boundary lies—and where they overlap—between objectivity and subjectivity in morality**. It advances through revisable releases, with every proof checked by computer in Lean 4 and every finite model tested case by case in Python. *(The acronym TEMO preserves the project's original name, Existential Theory of Objective Morality; filenames keep "Tratado" for continuity.)* The [synthesis](TEMO_Tratado.md) summarizes everything in detail and [versions](versiones/README.md) preserves each step (in Spanish).

## What TEMO examines

The starting point is conscious experience: being able to feel, live without pointless suffering, steer one's own life, and keep one's integrity. Here neither people nor goods are reduced to a single number: benefiting the majority, needing something, or knowing more does not by itself give anyone the right to command someone else.

Five revisable norms (N1 to N5) are proposed on that basis:

- taking suffering and well-being into account;
- treating equal cases without privileges based on names;
- not subjugating anyone without independent justification;
- requiring free, informed agreements that respect third parties;
- allowing limited defense.

They are put forward as testable premises, not proven dogmas. [v0.33](versiones/TEMO_Tratado_v33.md) and [v0.34](versiones/TEMO_Tratado_v34.md) separate what cannot be denied without self-contradiction (the basic limits of authority) from what remains a proposal.

Taken as a whole—and checked as a single unified system in [v0.42](versiones/TEMO_Tratado_v42.md)—the map falls into three zones:

- **Objective zone:** what does not depend on anyone's taste: logic, the limits that rule out contradictory or impossible commands ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md)), and the unavoidable consequences of cooperating, decentralizing, sharing risk, checking power, separating private care from public office, or using prices under changing scarcity ([v0.35](versiones/TEMO_Tratado_v35.md)–[v0.44](versiones/TEMO_Tratado_v44.md)).
- **Overlapping zone:** things born in human subjects or agreements that become real facts or binding ties: suffering and well-being, promises, trust, special bonds from free acceptance or created dependence, prudence under what each person knows, shared activity funds, and oversight exercised by those affected ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md), [v0.32](versiones/TEMO_Tratado_v32.md), [v0.38](versiones/TEMO_Tratado_v38.md)–[v0.41](versiones/TEMO_Tratado_v41.md)).
- **Subjective zone:** where logic neither rules nor belongs: personal life projects, whom to love and prioritize with one's own resources without harming third parties, generosity beyond duty, and the initial commitment to substantive norms ([v0.22](versiones/TEMO_Tratado_v22.md), [v0.36](versiones/TEMO_Tratado_v36.md), [v0.41](versiones/TEMO_Tratado_v41.md)).

The method does not try to prove the theory at any cost; it tests under what conditions each claim holds and where it breaks when a premise is dropped.

## Main findings

- **What logic alone settles—and where it stops.** Seeing that someone else is suffering does not by itself force a reason to stop it: moving from your own reasons to another's always needs an extra premise ([v0.6](versiones/TEMO_Tratado_v06.md), [v0.7](versiones/TEMO_Tratado_v07.md), [v0.9](versiones/TEMO_Tratado_v09.md)). A consistent morality cannot command both an act and its opposite, nor demand impossible or mutually incompatible acts (like two people crossing a narrow bridge at once); so strength, need, greater knowledge, or picking a lesser evil do not confer authority on their own. Yet logic alone always allows an empty morality with no duties at all: forbidding coercion or defining what counts as good requires explicit premises ([v0.33](versiones/TEMO_Tratado_v33.md), [v0.34](versiones/TEMO_Tratado_v34.md)). The same holds for God and ultimate values: neither God's existence nor impossibility is proved, and first premises cannot be deduced ([v0.27](versiones/TEMO_Tratado_v27.md)–[v0.32](versiones/TEMO_Tratado_v32.md)).
- **Knowledge, intuition, comparing harms, and helping under uncertainty.** Without reducing lives to numbers, holding that no amount of minor discomfort outweighs a death forces either a jump between severity levels or choices that shift depending on what else is on the menu ([v0.10](versiones/TEMO_Tratado_v10.md)–[v0.16](versiones/TEMO_Tratado_v16.md)). No experiment proves whether another being feels, making precaution the narrowest safe rule ([v0.18](versiones/TEMO_Tratado_v18.md)); and an intuition counts as evidence only if it tracks truth better than mere habit ([v0.26](versiones/TEMO_Tratado_v26.md)). Telling the whole truth to a decision-maker is never worse than lying, though an isolated truth mixed with false beliefs can mislead ([v0.20](versiones/TEMO_Tratado_v20.md), [v0.29](versiones/TEMO_Tratado_v29.md)). Moreover, what is objectively best is not always required: with ten miners trapped in one of two shafts, the right act is one known not to be the best; and requiring someone to rescue a child from a pond without requiring them to jump on a grenade needs a chosen cost threshold ([v0.19](versiones/TEMO_Tratado_v19.md), [v0.22](versiones/TEMO_Tratado_v22.md), [v0.23](versiones/TEMO_Tratado_v23.md)).
- **Liberty, agreements, care, and close bonds.** When two people meddle in each other's lives, protecting private spheres clashes with avoiding waste; tolerance from just one person—or a binding voluntary agreement—breaks the loop ([v0.35](versiones/TEMO_Tratado_v35.md)). Even a voluntary pact without force or fraud can be unjust if it harms outsiders, like a cartel ([v0.17](versiones/TEMO_Tratado_v17.md)). Duties accepted only before oneself can be dropped at will; what truly binds are promises accepted before another and dependence created by one's own acts ([v0.24](versiones/TEMO_Tratado_v24.md), [v0.25](versiones/TEMO_Tratado_v25.md)). Mutual care stabilizes cooperation without coercion, yet love never authorizes forcing "someone's own good" or demanding involuntary feelings ([v0.36](versiones/TEMO_Tratado_v36.md)). Caring first for your loved ones fits equal rules for everyone when using your own time and resources without harming others; favoring relatives from a public office or shared fund over someone more qualified is unfair favoritism (nepotism) and requires stepping aside ([v0.41](versiones/TEMO_Tratado_v41.md)).
- **Harm, blame, repair, and no-fault accidents.** Market prices give an objective footing for replaceable things, yet fail when they ignore **moral harm** (which needs recognition, not just money), price injuries by income, or set a finite price on death; irreparable death does not demand the impossible, but does call for mitigation and recognition. Mixing what a person controlled with harm caused by luck creates a contradiction: splitting **blame** (aggravated by foreseeability) from the **duty to repair** (tied to real harm) resolves it. Using harm as a means is ruled out; foreseen side-effect harm is allowed only when unavoidable and proportionate, and still calls for repair ([v0.38](versiones/TEMO_Tratado_v38.md)). In a major unforeseeable accident, both parties are blameless: splitting the blow between them ruins at least one, while a shared fund among participants in that activity repairs the harm without ruining anyone or billing outsiders. That fund must cover only unforeseeable bad luck (covering recklessness rewards carelessness), and when a culprit cannot pay, it should backstop the victim immediately without forgiving the debt or replacing personal moral recognition ([v0.39](versiones/TEMO_Tratado_v39.md)).
- **Group decisions and checking the referee.** Without unanimity, veto power favors keeping things as they are, while majority votes can loop so agenda order decides. Local decision-making wins on local matters and uses local knowledge, yet fails alone against harm to neighbors (like polluting a river) and trapped minorities; combining local choice with a minimal common floor beats both extremes ([v0.37](versiones/TEMO_Tratado_v37.md)). Pure top-down oversight always leaves an unchecked top: reciprocal oversight and equal rules for referees are needed. Checks and balances stop lone abuse, yet only transparency paired with citizen power to remove officials stops watchers from colluding in secret—while keeping bureaucracy proportionate so oversight does not cost more than the corruption prevented ([v0.40](versiones/TEMO_Tratado_v40.md)).
- **Everything checked together.** All seven pillars coexist without contradiction in a single non-empty model without sacrificing anyone to group totals. No pillar is redundant (dropping any single one breaks a concrete test), and several equally valid societies can legitimately differ on thresholds or agreements—clearly separating the objective, overlapping, and subjective zones ([v0.42](versiones/TEMO_Tratado_v42.md)).
- **Initial dependence, interdependence, and non-Western traditions.** Tested against objections from Chinese, Buddhist, and African ethics, the study shows where a purely contractarian frame falls short: nobody is born signing contracts (sustained generations need deferred intergenerational reciprocity without blind obedience that harms third parties); sentient beings unable to cooperate or contract need passive protection based on suffering without assigning impossible duties; in interdependent commons, small acts "harmless" on their own collapse the system together and require sustainable shared limits; and justice-bounded graded care converges with the 2,500-year-old debate between Mozi and Mencius ([v0.43](versiones/TEMO_Tratado_v43.md)).
- **Economic calculation, money, and its limits.** Under fair rules and for material goods, losing economic calculation capacity increases uncertainty and waste, making the world worse for anyone who wants to avoid needless scarcity and suffering. For replaceable goods under changing scarcity, prices waste strictly less than any fixed blind plan (when scarcity does not vary, that advantage vanishes), though calling a world without money worse requires stating that value premise explicitly (N1). Moreover, bare prices suffer three blind spots—collapsing shared commons, serving abuse just as well as care, and ignoring sentient beings with no money—and corrupt impartiality, law, and dignity when public offices, legal impunity, or human lives are put up for sale ([v0.44](versiones/TEMO_Tratado_v44.md)).

## What is not claimed

- **TEMO is not proved as an absolute truth.** Every theorem holds under its premises, and each audit shows what those premises are and what fails when they are dropped.
- **Originality is not claimed for individual ideas.** Almost all come from known philosophers; the project's contribution is checking them together by computer with every premise in plain sight.
- **Most models are small and schematic**, designed to isolate each tension (except in the general theorems).
- **Origin bias in sources.** Most releases (v0.4 to v0.42) draw primarily on European and English-language literature; starting with [v0.43](versiones/TEMO_Tratado_v43.md), direct formal tests from Chinese, Buddhist, and African traditions are added, while keeping the inquiry open to criticism from other cultures.

## Verification

- **Lean 4:** 524 theorems in Lean 4.19.0 (with Mathlib pinned to a specific commit), with no `sorry` and no custom axioms; at most they use Lean's standard logical axioms (`propext`, `Classical.choice`, and `Quot.sound`). [`lean/TEMO.lean`](lean/TEMO.lean) gathers the 115 main results.
- **Python:** 41 programs (standard library only) checking the finite models case by case.
- **Log:** the latest full verification ran 88 commands with zero errors, recorded in the [log](versiones/TEMO_resultados_v44.txt).

To repeat it, with [elan](https://lean-lang.org/install/manual/) installed:

```bash
lake exe cache get Mathlib.Logic.Equiv.Basic Mathlib.Order.Bounds.Basic Mathlib.Data.Finset.Card
lake build
./verificar.sh
```

## Structure

- [`TEMO_Tratado.md`](TEMO_Tratado.md): full plain-language synthesis (in Spanish).
- [`versiones/`](versiones/README.md): write-up, audit, tests, and log for each release (from v0.4 to v0.44) and the history.
- [`lean/`](lean/TEMO.lean): per-version modules and the common entry point `TEMO.lean`.
- [`verificar.sh`](verificar.sh): builds and checks everything.

## License and authorship

The texts are licensed under [CC BY 4.0](LICENSE-CC-BY-4.0.txt). The code (Lean, Python, and scripts) is licensed under [Apache 2.0](LICENSE). Quotations from other authors are not covered by these licenses.

Research by Miquel Rodríguez Gámez (`ooMike1`), built on the work of the cited authors and developed in dialogue with AI assistants. Lean verifies the proofs; the premises and the reading of the authors are left to the reader's judgment.

## Main sources

- Anderson, E. (1993). *Values in Ethics and Economics*. Cambridge, MA: Harvard University Press. Cited via Herzog (2025), "Markets," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/markets/)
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
- Fraser, C. (2024 [2002]). "Mohism." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/mohism/)
- Gibbard, A. (1974). "A Pareto-Consistent Libertarian Claim." *Journal of Economic Theory* 7 (4): 388–410.
- Good, I. J. (1967). "On the Principle of Total Evidence." *The British Journal for the Philosophy of Science* 17 (4): 319–321. [DOI 10.1093/bjps/17.4.319](https://doi.org/10.1093/bjps/17.4.319)
- Goodman, C. (2024 [2010]). "Ethics in Indian and Tibetan Buddhism." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/ethics-indian-buddhism/)
- Gyekye, K. (2010). "African Ethics." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/african-ethics/)
- Hansson, S. O., and Grüne-Yanoff, T. (2022). "Preferences." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/preferences/)
- Harris, J. (1985). *The Value of Life: An Introduction to Medical Ethics*. London: Routledge.
- Hart, H. L. A., and Honoré, T. (1985 [1959]). *Causation in the Law*, 2nd ed. Oxford University Press. Cited via Moore (2024), "Causation in the Law," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/causation-law/)
- Hayek, F. A. (1945). "The Use of Knowledge in Society." *American Economic Review* 35 (4): 519–530. Cited via Schmidtz and Boettke (2025), "Friedrich Hayek," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/friedrich-hayek/)
- Herzog, L. (2025 [2013]). "Markets." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/markets/)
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
- Mises, L. v. (1949). *Human Action: A Treatise on Economics*. New Haven: Yale University Press. Cited via Herzog (2025), "Markets," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/markets/)
- Mongin, P. (2006). "Value Judgments and Value Neutrality in Economics." *Economica* 73: 257–286. Cited via Herzog (2025), "Markets," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/markets/)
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
- Sandel, M. J. (2012). *What Money Can't Buy: The Moral Limits of Markets*. New York: Farrar Straus Giroux. Cited via Herzog (2025), "Markets," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/markets/)
- Satz, D. (2010). *Why Some Things Should Not Be for Sale: The Moral Limits of Markets*. Oxford: Oxford University Press. Cited via Herzog (2025), "Markets," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/markets/)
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
- Van Norden, B. (2024 [2004]). "Mencius." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/mencius/)
- Voorhoeve, A. (2014). "How Should We Aggregate Competing Claims?" *Ethics* 125 (1): 64–87.
- Wenar, L. (2025 [2008]). "John Rawls." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/rawls/)
- Williams, B. (1965). "Ethical Consistency." *Proceedings of the Aristotelian Society*, suppl. vol. 39: 103–124. Cited via McConnell (2022), "Moral Dilemmas," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/moral-dilemmas/)
- Williams, B. (1976). "Moral Luck." *Proceedings of the Aristotelian Society*, suppl. vol. 50: 115–135. Cited via Nelkin (2025), "Moral Luck," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/moral-luck/)
- Williams, B. (1981). "Persons, Character and Morality." In *Moral Luck*. Cambridge University Press. Cited via Jollimore (2026), "Impartiality," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/impartiality/)

Each treatise in [`versiones/`](versiones/README.md) cites the rest of its sources, with verbatim quotations checked against the original.
