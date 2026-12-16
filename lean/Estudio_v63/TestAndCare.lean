import Estudio_v55.SubstrateIndependentMarkers

/-!
# Study v0.63 · The test and the care that is owed

v0.55 grades care by the number of reliable signs. A sign that was copied, or made for show, does
not count. Passing the test is read here as showing the sign of speech.
-/

namespace Estudio63

open Estudio55

/-- The same being, with speech that is there or not, learned from those who feel or not. -/
def conHabla (p : PerfilPistas) (habla imitada : Bool) : PerfilPistas :=
  { p with habla := ⟨habla, imitada⟩ }

/-- (1) If the speech is imitated, passing or failing leaves the level of care where it was.
    (2) Failing never leaves anybody with less than their other signs give: without speech, a being
        with one other reliable sign keeps at least the intermediate level.
    (3) Speech that was not imitated does count: passing then never lowers the level, and by
        itself it is enough for the intermediate one.
    (4) Today's conversational AI stays in mild doubt whether it passes or fails; the same system
        with speech of its own would rise one level; the dog and the octopus have the highest
        level without saying a word. -/
theorem el_test_y_el_cuidado :
    (∀ (p : PerfilPistas) (pasa : Bool),
      nivelEvidencia (conHabla p pasa true) = nivelEvidencia (conHabla p false false)) ∧
    (∀ p : PerfilPistas, 0 < fuentesFiables (conHabla p false false) →
      2 ≤ rangoEvidencia (nivelEvidencia (conHabla p false false))) ∧
    (∀ p : PerfilPistas,
      rangoEvidencia (nivelEvidencia (conHabla p false false)) ≤
        rangoEvidencia (nivelEvidencia (conHabla p true false)) ∧
      (fuentesFiables (conHabla p false false) = 0 →
        nivelEvidencia (conHabla p true false) = .precaucionIntermedia)) ∧
    (∀ pasa : Bool, nivelEvidencia (conHabla iaActualPistas pasa true) = .dudaSuave) ∧
    nivelEvidencia (conHabla iaActualPistas true false) = .precaucionIntermedia ∧
    perroOPulpo.habla.presente = false ∧ nivelEvidencia perroOPulpo = .precaucionAlta := by
  have sube (p : PerfilPistas) : fuentesFiables (conHabla p true false) =
      fuentesFiables (conHabla p false false) + 1 := by
    simp [fuentesFiables, conHabla, esFiable]; omega
  refine ⟨fun p pasa => ?_, fun p h => ?_, fun p => ⟨?_, fun h => ?_⟩, by decide, by decide,
    by decide, by decide⟩
  · cases pasa <;> simp [nivelEvidencia, fuentesFiables, conHabla, esFiable]
  · unfold nivelEvidencia
    split
    · omega
    · decide
    · decide
  · unfold nivelEvidencia
    rw [sube]
    rcases fuentesFiables (conHabla p false false) with _ | _ | n
    · cases (conHabla p false false).complejidadMinima <;> simp [rangoEvidencia]
    · simp [rangoEvidencia]
    · simp [rangoEvidencia]
  · simp [nivelEvidencia, sube, h]

end Estudio63
