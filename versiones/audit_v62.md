# Philosophical and Formal Audit · Study v0.62

On 15 December 2026, `./verificar.sh` was run on the project using Lean 4.19.0, Lake 5.0.0, and elan 4.5.0. Mathlib remains pinned to commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. All sources from v0.4 to v0.61 are preserved without changes. Lake compiled all fifty-seven libraries (`Estudio_v06` through `Estudio_v62`) and the unified entry point `lean/Estudio.lean`, verified `Estudio_v04.lean` and `Estudio_v05.lean`, and all fifty-nine Python programs exited cleanly (124 commands, 0 errors).

## Logical inventory

There are 6 new public theorems, bringing the repository total to **602** proved theorems (and **193** main results in `lean/Estudio.lean`). Five auxiliary theorems are private. None uses `sorry`, `admit`, `native_decide`, `implemented_by`, `unsafe`, or custom axioms. All six depend on `[propext, Quot.sound]` and on no other axiom.

`JustSociety` imports `Estudio_v06.Justicia` (which brings the consent and defence of v0.4) and `Estudio_v34.Simetria`; `RivalDefinitions` and `ThresholdAndRespect` import only `JustSociety`; `MinimumOfOpportunities` adds `Estudio_v41.Esferas`; `ModelSociety` adds `Estudio_v42.Mundo`. The old definitions are used without changes. No new module imports Mathlib directly.

| Result and class | Premises or representation choices | What dropping or varying a condition shows |
|---|---|---|
| `cuatro_puntos`, consistency witness, four countermodels, and a general theorem on names | The four points; `Vale`, a closed list of valid reasons; `sinPasarse`, one fact standing for necessity, proportion and limits; options valued by what they leave to live on | Each countermodel meets the retained points and fails one. Renaming uses `Estudio34.Perm`, for any number of beings |
| `definiciones_y_casos`, finite check of 126 verdicts, with general parts (2) and (3) and witnesses (4) and (5) | Eighteen cases with two people; the outcome definitions compare each case with one alternative | With other numbers, the first two columns may change. Part (2) is almost definitional: «each one's own» is a free parameter |
| `minimo_de_oportunidades`, conditional theorem, countermodel, and comparisons | `Enlace`: whoever could refuse had a real alternative | Without `Enlace`, part (1) falls: a society can call an agreement free when there was no alternative. Part (6) is definitional |
| `umbral_de_cada_sociedad`, general theorem | `umbral` is one number for all common contributions | With one threshold for each purpose, the result would hold for each. Part (4) holds by definition: it shows why the points cannot depend on the threshold |
| `respeto_entre_sociedades`, equivalence, countermodel, and comparisons | Outsiders are the beings who are not members; `Vale` ignores the threshold when the burden falls outside | Part (1) is a case split and part (3) is immediate from `Vale`, which switches the fourth reason off outside; part (4) follows closely. Part (6) is arithmetic once the licences are defined |
| `sociedad_modelo_y_justicia`, theorem linked with `Estudio39` and `Estudio42` | `deMarco` translates the shared fund and the settlement of v0.39; the fund's fee counts as repairing; the acknowledgement and the options are added | Parts (1) and (2) do not need `CumpleMarco`: v0.39 built this fund so that it charges outsiders nothing and nobody more than the benefit. With a fund that charges everybody the same (`cobroUniversal`), outsiders would pay. The result does not test the other pillars |

## Circularity, redundancy, and scope

- **The definition contains the premises.** Points 1, 2 and 4 restate N2–N5 and the results of v0.38 and v0.39 as one requirement. That a society with a baseless burden is unjust is true by definition. What is not definitional: that the four points fit together, that none is redundant, that raising the threshold is harmless, that part of point 3 follows from the validity of agreements and the rest does not, and that the framework of v0.42 leaves point 3 open.
- **The closed list does the work.** «The same for anyone in their place» is checked in two ways: the list never names anybody, and nobody may be let off the same burden. The model sees an exemption only if it is recorded in `libradas` with an identical burden. A contribution charged to one person, with no exemption recorded, passes. A burden with a reason that is not on the list is unjust in this model. Whoever thinks that a reason is missing has found the exact place to disagree.
- **Are the cases rigged?** Each verdict names what backs it. Cases 12, 13a, 13b and 15 have no earlier release behind them and are never counted in favour. The definition is shown in its least flattering cases too: 12 without care, and 13a.
- **Were the rivals weakened?** «No force» appears bare, because v0.36 used it so, and completed. Rawls's full view is not formalized; the table says that he never uses the worst-off rule alone. Nozick's proviso is not formalized; the table says what it could change. Utilitarians who count the indirect effects of injustice are mentioned and not modelled.
- **Point 3 stands between two extremes.** It asks for more than «what each society calls enough» (part 3) and for less than what is vital for everyone (part 5).
- **What the bridge to v0.42 does not show.** Five of the seven pillars are not translated, and one is completed by hand. The result is about the fund and the settlement, not about everything that the framework says.
- **`bien`, `Perjuicio` and `opciones` are numbers** used within one case. No well-being is added up across people except in the rival that does so by definition.

## Quotations

Seven literal quotations: one from the *Digest*, three from Miller's entry, one from Wenar's, and two taken from works by Scanlon and Rawls through the entries that quote them. Each was compared by machine with the page read on 2026-12-15 (no failure). The original works by Rawls, Nozick, Scanlon, Pettit and Hare were not read for this release, and the sources say so.

## STATE and RELIGION pages

Their answers were read against the definition. `STATE` leaves open whether to have a voluntary, protective or guaranteeing State; the definition leaves it open too, as the threshold. Point 3 does set one condition: a State of any kind that has the means, and leaves without the minimum a member who could use it, is unjust. The definition does not say who may force a remedy. `RELIGION` describes a shared minimum made of N1–N5, which do not change. Both stand as they are.

## Before publication

An independent review, by an AI reviewer that had not written the release, read the modules, the checks, the texts and the translations before publication. It found no error in the proofs. It did find claims that said more than the proofs, and they were corrected:

- **A premise that did no work.** The theorem on the model society assumed the whole framework of v0.42, and the texts said that the proof used its fifth pillar. The proof goes through without it, because the fund and the settlement come from v0.39. The premise was removed and the texts now speak of the two pieces translated.
- **Checks that could not fail.** Six deliberate breakages of the definition (ignoring the limits, third parties, information, competence, acknowledgement, or harm beyond repair) went unnoticed in Python. Assertions were added that catch them.
- **Limits that were not stated.** An empty society is just; an exemption that is not recorded is not seen; the threshold limits each contribution and not their sum; a society without means is excused from point 3; the verdict of «swapped places» on case 6 depends on a fact set by hand.
- **Results presented as deeper than they are.** Two parts of the theorem on respect are true by definition, and the texts now say so.
- **Translations.** Some words changed the meaning in Amharic, Arabic, Hausa, Hindi, Portuguese, Russian and Swahili. The versions in the eight languages marked as AI-assisted still await native speakers.
