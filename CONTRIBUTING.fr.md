# Contribuer · Éthique vérifiable

[English](CONTRIBUTING.md) · [Español](CONTRIBUTING.es.md) · [Català](CONTRIBUTING.ca.md) · [中文](CONTRIBUTING.zh.md) · **Français** · [Deutsch](CONTRIBUTING.de.md) · [日本語](CONTRIBUTING.ja.md)

Ce dépôt est une étude philosophique ouverte vérifiée par machine : chaque prémisse est exposée, et les conclusions sont vérifiées avec Lean 4 et des modèles finis en Python. La collaboration est ouverte à tous. Ce document définit le processus que suivent les collaborateurs ; le mainteneur ([ooMike1](https://github.com/ooMike1)) examine chaque modification avant qu'elle n'atteigne `main`.

## Contributions bienvenues

1. **Objections et contre-modèles.** Une critique concrète qui désigne la prémisse exacte qu'elle rejette et, si possible, exhibe un contre-modèle qui satisfait les prémisses retenues et infirme la conclusion.
2. **Nouvelles études.** Propositions de nouvelles versions. Ouvrez d'abord une issue de proposition ; les prémisses sont discutées avant toute formalisation.
3. **Corrections.** Coquilles, liens cassés, erreurs de citation, erreurs de compilation et corrections de traduction. Celles-ci peuvent aller directement en pull request.
4. **Traductions.** Les sept langues des fichiers [README](README.fr.md), [SYNTHESIS](SYNTHESIS.fr.md) et [STATE](STATE.fr.md). Le nouveau contenu d'étude est d'abord écrit en anglais ; les traductions suivent. Le [README](README.md) existe aussi en portugais, russe, hindi, indonésien, arabe, swahili, haoussa et amharique, et la page sur [l'éthique et la religion](RELIGION.fr.md) dans les quinze langues ; les relectures de locuteurs natifs sont particulièrement bienvenues.
5. **Outillage et vérification.** Scripts, CI, modèles finis, et tout ce qui facilite l'exécution des vérifications.

## Règles de fond

La méthode de l'étude est aussi la méthode de la collaboration :

- **Classer chaque énoncé** : définition, hypothèse descriptive, prémisse normative, théorème, contre-modèle, vérification finie, conjecture ouverte. Distinguer les résultats définitionnels des résultats substantiels.
- **Soumettre les affirmations à des tests et des contre-modèles** plutôt que de forcer des preuves à tout prix : découvrir sous quelles conditions une affirmation tient et où elle échoue.
- **Un contre-modèle doit satisfaire les prémisses retenues et infirmer la conclusion.** Indiquer quelles prémisses il conserve et lesquelles il abandonne.
- **Chercher les prémisses redondantes** en les abandonnant et en construisant des contre-modèles. Ne pas changer silencieusement le sens des termes.
- **N1–N5 sont des propositions normatives explicites, non des vérités démontrées.** Les changements philosophiques substantiels sont d'abord discutés avec le mainteneur ; lorsqu'on ne peut trancher entre deux lectures, les deux sont conservées comme hypothèses alternatives.
- **Critiquer les idées, non les personnes.** Style académique simple et phrases courtes.

## Avant de commencer

- Lisez le [README](README.fr.md), la [SYNTHESIS](SYNTHESIS.fr.md) et l'[historique des versions](versiones/README.md), avec la dernière version et son audit.
- Ouvrez d'abord une issue pour toute modification substantielle : une objection, un contre-modèle, une nouvelle étude. Les petites corrections peuvent aller directement en pull request.
- Un sujet par branche et par pull request.

## Environnement et vérification

- **Lean :** 4.19.0 via [elan](https://lean-lang.org/install/manual/), épinglé dans [`lean-toolchain`](lean-toolchain) ; Mathlib est épinglé dans `lake-manifest.json`. N'importer que le nécessaire.
- **Python :** bibliothèque standard uniquement. Les énumérations exhaustives sont des vérifications indépendantes ; elles ne remplacent pas le compilateur.
- **Vérifications obligatoires.** Une contribution est prête lorsque `lake build` se termine sans erreur, que chaque fichier racine passe `lake env lean lean/Estudio_vX.lean`, que tous les `python3 versiones/pruebas_v*.py` sortent avec le code 0 et que [`./verificar.sh`](verificar.sh) passe.
- **Journaux.** Les journaux de vérification notent les commandes réellement exécutées, les versions des outils et les codes de sortie. Ne jamais inventer de chiffres ni d'exécutions.

## Règles strictes du contenu formel

- Interdit : `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `unsafe`, et les redéfinitions qui trivialisent une conclusion.
- Séparer les axiomes logiques standard (`propext`, `Classical.choice`, `Quot.sound`) des prémisses philosophiques.
- Chaque nouveau théorème porte `#print axioms` dans le fichier racine.
- Les citations littérales sont confrontées à la source originale.

## Comment arrive une contribution

1. **Petites corrections** (coquilles, liens, traductions de texte existant) : ouvrez directement une pull request.
2. **Objections, contre-modèles, vérifications finies :** ouvrez une issue avec le modèle ; si l'objection est acceptée, envoyez une pull request avec la preuve Lean ou la vérification Python.
3. **Nouvelles études et versions :** ouvrez une issue de proposition ; discutez des prémisses et des résultats attendus ; puis suivez la liste de version.
4. Le mainteneur examine chaque modification avant qu'elle n'atteigne `main`.

## Liste de version (v0.59 et au-delà)

Chaque version reste séparée et préserve les précédentes. Une version contient :

- [ ] Des modules dans `lean/Estudio_vX/` et le fichier racine `lean/Estudio_vX.lean` avec `#print axioms` pour chaque nouveau théorème ; la bibliothèque est enregistrée dans [`lakefile.toml`](lakefile.toml) (`defaultTargets` et `[[lean_lib]]`).
- [ ] Dans `versiones/` : l'étude (`study_vX.md`, en anglais pour les nouvelles versions), l'audit (`audit_vX.md`), les vérifications Python (`pruebas_vX.py`) et le journal de vérification (`results_vX.txt`).
- [ ] [`versiones/README.md`](versiones/README.md) mis à jour, les sept README et les sept SYNTHESIS ; les sept STATE lorsque la version change la réponse sur l'État ; [`lean/Estudio.lean`](lean/Estudio.lean) lorsque la version ajoute des résultats principaux.
- [ ] L'audit inventorie les axiomes et contient le tableau « résultat et classe · prémisses ou choix de représentation · ce que montre l'abandon ou la variation d'une condition ».
- [ ] Prêt uniquement lorsque toutes les vérifications obligatoires ci-dessus passent.

Ne pas modifier les fichiers publiés, sauf corrections annoncées dans l'audit.

## Style d'écriture

- Style académique simple et phrases courtes. Chaque résultat est lié à son fichier Lean.
- L'anglais est la langue de base du dépôt et des nouveaux contenus ; les versions historiques v0.4–v0.54 restent conservées en espagnol.
- Conserver le contexte philosophique établi par l'étude (conscience, volonté, le bien, justice, N1–N5) ; voir le [README](README.fr.md).

## Licence

- Code (Lean, Python, scripts) : [Apache 2.0](LICENSE). Textes : [CC BY 4.0](LICENSE-CC-BY-4.0.txt).
- En contribuant, vous acceptez que votre contribution soit publiée sous les mêmes licences.

## Conduite

Soyez respectueux et présumez la bonne foi. Le désaccord est la méthode de ce dépôt : il est bienvenu lorsqu'il est concret — la prémisse exacte, le contre-modèle exact, la citation exacte.
