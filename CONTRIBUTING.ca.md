# Col·laborar · Ètica comprovable

[English](CONTRIBUTING.md) · [Español](CONTRIBUTING.es.md) · **Català** · [中文](CONTRIBUTING.zh.md) · [Français](CONTRIBUTING.fr.md) · [Deutsch](CONTRIBUTING.de.md) · [日本語](CONTRIBUTING.ja.md)

Aquest repositori és un estudi filosòfic obert comprovat per màquina: cada premissa queda a la vista i les conclusions es comproven amb Lean 4 i models finits en Python. La col·laboració està oberta a qualsevol persona. Aquest document defineix el procés que segueix qui col·labora; el mantenidor ([ooMike1](https://github.com/ooMike1)) revisa cada canvi abans que arribi a `main`.

## Quines col·laboracions s'accepten

1. **Objeccions i contraexemples.** Crítica concreta que assenyala la premissa exacta que rebutja i, quan és possible, aporta un contraexemple que compleix les premisses que es conserven i fa falsa la conclusió.
2. **Estudis nous.** Propostes de nous lliuraments. Obre primer una proposta en un issue; les premisses es discuteixen abans de formalitzar res.
3. **Correccions.** Errates, enllaços trencats, cites errònies, errors de compilació i correccions de traducció. Aquestes poden anar directament a una pull request.
4. **Traduccions.** Els set idiomes dels fitxers [README](README.ca.md), [SYNTHESIS](SYNTHESIS.ca.md) i [STATE](STATE.ca.md). El contingut nou de l'estudi s'escriu primer en anglès; les traduccions segueixen després. La [portada](README.md) també és en portuguès, rus, hindi, indonesi, àrab, suahili, haussa i amhàric, i la pàgina sobre [ètica i religió](RELIGION.ca.md), en els quinze idiomes; les revisions de parlants nadius són especialment benvingudes.
5. **Eines i verificació.** Scripts, CI, models finits i tot allò que faciliti executar les comprovacions.

## Regles de fons

El mètode de l'estudi és també el mètode de la col·laboració:

- **Classifica cada enunciat** com a definició, supòsit descriptiu, premissa normativa, teorema, contraexemple, comprovació finita o conjectura oberta. Distingeix els resultats definicionals dels substantius.
- **Somet les afirmacions a proves i contraexemples** en lloc de forçar demostracions a qualsevol preu: esbrina en quines condicions se sosté una afirmació i on falla.
- **Un contraexemple ha de complir les premisses que es conserven i fer falsa la conclusió.** Indica quines premisses conserva i quines abandona.
- **Cerca premisses redundants** abandonant-les i construint contraexemples. No canviïs significats en silenci.
- **N1–N5 són propostes normatives explícites, no veritats demostrades.** Els canvis filosòfics substancials es discuteixen primer amb el mantenidor; quan no es pot decidir entre dues lectures, es conserven totes dues com a hipòtesis alternatives.
- **Critica idees, no persones.** Registre acadèmic planer i frases curtes.

## Abans de començar

- Llegeix el [README](README.ca.md), la [SYNTHESIS](SYNTHESIS.ca.md) i l'[historial de lliuraments](versiones/README.md), juntament amb l'últim lliurament i la seva auditoria.
- Obre primer un issue per a qualsevol canvi substancial: una objeció, un contraexemple, un estudi nou. Les correccions menors poden anar directament a una pull request.
- Un tema per branca i per pull request.

## Entorn i verificació

- **Lean:** 4.19.0 des d'[elan](https://lean-lang.org/install/manual/), fixat en [`lean-toolchain`](lean-toolchain); Mathlib queda fixat en `lake-manifest.json`. Importa només el necessari.
- **Python:** només la biblioteca estàndard. Les enumeracions exhaustives són comprovacions independents; no substitueixen el compilador.
- **Comprovacions obligatòries.** Una col·laboració està llesta quan `lake build` acaba sense errors, cada fitxer arrel passa `lake env lean lean/Estudio_vX.lean`, tots els `python3 versiones/pruebas_v*.py` surten amb codi 0 i [`./verificar.sh`](verificar.sh) passa.
- **Registres.** Els registres de verificació anoten les ordres realment executades, les versions de les eines i els codis de sortida. No inventis mai xifres ni execucions.

## Regles estrictes del contingut formal

- Prohibit: `sorry`, `admit`, `axiom`, `native_decide`, `implemented_by`, `unsafe`, i redefinicions que trivialitzin una conclusió.
- Separa els axiomes lògics estàndard (`propext`, `Classical.choice`, `Quot.sound`) de les premisses filosòfiques.
- Cada teorema nou porta `#print axioms` al fitxer arrel.
- Les cites literals es comproven contra la font original.

## Com arriba una col·laboració

1. **Correccions menors** (errates, enllaços, traduccions de text existent): obre una pull request directament.
2. **Objeccions, contraexemples, comprovacions finites:** obre un issue amb la plantilla; si l'objecció s'accepta, envia una pull request amb la prova en Lean o la comprovació en Python.
3. **Estudis i lliuraments nous:** obre un issue de proposta; es discuteixen les premisses i els resultats esperats; després segueix la llista d'un lliurament.
4. El mantenidor revisa cada canvi abans que arribi a `main`.

## Llista d'un lliurament (v0.59 en endavant)

Cada lliurament queda separat i conserva els anteriors. Un lliurament conté:

- [ ] Mòduls a `lean/Estudio_vX/` i el fitxer arrel `lean/Estudio_vX.lean` amb `#print axioms` per a cada teorema nou; la biblioteca queda registrada a [`lakefile.toml`](lakefile.toml) (`defaultTargets` i `[[lean_lib]]`).
- [ ] A `versiones/`: l'estudi (`study_vX.md`, en anglès per als lliuraments nous), l'auditoria (`audit_vX.md`), les comprovacions en Python (`pruebas_vX.py`) i el registre de verificació (`results_vX.txt`).
- [ ] [`versiones/README.md`](versiones/README.md) actualitzat, els set README i els set SYNTHESIS; els set STATE quan el lliurament canvia la resposta sobre l'Estat; [`lean/Estudio.lean`](lean/Estudio.lean) quan el lliurament afegeix resultats principals.
- [ ] L'auditoria inventaria els axiomes i inclou la taula «resultat i classe · premisses o decisions de representació · què mostra abandonar o variar una condició».
- [ ] Llest només quan passen totes les comprovacions obligatòries de dalt.

No editis fitxers ja publicats excepte correccions anunciades a l'auditoria.

## Estilo d'escriptura

- Registre acadèmic planer i frases curtes. Cada resultat enllaça al seu fitxer Lean.
- L'anglès és la llengua base del repositori i dels continguts nous; els lliuraments històrics v0.4–v0.54 es conserven en castellà.
- Conserva el context filosòfic que l'estudi ha establert (consciència, voluntat, el bé, justícia, N1–N5); vegeu el [README](README.ca.md).

## Llicència

- Codi (Lean, Python, scripts): [Apache 2.0](LICENSE). Textos: [CC BY 4.0](LICENSE-CC-BY-4.0.txt).
- En col·laborar, acceptes que la teva col·laboració quedi llicenciada en els mateixos termes.

## Conducta

Sigues respectuós i dona per suposada la bona fe. El desacord és el mètode d'aquest repositori: s'agraeix quan és concret — la premissa exacta, el contraexemple exacte, la cita exacta.
