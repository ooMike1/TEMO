-- Estudio v0.29 · Los dos axiomas.
-- La revisión propuso dos axiomas: que la verdad existe de forma objetiva y que la verdad
-- objetiva es mejor. El primero ya es un teorema de la v0.27. Aquí se ve qué añade el segundo.

namespace Estudio29

/-- `V p s`: la frase `s` es verdadera para la perspectiva `p`. `mejor p x y`: para `p`, el
estado `x` es mejor que el `y`. `conoce s` e `ignora s`: el estado en que se conoce `s` y aquel
en que se ignora. (1) Si alguna frase es verdadera para todos y, para cualquiera, conocer una
frase así es mejor que ignorarla, hay algo mejor que otra cosa para todos: un bien objetivo.
(2) Sin el segundo axioma, puede haber una verdad para todos y nada mejor que nada. (3) Si
conocer una verdad para todos es mejor para alguien, pero no para todos, puede no haber ningún
bien objetivo. -/
theorem axiomas_de_la_verdad :
    (∀ {P S E : Type} (V : P → S → Prop) (mejor : P → E → E → Prop) (conoce ignora : S → E),
      (∃ s, ∀ p, V p s) → (∀ s, (∀ p, V p s) → ∀ p, mejor p (conoce s) (ignora s)) →
      ∃ x y, ∀ p, mejor p x y) ∧
    (∃ (P S E : Type) (V : P → S → Prop) (mejor : P → E → E → Prop),
      (∃ s, ∀ p, V p s) ∧ ∀ p x y, ¬ mejor p x y) ∧
    (∃ (P S E : Type) (V : P → S → Prop) (mejor : P → E → E → Prop) (conoce ignora : S → E),
      (∃ s, ∀ p, V p s) ∧ (∃ s p, (∀ q, V q s) ∧ mejor p (conoce s) (ignora s)) ∧
      ¬ ∃ x y, ∀ p, mejor p x y) :=
  ⟨fun _ _ conoce ignora ⟨s, hs⟩ mejorEs => ⟨conoce s, ignora s, mejorEs s hs⟩,
    ⟨Unit, Unit, Unit, fun _ _ => True, fun _ _ _ => False, ⟨(), fun _ => trivial⟩,
      fun _ _ _ h => h⟩,
    ⟨Bool, Unit, Bool, fun _ _ => True, fun p x y => p = true ∧ x = true ∧ y = false,
      fun _ => true, fun _ => false, ⟨(), fun _ => trivial⟩,
      ⟨(), true, fun _ => trivial, rfl, rfl, rfl⟩,
      fun ⟨_, _, h⟩ => Bool.noConfusion (h false).1⟩⟩

end Estudio29
