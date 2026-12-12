-- Estudio v0.27 · Negar sin contradecirse.
-- Negar que haya alguna verdad se refuta a sí mismo, y negar que alguna sea objetiva también.
-- Negar que haya algo bueno no se refuta así, salvo que se una la verdad con el bien.

namespace Estudio27

-- Una frase es objetiva si es verdadera para todos o para nadie.
def Objetiva {P S : Type} (V : P → S → Prop) (s : S) : Prop := ∀ p q, V p s ↔ V q s

-- (1) Alguna verdad existe: es un teorema de la lógica, sin premisas. (2) Si el lenguaje puede
-- decir «ninguna frase es verdadera», esa frase no puede ser verdadera. (3) Si una frase dice
-- lo mismo para todos, es objetiva; luego «ninguna frase es objetiva» es falsa. (4) Pero puede
-- haber frases objetivas y otras que no lo son.
theorem negar_la_verdad :
    (∃ p : Prop, p) ∧
    (∀ {S : Type} (V : S → Prop) (n : S), (V n ↔ ¬ ∃ s, V s) → ¬ ¬ ∃ s, V s) ∧
    (∀ {P S : Type} (V : P → S → Prop) (r : S) (C : Prop), (∀ p, V p r ↔ C) →
      ¬ ∀ s, ¬ Objetiva V s) ∧
    (∃ V : Bool → Bool → Prop, Objetiva V true ∧ ¬ Objetiva V false) := by
  refine ⟨⟨True, trivial⟩, fun _ n h no => no ⟨n, h.mpr no⟩,
    fun _ r _ h no => no r (fun p q => (h p).trans (h q).symm),
    ⟨fun p s => s = true ∨ p = true, fun _ _ => ⟨fun _ => Or.inl rfl, fun _ => Or.inl rfl⟩,
      fun h => ?_⟩⟩
  cases (h true false).mp (Or.inr rfl) with
  | inl e => exact Bool.noConfusion e
  | inr e => exact Bool.noConfusion e

-- (1) Negar todo bien es coherente: hay un modelo con verdades en el que nada es bueno y
-- «nada es bueno» es verdadera para todos. (2) Si conocer la verdad, cuando la hay, es un
-- bien, entonces hay algo bueno: negar todo bien sólo se refuta con ese puente.
theorem negar_el_bien :
    (∃ (P S X : Type) (V : P → S → Prop) (bueno : X → Prop) (n : S),
      (∀ p, V p n ↔ ¬ ∃ x, bueno x) ∧ Objetiva V n ∧ (∀ p, V p n) ∧ ¬ ∃ x, bueno x) ∧
    (∀ {S X : Type} (V : S → Prop) (bueno : X → Prop) (c : X),
      (bueno c ↔ ∃ s, V s) → (∃ s, V s) → ∃ x, bueno x) :=
  ⟨⟨Unit, Unit, Unit, fun _ _ => ¬ ∃ _ : Unit, False, fun _ => False, (), fun _ => Iff.rfl,
      fun _ _ => Iff.rfl, fun _ ⟨_, h⟩ => h, fun ⟨_, h⟩ => h⟩,
    fun _ _ c h t => ⟨c, h.mpr t⟩⟩

end Estudio27
