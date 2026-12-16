# Study v0.63 · Does Talking Like a Person Show That One Feels? The Turing Test and Consciousness

In 1950 Alan Turing proposed a test: somebody holds a written conversation with a person and with a machine, without seeing them, and has to say which is which. If the machine cannot be told apart, it passes. Is it reasonable to use the same test for consciousness? **Only in part. Passing does not prove that one feels, and failing does not prove that one does not. With machines that learned to talk by imitation, passing is a clue only while those that do not feel pass less often than people do, and what it then helps to guess is whether the being is a person or a machine. The test by itself neither gives care nor takes it away: what counts is signs that were not imitated.** [Lean proofs](../lean/Estudio_v63.lean)

The [v0.62](study_v62.md) release is preserved intact. Consciousness means here, as in the whole study, the capacity to experience.

## 1. The problem

The release began with a short answer to that question. Before it entered the study, each of its sentences was tested. Two did not hold as they were written.

| First answer | What the check shows | Section |
|---|---|---|
| Passing does not prove that one feels | It stands, as long as somebody could pass without feeling | 2 |
| Failing does not prove that one does not feel | It stands, and on firmer ground: a baby would fail | 2 |
| Passing would be, at most, a weak clue | **Corrected.** It may be a clue, no clue at all, or a clue against | 3 |
| Passing would be a reason for caution | **Corrected.** Caution is already due before the test, and passing by imitation adds nothing | 4 |
| With people there are more signs: a body, a brain, an origin | It stands, and it explains why the test seems to say more than it does | 3 |
| No accepted test settles the question today | It stands, according to the review cited in section 3 | 3 |

[v0.18](estudio_v18.md) had proved that what can be seen does not settle whether another being feels, and that an imitated sign is no clue. [v0.55](study_v55.md) had graded care by the signs that were not imitated. Neither treated the test itself, what it means to fail it, or what happens when people and machines are judged together.

## 2. Is it a proof?

**Model.** [ProofAndTest.lean](../lean/Estudio_v63/ProofAndTest.lean) uses the worlds of v0.18. What is seen in a world includes the result of the test. «Whoever passes feels» says that passing is a proof. «Whoever feels passes» says that failing is a proof of absence.

**Result** (`superar_no_es_sentir`).

- **Passing is a proof exactly when nobody could pass without feeling. Failing is a proof of absence exactly when nobody who feels could fail.** (Almost by definition: it says which premise each one needs.)
- **The two are independent.** A test may prove in one direction, in the other, in both or in neither.
- **No test that looks only at what can be seen escapes.** Under the symmetry of v0.18, where everything that is seen could be seen just the same with the opposite feeling, neither passing nor failing proves anything, in this test or in any other of its kind.

The seven cases of v0.18, with the test added. That the adult and the program pass is stipulated: they are the two who can converse.

| Case | Passes | Protected by the precaution of v0.18 | What tells it from the adult |
|---|---|---|---|
| Adult who speaks | ✓ | ✓ | |
| Baby | · | ✓ | Does not speak |
| Patient who responds to nothing | · | ✓ | Neither speaks nor responds |
| Dog | · | ✓ | Body, no speech |
| Octopus | · | ✓ | Body, cortex, no speech |
| Robot that learns by itself to avoid damage | · | ✓ | No body, no nerves, no speech |
| Program that learned to talk from texts written by people | ✓ | · | Everything except speech |

Protecting only those who pass would leave out five of the six beings that v0.18 protects. And whoever looks only at the test has to give the adult and the program the same answer.

**Reading.** The two halves do not rest on the same ground. That failing proves nothing rests on cases that hardly anybody doubts: a baby and a dog feel, and would fail. That passing proves nothing rests on a possibility: that something could pass without feeling. Ned Block imagined such a being, with every answer written down beforehand, and John Searle a person who answers in Chinese by following rules, without understanding a word. Both spoke of intelligence and understanding; the step to feeling is ours. Whoever holds that to feel just is to behave in that way rejects the possibility, and for them passing is a proof. The study keeps that as an alternative hypothesis and does not refute it.

Turing saw the first half himself: «May not machines carry out something which ought to be described as thinking but which is very different from what a man does?» And he did not offer his test for consciousness: «I do not wish to give the impression that I think there is no mystery about consciousness. […] But I do not think these mysteries necessarily need to be solved before we can answer the question with which we are concerned in this paper.»

**What about other people?** Turing replied to his critics that, if the only proof were to feel oneself thinking, nobody could be sure that anybody else thinks either, and that instead of arguing about it «it is usual to have the polite convention that everyone thinks». He was right about the standard: if conversation is no proof in a machine, it is none in a person. But it does not follow that we are as much in the dark about people. With them there are other signs, and the test is only one.

## 3. Is it at least a clue?

A proof settles the matter. A clue only raises the share of those who feel among those who show it.

**Model.** [ProofAndClue.lean](../lean/Estudio_v63/ProofAndClue.lean) counts, in a group, who feels and who passes. As in v0.18, who feels is supposed to be known by other means.

**Result** (`cuando_es_indicio`).

- **Both results count, or neither does.** In one group, passing counts in favour exactly when failing counts against. Nobody can hold that passing is a clue and that failing, in the same group, means nothing.
- **Where everybody fails, or everybody passes, the test says nothing.** This is why failing says nothing about a baby or a dog: among those who cannot speak, all fail, whether they feel or not. The group matters: in one that also had adults who talk and stones, failing would count a little against the baby, and its other signs would outweigh it.
- **People and machines together.** Take people, who all feel, some of whom pass. Add machines that learned to talk by imitation, so that passing has nothing to do with whether they feel. Within each group the test says nothing. Put together, passing counts in favour exactly when people pass more often than the machines that do not feel. It counts against exactly when they pass less often.

| Pass, out of ten | People | Machines that do not feel | Passing counts |
|---|---|---|---|
| Machines imitate badly | 9 | 2 | in favour |
| Machines imitate as well as people talk | 8 | 8 | nothing |
| Machines imitate better than people talk | 6 | 8 | against |

**Reading.** The third result is the main one of the release. The test seems to say something about feeling because it helps to guess who is a person, and we already believe that people feel. All its strength comes from the origin of the being. Once we know that it is a machine that learned by imitation, the conversation adds nothing. So the test wears out: the better the imitation, the less it says in favour.

This is no longer imaginary. In the experiment of Cameron Jones and Benjamin Bergen (2025), with conversations of five minutes, the program GPT-4.5, told to play a character, was taken for the person 73 % of the time, and so the real person 27 %. There, being taken for the person was a clue of being the machine. With ELIZA, a program from the 1960s, it was the other way round: 23 % against 77 %. The experiment speaks of who seems human, not of who feels.

**What would make it a clue.** A being that talks of what it feels without having learned it from those who feel. Susan Schneider and Edwin Turner proposed a test of that kind: to keep the machine away from what people say about consciousness, and see whether it arrives at those ideas by itself. David Udell and Eric Schwitzgebel find it promising but flawed. In the model, speech that was not imitated does count (section 4). Whether a real case exists is an open question of fact. Nor is there another test that settles the matter. Tim Bayne and twelve other authors reviewed those proposed for people, animals and machines: «most are of limited use, and currently we have no C-tests for many of the populations in which they are most urgently needed».

## 4. Does it change the care that is owed?

**Model.** [TestAndCare.lean](../lean/Estudio_v63/TestAndCare.lean) uses the levels of v0.55 without changes: ruled out, mild doubt, intermediate precaution, high precaution. Passing is read as showing the sign of speech.

**Result** (`el_test_y_el_cuidado`).

- **With imitated speech, passing or failing leaves the level where it was,** whatever the other signs are.
- **Failing takes nothing away from the other signs.** The dog and the octopus have the highest level without saying a word.
- **Speech that was not imitated counts.** By itself it is enough for the intermediate level, and it never lowers it.
- **Today's conversational AI stays in mild doubt, whether it passes or fails.**

**Reading.** The caution owed to a machine does not come from its having passed. It comes from our not being able to rule out that it feels, and that was so before the test. Mild doubt asks for little: not to deceive people about what the machine feels, and to keep watching. Passing so well that people take it for a person makes the first duty weigh more, but it is a duty towards people.

## 5. Enumerations

`python3 versiones/pruebas_v63.py` rewrites the model from the prose and checks, case by case:

- 12,432 models of up to four worlds: passing and failing prove, or not, in the four combinations, and in the 1,104 symmetric ones neither proves anything;
- 2,401 groups: in the 2,146 where the test moves the share, passing and failing move it in opposite directions;
- 6,120 mixtures of people and imitators: passing counts in favour in 2,092, against in 2,092, and says nothing in 1,936, always as the comparison of the two rates says; without the premise that passing has nothing to do with feeling among the machines, that comparison fails in 9,198 other mixtures;
- 512 profiles of signs: imitated speech never changes the level, and speech of one's own raises it in 378;
- the seven rows of the table in section 2.

## 6. What changes in the study

- **The Turing test has a place:** it is a sign of speech, and it counts only if it was not imitated.
- **The test of v0.18 for clues gets a consequence for mixed groups:** a sign that says nothing about people, and nothing about machines, may seem to say something when they are judged together.
- **Nothing is withdrawn.** v0.18 and v0.55 are used as they are, and N1–N5 do not change.

## 7. New assumptions

The register from [v0.9](estudio_v09.md#7-registro-de-supuestos) and its additions remain in effect. These rows are added.

| Assumption | Class | When dropped or varied |
|---|---|---|
| Something could pass the test without feeling | Descriptive assumption, not proved | Without it, passing is a proof; whoever equates feeling with behaving in that way drops it |
| A baby and a dog feel, and would fail | Descriptive assumption, firm in v0.18 | Without any being that feels and fails, failing would be a proof of absence |
| In a machine that learned by imitation, passing has nothing to do with feeling | Descriptive assumption, from v0.18 | If those that feel passed more often, passing would count in favour among machines too |
| All the people in the mixture feel | Simplification | If the test also told apart people who feel from people who do not, it would say something within that group |
| Passing the test is showing the sign of speech | Representation choice | If it also counted as flexible conduct, the imitation filter of v0.55 would apply to it in the same way |

## 8. What remains open

- Whether a machine can talk of what it feels without having learned it from those who feel, and how to check it.
- Which signs, other than speech, could be trusted in a machine ([v0.55](study_v55.md)).
- Whether to feel is more than to behave in a certain way. The study supposes that the question makes sense, and does not answer it.

## 9. Balance

The comparison between the test and consciousness is reasonable as a warning, not as a measure. It reminds us that nobody sees another's experience, in a machine or in a person. But it looks at the sign that is easiest to copy, and the one that babies and animals lack.

## Sources

Read on 2026-12-16. «Entry» means that the encyclopedia entry was read and not the original work.

- Turing, A. M. (1950). «Computing Machinery and Intelligence». *Mind* 59 (236): 433–460. Read in the [copy of the University of Maryland, Baltimore County](https://courses.cs.umbc.edu/471/papers/turing.pdf).
- Jones, C. R., and Bergen, B. K. (2025). «Large Language Models Pass the Turing Test». arXiv:2503.23674. [Text](https://arxiv.org/abs/2503.23674)
- Schneider, S., and Turner, E. (2017). «Is Anyone Home? A Way to Find Out If AI Has Become Self-Aware». *Scientific American*, 19 July. [Text](https://www.scientificamerican.com/blog/observations/is-anyone-home-a-way-to-find-out-if-ai-has-become-self-aware/)
- Udell, D. B., and Schwitzgebel, E. (2021). «Susan Schneider's Proposed Tests for AI Consciousness: Promising but Flawed». *Journal of Consciousness Studies* 28 (5–6): 121–144. Introduction and abstract read in the [authors' version](https://faculty.ucr.edu/~eschwitz/SchwitzPapers/SchneiderCrit-200828.pdf).
- Bayne, T., et al. (2024). «Tests for consciousness in humans and beyond». *Trends in Cognitive Sciences* 28 (5): 454–466. Abstract, read in [Complexity Digest](https://comdig.unam.mx/2024/03/14/tests-for-consciousness-in-humans-and-beyond).
- Block, N. (1981). «Psychologism and Behaviorism». *Philosophical Review* 90 (1): 5–43; and Searle, J. R. (1980). «Minds, Brains, and Programs». *Behavioral and Brain Sciences* 3 (3): 417–457. Both via Oppy, G., and Dowe, D. (2021 [2003]). «The Turing Test». *Stanford Encyclopedia of Philosophy*, §§ 4 and 6. [Entry](https://plato.stanford.edu/entries/turing-test/)
