import Estudio_v10.Gravedad

-- Estudio v0.29 · Imponer la verdad.
-- La situación de una persona tiene dos niveles positivos: su autonomía y lo que sabe. La v0.10
-- probó, pensando en daños, que sin premisas que cambien una dimensión por otra sólo se sigue la
-- dominancia. Aquí sus premisas se leen para dos bienes: con lo mismo sabido, más autonomía es
-- mejor, y con la misma autonomía, saber más es mejor.

namespace Estudio29

open Estudio10

/-- Situaciones como pares (autonomía, saber). Callar deja (2, 1) e imponer la verdad, (1, 2).
Ofrecerla deja (2, 2) si se acepta y (2, 1), como callar, si se rechaza. «Mejor» es transitivo y
cumple las dos premisas. (1) Que imponer la verdad sea mejor que callar no se sigue en todos esos
regímenes, ni lo contrario. (2) Que ofrecerla y que se acepte sea mejor que callar y que
imponerla, sí. (3) Si el saber cuenta antes que la autonomía, imponer es mejor que callar; si la
autonomía cuenta antes, callar es mejor que imponer. -/
theorem imponer_la_verdad :
    (¬ ∀ mejor, Transitiva mejor → MasEsPeor mejor → MasGraveEsPeor mejor → mejor (1, 2) (2, 1)) ∧
    (¬ ∀ mejor, Transitiva mejor → MasEsPeor mejor → MasGraveEsPeor mejor → mejor (2, 1) (1, 2)) ∧
    (∀ mejor, Transitiva mejor → MasEsPeor mejor → MasGraveEsPeor mejor →
      mejor (2, 2) (2, 1) ∧ mejor (2, 2) (1, 2)) ∧
    (∃ mejor, Transitiva mejor ∧ MasEsPeor mejor ∧ MasGraveEsPeor mejor ∧ mejor (1, 2) (2, 1)) ∧
    (∃ mejor, Transitiva mejor ∧ MasEsPeor mejor ∧ MasGraveEsPeor mejor ∧
      mejor (2, 1) (1, 2)) := by
  have solo := sin_intercambios_solo_dominancia
  refine ⟨fun h => absurd ((solo 1 2 2 1 (by decide) (by decide)).mp h) (by decide),
    fun h => absurd ((solo 2 1 1 2 (by decide) (by decide)).mp h) (by decide),
    fun mejor t m g => ⟨(solo 2 2 2 1 (by decide) (by decide)).mpr (by decide) mejor t m g,
      (solo 2 2 1 2 (by decide) (by decide)).mpr (by decide) mejor t m g⟩,
    ⟨fun x y => y.2 < x.2 ∨ (y.2 = x.2 ∧ y.1 < x.1), fun _ _ _ h₁ h₂ => by dsimp only at *; omega,
      fun _ _ _ _ _ h => Or.inr ⟨rfl, h⟩, fun _ _ _ _ _ h => Or.inl h, Or.inl (by decide)⟩,
    ⟨fun x y => y.1 < x.1 ∨ (y.1 = x.1 ∧ y.2 < x.2), fun _ _ _ h₁ h₂ => by dsimp only at *; omega,
      fun _ _ _ _ _ h => Or.inl h, fun _ _ _ _ _ h => Or.inr ⟨rfl, h⟩, Or.inl (by decide)⟩⟩

end Estudio29
