# Philosophical and Formal Audit · Study v0.63

On 16 December 2026, `./verificar.sh` was run on the project using Lean 4.19.0, Lake 5.0.0, and elan 4.5.0. Mathlib remains pinned to commit `c44e0c8ee63ca166450922a373c7409c5d26b00b`. All sources from v0.4 to v0.62 are preserved without changes. Lake compiled all fifty-eight libraries (`Estudio_v06` through `Estudio_v63`) and the unified entry point `lean/Estudio.lean`, verified `Estudio_v04.lean` and `Estudio_v05.lean`, and all sixty Python programs exited cleanly (126 commands, 0 errors).

## Logical inventory

There are 3 new public theorems, bringing the repository total to **605** proved theorems (and **196** main results in `lean/Estudio.lean`). Two auxiliary theorems are private. None uses `sorry`, `admit`, `native_decide`, `implemented_by`, `unsafe`, or custom axioms. `superar_no_es_sentir` and `cuando_es_indicio` depend on `[propext, Classical.choice, Quot.sound]`; `el_test_y_el_cuidado` depends on `[propext, Quot.sound]`.

`ProofAndTest` imports `Estudio_v18.Precaucion`, `ProofAndClue` imports `Estudio_v18.Saber`, and `TestAndCare` imports `Estudio_v55.SubstrateIndependentMarkers`. The old definitions are used without changes. No new module imports Mathlib directly.

| Result and class | Premises or representation choices | What dropping or varying a condition shows |
|---|---|---|
| `superar_no_es_sentir`, two near-definitional equivalences, four witnesses, a conditional theorem, and a finite check of seven cases | The result of the test is part of what is seen; the symmetry of v0.18 in part (3 of 4); who passes among the cases is stipulated | Without the symmetry, a test may prove in one direction, in the other or in both: part (2) gives the four worlds. If the dog or the baby could pass, the count of beings left out would change |
| `cuando_es_indicio`, general theorem on natural numbers | Who feels is known by other means; all the people in the mixture feel; among the machines, passing is as frequent in those that feel as in those that do not (`y * u = x * v`) | Without the last premise, comparing people with the machines that do not feel is not enough: Python finds 9,198 mixtures where it fails. The result needs no figure about how many machines feel, if any |
| `el_test_y_el_cuidado`, theorem linked with `Estudio55` | Passing is read as showing the sign of speech; levels and filter of v0.55 | If the filter of v0.55 is removed and imitated speech counts, passing raises the level, and the first part is false |

## Circularity, redundancy, and scope

- **What is true almost by definition.** The first part of `superar_no_es_sentir` only says which case would refute each reading of the test. The first part of `el_test_y_el_cuidado` follows closely from the filter of v0.55, which was built so that imitated signs do not count. Neither is offered as a discovery.
- **What is not.** That passing and failing are clues together or not at all, and that a test which says nothing about people, and nothing about machines, says something about the two together, exactly as their rates of passing compare. This last result is the main one of the release.
- **The possibility of passing without feeling is assumed.** A countermodel shows that it is not contradictory, not that it is real. Whoever equates feeling with behaving in a certain way rejects it, and the study keeps that view as an alternative hypothesis.
- **The numbers count cases, not worth.** No level and no share measures how much a being matters.
- **The experiment of 2025 is an illustration.** It measures who is taken for a person. It does not measure who feels, and no theorem uses it.

## Consistency with earlier releases

- **v0.18** says that an imitated sign is no clue. The first draft of this release called passing «a weak clue», which contradicted it. The study keeps v0.18 and corrects the draft.
- **v0.18 and v0.55** take caution from what cannot be ruled out. The draft said that passing would be «a reason for caution». It is not one by itself, and the text says so.
- **v0.52** keeps apart who answers for an AI and whether it may feel. Passing the test changes neither.
- **N1–N5** do not change. The `STATE` and `RELIGION` pages do not speak of machines or of the test, and stand as they are.

## Quotations

Five literal passages: four from Turing's article and one from the abstract of Bayne and others. Each was compared by machine with the text read on 2026-12-16 (no failure). The copy of Turing's article is a transcription with some typing errors, none of them in the passages quoted. The works of Block and Searle were read through the encyclopedia entry, and the sources say so.

## Before publication

The texts were reread against the proofs by the same AI assistant that helped to write them. There was no independent review in this release. The rereading changed four things:

- **Two sentences of the first answer** were corrected, as section 1 of the study shows.
- **The main result was stated too broadly.** It holds for machines that learned to talk by imitation, and the summary now says so.
- **A paraphrase of Turing was inexact** and was rewritten from the original.
- **Two deliberate breakages of the Python checks went unnoticed** out of eleven: the definition of «failing is a proof» and the threshold of the highest level. Assertions were added that catch them.

The versions in the eight languages marked as AI-assisted still await native speakers.
