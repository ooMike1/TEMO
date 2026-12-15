# Contributing · Machine-Verified Ethics

**English** · [Español](CONTRIBUTING.es.md) · [Català](CONTRIBUTING.ca.md) · [中文](CONTRIBUTING.zh.md) · [Français](CONTRIBUTING.fr.md) · [Deutsch](CONTRIBUTING.de.md) · [日本語](CONTRIBUTING.ja.md)

This repository is an open philosophical study verified by machine: every premise is laid out, and the conclusions are checked with Lean 4 and finite Python models. Collaboration is welcome from anyone. This document defines the process that collaborators follow; the maintainer ([ooMike1](https://github.com/ooMike1)) reviews every change before it reaches `main`.

## What contributions are welcome

1. **Objections and countermodels.** Concrete criticism that points to the exact premise it rejects and, when possible, exhibits a countermodel that satisfies the retained premises and falsifies the conclusion.
2. **New studies.** Proposals for new releases. Open a proposal issue first; the premises are discussed before anything is formalized.
3. **Corrections.** Typos, broken links, citation errors, compile errors, and translation fixes. These may go straight to a pull request.
4. **Translations.** The seven languages of the [README](README.md), [SYNTHESIS](SYNTHESIS.md), and [STATE](STATE.md) files. New study content is written in English first; translations follow. The [README](README.md) and the page on [ethics and religion](RELIGION.md) are also in Portuguese, Russian, Hindi, Indonesian, Arabic, Swahili, Hausa, and Amharic, and the page on ethics and religion is in all fifteen languages; reviews by native speakers are especially welcome.
5. **Tooling and verification.** Scripts, CI, finite models, and anything that makes the checks easier to run.

## Ground rules

The method of the study is also the method of collaboration:

- **Classify every statement** as definition, descriptive assumption, normative premise, theorem, countermodel, finite check, or open conjecture. Distinguish definitional results from substantive ones.
- **Subject claims to tests and countermodels** rather than forcing proofs at any cost: find out under which conditions a claim holds and where it fails.
- **A countermodel must satisfy the retained premises and falsify the conclusion.** State which premises it keeps and which it drops.
- **Look for redundant premises** by dropping them and constructing countermodels. Do not change meanings silently.
- **N1–N5 are explicit normative proposals, not demonstrated truths.** Substantial philosophical changes are discussed with the maintainer first; when two readings cannot be settled, both are kept as alternative hypotheses.
- **Critique ideas, not people.** Plain academic register and short sentences.

## Before you start

- Read the [README](README.md), the [SYNTHESIS](SYNTHESIS.md), and the [release history](versiones/README.md), together with the latest release and its audit.
- Open an issue first for anything substantive: an objection, a countermodel, a new study. Small corrections may go straight to a pull request.
- One topic per branch and per pull request.

## Environment and verification

- **Lean:** 4.19.0 from [elan](https://lean-lang.org/install/manual/), pinned in [`lean-toolchain`](lean-toolchain); Mathlib is pinned in `lake-manifest.json`. Import only what is needed.
- **Python:** standard library only. Exhaustive enumerations are independent checks; they do not replace the compiler.
- **Gates.** A contribution is ready when `lake build` finishes without errors, every root file passes `lake env lean lean/Estudio_vX.lean`, all `python3 versiones/pruebas_v*.py` exit with code 0, and [`./verificar.sh`](verificar.sh) passes.
- **Logs.** Verification logs record the commands actually run, the tool versions, and the exit codes. Never fabricate numbers or runs.

## Hard rules for formal content

- Forbidden: `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `unsafe`, and redefinitions that trivialize a conclusion.
- Separate the standard logical axioms (`propext`, `Classical.choice`, `Quot.sound`) from the philosophical premises.
- Every new theorem carries `#print axioms` in the root file.
- Literal quotes are checked against the original source.

## How a contribution arrives

1. **Small corrections** (typos, links, translations of existing text): open a pull request directly.
2. **Objections, countermodels, finite checks:** open an issue with the template; if the objection is accepted, send a pull request with the Lean proof or the Python check.
3. **New studies and releases:** open a proposal issue; discuss the premises and the expected results; then follow the release checklist.
4. The maintainer reviews every change before it reaches `main`.

## Release checklist (v0.59 onward)

Each release stays separate and preserves earlier ones. A release contains:

- [ ] `lean/Estudio_vX/` modules and the root `lean/Estudio_vX.lean` with `#print axioms` for every new theorem; the library is registered in [`lakefile.toml`](lakefile.toml) (`defaultTargets` and `[[lean_lib]]`).
- [ ] In `versiones/`: the study (`study_vX.md`, in English for new releases), the audit (`audit_vX.md`), the Python checks (`pruebas_vX.py`), and the verification log (`results_vX.txt`).
- [ ] Updated [`versiones/README.md`](versiones/README.md), the seven READMEs, and the seven SYNTHESIS files; the seven STATE files when the release changes the answer about the State; [`lean/Estudio.lean`](lean/Estudio.lean) when the release adds main results.
- [ ] The audit inventories the axioms and contains the table "result and class · premises or representation choices · what dropping or varying a condition shows".
- [ ] Ready only when all the verification gates above pass.

Do not edit released files except for corrections announced in the audit.

## Writing style

- Plain academic register and short sentences. Each result links to its Lean file.
- English is the base language of the repository and of new content; the historical releases v0.4–v0.54 remain preserved in Spanish.
- Keep the philosophical context the study has established (consciousness, will, the good, justice, N1–N5); see the [README](README.md).

## License

- Code (Lean, Python, scripts): [Apache 2.0](LICENSE). Texts: [CC BY 4.0](LICENSE-CC-BY-4.0.txt).
- By contributing, you agree that your contribution is licensed under the same terms.

## Conduct

Be respectful and assume good faith. Disagreement is the method of this repository: it is welcome when it is concrete — the exact premise, the exact countermodel, the exact quotation.
