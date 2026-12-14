# Study v0.56 · Original Private Property over Natural Resources: Unilateral Exclusion, Provisos, Added Value, and Fair Institutional Pluralism

To what extent is an original private property right over natural resources legitimate? **Without modifying any prior theorem—instead crossing the logic of authority and compossibility ([v0.33](estudio_v33.md), [v0.34](estudio_v34.md)), collective interdependence ([v0.43](estudio_v43.md), [v0.50](estudio_v50.md)), economic calculation ([v0.44](estudio_v44.md)), and oversight reciprocity ([v0.40](estudio_v40.md), [v0.46](estudio_v46.md))—four verified modules separate absolute unilateral appropriation from bounded legitimate claims. First, unconditional unilateral exclusion over a finite natural site is not jointly realizable (`¬ Composible`), confers no unilateral permission to force others out under `NoForzarSinDeber`, cannot turn first arrival into a perpetual override over latecomers' vital needs, and cannot launder an unjust initial seizure through `n` clean subsequent transfers. Second, Locke's sufficiency proviso holds under abundance yet inevitably saturates on any finite stock `S` after `S / q` extractions, baseline comparisons depend sensitively on whether full ownership is tested against a no-rules baseline or cooperative alternatives, luxury hoarding at a vital resource collapses subsistence while vital priority sustains everyone, and uncoordinated private extractions trigger cumulative collapse. Third, separating raw natural value (`vNat`) from labor-added value (`vTrab`) proves that a bounded charge on raw scarcity (`tNat ≤ vNat`) leaves marginal work incentives strictly invariant and preserves price calculation, whereas taxing or confiscating added value—or letting an unaccountable, opaque assessor overcharge beyond raw value—destroys productive incentives and reopens collusion. Fourth, four independent requirements (`esRegimenLegitimo`) are satisfied equally by three distinct valid institutional forms—bounded private ownership, private use with natural-resource rent, and local common management—and integrate without contradiction into the four legal filters ([v0.46](estudio_v46.md)) and the three-zone map ([v0.42](estudio_v42.md)).** [Lean proofs](../lean/Estudio_v56.lean)

The [v0.55](study_v55.md) release is preserved intact.

## 1. The problem

Classical liberal and libertarian theories often treat original private property over land, water, minerals, and natural sinks as a direct extension of self-ownership and personal labor (Locke 1689; Nozick 1974). Yet claiming an unproduced natural resource as exclusive private property differs structurally from owning one's own body or a self-made tool:

1. **Unilateral obligation on non-consenters:** asserting exclusive title over part of the Earth imposes a duty on every other person—including future generations—to stay out, enforceable by coercion, without their prior agreement (Kant 1797; Waldron 2023).
2. **Scarcity and provisos:** rules designed for abundant frontiers fail when finite stocks saturate, when a monopolized vital resource leaves latecomers without exit or subsistence, or when aggregated private extractions cross ecological thresholds ([v0.43](estudio_v43.md), [v0.50](estudio_v50.md)).
3. **Conflating created value with unproduced nature:** mixing labor with raw land creates improvements (`vTrab`), not the underlying physical location or mineral deposit (`vNat`), raising the question of whether justice selects a single rigid property design or admits several legitimate institutions once vital baselines, shared limits, and added value are respected (George 1879; Ostrom 1990; Vallentyne and van der Vossen 2023).

## 2. Unilateral exclusion, first arrival, and historical chains

**Model.** [UnilateralExclusionAndFirstArrival.lean](../lean/Estudio_v56/UnilateralExclusionAndFirstArrival.lean) models a finite natural site across three possible occupation worlds (`MundoSitio`: `nadie`, `soloA`, `soloB`), formalizes unconditional unilateral exclusion (`tituloExclusivoUnilateral`), evaluates first-arrival precedence (`precedeLlegada` via `Estudio34.porMenor`), and defines clean historical provenance chains (`esTituloHistoricoLimpio`) across `n` transfers.

**Result.**

- **Incompossibility of unilateral exclusion (`Estudio_v34`):** `tituloExclusivoUnilateral` triggers an interpersonal clash across possible worlds (`EnfrentadosMundo cumpleSitio tituloExclusivoUnilateral`), so no jointly realizable (`Composible`) morality can grant automatic authority to unconditional unilateral exclusion.
- **No unilateral permission to force (`Estudio_v34`):** under `Estudio34.NoForzarSinDeber`, neither a duty-free starting state (`moralVacia`) nor clashing titles without valid precedence authorize anyone to force others off a natural resource.
- **Limits of first arrival:** `precedeLlegada` satisfies formal anonymity under person permutations and asymmetry, yet abstains on simultaneous arrival (`llegada a = llegada b`) and—for any `t1 < t2` and `n1 < n2`—can grant strict priority to an early arrival with smaller vital need over a later arrival with greater vital need.
- **Historical provenance chains:** for any finite chain length `n : Nat`, clean subsequent transfers never cleanse an illegitimate origin (`¬ esTituloHistoricoLimpio false (fun _ => true) n`), while a single theft or seizure at any intermediate step `k < n` invalidates the entire chain (`¬ esTituloHistoricoLimpio true (fun i => decide (i ≠ k)) n`).

[Unilateral exclusion and first arrival](../lean/Estudio_v56/UnilateralExclusionAndFirstArrival.lean)

**Reading.** As Hume (1739–1740) and Kant (1797) already saw from opposite traditions, unilateral first occupation is a factual event, not a self-standing moral title binding everyone else forever. Even when clean first possession serves as a neutral tie-breaker under abundance, it cannot override urgent vital needs under scarcity or launder historical dispossession merely because subsequent sales followed voluntary rules (Nozick 1974 via Mack 2026).

## 3. Provisos, baselines, vital monopoly, and cumulative collapse

**Model.** [ProvisosAndScarcity.lean](../lean/Estudio_v56/ProvisosAndScarcity.lean) tests Locke's sufficiency proviso (`cumpleLocke stock tomado necesario`), baseline sensitivity (`pasaReferencia lineaBase resultado`), vital monopoly at a shared source (`Estudio_v50`), and cumulative ecological collapse (`Estudio_v43`).

**Result.**

- **Abundance vs. finite-stock saturation:** whenever `n * q + q ≤ S`, Locke's proviso passes (`cumpleLocke = true`) without collapse (`colapsa = false`); yet for every finite stock `S` and need `q ≥ 1`, after `(S / q) * q ≤ S` units are claimed, the next claim fails Locke's proviso (`cumpleLocke = false`) and triggers overshoot (`colapsa S ((S / q) * q + q) = true`).
- **Baseline sensitivity (Nozick / Steiner):** whenever `bSin ≤ bPlena < bComp`, testing full private appropriation against an unregulated state-of-nature baseline (`bSin`) passes (`true`), whereas testing against cooperative or compensated alternatives (`bComp`) rejects it (`false`).
- **Water-hole / vital monopoly limit (`Estudio_v50`):** whenever `nA + nB ≤ S < nA + lujo + nB`, luxury hoarding (`nA + lujo`) leaves the second person without subsistence (`cumpleLocke = false`) and collapses the resource, whereas vital priority (`(nA, nB)`) covers everyone without collapse (`Estudio50.cuotas_desiguales_y_regeneracion`).
- **Cumulative collapse (`Estudio_v43`):** for every threshold `u ≥ 1`, individual extractions of size `1` appear harmless alone (`colapsa u 1 = false`), yet `u + 1` independent claims collapse the shared system (`colapsa u (u + 1) = true`), requiring joint sustainable limits (`n * q ≤ u`).

[Provisos and scarcity](../lean/Estudio_v56/ProvisosAndScarcity.lean)

**Reading.** Locke's "enough and as good" clause is genuine under open frontiers and automatically breaks under full scarcity (Waldron 2023). Weakening it to "no worse off than living without stable rules" sets an artificially low bar: proving that stable exclusive rules outperform chaos does not prove that uncompensated absolute appropriation outperforms rules that protect both stable possession and equal resource access (Steiner 1994; Vallentyne and van der Vossen 2023).

## 4. Added value, raw scarcity rent, and assessor accountability

**Model.** [AddedValueVsRawResource.lean](../lean/Estudio_v56/AddedValueVsRawResource.lean) models improvements on a resource with raw value `vNat`, added labor value `vTrab`, effort cost `cEsf`, natural-rent charge `tNat`, and charge on improvements `tTrab` using subtraction-free comparisons (`mejoraConviene`, `proyectoViable`), linking economic calculation (`Estudio_v44`) with assessor accountability (`Estudio_v40`, `Estudio_v46`).

**Result.**

- **Incentive invariance of pure natural rent vs. taxing improvements:** `mejoraConviene vNat vTrab cEsf tNat tTrab` holds if and only if `cEsf + tTrab < vTrab`—strictly independent of both `vNat` and `tNat`. With `tTrab = 0` and `cEsf < vTrab`, every natural rent `tNat ≤ vNat` preserves marginal incentives and project viability, whereas confiscating `vTrab` (`tTrab = vTrab`) kills improvement incentives.
- **Compensating the excluded while keeping price signals (`Estudio_v44`):** every positive bounded natural charge (`0 < tNat ≤ vNat`) generates strict compensation (`0 < tNat`) while preserving productive improvement incentives and the scarcity-saving advantage of price signals over blind fixed plans (`Estudio44.ventaja_del_calculo_con_precios`).
- **Countermodel 1 — Over-assessment onto added value:** if valuation overcharges by `exceso` (`tCobrado = vNat + exceso` with `vTrab ≤ cEsf + exceso`), total project viability collapses (`¬ proyectoViable`).
- **Countermodel 2 — Unaccountable or opaque assessor (`Estudio_v40`, `Estudio_v46`):** whenever the assessor sits as judge in their own cause (`regimenAsimetrico`), rules exceed civic audit capacity (`K < L`), or recall is missing, abusing or colluding `(corrupto, corrupto)` strictly pays or remains a Nash equilibrium.
- **Restoring honest valuation:** under effective transparency (`L ≤ K`) paired with citizen recall, `(honesto, honesto)` returns as the unique Nash equilibrium.

[Added value vs. raw resource](../lean/Estudio_v56/AddedValueVsRawResource.lean)

**Reading.** Separating created value from raw natural scarcity captures the analytical core of Henry George's distinction (1879) without ignoring institutional risk: charging only for exclusive use of the unproduced resource does not penalize work or market pricing, yet entrusting valuation to an opaque or unaccountable bureaucracy invites the very abuse and capture warned against in [v0.40](estudio_v40.md) and [v0.54](estudio_v54.md).

## 5. Legitimate regimes, valid institutional pluralism, and the three-zone map

**Model.** [PropertyRegimesAndThreeZones.lean](../lean/Estudio_v56/PropertyRegimesAndThreeZones.lean) defines four legitimacy requirements (`RegimenPropiedadNatural`: `protegeValorAnadido`, `garantizaSubsistencia`, `respetaTechoEcologico`, `compensaOAcuerdaExclusion`), tests three distinct institutional designs (`FormaInstitucional`: `propiedadAcotada`, `usoPrivadoConRentaNatural`, `gestionComunLocal`), checks the four legal filters of [v0.46](estudio_v46.md), and embeds resource governance in the three-zone map (`Estudio_v42`).

**Result.**

- **Characterization and strict independence:** `esRegimenLegitimo r = true` holds if and only if all four conditions hold simultaneously; `marcoLegitimoRecursos` satisfies all four while `falloConfiscacionTrabajo`, `falloAcaparamientoVital`, `falloColapsoComun`, and `falloExclusionGratuita` fail exactly one condition each.
- **Valid institutional pluralism:** all three distinct institutional forms (`disenoPropiedadAcotada`, `disenoRentaNatural`, `disenoComunalLocal`) pass `esRegimenLegitimo = true` with pairwise distinct structures.
- **Four legal filters (`Estudio_v46`):** a minimal rule guaranteeing vital access, sustainable caps, and clear accounts (`reglaMinimaRecursos`) passes all four filters (`esLeyJustificada = true`), while heavy opaque licensing and valuation bureaucracy (`burocraciaOpacaRecursos`) fails clarity and small-actor access (`esLeySobrante = true`).
- **Three-zone map (`Estudio_v42`):**
  - *Objective zone:* transparency, citizen recall, and the veto against harming third parties (`¬ AdmisibleN3 ⟨100, 1⟩`) hold in every valid society `Estudio42.CumpleMarco`.
  - *Overlap zone (reasonable pluralism):* for any intermediate natural-rent share `u1 ≤ p < u2`, `sociedadBase` and `sociedadAlternativa` remain equally valid while adopting opposite thresholds (`apruebaCuotaRentaNatural u1 p = true` vs. `false`), alongside choosing among bounded property, natural-resource rent, or local commons.
  - *Subjective zone:* freely dedicating one's own legitimate labor fruits in private life without harming third parties (`Estudio42.opcionPrivada`) stays in personal freedom.

[Property regimes and three zones](../lean/Estudio_v56/PropertyRegimesAndThreeZones.lean)

**Reading.** Logic refutes absolute unilateral appropriation of raw nature, yet does not dictate a single monopoly blueprint to replace it. Depending on whether a resource is a divisible plot, a scarce urban site, or an interdependent pasture or fishery (Ostrom 1990), bounded private property, private possession with natural-resource rent, and locally governed commons all fit within the healthy plural band of an open society.

## 6. Enumerations

`pruebas_v56.py` checks all four models exhaustively using only the Python standard library. [Enumerations](pruebas_v56.py)

- **Unilateral exclusion & arrival.** Checked `0/3` compossible worlds for unilateral exclusion on `MundoSitio`, `3,456` arrival-anonymity permutation checks, `288` tie abstentions, `36` latecomer vital-need inversions, and `126` historical provenance chains (`63` tainted-origin rejections, `57` transfer-theft breaks, `6` clean chains).
- **Provisos & scarcity.** Checked `170` Locke-abundant cases, `72` finite-stock saturation boundaries, `120` Nozick baseline-sensitivity triples, `321` vital-monopoly over-exclusion cases, and `10` cumulative ecological collapse thresholds.
- **Added value & assessor.** Checked `3,750` marginal-incentive invariance evaluations, `225` viable positive raw-rent projects, `350` over-assessment failure witnesses, `42` economic-calculation comparisons, and `4/4` assessor accountability/collusion equilibrium profiles.
- **Property regimes & three zones.** Verified `1/16` valid natural property regime with `4/4` isolated failures, `3/3` distinct valid institutional designs, `2/2` legal-filter checks, and `56` threshold pluralism cases (`u1 ≤ p < u2`) in the overlap zone.

## 7. What changes in the study

**Explicit boundary on original private property over natural resources without altering `v0.4`–`v0.55`:**

- **Objective zone:** proves why unconditional unilateral exclusion over finite resources fails compossibility and `NoForzarSinDeber`, why first arrival and clean transfers neither defeat vital needs nor cleanse unjust origins, why Locke's proviso saturates in finite stocks and baseline tests depend on the chosen comparison, why taxing raw resource value preserves improvement incentives while over-assessment or improvement confiscation destroys them, why opaque/unaccountable assessors trigger collusion, and the strict independence of the four legitimacy conditions ([v0.34](estudio_v34.md), [v0.40](estudio_v40.md), [v0.42](estudio_v42.md), [v0.43](estudio_v43.md), [v0.44](estudio_v44.md), [v0.46](estudio_v46.md), [v0.50](estudio_v50.md)).
- **Overlap zone:** selecting among bounded private property, private use with natural-resource rent, and local common governance, as well as setting concrete rent shares or compensation mechanisms (`apruebaCuotaRentaNatural`), belongs to reasonable pluralism ([v0.42](estudio_v42.md)).
- **Subjective zone:** deciding how to use one's own legitimate labor fruits and private property without harming third parties belongs to personal freedom.

**What remains open.** It remains open how societies should audit and price raw natural resource value without regulatory capture or administrative bloat when market prices blend location and improvements, how to resolve historical land injustices when original victims and perpetrators are no longer alive without triggering endless instability, and how to coordinate cross-border global commons rents and ceilings without creating an unaccountable world authority.

## 8. New assumptions

The register from [v0.9](estudio_v09.md#7-registro-de-supuestos) and the additions from v0.10 to [v0.55](study_v55.md#8-new-assumptions) remain in effect. These rows are added.

| Assumption | Class | Origin | When dropped or varied |
|---|---|---|---|
| Finite occupation worlds (`MundoSitio`), `NoForzarSinDeber` bridge, first arrival (`precedeLlegada`), and provenance chains (`esTituloHistoricoLimpio`) | Compossibility, bridge premise, and chain representation (Hume 1739–1740; Kant 1797; v0.34) | [v0.56](../lean/Estudio_v56/UnilateralExclusionAndFirstArrival.lean) | Without `Composible`, clashing unilateral claims are not ruled out; without `NoForzarSinDeber`, non-duty fails to block physical coercion; ignoring origin leaves unjust seizures intact. [`exclusion_unilateral_y_llegada`](../lean/Estudio_v56/UnilateralExclusionAndFirstArrival.lean) |
| Finite-stock saturation (`cumpleLocke`), baseline choice (`pasaReferencia`), vital priority (`Estudio_v50`), and cumulative caps (`Estudio_v43`) | Scarcity and proviso parameterization (Locke 1689; Nozick 1974; Shue 2014; v0.43, v0.50) | [v0.56](../lean/Estudio_v56/ProvisosAndScarcity.lean) | Assuming unlimited supply or comparing only against chaos (`bSin`) masks scarcity exclusion; dropping joint limits collapses shared resources. [`provisos_escasez_y_subsistencia`](../lean/Estudio_v56/ProvisosAndScarcity.lean) |
| Value split between raw scarcity (`vNat`) and labor improvement (`vTrab`), price calculation (`Estudio_v44`), and assessor accountability (`Estudio_v40`, `Estudio_v46`) | Economic decomposition and institutional incentive model (George 1879; v0.40, v0.44, v0.46) | [v0.56](../lean/Estudio_v56/AddedValueVsRawResource.lean) | Conflating `vNat` and `vTrab` justifies either free exclusion or labor confiscation; over-assessment kills viable projects; dropping audit or recall reopens assessor collusion. [`valor_anadido_renta_y_valuador`](../lean/Estudio_v56/AddedValueVsRawResource.lean) |
| Four legitimacy requirements (`RegimenPropiedadNatural`), three valid institutional forms (`FormaInstitucional`), legal filters (`Estudio_v46`), and plural share threshold (`apruebaCuotaRentaNatural`) | Institutional pluralism and three-zone embedding (Ostrom 1990; Vallentyne & van der Vossen 2023; v0.42, v0.46) | [v0.56](../lean/Estudio_v56/PropertyRegimesAndThreeZones.lean) | Dropping any of the four conditions breaks legitimacy; heavy assessment rules fail `Estudio_v46`; varying `umbral` yields legitimate plural divergence. [`regimenes_propiedad_y_tres_zonas`](../lean/Estudio_v56/PropertyRegimesAndThreeZones.lean) |

## 9. Interlocutors

| Study result | Interlocutor | Relation |
|---|---|---|
| Unilateral obligation on non-consenters and incompossibility (v0.56) | Kant (1797); Waldron (2023 [2004]); v0.34 | Formalizes why unilateral occupation cannot impose enforceable duties on everyone else without a shared valid norm or joint realizability. |
| First arrival and historical provenance chains (v0.56) | Hume (1739–1740); Nozick (1974) via Mack (2026 [2014]) | Shows first possession works only as an anonymous tie-breaker under abundance and proves clean transfers cannot wash away an unjust origin. |
| Locke's proviso saturation and baseline sensitivity (v0.56) | Locke (1689, ch. V); Steiner (1994) via Wenar (2025); Shue (2014); v0.43, v0.50 | Proves finite stocks saturate Locke's proviso, exposes sensitivity to choosing a no-rules baseline, and links vital subsistence priority to commons limits. |
| Raw resource rent vs. added value and assessor risk (v0.56) | George (1879); Vallentyne & van der Vossen (2023); v0.40, v0.44, v0.46 | Proves pure natural-rent charges leave improvement incentives invariant and preserve price signals while exposing over-assessment and assessor collusion without oversight. |
| Institutional pluralism across bounded private, rent-compensated, and commons regimes (v0.56) | Ostrom (1990, 2000); v0.42, v0.46 | Shows three distinct institutional designs meet the same legitimacy floor, leaving the choice among them and exact share thresholds in the overlap zone. |

## 10. Balance

Release v0.56 closes the question of how original private property over natural resources fits into the study's map. **Unilateral appropriation cannot establish absolute, perpetual, uncompensated dominion over unproduced nature, yet legitimate private claims over added value and bounded possession fit coherently within rules that guarantee vital subsistence, preserve shared ecological ceilings, compensate or share raw scarcity, and allow bounded property, natural-resource rent, and local commons to coexist under transparent, recallable institutions.**

## Sources

- George, H. (1879). *Progress and Poverty*. San Francisco: Wm. M. Hinton & Co.
- Hume, D. (1739–1740). *A Treatise of Human Nature*, Book III, Part II.
- Kant, I. (1797). *Die Metaphysik der Sitten*, Rechtslehre. Akademie-Ausgabe VI. [korpora.org](https://korpora.org/kant/aa06/203.html)
- Locke, J. (1689). *Second Treatise of Government*, ch. V ("Of Property"). [Project Gutenberg](https://www.gutenberg.org/ebooks/7370)
- Mack, E. (2026 [2014]). "Robert Nozick's Political Philosophy." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/nozick-political/)
- Nozick, R. (1974). *Anarchy, State, and Utopia*. New York: Basic Books. Cited via Mack (2026) and Wenar (2025).
- Ostrom, E. (1990). *Governing the Commons: The Evolution of Institutions for Collective Action*. Cambridge: Cambridge University Press.
- Shue, H. (2014 [1993]). *Climate Justice: Vulnerability and Protection*, ch. 2. Oxford University Press. Cited via Caney (2020), "Climate Justice," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/justice-climate/)
- Steiner, H. (1994). *An Essay on Rights*. Oxford: Blackwell. Cited via Wenar (2025), "Rights," *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/rights/)
- Vallentyne, P., and van der Vossen, B. (2023 [2002]). "Libertarianism." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/libertarianism/)
- Waldron, J. (2023 [2004]). "Property and Ownership." *Stanford Encyclopedia of Philosophy*. [Entry](https://plato.stanford.edu/entries/property/)
