-- Estudio v0.28 · Saber lo que se deduce.
-- ¿Sabe la conclusión quien sabe las premisas y deduce bien? Si saber es descartar todas las
-- alternativas que la evidencia no distingue, sí, pero entonces se sabe poco. Con el saber
-- sensible de Nozick y Dretske, quien ve una cebra en el zoo sabe que es una cebra y no sabe
-- que no es una mula disfrazada, aunque lo deduzca.

namespace Estudio28

-- Sabe p en w si p se cumple en todos los mundos que la evidencia no distingue de w.
def SabeDescartando {W E : Type} (ve : W → E) (p : W → Prop) (w : W) : Prop :=
  ∀ v, ve v = ve w → p v

-- Cree p en w si p se cumple en todos los mundos normales que la evidencia no distingue de w.
def Cree {W E : Type} (ve : W → E) (normal : W → Prop) (p : W → Prop) (w : W) : Prop :=
  ∀ v, ve v = ve w → normal v → p v

-- Sabe p si p es verdad, lo cree y, en los mundos más cercanos en que p es falsa, no lo creería.
def SabeSensible {W E : Type} (ve : W → E) (normal : W → Prop) (distancia : W → Nat)
    (p : W → Prop) (real : W) : Prop :=
  p real ∧ Cree ve normal p real ∧
    ∀ v, ¬ p v → (∀ u, ¬ p u → distancia v ≤ distancia u) → ¬ Cree ve normal p v

-- El zoo de Dretske: en el mundo real hay una cebra; si no fuera una cebra, sería un
-- rinoceronte; más lejos queda una mula disfrazada para parecer una cebra.
inductive Animal where
  | cebra
  | rinoceronte
  | mula

def pareceCebra : Animal → Bool
  | .rinoceronte => false
  | _ => true

def esNormal : Animal → Prop
  | .mula => False
  | _ => True

def distancia : Animal → Nat
  | .cebra => 0
  | .rinoceronte => 1
  | .mula => 2

def esCebra (a : Animal) : Prop := a = .cebra
def noEsMula (a : Animal) : Prop := a ≠ .mula

/-- (1) El saber que descarta todas las alternativas pasa a lo que se deduce. (2) Pero con él no
se sabe que el animal es una cebra, porque la evidencia no descarta la mula. (3) Con el saber
sensible se sabe que es una cebra; que es una cebra implica que no es una mula disfrazada, y se
cree; pero no se sabe. -/
theorem saber_lo_deducido :
    (∀ {W E : Type} (ve : W → E) (p q : W → Prop) (w : W),
      SabeDescartando ve p w → (∀ v, p v → q v) → SabeDescartando ve q w) ∧
    ¬ SabeDescartando pareceCebra esCebra .cebra ∧
    (SabeSensible pareceCebra esNormal distancia esCebra .cebra ∧ (∀ a, esCebra a → noEsMula a) ∧
      Cree pareceCebra esNormal noEsMula .cebra ∧
      ¬ SabeSensible pareceCebra esNormal distancia noEsMula .cebra) := by
  have creeCebra : Cree pareceCebra esNormal esCebra .cebra := by
    intro v e n
    cases v with
    | cebra => rfl
    | rinoceronte => exact Bool.noConfusion e
    | mula => exact False.elim n
  have sensCebra : ∀ v, ¬ esCebra v → (∀ u, ¬ esCebra u → distancia v ≤ distancia u) →
      ¬ Cree pareceCebra esNormal esCebra v := by
    intro v nv cerca cree
    cases v with
    | cebra => exact nv rfl
    | rinoceronte => exact Animal.noConfusion (cree .rinoceronte rfl trivial)
    | mula => exact absurd (cerca .rinoceronte (fun h => Animal.noConfusion h)) (by decide)
  have creeNoMula : ∀ w, pareceCebra w = true → Cree pareceCebra esNormal noEsMula w := by
    intro w hw v e n
    cases v with
    | cebra => exact fun h => Animal.noConfusion h
    | rinoceronte => exact Bool.noConfusion (e.trans hw)
    | mula => exact False.elim n
  have noSabeMula : ¬ SabeSensible pareceCebra esNormal distancia noEsMula .cebra := by
    intro ⟨_, _, sens⟩
    apply sens .mula (fun h => h rfl) _ (creeNoMula .mula rfl)
    intro u hu
    cases u with
    | cebra => exact absurd (fun h => Animal.noConfusion h) hu
    | rinoceronte => exact absurd (fun h => Animal.noConfusion h) hu
    | mula => exact Nat.le_refl _
  refine ⟨fun _ _ _ _ h imp v e => imp v (h v e), fun h => Animal.noConfusion (h .mula rfl),
    ⟨rfl, creeCebra, sensCebra⟩, fun a h => ?_, creeNoMula .cebra rfl, noSabeMula⟩
  cases h
  exact fun h => Animal.noConfusion h

end Estudio28
